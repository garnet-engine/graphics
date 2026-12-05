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
};

constant float _9188 = {};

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

fragment mesh3dFragment_out mesh3dFragment(mesh3dFragment_in in [[stage_in]], constant Draw3D_std140& draw [[buffer(2)]], texture2d<float> base [[texture(0)]], texture2d<float> shadowImage [[texture(1)]], texture2d<float> metallicRoughnessMap [[texture(3)]], texture2d<float> normalMap [[texture(4)]], texture2d<float> occlusionMap [[texture(5)]], texture2d<float> emissiveMap [[texture(6)]], texture2d<float> specularImage [[texture(7)]], texture2d<float> sceneDepthImage [[texture(8)]], texture2d<float> lightmapImage [[texture(10)]], texture2d<float> probeVolumeImage [[texture(11)]], texture2d<float> clusterDataImage [[texture(12)]], sampler baseSmplr [[sampler(0)]], sampler shadowImageSmplr [[sampler(1)]], sampler metallicRoughnessMapSmplr [[sampler(3)]], sampler normalMapSmplr [[sampler(4)]], sampler occlusionMapSmplr [[sampler(5)]], sampler emissiveMapSmplr [[sampler(6)]], sampler specularImageSmplr [[sampler(7)]], sampler sceneDepthImageSmplr [[sampler(8)]], sampler lightmapImageSmplr [[sampler(10)]], sampler probeVolumeImageSmplr [[sampler(11)]], sampler clusterDataImageSmplr [[sampler(12)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    bool _4896 = false;
    mesh3dFragment_out out = {};
    do
    {
        if ((dot(draw.clipPlane.xyz, in.input_worldPosition) + draw.clipPlane.w) < 0.0)
        {
            discard_fragment();
        }
        float2 _9059 = in.input_texcoord;
        float2 _9060 = in.input_texcoord1;
        float2 _9061 = in.input_texcoord2;
        float2 _9062 = in.input_texcoord3;
        float2 _4413;
        do
        {
            if (draw.material.w > 2.5)
            {
                _4413 = _9062;
                break;
            }
            if (draw.material.w > 1.5)
            {
                _4413 = _9061;
                break;
            }
            if (draw.material.w > 0.5)
            {
                _4413 = _9060;
                break;
            }
            _4413 = _9059;
            break;
        } while(false);
        float3 _4439 = float3(_4413, 1.0);
        float _4443 = dot(draw.uvU.xyz, _4439);
        float _4447 = dot(draw.uvV.xyz, _4439);
        float2 _4436;
        if (draw.options.y > 0.0)
        {
            _4436 = float2(_4443, 1.0 - _4447);
        }
        else
        {
            _4436 = float2(_4443, _4447);
        }
        float4 _sampled = base.sample(baseSmplr, _4436);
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
            float3 _505 = fract(float3(1.0, 255.0, 65025.0) * fast::clamp(gl_FragCoord.z, 0.0, 0.999999940395355224609375));
            float2 _511 = _505.xy - (_505.yz * float2(0.0039215688593685626983642578125));
            float3 _9118 = _505;
            _9118.x = _511.x;
            _9118.y = _511.y;
            out.entryPointParam_mesh3dFragment = float4(_9118, 1.0);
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
            uint2 _4465 = uint2(sceneDepthImage.get_width(), sceneDepthImage.get_height());
            float4 _sampled_1 = sceneDepthImage.read(uint2(int3(clamp(int2(floor(gl_FragCoord.xy)), int2(0), int2(float2(float(_4465.x), float(_4465.y))) - int2(1)), 0).xy), 0);
            float sceneD = _sampled_1.x;
            if (sceneD < 1.0)
            {
                float2 _655 = ((gl_FragCoord.xy * draw.sceneDepthParams.xy) * 2.0) - float2(1.0);
                _655.y = _655.y * draw.sceneDepthParams.w;
                float4 _669 = draw.inverseViewProjection * float4(_655, sceneD, 1.0);
                alpha *= smoothstep(0.0, draw.sceneDepthParams.z, length((_669.xyz / float3(_669.w)) - in.input_worldPosition));
            }
        }
        float3 normal;
        if (draw.attributes.z > 0.0)
        {
            if (texel.w > 0.0)
            {
                normal = texel.xyz / float3(texel.w);
            }
            else
            {
                normal = float3(0.0);
            }
            float4 _9124 = texel;
            _9124.x = normal.x;
            _9124.y = normal.y;
            _9124.z = normal.z;
            texel = _9124;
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
            normal = fast::normalize(in.input_worldNormal) * roughness;
        }
        else
        {
            normal = fast::normalize(cross(dfdx(in.input_worldPosition), -dfdy(in.input_worldPosition)));
        }
        float metallic;
        if (draw.mapFlags.x != 0.0)
        {
            float _4492 = abs(draw.mapFlags.x) - 1.0;
            float2 _9067 = in.input_texcoord;
            float2 _9068 = in.input_texcoord1;
            float2 _9069 = in.input_texcoord2;
            float2 _9070 = in.input_texcoord3;
            float2 _4494;
            do
            {
                if (_4492 > 2.5)
                {
                    _4494 = _9070;
                    break;
                }
                if (_4492 > 1.5)
                {
                    _4494 = _9069;
                    break;
                }
                if (_4492 > 0.5)
                {
                    _4494 = _9068;
                    break;
                }
                _4494 = _9067;
                break;
            } while(false);
            float2 _4517;
            if (draw.mapFlags.x < 0.0)
            {
                _4517 = float2(_4494.x, 1.0 - _4494.y);
            }
            else
            {
                _4517 = _4494;
            }
            float4 _sampled_2 = metallicRoughnessMap.sample(metallicRoughnessMapSmplr, _4517);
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
            float _4532 = abs(draw.mapFlags.y) - 1.0;
            float2 _9075 = in.input_texcoord;
            float2 _9076 = in.input_texcoord1;
            float2 _9077 = in.input_texcoord2;
            float2 _9078 = in.input_texcoord3;
            float2 _4534;
            do
            {
                if (_4532 > 2.5)
                {
                    _4534 = _9078;
                    break;
                }
                if (_4532 > 1.5)
                {
                    _4534 = _9077;
                    break;
                }
                if (_4532 > 0.5)
                {
                    _4534 = _9076;
                    break;
                }
                _4534 = _9075;
                break;
            } while(false);
            float2 _4557;
            if (draw.mapFlags.y < 0.0)
            {
                _4557 = float2(_4534.x, 1.0 - _4534.y);
            }
            else
            {
                _4557 = _4534;
            }
            float4 _sampled_3 = normalMap.sample(normalMapSmplr, _4557);
            float3 encoded = _sampled_3.xyz;
            if (draw.probeGrid.w > 0.5)
            {
                float3 _4668;
                do
                {
                    float3 _4677 = in.input_worldTangent.xyz - (normal * dot(normal, in.input_worldTangent.xyz));
                    float _4678 = dot(_4677, _4677);
                    if (_4678 < 9.9999999600419720025001879548654e-13)
                    {
                        _4668 = normal;
                        break;
                    }
                    float3 _4683 = _4677 * rsqrt(_4678);
                    float _4669;
                    if (in.input_worldTangent.w < 0.0)
                    {
                        _4669 = -1.0;
                    }
                    else
                    {
                        _4669 = 1.0;
                    }
                    float3 _4694 = (encoded * 2.0) - float3(1.0);
                    float3 _4704 = ((_4683 * (_4694.x * draw.physical.w)) + ((cross(normal, _4683) * _4669) * (_4694.y * draw.physical.w))) + (normal * _4694.z);
                    float3 _4670;
                    if (dot(_4704, _4704) > 9.9999999600419720025001879548654e-13)
                    {
                        _4670 = fast::normalize(_4704);
                    }
                    else
                    {
                        _4670 = normal;
                    }
                    _4668 = _4670;
                    break;
                } while(false);
                normal = _4668;
            }
            else
            {
                float3 _4571 = dfdx(in.input_worldPosition);
                float3 _4578 = dfdy(in.input_worldPosition);
                float3 _4575 = -_4578;
                float2 _4581 = dfdx(_4534);
                float2 _4588 = dfdy(_4534);
                float2 _4585 = -_4588;
                float3 _4590;
                do
                {
                    float _4596 = _4581.x;
                    float _4597 = _4585.y;
                    float _4599 = _4581.y;
                    float _4600 = _4585.x;
                    float _4602 = (_4596 * _4597) - (_4599 * _4600);
                    if (abs(_4602) < 9.999999717180685365747194737196e-10)
                    {
                        _4590 = normal;
                        break;
                    }
                    float _4655;
                    if (_4602 > 0.0)
                    {
                        _4655 = 1.0;
                    }
                    else
                    {
                        if (_4602 < 0.0)
                        {
                            _4655 = -1.0;
                        }
                        else
                        {
                            _4655 = 0.0;
                        }
                    }
                    float3 _4611 = ((_4571 * _4597) - (_4575 * _4599)) * _4655;
                    float3 _4614 = _4611 - (normal * dot(normal, _4611));
                    float _4615 = dot(_4614, _4614);
                    if (_4615 < 9.9999999600419720025001879548654e-13)
                    {
                        _4590 = normal;
                        break;
                    }
                    float3 _4620 = _4614 * rsqrt(_4615);
                    float3 _4621 = cross(normal, _4620);
                    float _4591;
                    if (dot(_4621, ((_4575 * _4596) - (_4571 * _4600)) * _4655) < 0.0)
                    {
                        _4591 = -1.0;
                    }
                    else
                    {
                        _4591 = 1.0;
                    }
                    float3 _4635 = (encoded * 2.0) - float3(1.0);
                    float3 _4645 = ((_4620 * (_4635.x * draw.physical.w)) + ((_4621 * _4591) * (_4635.y * draw.physical.w))) + (normal * _4635.z);
                    float3 _4592;
                    if (dot(_4645, _4645) > 9.9999999600419720025001879548654e-13)
                    {
                        _4592 = fast::normalize(_4645);
                    }
                    else
                    {
                        _4592 = normal;
                    }
                    _4590 = _4592;
                    break;
                } while(false);
                normal = _4590;
            }
        }
        if (draw.shadow.z == 4.0)
        {
            out.entryPointParam_mesh3dFragment = float4((normal * 0.5) + float3(0.5), roughness);
            break;
        }
        float ambientOcclusion;
        if (draw.mapFlags.z != 0.0)
        {
            float _4717 = abs(draw.mapFlags.z) - 1.0;
            float2 _9083 = in.input_texcoord;
            float2 _9084 = in.input_texcoord1;
            float2 _9085 = in.input_texcoord2;
            float2 _9086 = in.input_texcoord3;
            float2 _4719;
            do
            {
                if (_4717 > 2.5)
                {
                    _4719 = _9086;
                    break;
                }
                if (_4717 > 1.5)
                {
                    _4719 = _9085;
                    break;
                }
                if (_4717 > 0.5)
                {
                    _4719 = _9084;
                    break;
                }
                _4719 = _9083;
                break;
            } while(false);
            float2 _4742;
            if (draw.mapFlags.z < 0.0)
            {
                _4742 = float2(_4719.x, 1.0 - _4719.y);
            }
            else
            {
                _4742 = _4719;
            }
            ambientOcclusion = mix(1.0, occlusionMap.sample(occlusionMapSmplr, _4742).x, draw.emission.w);
        }
        else
        {
            ambientOcclusion = 1.0;
        }
        float3 mappedEmission;
        if (draw.mapFlags.w != 0.0)
        {
            float _4757 = abs(draw.mapFlags.w) - 1.0;
            float2 _9091 = in.input_texcoord;
            float2 _9092 = in.input_texcoord1;
            float2 _9093 = in.input_texcoord2;
            float2 _9094 = in.input_texcoord3;
            float2 _4759;
            do
            {
                if (_4757 > 2.5)
                {
                    _4759 = _9094;
                    break;
                }
                if (_4757 > 1.5)
                {
                    _4759 = _9093;
                    break;
                }
                if (_4757 > 0.5)
                {
                    _4759 = _9092;
                    break;
                }
                _4759 = _9091;
                break;
            } while(false);
            float2 _4782;
            if (draw.mapFlags.w < 0.0)
            {
                _4782 = float2(_4759.x, 1.0 - _4759.y);
            }
            else
            {
                _4782 = _4759;
            }
            mappedEmission = draw.emission.xyz * emissiveMap.sample(emissiveMapSmplr, _4782).xyz;
        }
        else
        {
            mappedEmission = draw.emission.xyz;
        }
        float3 albedo = (texel.xyz * draw.tint.xyz) * in.input_vertexColor.xyz;
        int debugView = int(draw.options.w + 0.5);
        if (debugView != 0)
        {
            float4 _4795;
            do
            {
                if (debugView == 1)
                {
                    _4795 = float4(0.819999992847442626953125, 0.89999997615814208984375, 1.0, 1.0);
                    break;
                }
                if (debugView == 2)
                {
                    _4795 = float4(albedo * alpha, alpha);
                    break;
                }
                if (debugView == 3)
                {
                    _4795 = float4((normal * 0.5) + float3(0.5), 1.0);
                    break;
                }
                if (debugView == 4)
                {
                    float _4826 = exp(length(in.input_worldPosition - draw.environment.data[2].xyz) * (-0.039999999105930328369140625));
                    _4795 = float4(_4826, _4826, _4826, 1.0);
                    break;
                }
                if (debugView == 5)
                {
                    _4795 = float4(0.10999999940395355224609375, 0.04500000178813934326171875, 0.017999999225139617919921875, 0.10999999940395355224609375);
                    break;
                }
                float4x4 _4887 = transpose(float4x4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                float4x4 _4891 = transpose(float4x4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                float4x4 _4895 = transpose(float4x4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                _4896 = false;
                int _4897;
                do
                {
                    int _4908 = int(draw.cascadeShadow.data[13].x);
                    if (_4908 < 2)
                    {
                        _4896 = true;
                        _4897 = -1;
                        break;
                    }
                    int _4898 = 0;
                    float4x4 _4899;
                    bool _4900;
                    bool _4901;
                    bool _4902;
                    bool _4903;
                    for (;;)
                    {
                        if (!(_4898 < 3))
                        {
                            break;
                        }
                        if (_4898 >= _4908)
                        {
                            break;
                        }
                        if (_4898 == 0)
                        {
                            _4899 = _4887;
                        }
                        else
                        {
                            if (_4898 == 1)
                            {
                                _4899 = _4891;
                            }
                            else
                            {
                                _4899 = _4895;
                            }
                        }
                        float4 _4936 = float4(in.input_worldPosition, 1.0) * _4899;
                        float _4938 = _4936.w;
                        float3 _4940 = _4936.xyz / float3(_4938);
                        if (_4938 > 0.0)
                        {
                            _4900 = abs(_4940.x) <= 1.0;
                        }
                        else
                        {
                            _4900 = false;
                        }
                        if (_4900)
                        {
                            _4901 = abs(_4940.y) <= 1.0;
                        }
                        else
                        {
                            _4901 = false;
                        }
                        if (_4901)
                        {
                            _4902 = _4940.z >= 0.0;
                        }
                        else
                        {
                            _4902 = false;
                        }
                        if (_4902)
                        {
                            _4903 = _4940.z <= 1.0;
                        }
                        else
                        {
                            _4903 = false;
                        }
                        if (_4903)
                        {
                            _4896 = true;
                            _4897 = _4898;
                            break;
                        }
                        _4898++;
                        continue;
                    }
                    if (_4896)
                    {
                        break;
                    }
                    _4896 = true;
                    _4897 = -1;
                    break;
                } while(false);
                float3 _4796;
                if (_4897 == 0)
                {
                    _4796 = float3(1.0, 0.25, 0.20000000298023223876953125);
                }
                else
                {
                    if (_4897 == 1)
                    {
                        _4796 = float3(0.25, 1.0, 0.300000011920928955078125);
                    }
                    else
                    {
                        if (_4897 == 2)
                        {
                            _4796 = float3(0.300000011920928955078125, 0.449999988079071044921875, 1.0);
                        }
                        else
                        {
                            _4796 = float3(0.5);
                        }
                    }
                }
                _4795 = float4(_4796 * ((dot(albedo, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)) * 0.5) + 0.5), 1.0);
                break;
            } while(false);
            out.entryPointParam_mesh3dFragment = _4795;
            break;
        }
        float3 toEye = draw.environment.data[2].xyz - in.input_worldPosition;
        float3 eye = toEye * rsqrt(precise::max(dot(toEye, toEye), 9.9999999747524270787835121154785e-07));
        float3 _4984 = normal * normal;
        float3 _4981;
        if (normal.x >= 0.0)
        {
            _4981 = draw.diffuseProbe.data[0].xyz;
        }
        else
        {
            _4981 = draw.diffuseProbe.data[1].xyz;
        }
        float3 _4991 = _4981;
        if (normal.y >= 0.0)
        {
            _4981 = draw.diffuseProbe.data[2].xyz;
        }
        else
        {
            _4981 = draw.diffuseProbe.data[3].xyz;
        }
        float3 _4999 = _4981;
        if (normal.z >= 0.0)
        {
            _4981 = draw.diffuseProbe.data[4].xyz;
        }
        else
        {
            _4981 = draw.diffuseProbe.data[5].xyz;
        }
        float3 probe;
        float3 light;
        if (draw.lightmap.x != 0.0)
        {
            float2 _9099 = in.input_texcoord;
            float2 _9100 = in.input_texcoord1;
            float2 _9101 = in.input_texcoord2;
            float2 _9102 = in.input_texcoord3;
            float _6085 = abs(draw.lightmap.x) - 1.0;
            float2 _6087;
            do
            {
                if (_6085 > 2.5)
                {
                    _6087 = _9102;
                    break;
                }
                if (_6085 > 1.5)
                {
                    _6087 = _9101;
                    break;
                }
                if (_6085 > 0.5)
                {
                    _6087 = _9100;
                    break;
                }
                _6087 = _9099;
                break;
            } while(false);
            float2 _6071 = (_6087 * draw.lightmapRect.xy) + draw.lightmapRect.zw;
            float2 _6110;
            if (draw.lightmap.x < 0.0)
            {
                _6110 = float2(_6071.x, 1.0 - _6071.y);
            }
            else
            {
                _6110 = _6071;
            }
            probe = float3(0.0);
            light = lightmapImage.sample(lightmapImageSmplr, _6110).xyz * draw.lightmap.y;
        }
        else
        {
            if (draw.probeBoundsMin.w > 0.5)
            {
                int _5041 = max(int(draw.probeGrid.x + 0.5), 1);
                int _5045 = max(int(draw.probeGrid.y + 0.5), 1);
                int _5054 = max(int(draw.probeBoundsMax.w + 0.5), 1) - 1;
                int _5056 = _5041 - 1;
                int _5058 = _5045 - 1;
                float3 _5061 = fast::clamp((in.input_worldPosition - draw.probeBoundsMin.xyz) / precise::max(draw.probeBoundsMax.xyz - draw.probeBoundsMin.xyz, float3(9.9999997473787516355514526367188e-06)), float3(0.0), float3(1.0)) * float3(float(_5054), float(_5056), float(_5058));
                int _5065 = clamp(int(floor(_5061.x)), 0, _5054);
                int _5069 = clamp(int(floor(_5061.y)), 0, _5056);
                int _5073 = clamp(int(floor(_5061.z)), 0, _5058);
                int _5075 = min((_5065 + 1), _5054);
                int _5077 = min((_5069 + 1), _5056);
                int _5079 = min((_5073 + 1), _5058);
                float3 _5084 = _5061 - float3(float(_5065), float(_5069), float(_5073));
                int _5110 = (_5073 * _5041) + _5069;
                int _5106;
                if (draw.probeGrid.z > 0.5)
                {
                    _5106 = ((_5041 * _5045) - 1) - _5110;
                }
                else
                {
                    _5106 = _5110;
                }
                int _5118 = _5065 * 7;
                float4 _5123 = probeVolumeImage.read(uint2(int2(_5118, _5106)), 0);
                float4 _5130 = probeVolumeImage.read(uint2(int2(_5118 + 1, _5106)), 0);
                float4 _5137 = probeVolumeImage.read(uint2(int2(_5118 + 2, _5106)), 0);
                float4 _5144 = probeVolumeImage.read(uint2(int2(_5118 + 3, _5106)), 0);
                float4 _5151 = probeVolumeImage.read(uint2(int2(_5118 + 4, _5106)), 0);
                float4 _5158 = probeVolumeImage.read(uint2(int2(_5118 + 5, _5106)), 0);
                float _5194 = 1.09254801273345947265625 * normal.x;
                float3 _5224 = precise::max(((((((((_5123.xyz * 0.2820949852466583251953125) + (float3(_5123.w, _5130.xy) * (0.48860299587249755859375 * normal.y))) + (float3(_5130.zw, _5137.x) * (0.48860299587249755859375 * normal.z))) + (_5137.yzw * (0.48860299587249755859375 * normal.x))) + (_5144.xyz * (_5194 * normal.y))) + (float3(_5144.w, _5151.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (float3(_5151.zw, _5158.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_5158.yzw * (_5194 * normal.z))) + (probeVolumeImage.read(uint2(int2(_5118 + 6, _5106)), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), float3(0.0));
                int _5229 = (_5073 * _5041) + _5069;
                int _5225;
                if (draw.probeGrid.z > 0.5)
                {
                    _5225 = ((_5041 * _5045) - 1) - _5229;
                }
                else
                {
                    _5225 = _5229;
                }
                int _5237 = _5075 * 7;
                float4 _5242 = probeVolumeImage.read(uint2(int2(_5237, _5225)), 0);
                float4 _5249 = probeVolumeImage.read(uint2(int2(_5237 + 1, _5225)), 0);
                float4 _5256 = probeVolumeImage.read(uint2(int2(_5237 + 2, _5225)), 0);
                float4 _5263 = probeVolumeImage.read(uint2(int2(_5237 + 3, _5225)), 0);
                float4 _5270 = probeVolumeImage.read(uint2(int2(_5237 + 4, _5225)), 0);
                float4 _5277 = probeVolumeImage.read(uint2(int2(_5237 + 5, _5225)), 0);
                float _5313 = 1.09254801273345947265625 * normal.x;
                float3 _5343 = precise::max(((((((((_5242.xyz * 0.2820949852466583251953125) + (float3(_5242.w, _5249.xy) * (0.48860299587249755859375 * normal.y))) + (float3(_5249.zw, _5256.x) * (0.48860299587249755859375 * normal.z))) + (_5256.yzw * (0.48860299587249755859375 * normal.x))) + (_5263.xyz * (_5313 * normal.y))) + (float3(_5263.w, _5270.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (float3(_5270.zw, _5277.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_5277.yzw * (_5313 * normal.z))) + (probeVolumeImage.read(uint2(int2(_5237 + 6, _5225)), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), float3(0.0));
                int _5348 = (_5073 * _5041) + _5077;
                int _5344;
                if (draw.probeGrid.z > 0.5)
                {
                    _5344 = ((_5041 * _5045) - 1) - _5348;
                }
                else
                {
                    _5344 = _5348;
                }
                int _5356 = _5065 * 7;
                float4 _5361 = probeVolumeImage.read(uint2(int2(_5356, _5344)), 0);
                float4 _5368 = probeVolumeImage.read(uint2(int2(_5356 + 1, _5344)), 0);
                float4 _5375 = probeVolumeImage.read(uint2(int2(_5356 + 2, _5344)), 0);
                float4 _5382 = probeVolumeImage.read(uint2(int2(_5356 + 3, _5344)), 0);
                float4 _5389 = probeVolumeImage.read(uint2(int2(_5356 + 4, _5344)), 0);
                float4 _5396 = probeVolumeImage.read(uint2(int2(_5356 + 5, _5344)), 0);
                float _5432 = 1.09254801273345947265625 * normal.x;
                float3 _5462 = precise::max(((((((((_5361.xyz * 0.2820949852466583251953125) + (float3(_5361.w, _5368.xy) * (0.48860299587249755859375 * normal.y))) + (float3(_5368.zw, _5375.x) * (0.48860299587249755859375 * normal.z))) + (_5375.yzw * (0.48860299587249755859375 * normal.x))) + (_5382.xyz * (_5432 * normal.y))) + (float3(_5382.w, _5389.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (float3(_5389.zw, _5396.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_5396.yzw * (_5432 * normal.z))) + (probeVolumeImage.read(uint2(int2(_5356 + 6, _5344)), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), float3(0.0));
                int _5467 = (_5073 * _5041) + _5077;
                int _5463;
                if (draw.probeGrid.z > 0.5)
                {
                    _5463 = ((_5041 * _5045) - 1) - _5467;
                }
                else
                {
                    _5463 = _5467;
                }
                int _5475 = _5075 * 7;
                float4 _5480 = probeVolumeImage.read(uint2(int2(_5475, _5463)), 0);
                float4 _5487 = probeVolumeImage.read(uint2(int2(_5475 + 1, _5463)), 0);
                float4 _5494 = probeVolumeImage.read(uint2(int2(_5475 + 2, _5463)), 0);
                float4 _5501 = probeVolumeImage.read(uint2(int2(_5475 + 3, _5463)), 0);
                float4 _5508 = probeVolumeImage.read(uint2(int2(_5475 + 4, _5463)), 0);
                float4 _5515 = probeVolumeImage.read(uint2(int2(_5475 + 5, _5463)), 0);
                float _5551 = 1.09254801273345947265625 * normal.x;
                float3 _5581 = precise::max(((((((((_5480.xyz * 0.2820949852466583251953125) + (float3(_5480.w, _5487.xy) * (0.48860299587249755859375 * normal.y))) + (float3(_5487.zw, _5494.x) * (0.48860299587249755859375 * normal.z))) + (_5494.yzw * (0.48860299587249755859375 * normal.x))) + (_5501.xyz * (_5551 * normal.y))) + (float3(_5501.w, _5508.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (float3(_5508.zw, _5515.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_5515.yzw * (_5551 * normal.z))) + (probeVolumeImage.read(uint2(int2(_5475 + 6, _5463)), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), float3(0.0));
                int _5586 = (_5079 * _5041) + _5069;
                int _5582;
                if (draw.probeGrid.z > 0.5)
                {
                    _5582 = ((_5041 * _5045) - 1) - _5586;
                }
                else
                {
                    _5582 = _5586;
                }
                int _5594 = _5065 * 7;
                float4 _5599 = probeVolumeImage.read(uint2(int2(_5594, _5582)), 0);
                float4 _5606 = probeVolumeImage.read(uint2(int2(_5594 + 1, _5582)), 0);
                float4 _5613 = probeVolumeImage.read(uint2(int2(_5594 + 2, _5582)), 0);
                float4 _5620 = probeVolumeImage.read(uint2(int2(_5594 + 3, _5582)), 0);
                float4 _5627 = probeVolumeImage.read(uint2(int2(_5594 + 4, _5582)), 0);
                float4 _5634 = probeVolumeImage.read(uint2(int2(_5594 + 5, _5582)), 0);
                float _5670 = 1.09254801273345947265625 * normal.x;
                float3 _5700 = precise::max(((((((((_5599.xyz * 0.2820949852466583251953125) + (float3(_5599.w, _5606.xy) * (0.48860299587249755859375 * normal.y))) + (float3(_5606.zw, _5613.x) * (0.48860299587249755859375 * normal.z))) + (_5613.yzw * (0.48860299587249755859375 * normal.x))) + (_5620.xyz * (_5670 * normal.y))) + (float3(_5620.w, _5627.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (float3(_5627.zw, _5634.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_5634.yzw * (_5670 * normal.z))) + (probeVolumeImage.read(uint2(int2(_5594 + 6, _5582)), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), float3(0.0));
                int _5705 = (_5079 * _5041) + _5069;
                int _5701;
                if (draw.probeGrid.z > 0.5)
                {
                    _5701 = ((_5041 * _5045) - 1) - _5705;
                }
                else
                {
                    _5701 = _5705;
                }
                int _5713 = _5075 * 7;
                float4 _5718 = probeVolumeImage.read(uint2(int2(_5713, _5701)), 0);
                float4 _5725 = probeVolumeImage.read(uint2(int2(_5713 + 1, _5701)), 0);
                float4 _5732 = probeVolumeImage.read(uint2(int2(_5713 + 2, _5701)), 0);
                float4 _5739 = probeVolumeImage.read(uint2(int2(_5713 + 3, _5701)), 0);
                float4 _5746 = probeVolumeImage.read(uint2(int2(_5713 + 4, _5701)), 0);
                float4 _5753 = probeVolumeImage.read(uint2(int2(_5713 + 5, _5701)), 0);
                float _5789 = 1.09254801273345947265625 * normal.x;
                float3 _5819 = precise::max(((((((((_5718.xyz * 0.2820949852466583251953125) + (float3(_5718.w, _5725.xy) * (0.48860299587249755859375 * normal.y))) + (float3(_5725.zw, _5732.x) * (0.48860299587249755859375 * normal.z))) + (_5732.yzw * (0.48860299587249755859375 * normal.x))) + (_5739.xyz * (_5789 * normal.y))) + (float3(_5739.w, _5746.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (float3(_5746.zw, _5753.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_5753.yzw * (_5789 * normal.z))) + (probeVolumeImage.read(uint2(int2(_5713 + 6, _5701)), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), float3(0.0));
                int _5824 = (_5079 * _5041) + _5077;
                int _5820;
                if (draw.probeGrid.z > 0.5)
                {
                    _5820 = ((_5041 * _5045) - 1) - _5824;
                }
                else
                {
                    _5820 = _5824;
                }
                int _5832 = _5065 * 7;
                float4 _5837 = probeVolumeImage.read(uint2(int2(_5832, _5820)), 0);
                float4 _5844 = probeVolumeImage.read(uint2(int2(_5832 + 1, _5820)), 0);
                float4 _5851 = probeVolumeImage.read(uint2(int2(_5832 + 2, _5820)), 0);
                float4 _5858 = probeVolumeImage.read(uint2(int2(_5832 + 3, _5820)), 0);
                float4 _5865 = probeVolumeImage.read(uint2(int2(_5832 + 4, _5820)), 0);
                float4 _5872 = probeVolumeImage.read(uint2(int2(_5832 + 5, _5820)), 0);
                float _5908 = 1.09254801273345947265625 * normal.x;
                float3 _5938 = precise::max(((((((((_5837.xyz * 0.2820949852466583251953125) + (float3(_5837.w, _5844.xy) * (0.48860299587249755859375 * normal.y))) + (float3(_5844.zw, _5851.x) * (0.48860299587249755859375 * normal.z))) + (_5851.yzw * (0.48860299587249755859375 * normal.x))) + (_5858.xyz * (_5908 * normal.y))) + (float3(_5858.w, _5865.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (float3(_5865.zw, _5872.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_5872.yzw * (_5908 * normal.z))) + (probeVolumeImage.read(uint2(int2(_5832 + 6, _5820)), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), float3(0.0));
                int _5943 = (_5079 * _5041) + _5077;
                int _5939;
                if (draw.probeGrid.z > 0.5)
                {
                    _5939 = ((_5041 * _5045) - 1) - _5943;
                }
                else
                {
                    _5939 = _5943;
                }
                int _5951 = _5075 * 7;
                float4 _5956 = probeVolumeImage.read(uint2(int2(_5951, _5939)), 0);
                float4 _5963 = probeVolumeImage.read(uint2(int2(_5951 + 1, _5939)), 0);
                float4 _5970 = probeVolumeImage.read(uint2(int2(_5951 + 2, _5939)), 0);
                float4 _5977 = probeVolumeImage.read(uint2(int2(_5951 + 3, _5939)), 0);
                float4 _5984 = probeVolumeImage.read(uint2(int2(_5951 + 4, _5939)), 0);
                float4 _5991 = probeVolumeImage.read(uint2(int2(_5951 + 5, _5939)), 0);
                float _6027 = 1.09254801273345947265625 * normal.x;
                float3 _6057 = precise::max(((((((((_5956.xyz * 0.2820949852466583251953125) + (float3(_5956.w, _5963.xy) * (0.48860299587249755859375 * normal.y))) + (float3(_5963.zw, _5970.x) * (0.48860299587249755859375 * normal.z))) + (_5970.yzw * (0.48860299587249755859375 * normal.x))) + (_5977.xyz * (_6027 * normal.y))) + (float3(_5977.w, _5984.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (float3(_5984.zw, _5991.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_5991.yzw * (_6027 * normal.z))) + (probeVolumeImage.read(uint2(int2(_5951 + 6, _5939)), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), float3(0.0));
                float3 _5094 = float3(_5084.x);
                float3 _5100 = float3(_5084.y);
                probe = mix(mix(mix(_5224, _5343, _5094), mix(_5462, _5581, _5094), _5100), mix(mix(_5700, _5819, _5094), mix(_5938, _6057, _5094), _5100), float3(_5084.z));
            }
            else
            {
                probe = ((_4991 * _4984.x) + (_4999 * _4984.y)) + (_4981 * _4984.z);
            }
            light = draw.environment.data[0].xyz;
        }
        float3 reflected_2 = (((light + probe) * albedo) * (1.0 - metallic)) * ambientOcclusion;
        float3 reflected;
        if (draw.physical.x > 0.0)
        {
            if (draw.reflectionOrigin.w > 0.0)
            {
                float _6280;
                do
                {
                    float3 _6286 = precise::min(in.input_worldPosition - draw.reflectionBoundsMin.xyz, draw.reflectionBoundsMax.xyz - in.input_worldPosition);
                    float _6291 = precise::min(precise::min(_6286.x, _6286.y), _6286.z);
                    if (_6291 <= 0.0)
                    {
                        _6280 = 0.0;
                        break;
                    }
                    if (draw.reflectionBoundsMax.w <= 9.9999997473787516355514526367188e-06)
                    {
                        _6280 = 1.0;
                        break;
                    }
                    _6280 = fast::clamp(_6291 / draw.reflectionBoundsMax.w, 0.0, 1.0);
                    break;
                } while(false);
                if (_6280 > 0.0)
                {
                    uint2 _6308 = uint2(specularImage.get_width(), specularImage.get_height());
                    float2 _6315 = float2(float(_6308.x), float(_6308.y));
                    float3 _6316;
                    if (dot(eye, eye) > 0.0)
                    {
                        _6316 = fast::normalize(reflect(-eye, normal));
                    }
                    else
                    {
                        _6316 = normal;
                    }
                    float3 _6317;
                    if (draw.reflectionBoundsMin.w > 0.5)
                    {
                        float3 _6397;
                        do
                        {
                            float _6398;
                            if (abs(_6316.x) < 9.9999999747524270787835121154785e-07)
                            {
                                if (_6316.x < 0.0)
                                {
                                    _6398 = -9.9999999747524270787835121154785e-07;
                                }
                                else
                                {
                                    _6398 = 9.9999999747524270787835121154785e-07;
                                }
                            }
                            else
                            {
                                _6398 = _6316.x;
                            }
                            float _6399;
                            if (abs(_6316.y) < 9.9999999747524270787835121154785e-07)
                            {
                                if (_6316.y < 0.0)
                                {
                                    _6399 = -9.9999999747524270787835121154785e-07;
                                }
                                else
                                {
                                    _6399 = 9.9999999747524270787835121154785e-07;
                                }
                            }
                            else
                            {
                                _6399 = _6316.y;
                            }
                            float _6400;
                            if (abs(_6316.z) < 9.9999999747524270787835121154785e-07)
                            {
                                if (_6316.z < 0.0)
                                {
                                    _6400 = -9.9999999747524270787835121154785e-07;
                                }
                                else
                                {
                                    _6400 = 9.9999999747524270787835121154785e-07;
                                }
                            }
                            else
                            {
                                _6400 = _6316.z;
                            }
                            float3 _6438 = float3(_6398, _6399, _6400);
                            float3 _6443 = precise::max((draw.reflectionBoundsMin.xyz - in.input_worldPosition) / _6438, (draw.reflectionBoundsMax.xyz - in.input_worldPosition) / _6438);
                            float _6448 = precise::min(precise::min(_6443.x, _6443.y), _6443.z);
                            if (_6448 <= 0.0)
                            {
                                _6397 = _6316;
                                break;
                            }
                            float3 _6454 = (in.input_worldPosition + (_6316 * _6448)) - draw.reflectionOrigin.xyz;
                            float3 _6401;
                            if (dot(_6454, _6454) > 1.0000000133514319600180897396058e-10)
                            {
                                _6401 = fast::normalize(_6454);
                            }
                            else
                            {
                                _6401 = _6316;
                            }
                            _6397 = _6401;
                            break;
                        } while(false);
                        _6317 = _6397;
                    }
                    else
                    {
                        _6317 = _6316;
                    }
                    float3 _6318;
                    if (abs(_6317.y) < 0.89999997615814208984375)
                    {
                        _6318 = float3(0.0, 1.0, 0.0);
                    }
                    else
                    {
                        _6318 = float3(1.0, 0.0, 0.0);
                    }
                    float3 _6350 = fast::normalize(cross(_6318, _6317));
                    float _6353 = roughness * roughness;
                    float2 _6464;
                    if (draw.clusterParams.z > 0.5)
                    {
                        float3 _6498 = abs(_6317);
                        float _6499 = _6498.x;
                        float _6500 = _6498.y;
                        bool _6492;
                        if (_6499 >= _6500)
                        {
                            _6492 = _6499 >= _6498.z;
                        }
                        else
                        {
                            _6492 = false;
                        }
                        int _6493;
                        float _6494;
                        float2 _6495;
                        if (_6492)
                        {
                            bool _6551 = _6317.x >= 0.0;
                            if (_6551)
                            {
                                _6493 = 0;
                            }
                            else
                            {
                                _6493 = 1;
                            }
                            if (_6551)
                            {
                                _6494 = -_6317.z;
                            }
                            else
                            {
                                _6494 = _6317.z;
                            }
                            _6495 = float2(_6494, -_6317.y) / float2(precise::max(_6499, 9.9999999747524270787835121154785e-07));
                        }
                        else
                        {
                            float _6509 = _6498.z;
                            if (_6500 >= _6509)
                            {
                                bool _6532 = _6317.y >= 0.0;
                                if (_6532)
                                {
                                    _6493 = 2;
                                }
                                else
                                {
                                    _6493 = 3;
                                }
                                if (_6532)
                                {
                                    _6494 = _6317.z;
                                }
                                else
                                {
                                    _6494 = -_6317.z;
                                }
                                _6495 = float2(_6317.x, _6494) / float2(precise::max(_6500, 9.9999999747524270787835121154785e-07));
                            }
                            else
                            {
                                bool _6513 = _6317.z >= 0.0;
                                if (_6513)
                                {
                                    _6493 = 4;
                                }
                                else
                                {
                                    _6493 = 5;
                                }
                                if (_6513)
                                {
                                    _6494 = _6317.x;
                                }
                                else
                                {
                                    _6494 = -_6317.x;
                                }
                                _6495 = float2(_6494, -_6317.y) / float2(precise::max(_6509, 9.9999999747524270787835121154785e-07));
                            }
                        }
                        float2 _6571 = float2(0.5) / precise::max(_6315 * float2(0.3333333432674407958984375, 0.5), float2(1.0));
                        float2 _6587 = (fast::clamp((_6495 * 0.5) + float2(0.5), _6571, float2(1.0) - _6571) + float2(float(_6493 - 3 * (_6493 / 3)), float(_6493 / 3))) * float2(0.3333333432674407958984375, 0.5);
                        float _6589 = _6587.y;
                        _6464 = float2(_6587.x, mix(_6589, 1.0 - _6589, draw.environment.data[21].w));
                    }
                    else
                    {
                        float _6488 = acos(fast::clamp(_6317.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                        _6464 = float2(fract(precise::atan2(_6317.z, _6317.x) * 0.15915493667125701904296875), mix(_6488, 1.0 - _6488, draw.environment.data[21].w));
                    }
                    float3 _6356 = _6350 * _6353;
                    float3 _6359 = fast::normalize(_6317 + _6356);
                    float2 _6593;
                    if (draw.clusterParams.z > 0.5)
                    {
                        float3 _6627 = abs(_6359);
                        float _6628 = _6627.x;
                        float _6629 = _6627.y;
                        bool _6621;
                        if (_6628 >= _6629)
                        {
                            _6621 = _6628 >= _6627.z;
                        }
                        else
                        {
                            _6621 = false;
                        }
                        int _6622;
                        float _6623;
                        float2 _6624;
                        if (_6621)
                        {
                            bool _6680 = _6359.x >= 0.0;
                            if (_6680)
                            {
                                _6622 = 0;
                            }
                            else
                            {
                                _6622 = 1;
                            }
                            if (_6680)
                            {
                                _6623 = -_6359.z;
                            }
                            else
                            {
                                _6623 = _6359.z;
                            }
                            _6624 = float2(_6623, -_6359.y) / float2(precise::max(_6628, 9.9999999747524270787835121154785e-07));
                        }
                        else
                        {
                            float _6638 = _6627.z;
                            if (_6629 >= _6638)
                            {
                                bool _6661 = _6359.y >= 0.0;
                                if (_6661)
                                {
                                    _6622 = 2;
                                }
                                else
                                {
                                    _6622 = 3;
                                }
                                if (_6661)
                                {
                                    _6623 = _6359.z;
                                }
                                else
                                {
                                    _6623 = -_6359.z;
                                }
                                _6624 = float2(_6359.x, _6623) / float2(precise::max(_6629, 9.9999999747524270787835121154785e-07));
                            }
                            else
                            {
                                bool _6642 = _6359.z >= 0.0;
                                if (_6642)
                                {
                                    _6622 = 4;
                                }
                                else
                                {
                                    _6622 = 5;
                                }
                                if (_6642)
                                {
                                    _6623 = _6359.x;
                                }
                                else
                                {
                                    _6623 = -_6359.x;
                                }
                                _6624 = float2(_6623, -_6359.y) / float2(precise::max(_6638, 9.9999999747524270787835121154785e-07));
                            }
                        }
                        float2 _6700 = float2(0.5) / precise::max(_6315 * float2(0.3333333432674407958984375, 0.5), float2(1.0));
                        float2 _6716 = (fast::clamp((_6624 * 0.5) + float2(0.5), _6700, float2(1.0) - _6700) + float2(float(_6622 - 3 * (_6622 / 3)), float(_6622 / 3))) * float2(0.3333333432674407958984375, 0.5);
                        float _6718 = _6716.y;
                        _6593 = float2(_6716.x, mix(_6718, 1.0 - _6718, draw.environment.data[21].w));
                    }
                    else
                    {
                        float _6617 = acos(fast::clamp(_6359.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                        _6593 = float2(fract(precise::atan2(_6359.z, _6359.x) * 0.15915493667125701904296875), mix(_6617, 1.0 - _6617, draw.environment.data[21].w));
                    }
                    float3 _6363 = fast::normalize(_6317 - _6356);
                    float2 _6722;
                    if (draw.clusterParams.z > 0.5)
                    {
                        float3 _6756 = abs(_6363);
                        float _6757 = _6756.x;
                        float _6758 = _6756.y;
                        bool _6750;
                        if (_6757 >= _6758)
                        {
                            _6750 = _6757 >= _6756.z;
                        }
                        else
                        {
                            _6750 = false;
                        }
                        int _6751;
                        float _6752;
                        float2 _6753;
                        if (_6750)
                        {
                            bool _6809 = _6363.x >= 0.0;
                            if (_6809)
                            {
                                _6751 = 0;
                            }
                            else
                            {
                                _6751 = 1;
                            }
                            if (_6809)
                            {
                                _6752 = -_6363.z;
                            }
                            else
                            {
                                _6752 = _6363.z;
                            }
                            _6753 = float2(_6752, -_6363.y) / float2(precise::max(_6757, 9.9999999747524270787835121154785e-07));
                        }
                        else
                        {
                            float _6767 = _6756.z;
                            if (_6758 >= _6767)
                            {
                                bool _6790 = _6363.y >= 0.0;
                                if (_6790)
                                {
                                    _6751 = 2;
                                }
                                else
                                {
                                    _6751 = 3;
                                }
                                if (_6790)
                                {
                                    _6752 = _6363.z;
                                }
                                else
                                {
                                    _6752 = -_6363.z;
                                }
                                _6753 = float2(_6363.x, _6752) / float2(precise::max(_6758, 9.9999999747524270787835121154785e-07));
                            }
                            else
                            {
                                bool _6771 = _6363.z >= 0.0;
                                if (_6771)
                                {
                                    _6751 = 4;
                                }
                                else
                                {
                                    _6751 = 5;
                                }
                                if (_6771)
                                {
                                    _6752 = _6363.x;
                                }
                                else
                                {
                                    _6752 = -_6363.x;
                                }
                                _6753 = float2(_6752, -_6363.y) / float2(precise::max(_6767, 9.9999999747524270787835121154785e-07));
                            }
                        }
                        float2 _6829 = float2(0.5) / precise::max(_6315 * float2(0.3333333432674407958984375, 0.5), float2(1.0));
                        float2 _6845 = (fast::clamp((_6753 * 0.5) + float2(0.5), _6829, float2(1.0) - _6829) + float2(float(_6751 - 3 * (_6751 / 3)), float(_6751 / 3))) * float2(0.3333333432674407958984375, 0.5);
                        float _6847 = _6845.y;
                        _6722 = float2(_6845.x, mix(_6847, 1.0 - _6847, draw.environment.data[21].w));
                    }
                    else
                    {
                        float _6746 = acos(fast::clamp(_6363.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                        _6722 = float2(fract(precise::atan2(_6363.z, _6363.x) * 0.15915493667125701904296875), mix(_6746, 1.0 - _6746, draw.environment.data[21].w));
                    }
                    float3 _6366 = cross(_6317, _6350) * _6353;
                    float3 _6369 = fast::normalize(_6317 + _6366);
                    float2 _6851;
                    if (draw.clusterParams.z > 0.5)
                    {
                        float3 _6885 = abs(_6369);
                        float _6886 = _6885.x;
                        float _6887 = _6885.y;
                        bool _6879;
                        if (_6886 >= _6887)
                        {
                            _6879 = _6886 >= _6885.z;
                        }
                        else
                        {
                            _6879 = false;
                        }
                        int _6880;
                        float _6881;
                        float2 _6882;
                        if (_6879)
                        {
                            bool _6938 = _6369.x >= 0.0;
                            if (_6938)
                            {
                                _6880 = 0;
                            }
                            else
                            {
                                _6880 = 1;
                            }
                            if (_6938)
                            {
                                _6881 = -_6369.z;
                            }
                            else
                            {
                                _6881 = _6369.z;
                            }
                            _6882 = float2(_6881, -_6369.y) / float2(precise::max(_6886, 9.9999999747524270787835121154785e-07));
                        }
                        else
                        {
                            float _6896 = _6885.z;
                            if (_6887 >= _6896)
                            {
                                bool _6919 = _6369.y >= 0.0;
                                if (_6919)
                                {
                                    _6880 = 2;
                                }
                                else
                                {
                                    _6880 = 3;
                                }
                                if (_6919)
                                {
                                    _6881 = _6369.z;
                                }
                                else
                                {
                                    _6881 = -_6369.z;
                                }
                                _6882 = float2(_6369.x, _6881) / float2(precise::max(_6887, 9.9999999747524270787835121154785e-07));
                            }
                            else
                            {
                                bool _6900 = _6369.z >= 0.0;
                                if (_6900)
                                {
                                    _6880 = 4;
                                }
                                else
                                {
                                    _6880 = 5;
                                }
                                if (_6900)
                                {
                                    _6881 = _6369.x;
                                }
                                else
                                {
                                    _6881 = -_6369.x;
                                }
                                _6882 = float2(_6881, -_6369.y) / float2(precise::max(_6896, 9.9999999747524270787835121154785e-07));
                            }
                        }
                        float2 _6958 = float2(0.5) / precise::max(_6315 * float2(0.3333333432674407958984375, 0.5), float2(1.0));
                        float2 _6974 = (fast::clamp((_6882 * 0.5) + float2(0.5), _6958, float2(1.0) - _6958) + float2(float(_6880 - 3 * (_6880 / 3)), float(_6880 / 3))) * float2(0.3333333432674407958984375, 0.5);
                        float _6976 = _6974.y;
                        _6851 = float2(_6974.x, mix(_6976, 1.0 - _6976, draw.environment.data[21].w));
                    }
                    else
                    {
                        float _6875 = acos(fast::clamp(_6369.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                        _6851 = float2(fract(precise::atan2(_6369.z, _6369.x) * 0.15915493667125701904296875), mix(_6875, 1.0 - _6875, draw.environment.data[21].w));
                    }
                    float3 _6374 = fast::normalize(_6317 - _6366);
                    float2 _6980;
                    if (draw.clusterParams.z > 0.5)
                    {
                        float3 _7014 = abs(_6374);
                        float _7015 = _7014.x;
                        float _7016 = _7014.y;
                        bool _7008;
                        if (_7015 >= _7016)
                        {
                            _7008 = _7015 >= _7014.z;
                        }
                        else
                        {
                            _7008 = false;
                        }
                        int _7009;
                        float _7010;
                        float2 _7011;
                        if (_7008)
                        {
                            bool _7067 = _6374.x >= 0.0;
                            if (_7067)
                            {
                                _7009 = 0;
                            }
                            else
                            {
                                _7009 = 1;
                            }
                            if (_7067)
                            {
                                _7010 = -_6374.z;
                            }
                            else
                            {
                                _7010 = _6374.z;
                            }
                            _7011 = float2(_7010, -_6374.y) / float2(precise::max(_7015, 9.9999999747524270787835121154785e-07));
                        }
                        else
                        {
                            float _7025 = _7014.z;
                            if (_7016 >= _7025)
                            {
                                bool _7048 = _6374.y >= 0.0;
                                if (_7048)
                                {
                                    _7009 = 2;
                                }
                                else
                                {
                                    _7009 = 3;
                                }
                                if (_7048)
                                {
                                    _7010 = _6374.z;
                                }
                                else
                                {
                                    _7010 = -_6374.z;
                                }
                                _7011 = float2(_6374.x, _7010) / float2(precise::max(_7016, 9.9999999747524270787835121154785e-07));
                            }
                            else
                            {
                                bool _7029 = _6374.z >= 0.0;
                                if (_7029)
                                {
                                    _7009 = 4;
                                }
                                else
                                {
                                    _7009 = 5;
                                }
                                if (_7029)
                                {
                                    _7010 = _6374.x;
                                }
                                else
                                {
                                    _7010 = -_6374.x;
                                }
                                _7011 = float2(_7010, -_6374.y) / float2(precise::max(_7025, 9.9999999747524270787835121154785e-07));
                            }
                        }
                        float2 _7087 = float2(0.5) / precise::max(_6315 * float2(0.3333333432674407958984375, 0.5), float2(1.0));
                        float2 _7103 = (fast::clamp((_7011 * 0.5) + float2(0.5), _7087, float2(1.0) - _7087) + float2(float(_7009 - 3 * (_7009 / 3)), float(_7009 / 3))) * float2(0.3333333432674407958984375, 0.5);
                        float _7105 = _7103.y;
                        _6980 = float2(_7103.x, mix(_7105, 1.0 - _7105, draw.environment.data[21].w));
                    }
                    else
                    {
                        float _7004 = acos(fast::clamp(_6374.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                        _6980 = float2(fract(precise::atan2(_6374.z, _6374.x) * 0.15915493667125701904296875), mix(_7004, 1.0 - _7004, draw.environment.data[21].w));
                    }
                    float3 _6378 = mix(float3(0.039999999105930328369140625), albedo, float3(metallic));
                    reflected = reflected_2 + (((mix(specularImage.sample(specularImageSmplr, _6464, level(0.0)).xyz, (((specularImage.sample(specularImageSmplr, _6593, level(0.0)).xyz + specularImage.sample(specularImageSmplr, _6722, level(0.0)).xyz) + specularImage.sample(specularImageSmplr, _6851, level(0.0)).xyz) + specularImage.sample(specularImageSmplr, _6980, level(0.0)).xyz) * 0.25, float3(_6353 * 0.800000011920928955078125)) * (_6378 + ((precise::max(float3(1.0 - roughness), _6378) - _6378) * powr(1.0 - precise::max(dot(normal, eye), 0.0), 5.0)))) * draw.reflectionOrigin.w) * (ambientOcclusion * _6280));
                }
                else
                {
                    reflected = reflected_2;
                }
                if (_6280 < 1.0)
                {
                    directionalShadow = draw.environment.data[21].z > 0.0;
                }
                else
                {
                    directionalShadow = false;
                }
                if (directionalShadow)
                {
                    float3 _7109;
                    if (dot(eye, eye) > 0.0)
                    {
                        _7109 = fast::normalize(reflect(-eye, normal));
                    }
                    else
                    {
                        _7109 = normal;
                    }
                    float3 _7110;
                    if (abs(_7109.y) < 0.89999997615814208984375)
                    {
                        _7110 = float3(0.0, 1.0, 0.0);
                    }
                    else
                    {
                        _7110 = float3(1.0, 0.0, 0.0);
                    }
                    float3 _7131 = fast::normalize(cross(_7110, _7109));
                    float _7134 = roughness * roughness;
                    float _7206 = acos(fast::clamp(_7109.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    float3 _7141 = _7131 * _7134;
                    float3 _7144 = fast::normalize(_7109 + _7141);
                    float _7220 = acos(fast::clamp(_7144.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    float3 _7152 = fast::normalize(_7109 - _7141);
                    float _7234 = acos(fast::clamp(_7152.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    float3 _7159 = cross(_7109, _7131) * _7134;
                    float3 _7162 = fast::normalize(_7109 + _7159);
                    float _7248 = acos(fast::clamp(_7162.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    float3 _7171 = fast::normalize(_7109 - _7159);
                    float _7262 = acos(fast::clamp(_7171.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    float3 _7179 = mix(float3(0.039999999105930328369140625), albedo, float3(metallic));
                    float3 _7194 = mix(specularImage.sample(specularImageSmplr, float2(fract(precise::atan2(_7109.z, _7109.x) * 0.15915493667125701904296875), mix(_7206, 1.0 - _7206, draw.environment.data[21].w))).xyz, (((specularImage.sample(specularImageSmplr, float2(fract(precise::atan2(_7144.z, _7144.x) * 0.15915493667125701904296875), mix(_7220, 1.0 - _7220, draw.environment.data[21].w))).xyz + specularImage.sample(specularImageSmplr, float2(fract(precise::atan2(_7152.z, _7152.x) * 0.15915493667125701904296875), mix(_7234, 1.0 - _7234, draw.environment.data[21].w))).xyz) + specularImage.sample(specularImageSmplr, float2(fract(precise::atan2(_7162.z, _7162.x) * 0.15915493667125701904296875), mix(_7248, 1.0 - _7248, draw.environment.data[21].w))).xyz) + specularImage.sample(specularImageSmplr, float2(fract(precise::atan2(_7171.z, _7171.x) * 0.15915493667125701904296875), mix(_7262, 1.0 - _7262, draw.environment.data[21].w))).xyz) * 0.25, float3(_7134 * 0.800000011920928955078125)) * (_7179 + ((precise::max(float3(1.0 - roughness), _7179) - _7179) * powr(1.0 - precise::max(dot(normal, eye), 0.0), 5.0)));
                    reflected += ((_7194 * draw.environment.data[21].z) * (ambientOcclusion * (1.0 - _6280)));
                }
            }
            else
            {
                if (draw.environment.data[21].z > 0.0)
                {
                    float3 _6122;
                    if (dot(eye, eye) > 0.0)
                    {
                        _6122 = fast::normalize(reflect(-eye, normal));
                    }
                    else
                    {
                        _6122 = normal;
                    }
                    float3 _6123;
                    if (abs(_6122.y) < 0.89999997615814208984375)
                    {
                        _6123 = float3(0.0, 1.0, 0.0);
                    }
                    else
                    {
                        _6123 = float3(1.0, 0.0, 0.0);
                    }
                    float3 _6144 = fast::normalize(cross(_6123, _6122));
                    float _6147 = roughness * roughness;
                    float _6219 = acos(fast::clamp(_6122.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    float3 _6154 = _6144 * _6147;
                    float3 _6157 = fast::normalize(_6122 + _6154);
                    float _6233 = acos(fast::clamp(_6157.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    float3 _6165 = fast::normalize(_6122 - _6154);
                    float _6247 = acos(fast::clamp(_6165.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    float3 _6172 = cross(_6122, _6144) * _6147;
                    float3 _6175 = fast::normalize(_6122 + _6172);
                    float _6261 = acos(fast::clamp(_6175.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    float3 _6184 = fast::normalize(_6122 - _6172);
                    float _6275 = acos(fast::clamp(_6184.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    float3 _6192 = mix(float3(0.039999999105930328369140625), albedo, float3(metallic));
                    float3 _6207 = mix(specularImage.sample(specularImageSmplr, float2(fract(precise::atan2(_6122.z, _6122.x) * 0.15915493667125701904296875), mix(_6219, 1.0 - _6219, draw.environment.data[21].w))).xyz, (((specularImage.sample(specularImageSmplr, float2(fract(precise::atan2(_6157.z, _6157.x) * 0.15915493667125701904296875), mix(_6233, 1.0 - _6233, draw.environment.data[21].w))).xyz + specularImage.sample(specularImageSmplr, float2(fract(precise::atan2(_6165.z, _6165.x) * 0.15915493667125701904296875), mix(_6247, 1.0 - _6247, draw.environment.data[21].w))).xyz) + specularImage.sample(specularImageSmplr, float2(fract(precise::atan2(_6175.z, _6175.x) * 0.15915493667125701904296875), mix(_6261, 1.0 - _6261, draw.environment.data[21].w))).xyz) + specularImage.sample(specularImageSmplr, float2(fract(precise::atan2(_6184.z, _6184.x) * 0.15915493667125701904296875), mix(_6275, 1.0 - _6275, draw.environment.data[21].w))).xyz) * 0.25, float3(_6147 * 0.800000011920928955078125)) * (_6192 + ((precise::max(float3(1.0 - roughness), _6192) - _6192) * powr(1.0 - precise::max(dot(normal, eye), 0.0), 5.0)));
                    reflected = reflected_2 + ((_6207 * draw.environment.data[21].z) * ambientOcclusion);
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
            float3 _2614 = in.input_worldPosition - float4(draw.shadowView[3][0], draw.shadowView[3][1], draw.shadowView[3][2], _9188).xyz;
            uint2 _7842 = uint2(shadowImage.get_width(), shadowImage.get_height());
            float3 _7851;
            do
            {
                float3 _7859 = abs(_2614);
                float _7860 = _7859.x;
                float _7861 = _7859.y;
                bool _7852;
                if (_7860 >= _7861)
                {
                    _7852 = _7860 >= _7859.z;
                }
                else
                {
                    _7852 = false;
                }
                int _7853;
                float _7854;
                float3 _7855;
                if (_7852)
                {
                    bool _7906 = _2614.x >= 0.0;
                    if (_7906)
                    {
                        _7853 = 0;
                    }
                    else
                    {
                        _7853 = 1;
                    }
                    if (_7906)
                    {
                        _7854 = _2614.z;
                    }
                    else
                    {
                        _7854 = -_2614.z;
                    }
                    _7855 = float3(_7854, _2614.y, _7860);
                }
                else
                {
                    float _7870 = _7859.z;
                    if (_7861 >= _7870)
                    {
                        bool _7889 = _2614.y >= 0.0;
                        if (_7889)
                        {
                            _7853 = 2;
                        }
                        else
                        {
                            _7853 = 3;
                        }
                        if (_7889)
                        {
                            _7854 = -_2614.z;
                        }
                        else
                        {
                            _7854 = _2614.z;
                        }
                        _7855 = float3(-_2614.x, _7854, _7861);
                    }
                    else
                    {
                        bool _7874 = _2614.z >= 0.0;
                        if (_7874)
                        {
                            _7853 = 4;
                        }
                        else
                        {
                            _7853 = 5;
                        }
                        if (_7874)
                        {
                            _7854 = -_2614.x;
                        }
                        else
                        {
                            _7854 = _2614.x;
                        }
                        _7855 = float3(_7854, _2614.y, _7870);
                    }
                }
                float4 _7980 = float4(_9188, _9188, _9188, draw.shadowView[0][3]);
                float _7921 = _7980.w;
                float4 _7999 = float4(_9188, _9188, _9188, draw.shadowView[1][3]);
                float _7923 = _7999.w;
                if (_7855.z < _7921)
                {
                    _7852 = true;
                }
                else
                {
                    _7852 = _7855.z > _7923;
                }
                if (_7852)
                {
                    _7851 = float3(0.0, 0.0, -1.0);
                    break;
                }
                float2 _7934 = float2(1.5, 1.0) / float2(float(_7842.x), float(_7842.y));
                _7851 = float3((fast::clamp(((_7855.xy * float2(0.5, -0.5)) / float2(_7855.z)) + float2(0.5), _7934, float2(1.0) - _7934) + float2(float(_7853 - 3 * (_7853 / 3)), float(_7853 / 3))) * float2(0.3333333432674407958984375, 0.5), (_7923 / (_7923 - _7921)) * (1.0 - (_7921 / _7855.z)));
                break;
            } while(false);
            float2 _43;
            if (draw.options.z > 0.0)
            {
                _43 = float2(_7851.x, 1.0 - _7851.y);
            }
            else
            {
                _43 = _7851.xy;
            }
            if ((_7851.z - draw.shadow.x) > dot(shadowImage.sample(shadowImageSmplr, _43, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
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
                float4x4 _7346 = transpose(float4x4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                float4x4 _7350 = transpose(float4x4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                float4x4 _7354 = transpose(float4x4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                uint2 _7361 = uint2(shadowImage.get_width(), shadowImage.get_height());
                float2 _7368 = float2(float(_7361.x), float(_7361.y));
                float _7370;
                do
                {
                    int _7384 = int(draw.cascadeShadow.data[13].x);
                    if (_7384 < 2)
                    {
                        _7370 = 1.0;
                        break;
                    }
                    int _7371 = 0;
                    int _7372;
                    float4x4 _7373;
                    bool _7374;
                    float _7375;
                    bool _7376;
                    bool _7377;
                    bool _7378;
                    for (;;)
                    {
                        if (!(_7371 < 3))
                        {
                            _7372 = -1;
                            _7375 = 0.0;
                            break;
                        }
                        if (_7371 >= _7384)
                        {
                            _7372 = -1;
                            _7375 = 0.0;
                            break;
                        }
                        if (_7371 == 0)
                        {
                            _7373 = _7346;
                        }
                        else
                        {
                            if (_7371 == 1)
                            {
                                _7373 = _7350;
                            }
                            else
                            {
                                _7373 = _7354;
                            }
                        }
                        float4 _7412 = float4(in.input_worldPosition, 1.0) * _7373;
                        float _7414 = _7412.w;
                        float3 _7416 = _7412.xyz / float3(_7414);
                        if (_7414 > 0.0)
                        {
                            _7374 = abs(_7416.x) <= 1.0;
                        }
                        else
                        {
                            _7374 = false;
                        }
                        if (_7374)
                        {
                            _7376 = abs(_7416.y) <= 1.0;
                        }
                        else
                        {
                            _7376 = false;
                        }
                        if (_7376)
                        {
                            _7377 = _7416.z >= 0.0;
                        }
                        else
                        {
                            _7377 = false;
                        }
                        if (_7377)
                        {
                            _7378 = _7416.z <= 1.0;
                        }
                        else
                        {
                            _7378 = false;
                        }
                        if (_7378)
                        {
                            _7372 = _7371;
                            _7375 = precise::max(abs(_7416.x), abs(_7416.y));
                            break;
                        }
                        _7371++;
                        continue;
                    }
                    if (_7372 < 0)
                    {
                        _7370 = 1.0;
                        break;
                    }
                    float _7464 = draw.cascadeShadow.data[14].z / float(_7384);
                    bool _7466 = draw.cascadeShadow.data[13].w > 0.5;
                    if (_7372 == 0)
                    {
                        _7373 = _7346;
                    }
                    else
                    {
                        if (_7372 == 1)
                        {
                            _7373 = _7350;
                        }
                        else
                        {
                            _7373 = _7354;
                        }
                    }
                    float4 _7484 = float4(draw.cascadeShadow.data[14].x + (float(_7372) * _7464), draw.cascadeShadow.data[14].y, _7464, draw.cascadeShadow.data[14].w);
                    float _7522;
                    do
                    {
                        float4 _7535 = float4(in.input_worldPosition, 1.0) * _7373;
                        float _7537 = _7535.w;
                        float3 _7523 = _7535.xyz / float3(_7537);
                        bool _7524;
                        if (_7537 <= 0.0)
                        {
                            _7524 = true;
                        }
                        else
                        {
                            _7524 = abs(_7523.x) > 1.0;
                        }
                        if (_7524)
                        {
                            _7524 = true;
                        }
                        else
                        {
                            _7524 = abs(_7523.y) > 1.0;
                        }
                        if (_7524)
                        {
                            _7524 = true;
                        }
                        else
                        {
                            _7524 = _7523.z < 0.0;
                        }
                        if (_7524)
                        {
                            _7524 = true;
                        }
                        else
                        {
                            _7524 = _7523.z > 1.0;
                        }
                        if (_7524)
                        {
                            _7522 = 1.0;
                            break;
                        }
                        float3 _7573 = _7523;
                        float2 _7577 = (_7573.xy * float2(0.5, -0.5)) + float2(0.5);
                        float3 _9131 = _7573;
                        _9131.x = _7577.x;
                        _9131.y = _7577.y;
                        _7523 = _9131;
                        float2 _7583 = _7484.zw * _7368;
                        int _7525;
                        if (_7466)
                        {
                            _7525 = 1;
                        }
                        else
                        {
                            _7525 = 0;
                        }
                        int _7588 = -_7525;
                        int _7526 = _7588;
                        float _7527 = 0.0;
                        float _7530;
                        for (;;)
                        {
                            if (!(_7526 <= _7525))
                            {
                                break;
                            }
                            int _7528 = _7588;
                            for (;;)
                            {
                                if (!(_7528 <= _7525))
                                {
                                    break;
                                }
                                float2 _7621 = _7484.xy + (fast::clamp((_7523.xy * _7583) + float2(float(_7528), float(_7526)), float2(0.5), _7583 - float2(0.5)) / _7368);
                                float _7623 = _7621.y;
                                _7621.y = mix(_7623, 1.0 - _7623, draw.options.z);
                                if ((_7523.z - draw.cascadeShadow.data[13].y) > dot(shadowImage.sample(shadowImageSmplr, _7621, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    _7530 = 1.0;
                                }
                                else
                                {
                                    _7530 = 0.0;
                                }
                                _7528++;
                                _7527 += _7530;
                                continue;
                            }
                            _7526++;
                            continue;
                        }
                        float _7654 = _7527;
                        if (_7525 == 1)
                        {
                            _7527 = 9.0;
                        }
                        else
                        {
                            _7527 = 1.0;
                        }
                        _7522 = 1.0 - ((draw.cascadeShadow.data[13].z * _7654) / _7527);
                        break;
                    } while(false);
                    if (draw.cascadeShadow.data[12].w > 0.0)
                    {
                        _7374 = (_7372 + 1) < _7384;
                    }
                    else
                    {
                        _7374 = false;
                    }
                    if (_7374)
                    {
                        float _7501 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _7375);
                        if (_7501 > 0.0)
                        {
                            int _7505 = _7372 + 1;
                            float4x4 _7379;
                            if (_7505 == 1)
                            {
                                _7379 = _7350;
                            }
                            else
                            {
                                _7379 = _7354;
                            }
                            float4 _7513 = float4(draw.cascadeShadow.data[14].x + (float(_7505) * _7464), draw.cascadeShadow.data[14].y, _7464, draw.cascadeShadow.data[14].w);
                            float _7670;
                            do
                            {
                                float4 _7683 = float4(in.input_worldPosition, 1.0) * _7379;
                                float _7685 = _7683.w;
                                float3 _7671 = _7683.xyz / float3(_7685);
                                bool _7672;
                                if (_7685 <= 0.0)
                                {
                                    _7672 = true;
                                }
                                else
                                {
                                    _7672 = abs(_7671.x) > 1.0;
                                }
                                if (_7672)
                                {
                                    _7672 = true;
                                }
                                else
                                {
                                    _7672 = abs(_7671.y) > 1.0;
                                }
                                if (_7672)
                                {
                                    _7672 = true;
                                }
                                else
                                {
                                    _7672 = _7671.z < 0.0;
                                }
                                if (_7672)
                                {
                                    _7672 = true;
                                }
                                else
                                {
                                    _7672 = _7671.z > 1.0;
                                }
                                if (_7672)
                                {
                                    _7670 = 1.0;
                                    break;
                                }
                                float3 _7721 = _7671;
                                float2 _7725 = (_7721.xy * float2(0.5, -0.5)) + float2(0.5);
                                float3 _9137 = _7721;
                                _9137.x = _7725.x;
                                _9137.y = _7725.y;
                                _7671 = _9137;
                                float2 _7731 = _7513.zw * _7368;
                                int _7673;
                                if (_7466)
                                {
                                    _7673 = 1;
                                }
                                else
                                {
                                    _7673 = 0;
                                }
                                int _7736 = -_7673;
                                int _7674 = _7736;
                                float _7675 = 0.0;
                                float _7678;
                                for (;;)
                                {
                                    if (!(_7674 <= _7673))
                                    {
                                        break;
                                    }
                                    int _7676 = _7736;
                                    for (;;)
                                    {
                                        if (!(_7676 <= _7673))
                                        {
                                            break;
                                        }
                                        float2 _7769 = _7513.xy + (fast::clamp((_7671.xy * _7731) + float2(float(_7676), float(_7674)), float2(0.5), _7731 - float2(0.5)) / _7368);
                                        float _7771 = _7769.y;
                                        _7769.y = mix(_7771, 1.0 - _7771, draw.options.z);
                                        if ((_7671.z - draw.cascadeShadow.data[13].y) > dot(shadowImage.sample(shadowImageSmplr, _7769, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                        {
                                            _7678 = 1.0;
                                        }
                                        else
                                        {
                                            _7678 = 0.0;
                                        }
                                        _7676++;
                                        _7675 += _7678;
                                        continue;
                                    }
                                    _7674++;
                                    continue;
                                }
                                float _7802 = _7675;
                                if (_7673 == 1)
                                {
                                    _7675 = 9.0;
                                }
                                else
                                {
                                    _7675 = 1.0;
                                }
                                _7670 = 1.0 - ((draw.cascadeShadow.data[13].z * _7802) / _7675);
                                break;
                            } while(false);
                            _7370 = mix(_7522, _7670, _7501);
                            break;
                        }
                    }
                    _7370 = _7522;
                    break;
                } while(false);
                blocked = _7370;
            }
            else
            {
                if (directionalShadow)
                {
                    float4 _3353 = draw.shadowView * float4(in.input_worldPosition, 1.0);
                    float _3355 = _3353.w;
                    float3 q = _3353.xyz / float3(_3355);
                    if (_3355 > 0.0)
                    {
                        _36 = all(abs(q.xy) <= float2(1.0));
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
                        float2 _7271 = (q.xy * float2(0.5, -0.5)) + float2(0.5);
                        float2 _7266;
                        if (draw.options.z > 0.0)
                        {
                            _7266 = float2(_7271.x, 1.0 - _7271.y);
                        }
                        else
                        {
                            _7266 = _7271;
                        }
                        uint2 _7290 = uint2(shadowImage.get_width(), shadowImage.get_height());
                        float2 _3418 = float2(1.0) / float2(float(_7290.x), float(_7290.y));
                        if (draw.shadow.w == 3.0)
                        {
                            radius = 1;
                        }
                        else
                        {
                            radius = 0;
                        }
                        int _3428 = -radius;
                        y = _3428;
                        blocked = 0.0;
                        for (;;)
                        {
                            if (!(y <= radius))
                            {
                                break;
                            }
                            x = _3428;
                            for (;;)
                            {
                                if (!(x <= radius))
                                {
                                    break;
                                }
                                if ((q.z - draw.shadow.x) > dot(shadowImage.sample(shadowImageSmplr, (_7266 + (float2(float(x), float(y)) * _3418)), level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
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
        float3 toLight;
        bool caster;
        bool _47;
        float occlusion;
        float occlusion_1;
        float _8003;
        float _8053;
        float3 _8054;
        bool _8055;
        int _8056;
        float _8061;
        float3 _8233;
        bool _8234;
        int _8235;
        float _8236;
        float3 _8237;
        float _8454;
        int _8456;
        float4x4 _8457;
        bool _8458;
        float _8459;
        bool _8460;
        bool _8461;
        bool _8462;
        float4x4 _8463;
        float _8606;
        bool _8608;
        int _8609;
        float _8614;
        float _8754;
        bool _8756;
        int _8757;
        float _8762;
        float3 _8902;
        for (;;)
        {
            if (!(radius < int(draw.environment.data[0].w)))
            {
                break;
            }
            int _3511 = 2 * radius;
            int _3512 = 4 + _3511;
            bool _3516 = draw.environment.data[_3512].w > 0.0;
            if (_3516)
            {
                toLight = draw.environment.data[_3512].xyz - in.input_worldPosition;
            }
            else
            {
                toLight = draw.environment.data[_3512].xyz;
            }
            float _3527 = precise::max(length(toLight), 9.9999999747524270787835121154785e-07);
            if (_3516)
            {
                gain = precise::max(1.0 - (_3527 / draw.environment.data[_3512].w), 0.0);
            }
            else
            {
                gain = 1.0;
            }
            int _3545 = 5 + _3511;
            if (dot(draw.spotCones.data[radius].xyz, draw.spotCones.data[radius].xyz) > 0.0)
            {
                _8003 = smoothstep(draw.spotCones.data[radius].w, draw.environment.data[_3545].w, dot(-(toLight / float3(_3527)), draw.spotCones.data[radius].xyz));
            }
            else
            {
                _8003 = 1.0;
            }
            float gain_1 = gain * _8003;
            if (directionalShadow)
            {
                _36 = draw.environment.data[_3512].w == 0.0;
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
                    caster = _3516;
                }
                else
                {
                    caster = false;
                }
                if (caster)
                {
                    _47 = length(draw.environment.data[_3512].xyz - float4(draw.shadowView[3][0], draw.shadowView[3][1], draw.shadowView[3][2], _9188).xyz) < 9.9999997473787516355514526367188e-05;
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
            int _3632 = slot + 5;
            if (draw.boundShadow.data[_3632].z == 4.0)
            {
                _47 = true;
            }
            else
            {
                _47 = draw.boundShadow.data[_3632].z == 5.0;
            }
            if (_47)
            {
                float4x4 _8430 = transpose(float4x4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                float4x4 _8434 = transpose(float4x4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                float4x4 _8438 = transpose(float4x4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                uint2 _8445 = uint2(shadowImage.get_width(), shadowImage.get_height());
                float2 _8452 = float2(float(_8445.x), float(_8445.y));
                do
                {
                    int _8468 = int(draw.cascadeShadow.data[13].x);
                    if (_8468 < 2)
                    {
                        _8454 = 1.0;
                        break;
                    }
                    int _8455 = 0;
                    for (;;)
                    {
                        if (!(_8455 < 3))
                        {
                            _8456 = -1;
                            _8459 = 0.0;
                            break;
                        }
                        if (_8455 >= _8468)
                        {
                            _8456 = -1;
                            _8459 = 0.0;
                            break;
                        }
                        if (_8455 == 0)
                        {
                            _8457 = _8430;
                        }
                        else
                        {
                            if (_8455 == 1)
                            {
                                _8457 = _8434;
                            }
                            else
                            {
                                _8457 = _8438;
                            }
                        }
                        float4 _8496 = float4(in.input_worldPosition, 1.0) * _8457;
                        float _8498 = _8496.w;
                        float3 _8500 = _8496.xyz / float3(_8498);
                        if (_8498 > 0.0)
                        {
                            _8458 = abs(_8500.x) <= 1.0;
                        }
                        else
                        {
                            _8458 = false;
                        }
                        if (_8458)
                        {
                            _8460 = abs(_8500.y) <= 1.0;
                        }
                        else
                        {
                            _8460 = false;
                        }
                        if (_8460)
                        {
                            _8461 = _8500.z >= 0.0;
                        }
                        else
                        {
                            _8461 = false;
                        }
                        if (_8461)
                        {
                            _8462 = _8500.z <= 1.0;
                        }
                        else
                        {
                            _8462 = false;
                        }
                        if (_8462)
                        {
                            _8456 = _8455;
                            _8459 = precise::max(abs(_8500.x), abs(_8500.y));
                            break;
                        }
                        _8455++;
                        continue;
                    }
                    if (_8456 < 0)
                    {
                        _8454 = 1.0;
                        break;
                    }
                    float _8548 = draw.cascadeShadow.data[14].z / float(_8468);
                    bool _8550 = draw.cascadeShadow.data[13].w > 0.5;
                    if (_8456 == 0)
                    {
                        _8457 = _8430;
                    }
                    else
                    {
                        if (_8456 == 1)
                        {
                            _8457 = _8434;
                        }
                        else
                        {
                            _8457 = _8438;
                        }
                    }
                    float4 _8568 = float4(draw.cascadeShadow.data[14].x + (float(_8456) * _8548), draw.cascadeShadow.data[14].y, _8548, draw.cascadeShadow.data[14].w);
                    do
                    {
                        float4 _8619 = float4(in.input_worldPosition, 1.0) * _8457;
                        float _8621 = _8619.w;
                        float3 _8607 = _8619.xyz / float3(_8621);
                        if (_8621 <= 0.0)
                        {
                            _8608 = true;
                        }
                        else
                        {
                            _8608 = abs(_8607.x) > 1.0;
                        }
                        if (_8608)
                        {
                            _8608 = true;
                        }
                        else
                        {
                            _8608 = abs(_8607.y) > 1.0;
                        }
                        if (_8608)
                        {
                            _8608 = true;
                        }
                        else
                        {
                            _8608 = _8607.z < 0.0;
                        }
                        if (_8608)
                        {
                            _8608 = true;
                        }
                        else
                        {
                            _8608 = _8607.z > 1.0;
                        }
                        if (_8608)
                        {
                            _8606 = 1.0;
                            break;
                        }
                        float3 _8657 = _8607;
                        float2 _8661 = (_8657.xy * float2(0.5, -0.5)) + float2(0.5);
                        float3 _9177 = _8657;
                        _9177.x = _8661.x;
                        _9177.y = _8661.y;
                        _8607 = _9177;
                        float2 _8667 = _8568.zw * _8452;
                        if (_8550)
                        {
                            _8609 = 1;
                        }
                        else
                        {
                            _8609 = 0;
                        }
                        int _8672 = -_8609;
                        int _8610 = _8672;
                        float _8611 = 0.0;
                        for (;;)
                        {
                            if (!(_8610 <= _8609))
                            {
                                break;
                            }
                            int _8612 = _8672;
                            for (;;)
                            {
                                if (!(_8612 <= _8609))
                                {
                                    break;
                                }
                                float2 _8705 = _8568.xy + (fast::clamp((_8607.xy * _8667) + float2(float(_8612), float(_8610)), float2(0.5), _8667 - float2(0.5)) / _8452);
                                float _8707 = _8705.y;
                                _8705.y = mix(_8707, 1.0 - _8707, draw.options.z);
                                if ((_8607.z - draw.cascadeShadow.data[13].y) > dot(shadowImage.sample(shadowImageSmplr, _8705, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    _8614 = 1.0;
                                }
                                else
                                {
                                    _8614 = 0.0;
                                }
                                _8612++;
                                _8611 += _8614;
                                continue;
                            }
                            _8610++;
                            continue;
                        }
                        float _8738 = _8611;
                        if (_8609 == 1)
                        {
                            _8611 = 9.0;
                        }
                        else
                        {
                            _8611 = 1.0;
                        }
                        _8606 = 1.0 - ((draw.cascadeShadow.data[13].z * _8738) / _8611);
                        break;
                    } while(false);
                    if (draw.cascadeShadow.data[12].w > 0.0)
                    {
                        _8458 = (_8456 + 1) < _8468;
                    }
                    else
                    {
                        _8458 = false;
                    }
                    if (_8458)
                    {
                        float _8585 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _8459);
                        if (_8585 > 0.0)
                        {
                            int _8589 = _8456 + 1;
                            if (_8589 == 1)
                            {
                                _8463 = _8434;
                            }
                            else
                            {
                                _8463 = _8438;
                            }
                            float4 _8597 = float4(draw.cascadeShadow.data[14].x + (float(_8589) * _8548), draw.cascadeShadow.data[14].y, _8548, draw.cascadeShadow.data[14].w);
                            do
                            {
                                float4 _8767 = float4(in.input_worldPosition, 1.0) * _8463;
                                float _8769 = _8767.w;
                                float3 _8755 = _8767.xyz / float3(_8769);
                                if (_8769 <= 0.0)
                                {
                                    _8756 = true;
                                }
                                else
                                {
                                    _8756 = abs(_8755.x) > 1.0;
                                }
                                if (_8756)
                                {
                                    _8756 = true;
                                }
                                else
                                {
                                    _8756 = abs(_8755.y) > 1.0;
                                }
                                if (_8756)
                                {
                                    _8756 = true;
                                }
                                else
                                {
                                    _8756 = _8755.z < 0.0;
                                }
                                if (_8756)
                                {
                                    _8756 = true;
                                }
                                else
                                {
                                    _8756 = _8755.z > 1.0;
                                }
                                if (_8756)
                                {
                                    _8754 = 1.0;
                                    break;
                                }
                                float3 _8805 = _8755;
                                float2 _8809 = (_8805.xy * float2(0.5, -0.5)) + float2(0.5);
                                float3 _9183 = _8805;
                                _9183.x = _8809.x;
                                _9183.y = _8809.y;
                                _8755 = _9183;
                                float2 _8815 = _8597.zw * _8452;
                                if (_8550)
                                {
                                    _8757 = 1;
                                }
                                else
                                {
                                    _8757 = 0;
                                }
                                int _8820 = -_8757;
                                int _8758 = _8820;
                                float _8759 = 0.0;
                                for (;;)
                                {
                                    if (!(_8758 <= _8757))
                                    {
                                        break;
                                    }
                                    int _8760 = _8820;
                                    for (;;)
                                    {
                                        if (!(_8760 <= _8757))
                                        {
                                            break;
                                        }
                                        float2 _8853 = _8597.xy + (fast::clamp((_8755.xy * _8815) + float2(float(_8760), float(_8758)), float2(0.5), _8815 - float2(0.5)) / _8452);
                                        float _8855 = _8853.y;
                                        _8853.y = mix(_8855, 1.0 - _8855, draw.options.z);
                                        if ((_8755.z - draw.cascadeShadow.data[13].y) > dot(shadowImage.sample(shadowImageSmplr, _8853, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                        {
                                            _8762 = 1.0;
                                        }
                                        else
                                        {
                                            _8762 = 0.0;
                                        }
                                        _8760++;
                                        _8759 += _8762;
                                        continue;
                                    }
                                    _8758++;
                                    continue;
                                }
                                float _8886 = _8759;
                                if (_8757 == 1)
                                {
                                    _8759 = 9.0;
                                }
                                else
                                {
                                    _8759 = 1.0;
                                }
                                _8754 = 1.0 - ((draw.cascadeShadow.data[13].z * _8886) / _8759);
                                break;
                            } while(false);
                            _8454 = mix(_8606, _8754, _8585);
                            break;
                        }
                    }
                    _8454 = _8606;
                    break;
                } while(false);
                occlusion_1 = occlusion * _8454;
            }
            else
            {
                if (draw.boundShadow.data[_3632].z > 0.0)
                {
                    float4x4 _8037 = transpose(float4x4(draw.boundShadow.data[slot], draw.boundShadow.data[slot + 1], draw.boundShadow.data[slot + 2], draw.boundShadow.data[slot + 3]));
                    int _3666 = slot + 4;
                    uint2 _8044 = uint2(shadowImage.get_width(), shadowImage.get_height());
                    float2 _8051 = float2(float(_8044.x), float(_8044.y));
                    do
                    {
                        float2 _8066 = draw.boundShadow.data[_3666].zw * _8051;
                        if (draw.boundShadow.data[_3632].z == 2.0)
                        {
                            float3 _8121 = in.input_worldPosition - float4(_8037[0].w, _8037[1].w, _8037[2].w, _9188).xyz;
                            do
                            {
                                float3 _8241 = abs(_8121);
                                float _8242 = _8241.x;
                                float _8243 = _8241.y;
                                if (_8242 >= _8243)
                                {
                                    _8234 = _8242 >= _8241.z;
                                }
                                else
                                {
                                    _8234 = false;
                                }
                                if (_8234)
                                {
                                    bool _8288 = _8121.x >= 0.0;
                                    if (_8288)
                                    {
                                        _8235 = 0;
                                    }
                                    else
                                    {
                                        _8235 = 1;
                                    }
                                    if (_8288)
                                    {
                                        _8236 = _8121.z;
                                    }
                                    else
                                    {
                                        _8236 = -_8121.z;
                                    }
                                    _8237 = float3(_8236, _8121.y, _8242);
                                }
                                else
                                {
                                    float _8252 = _8241.z;
                                    if (_8243 >= _8252)
                                    {
                                        bool _8271 = _8121.y >= 0.0;
                                        if (_8271)
                                        {
                                            _8235 = 2;
                                        }
                                        else
                                        {
                                            _8235 = 3;
                                        }
                                        if (_8271)
                                        {
                                            _8236 = -_8121.z;
                                        }
                                        else
                                        {
                                            _8236 = _8121.z;
                                        }
                                        _8237 = float3(-_8121.x, _8236, _8243);
                                    }
                                    else
                                    {
                                        bool _8256 = _8121.z >= 0.0;
                                        if (_8256)
                                        {
                                            _8235 = 4;
                                        }
                                        else
                                        {
                                            _8235 = 5;
                                        }
                                        if (_8256)
                                        {
                                            _8236 = -_8121.x;
                                        }
                                        else
                                        {
                                            _8236 = _8121.x;
                                        }
                                        _8237 = float3(_8236, _8121.y, _8252);
                                    }
                                }
                                float4 _8362 = float4(_9188, _9188, _9188, _8037[3].x);
                                float _8303 = _8362.w;
                                float4 _8381 = float4(_9188, _9188, _9188, _8037[3].y);
                                float _8305 = _8381.w;
                                if (_8237.z < _8303)
                                {
                                    _8234 = true;
                                }
                                else
                                {
                                    _8234 = _8237.z > _8305;
                                }
                                if (_8234)
                                {
                                    _8233 = float3(0.0, 0.0, -1.0);
                                    break;
                                }
                                float2 _8316 = float2(1.5, 1.0) / _8066;
                                _8233 = float3((fast::clamp(((_8237.xy * float2(0.5, -0.5)) / float2(_8237.z)) + float2(0.5), _8316, float2(1.0) - _8316) + float2(float(_8235 - 3 * (_8235 / 3)), float(_8235 / 3))) * float2(0.3333333432674407958984375, 0.5), (_8305 / (_8305 - _8303)) * (1.0 - (_8303 / _8237.z)));
                                break;
                            } while(false);
                            _8054 = _8233;
                            if (_8233.z < 0.0)
                            {
                                _8053 = 1.0;
                                break;
                            }
                        }
                        else
                        {
                            float4 _8071 = float4(in.input_worldPosition, 1.0) * _8037;
                            float _8073 = _8071.w;
                            _8054 = _8071.xyz / float3(_8073);
                            if (_8073 <= 0.0)
                            {
                                _8055 = true;
                            }
                            else
                            {
                                _8055 = abs(_8054.x) > 1.0;
                            }
                            if (_8055)
                            {
                                _8055 = true;
                            }
                            else
                            {
                                _8055 = abs(_8054.y) > 1.0;
                            }
                            if (_8055)
                            {
                                _8055 = true;
                            }
                            else
                            {
                                _8055 = _8054.z < 0.0;
                            }
                            if (_8055)
                            {
                                _8055 = true;
                            }
                            else
                            {
                                _8055 = _8054.z > 1.0;
                            }
                            if (_8055)
                            {
                                _8053 = 1.0;
                                break;
                            }
                            float3 _8109 = _8054;
                            float2 _8113 = (_8109.xy * float2(0.5, -0.5)) + float2(0.5);
                            float3 _9159 = _8109;
                            _9159.x = _8113.x;
                            _9159.y = _8113.y;
                            _8054 = _9159;
                        }
                        if (draw.boundShadow.data[_3632].z == 3.0)
                        {
                            _8056 = 1;
                        }
                        else
                        {
                            _8056 = 0;
                        }
                        int _8133 = -_8056;
                        int _8057 = _8133;
                        float _8058 = 0.0;
                        for (;;)
                        {
                            if (!(_8057 <= _8056))
                            {
                                break;
                            }
                            int _8059 = _8133;
                            for (;;)
                            {
                                if (!(_8059 <= _8056))
                                {
                                    break;
                                }
                                float2 _8166 = draw.boundShadow.data[_3666].xy + (fast::clamp((_8054.xy * _8066) + float2(float(_8059), float(_8057)), float2(0.5), _8066 - float2(0.5)) / _8051);
                                float _8168 = _8166.y;
                                _8166.y = mix(_8168, 1.0 - _8168, draw.options.z);
                                if ((_8054.z - draw.boundShadow.data[_3632].x) > dot(shadowImage.sample(shadowImageSmplr, _8166, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    _8061 = 1.0;
                                }
                                else
                                {
                                    _8061 = 0.0;
                                }
                                _8059++;
                                _8058 += _8061;
                                continue;
                            }
                            _8057++;
                            continue;
                        }
                        float _8201 = _8058;
                        if (_8056 == 1)
                        {
                            _8058 = 9.0;
                        }
                        else
                        {
                            _8058 = 1.0;
                        }
                        _8053 = 1.0 - ((draw.boundShadow.data[_3632].y * _8201) / _8058);
                        break;
                    } while(false);
                    occlusion_1 = occlusion * _8053;
                }
                else
                {
                    occlusion_1 = occlusion;
                }
            }
            float3 radiance = ((draw.environment.data[_3545].xyz * gain_1) * gain_1) * occlusion_1;
            float3 direction = toLight / float3(_3527);
            if (draw.physical.x > 0.0)
            {
                do
                {
                    float _8907 = precise::max(dot(normal, direction), 0.0);
                    if (_8907 <= 0.0)
                    {
                        _8902 = float3(0.0);
                        break;
                    }
                    float _8912 = precise::max(dot(normal, eye), 0.001000000047497451305389404296875);
                    float3 _8913 = eye + direction;
                    float3 _8917 = _8913 * rsqrt(precise::max(dot(_8913, _8913), 9.9999999747524270787835121154785e-07));
                    float _8919 = precise::max(dot(normal, _8917), 0.0);
                    float _8922 = precise::max(roughness, 0.0900000035762786865234375);
                    float _8925 = ((_8922 * _8922) * _8922) * _8922;
                    float _8929 = ((_8919 * _8919) * (_8925 - 1.0)) + 1.0;
                    float _8934 = 1.0 - _8925;
                    float3 _8948 = mix(float3(0.039999999105930328369140625), albedo, float3(metallic));
                    float3 _8953 = _8948 + ((float3(1.0) - _8948) * powr(1.0 - fast::clamp(dot(eye, _8917), 0.0, 1.0), 5.0));
                    _8902 = (((((float3(1.0) - _8953) * albedo) * (1.0 - metallic)) * float3(0.3183098733425140380859375)) + ((_8953 * (_8925 / ((3.1415927410125732421875 * _8929) * _8929))) * (0.5 / precise::max((_8907 * sqrt(((_8912 * _8912) * _8934) + _8925)) + (_8912 * sqrt(((_8907 * _8907) * _8934) + _8925)), 9.9999997473787516355514526367188e-06)))) * _8907;
                    break;
                } while(false);
                reflected += (radiance * _8902);
            }
            else
            {
                light += (radiance * precise::max(dot(normal, direction), 0.0));
            }
            radius++;
            continue;
        }
        int _4027 = min(int(draw.clusterParams.x + 0.5), 248);
        float3 reflected_1;
        if (_4027 > 0)
        {
            int _4052 = max(int(float2(_9188, float(uint2(clusterDataImage.get_width(), clusterDataImage.get_height()).y)).y + 0.5), 1);
            y = 0;
            float3 light_1;
            float _8980;
            float3 _8993;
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
                    if (y >= _4027)
                    {
                        _249_ladder_break = true;
                        break;
                    }
                    if (draw.clusterParams.y > 0.5)
                    {
                        x = (_4052 - 1) - y;
                    }
                    else
                    {
                        x = y;
                    }
                    float4 _sampled_4 = clusterDataImage.read(uint2(int2(0, x)), 0);
                    float4 _sampled_5 = clusterDataImage.read(uint2(int2(1, x)), 0);
                    float4 _sampled_6 = clusterDataImage.read(uint2(int2(2, x)), 0);
                    float _4091 = _sampled_4.w;
                    bool _4092 = _4091 > 0.0;
                    if (_4092)
                    {
                        toLight = _sampled_4.xyz - in.input_worldPosition;
                    }
                    else
                    {
                        toLight = _sampled_4.xyz;
                    }
                    float _4103 = precise::max(length(toLight), 9.9999999747524270787835121154785e-07);
                    if (_4092)
                    {
                        directionalShadow = _4103 >= _4091;
                    }
                    else
                    {
                        directionalShadow = false;
                    }
                    if (directionalShadow)
                    {
                        break;
                    }
                    if (_4092)
                    {
                        gain = precise::max(1.0 - (_4103 / _4091), 0.0);
                    }
                    else
                    {
                        gain = 1.0;
                    }
                    float3 direction_1 = toLight / float3(_4103);
                    float3 _4124 = _sampled_6.xyz;
                    if (dot(_4124, _4124) > 0.0)
                    {
                        _8980 = smoothstep(_sampled_6.w, _sampled_5.w, dot(-direction_1, _4124));
                    }
                    else
                    {
                        _8980 = 1.0;
                    }
                    float gain_2 = gain * _8980;
                    float3 radiance_1 = (_sampled_5.xyz * gain_2) * gain_2;
                    if (draw.physical.x > 0.0)
                    {
                        do
                        {
                            float _8998 = precise::max(dot(normal, direction_1), 0.0);
                            if (_8998 <= 0.0)
                            {
                                _8993 = float3(0.0);
                                break;
                            }
                            float _9003 = precise::max(dot(normal, eye), 0.001000000047497451305389404296875);
                            float3 _9004 = eye + direction_1;
                            float3 _9008 = _9004 * rsqrt(precise::max(dot(_9004, _9004), 9.9999999747524270787835121154785e-07));
                            float _9010 = precise::max(dot(normal, _9008), 0.0);
                            float _9013 = precise::max(roughness, 0.0900000035762786865234375);
                            float _9016 = ((_9013 * _9013) * _9013) * _9013;
                            float _9020 = ((_9010 * _9010) * (_9016 - 1.0)) + 1.0;
                            float _9025 = 1.0 - _9016;
                            float3 _9039 = mix(float3(0.039999999105930328369140625), albedo, float3(metallic));
                            float3 _9044 = _9039 + ((float3(1.0) - _9039) * powr(1.0 - fast::clamp(dot(eye, _9008), 0.0, 1.0), 5.0));
                            _8993 = (((((float3(1.0) - _9044) * albedo) * (1.0 - metallic)) * float3(0.3183098733425140380859375)) + ((_9044 * (_9016 / ((3.1415927410125732421875 * _9020) * _9020))) * (0.5 / precise::max((_8998 * sqrt(((_9003 * _9003) * _9025) + _9016)) + (_9003 * sqrt(((_8998 * _8998) * _9025) + _9016)), 9.9999997473787516355514526367188e-06)))) * _8998;
                            break;
                        } while(false);
                        reflected_1 = reflected + (radiance_1 * _8993);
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
        float fog = (draw.environment.data[1].w * length(in.input_worldPosition - draw.environment.data[2].xyz)) * exp(fast::clamp((-(in.input_worldPosition.y - draw.environment.data[3].x)) * draw.environment.data[2].w, -20.0, 20.0));
        float3 fogOffset = in.input_worldPosition - draw.environment.data[2].xyz;
        float3 _4220 = fogOffset / float3(precise::max(length(fogOffset), 9.9999999747524270787835121154785e-07));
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
                    int _4235 = 2 * radius;
                    int _4236 = 4 + _4235;
                    if (draw.environment.data[_4236].w != 0.0)
                    {
                        break;
                    }
                    if (length(draw.environment.data[22].xyz) > 0.0)
                    {
                        reflected_1 = draw.environment.data[22].xyz;
                    }
                    else
                    {
                        reflected_1 = draw.environment.data[_4236].xyz;
                    }
                    float _4274 = draw.environment.data[3].z * draw.environment.data[3].z;
                    reflected_1 = draw.environment.data[1].xyz + (((draw.environment.data[5 + _4235].xyz * draw.environment.data[3].y) * (1.0 - _4274)) / float3(powr(precise::max((1.0 + _4274) - ((2.0 * draw.environment.data[3].z) * dot(_4220, fast::normalize(reflected_1))), 9.9999997473787516355514526367188e-05), 1.5)));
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
        float localFog = (draw.environment.data[20].w * length(in.input_worldPosition - draw.environment.data[2].xyz)) * exp(fast::clamp((-(in.input_worldPosition.y - draw.environment.data[21].x)) * draw.environment.data[21].y, -20.0, 20.0));
        float3 _4327 = mix(mix(toLight, reflected_1, float3(1.0 - exp((-fog) * fog))), draw.environment.data[20].xyz, float3(1.0 - exp((-localFog) * localFog)));
        if (draw.material.x == 4.0)
        {
            out.entryPointParam_mesh3dFragment = float4(mix(float3(1.0), _4327, float3(alpha)), alpha);
            break;
        }
        out.entryPointParam_mesh3dFragment = float4(_4327 * alpha, alpha);
        break;
    } while(false);
    return out;
}

