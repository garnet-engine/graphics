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

constant float _9409 = {};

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
    bool _5103 = false;
    mesh3dFragment_out out = {};
    do
    {
        if ((dot(draw.clipPlane.xyz, in.input_worldPosition) + draw.clipPlane.w) < 0.0)
        {
            discard_fragment();
        }
        float2 _9280 = in.input_texcoord;
        float2 _9281 = in.input_texcoord1;
        float2 _9282 = in.input_texcoord2;
        float2 _9283 = in.input_texcoord3;
        float2 _4620;
        do
        {
            if (draw.material.w > 2.5)
            {
                _4620 = _9283;
                break;
            }
            if (draw.material.w > 1.5)
            {
                _4620 = _9282;
                break;
            }
            if (draw.material.w > 0.5)
            {
                _4620 = _9281;
                break;
            }
            _4620 = _9280;
            break;
        } while(false);
        float3 _4646 = float3(_4620, 1.0);
        float _4650 = dot(draw.uvU.xyz, _4646);
        float _4654 = dot(draw.uvV.xyz, _4646);
        float2 _4643;
        if (draw.options.y > 0.0)
        {
            _4643 = float2(_4650, 1.0 - _4654);
        }
        else
        {
            _4643 = float2(_4650, _4654);
        }
        float4 _sampled = base.sample(baseSmplr, _4643);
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
            float3 _531 = fract(float3(1.0, 255.0, 65025.0) * fast::clamp(gl_FragCoord.z, 0.0, 0.999999940395355224609375));
            float2 _537 = _531.xy - (_531.yz * float2(0.0039215688593685626983642578125));
            float3 _9339 = _531;
            _9339.x = _537.x;
            _9339.y = _537.y;
            out.entryPointParam_mesh3dFragment = float4(_9339, 1.0);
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
            uint2 _4672 = uint2(sceneDepthImage.get_width(), sceneDepthImage.get_height());
            float4 _sampled_1 = sceneDepthImage.read(uint2(int3(clamp(int2(floor(gl_FragCoord.xy)), int2(0), int2(float2(float(_4672.x), float(_4672.y))) - int2(1)), 0).xy), 0);
            float sceneD = _sampled_1.x;
            if (sceneD < 1.0)
            {
                float2 _681 = ((gl_FragCoord.xy * draw.sceneDepthParams.xy) * 2.0) - float2(1.0);
                _681.y = _681.y * draw.sceneDepthParams.w;
                float4 _695 = draw.inverseViewProjection * float4(_681, sceneD, 1.0);
                alpha *= smoothstep(0.0, draw.sceneDepthParams.z, length((_695.xyz / float3(_695.w)) - in.input_worldPosition));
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
            float4 _9345 = texel;
            _9345.x = normal.x;
            _9345.y = normal.y;
            _9345.z = normal.z;
            texel = _9345;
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
            float _4699 = abs(draw.mapFlags.x) - 1.0;
            float2 _9288 = in.input_texcoord;
            float2 _9289 = in.input_texcoord1;
            float2 _9290 = in.input_texcoord2;
            float2 _9291 = in.input_texcoord3;
            float2 _4701;
            do
            {
                if (_4699 > 2.5)
                {
                    _4701 = _9291;
                    break;
                }
                if (_4699 > 1.5)
                {
                    _4701 = _9290;
                    break;
                }
                if (_4699 > 0.5)
                {
                    _4701 = _9289;
                    break;
                }
                _4701 = _9288;
                break;
            } while(false);
            float2 _4724;
            if (draw.mapFlags.x < 0.0)
            {
                _4724 = float2(_4701.x, 1.0 - _4701.y);
            }
            else
            {
                _4724 = _4701;
            }
            float4 _sampled_2 = metallicRoughnessMap.sample(metallicRoughnessMapSmplr, _4724);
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
            float _4739 = abs(draw.mapFlags.y) - 1.0;
            float2 _9296 = in.input_texcoord;
            float2 _9297 = in.input_texcoord1;
            float2 _9298 = in.input_texcoord2;
            float2 _9299 = in.input_texcoord3;
            float2 _4741;
            do
            {
                if (_4739 > 2.5)
                {
                    _4741 = _9299;
                    break;
                }
                if (_4739 > 1.5)
                {
                    _4741 = _9298;
                    break;
                }
                if (_4739 > 0.5)
                {
                    _4741 = _9297;
                    break;
                }
                _4741 = _9296;
                break;
            } while(false);
            float2 _4764;
            if (draw.mapFlags.y < 0.0)
            {
                _4764 = float2(_4741.x, 1.0 - _4741.y);
            }
            else
            {
                _4764 = _4741;
            }
            float4 _sampled_3 = normalMap.sample(normalMapSmplr, _4764);
            float3 encoded = _sampled_3.xyz;
            if (draw.probeGrid.w > 0.5)
            {
                float3 _4875;
                do
                {
                    float3 _4884 = in.input_worldTangent.xyz - (normal * dot(normal, in.input_worldTangent.xyz));
                    float _4885 = dot(_4884, _4884);
                    if (_4885 < 9.9999999600419720025001879548654e-13)
                    {
                        _4875 = normal;
                        break;
                    }
                    float3 _4890 = _4884 * rsqrt(_4885);
                    float _4876;
                    if (in.input_worldTangent.w < 0.0)
                    {
                        _4876 = -1.0;
                    }
                    else
                    {
                        _4876 = 1.0;
                    }
                    float3 _4901 = (encoded * 2.0) - float3(1.0);
                    float3 _4911 = ((_4890 * (_4901.x * draw.physical.w)) + ((cross(normal, _4890) * _4876) * (_4901.y * draw.physical.w))) + (normal * _4901.z);
                    float3 _4877;
                    if (dot(_4911, _4911) > 9.9999999600419720025001879548654e-13)
                    {
                        _4877 = fast::normalize(_4911);
                    }
                    else
                    {
                        _4877 = normal;
                    }
                    _4875 = _4877;
                    break;
                } while(false);
                normal = _4875;
            }
            else
            {
                float3 _4778 = dfdx(in.input_worldPosition);
                float3 _4785 = dfdy(in.input_worldPosition);
                float3 _4782 = -_4785;
                float2 _4788 = dfdx(_4741);
                float2 _4795 = dfdy(_4741);
                float2 _4792 = -_4795;
                float3 _4797;
                do
                {
                    float _4803 = _4788.x;
                    float _4804 = _4792.y;
                    float _4806 = _4788.y;
                    float _4807 = _4792.x;
                    float _4809 = (_4803 * _4804) - (_4806 * _4807);
                    if (abs(_4809) < 9.999999717180685365747194737196e-10)
                    {
                        _4797 = normal;
                        break;
                    }
                    float _4862;
                    if (_4809 > 0.0)
                    {
                        _4862 = 1.0;
                    }
                    else
                    {
                        if (_4809 < 0.0)
                        {
                            _4862 = -1.0;
                        }
                        else
                        {
                            _4862 = 0.0;
                        }
                    }
                    float3 _4818 = ((_4778 * _4804) - (_4782 * _4806)) * _4862;
                    float3 _4821 = _4818 - (normal * dot(normal, _4818));
                    float _4822 = dot(_4821, _4821);
                    if (_4822 < 9.9999999600419720025001879548654e-13)
                    {
                        _4797 = normal;
                        break;
                    }
                    float3 _4827 = _4821 * rsqrt(_4822);
                    float3 _4828 = cross(normal, _4827);
                    float _4798;
                    if (dot(_4828, ((_4782 * _4803) - (_4778 * _4807)) * _4862) < 0.0)
                    {
                        _4798 = -1.0;
                    }
                    else
                    {
                        _4798 = 1.0;
                    }
                    float3 _4842 = (encoded * 2.0) - float3(1.0);
                    float3 _4852 = ((_4827 * (_4842.x * draw.physical.w)) + ((_4828 * _4798) * (_4842.y * draw.physical.w))) + (normal * _4842.z);
                    float3 _4799;
                    if (dot(_4852, _4852) > 9.9999999600419720025001879548654e-13)
                    {
                        _4799 = fast::normalize(_4852);
                    }
                    else
                    {
                        _4799 = normal;
                    }
                    _4797 = _4799;
                    break;
                } while(false);
                normal = _4797;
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
            float _4924 = abs(draw.mapFlags.z) - 1.0;
            float2 _9304 = in.input_texcoord;
            float2 _9305 = in.input_texcoord1;
            float2 _9306 = in.input_texcoord2;
            float2 _9307 = in.input_texcoord3;
            float2 _4926;
            do
            {
                if (_4924 > 2.5)
                {
                    _4926 = _9307;
                    break;
                }
                if (_4924 > 1.5)
                {
                    _4926 = _9306;
                    break;
                }
                if (_4924 > 0.5)
                {
                    _4926 = _9305;
                    break;
                }
                _4926 = _9304;
                break;
            } while(false);
            float2 _4949;
            if (draw.mapFlags.z < 0.0)
            {
                _4949 = float2(_4926.x, 1.0 - _4926.y);
            }
            else
            {
                _4949 = _4926;
            }
            ambientOcclusion = mix(1.0, occlusionMap.sample(occlusionMapSmplr, _4949).x, draw.emission.w);
        }
        else
        {
            ambientOcclusion = 1.0;
        }
        float3 mappedEmission;
        if (draw.mapFlags.w != 0.0)
        {
            float _4964 = abs(draw.mapFlags.w) - 1.0;
            float2 _9312 = in.input_texcoord;
            float2 _9313 = in.input_texcoord1;
            float2 _9314 = in.input_texcoord2;
            float2 _9315 = in.input_texcoord3;
            float2 _4966;
            do
            {
                if (_4964 > 2.5)
                {
                    _4966 = _9315;
                    break;
                }
                if (_4964 > 1.5)
                {
                    _4966 = _9314;
                    break;
                }
                if (_4964 > 0.5)
                {
                    _4966 = _9313;
                    break;
                }
                _4966 = _9312;
                break;
            } while(false);
            float2 _4989;
            if (draw.mapFlags.w < 0.0)
            {
                _4989 = float2(_4966.x, 1.0 - _4966.y);
            }
            else
            {
                _4989 = _4966;
            }
            mappedEmission = draw.emission.xyz * emissiveMap.sample(emissiveMapSmplr, _4989).xyz;
        }
        else
        {
            mappedEmission = draw.emission.xyz;
        }
        float3 albedo = (texel.xyz * draw.tint.xyz) * in.input_vertexColor.xyz;
        int debugView = int(draw.options.w + 0.5);
        if (debugView != 0)
        {
            float4 _5002;
            do
            {
                if (debugView == 1)
                {
                    _5002 = float4(0.819999992847442626953125, 0.89999997615814208984375, 1.0, 1.0);
                    break;
                }
                if (debugView == 2)
                {
                    _5002 = float4(albedo * alpha, alpha);
                    break;
                }
                if (debugView == 3)
                {
                    _5002 = float4((normal * 0.5) + float3(0.5), 1.0);
                    break;
                }
                if (debugView == 4)
                {
                    float _5033 = exp(length(in.input_worldPosition - draw.environment.data[2].xyz) * (-0.039999999105930328369140625));
                    _5002 = float4(_5033, _5033, _5033, 1.0);
                    break;
                }
                if (debugView == 5)
                {
                    _5002 = float4(0.10999999940395355224609375, 0.04500000178813934326171875, 0.017999999225139617919921875, 0.10999999940395355224609375);
                    break;
                }
                float4x4 _5094 = transpose(float4x4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                float4x4 _5098 = transpose(float4x4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                float4x4 _5102 = transpose(float4x4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                _5103 = false;
                int _5104;
                do
                {
                    int _5115 = int(draw.cascadeShadow.data[13].x);
                    if (_5115 < 2)
                    {
                        _5103 = true;
                        _5104 = -1;
                        break;
                    }
                    int _5105 = 0;
                    float4x4 _5106;
                    bool _5107;
                    bool _5108;
                    bool _5109;
                    bool _5110;
                    for (;;)
                    {
                        if (!(_5105 < 3))
                        {
                            break;
                        }
                        if (_5105 >= _5115)
                        {
                            break;
                        }
                        if (_5105 == 0)
                        {
                            _5106 = _5094;
                        }
                        else
                        {
                            if (_5105 == 1)
                            {
                                _5106 = _5098;
                            }
                            else
                            {
                                _5106 = _5102;
                            }
                        }
                        float4 _5143 = float4(in.input_worldPosition, 1.0) * _5106;
                        float _5145 = _5143.w;
                        float3 _5147 = _5143.xyz / float3(_5145);
                        if (_5145 > 0.0)
                        {
                            _5107 = abs(_5147.x) <= 1.0;
                        }
                        else
                        {
                            _5107 = false;
                        }
                        if (_5107)
                        {
                            _5108 = abs(_5147.y) <= 1.0;
                        }
                        else
                        {
                            _5108 = false;
                        }
                        if (_5108)
                        {
                            _5109 = _5147.z >= 0.0;
                        }
                        else
                        {
                            _5109 = false;
                        }
                        if (_5109)
                        {
                            _5110 = _5147.z <= 1.0;
                        }
                        else
                        {
                            _5110 = false;
                        }
                        if (_5110)
                        {
                            _5103 = true;
                            _5104 = _5105;
                            break;
                        }
                        _5105++;
                        continue;
                    }
                    if (_5103)
                    {
                        break;
                    }
                    _5103 = true;
                    _5104 = -1;
                    break;
                } while(false);
                float3 _5003;
                if (_5104 == 0)
                {
                    _5003 = float3(1.0, 0.25, 0.20000000298023223876953125);
                }
                else
                {
                    if (_5104 == 1)
                    {
                        _5003 = float3(0.25, 1.0, 0.300000011920928955078125);
                    }
                    else
                    {
                        if (_5104 == 2)
                        {
                            _5003 = float3(0.300000011920928955078125, 0.449999988079071044921875, 1.0);
                        }
                        else
                        {
                            _5003 = float3(0.5);
                        }
                    }
                }
                _5002 = float4(_5003 * ((dot(albedo, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)) * 0.5) + 0.5), 1.0);
                break;
            } while(false);
            out.entryPointParam_mesh3dFragment = _5002;
            break;
        }
        float3 toEye = draw.environment.data[2].xyz - in.input_worldPosition;
        float3 eye = toEye * rsqrt(precise::max(dot(toEye, toEye), 9.9999999747524270787835121154785e-07));
        float3 _5191 = normal * normal;
        float3 _5188;
        if (normal.x >= 0.0)
        {
            _5188 = draw.diffuseProbe.data[0].xyz;
        }
        else
        {
            _5188 = draw.diffuseProbe.data[1].xyz;
        }
        float3 _5198 = _5188;
        if (normal.y >= 0.0)
        {
            _5188 = draw.diffuseProbe.data[2].xyz;
        }
        else
        {
            _5188 = draw.diffuseProbe.data[3].xyz;
        }
        float3 _5206 = _5188;
        if (normal.z >= 0.0)
        {
            _5188 = draw.diffuseProbe.data[4].xyz;
        }
        else
        {
            _5188 = draw.diffuseProbe.data[5].xyz;
        }
        float3 probe;
        float3 light;
        if (draw.lightmap.x != 0.0)
        {
            float2 _9320 = in.input_texcoord;
            float2 _9321 = in.input_texcoord1;
            float2 _9322 = in.input_texcoord2;
            float2 _9323 = in.input_texcoord3;
            float _6292 = abs(draw.lightmap.x) - 1.0;
            float2 _6294;
            do
            {
                if (_6292 > 2.5)
                {
                    _6294 = _9323;
                    break;
                }
                if (_6292 > 1.5)
                {
                    _6294 = _9322;
                    break;
                }
                if (_6292 > 0.5)
                {
                    _6294 = _9321;
                    break;
                }
                _6294 = _9320;
                break;
            } while(false);
            float2 _6278 = (_6294 * draw.lightmapRect.xy) + draw.lightmapRect.zw;
            float2 _6317;
            if (draw.lightmap.x < 0.0)
            {
                _6317 = float2(_6278.x, 1.0 - _6278.y);
            }
            else
            {
                _6317 = _6278;
            }
            probe = float3(0.0);
            light = lightmapImage.sample(lightmapImageSmplr, _6317).xyz * draw.lightmap.y;
        }
        else
        {
            if (draw.probeBoundsMin.w > 0.5)
            {
                int _5248 = max(int(draw.probeGrid.x + 0.5), 1);
                int _5252 = max(int(draw.probeGrid.y + 0.5), 1);
                int _5261 = max(int(draw.probeBoundsMax.w + 0.5), 1) - 1;
                int _5263 = _5248 - 1;
                int _5265 = _5252 - 1;
                float3 _5268 = fast::clamp((in.input_worldPosition - draw.probeBoundsMin.xyz) / precise::max(draw.probeBoundsMax.xyz - draw.probeBoundsMin.xyz, float3(9.9999997473787516355514526367188e-06)), float3(0.0), float3(1.0)) * float3(float(_5261), float(_5263), float(_5265));
                int _5272 = clamp(int(floor(_5268.x)), 0, _5261);
                int _5276 = clamp(int(floor(_5268.y)), 0, _5263);
                int _5280 = clamp(int(floor(_5268.z)), 0, _5265);
                int _5282 = min((_5272 + 1), _5261);
                int _5284 = min((_5276 + 1), _5263);
                int _5286 = min((_5280 + 1), _5265);
                float3 _5291 = _5268 - float3(float(_5272), float(_5276), float(_5280));
                int _5317 = (_5280 * _5248) + _5276;
                int _5313;
                if (draw.probeGrid.z > 0.5)
                {
                    _5313 = ((_5248 * _5252) - 1) - _5317;
                }
                else
                {
                    _5313 = _5317;
                }
                int _5325 = _5272 * 7;
                float4 _5330 = probeVolumeImage.read(uint2(int2(_5325, _5313)), 0);
                float4 _5337 = probeVolumeImage.read(uint2(int2(_5325 + 1, _5313)), 0);
                float4 _5344 = probeVolumeImage.read(uint2(int2(_5325 + 2, _5313)), 0);
                float4 _5351 = probeVolumeImage.read(uint2(int2(_5325 + 3, _5313)), 0);
                float4 _5358 = probeVolumeImage.read(uint2(int2(_5325 + 4, _5313)), 0);
                float4 _5365 = probeVolumeImage.read(uint2(int2(_5325 + 5, _5313)), 0);
                float _5401 = 1.09254801273345947265625 * normal.x;
                float3 _5431 = precise::max(((((((((_5330.xyz * 0.2820949852466583251953125) + (float3(_5330.w, _5337.xy) * (0.48860299587249755859375 * normal.y))) + (float3(_5337.zw, _5344.x) * (0.48860299587249755859375 * normal.z))) + (_5344.yzw * (0.48860299587249755859375 * normal.x))) + (_5351.xyz * (_5401 * normal.y))) + (float3(_5351.w, _5358.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (float3(_5358.zw, _5365.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_5365.yzw * (_5401 * normal.z))) + (probeVolumeImage.read(uint2(int2(_5325 + 6, _5313)), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), float3(0.0));
                int _5436 = (_5280 * _5248) + _5276;
                int _5432;
                if (draw.probeGrid.z > 0.5)
                {
                    _5432 = ((_5248 * _5252) - 1) - _5436;
                }
                else
                {
                    _5432 = _5436;
                }
                int _5444 = _5282 * 7;
                float4 _5449 = probeVolumeImage.read(uint2(int2(_5444, _5432)), 0);
                float4 _5456 = probeVolumeImage.read(uint2(int2(_5444 + 1, _5432)), 0);
                float4 _5463 = probeVolumeImage.read(uint2(int2(_5444 + 2, _5432)), 0);
                float4 _5470 = probeVolumeImage.read(uint2(int2(_5444 + 3, _5432)), 0);
                float4 _5477 = probeVolumeImage.read(uint2(int2(_5444 + 4, _5432)), 0);
                float4 _5484 = probeVolumeImage.read(uint2(int2(_5444 + 5, _5432)), 0);
                float _5520 = 1.09254801273345947265625 * normal.x;
                float3 _5550 = precise::max(((((((((_5449.xyz * 0.2820949852466583251953125) + (float3(_5449.w, _5456.xy) * (0.48860299587249755859375 * normal.y))) + (float3(_5456.zw, _5463.x) * (0.48860299587249755859375 * normal.z))) + (_5463.yzw * (0.48860299587249755859375 * normal.x))) + (_5470.xyz * (_5520 * normal.y))) + (float3(_5470.w, _5477.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (float3(_5477.zw, _5484.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_5484.yzw * (_5520 * normal.z))) + (probeVolumeImage.read(uint2(int2(_5444 + 6, _5432)), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), float3(0.0));
                int _5555 = (_5280 * _5248) + _5284;
                int _5551;
                if (draw.probeGrid.z > 0.5)
                {
                    _5551 = ((_5248 * _5252) - 1) - _5555;
                }
                else
                {
                    _5551 = _5555;
                }
                int _5563 = _5272 * 7;
                float4 _5568 = probeVolumeImage.read(uint2(int2(_5563, _5551)), 0);
                float4 _5575 = probeVolumeImage.read(uint2(int2(_5563 + 1, _5551)), 0);
                float4 _5582 = probeVolumeImage.read(uint2(int2(_5563 + 2, _5551)), 0);
                float4 _5589 = probeVolumeImage.read(uint2(int2(_5563 + 3, _5551)), 0);
                float4 _5596 = probeVolumeImage.read(uint2(int2(_5563 + 4, _5551)), 0);
                float4 _5603 = probeVolumeImage.read(uint2(int2(_5563 + 5, _5551)), 0);
                float _5639 = 1.09254801273345947265625 * normal.x;
                float3 _5669 = precise::max(((((((((_5568.xyz * 0.2820949852466583251953125) + (float3(_5568.w, _5575.xy) * (0.48860299587249755859375 * normal.y))) + (float3(_5575.zw, _5582.x) * (0.48860299587249755859375 * normal.z))) + (_5582.yzw * (0.48860299587249755859375 * normal.x))) + (_5589.xyz * (_5639 * normal.y))) + (float3(_5589.w, _5596.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (float3(_5596.zw, _5603.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_5603.yzw * (_5639 * normal.z))) + (probeVolumeImage.read(uint2(int2(_5563 + 6, _5551)), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), float3(0.0));
                int _5674 = (_5280 * _5248) + _5284;
                int _5670;
                if (draw.probeGrid.z > 0.5)
                {
                    _5670 = ((_5248 * _5252) - 1) - _5674;
                }
                else
                {
                    _5670 = _5674;
                }
                int _5682 = _5282 * 7;
                float4 _5687 = probeVolumeImage.read(uint2(int2(_5682, _5670)), 0);
                float4 _5694 = probeVolumeImage.read(uint2(int2(_5682 + 1, _5670)), 0);
                float4 _5701 = probeVolumeImage.read(uint2(int2(_5682 + 2, _5670)), 0);
                float4 _5708 = probeVolumeImage.read(uint2(int2(_5682 + 3, _5670)), 0);
                float4 _5715 = probeVolumeImage.read(uint2(int2(_5682 + 4, _5670)), 0);
                float4 _5722 = probeVolumeImage.read(uint2(int2(_5682 + 5, _5670)), 0);
                float _5758 = 1.09254801273345947265625 * normal.x;
                float3 _5788 = precise::max(((((((((_5687.xyz * 0.2820949852466583251953125) + (float3(_5687.w, _5694.xy) * (0.48860299587249755859375 * normal.y))) + (float3(_5694.zw, _5701.x) * (0.48860299587249755859375 * normal.z))) + (_5701.yzw * (0.48860299587249755859375 * normal.x))) + (_5708.xyz * (_5758 * normal.y))) + (float3(_5708.w, _5715.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (float3(_5715.zw, _5722.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_5722.yzw * (_5758 * normal.z))) + (probeVolumeImage.read(uint2(int2(_5682 + 6, _5670)), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), float3(0.0));
                int _5793 = (_5286 * _5248) + _5276;
                int _5789;
                if (draw.probeGrid.z > 0.5)
                {
                    _5789 = ((_5248 * _5252) - 1) - _5793;
                }
                else
                {
                    _5789 = _5793;
                }
                int _5801 = _5272 * 7;
                float4 _5806 = probeVolumeImage.read(uint2(int2(_5801, _5789)), 0);
                float4 _5813 = probeVolumeImage.read(uint2(int2(_5801 + 1, _5789)), 0);
                float4 _5820 = probeVolumeImage.read(uint2(int2(_5801 + 2, _5789)), 0);
                float4 _5827 = probeVolumeImage.read(uint2(int2(_5801 + 3, _5789)), 0);
                float4 _5834 = probeVolumeImage.read(uint2(int2(_5801 + 4, _5789)), 0);
                float4 _5841 = probeVolumeImage.read(uint2(int2(_5801 + 5, _5789)), 0);
                float _5877 = 1.09254801273345947265625 * normal.x;
                float3 _5907 = precise::max(((((((((_5806.xyz * 0.2820949852466583251953125) + (float3(_5806.w, _5813.xy) * (0.48860299587249755859375 * normal.y))) + (float3(_5813.zw, _5820.x) * (0.48860299587249755859375 * normal.z))) + (_5820.yzw * (0.48860299587249755859375 * normal.x))) + (_5827.xyz * (_5877 * normal.y))) + (float3(_5827.w, _5834.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (float3(_5834.zw, _5841.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_5841.yzw * (_5877 * normal.z))) + (probeVolumeImage.read(uint2(int2(_5801 + 6, _5789)), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), float3(0.0));
                int _5912 = (_5286 * _5248) + _5276;
                int _5908;
                if (draw.probeGrid.z > 0.5)
                {
                    _5908 = ((_5248 * _5252) - 1) - _5912;
                }
                else
                {
                    _5908 = _5912;
                }
                int _5920 = _5282 * 7;
                float4 _5925 = probeVolumeImage.read(uint2(int2(_5920, _5908)), 0);
                float4 _5932 = probeVolumeImage.read(uint2(int2(_5920 + 1, _5908)), 0);
                float4 _5939 = probeVolumeImage.read(uint2(int2(_5920 + 2, _5908)), 0);
                float4 _5946 = probeVolumeImage.read(uint2(int2(_5920 + 3, _5908)), 0);
                float4 _5953 = probeVolumeImage.read(uint2(int2(_5920 + 4, _5908)), 0);
                float4 _5960 = probeVolumeImage.read(uint2(int2(_5920 + 5, _5908)), 0);
                float _5996 = 1.09254801273345947265625 * normal.x;
                float3 _6026 = precise::max(((((((((_5925.xyz * 0.2820949852466583251953125) + (float3(_5925.w, _5932.xy) * (0.48860299587249755859375 * normal.y))) + (float3(_5932.zw, _5939.x) * (0.48860299587249755859375 * normal.z))) + (_5939.yzw * (0.48860299587249755859375 * normal.x))) + (_5946.xyz * (_5996 * normal.y))) + (float3(_5946.w, _5953.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (float3(_5953.zw, _5960.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_5960.yzw * (_5996 * normal.z))) + (probeVolumeImage.read(uint2(int2(_5920 + 6, _5908)), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), float3(0.0));
                int _6031 = (_5286 * _5248) + _5284;
                int _6027;
                if (draw.probeGrid.z > 0.5)
                {
                    _6027 = ((_5248 * _5252) - 1) - _6031;
                }
                else
                {
                    _6027 = _6031;
                }
                int _6039 = _5272 * 7;
                float4 _6044 = probeVolumeImage.read(uint2(int2(_6039, _6027)), 0);
                float4 _6051 = probeVolumeImage.read(uint2(int2(_6039 + 1, _6027)), 0);
                float4 _6058 = probeVolumeImage.read(uint2(int2(_6039 + 2, _6027)), 0);
                float4 _6065 = probeVolumeImage.read(uint2(int2(_6039 + 3, _6027)), 0);
                float4 _6072 = probeVolumeImage.read(uint2(int2(_6039 + 4, _6027)), 0);
                float4 _6079 = probeVolumeImage.read(uint2(int2(_6039 + 5, _6027)), 0);
                float _6115 = 1.09254801273345947265625 * normal.x;
                float3 _6145 = precise::max(((((((((_6044.xyz * 0.2820949852466583251953125) + (float3(_6044.w, _6051.xy) * (0.48860299587249755859375 * normal.y))) + (float3(_6051.zw, _6058.x) * (0.48860299587249755859375 * normal.z))) + (_6058.yzw * (0.48860299587249755859375 * normal.x))) + (_6065.xyz * (_6115 * normal.y))) + (float3(_6065.w, _6072.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (float3(_6072.zw, _6079.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_6079.yzw * (_6115 * normal.z))) + (probeVolumeImage.read(uint2(int2(_6039 + 6, _6027)), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), float3(0.0));
                int _6150 = (_5286 * _5248) + _5284;
                int _6146;
                if (draw.probeGrid.z > 0.5)
                {
                    _6146 = ((_5248 * _5252) - 1) - _6150;
                }
                else
                {
                    _6146 = _6150;
                }
                int _6158 = _5282 * 7;
                float4 _6163 = probeVolumeImage.read(uint2(int2(_6158, _6146)), 0);
                float4 _6170 = probeVolumeImage.read(uint2(int2(_6158 + 1, _6146)), 0);
                float4 _6177 = probeVolumeImage.read(uint2(int2(_6158 + 2, _6146)), 0);
                float4 _6184 = probeVolumeImage.read(uint2(int2(_6158 + 3, _6146)), 0);
                float4 _6191 = probeVolumeImage.read(uint2(int2(_6158 + 4, _6146)), 0);
                float4 _6198 = probeVolumeImage.read(uint2(int2(_6158 + 5, _6146)), 0);
                float _6234 = 1.09254801273345947265625 * normal.x;
                float3 _6264 = precise::max(((((((((_6163.xyz * 0.2820949852466583251953125) + (float3(_6163.w, _6170.xy) * (0.48860299587249755859375 * normal.y))) + (float3(_6170.zw, _6177.x) * (0.48860299587249755859375 * normal.z))) + (_6177.yzw * (0.48860299587249755859375 * normal.x))) + (_6184.xyz * (_6234 * normal.y))) + (float3(_6184.w, _6191.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (float3(_6191.zw, _6198.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_6198.yzw * (_6234 * normal.z))) + (probeVolumeImage.read(uint2(int2(_6158 + 6, _6146)), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), float3(0.0));
                float3 _5301 = float3(_5291.x);
                float3 _5307 = float3(_5291.y);
                probe = mix(mix(mix(_5431, _5550, _5301), mix(_5669, _5788, _5301), _5307), mix(mix(_5907, _6026, _5301), mix(_6145, _6264, _5301), _5307), float3(_5291.z));
            }
            else
            {
                probe = ((_5198 * _5191.x) + (_5206 * _5191.y)) + (_5188 * _5191.z);
            }
            light = draw.environment.data[0].xyz;
        }
        float3 reflected_2 = (((light + probe) * albedo) * (1.0 - metallic)) * ambientOcclusion;
        float3 reflected;
        if (draw.physical.x > 0.0)
        {
            if (draw.reflectionOrigin.w > 0.0)
            {
                float _6487;
                do
                {
                    float3 _6493 = precise::min(in.input_worldPosition - draw.reflectionBoundsMin.xyz, draw.reflectionBoundsMax.xyz - in.input_worldPosition);
                    float _6498 = precise::min(precise::min(_6493.x, _6493.y), _6493.z);
                    if (_6498 <= 0.0)
                    {
                        _6487 = 0.0;
                        break;
                    }
                    if (draw.reflectionBoundsMax.w <= 9.9999997473787516355514526367188e-06)
                    {
                        _6487 = 1.0;
                        break;
                    }
                    _6487 = fast::clamp(_6498 / draw.reflectionBoundsMax.w, 0.0, 1.0);
                    break;
                } while(false);
                if (_6487 > 0.0)
                {
                    uint2 _6515 = uint2(reflectionProbeImage.get_width(), reflectionProbeImage.get_height());
                    float2 _6522 = float2(float(_6515.x), float(_6515.y));
                    float3 _6523;
                    if (dot(eye, eye) > 0.0)
                    {
                        _6523 = fast::normalize(reflect(-eye, normal));
                    }
                    else
                    {
                        _6523 = normal;
                    }
                    float3 _6524;
                    if (draw.reflectionBoundsMin.w > 0.5)
                    {
                        float3 _6604;
                        do
                        {
                            float _6605;
                            if (abs(_6523.x) < 9.9999999747524270787835121154785e-07)
                            {
                                if (_6523.x < 0.0)
                                {
                                    _6605 = -9.9999999747524270787835121154785e-07;
                                }
                                else
                                {
                                    _6605 = 9.9999999747524270787835121154785e-07;
                                }
                            }
                            else
                            {
                                _6605 = _6523.x;
                            }
                            float _6606;
                            if (abs(_6523.y) < 9.9999999747524270787835121154785e-07)
                            {
                                if (_6523.y < 0.0)
                                {
                                    _6606 = -9.9999999747524270787835121154785e-07;
                                }
                                else
                                {
                                    _6606 = 9.9999999747524270787835121154785e-07;
                                }
                            }
                            else
                            {
                                _6606 = _6523.y;
                            }
                            float _6607;
                            if (abs(_6523.z) < 9.9999999747524270787835121154785e-07)
                            {
                                if (_6523.z < 0.0)
                                {
                                    _6607 = -9.9999999747524270787835121154785e-07;
                                }
                                else
                                {
                                    _6607 = 9.9999999747524270787835121154785e-07;
                                }
                            }
                            else
                            {
                                _6607 = _6523.z;
                            }
                            float3 _6645 = float3(_6605, _6606, _6607);
                            float3 _6650 = precise::max((draw.reflectionBoundsMin.xyz - in.input_worldPosition) / _6645, (draw.reflectionBoundsMax.xyz - in.input_worldPosition) / _6645);
                            float _6655 = precise::min(precise::min(_6650.x, _6650.y), _6650.z);
                            if (_6655 <= 0.0)
                            {
                                _6604 = _6523;
                                break;
                            }
                            float3 _6661 = (in.input_worldPosition + (_6523 * _6655)) - draw.reflectionOrigin.xyz;
                            float3 _6608;
                            if (dot(_6661, _6661) > 1.0000000133514319600180897396058e-10)
                            {
                                _6608 = fast::normalize(_6661);
                            }
                            else
                            {
                                _6608 = _6523;
                            }
                            _6604 = _6608;
                            break;
                        } while(false);
                        _6524 = _6604;
                    }
                    else
                    {
                        _6524 = _6523;
                    }
                    float3 _6525;
                    if (abs(_6524.y) < 0.89999997615814208984375)
                    {
                        _6525 = float3(0.0, 1.0, 0.0);
                    }
                    else
                    {
                        _6525 = float3(1.0, 0.0, 0.0);
                    }
                    float3 _6557 = fast::normalize(cross(_6525, _6524));
                    float _6560 = roughness * roughness;
                    float2 _6671;
                    if (draw.clusterParams.z > 0.5)
                    {
                        float3 _6705 = abs(_6524);
                        float _6706 = _6705.x;
                        float _6707 = _6705.y;
                        bool _6699;
                        if (_6706 >= _6707)
                        {
                            _6699 = _6706 >= _6705.z;
                        }
                        else
                        {
                            _6699 = false;
                        }
                        int _6700;
                        float _6701;
                        float2 _6702;
                        if (_6699)
                        {
                            bool _6758 = _6524.x >= 0.0;
                            if (_6758)
                            {
                                _6700 = 0;
                            }
                            else
                            {
                                _6700 = 1;
                            }
                            if (_6758)
                            {
                                _6701 = -_6524.z;
                            }
                            else
                            {
                                _6701 = _6524.z;
                            }
                            _6702 = float2(_6701, -_6524.y) / float2(precise::max(_6706, 9.9999999747524270787835121154785e-07));
                        }
                        else
                        {
                            float _6716 = _6705.z;
                            if (_6707 >= _6716)
                            {
                                bool _6739 = _6524.y >= 0.0;
                                if (_6739)
                                {
                                    _6700 = 2;
                                }
                                else
                                {
                                    _6700 = 3;
                                }
                                if (_6739)
                                {
                                    _6701 = _6524.z;
                                }
                                else
                                {
                                    _6701 = -_6524.z;
                                }
                                _6702 = float2(_6524.x, _6701) / float2(precise::max(_6707, 9.9999999747524270787835121154785e-07));
                            }
                            else
                            {
                                bool _6720 = _6524.z >= 0.0;
                                if (_6720)
                                {
                                    _6700 = 4;
                                }
                                else
                                {
                                    _6700 = 5;
                                }
                                if (_6720)
                                {
                                    _6701 = _6524.x;
                                }
                                else
                                {
                                    _6701 = -_6524.x;
                                }
                                _6702 = float2(_6701, -_6524.y) / float2(precise::max(_6716, 9.9999999747524270787835121154785e-07));
                            }
                        }
                        float2 _6778 = float2(0.5) / precise::max(_6522 * float2(0.3333333432674407958984375, 0.5), float2(1.0));
                        float2 _6794 = (fast::clamp((_6702 * 0.5) + float2(0.5), _6778, float2(1.0) - _6778) + float2(float(_6700 - 3 * (_6700 / 3)), float(_6700 / 3))) * float2(0.3333333432674407958984375, 0.5);
                        float _6796 = _6794.y;
                        _6671 = float2(_6794.x, mix(_6796, 1.0 - _6796, draw.clusterDepthParams.w));
                    }
                    else
                    {
                        float _6695 = acos(fast::clamp(_6524.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                        _6671 = float2(fract(precise::atan2(_6524.z, _6524.x) * 0.15915493667125701904296875), mix(_6695, 1.0 - _6695, draw.clusterDepthParams.w));
                    }
                    float3 _6563 = _6557 * _6560;
                    float3 _6566 = fast::normalize(_6524 + _6563);
                    float2 _6800;
                    if (draw.clusterParams.z > 0.5)
                    {
                        float3 _6834 = abs(_6566);
                        float _6835 = _6834.x;
                        float _6836 = _6834.y;
                        bool _6828;
                        if (_6835 >= _6836)
                        {
                            _6828 = _6835 >= _6834.z;
                        }
                        else
                        {
                            _6828 = false;
                        }
                        int _6829;
                        float _6830;
                        float2 _6831;
                        if (_6828)
                        {
                            bool _6887 = _6566.x >= 0.0;
                            if (_6887)
                            {
                                _6829 = 0;
                            }
                            else
                            {
                                _6829 = 1;
                            }
                            if (_6887)
                            {
                                _6830 = -_6566.z;
                            }
                            else
                            {
                                _6830 = _6566.z;
                            }
                            _6831 = float2(_6830, -_6566.y) / float2(precise::max(_6835, 9.9999999747524270787835121154785e-07));
                        }
                        else
                        {
                            float _6845 = _6834.z;
                            if (_6836 >= _6845)
                            {
                                bool _6868 = _6566.y >= 0.0;
                                if (_6868)
                                {
                                    _6829 = 2;
                                }
                                else
                                {
                                    _6829 = 3;
                                }
                                if (_6868)
                                {
                                    _6830 = _6566.z;
                                }
                                else
                                {
                                    _6830 = -_6566.z;
                                }
                                _6831 = float2(_6566.x, _6830) / float2(precise::max(_6836, 9.9999999747524270787835121154785e-07));
                            }
                            else
                            {
                                bool _6849 = _6566.z >= 0.0;
                                if (_6849)
                                {
                                    _6829 = 4;
                                }
                                else
                                {
                                    _6829 = 5;
                                }
                                if (_6849)
                                {
                                    _6830 = _6566.x;
                                }
                                else
                                {
                                    _6830 = -_6566.x;
                                }
                                _6831 = float2(_6830, -_6566.y) / float2(precise::max(_6845, 9.9999999747524270787835121154785e-07));
                            }
                        }
                        float2 _6907 = float2(0.5) / precise::max(_6522 * float2(0.3333333432674407958984375, 0.5), float2(1.0));
                        float2 _6923 = (fast::clamp((_6831 * 0.5) + float2(0.5), _6907, float2(1.0) - _6907) + float2(float(_6829 - 3 * (_6829 / 3)), float(_6829 / 3))) * float2(0.3333333432674407958984375, 0.5);
                        float _6925 = _6923.y;
                        _6800 = float2(_6923.x, mix(_6925, 1.0 - _6925, draw.clusterDepthParams.w));
                    }
                    else
                    {
                        float _6824 = acos(fast::clamp(_6566.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                        _6800 = float2(fract(precise::atan2(_6566.z, _6566.x) * 0.15915493667125701904296875), mix(_6824, 1.0 - _6824, draw.clusterDepthParams.w));
                    }
                    float3 _6570 = fast::normalize(_6524 - _6563);
                    float2 _6929;
                    if (draw.clusterParams.z > 0.5)
                    {
                        float3 _6963 = abs(_6570);
                        float _6964 = _6963.x;
                        float _6965 = _6963.y;
                        bool _6957;
                        if (_6964 >= _6965)
                        {
                            _6957 = _6964 >= _6963.z;
                        }
                        else
                        {
                            _6957 = false;
                        }
                        int _6958;
                        float _6959;
                        float2 _6960;
                        if (_6957)
                        {
                            bool _7016 = _6570.x >= 0.0;
                            if (_7016)
                            {
                                _6958 = 0;
                            }
                            else
                            {
                                _6958 = 1;
                            }
                            if (_7016)
                            {
                                _6959 = -_6570.z;
                            }
                            else
                            {
                                _6959 = _6570.z;
                            }
                            _6960 = float2(_6959, -_6570.y) / float2(precise::max(_6964, 9.9999999747524270787835121154785e-07));
                        }
                        else
                        {
                            float _6974 = _6963.z;
                            if (_6965 >= _6974)
                            {
                                bool _6997 = _6570.y >= 0.0;
                                if (_6997)
                                {
                                    _6958 = 2;
                                }
                                else
                                {
                                    _6958 = 3;
                                }
                                if (_6997)
                                {
                                    _6959 = _6570.z;
                                }
                                else
                                {
                                    _6959 = -_6570.z;
                                }
                                _6960 = float2(_6570.x, _6959) / float2(precise::max(_6965, 9.9999999747524270787835121154785e-07));
                            }
                            else
                            {
                                bool _6978 = _6570.z >= 0.0;
                                if (_6978)
                                {
                                    _6958 = 4;
                                }
                                else
                                {
                                    _6958 = 5;
                                }
                                if (_6978)
                                {
                                    _6959 = _6570.x;
                                }
                                else
                                {
                                    _6959 = -_6570.x;
                                }
                                _6960 = float2(_6959, -_6570.y) / float2(precise::max(_6974, 9.9999999747524270787835121154785e-07));
                            }
                        }
                        float2 _7036 = float2(0.5) / precise::max(_6522 * float2(0.3333333432674407958984375, 0.5), float2(1.0));
                        float2 _7052 = (fast::clamp((_6960 * 0.5) + float2(0.5), _7036, float2(1.0) - _7036) + float2(float(_6958 - 3 * (_6958 / 3)), float(_6958 / 3))) * float2(0.3333333432674407958984375, 0.5);
                        float _7054 = _7052.y;
                        _6929 = float2(_7052.x, mix(_7054, 1.0 - _7054, draw.clusterDepthParams.w));
                    }
                    else
                    {
                        float _6953 = acos(fast::clamp(_6570.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                        _6929 = float2(fract(precise::atan2(_6570.z, _6570.x) * 0.15915493667125701904296875), mix(_6953, 1.0 - _6953, draw.clusterDepthParams.w));
                    }
                    float3 _6573 = cross(_6524, _6557) * _6560;
                    float3 _6576 = fast::normalize(_6524 + _6573);
                    float2 _7058;
                    if (draw.clusterParams.z > 0.5)
                    {
                        float3 _7092 = abs(_6576);
                        float _7093 = _7092.x;
                        float _7094 = _7092.y;
                        bool _7086;
                        if (_7093 >= _7094)
                        {
                            _7086 = _7093 >= _7092.z;
                        }
                        else
                        {
                            _7086 = false;
                        }
                        int _7087;
                        float _7088;
                        float2 _7089;
                        if (_7086)
                        {
                            bool _7145 = _6576.x >= 0.0;
                            if (_7145)
                            {
                                _7087 = 0;
                            }
                            else
                            {
                                _7087 = 1;
                            }
                            if (_7145)
                            {
                                _7088 = -_6576.z;
                            }
                            else
                            {
                                _7088 = _6576.z;
                            }
                            _7089 = float2(_7088, -_6576.y) / float2(precise::max(_7093, 9.9999999747524270787835121154785e-07));
                        }
                        else
                        {
                            float _7103 = _7092.z;
                            if (_7094 >= _7103)
                            {
                                bool _7126 = _6576.y >= 0.0;
                                if (_7126)
                                {
                                    _7087 = 2;
                                }
                                else
                                {
                                    _7087 = 3;
                                }
                                if (_7126)
                                {
                                    _7088 = _6576.z;
                                }
                                else
                                {
                                    _7088 = -_6576.z;
                                }
                                _7089 = float2(_6576.x, _7088) / float2(precise::max(_7094, 9.9999999747524270787835121154785e-07));
                            }
                            else
                            {
                                bool _7107 = _6576.z >= 0.0;
                                if (_7107)
                                {
                                    _7087 = 4;
                                }
                                else
                                {
                                    _7087 = 5;
                                }
                                if (_7107)
                                {
                                    _7088 = _6576.x;
                                }
                                else
                                {
                                    _7088 = -_6576.x;
                                }
                                _7089 = float2(_7088, -_6576.y) / float2(precise::max(_7103, 9.9999999747524270787835121154785e-07));
                            }
                        }
                        float2 _7165 = float2(0.5) / precise::max(_6522 * float2(0.3333333432674407958984375, 0.5), float2(1.0));
                        float2 _7181 = (fast::clamp((_7089 * 0.5) + float2(0.5), _7165, float2(1.0) - _7165) + float2(float(_7087 - 3 * (_7087 / 3)), float(_7087 / 3))) * float2(0.3333333432674407958984375, 0.5);
                        float _7183 = _7181.y;
                        _7058 = float2(_7181.x, mix(_7183, 1.0 - _7183, draw.clusterDepthParams.w));
                    }
                    else
                    {
                        float _7082 = acos(fast::clamp(_6576.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                        _7058 = float2(fract(precise::atan2(_6576.z, _6576.x) * 0.15915493667125701904296875), mix(_7082, 1.0 - _7082, draw.clusterDepthParams.w));
                    }
                    float3 _6581 = fast::normalize(_6524 - _6573);
                    float2 _7187;
                    if (draw.clusterParams.z > 0.5)
                    {
                        float3 _7221 = abs(_6581);
                        float _7222 = _7221.x;
                        float _7223 = _7221.y;
                        bool _7215;
                        if (_7222 >= _7223)
                        {
                            _7215 = _7222 >= _7221.z;
                        }
                        else
                        {
                            _7215 = false;
                        }
                        int _7216;
                        float _7217;
                        float2 _7218;
                        if (_7215)
                        {
                            bool _7274 = _6581.x >= 0.0;
                            if (_7274)
                            {
                                _7216 = 0;
                            }
                            else
                            {
                                _7216 = 1;
                            }
                            if (_7274)
                            {
                                _7217 = -_6581.z;
                            }
                            else
                            {
                                _7217 = _6581.z;
                            }
                            _7218 = float2(_7217, -_6581.y) / float2(precise::max(_7222, 9.9999999747524270787835121154785e-07));
                        }
                        else
                        {
                            float _7232 = _7221.z;
                            if (_7223 >= _7232)
                            {
                                bool _7255 = _6581.y >= 0.0;
                                if (_7255)
                                {
                                    _7216 = 2;
                                }
                                else
                                {
                                    _7216 = 3;
                                }
                                if (_7255)
                                {
                                    _7217 = _6581.z;
                                }
                                else
                                {
                                    _7217 = -_6581.z;
                                }
                                _7218 = float2(_6581.x, _7217) / float2(precise::max(_7223, 9.9999999747524270787835121154785e-07));
                            }
                            else
                            {
                                bool _7236 = _6581.z >= 0.0;
                                if (_7236)
                                {
                                    _7216 = 4;
                                }
                                else
                                {
                                    _7216 = 5;
                                }
                                if (_7236)
                                {
                                    _7217 = _6581.x;
                                }
                                else
                                {
                                    _7217 = -_6581.x;
                                }
                                _7218 = float2(_7217, -_6581.y) / float2(precise::max(_7232, 9.9999999747524270787835121154785e-07));
                            }
                        }
                        float2 _7294 = float2(0.5) / precise::max(_6522 * float2(0.3333333432674407958984375, 0.5), float2(1.0));
                        float2 _7310 = (fast::clamp((_7218 * 0.5) + float2(0.5), _7294, float2(1.0) - _7294) + float2(float(_7216 - 3 * (_7216 / 3)), float(_7216 / 3))) * float2(0.3333333432674407958984375, 0.5);
                        float _7312 = _7310.y;
                        _7187 = float2(_7310.x, mix(_7312, 1.0 - _7312, draw.clusterDepthParams.w));
                    }
                    else
                    {
                        float _7211 = acos(fast::clamp(_6581.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                        _7187 = float2(fract(precise::atan2(_6581.z, _6581.x) * 0.15915493667125701904296875), mix(_7211, 1.0 - _7211, draw.clusterDepthParams.w));
                    }
                    float3 _6585 = mix(float3(0.039999999105930328369140625), albedo, float3(metallic));
                    reflected = reflected_2 + (((mix(reflectionProbeImage.sample(reflectionProbeImageSmplr, _6671, level(0.0)).xyz, (((reflectionProbeImage.sample(reflectionProbeImageSmplr, _6800, level(0.0)).xyz + reflectionProbeImage.sample(reflectionProbeImageSmplr, _6929, level(0.0)).xyz) + reflectionProbeImage.sample(reflectionProbeImageSmplr, _7058, level(0.0)).xyz) + reflectionProbeImage.sample(reflectionProbeImageSmplr, _7187, level(0.0)).xyz) * 0.25, float3(_6560 * 0.800000011920928955078125)) * (_6585 + ((precise::max(float3(1.0 - roughness), _6585) - _6585) * powr(1.0 - precise::max(dot(normal, eye), 0.0), 5.0)))) * draw.reflectionOrigin.w) * (ambientOcclusion * _6487));
                }
                else
                {
                    reflected = reflected_2;
                }
                if (_6487 < 1.0)
                {
                    directionalShadow = draw.environment.data[21].z > 0.0;
                }
                else
                {
                    directionalShadow = false;
                }
                if (directionalShadow)
                {
                    float3 _7316;
                    if (dot(eye, eye) > 0.0)
                    {
                        _7316 = fast::normalize(reflect(-eye, normal));
                    }
                    else
                    {
                        _7316 = normal;
                    }
                    float3 _7317;
                    if (abs(_7316.y) < 0.89999997615814208984375)
                    {
                        _7317 = float3(0.0, 1.0, 0.0);
                    }
                    else
                    {
                        _7317 = float3(1.0, 0.0, 0.0);
                    }
                    float3 _7338 = fast::normalize(cross(_7317, _7316));
                    float _7341 = roughness * roughness;
                    float _7413 = acos(fast::clamp(_7316.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    float3 _7348 = _7338 * _7341;
                    float3 _7351 = fast::normalize(_7316 + _7348);
                    float _7427 = acos(fast::clamp(_7351.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    float3 _7359 = fast::normalize(_7316 - _7348);
                    float _7441 = acos(fast::clamp(_7359.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    float3 _7366 = cross(_7316, _7338) * _7341;
                    float3 _7369 = fast::normalize(_7316 + _7366);
                    float _7455 = acos(fast::clamp(_7369.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    float3 _7378 = fast::normalize(_7316 - _7366);
                    float _7469 = acos(fast::clamp(_7378.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    float3 _7386 = mix(float3(0.039999999105930328369140625), albedo, float3(metallic));
                    float3 _7401 = mix(specularImage.sample(specularImageSmplr, float2(fract(precise::atan2(_7316.z, _7316.x) * 0.15915493667125701904296875), mix(_7413, 1.0 - _7413, draw.environment.data[21].w))).xyz, (((specularImage.sample(specularImageSmplr, float2(fract(precise::atan2(_7351.z, _7351.x) * 0.15915493667125701904296875), mix(_7427, 1.0 - _7427, draw.environment.data[21].w))).xyz + specularImage.sample(specularImageSmplr, float2(fract(precise::atan2(_7359.z, _7359.x) * 0.15915493667125701904296875), mix(_7441, 1.0 - _7441, draw.environment.data[21].w))).xyz) + specularImage.sample(specularImageSmplr, float2(fract(precise::atan2(_7369.z, _7369.x) * 0.15915493667125701904296875), mix(_7455, 1.0 - _7455, draw.environment.data[21].w))).xyz) + specularImage.sample(specularImageSmplr, float2(fract(precise::atan2(_7378.z, _7378.x) * 0.15915493667125701904296875), mix(_7469, 1.0 - _7469, draw.environment.data[21].w))).xyz) * 0.25, float3(_7341 * 0.800000011920928955078125)) * (_7386 + ((precise::max(float3(1.0 - roughness), _7386) - _7386) * powr(1.0 - precise::max(dot(normal, eye), 0.0), 5.0)));
                    reflected += ((_7401 * draw.environment.data[21].z) * (ambientOcclusion * (1.0 - _6487)));
                }
            }
            else
            {
                if (draw.environment.data[21].z > 0.0)
                {
                    float3 _6329;
                    if (dot(eye, eye) > 0.0)
                    {
                        _6329 = fast::normalize(reflect(-eye, normal));
                    }
                    else
                    {
                        _6329 = normal;
                    }
                    float3 _6330;
                    if (abs(_6329.y) < 0.89999997615814208984375)
                    {
                        _6330 = float3(0.0, 1.0, 0.0);
                    }
                    else
                    {
                        _6330 = float3(1.0, 0.0, 0.0);
                    }
                    float3 _6351 = fast::normalize(cross(_6330, _6329));
                    float _6354 = roughness * roughness;
                    float _6426 = acos(fast::clamp(_6329.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    float3 _6361 = _6351 * _6354;
                    float3 _6364 = fast::normalize(_6329 + _6361);
                    float _6440 = acos(fast::clamp(_6364.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    float3 _6372 = fast::normalize(_6329 - _6361);
                    float _6454 = acos(fast::clamp(_6372.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    float3 _6379 = cross(_6329, _6351) * _6354;
                    float3 _6382 = fast::normalize(_6329 + _6379);
                    float _6468 = acos(fast::clamp(_6382.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    float3 _6391 = fast::normalize(_6329 - _6379);
                    float _6482 = acos(fast::clamp(_6391.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    float3 _6399 = mix(float3(0.039999999105930328369140625), albedo, float3(metallic));
                    float3 _6414 = mix(specularImage.sample(specularImageSmplr, float2(fract(precise::atan2(_6329.z, _6329.x) * 0.15915493667125701904296875), mix(_6426, 1.0 - _6426, draw.environment.data[21].w))).xyz, (((specularImage.sample(specularImageSmplr, float2(fract(precise::atan2(_6364.z, _6364.x) * 0.15915493667125701904296875), mix(_6440, 1.0 - _6440, draw.environment.data[21].w))).xyz + specularImage.sample(specularImageSmplr, float2(fract(precise::atan2(_6372.z, _6372.x) * 0.15915493667125701904296875), mix(_6454, 1.0 - _6454, draw.environment.data[21].w))).xyz) + specularImage.sample(specularImageSmplr, float2(fract(precise::atan2(_6382.z, _6382.x) * 0.15915493667125701904296875), mix(_6468, 1.0 - _6468, draw.environment.data[21].w))).xyz) + specularImage.sample(specularImageSmplr, float2(fract(precise::atan2(_6391.z, _6391.x) * 0.15915493667125701904296875), mix(_6482, 1.0 - _6482, draw.environment.data[21].w))).xyz) * 0.25, float3(_6354 * 0.800000011920928955078125)) * (_6399 + ((precise::max(float3(1.0 - roughness), _6399) - _6399) * powr(1.0 - precise::max(dot(normal, eye), 0.0), 5.0)));
                    reflected = reflected_2 + ((_6414 * draw.environment.data[21].z) * ambientOcclusion);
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
            float3 _2642 = in.input_worldPosition - float4(draw.shadowView[3][0], draw.shadowView[3][1], draw.shadowView[3][2], _9409).xyz;
            uint2 _8049 = uint2(shadowImage.get_width(), shadowImage.get_height());
            float3 _8058;
            do
            {
                float3 _8066 = abs(_2642);
                float _8067 = _8066.x;
                float _8068 = _8066.y;
                bool _8059;
                if (_8067 >= _8068)
                {
                    _8059 = _8067 >= _8066.z;
                }
                else
                {
                    _8059 = false;
                }
                int _8060;
                float _8061;
                float3 _8062;
                if (_8059)
                {
                    bool _8113 = _2642.x >= 0.0;
                    if (_8113)
                    {
                        _8060 = 0;
                    }
                    else
                    {
                        _8060 = 1;
                    }
                    if (_8113)
                    {
                        _8061 = _2642.z;
                    }
                    else
                    {
                        _8061 = -_2642.z;
                    }
                    _8062 = float3(_8061, _2642.y, _8067);
                }
                else
                {
                    float _8077 = _8066.z;
                    if (_8068 >= _8077)
                    {
                        bool _8096 = _2642.y >= 0.0;
                        if (_8096)
                        {
                            _8060 = 2;
                        }
                        else
                        {
                            _8060 = 3;
                        }
                        if (_8096)
                        {
                            _8061 = -_2642.z;
                        }
                        else
                        {
                            _8061 = _2642.z;
                        }
                        _8062 = float3(-_2642.x, _8061, _8068);
                    }
                    else
                    {
                        bool _8081 = _2642.z >= 0.0;
                        if (_8081)
                        {
                            _8060 = 4;
                        }
                        else
                        {
                            _8060 = 5;
                        }
                        if (_8081)
                        {
                            _8061 = -_2642.x;
                        }
                        else
                        {
                            _8061 = _2642.x;
                        }
                        _8062 = float3(_8061, _2642.y, _8077);
                    }
                }
                float4 _8187 = float4(_9409, _9409, _9409, draw.shadowView[0][3]);
                float _8128 = _8187.w;
                float4 _8206 = float4(_9409, _9409, _9409, draw.shadowView[1][3]);
                float _8130 = _8206.w;
                if (_8062.z < _8128)
                {
                    _8059 = true;
                }
                else
                {
                    _8059 = _8062.z > _8130;
                }
                if (_8059)
                {
                    _8058 = float3(0.0, 0.0, -1.0);
                    break;
                }
                float2 _8141 = float2(1.5, 1.0) / float2(float(_8049.x), float(_8049.y));
                _8058 = float3((fast::clamp(((_8062.xy * float2(0.5, -0.5)) / float2(_8062.z)) + float2(0.5), _8141, float2(1.0) - _8141) + float2(float(_8060 - 3 * (_8060 / 3)), float(_8060 / 3))) * float2(0.3333333432674407958984375, 0.5), (_8130 / (_8130 - _8128)) * (1.0 - (_8128 / _8062.z)));
                break;
            } while(false);
            float2 _43;
            if (draw.options.z > 0.0)
            {
                _43 = float2(_8058.x, 1.0 - _8058.y);
            }
            else
            {
                _43 = _8058.xy;
            }
            if ((_8058.z - draw.shadow.x) > dot(shadowImage.sample(shadowImageSmplr, _43, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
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
                float4x4 _7553 = transpose(float4x4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                float4x4 _7557 = transpose(float4x4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                float4x4 _7561 = transpose(float4x4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                uint2 _7568 = uint2(shadowImage.get_width(), shadowImage.get_height());
                float2 _7575 = float2(float(_7568.x), float(_7568.y));
                float _7577;
                do
                {
                    int _7591 = int(draw.cascadeShadow.data[13].x);
                    if (_7591 < 2)
                    {
                        _7577 = 1.0;
                        break;
                    }
                    int _7578 = 0;
                    int _7579;
                    float4x4 _7580;
                    bool _7581;
                    float _7582;
                    bool _7583;
                    bool _7584;
                    bool _7585;
                    for (;;)
                    {
                        if (!(_7578 < 3))
                        {
                            _7579 = -1;
                            _7582 = 0.0;
                            break;
                        }
                        if (_7578 >= _7591)
                        {
                            _7579 = -1;
                            _7582 = 0.0;
                            break;
                        }
                        if (_7578 == 0)
                        {
                            _7580 = _7553;
                        }
                        else
                        {
                            if (_7578 == 1)
                            {
                                _7580 = _7557;
                            }
                            else
                            {
                                _7580 = _7561;
                            }
                        }
                        float4 _7619 = float4(in.input_worldPosition, 1.0) * _7580;
                        float _7621 = _7619.w;
                        float3 _7623 = _7619.xyz / float3(_7621);
                        if (_7621 > 0.0)
                        {
                            _7581 = abs(_7623.x) <= 1.0;
                        }
                        else
                        {
                            _7581 = false;
                        }
                        if (_7581)
                        {
                            _7583 = abs(_7623.y) <= 1.0;
                        }
                        else
                        {
                            _7583 = false;
                        }
                        if (_7583)
                        {
                            _7584 = _7623.z >= 0.0;
                        }
                        else
                        {
                            _7584 = false;
                        }
                        if (_7584)
                        {
                            _7585 = _7623.z <= 1.0;
                        }
                        else
                        {
                            _7585 = false;
                        }
                        if (_7585)
                        {
                            _7579 = _7578;
                            _7582 = precise::max(abs(_7623.x), abs(_7623.y));
                            break;
                        }
                        _7578++;
                        continue;
                    }
                    if (_7579 < 0)
                    {
                        _7577 = 1.0;
                        break;
                    }
                    float _7671 = draw.cascadeShadow.data[14].z / float(_7591);
                    bool _7673 = draw.cascadeShadow.data[13].w > 0.5;
                    if (_7579 == 0)
                    {
                        _7580 = _7553;
                    }
                    else
                    {
                        if (_7579 == 1)
                        {
                            _7580 = _7557;
                        }
                        else
                        {
                            _7580 = _7561;
                        }
                    }
                    float4 _7691 = float4(draw.cascadeShadow.data[14].x + (float(_7579) * _7671), draw.cascadeShadow.data[14].y, _7671, draw.cascadeShadow.data[14].w);
                    float _7729;
                    do
                    {
                        float4 _7742 = float4(in.input_worldPosition, 1.0) * _7580;
                        float _7744 = _7742.w;
                        float3 _7730 = _7742.xyz / float3(_7744);
                        bool _7731;
                        if (_7744 <= 0.0)
                        {
                            _7731 = true;
                        }
                        else
                        {
                            _7731 = abs(_7730.x) > 1.0;
                        }
                        if (_7731)
                        {
                            _7731 = true;
                        }
                        else
                        {
                            _7731 = abs(_7730.y) > 1.0;
                        }
                        if (_7731)
                        {
                            _7731 = true;
                        }
                        else
                        {
                            _7731 = _7730.z < 0.0;
                        }
                        if (_7731)
                        {
                            _7731 = true;
                        }
                        else
                        {
                            _7731 = _7730.z > 1.0;
                        }
                        if (_7731)
                        {
                            _7729 = 1.0;
                            break;
                        }
                        float3 _7780 = _7730;
                        float2 _7784 = (_7780.xy * float2(0.5, -0.5)) + float2(0.5);
                        float3 _9352 = _7780;
                        _9352.x = _7784.x;
                        _9352.y = _7784.y;
                        _7730 = _9352;
                        float2 _7790 = _7691.zw * _7575;
                        int _7732;
                        if (_7673)
                        {
                            _7732 = 1;
                        }
                        else
                        {
                            _7732 = 0;
                        }
                        int _7795 = -_7732;
                        int _7733 = _7795;
                        float _7734 = 0.0;
                        float _7737;
                        for (;;)
                        {
                            if (!(_7733 <= _7732))
                            {
                                break;
                            }
                            int _7735 = _7795;
                            for (;;)
                            {
                                if (!(_7735 <= _7732))
                                {
                                    break;
                                }
                                float2 _7828 = _7691.xy + (fast::clamp((_7730.xy * _7790) + float2(float(_7735), float(_7733)), float2(0.5), _7790 - float2(0.5)) / _7575);
                                float _7830 = _7828.y;
                                _7828.y = mix(_7830, 1.0 - _7830, draw.options.z);
                                if ((_7730.z - draw.cascadeShadow.data[13].y) > dot(shadowImage.sample(shadowImageSmplr, _7828, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    _7737 = 1.0;
                                }
                                else
                                {
                                    _7737 = 0.0;
                                }
                                _7735++;
                                _7734 += _7737;
                                continue;
                            }
                            _7733++;
                            continue;
                        }
                        float _7861 = _7734;
                        if (_7732 == 1)
                        {
                            _7734 = 9.0;
                        }
                        else
                        {
                            _7734 = 1.0;
                        }
                        _7729 = 1.0 - ((draw.cascadeShadow.data[13].z * _7861) / _7734);
                        break;
                    } while(false);
                    if (draw.cascadeShadow.data[12].w > 0.0)
                    {
                        _7581 = (_7579 + 1) < _7591;
                    }
                    else
                    {
                        _7581 = false;
                    }
                    if (_7581)
                    {
                        float _7708 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _7582);
                        if (_7708 > 0.0)
                        {
                            int _7712 = _7579 + 1;
                            float4x4 _7586;
                            if (_7712 == 1)
                            {
                                _7586 = _7557;
                            }
                            else
                            {
                                _7586 = _7561;
                            }
                            float4 _7720 = float4(draw.cascadeShadow.data[14].x + (float(_7712) * _7671), draw.cascadeShadow.data[14].y, _7671, draw.cascadeShadow.data[14].w);
                            float _7877;
                            do
                            {
                                float4 _7890 = float4(in.input_worldPosition, 1.0) * _7586;
                                float _7892 = _7890.w;
                                float3 _7878 = _7890.xyz / float3(_7892);
                                bool _7879;
                                if (_7892 <= 0.0)
                                {
                                    _7879 = true;
                                }
                                else
                                {
                                    _7879 = abs(_7878.x) > 1.0;
                                }
                                if (_7879)
                                {
                                    _7879 = true;
                                }
                                else
                                {
                                    _7879 = abs(_7878.y) > 1.0;
                                }
                                if (_7879)
                                {
                                    _7879 = true;
                                }
                                else
                                {
                                    _7879 = _7878.z < 0.0;
                                }
                                if (_7879)
                                {
                                    _7879 = true;
                                }
                                else
                                {
                                    _7879 = _7878.z > 1.0;
                                }
                                if (_7879)
                                {
                                    _7877 = 1.0;
                                    break;
                                }
                                float3 _7928 = _7878;
                                float2 _7932 = (_7928.xy * float2(0.5, -0.5)) + float2(0.5);
                                float3 _9358 = _7928;
                                _9358.x = _7932.x;
                                _9358.y = _7932.y;
                                _7878 = _9358;
                                float2 _7938 = _7720.zw * _7575;
                                int _7880;
                                if (_7673)
                                {
                                    _7880 = 1;
                                }
                                else
                                {
                                    _7880 = 0;
                                }
                                int _7943 = -_7880;
                                int _7881 = _7943;
                                float _7882 = 0.0;
                                float _7885;
                                for (;;)
                                {
                                    if (!(_7881 <= _7880))
                                    {
                                        break;
                                    }
                                    int _7883 = _7943;
                                    for (;;)
                                    {
                                        if (!(_7883 <= _7880))
                                        {
                                            break;
                                        }
                                        float2 _7976 = _7720.xy + (fast::clamp((_7878.xy * _7938) + float2(float(_7883), float(_7881)), float2(0.5), _7938 - float2(0.5)) / _7575);
                                        float _7978 = _7976.y;
                                        _7976.y = mix(_7978, 1.0 - _7978, draw.options.z);
                                        if ((_7878.z - draw.cascadeShadow.data[13].y) > dot(shadowImage.sample(shadowImageSmplr, _7976, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                        {
                                            _7885 = 1.0;
                                        }
                                        else
                                        {
                                            _7885 = 0.0;
                                        }
                                        _7883++;
                                        _7882 += _7885;
                                        continue;
                                    }
                                    _7881++;
                                    continue;
                                }
                                float _8009 = _7882;
                                if (_7880 == 1)
                                {
                                    _7882 = 9.0;
                                }
                                else
                                {
                                    _7882 = 1.0;
                                }
                                _7877 = 1.0 - ((draw.cascadeShadow.data[13].z * _8009) / _7882);
                                break;
                            } while(false);
                            _7577 = mix(_7729, _7877, _7708);
                            break;
                        }
                    }
                    _7577 = _7729;
                    break;
                } while(false);
                blocked = _7577;
            }
            else
            {
                if (directionalShadow)
                {
                    float4 _3381 = draw.shadowView * float4(in.input_worldPosition, 1.0);
                    float _3383 = _3381.w;
                    float3 q = _3381.xyz / float3(_3383);
                    if (_3383 > 0.0)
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
                        float2 _7478 = (q.xy * float2(0.5, -0.5)) + float2(0.5);
                        float2 _7473;
                        if (draw.options.z > 0.0)
                        {
                            _7473 = float2(_7478.x, 1.0 - _7478.y);
                        }
                        else
                        {
                            _7473 = _7478;
                        }
                        uint2 _7497 = uint2(shadowImage.get_width(), shadowImage.get_height());
                        float2 _3446 = float2(1.0) / float2(float(_7497.x), float(_7497.y));
                        if (draw.shadow.w == 3.0)
                        {
                            radius = 1;
                        }
                        else
                        {
                            radius = 0;
                        }
                        int _3456 = -radius;
                        y = _3456;
                        blocked = 0.0;
                        for (;;)
                        {
                            if (!(y <= radius))
                            {
                                break;
                            }
                            x = _3456;
                            for (;;)
                            {
                                if (!(x <= radius))
                                {
                                    break;
                                }
                                if ((q.z - draw.shadow.x) > dot(shadowImage.sample(shadowImageSmplr, (_7473 + (float2(float(x), float(y)) * _3446)), level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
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
        float3 toLight;
        bool caster;
        bool _47;
        float occlusion;
        float occlusion_1;
        float _8210;
        float _8260;
        float3 _8261;
        bool _8262;
        int _8263;
        float _8268;
        float3 _8440;
        bool _8441;
        int _8442;
        float _8443;
        float3 _8444;
        float _8661;
        int _8663;
        float4x4 _8664;
        bool _8665;
        float _8666;
        bool _8667;
        bool _8668;
        bool _8669;
        float4x4 _8670;
        float _8813;
        bool _8815;
        int _8816;
        float _8821;
        float _8961;
        bool _8963;
        int _8964;
        float _8969;
        float3 _9109;
        for (;;)
        {
            if (!(radius < int(draw.environment.data[0].w)))
            {
                break;
            }
            int _3539 = 2 * radius;
            int _3540 = 4 + _3539;
            bool _3544 = draw.environment.data[_3540].w > 0.0;
            if (_3544)
            {
                toLight = draw.environment.data[_3540].xyz - in.input_worldPosition;
            }
            else
            {
                toLight = draw.environment.data[_3540].xyz;
            }
            float _3555 = precise::max(length(toLight), 9.9999999747524270787835121154785e-07);
            if (_3544)
            {
                rawIdx = precise::max(1.0 - (_3555 / draw.environment.data[_3540].w), 0.0);
            }
            else
            {
                rawIdx = 1.0;
            }
            int _3573 = 5 + _3539;
            if (dot(draw.spotCones.data[radius].xyz, draw.spotCones.data[radius].xyz) > 0.0)
            {
                _8210 = smoothstep(draw.spotCones.data[radius].w, draw.environment.data[_3573].w, dot(-(toLight / float3(_3555)), draw.spotCones.data[radius].xyz));
            }
            else
            {
                _8210 = 1.0;
            }
            float gain = rawIdx * _8210;
            if (directionalShadow)
            {
                _36 = draw.environment.data[_3540].w == 0.0;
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
                    caster = _3544;
                }
                else
                {
                    caster = false;
                }
                if (caster)
                {
                    _47 = length(draw.environment.data[_3540].xyz - float4(draw.shadowView[3][0], draw.shadowView[3][1], draw.shadowView[3][2], _9409).xyz) < 9.9999997473787516355514526367188e-05;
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
            int _3660 = slot + 5;
            if (draw.boundShadow.data[_3660].z == 4.0)
            {
                _47 = true;
            }
            else
            {
                _47 = draw.boundShadow.data[_3660].z == 5.0;
            }
            if (_47)
            {
                float4x4 _8637 = transpose(float4x4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                float4x4 _8641 = transpose(float4x4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                float4x4 _8645 = transpose(float4x4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                uint2 _8652 = uint2(shadowImage.get_width(), shadowImage.get_height());
                float2 _8659 = float2(float(_8652.x), float(_8652.y));
                do
                {
                    int _8675 = int(draw.cascadeShadow.data[13].x);
                    if (_8675 < 2)
                    {
                        _8661 = 1.0;
                        break;
                    }
                    int _8662 = 0;
                    for (;;)
                    {
                        if (!(_8662 < 3))
                        {
                            _8663 = -1;
                            _8666 = 0.0;
                            break;
                        }
                        if (_8662 >= _8675)
                        {
                            _8663 = -1;
                            _8666 = 0.0;
                            break;
                        }
                        if (_8662 == 0)
                        {
                            _8664 = _8637;
                        }
                        else
                        {
                            if (_8662 == 1)
                            {
                                _8664 = _8641;
                            }
                            else
                            {
                                _8664 = _8645;
                            }
                        }
                        float4 _8703 = float4(in.input_worldPosition, 1.0) * _8664;
                        float _8705 = _8703.w;
                        float3 _8707 = _8703.xyz / float3(_8705);
                        if (_8705 > 0.0)
                        {
                            _8665 = abs(_8707.x) <= 1.0;
                        }
                        else
                        {
                            _8665 = false;
                        }
                        if (_8665)
                        {
                            _8667 = abs(_8707.y) <= 1.0;
                        }
                        else
                        {
                            _8667 = false;
                        }
                        if (_8667)
                        {
                            _8668 = _8707.z >= 0.0;
                        }
                        else
                        {
                            _8668 = false;
                        }
                        if (_8668)
                        {
                            _8669 = _8707.z <= 1.0;
                        }
                        else
                        {
                            _8669 = false;
                        }
                        if (_8669)
                        {
                            _8663 = _8662;
                            _8666 = precise::max(abs(_8707.x), abs(_8707.y));
                            break;
                        }
                        _8662++;
                        continue;
                    }
                    if (_8663 < 0)
                    {
                        _8661 = 1.0;
                        break;
                    }
                    float _8755 = draw.cascadeShadow.data[14].z / float(_8675);
                    bool _8757 = draw.cascadeShadow.data[13].w > 0.5;
                    if (_8663 == 0)
                    {
                        _8664 = _8637;
                    }
                    else
                    {
                        if (_8663 == 1)
                        {
                            _8664 = _8641;
                        }
                        else
                        {
                            _8664 = _8645;
                        }
                    }
                    float4 _8775 = float4(draw.cascadeShadow.data[14].x + (float(_8663) * _8755), draw.cascadeShadow.data[14].y, _8755, draw.cascadeShadow.data[14].w);
                    do
                    {
                        float4 _8826 = float4(in.input_worldPosition, 1.0) * _8664;
                        float _8828 = _8826.w;
                        float3 _8814 = _8826.xyz / float3(_8828);
                        if (_8828 <= 0.0)
                        {
                            _8815 = true;
                        }
                        else
                        {
                            _8815 = abs(_8814.x) > 1.0;
                        }
                        if (_8815)
                        {
                            _8815 = true;
                        }
                        else
                        {
                            _8815 = abs(_8814.y) > 1.0;
                        }
                        if (_8815)
                        {
                            _8815 = true;
                        }
                        else
                        {
                            _8815 = _8814.z < 0.0;
                        }
                        if (_8815)
                        {
                            _8815 = true;
                        }
                        else
                        {
                            _8815 = _8814.z > 1.0;
                        }
                        if (_8815)
                        {
                            _8813 = 1.0;
                            break;
                        }
                        float3 _8864 = _8814;
                        float2 _8868 = (_8864.xy * float2(0.5, -0.5)) + float2(0.5);
                        float3 _9398 = _8864;
                        _9398.x = _8868.x;
                        _9398.y = _8868.y;
                        _8814 = _9398;
                        float2 _8874 = _8775.zw * _8659;
                        if (_8757)
                        {
                            _8816 = 1;
                        }
                        else
                        {
                            _8816 = 0;
                        }
                        int _8879 = -_8816;
                        int _8817 = _8879;
                        float _8818 = 0.0;
                        for (;;)
                        {
                            if (!(_8817 <= _8816))
                            {
                                break;
                            }
                            int _8819 = _8879;
                            for (;;)
                            {
                                if (!(_8819 <= _8816))
                                {
                                    break;
                                }
                                float2 _8912 = _8775.xy + (fast::clamp((_8814.xy * _8874) + float2(float(_8819), float(_8817)), float2(0.5), _8874 - float2(0.5)) / _8659);
                                float _8914 = _8912.y;
                                _8912.y = mix(_8914, 1.0 - _8914, draw.options.z);
                                if ((_8814.z - draw.cascadeShadow.data[13].y) > dot(shadowImage.sample(shadowImageSmplr, _8912, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    _8821 = 1.0;
                                }
                                else
                                {
                                    _8821 = 0.0;
                                }
                                _8819++;
                                _8818 += _8821;
                                continue;
                            }
                            _8817++;
                            continue;
                        }
                        float _8945 = _8818;
                        if (_8816 == 1)
                        {
                            _8818 = 9.0;
                        }
                        else
                        {
                            _8818 = 1.0;
                        }
                        _8813 = 1.0 - ((draw.cascadeShadow.data[13].z * _8945) / _8818);
                        break;
                    } while(false);
                    if (draw.cascadeShadow.data[12].w > 0.0)
                    {
                        _8665 = (_8663 + 1) < _8675;
                    }
                    else
                    {
                        _8665 = false;
                    }
                    if (_8665)
                    {
                        float _8792 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _8666);
                        if (_8792 > 0.0)
                        {
                            int _8796 = _8663 + 1;
                            if (_8796 == 1)
                            {
                                _8670 = _8641;
                            }
                            else
                            {
                                _8670 = _8645;
                            }
                            float4 _8804 = float4(draw.cascadeShadow.data[14].x + (float(_8796) * _8755), draw.cascadeShadow.data[14].y, _8755, draw.cascadeShadow.data[14].w);
                            do
                            {
                                float4 _8974 = float4(in.input_worldPosition, 1.0) * _8670;
                                float _8976 = _8974.w;
                                float3 _8962 = _8974.xyz / float3(_8976);
                                if (_8976 <= 0.0)
                                {
                                    _8963 = true;
                                }
                                else
                                {
                                    _8963 = abs(_8962.x) > 1.0;
                                }
                                if (_8963)
                                {
                                    _8963 = true;
                                }
                                else
                                {
                                    _8963 = abs(_8962.y) > 1.0;
                                }
                                if (_8963)
                                {
                                    _8963 = true;
                                }
                                else
                                {
                                    _8963 = _8962.z < 0.0;
                                }
                                if (_8963)
                                {
                                    _8963 = true;
                                }
                                else
                                {
                                    _8963 = _8962.z > 1.0;
                                }
                                if (_8963)
                                {
                                    _8961 = 1.0;
                                    break;
                                }
                                float3 _9012 = _8962;
                                float2 _9016 = (_9012.xy * float2(0.5, -0.5)) + float2(0.5);
                                float3 _9404 = _9012;
                                _9404.x = _9016.x;
                                _9404.y = _9016.y;
                                _8962 = _9404;
                                float2 _9022 = _8804.zw * _8659;
                                if (_8757)
                                {
                                    _8964 = 1;
                                }
                                else
                                {
                                    _8964 = 0;
                                }
                                int _9027 = -_8964;
                                int _8965 = _9027;
                                float _8966 = 0.0;
                                for (;;)
                                {
                                    if (!(_8965 <= _8964))
                                    {
                                        break;
                                    }
                                    int _8967 = _9027;
                                    for (;;)
                                    {
                                        if (!(_8967 <= _8964))
                                        {
                                            break;
                                        }
                                        float2 _9060 = _8804.xy + (fast::clamp((_8962.xy * _9022) + float2(float(_8967), float(_8965)), float2(0.5), _9022 - float2(0.5)) / _8659);
                                        float _9062 = _9060.y;
                                        _9060.y = mix(_9062, 1.0 - _9062, draw.options.z);
                                        if ((_8962.z - draw.cascadeShadow.data[13].y) > dot(shadowImage.sample(shadowImageSmplr, _9060, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                        {
                                            _8969 = 1.0;
                                        }
                                        else
                                        {
                                            _8969 = 0.0;
                                        }
                                        _8967++;
                                        _8966 += _8969;
                                        continue;
                                    }
                                    _8965++;
                                    continue;
                                }
                                float _9093 = _8966;
                                if (_8964 == 1)
                                {
                                    _8966 = 9.0;
                                }
                                else
                                {
                                    _8966 = 1.0;
                                }
                                _8961 = 1.0 - ((draw.cascadeShadow.data[13].z * _9093) / _8966);
                                break;
                            } while(false);
                            _8661 = mix(_8813, _8961, _8792);
                            break;
                        }
                    }
                    _8661 = _8813;
                    break;
                } while(false);
                occlusion_1 = occlusion * _8661;
            }
            else
            {
                if (draw.boundShadow.data[_3660].z > 0.0)
                {
                    float4x4 _8244 = transpose(float4x4(draw.boundShadow.data[slot], draw.boundShadow.data[slot + 1], draw.boundShadow.data[slot + 2], draw.boundShadow.data[slot + 3]));
                    int _3694 = slot + 4;
                    uint2 _8251 = uint2(shadowImage.get_width(), shadowImage.get_height());
                    float2 _8258 = float2(float(_8251.x), float(_8251.y));
                    do
                    {
                        float2 _8273 = draw.boundShadow.data[_3694].zw * _8258;
                        if (draw.boundShadow.data[_3660].z == 2.0)
                        {
                            float3 _8328 = in.input_worldPosition - float4(_8244[0].w, _8244[1].w, _8244[2].w, _9409).xyz;
                            do
                            {
                                float3 _8448 = abs(_8328);
                                float _8449 = _8448.x;
                                float _8450 = _8448.y;
                                if (_8449 >= _8450)
                                {
                                    _8441 = _8449 >= _8448.z;
                                }
                                else
                                {
                                    _8441 = false;
                                }
                                if (_8441)
                                {
                                    bool _8495 = _8328.x >= 0.0;
                                    if (_8495)
                                    {
                                        _8442 = 0;
                                    }
                                    else
                                    {
                                        _8442 = 1;
                                    }
                                    if (_8495)
                                    {
                                        _8443 = _8328.z;
                                    }
                                    else
                                    {
                                        _8443 = -_8328.z;
                                    }
                                    _8444 = float3(_8443, _8328.y, _8449);
                                }
                                else
                                {
                                    float _8459 = _8448.z;
                                    if (_8450 >= _8459)
                                    {
                                        bool _8478 = _8328.y >= 0.0;
                                        if (_8478)
                                        {
                                            _8442 = 2;
                                        }
                                        else
                                        {
                                            _8442 = 3;
                                        }
                                        if (_8478)
                                        {
                                            _8443 = -_8328.z;
                                        }
                                        else
                                        {
                                            _8443 = _8328.z;
                                        }
                                        _8444 = float3(-_8328.x, _8443, _8450);
                                    }
                                    else
                                    {
                                        bool _8463 = _8328.z >= 0.0;
                                        if (_8463)
                                        {
                                            _8442 = 4;
                                        }
                                        else
                                        {
                                            _8442 = 5;
                                        }
                                        if (_8463)
                                        {
                                            _8443 = -_8328.x;
                                        }
                                        else
                                        {
                                            _8443 = _8328.x;
                                        }
                                        _8444 = float3(_8443, _8328.y, _8459);
                                    }
                                }
                                float4 _8569 = float4(_9409, _9409, _9409, _8244[3].x);
                                float _8510 = _8569.w;
                                float4 _8588 = float4(_9409, _9409, _9409, _8244[3].y);
                                float _8512 = _8588.w;
                                if (_8444.z < _8510)
                                {
                                    _8441 = true;
                                }
                                else
                                {
                                    _8441 = _8444.z > _8512;
                                }
                                if (_8441)
                                {
                                    _8440 = float3(0.0, 0.0, -1.0);
                                    break;
                                }
                                float2 _8523 = float2(1.5, 1.0) / _8273;
                                _8440 = float3((fast::clamp(((_8444.xy * float2(0.5, -0.5)) / float2(_8444.z)) + float2(0.5), _8523, float2(1.0) - _8523) + float2(float(_8442 - 3 * (_8442 / 3)), float(_8442 / 3))) * float2(0.3333333432674407958984375, 0.5), (_8512 / (_8512 - _8510)) * (1.0 - (_8510 / _8444.z)));
                                break;
                            } while(false);
                            _8261 = _8440;
                            if (_8440.z < 0.0)
                            {
                                _8260 = 1.0;
                                break;
                            }
                        }
                        else
                        {
                            float4 _8278 = float4(in.input_worldPosition, 1.0) * _8244;
                            float _8280 = _8278.w;
                            _8261 = _8278.xyz / float3(_8280);
                            if (_8280 <= 0.0)
                            {
                                _8262 = true;
                            }
                            else
                            {
                                _8262 = abs(_8261.x) > 1.0;
                            }
                            if (_8262)
                            {
                                _8262 = true;
                            }
                            else
                            {
                                _8262 = abs(_8261.y) > 1.0;
                            }
                            if (_8262)
                            {
                                _8262 = true;
                            }
                            else
                            {
                                _8262 = _8261.z < 0.0;
                            }
                            if (_8262)
                            {
                                _8262 = true;
                            }
                            else
                            {
                                _8262 = _8261.z > 1.0;
                            }
                            if (_8262)
                            {
                                _8260 = 1.0;
                                break;
                            }
                            float3 _8316 = _8261;
                            float2 _8320 = (_8316.xy * float2(0.5, -0.5)) + float2(0.5);
                            float3 _9380 = _8316;
                            _9380.x = _8320.x;
                            _9380.y = _8320.y;
                            _8261 = _9380;
                        }
                        if (draw.boundShadow.data[_3660].z == 3.0)
                        {
                            _8263 = 1;
                        }
                        else
                        {
                            _8263 = 0;
                        }
                        int _8340 = -_8263;
                        int _8264 = _8340;
                        float _8265 = 0.0;
                        for (;;)
                        {
                            if (!(_8264 <= _8263))
                            {
                                break;
                            }
                            int _8266 = _8340;
                            for (;;)
                            {
                                if (!(_8266 <= _8263))
                                {
                                    break;
                                }
                                float2 _8373 = draw.boundShadow.data[_3694].xy + (fast::clamp((_8261.xy * _8273) + float2(float(_8266), float(_8264)), float2(0.5), _8273 - float2(0.5)) / _8258);
                                float _8375 = _8373.y;
                                _8373.y = mix(_8375, 1.0 - _8375, draw.options.z);
                                if ((_8261.z - draw.boundShadow.data[_3660].x) > dot(shadowImage.sample(shadowImageSmplr, _8373, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    _8268 = 1.0;
                                }
                                else
                                {
                                    _8268 = 0.0;
                                }
                                _8266++;
                                _8265 += _8268;
                                continue;
                            }
                            _8264++;
                            continue;
                        }
                        float _8408 = _8265;
                        if (_8263 == 1)
                        {
                            _8265 = 9.0;
                        }
                        else
                        {
                            _8265 = 1.0;
                        }
                        _8260 = 1.0 - ((draw.boundShadow.data[_3660].y * _8408) / _8265);
                        break;
                    } while(false);
                    occlusion_1 = occlusion * _8260;
                }
                else
                {
                    occlusion_1 = occlusion;
                }
            }
            float3 radiance = ((draw.environment.data[_3573].xyz * gain) * gain) * occlusion_1;
            float3 direction = toLight / float3(_3555);
            if (draw.physical.x > 0.0)
            {
                do
                {
                    float _9114 = precise::max(dot(normal, direction), 0.0);
                    if (_9114 <= 0.0)
                    {
                        _9109 = float3(0.0);
                        break;
                    }
                    float _9119 = precise::max(dot(normal, eye), 0.001000000047497451305389404296875);
                    float3 _9120 = eye + direction;
                    float3 _9124 = _9120 * rsqrt(precise::max(dot(_9120, _9120), 9.9999999747524270787835121154785e-07));
                    float _9126 = precise::max(dot(normal, _9124), 0.0);
                    float _9129 = precise::max(roughness, 0.0900000035762786865234375);
                    float _9132 = ((_9129 * _9129) * _9129) * _9129;
                    float _9136 = ((_9126 * _9126) * (_9132 - 1.0)) + 1.0;
                    float _9141 = 1.0 - _9132;
                    float3 _9155 = mix(float3(0.039999999105930328369140625), albedo, float3(metallic));
                    float3 _9160 = _9155 + ((float3(1.0) - _9155) * powr(1.0 - fast::clamp(dot(eye, _9124), 0.0, 1.0), 5.0));
                    _9109 = (((((float3(1.0) - _9160) * albedo) * (1.0 - metallic)) * float3(0.3183098733425140380859375)) + ((_9160 * (_9132 / ((3.1415927410125732421875 * _9136) * _9136))) * (0.5 / precise::max((_9114 * sqrt(((_9119 * _9119) * _9141) + _9132)) + (_9119 * sqrt(((_9114 * _9114) * _9141) + _9132)), 9.9999997473787516355514526367188e-06)))) * _9114;
                    break;
                } while(false);
                reflected += (radiance * _9109);
            }
            else
            {
                light += (radiance * precise::max(dot(normal, direction), 0.0));
            }
            radius++;
            continue;
        }
        int _4055 = min(int(draw.clusterParams.x + 0.5), 248);
        float3 reflected_1;
        if (_4055 > 0)
        {
            int _4080 = max(int(float2(_9409, float(uint2(clusterDataImage.get_width(), clusterDataImage.get_height()).y)).y + 0.5), 1);
            bool useCluster = draw.clusterGridParams.w > 0.5;
            if (useCluster)
            {
                int _4091 = max(int(draw.clusterGridParams.x + 0.5), 1);
                int _4096 = max(int(draw.clusterGridParams.y + 0.5), 1);
                int _4101 = max(int(draw.clusterGridParams.z + 0.5), 1);
                float2 ndc = in.input_currClip.xy / float2(precise::max(abs(in.input_currClip.w), 9.9999999747524270787835121154785e-07));
                int clusterIdx = ((clamp(int(floor((log(precise::max(-dot(draw.clusterViewZ, float4(in.input_worldPosition, 1.0)), draw.clusterDepthParams.x) / precise::max(draw.clusterDepthParams.x, 9.9999999747524270787835121154785e-07)) * draw.clusterDepthParams.y) * float(_4101))), 0, _4101 - 1) * (_4091 * _4096)) + (clamp(int(floor(((ndc.y * 0.5) + 0.5) * float(_4096))), 0, _4096 - 1) * _4091)) + clamp(int(floor(((ndc.x * 0.5) + 0.5) * float(_4091))), 0, _4091 - 1);
                if (draw.clusterDepthParams.z > 0.5)
                {
                    y = (max(int(float2(_9409, float(uint2(clusterGridImage.get_width(), clusterGridImage.get_height()).y)).y + 0.5), 1) - 1) - clusterIdx;
                }
                else
                {
                    y = clusterIdx;
                }
                int _4189 = y;
                y = min(int(clusterGridImage.read(uint2(int2(0, _4189)), 0).x + 0.5), 64);
                x = _4189;
            }
            else
            {
                y = _4055;
                x = 0;
            }
            int k = 0;
            int e;
            int row;
            float3 light_1;
            float _9201;
            float3 _9214;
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
                            directionalShadow = e_1 >= _4055;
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
                        row = (_4080 - 1) - e;
                    }
                    else
                    {
                        row = e;
                    }
                    float4 _sampled_5 = clusterDataImage.read(uint2(int2(0, row)), 0);
                    float4 _sampled_6 = clusterDataImage.read(uint2(int2(1, row)), 0);
                    float4 _sampled_7 = clusterDataImage.read(uint2(int2(2, row)), 0);
                    float _4298 = _sampled_5.w;
                    bool _4299 = _4298 > 0.0;
                    if (_4299)
                    {
                        toLight = _sampled_5.xyz - in.input_worldPosition;
                    }
                    else
                    {
                        toLight = _sampled_5.xyz;
                    }
                    float _4310 = precise::max(length(toLight), 9.9999999747524270787835121154785e-07);
                    if (_4299)
                    {
                        directionalShadow = _4310 >= _4298;
                    }
                    else
                    {
                        directionalShadow = false;
                    }
                    if (directionalShadow)
                    {
                        break;
                    }
                    if (_4299)
                    {
                        rawIdx = precise::max(1.0 - (_4310 / _4298), 0.0);
                    }
                    else
                    {
                        rawIdx = 1.0;
                    }
                    float3 direction_1 = toLight / float3(_4310);
                    float3 _4331 = _sampled_7.xyz;
                    if (dot(_4331, _4331) > 0.0)
                    {
                        _9201 = smoothstep(_sampled_7.w, _sampled_6.w, dot(-direction_1, _4331));
                    }
                    else
                    {
                        _9201 = 1.0;
                    }
                    float gain_1 = rawIdx * _9201;
                    float3 radiance_1 = (_sampled_6.xyz * gain_1) * gain_1;
                    if (draw.physical.x > 0.0)
                    {
                        do
                        {
                            float _9219 = precise::max(dot(normal, direction_1), 0.0);
                            if (_9219 <= 0.0)
                            {
                                _9214 = float3(0.0);
                                break;
                            }
                            float _9224 = precise::max(dot(normal, eye), 0.001000000047497451305389404296875);
                            float3 _9225 = eye + direction_1;
                            float3 _9229 = _9225 * rsqrt(precise::max(dot(_9225, _9225), 9.9999999747524270787835121154785e-07));
                            float _9231 = precise::max(dot(normal, _9229), 0.0);
                            float _9234 = precise::max(roughness, 0.0900000035762786865234375);
                            float _9237 = ((_9234 * _9234) * _9234) * _9234;
                            float _9241 = ((_9231 * _9231) * (_9237 - 1.0)) + 1.0;
                            float _9246 = 1.0 - _9237;
                            float3 _9260 = mix(float3(0.039999999105930328369140625), albedo, float3(metallic));
                            float3 _9265 = _9260 + ((float3(1.0) - _9260) * powr(1.0 - fast::clamp(dot(eye, _9229), 0.0, 1.0), 5.0));
                            _9214 = (((((float3(1.0) - _9265) * albedo) * (1.0 - metallic)) * float3(0.3183098733425140380859375)) + ((_9265 * (_9237 / ((3.1415927410125732421875 * _9241) * _9241))) * (0.5 / precise::max((_9219 * sqrt(((_9224 * _9224) * _9246) + _9237)) + (_9224 * sqrt(((_9219 * _9219) * _9246) + _9237)), 9.9999997473787516355514526367188e-06)))) * _9219;
                            break;
                        } while(false);
                        reflected_1 = reflected + (radiance_1 * _9214);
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
        float fog = (draw.environment.data[1].w * length(in.input_worldPosition - draw.environment.data[2].xyz)) * exp(fast::clamp((-(in.input_worldPosition.y - draw.environment.data[3].x)) * draw.environment.data[2].w, -20.0, 20.0));
        float3 fogOffset = in.input_worldPosition - draw.environment.data[2].xyz;
        float3 _4427 = fogOffset / float3(precise::max(length(fogOffset), 9.9999999747524270787835121154785e-07));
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
                    int _4442 = 2 * radius;
                    int _4443 = 4 + _4442;
                    if (draw.environment.data[_4443].w != 0.0)
                    {
                        break;
                    }
                    if (length(draw.environment.data[22].xyz) > 0.0)
                    {
                        reflected_1 = draw.environment.data[22].xyz;
                    }
                    else
                    {
                        reflected_1 = draw.environment.data[_4443].xyz;
                    }
                    float _4481 = draw.environment.data[3].z * draw.environment.data[3].z;
                    reflected_1 = draw.environment.data[1].xyz + (((draw.environment.data[5 + _4442].xyz * draw.environment.data[3].y) * (1.0 - _4481)) / float3(powr(precise::max((1.0 + _4481) - ((2.0 * draw.environment.data[3].z) * dot(_4427, fast::normalize(reflected_1))), 9.9999997473787516355514526367188e-05), 1.5)));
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
        float localFog = (draw.environment.data[20].w * length(in.input_worldPosition - draw.environment.data[2].xyz)) * exp(fast::clamp((-(in.input_worldPosition.y - draw.environment.data[21].x)) * draw.environment.data[21].y, -20.0, 20.0));
        float3 _4534 = mix(mix(toLight, reflected_1, float3(1.0 - exp((-fog) * fog))), draw.environment.data[20].xyz, float3(1.0 - exp((-localFog) * localFog)));
        if (draw.material.x == 4.0)
        {
            out.entryPointParam_mesh3dFragment = float4(mix(float3(1.0), _4534, float3(alpha)), alpha);
            break;
        }
        out.entryPointParam_mesh3dFragment = float4(_4534 * alpha, alpha);
        break;
    } while(false);
    return out;
}

