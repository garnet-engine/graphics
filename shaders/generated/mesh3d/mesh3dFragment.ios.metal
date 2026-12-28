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

constant float _10706 = {};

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
    bool _6173 = false;
    mesh3dFragment_out out = {};
    do
    {
        if ((dot(draw.clipPlane.xyz, in.input_worldPosition) + draw.clipPlane.w) < 0.0)
        {
            discard_fragment();
        }
        float2 _10558 = in.input_texcoord;
        float2 _10559 = in.input_texcoord1;
        float2 _10560 = in.input_texcoord2;
        float2 _10561 = in.input_texcoord3;
        float2 _5658;
        do
        {
            if (draw.material.w > 2.5)
            {
                _5658 = _10561;
                break;
            }
            if (draw.material.w > 1.5)
            {
                _5658 = _10560;
                break;
            }
            if (draw.material.w > 0.5)
            {
                _5658 = _10559;
                break;
            }
            _5658 = _10558;
            break;
        } while(false);
        float3 _5684 = float3(_5658, 1.0);
        float _5688 = dot(draw.uvU.xyz, _5684);
        float _5692 = dot(draw.uvV.xyz, _5684);
        float2 _5681;
        if (draw.options.y > 0.0)
        {
            _5681 = float2(_5688, 1.0 - _5692);
        }
        else
        {
            _5681 = float2(_5688, _5692);
        }
        float4 _sampled = base.sample(baseSmplr, _5681);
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
            float3 _553 = fract(float3(1.0, 255.0, 65025.0) * fast::clamp(gl_FragCoord.z, 0.0, 0.999999940395355224609375));
            float2 _559 = _553.xy - (_553.yz * float2(0.0039215688593685626983642578125));
            float3 _10628 = _553;
            _10628.x = _559.x;
            _10628.y = _559.y;
            out.entryPointParam_mesh3dFragment = float4(_10628, 1.0);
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
            uint2 _5710 = uint2(sceneDepthImage.get_width(), sceneDepthImage.get_height());
            float4 _sampled_1 = sceneDepthImage.read(uint2(int3(clamp(int2(floor(gl_FragCoord.xy)), int2(0), int2(float2(float(_5710.x), float(_5710.y))) - int2(1)), 0).xy), 0);
            float sceneD = _sampled_1.x;
            if (sceneD < 1.0)
            {
                float2 _703 = ((gl_FragCoord.xy * draw.sceneDepthParams.xy) * 2.0) - float2(1.0);
                _703.y = _703.y * draw.sceneDepthParams.w;
                float4 _717 = draw.inverseViewProjection * float4(_703, sceneD, 1.0);
                alpha *= smoothstep(0.0, draw.sceneDepthParams.z, length((_717.xyz / float3(_717.w)) - in.input_worldPosition));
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
            float4 _10634 = texel;
            _10634.x = geomNormal.x;
            _10634.y = geomNormal.y;
            _10634.z = geomNormal.z;
            texel = _10634;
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
            float _5737 = abs(draw.mapFlags.x) - 1.0;
            float2 _10566 = in.input_texcoord;
            float2 _10567 = in.input_texcoord1;
            float2 _10568 = in.input_texcoord2;
            float2 _10569 = in.input_texcoord3;
            float2 _5739;
            do
            {
                if (_5737 > 2.5)
                {
                    _5739 = _10569;
                    break;
                }
                if (_5737 > 1.5)
                {
                    _5739 = _10568;
                    break;
                }
                if (_5737 > 0.5)
                {
                    _5739 = _10567;
                    break;
                }
                _5739 = _10566;
                break;
            } while(false);
            float2 _5762;
            if (draw.mapFlags.x < 0.0)
            {
                _5762 = float2(_5739.x, 1.0 - _5739.y);
            }
            else
            {
                _5762 = _5739;
            }
            float4 _sampled_2 = metallicRoughnessMap.sample(metallicRoughnessMapSmplr, _5762);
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
            float _5777 = abs(draw.mapFlags.y) - 1.0;
            float2 _10574 = in.input_texcoord;
            float2 _10575 = in.input_texcoord1;
            float2 _10576 = in.input_texcoord2;
            float2 _10577 = in.input_texcoord3;
            float2 _5779;
            do
            {
                if (_5777 > 2.5)
                {
                    _5779 = _10577;
                    break;
                }
                if (_5777 > 1.5)
                {
                    _5779 = _10576;
                    break;
                }
                if (_5777 > 0.5)
                {
                    _5779 = _10575;
                    break;
                }
                _5779 = _10574;
                break;
            } while(false);
            float2 _5802;
            if (draw.mapFlags.y < 0.0)
            {
                _5802 = float2(_5779.x, 1.0 - _5779.y);
            }
            else
            {
                _5802 = _5779;
            }
            float4 _sampled_3 = normalMap.sample(normalMapSmplr, _5802);
            float3 encoded = _sampled_3.xyz;
            if (draw.probeGrid.w > 0.5)
            {
                float3 _5913;
                do
                {
                    float3 _5922 = in.input_worldTangent.xyz - (geomNormal * dot(geomNormal, in.input_worldTangent.xyz));
                    float _5923 = dot(_5922, _5922);
                    if (_5923 < 9.9999999600419720025001879548654e-13)
                    {
                        _5913 = geomNormal;
                        break;
                    }
                    float3 _5928 = _5922 * rsqrt(_5923);
                    float _5914;
                    if (in.input_worldTangent.w < 0.0)
                    {
                        _5914 = -1.0;
                    }
                    else
                    {
                        _5914 = 1.0;
                    }
                    float3 _5939 = (encoded * 2.0) - float3(1.0);
                    float3 _5949 = ((_5928 * (_5939.x * draw.physical.w)) + ((cross(geomNormal, _5928) * _5914) * (_5939.y * draw.physical.w))) + (geomNormal * _5939.z);
                    float3 _5915;
                    if (dot(_5949, _5949) > 9.9999999600419720025001879548654e-13)
                    {
                        _5915 = fast::normalize(_5949);
                    }
                    else
                    {
                        _5915 = geomNormal;
                    }
                    _5913 = _5915;
                    break;
                } while(false);
                normal = _5913;
            }
            else
            {
                float3 _5816 = dfdx(in.input_worldPosition);
                float3 _5823 = dfdy(in.input_worldPosition);
                float3 _5820 = -_5823;
                float2 _5826 = dfdx(_5779);
                float2 _5833 = dfdy(_5779);
                float2 _5830 = -_5833;
                float3 _5835;
                do
                {
                    float _5841 = _5826.x;
                    float _5842 = _5830.y;
                    float _5844 = _5826.y;
                    float _5845 = _5830.x;
                    float _5847 = (_5841 * _5842) - (_5844 * _5845);
                    if (abs(_5847) < 9.999999717180685365747194737196e-10)
                    {
                        _5835 = geomNormal;
                        break;
                    }
                    float _5900;
                    if (_5847 > 0.0)
                    {
                        _5900 = 1.0;
                    }
                    else
                    {
                        if (_5847 < 0.0)
                        {
                            _5900 = -1.0;
                        }
                        else
                        {
                            _5900 = 0.0;
                        }
                    }
                    float3 _5856 = ((_5816 * _5842) - (_5820 * _5844)) * _5900;
                    float3 _5859 = _5856 - (geomNormal * dot(geomNormal, _5856));
                    float _5860 = dot(_5859, _5859);
                    if (_5860 < 9.9999999600419720025001879548654e-13)
                    {
                        _5835 = geomNormal;
                        break;
                    }
                    float3 _5865 = _5859 * rsqrt(_5860);
                    float3 _5866 = cross(geomNormal, _5865);
                    float _5836;
                    if (dot(_5866, ((_5820 * _5841) - (_5816 * _5845)) * _5900) < 0.0)
                    {
                        _5836 = -1.0;
                    }
                    else
                    {
                        _5836 = 1.0;
                    }
                    float3 _5880 = (encoded * 2.0) - float3(1.0);
                    float3 _5890 = ((_5865 * (_5880.x * draw.physical.w)) + ((_5866 * _5836) * (_5880.y * draw.physical.w))) + (geomNormal * _5880.z);
                    float3 _5837;
                    if (dot(_5890, _5890) > 9.9999999600419720025001879548654e-13)
                    {
                        _5837 = fast::normalize(_5890);
                    }
                    else
                    {
                        _5837 = geomNormal;
                    }
                    _5835 = _5837;
                    break;
                } while(false);
                normal = _5835;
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
            float _5962 = abs(draw.mapFlags.z) - 1.0;
            float2 _10582 = in.input_texcoord;
            float2 _10583 = in.input_texcoord1;
            float2 _10584 = in.input_texcoord2;
            float2 _10585 = in.input_texcoord3;
            float2 _5964;
            do
            {
                if (_5962 > 2.5)
                {
                    _5964 = _10585;
                    break;
                }
                if (_5962 > 1.5)
                {
                    _5964 = _10584;
                    break;
                }
                if (_5962 > 0.5)
                {
                    _5964 = _10583;
                    break;
                }
                _5964 = _10582;
                break;
            } while(false);
            float2 _5987;
            if (draw.mapFlags.z < 0.0)
            {
                _5987 = float2(_5964.x, 1.0 - _5964.y);
            }
            else
            {
                _5987 = _5964;
            }
            ambientOcclusion = mix(1.0, occlusionMap.sample(occlusionMapSmplr, _5987).x, draw.emission.w);
        }
        else
        {
            ambientOcclusion = 1.0;
        }
        float3 mappedEmission;
        if (draw.mapFlags.w != 0.0)
        {
            float _6002 = abs(draw.mapFlags.w) - 1.0;
            float2 _10590 = in.input_texcoord;
            float2 _10591 = in.input_texcoord1;
            float2 _10592 = in.input_texcoord2;
            float2 _10593 = in.input_texcoord3;
            float2 _6004;
            do
            {
                if (_6002 > 2.5)
                {
                    _6004 = _10593;
                    break;
                }
                if (_6002 > 1.5)
                {
                    _6004 = _10592;
                    break;
                }
                if (_6002 > 0.5)
                {
                    _6004 = _10591;
                    break;
                }
                _6004 = _10590;
                break;
            } while(false);
            float2 _6027;
            if (draw.mapFlags.w < 0.0)
            {
                _6027 = float2(_6004.x, 1.0 - _6004.y);
            }
            else
            {
                _6027 = _6004;
            }
            mappedEmission = draw.emission.xyz * emissiveMap.sample(emissiveMapSmplr, _6027).xyz;
        }
        else
        {
            mappedEmission = draw.emission.xyz;
        }
        float3 albedo = (texel.xyz * draw.tint.xyz) * in.input_vertexColor.xyz;
        int debugView = int(draw.options.w + 0.5);
        if (debugView != 0)
        {
            if (debugView == 8)
            {
                out.entryPointParam_mesh3dFragment = float4(float3(roughness * alpha), alpha);
                break;
            }
            if (debugView == 9)
            {
                out.entryPointParam_mesh3dFragment = float4(float3(metallic * alpha), alpha);
                break;
            }
            if (debugView == 10)
            {
                float2 _10598 = in.input_texcoord;
                float2 _10599 = in.input_texcoord1;
                float2 _10600 = in.input_texcoord2;
                float2 _10601 = in.input_texcoord3;
                float2 _6040;
                do
                {
                    if (draw.material.w > 2.5)
                    {
                        _6040 = _10601;
                        break;
                    }
                    if (draw.material.w > 1.5)
                    {
                        _6040 = _10600;
                        break;
                    }
                    if (draw.material.w > 0.5)
                    {
                        _6040 = _10599;
                        break;
                    }
                    _6040 = _10598;
                    break;
                } while(false);
                out.entryPointParam_mesh3dFragment = float4(float3(fract(_6040), 0.20000000298023223876953125) * alpha, alpha);
                break;
            }
            if (debugView == 11)
            {
                out.entryPointParam_mesh3dFragment = float4(float3(ambientOcclusion * alpha), alpha);
                break;
            }
            if (debugView == 12)
            {
                out.entryPointParam_mesh3dFragment = float4(mappedEmission * alpha, alpha);
                break;
            }
            float4 _6064;
            do
            {
                if (debugView == 1)
                {
                    _6064 = float4(0.819999992847442626953125, 0.89999997615814208984375, 1.0, 1.0);
                    break;
                }
                if (debugView == 2)
                {
                    _6064 = float4(albedo * alpha, alpha);
                    break;
                }
                if (debugView == 3)
                {
                    _6064 = float4((normal * 0.5) + float3(0.5), 1.0);
                    break;
                }
                if (debugView == 4)
                {
                    float _6095 = exp(length(in.input_worldPosition - draw.environment.data[2].xyz) * (-0.039999999105930328369140625));
                    _6064 = float4(_6095, _6095, _6095, 1.0);
                    break;
                }
                if (debugView == 7)
                {
                    _6064 = float4(draw.tint.xyz * alpha, alpha);
                    break;
                }
                if (debugView == 5)
                {
                    _6064 = float4(0.10999999940395355224609375, 0.04500000178813934326171875, 0.017999999225139617919921875, 0.10999999940395355224609375);
                    break;
                }
                float4x4 _6164 = transpose(float4x4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                float4x4 _6168 = transpose(float4x4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                float4x4 _6172 = transpose(float4x4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                _6173 = false;
                int _6174;
                do
                {
                    int _6185 = int(draw.cascadeShadow.data[13].x);
                    if (_6185 < 2)
                    {
                        _6173 = true;
                        _6174 = -1;
                        break;
                    }
                    int _6175 = 0;
                    float4x4 _6176;
                    bool _6177;
                    bool _6178;
                    bool _6179;
                    bool _6180;
                    for (;;)
                    {
                        if (!(_6175 < 3))
                        {
                            break;
                        }
                        if (_6175 >= _6185)
                        {
                            break;
                        }
                        if (_6175 == 0)
                        {
                            _6176 = _6164;
                        }
                        else
                        {
                            if (_6175 == 1)
                            {
                                _6176 = _6168;
                            }
                            else
                            {
                                _6176 = _6172;
                            }
                        }
                        float4 _6213 = float4(in.input_worldPosition, 1.0) * _6176;
                        float _6215 = _6213.w;
                        float3 _6217 = _6213.xyz / float3(_6215);
                        if (_6215 > 0.0)
                        {
                            _6177 = abs(_6217.x) <= 1.0;
                        }
                        else
                        {
                            _6177 = false;
                        }
                        if (_6177)
                        {
                            _6178 = abs(_6217.y) <= 1.0;
                        }
                        else
                        {
                            _6178 = false;
                        }
                        if (_6178)
                        {
                            _6179 = _6217.z >= 0.0;
                        }
                        else
                        {
                            _6179 = false;
                        }
                        if (_6179)
                        {
                            _6180 = _6217.z <= 1.0;
                        }
                        else
                        {
                            _6180 = false;
                        }
                        if (_6180)
                        {
                            _6173 = true;
                            _6174 = _6175;
                            break;
                        }
                        _6175++;
                        continue;
                    }
                    if (_6173)
                    {
                        break;
                    }
                    _6173 = true;
                    _6174 = -1;
                    break;
                } while(false);
                float3 _6065;
                if (_6174 == 0)
                {
                    _6065 = float3(1.0, 0.25, 0.20000000298023223876953125);
                }
                else
                {
                    if (_6174 == 1)
                    {
                        _6065 = float3(0.25, 1.0, 0.300000011920928955078125);
                    }
                    else
                    {
                        if (_6174 == 2)
                        {
                            _6065 = float3(0.300000011920928955078125, 0.449999988079071044921875, 1.0);
                        }
                        else
                        {
                            _6065 = float3(0.5);
                        }
                    }
                }
                _6064 = float4(_6065 * ((dot(albedo, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)) * 0.5) + 0.5), 1.0);
                break;
            } while(false);
            out.entryPointParam_mesh3dFragment = _6064;
            break;
        }
        float3 toEye = draw.environment.data[2].xyz - in.input_worldPosition;
        float3 eye = toEye * rsqrt(precise::max(dot(toEye, toEye), 9.9999999747524270787835121154785e-07));
        float3 _6261 = normal * normal;
        float3 _6258;
        if (normal.x >= 0.0)
        {
            _6258 = draw.diffuseProbe.data[0].xyz;
        }
        else
        {
            _6258 = draw.diffuseProbe.data[1].xyz;
        }
        float3 _6268 = _6258;
        if (normal.y >= 0.0)
        {
            _6258 = draw.diffuseProbe.data[2].xyz;
        }
        else
        {
            _6258 = draw.diffuseProbe.data[3].xyz;
        }
        float3 _6276 = _6258;
        if (normal.z >= 0.0)
        {
            _6258 = draw.diffuseProbe.data[4].xyz;
        }
        else
        {
            _6258 = draw.diffuseProbe.data[5].xyz;
        }
        float3 probe;
        float3 light;
        if (draw.lightmap.x != 0.0)
        {
            float2 _10606 = in.input_texcoord;
            float2 _10607 = in.input_texcoord1;
            float2 _10608 = in.input_texcoord2;
            float2 _10609 = in.input_texcoord3;
            float _7362 = abs(draw.lightmap.x) - 1.0;
            float2 _7364;
            do
            {
                if (_7362 > 2.5)
                {
                    _7364 = _10609;
                    break;
                }
                if (_7362 > 1.5)
                {
                    _7364 = _10608;
                    break;
                }
                if (_7362 > 0.5)
                {
                    _7364 = _10607;
                    break;
                }
                _7364 = _10606;
                break;
            } while(false);
            float2 _7348 = (_7364 * draw.lightmapRect.xy) + draw.lightmapRect.zw;
            float2 _7387;
            if (draw.lightmap.x < 0.0)
            {
                _7387 = float2(_7348.x, 1.0 - _7348.y);
            }
            else
            {
                _7387 = _7348;
            }
            probe = float3(0.0);
            light = lightmapImage.sample(lightmapImageSmplr, _7387).xyz * draw.lightmap.y;
        }
        else
        {
            if (draw.probeBoundsMin.w > 0.5)
            {
                int _6318 = max(int(draw.probeGrid.x + 0.5), 1);
                int _6322 = max(int(draw.probeGrid.y + 0.5), 1);
                int _6331 = max(int(draw.probeBoundsMax.w + 0.5), 1) - 1;
                int _6333 = _6318 - 1;
                int _6335 = _6322 - 1;
                float3 _6338 = fast::clamp((in.input_worldPosition - draw.probeBoundsMin.xyz) / precise::max(draw.probeBoundsMax.xyz - draw.probeBoundsMin.xyz, float3(9.9999997473787516355514526367188e-06)), float3(0.0), float3(1.0)) * float3(float(_6331), float(_6333), float(_6335));
                int _6342 = clamp(int(floor(_6338.x)), 0, _6331);
                int _6346 = clamp(int(floor(_6338.y)), 0, _6333);
                int _6350 = clamp(int(floor(_6338.z)), 0, _6335);
                int _6352 = min((_6342 + 1), _6331);
                int _6354 = min((_6346 + 1), _6333);
                int _6356 = min((_6350 + 1), _6335);
                float3 _6361 = _6338 - float3(float(_6342), float(_6346), float(_6350));
                int _6387 = (_6350 * _6318) + _6346;
                int _6383;
                if (draw.probeGrid.z > 0.5)
                {
                    _6383 = ((_6318 * _6322) - 1) - _6387;
                }
                else
                {
                    _6383 = _6387;
                }
                int _6395 = _6342 * 7;
                float4 _6400 = probeVolumeImage.read(uint2(int2(_6395, _6383)), 0);
                float4 _6407 = probeVolumeImage.read(uint2(int2(_6395 + 1, _6383)), 0);
                float4 _6414 = probeVolumeImage.read(uint2(int2(_6395 + 2, _6383)), 0);
                float4 _6421 = probeVolumeImage.read(uint2(int2(_6395 + 3, _6383)), 0);
                float4 _6428 = probeVolumeImage.read(uint2(int2(_6395 + 4, _6383)), 0);
                float4 _6435 = probeVolumeImage.read(uint2(int2(_6395 + 5, _6383)), 0);
                float _6471 = 1.09254801273345947265625 * normal.x;
                float3 _6501 = precise::max(((((((((_6400.xyz * 0.2820949852466583251953125) + (float3(_6400.w, _6407.xy) * (0.48860299587249755859375 * normal.y))) + (float3(_6407.zw, _6414.x) * (0.48860299587249755859375 * normal.z))) + (_6414.yzw * (0.48860299587249755859375 * normal.x))) + (_6421.xyz * (_6471 * normal.y))) + (float3(_6421.w, _6428.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (float3(_6428.zw, _6435.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_6435.yzw * (_6471 * normal.z))) + (probeVolumeImage.read(uint2(int2(_6395 + 6, _6383)), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), float3(0.0));
                int _6506 = (_6350 * _6318) + _6346;
                int _6502;
                if (draw.probeGrid.z > 0.5)
                {
                    _6502 = ((_6318 * _6322) - 1) - _6506;
                }
                else
                {
                    _6502 = _6506;
                }
                int _6514 = _6352 * 7;
                float4 _6519 = probeVolumeImage.read(uint2(int2(_6514, _6502)), 0);
                float4 _6526 = probeVolumeImage.read(uint2(int2(_6514 + 1, _6502)), 0);
                float4 _6533 = probeVolumeImage.read(uint2(int2(_6514 + 2, _6502)), 0);
                float4 _6540 = probeVolumeImage.read(uint2(int2(_6514 + 3, _6502)), 0);
                float4 _6547 = probeVolumeImage.read(uint2(int2(_6514 + 4, _6502)), 0);
                float4 _6554 = probeVolumeImage.read(uint2(int2(_6514 + 5, _6502)), 0);
                float _6590 = 1.09254801273345947265625 * normal.x;
                float3 _6620 = precise::max(((((((((_6519.xyz * 0.2820949852466583251953125) + (float3(_6519.w, _6526.xy) * (0.48860299587249755859375 * normal.y))) + (float3(_6526.zw, _6533.x) * (0.48860299587249755859375 * normal.z))) + (_6533.yzw * (0.48860299587249755859375 * normal.x))) + (_6540.xyz * (_6590 * normal.y))) + (float3(_6540.w, _6547.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (float3(_6547.zw, _6554.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_6554.yzw * (_6590 * normal.z))) + (probeVolumeImage.read(uint2(int2(_6514 + 6, _6502)), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), float3(0.0));
                int _6625 = (_6350 * _6318) + _6354;
                int _6621;
                if (draw.probeGrid.z > 0.5)
                {
                    _6621 = ((_6318 * _6322) - 1) - _6625;
                }
                else
                {
                    _6621 = _6625;
                }
                int _6633 = _6342 * 7;
                float4 _6638 = probeVolumeImage.read(uint2(int2(_6633, _6621)), 0);
                float4 _6645 = probeVolumeImage.read(uint2(int2(_6633 + 1, _6621)), 0);
                float4 _6652 = probeVolumeImage.read(uint2(int2(_6633 + 2, _6621)), 0);
                float4 _6659 = probeVolumeImage.read(uint2(int2(_6633 + 3, _6621)), 0);
                float4 _6666 = probeVolumeImage.read(uint2(int2(_6633 + 4, _6621)), 0);
                float4 _6673 = probeVolumeImage.read(uint2(int2(_6633 + 5, _6621)), 0);
                float _6709 = 1.09254801273345947265625 * normal.x;
                float3 _6739 = precise::max(((((((((_6638.xyz * 0.2820949852466583251953125) + (float3(_6638.w, _6645.xy) * (0.48860299587249755859375 * normal.y))) + (float3(_6645.zw, _6652.x) * (0.48860299587249755859375 * normal.z))) + (_6652.yzw * (0.48860299587249755859375 * normal.x))) + (_6659.xyz * (_6709 * normal.y))) + (float3(_6659.w, _6666.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (float3(_6666.zw, _6673.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_6673.yzw * (_6709 * normal.z))) + (probeVolumeImage.read(uint2(int2(_6633 + 6, _6621)), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), float3(0.0));
                int _6744 = (_6350 * _6318) + _6354;
                int _6740;
                if (draw.probeGrid.z > 0.5)
                {
                    _6740 = ((_6318 * _6322) - 1) - _6744;
                }
                else
                {
                    _6740 = _6744;
                }
                int _6752 = _6352 * 7;
                float4 _6757 = probeVolumeImage.read(uint2(int2(_6752, _6740)), 0);
                float4 _6764 = probeVolumeImage.read(uint2(int2(_6752 + 1, _6740)), 0);
                float4 _6771 = probeVolumeImage.read(uint2(int2(_6752 + 2, _6740)), 0);
                float4 _6778 = probeVolumeImage.read(uint2(int2(_6752 + 3, _6740)), 0);
                float4 _6785 = probeVolumeImage.read(uint2(int2(_6752 + 4, _6740)), 0);
                float4 _6792 = probeVolumeImage.read(uint2(int2(_6752 + 5, _6740)), 0);
                float _6828 = 1.09254801273345947265625 * normal.x;
                float3 _6858 = precise::max(((((((((_6757.xyz * 0.2820949852466583251953125) + (float3(_6757.w, _6764.xy) * (0.48860299587249755859375 * normal.y))) + (float3(_6764.zw, _6771.x) * (0.48860299587249755859375 * normal.z))) + (_6771.yzw * (0.48860299587249755859375 * normal.x))) + (_6778.xyz * (_6828 * normal.y))) + (float3(_6778.w, _6785.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (float3(_6785.zw, _6792.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_6792.yzw * (_6828 * normal.z))) + (probeVolumeImage.read(uint2(int2(_6752 + 6, _6740)), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), float3(0.0));
                int _6863 = (_6356 * _6318) + _6346;
                int _6859;
                if (draw.probeGrid.z > 0.5)
                {
                    _6859 = ((_6318 * _6322) - 1) - _6863;
                }
                else
                {
                    _6859 = _6863;
                }
                int _6871 = _6342 * 7;
                float4 _6876 = probeVolumeImage.read(uint2(int2(_6871, _6859)), 0);
                float4 _6883 = probeVolumeImage.read(uint2(int2(_6871 + 1, _6859)), 0);
                float4 _6890 = probeVolumeImage.read(uint2(int2(_6871 + 2, _6859)), 0);
                float4 _6897 = probeVolumeImage.read(uint2(int2(_6871 + 3, _6859)), 0);
                float4 _6904 = probeVolumeImage.read(uint2(int2(_6871 + 4, _6859)), 0);
                float4 _6911 = probeVolumeImage.read(uint2(int2(_6871 + 5, _6859)), 0);
                float _6947 = 1.09254801273345947265625 * normal.x;
                float3 _6977 = precise::max(((((((((_6876.xyz * 0.2820949852466583251953125) + (float3(_6876.w, _6883.xy) * (0.48860299587249755859375 * normal.y))) + (float3(_6883.zw, _6890.x) * (0.48860299587249755859375 * normal.z))) + (_6890.yzw * (0.48860299587249755859375 * normal.x))) + (_6897.xyz * (_6947 * normal.y))) + (float3(_6897.w, _6904.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (float3(_6904.zw, _6911.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_6911.yzw * (_6947 * normal.z))) + (probeVolumeImage.read(uint2(int2(_6871 + 6, _6859)), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), float3(0.0));
                int _6982 = (_6356 * _6318) + _6346;
                int _6978;
                if (draw.probeGrid.z > 0.5)
                {
                    _6978 = ((_6318 * _6322) - 1) - _6982;
                }
                else
                {
                    _6978 = _6982;
                }
                int _6990 = _6352 * 7;
                float4 _6995 = probeVolumeImage.read(uint2(int2(_6990, _6978)), 0);
                float4 _7002 = probeVolumeImage.read(uint2(int2(_6990 + 1, _6978)), 0);
                float4 _7009 = probeVolumeImage.read(uint2(int2(_6990 + 2, _6978)), 0);
                float4 _7016 = probeVolumeImage.read(uint2(int2(_6990 + 3, _6978)), 0);
                float4 _7023 = probeVolumeImage.read(uint2(int2(_6990 + 4, _6978)), 0);
                float4 _7030 = probeVolumeImage.read(uint2(int2(_6990 + 5, _6978)), 0);
                float _7066 = 1.09254801273345947265625 * normal.x;
                float3 _7096 = precise::max(((((((((_6995.xyz * 0.2820949852466583251953125) + (float3(_6995.w, _7002.xy) * (0.48860299587249755859375 * normal.y))) + (float3(_7002.zw, _7009.x) * (0.48860299587249755859375 * normal.z))) + (_7009.yzw * (0.48860299587249755859375 * normal.x))) + (_7016.xyz * (_7066 * normal.y))) + (float3(_7016.w, _7023.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (float3(_7023.zw, _7030.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_7030.yzw * (_7066 * normal.z))) + (probeVolumeImage.read(uint2(int2(_6990 + 6, _6978)), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), float3(0.0));
                int _7101 = (_6356 * _6318) + _6354;
                int _7097;
                if (draw.probeGrid.z > 0.5)
                {
                    _7097 = ((_6318 * _6322) - 1) - _7101;
                }
                else
                {
                    _7097 = _7101;
                }
                int _7109 = _6342 * 7;
                float4 _7114 = probeVolumeImage.read(uint2(int2(_7109, _7097)), 0);
                float4 _7121 = probeVolumeImage.read(uint2(int2(_7109 + 1, _7097)), 0);
                float4 _7128 = probeVolumeImage.read(uint2(int2(_7109 + 2, _7097)), 0);
                float4 _7135 = probeVolumeImage.read(uint2(int2(_7109 + 3, _7097)), 0);
                float4 _7142 = probeVolumeImage.read(uint2(int2(_7109 + 4, _7097)), 0);
                float4 _7149 = probeVolumeImage.read(uint2(int2(_7109 + 5, _7097)), 0);
                float _7185 = 1.09254801273345947265625 * normal.x;
                float3 _7215 = precise::max(((((((((_7114.xyz * 0.2820949852466583251953125) + (float3(_7114.w, _7121.xy) * (0.48860299587249755859375 * normal.y))) + (float3(_7121.zw, _7128.x) * (0.48860299587249755859375 * normal.z))) + (_7128.yzw * (0.48860299587249755859375 * normal.x))) + (_7135.xyz * (_7185 * normal.y))) + (float3(_7135.w, _7142.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (float3(_7142.zw, _7149.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_7149.yzw * (_7185 * normal.z))) + (probeVolumeImage.read(uint2(int2(_7109 + 6, _7097)), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), float3(0.0));
                int _7220 = (_6356 * _6318) + _6354;
                int _7216;
                if (draw.probeGrid.z > 0.5)
                {
                    _7216 = ((_6318 * _6322) - 1) - _7220;
                }
                else
                {
                    _7216 = _7220;
                }
                int _7228 = _6352 * 7;
                float4 _7233 = probeVolumeImage.read(uint2(int2(_7228, _7216)), 0);
                float4 _7240 = probeVolumeImage.read(uint2(int2(_7228 + 1, _7216)), 0);
                float4 _7247 = probeVolumeImage.read(uint2(int2(_7228 + 2, _7216)), 0);
                float4 _7254 = probeVolumeImage.read(uint2(int2(_7228 + 3, _7216)), 0);
                float4 _7261 = probeVolumeImage.read(uint2(int2(_7228 + 4, _7216)), 0);
                float4 _7268 = probeVolumeImage.read(uint2(int2(_7228 + 5, _7216)), 0);
                float _7304 = 1.09254801273345947265625 * normal.x;
                float3 _7334 = precise::max(((((((((_7233.xyz * 0.2820949852466583251953125) + (float3(_7233.w, _7240.xy) * (0.48860299587249755859375 * normal.y))) + (float3(_7240.zw, _7247.x) * (0.48860299587249755859375 * normal.z))) + (_7247.yzw * (0.48860299587249755859375 * normal.x))) + (_7254.xyz * (_7304 * normal.y))) + (float3(_7254.w, _7261.xy) * ((1.09254801273345947265625 * normal.y) * normal.z))) + (float3(_7261.zw, _7268.x) * (0.3153919875621795654296875 * (((3.0 * normal.z) * normal.z) - 1.0)))) + (_7268.yzw * (_7304 * normal.z))) + (probeVolumeImage.read(uint2(int2(_7228 + 6, _7216)), 0).xyz * (0.546274006366729736328125 * ((normal.x * normal.x) - (normal.y * normal.y)))), float3(0.0));
                float3 _6371 = float3(_6361.x);
                float3 _6377 = float3(_6361.y);
                probe = mix(mix(mix(_6501, _6620, _6371), mix(_6739, _6858, _6371), _6377), mix(mix(_6977, _7096, _6371), mix(_7215, _7334, _6371), _6377), float3(_6361.z));
            }
            else
            {
                probe = ((_6268 * _6261.x) + (_6276 * _6261.y)) + (_6258 * _6261.z);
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
                float _7400;
                do
                {
                    float3 _7406 = precise::min(in.input_worldPosition - draw.reflectionBoundsMin.xyz, draw.reflectionBoundsMax.xyz - in.input_worldPosition);
                    float _7411 = precise::min(precise::min(_7406.x, _7406.y), _7406.z);
                    if (_7411 <= 0.0)
                    {
                        _7400 = 0.0;
                        break;
                    }
                    if (draw.reflectionBoundsMax.w <= 9.9999997473787516355514526367188e-06)
                    {
                        _7400 = 1.0;
                        break;
                    }
                    _7400 = fast::clamp(_7411 / draw.reflectionBoundsMax.w, 0.0, 1.0);
                    break;
                } while(false);
                if (_7400 > 0.0)
                {
                    uint2 _7428 = uint2(reflectionProbeImage.get_width(), reflectionProbeImage.get_height());
                    float2 _7435 = float2(float(_7428.x), float(_7428.y));
                    float3 _7436;
                    if (dot(eye, eye) > 0.0)
                    {
                        _7436 = fast::normalize(reflect(-eye, normal));
                    }
                    else
                    {
                        _7436 = normal;
                    }
                    float3 _7437;
                    if (draw.reflectionBoundsMin.w > 0.5)
                    {
                        float3 _7550;
                        do
                        {
                            float _7551;
                            if (abs(_7436.x) < 9.9999999747524270787835121154785e-07)
                            {
                                if (_7436.x < 0.0)
                                {
                                    _7551 = -9.9999999747524270787835121154785e-07;
                                }
                                else
                                {
                                    _7551 = 9.9999999747524270787835121154785e-07;
                                }
                            }
                            else
                            {
                                _7551 = _7436.x;
                            }
                            float _7552;
                            if (abs(_7436.y) < 9.9999999747524270787835121154785e-07)
                            {
                                if (_7436.y < 0.0)
                                {
                                    _7552 = -9.9999999747524270787835121154785e-07;
                                }
                                else
                                {
                                    _7552 = 9.9999999747524270787835121154785e-07;
                                }
                            }
                            else
                            {
                                _7552 = _7436.y;
                            }
                            float _7553;
                            if (abs(_7436.z) < 9.9999999747524270787835121154785e-07)
                            {
                                if (_7436.z < 0.0)
                                {
                                    _7553 = -9.9999999747524270787835121154785e-07;
                                }
                                else
                                {
                                    _7553 = 9.9999999747524270787835121154785e-07;
                                }
                            }
                            else
                            {
                                _7553 = _7436.z;
                            }
                            float3 _7591 = float3(_7551, _7552, _7553);
                            float3 _7596 = precise::max((draw.reflectionBoundsMin.xyz - in.input_worldPosition) / _7591, (draw.reflectionBoundsMax.xyz - in.input_worldPosition) / _7591);
                            float _7601 = precise::min(precise::min(_7596.x, _7596.y), _7596.z);
                            if (_7601 <= 0.0)
                            {
                                _7550 = _7436;
                                break;
                            }
                            float3 _7607 = (in.input_worldPosition + (_7436 * _7601)) - draw.reflectionOrigin.xyz;
                            float3 _7554;
                            if (dot(_7607, _7607) > 1.0000000133514319600180897396058e-10)
                            {
                                _7554 = fast::normalize(_7607);
                            }
                            else
                            {
                                _7554 = _7436;
                            }
                            _7550 = _7554;
                            break;
                        } while(false);
                        _7437 = _7550;
                    }
                    else
                    {
                        _7437 = _7436;
                    }
                    float3 _7438;
                    if (abs(_7437.y) < 0.89999997615814208984375)
                    {
                        _7438 = float3(0.0, 1.0, 0.0);
                    }
                    else
                    {
                        _7438 = float3(1.0, 0.0, 0.0);
                    }
                    float3 _7477 = fast::normalize(cross(_7438, _7437));
                    float3 _7479 = cross(_7437, _7477);
                    float _7480 = roughness * roughness;
                    float3 _7439 = float3(0.0);
                    int _7441 = 0;
                    float3 _7440 = float3(0.0);
                    float3 _7442;
                    float _7443;
                    float3 _7444;
                    float3 _7445;
                    float2 _7617;
                    bool _7645;
                    int _7646;
                    float _7647;
                    float2 _7648;
                    for (;;)
                    {
                        if (!(_7441 < 5))
                        {
                            break;
                        }
                        if (_7441 < 2)
                        {
                            _7442 = _7477;
                        }
                        else
                        {
                            _7442 = _7479;
                        }
                        if ((_7441 & 1) == 0)
                        {
                            _7443 = _7480;
                        }
                        else
                        {
                            _7443 = -_7480;
                        }
                        bool _7502 = _7441 == 4;
                        if (_7502)
                        {
                            _7444 = _7437;
                        }
                        else
                        {
                            _7444 = fast::normalize(_7437 + (_7442 * _7443));
                        }
                        if (draw.clusterParams.z > 0.5)
                        {
                            float3 _7651 = abs(_7444);
                            float _7652 = _7651.x;
                            float _7653 = _7651.y;
                            if (_7652 >= _7653)
                            {
                                _7645 = _7652 >= _7651.z;
                            }
                            else
                            {
                                _7645 = false;
                            }
                            if (_7645)
                            {
                                bool _7704 = _7444.x >= 0.0;
                                if (_7704)
                                {
                                    _7646 = 0;
                                }
                                else
                                {
                                    _7646 = 1;
                                }
                                if (_7704)
                                {
                                    _7647 = -_7444.z;
                                }
                                else
                                {
                                    _7647 = _7444.z;
                                }
                                _7648 = float2(_7647, -_7444.y) / float2(precise::max(_7652, 9.9999999747524270787835121154785e-07));
                            }
                            else
                            {
                                float _7662 = _7651.z;
                                if (_7653 >= _7662)
                                {
                                    bool _7685 = _7444.y >= 0.0;
                                    if (_7685)
                                    {
                                        _7646 = 2;
                                    }
                                    else
                                    {
                                        _7646 = 3;
                                    }
                                    if (_7685)
                                    {
                                        _7647 = _7444.z;
                                    }
                                    else
                                    {
                                        _7647 = -_7444.z;
                                    }
                                    _7648 = float2(_7444.x, _7647) / float2(precise::max(_7653, 9.9999999747524270787835121154785e-07));
                                }
                                else
                                {
                                    bool _7666 = _7444.z >= 0.0;
                                    if (_7666)
                                    {
                                        _7646 = 4;
                                    }
                                    else
                                    {
                                        _7646 = 5;
                                    }
                                    if (_7666)
                                    {
                                        _7647 = _7444.x;
                                    }
                                    else
                                    {
                                        _7647 = -_7444.x;
                                    }
                                    _7648 = float2(_7647, -_7444.y) / float2(precise::max(_7662, 9.9999999747524270787835121154785e-07));
                                }
                            }
                            float2 _7724 = float2(0.5) / precise::max(_7435 * float2(0.3333333432674407958984375, 0.5), float2(1.0));
                            float2 _7740 = (fast::clamp((_7648 * 0.5) + float2(0.5), _7724, float2(1.0) - _7724) + float2(float(_7646 - 3 * (_7646 / 3)), float(_7646 / 3))) * float2(0.3333333432674407958984375, 0.5);
                            float _7742 = _7740.y;
                            _7617 = float2(_7740.x, mix(_7742, 1.0 - _7742, draw.clusterDepthParams.w));
                        }
                        else
                        {
                            float _7641 = acos(fast::clamp(_7444.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                            _7617 = float2(fract(precise::atan2(_7444.z, _7444.x) * 0.15915493667125701904296875), mix(_7641, 1.0 - _7641, draw.clusterDepthParams.w));
                        }
                        float3 _7630 = reflectionProbeImage.sample(reflectionProbeImageSmplr, _7617, level(0.0)).xyz;
                        if (_7502)
                        {
                            _7445 = _7630;
                        }
                        else
                        {
                            _7445 = _7439;
                            _7440 += _7630;
                        }
                        _7439 = _7445;
                        _7441++;
                        continue;
                    }
                    float3 _7529 = mix(float3(0.039999999105930328369140625), albedo, float3(metallic));
                    reflected = reflected_2 + (((mix(_7439, _7440 * 0.25, float3(_7480 * 0.800000011920928955078125)) * (_7529 + ((precise::max(float3(1.0 - roughness), _7529) - _7529) * powr(1.0 - precise::max(dot(normal, eye), 0.0), 5.0)))) * draw.reflectionOrigin.w) * (ambientOcclusion * _7400));
                }
                else
                {
                    reflected = reflected_2;
                }
                probeW = _7400;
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
                float3 _7746;
                if (dot(eye, eye) > 0.0)
                {
                    _7746 = fast::normalize(reflect(-eye, normal));
                }
                else
                {
                    _7746 = normal;
                }
                float3 _7747;
                if (abs(_7746.y) < 0.89999997615814208984375)
                {
                    _7747 = float3(0.0, 1.0, 0.0);
                }
                else
                {
                    _7747 = float3(1.0, 0.0, 0.0);
                }
                float3 _7772 = fast::normalize(cross(_7747, _7746));
                float3 _7774 = cross(_7746, _7772);
                float _7775 = roughness * roughness;
                float _7776 = _7775 * 5.0;
                float _7856 = acos(fast::clamp(_7746.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                int _7749 = 0;
                float3 _7748 = float3(0.0);
                float3 _7750;
                float _7751;
                for (;;)
                {
                    if (!(_7749 < 4))
                    {
                        break;
                    }
                    if (_7749 < 2)
                    {
                        _7750 = _7772;
                    }
                    else
                    {
                        _7750 = _7774;
                    }
                    if ((_7749 & 1) == 0)
                    {
                        _7751 = _7775;
                    }
                    else
                    {
                        _7751 = -_7775;
                    }
                    float3 _7808 = fast::normalize(_7746 + (_7750 * _7751));
                    float _7870 = acos(fast::clamp(_7808.y, -1.0, 1.0)) * 0.3183098733425140380859375;
                    _7749++;
                    _7748 += specularImage.sample(specularImageSmplr, float2(fract(precise::atan2(_7808.z, _7808.x) * 0.15915493667125701904296875), mix(_7870, 1.0 - _7870, draw.environment.data[21].w)), level(_7776)).xyz;
                    continue;
                }
                float3 _7825 = mix(float3(0.039999999105930328369140625), albedo, float3(metallic));
                reflected += ((((mix(specularImage.sample(specularImageSmplr, float2(fract(precise::atan2(_7746.z, _7746.x) * 0.15915493667125701904296875), mix(_7856, 1.0 - _7856, draw.environment.data[21].w)), level(_7776)).xyz, _7748 * 0.25, float3(_7775 * 0.800000011920928955078125)) * (_7825 + ((precise::max(float3(1.0 - roughness), _7825) - _7825) * powr(1.0 - fast::clamp(dot(normal, eye), 0.0, 1.0), 5.0)))) * (float3(1.0) + (_7825 * ((_7775 * 0.449999988079071044921875) * metallic)))) * draw.environment.data[21].z) * (ambientOcclusion * (1.0 - probeW)));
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
        float3 sunDir;
        int radius;
        int y;
        int x;
        if (draw.shadow.w == 2.0)
        {
            float3 _2827 = in.input_worldPosition - float4(draw.shadowView[3][0], draw.shadowView[3][1], draw.shadowView[3][2], _10706).xyz;
            uint2 _9327 = uint2(shadowImage.get_width(), shadowImage.get_height());
            float3 _9336;
            do
            {
                float3 _9344 = abs(_2827);
                float _9345 = _9344.x;
                float _9346 = _9344.y;
                bool _9337;
                if (_9345 >= _9346)
                {
                    _9337 = _9345 >= _9344.z;
                }
                else
                {
                    _9337 = false;
                }
                int _9338;
                float _9339;
                float3 _9340;
                if (_9337)
                {
                    bool _9391 = _2827.x >= 0.0;
                    if (_9391)
                    {
                        _9338 = 0;
                    }
                    else
                    {
                        _9338 = 1;
                    }
                    if (_9391)
                    {
                        _9339 = _2827.z;
                    }
                    else
                    {
                        _9339 = -_2827.z;
                    }
                    _9340 = float3(_9339, _2827.y, _9345);
                }
                else
                {
                    float _9355 = _9344.z;
                    if (_9346 >= _9355)
                    {
                        bool _9374 = _2827.y >= 0.0;
                        if (_9374)
                        {
                            _9338 = 2;
                        }
                        else
                        {
                            _9338 = 3;
                        }
                        if (_9374)
                        {
                            _9339 = -_2827.z;
                        }
                        else
                        {
                            _9339 = _2827.z;
                        }
                        _9340 = float3(-_2827.x, _9339, _9346);
                    }
                    else
                    {
                        bool _9359 = _2827.z >= 0.0;
                        if (_9359)
                        {
                            _9338 = 4;
                        }
                        else
                        {
                            _9338 = 5;
                        }
                        if (_9359)
                        {
                            _9339 = -_2827.x;
                        }
                        else
                        {
                            _9339 = _2827.x;
                        }
                        _9340 = float3(_9339, _2827.y, _9355);
                    }
                }
                float4 _9465 = float4(_10706, _10706, _10706, draw.shadowView[0][3]);
                float _9406 = _9465.w;
                float4 _9484 = float4(_10706, _10706, _10706, draw.shadowView[1][3]);
                float _9408 = _9484.w;
                if (_9340.z < _9406)
                {
                    _9337 = true;
                }
                else
                {
                    _9337 = _9340.z > _9408;
                }
                if (_9337)
                {
                    _9336 = float3(0.0, 0.0, -1.0);
                    break;
                }
                float2 _9419 = float2(1.5, 1.0) / float2(float(_9327.x), float(_9327.y));
                _9336 = float3((fast::clamp(((_9340.xy * float2(0.5, -0.5)) / float2(_9340.z)) + float2(0.5), _9419, float2(1.0) - _9419) + float2(float(_9338 - 3 * (_9338 / 3)), float(_9338 / 3))) * float2(0.3333333432674407958984375, 0.5), (_9408 / (_9408 - _9406)) * (1.0 - (_9406 / _9340.z)));
                break;
            } while(false);
            float2 _46;
            if (draw.options.z > 0.0)
            {
                _46 = float2(_9336.x, 1.0 - _9336.y);
            }
            else
            {
                _46 = _9336.xy;
            }
            if ((_9336.z - draw.shadow.x) > dot(shadowImage.sample(shadowImageSmplr, _46, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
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
                    int _3073 = 4 + (2 * radius);
                    if (draw.environment.data[_3073].w == 0.0)
                    {
                        sunDir = fast::normalize(draw.environment.data[_3073].xyz);
                        break;
                    }
                    radius++;
                    continue;
                }
                float _8426;
                do
                {
                    float _8442 = fast::clamp(dot(geomNormal, sunDir), 0.0, 1.0);
                    float _8444 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                    bool _8427;
                    if (draw.shadow.w == 4.0)
                    {
                        _8427 = true;
                    }
                    else
                    {
                        _8427 = draw.shadow.w == 5.0;
                    }
                    int _8428;
                    int _8429;
                    float _8430;
                    float _8431;
                    if (_8427)
                    {
                        int _8462 = int(draw.cascadeShadow.data[13].x);
                        if (_8462 < 2)
                        {
                            _8426 = 1.0;
                            break;
                        }
                        float4x4 _8823 = transpose(float4x4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                        float4x4 _8827 = transpose(float4x4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                        float4x4 _8831 = transpose(float4x4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                        float _8493 = 1.0 - _8442;
                        float3 _8497 = in.input_worldPosition + (geomNormal * (0.0599999986588954925537109375 + (0.10999999940395355224609375 * _8493)));
                        _8428 = 0;
                        float4x4 _8432;
                        bool _8433;
                        bool _8434;
                        bool _8435;
                        for (;;)
                        {
                            if (!(_8428 < 3))
                            {
                                _8429 = -1;
                                _8430 = 0.0;
                                break;
                            }
                            if (_8428 >= _8462)
                            {
                                _8429 = -1;
                                _8430 = 0.0;
                                break;
                            }
                            if (_8428 == 0)
                            {
                                _8432 = _8823;
                            }
                            else
                            {
                                if (_8428 == 1)
                                {
                                    _8432 = _8827;
                                }
                                else
                                {
                                    _8432 = _8831;
                                }
                            }
                            float4 _8522 = float4(_8497, 1.0) * _8432;
                            float _8524 = _8522.w;
                            float3 _8526 = _8522.xyz / float3(_8524);
                            if (_8524 > 0.0)
                            {
                                _8427 = abs(_8526.x) <= 0.9900000095367431640625;
                            }
                            else
                            {
                                _8427 = false;
                            }
                            if (_8427)
                            {
                                _8433 = abs(_8526.y) <= 0.9900000095367431640625;
                            }
                            else
                            {
                                _8433 = false;
                            }
                            if (_8433)
                            {
                                _8434 = _8526.z >= 0.0;
                            }
                            else
                            {
                                _8434 = false;
                            }
                            if (_8434)
                            {
                                _8435 = _8526.z <= 1.0;
                            }
                            else
                            {
                                _8435 = false;
                            }
                            if (_8435)
                            {
                                _8429 = _8428;
                                _8430 = precise::max(abs(_8526.x), abs(_8526.y));
                                break;
                            }
                            _8428++;
                            continue;
                        }
                        if (_8429 < 0)
                        {
                            _8426 = 1.0;
                            break;
                        }
                        float _8576 = draw.cascadeShadow.data[14].z / float(_8462);
                        float _8581 = draw.cascadeShadow.data[13].y * (1.0 + (1.35000002384185791015625 * _8493));
                        bool _8585 = _8429 == 0;
                        if (_8585)
                        {
                            _8431 = 1.0;
                        }
                        else
                        {
                            if (_8429 == 1)
                            {
                                _8431 = 1.85000002384185791015625;
                            }
                            else
                            {
                                _8431 = 3.0;
                            }
                        }
                        float _8595 = 0.054999999701976776123046875 + (0.0949999988079071044921875 * _8493);
                        if (_8585)
                        {
                            _8432 = _8823;
                        }
                        else
                        {
                            if (_8429 == 1)
                            {
                                _8432 = _8827;
                            }
                            else
                            {
                                _8432 = _8831;
                            }
                        }
                        float4 _8615 = float4(draw.cascadeShadow.data[14].x + (float(_8429) * _8576), draw.cascadeShadow.data[14].y, _8576, draw.cascadeShadow.data[14].w);
                        float _8617 = _8581 * _8431;
                        float _8833;
                        do
                        {
                            float4 _8845 = float4(in.input_worldPosition + (geomNormal * (_8595 * _8431)), 1.0) * _8432;
                            float _8847 = _8845.w;
                            float3 _8849 = _8845.xyz / float3(_8847);
                            bool _8834;
                            if (_8847 <= 0.0)
                            {
                                _8834 = true;
                            }
                            else
                            {
                                _8834 = any(abs(_8849.xy) > float2(0.99500000476837158203125));
                            }
                            if (_8834)
                            {
                                _8834 = true;
                            }
                            else
                            {
                                _8834 = _8849.z < 0.0;
                            }
                            if (_8834)
                            {
                                _8834 = true;
                            }
                            else
                            {
                                _8834 = _8849.z > 1.0;
                            }
                            if (_8834)
                            {
                                _8833 = 1.0;
                                break;
                            }
                            uint2 _8995 = uint2(shadowImage.get_width(), shadowImage.get_height());
                            float2 _9002 = float2(float(_8995.x), float(_8995.y));
                            float2 _8875 = _8615.zw * _9002;
                            float2 _8880 = ((_8849.xy * float2(0.5, -0.5)) + float2(0.5)) * _8875;
                            int _8835 = 0;
                            float _8837 = 0.0;
                            int _8836 = 0;
                            for (;;)
                            {
                                if (!(_8835 < 8))
                                {
                                    break;
                                }
                                float _9005 = float(_8835);
                                float _9011 = (_9005 * 2.3999631404876708984375) + _8444;
                                float2 _8901 = _8615.xy + (fast::clamp(_8880 + ((float2(cos(_9011), sin(_9011)) * sqrt((_9005 + 0.5) * 0.125)) * 5.5), float2(0.5), _8875 - float2(0.5)) / _9002);
                                float _8903 = _8901.y;
                                _8901.y = mix(_8903, 1.0 - _8903, draw.options.z);
                                float _9018 = dot(shadowImage.sample(shadowImageSmplr, _8901, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                                if (_9018 < (_8849.z - _8617))
                                {
                                    _8837 += _9018;
                                    _8836++;
                                }
                                _8835++;
                                continue;
                            }
                            if (_8836 == 0)
                            {
                                _8833 = 1.0;
                                break;
                            }
                            float _8935 = _8849.z;
                            float _8940 = fast::clamp(1.14999997615814208984375 + (precise::max(_8935 - (_8837 / float(_8836)), 0.0) * (130.0 / _8431)), 1.14999997615814208984375, 7.5);
                            _8835 = 0;
                            float _8839 = 0.0;
                            for (;;)
                            {
                                if (!(_8835 < 16))
                                {
                                    break;
                                }
                                float _9021 = float(_8835);
                                float _9027 = (_9021 * 2.3999631404876708984375) + _8444;
                                float2 _8958 = _8615.xy + (fast::clamp(_8880 + ((float2(cos(_9027), sin(_9027)) * sqrt((_9021 + 0.5) * 0.0625)) * _8940), float2(0.5), _8875 - float2(0.5)) / _9002);
                                float _8960 = _8958.y;
                                _8958.y = mix(_8960, 1.0 - _8960, draw.options.z);
                                if ((_8935 - _8617) > dot(shadowImage.sample(shadowImageSmplr, _8958, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    _8837 = 1.0;
                                }
                                else
                                {
                                    _8837 = 0.0;
                                }
                                _8835++;
                                _8839 += _8837;
                                continue;
                            }
                            _8833 = 1.0 - (draw.cascadeShadow.data[13].z * (_8839 * 0.0625));
                            break;
                        } while(false);
                        if (draw.cascadeShadow.data[12].w > 0.0)
                        {
                            _8427 = (_8429 + 1) < _8462;
                        }
                        else
                        {
                            _8427 = false;
                        }
                        if (_8427)
                        {
                            float _8636 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _8430);
                            if (_8636 > 0.0)
                            {
                                int _8640 = _8429 + 1;
                                bool _8641 = _8640 == 1;
                                float _8436;
                                if (_8641)
                                {
                                    _8436 = 1.85000002384185791015625;
                                }
                                else
                                {
                                    _8436 = 3.0;
                                }
                                float4x4 _8437;
                                if (_8641)
                                {
                                    _8437 = _8827;
                                }
                                else
                                {
                                    _8437 = _8831;
                                }
                                float4 _8655 = float4(draw.cascadeShadow.data[14].x + (float(_8640) * _8576), draw.cascadeShadow.data[14].y, _8576, draw.cascadeShadow.data[14].w);
                                float _8657 = _8581 * _8436;
                                float _9036;
                                do
                                {
                                    float4 _9048 = float4(in.input_worldPosition + (geomNormal * (_8595 * _8436)), 1.0) * _8437;
                                    float _9050 = _9048.w;
                                    float3 _9052 = _9048.xyz / float3(_9050);
                                    bool _9037;
                                    if (_9050 <= 0.0)
                                    {
                                        _9037 = true;
                                    }
                                    else
                                    {
                                        _9037 = any(abs(_9052.xy) > float2(0.99500000476837158203125));
                                    }
                                    if (_9037)
                                    {
                                        _9037 = true;
                                    }
                                    else
                                    {
                                        _9037 = _9052.z < 0.0;
                                    }
                                    if (_9037)
                                    {
                                        _9037 = true;
                                    }
                                    else
                                    {
                                        _9037 = _9052.z > 1.0;
                                    }
                                    if (_9037)
                                    {
                                        _9036 = 1.0;
                                        break;
                                    }
                                    uint2 _9198 = uint2(shadowImage.get_width(), shadowImage.get_height());
                                    float2 _9205 = float2(float(_9198.x), float(_9198.y));
                                    float2 _9078 = _8655.zw * _9205;
                                    float2 _9083 = ((_9052.xy * float2(0.5, -0.5)) + float2(0.5)) * _9078;
                                    int _9038 = 0;
                                    float _9040 = 0.0;
                                    int _9039 = 0;
                                    for (;;)
                                    {
                                        if (!(_9038 < 8))
                                        {
                                            break;
                                        }
                                        float _9208 = float(_9038);
                                        float _9214 = (_9208 * 2.3999631404876708984375) + _8444;
                                        float2 _9104 = _8655.xy + (fast::clamp(_9083 + ((float2(cos(_9214), sin(_9214)) * sqrt((_9208 + 0.5) * 0.125)) * 5.5), float2(0.5), _9078 - float2(0.5)) / _9205);
                                        float _9106 = _9104.y;
                                        _9104.y = mix(_9106, 1.0 - _9106, draw.options.z);
                                        float _9221 = dot(shadowImage.sample(shadowImageSmplr, _9104, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                                        if (_9221 < (_9052.z - _8657))
                                        {
                                            _9040 += _9221;
                                            _9039++;
                                        }
                                        _9038++;
                                        continue;
                                    }
                                    if (_9039 == 0)
                                    {
                                        _9036 = 1.0;
                                        break;
                                    }
                                    float _9138 = _9052.z;
                                    float _9143 = fast::clamp(1.14999997615814208984375 + (precise::max(_9138 - (_9040 / float(_9039)), 0.0) * (130.0 / _8436)), 1.14999997615814208984375, 7.5);
                                    _9038 = 0;
                                    float _9042 = 0.0;
                                    for (;;)
                                    {
                                        if (!(_9038 < 16))
                                        {
                                            break;
                                        }
                                        float _9224 = float(_9038);
                                        float _9230 = (_9224 * 2.3999631404876708984375) + _8444;
                                        float2 _9161 = _8655.xy + (fast::clamp(_9083 + ((float2(cos(_9230), sin(_9230)) * sqrt((_9224 + 0.5) * 0.0625)) * _9143), float2(0.5), _9078 - float2(0.5)) / _9205);
                                        float _9163 = _9161.y;
                                        _9161.y = mix(_9163, 1.0 - _9163, draw.options.z);
                                        if ((_9138 - _8657) > dot(shadowImage.sample(shadowImageSmplr, _9161, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                        {
                                            _9040 = 1.0;
                                        }
                                        else
                                        {
                                            _9040 = 0.0;
                                        }
                                        _9038++;
                                        _9042 += _9040;
                                        continue;
                                    }
                                    _9036 = 1.0 - (draw.cascadeShadow.data[13].z * (_9042 * 0.0625));
                                    break;
                                } while(false);
                                _8426 = mix(_8833, _9036, _8636);
                                break;
                            }
                        }
                        _8426 = _8833;
                        break;
                    }
                    if (draw.shadow.w == 1.0)
                    {
                        _8427 = true;
                    }
                    else
                    {
                        _8427 = draw.shadow.w == 3.0;
                    }
                    if (!_8427)
                    {
                        _8426 = 1.0;
                        break;
                    }
                    float _8679 = 1.0 - _8442;
                    float _8688 = draw.shadow.x * (1.0 + (1.35000002384185791015625 * _8679));
                    float4 _8692 = draw.shadowView * float4(in.input_worldPosition + (geomNormal * (0.054999999701976776123046875 + (0.0949999988079071044921875 * _8679))), 1.0);
                    float _8694 = _8692.w;
                    float3 _8696 = _8692.xyz / float3(_8694);
                    if (_8694 <= 0.0)
                    {
                        _8427 = true;
                    }
                    else
                    {
                        _8427 = any(abs(_8696.xy) > float2(0.99500000476837158203125));
                    }
                    if (_8427)
                    {
                        _8427 = true;
                    }
                    else
                    {
                        _8427 = _8696.z < 0.0;
                    }
                    if (_8427)
                    {
                        _8427 = true;
                    }
                    else
                    {
                        _8427 = _8696.z > 1.0;
                    }
                    if (_8427)
                    {
                        _8426 = 1.0;
                        break;
                    }
                    float2 _9243 = (_8696.xy * float2(0.5, -0.5)) + float2(0.5);
                    float2 _9238;
                    if (draw.options.z > 0.0)
                    {
                        _9238 = float2(_9243.x, 1.0 - _9243.y);
                    }
                    else
                    {
                        _9238 = _9243;
                    }
                    uint2 _9262 = uint2(shadowImage.get_width(), shadowImage.get_height());
                    float2 _8724 = float2(1.0) / float2(float(_9262.x), float(_9262.y));
                    _8428 = 0;
                    _8430 = 0.0;
                    _8429 = 0;
                    for (;;)
                    {
                        if (!(_8428 < 8))
                        {
                            break;
                        }
                        float _9272 = float(_8428);
                        float _9278 = (_9272 * 2.3999631404876708984375) + _8444;
                        float _9285 = dot(shadowImage.sample(shadowImageSmplr, fast::clamp(_9238 + (((float2(cos(_9278), sin(_9278)) * sqrt((_9272 + 0.5) * 0.125)) * 6.5) * _8724), float2(0.001000000047497451305389404296875), float2(0.999000012874603271484375)), level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                        if (_9285 < (_8696.z - _8688))
                        {
                            _8430 += _9285;
                            _8429++;
                        }
                        _8428++;
                        continue;
                    }
                    if (_8429 == 0)
                    {
                        _8426 = 1.0;
                        break;
                    }
                    float _8763 = _8696.z;
                    float _8772 = fast::clamp(1.25 + (precise::max(_8763 - (_8430 / float(_8429)), 0.0) * 140.0), 1.25, 8.5);
                    _8428 = 0;
                    _8431 = 0.0;
                    for (;;)
                    {
                        if (!(_8428 < 16))
                        {
                            break;
                        }
                        float _9288 = float(_8428);
                        float _9294 = (_9288 * 2.3999631404876708984375) + _8444;
                        if ((_8763 - _8688) > dot(shadowImage.sample(shadowImageSmplr, fast::clamp(_9238 + (((float2(cos(_9294), sin(_9294)) * sqrt((_9288 + 0.5) * 0.0625)) * _8772) * _8724), float2(0.001000000047497451305389404296875), float2(0.999000012874603271484375)), level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                        {
                            _8430 = 1.0;
                        }
                        else
                        {
                            _8430 = 0.0;
                        }
                        _8428++;
                        _8431 += _8430;
                        continue;
                    }
                    _8426 = 1.0 - (draw.shadow.y * (_8431 * 0.0625));
                    break;
                } while(false);
                probeW = _8426;
            }
            else
            {
                if (draw.shadow.w == 4.0)
                {
                    float4x4 _7954 = transpose(float4x4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                    float4x4 _7958 = transpose(float4x4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                    float4x4 _7962 = transpose(float4x4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                    uint2 _7969 = uint2(shadowImage.get_width(), shadowImage.get_height());
                    float2 _7976 = float2(float(_7969.x), float(_7969.y));
                    float _7978;
                    do
                    {
                        int _7992 = int(draw.cascadeShadow.data[13].x);
                        if (_7992 < 2)
                        {
                            _7978 = 1.0;
                            break;
                        }
                        int _7979 = 0;
                        int _7980;
                        float4x4 _7981;
                        bool _7982;
                        float _7983;
                        bool _7984;
                        bool _7985;
                        bool _7986;
                        for (;;)
                        {
                            if (!(_7979 < 3))
                            {
                                _7980 = -1;
                                _7983 = 0.0;
                                break;
                            }
                            if (_7979 >= _7992)
                            {
                                _7980 = -1;
                                _7983 = 0.0;
                                break;
                            }
                            if (_7979 == 0)
                            {
                                _7981 = _7954;
                            }
                            else
                            {
                                if (_7979 == 1)
                                {
                                    _7981 = _7958;
                                }
                                else
                                {
                                    _7981 = _7962;
                                }
                            }
                            float4 _8020 = float4(in.input_worldPosition, 1.0) * _7981;
                            float _8022 = _8020.w;
                            float3 _8024 = _8020.xyz / float3(_8022);
                            if (_8022 > 0.0)
                            {
                                _7982 = abs(_8024.x) <= 1.0;
                            }
                            else
                            {
                                _7982 = false;
                            }
                            if (_7982)
                            {
                                _7984 = abs(_8024.y) <= 1.0;
                            }
                            else
                            {
                                _7984 = false;
                            }
                            if (_7984)
                            {
                                _7985 = _8024.z >= 0.0;
                            }
                            else
                            {
                                _7985 = false;
                            }
                            if (_7985)
                            {
                                _7986 = _8024.z <= 1.0;
                            }
                            else
                            {
                                _7986 = false;
                            }
                            if (_7986)
                            {
                                _7980 = _7979;
                                _7983 = precise::max(abs(_8024.x), abs(_8024.y));
                                break;
                            }
                            _7979++;
                            continue;
                        }
                        if (_7980 < 0)
                        {
                            _7978 = 1.0;
                            break;
                        }
                        float _8072 = draw.cascadeShadow.data[14].z / float(_7992);
                        bool _8074 = draw.cascadeShadow.data[13].w > 0.5;
                        if (_7980 == 0)
                        {
                            _7981 = _7954;
                        }
                        else
                        {
                            if (_7980 == 1)
                            {
                                _7981 = _7958;
                            }
                            else
                            {
                                _7981 = _7962;
                            }
                        }
                        float4 _8092 = float4(draw.cascadeShadow.data[14].x + (float(_7980) * _8072), draw.cascadeShadow.data[14].y, _8072, draw.cascadeShadow.data[14].w);
                        float _8130;
                        do
                        {
                            float4 _8143 = float4(in.input_worldPosition, 1.0) * _7981;
                            float _8145 = _8143.w;
                            float3 _8131 = _8143.xyz / float3(_8145);
                            bool _8132;
                            if (_8145 <= 0.0)
                            {
                                _8132 = true;
                            }
                            else
                            {
                                _8132 = abs(_8131.x) > 1.0;
                            }
                            if (_8132)
                            {
                                _8132 = true;
                            }
                            else
                            {
                                _8132 = abs(_8131.y) > 1.0;
                            }
                            if (_8132)
                            {
                                _8132 = true;
                            }
                            else
                            {
                                _8132 = _8131.z < 0.0;
                            }
                            if (_8132)
                            {
                                _8132 = true;
                            }
                            else
                            {
                                _8132 = _8131.z > 1.0;
                            }
                            if (_8132)
                            {
                                _8130 = 1.0;
                                break;
                            }
                            float3 _8181 = _8131;
                            float2 _8185 = (_8181.xy * float2(0.5, -0.5)) + float2(0.5);
                            float3 _10641 = _8181;
                            _10641.x = _8185.x;
                            _10641.y = _8185.y;
                            _8131 = _10641;
                            float2 _8191 = _8092.zw * _7976;
                            int _8133;
                            if (_8074)
                            {
                                _8133 = 1;
                            }
                            else
                            {
                                _8133 = 0;
                            }
                            int _8196 = -_8133;
                            int _8134 = _8196;
                            float _8135 = 0.0;
                            float _8138;
                            for (;;)
                            {
                                if (!(_8134 <= _8133))
                                {
                                    break;
                                }
                                int _8136 = _8196;
                                for (;;)
                                {
                                    if (!(_8136 <= _8133))
                                    {
                                        break;
                                    }
                                    float2 _8229 = _8092.xy + (fast::clamp((_8131.xy * _8191) + float2(float(_8136), float(_8134)), float2(0.5), _8191 - float2(0.5)) / _7976);
                                    float _8231 = _8229.y;
                                    _8229.y = mix(_8231, 1.0 - _8231, draw.options.z);
                                    if ((_8131.z - draw.cascadeShadow.data[13].y) > dot(shadowImage.sample(shadowImageSmplr, _8229, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                    {
                                        _8138 = 1.0;
                                    }
                                    else
                                    {
                                        _8138 = 0.0;
                                    }
                                    _8136++;
                                    _8135 += _8138;
                                    continue;
                                }
                                _8134++;
                                continue;
                            }
                            float _8262 = _8135;
                            if (_8133 == 1)
                            {
                                _8135 = 9.0;
                            }
                            else
                            {
                                _8135 = 1.0;
                            }
                            _8130 = 1.0 - ((draw.cascadeShadow.data[13].z * _8262) / _8135);
                            break;
                        } while(false);
                        if (draw.cascadeShadow.data[12].w > 0.0)
                        {
                            _7982 = (_7980 + 1) < _7992;
                        }
                        else
                        {
                            _7982 = false;
                        }
                        if (_7982)
                        {
                            float _8109 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _7983);
                            if (_8109 > 0.0)
                            {
                                int _8113 = _7980 + 1;
                                float4x4 _7987;
                                if (_8113 == 1)
                                {
                                    _7987 = _7958;
                                }
                                else
                                {
                                    _7987 = _7962;
                                }
                                float4 _8121 = float4(draw.cascadeShadow.data[14].x + (float(_8113) * _8072), draw.cascadeShadow.data[14].y, _8072, draw.cascadeShadow.data[14].w);
                                float _8278;
                                do
                                {
                                    float4 _8291 = float4(in.input_worldPosition, 1.0) * _7987;
                                    float _8293 = _8291.w;
                                    float3 _8279 = _8291.xyz / float3(_8293);
                                    bool _8280;
                                    if (_8293 <= 0.0)
                                    {
                                        _8280 = true;
                                    }
                                    else
                                    {
                                        _8280 = abs(_8279.x) > 1.0;
                                    }
                                    if (_8280)
                                    {
                                        _8280 = true;
                                    }
                                    else
                                    {
                                        _8280 = abs(_8279.y) > 1.0;
                                    }
                                    if (_8280)
                                    {
                                        _8280 = true;
                                    }
                                    else
                                    {
                                        _8280 = _8279.z < 0.0;
                                    }
                                    if (_8280)
                                    {
                                        _8280 = true;
                                    }
                                    else
                                    {
                                        _8280 = _8279.z > 1.0;
                                    }
                                    if (_8280)
                                    {
                                        _8278 = 1.0;
                                        break;
                                    }
                                    float3 _8329 = _8279;
                                    float2 _8333 = (_8329.xy * float2(0.5, -0.5)) + float2(0.5);
                                    float3 _10647 = _8329;
                                    _10647.x = _8333.x;
                                    _10647.y = _8333.y;
                                    _8279 = _10647;
                                    float2 _8339 = _8121.zw * _7976;
                                    int _8281;
                                    if (_8074)
                                    {
                                        _8281 = 1;
                                    }
                                    else
                                    {
                                        _8281 = 0;
                                    }
                                    int _8344 = -_8281;
                                    int _8282 = _8344;
                                    float _8283 = 0.0;
                                    float _8286;
                                    for (;;)
                                    {
                                        if (!(_8282 <= _8281))
                                        {
                                            break;
                                        }
                                        int _8284 = _8344;
                                        for (;;)
                                        {
                                            if (!(_8284 <= _8281))
                                            {
                                                break;
                                            }
                                            float2 _8377 = _8121.xy + (fast::clamp((_8279.xy * _8339) + float2(float(_8284), float(_8282)), float2(0.5), _8339 - float2(0.5)) / _7976);
                                            float _8379 = _8377.y;
                                            _8377.y = mix(_8379, 1.0 - _8379, draw.options.z);
                                            if ((_8279.z - draw.cascadeShadow.data[13].y) > dot(shadowImage.sample(shadowImageSmplr, _8377, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                            {
                                                _8286 = 1.0;
                                            }
                                            else
                                            {
                                                _8286 = 0.0;
                                            }
                                            _8284++;
                                            _8283 += _8286;
                                            continue;
                                        }
                                        _8282++;
                                        continue;
                                    }
                                    float _8410 = _8283;
                                    if (_8281 == 1)
                                    {
                                        _8283 = 9.0;
                                    }
                                    else
                                    {
                                        _8283 = 1.0;
                                    }
                                    _8278 = 1.0 - ((draw.cascadeShadow.data[13].z * _8410) / _8283);
                                    break;
                                } while(false);
                                _7978 = mix(_8130, _8278, _8109);
                                break;
                            }
                        }
                        _7978 = _8130;
                        break;
                    } while(false);
                    probeW = _7978;
                }
                else
                {
                    if (directionalShadow)
                    {
                        float4 _4437 = draw.shadowView * float4(in.input_worldPosition, 1.0);
                        float _4439 = _4437.w;
                        float3 q = _4437.xyz / float3(_4439);
                        if (_4439 > 0.0)
                        {
                            _39 = all(abs(q.xy) <= float2(1.0));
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
                            float2 _7879 = (q.xy * float2(0.5, -0.5)) + float2(0.5);
                            float2 _7874;
                            if (draw.options.z > 0.0)
                            {
                                _7874 = float2(_7879.x, 1.0 - _7879.y);
                            }
                            else
                            {
                                _7874 = _7879;
                            }
                            uint2 _7898 = uint2(shadowImage.get_width(), shadowImage.get_height());
                            float2 _4475 = float2(1.0) / float2(float(_7898.x), float(_7898.y));
                            if (draw.shadow.w == 3.0)
                            {
                                radius = 1;
                            }
                            else
                            {
                                radius = 0;
                            }
                            int _4485 = -radius;
                            y = _4485;
                            probeW = 0.0;
                            for (;;)
                            {
                                if (!(y <= radius))
                                {
                                    break;
                                }
                                x = _4485;
                                for (;;)
                                {
                                    if (!(x <= radius))
                                    {
                                        break;
                                    }
                                    if ((q.z - draw.shadow.x) > dot(shadowImage.sample(shadowImageSmplr, (_7874 + (float2(float(x), float(y)) * _4475)), level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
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
        float _9488;
        float _9538;
        float3 _9539;
        bool _9540;
        int _9541;
        float _9546;
        float3 _9718;
        bool _9719;
        int _9720;
        float _9721;
        float3 _9722;
        float _9939;
        int _9941;
        float4x4 _9942;
        bool _9943;
        float _9944;
        bool _9945;
        bool _9946;
        bool _9947;
        float4x4 _9948;
        float _10091;
        bool _10093;
        int _10094;
        float _10099;
        float _10239;
        bool _10241;
        int _10242;
        float _10247;
        float3 _10387;
        for (;;)
        {
            if (!(radius < int(draw.environment.data[0].w)))
            {
                break;
            }
            int _4569 = 2 * radius;
            int _4570 = 4 + _4569;
            bool _4574 = draw.environment.data[_4570].w > 0.0;
            if (_4574)
            {
                sunDir = draw.environment.data[_4570].xyz - in.input_worldPosition;
            }
            else
            {
                sunDir = draw.environment.data[_4570].xyz;
            }
            float _4585 = precise::max(length(sunDir), 9.9999999747524270787835121154785e-07);
            if (_4574)
            {
                rawIdx = precise::max(1.0 - (_4585 / draw.environment.data[_4570].w), 0.0);
            }
            else
            {
                rawIdx = 1.0;
            }
            int _4602 = 5 + _4569;
            if (dot(draw.spotCones.data[radius].xyz, draw.spotCones.data[radius].xyz) > 0.0)
            {
                _9488 = smoothstep(draw.spotCones.data[radius].w, draw.environment.data[_4602].w, dot(-(sunDir / float3(_4585)), draw.spotCones.data[radius].xyz));
            }
            else
            {
                _9488 = 1.0;
            }
            float gain = rawIdx * _9488;
            if (directionalShadow)
            {
                _39 = draw.environment.data[_4570].w == 0.0;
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
                    caster = _4574;
                }
                else
                {
                    caster = false;
                }
                if (caster)
                {
                    _49 = length(draw.environment.data[_4570].xyz - float4(draw.shadowView[3][0], draw.shadowView[3][1], draw.shadowView[3][2], _10706).xyz) < 9.9999997473787516355514526367188e-05;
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
            int _4689 = slot + 5;
            if (draw.boundShadow.data[_4689].z == 4.0)
            {
                _49 = true;
            }
            else
            {
                _49 = draw.boundShadow.data[_4689].z == 5.0;
            }
            if (_49)
            {
                float4x4 _9915 = transpose(float4x4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                float4x4 _9919 = transpose(float4x4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                float4x4 _9923 = transpose(float4x4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                uint2 _9930 = uint2(shadowImage.get_width(), shadowImage.get_height());
                float2 _9937 = float2(float(_9930.x), float(_9930.y));
                do
                {
                    int _9953 = int(draw.cascadeShadow.data[13].x);
                    if (_9953 < 2)
                    {
                        _9939 = 1.0;
                        break;
                    }
                    int _9940 = 0;
                    for (;;)
                    {
                        if (!(_9940 < 3))
                        {
                            _9941 = -1;
                            _9944 = 0.0;
                            break;
                        }
                        if (_9940 >= _9953)
                        {
                            _9941 = -1;
                            _9944 = 0.0;
                            break;
                        }
                        if (_9940 == 0)
                        {
                            _9942 = _9915;
                        }
                        else
                        {
                            if (_9940 == 1)
                            {
                                _9942 = _9919;
                            }
                            else
                            {
                                _9942 = _9923;
                            }
                        }
                        float4 _9981 = float4(in.input_worldPosition, 1.0) * _9942;
                        float _9983 = _9981.w;
                        float3 _9985 = _9981.xyz / float3(_9983);
                        if (_9983 > 0.0)
                        {
                            _9943 = abs(_9985.x) <= 1.0;
                        }
                        else
                        {
                            _9943 = false;
                        }
                        if (_9943)
                        {
                            _9945 = abs(_9985.y) <= 1.0;
                        }
                        else
                        {
                            _9945 = false;
                        }
                        if (_9945)
                        {
                            _9946 = _9985.z >= 0.0;
                        }
                        else
                        {
                            _9946 = false;
                        }
                        if (_9946)
                        {
                            _9947 = _9985.z <= 1.0;
                        }
                        else
                        {
                            _9947 = false;
                        }
                        if (_9947)
                        {
                            _9941 = _9940;
                            _9944 = precise::max(abs(_9985.x), abs(_9985.y));
                            break;
                        }
                        _9940++;
                        continue;
                    }
                    if (_9941 < 0)
                    {
                        _9939 = 1.0;
                        break;
                    }
                    float _10033 = draw.cascadeShadow.data[14].z / float(_9953);
                    bool _10035 = draw.cascadeShadow.data[13].w > 0.5;
                    if (_9941 == 0)
                    {
                        _9942 = _9915;
                    }
                    else
                    {
                        if (_9941 == 1)
                        {
                            _9942 = _9919;
                        }
                        else
                        {
                            _9942 = _9923;
                        }
                    }
                    float4 _10053 = float4(draw.cascadeShadow.data[14].x + (float(_9941) * _10033), draw.cascadeShadow.data[14].y, _10033, draw.cascadeShadow.data[14].w);
                    do
                    {
                        float4 _10104 = float4(in.input_worldPosition, 1.0) * _9942;
                        float _10106 = _10104.w;
                        float3 _10092 = _10104.xyz / float3(_10106);
                        if (_10106 <= 0.0)
                        {
                            _10093 = true;
                        }
                        else
                        {
                            _10093 = abs(_10092.x) > 1.0;
                        }
                        if (_10093)
                        {
                            _10093 = true;
                        }
                        else
                        {
                            _10093 = abs(_10092.y) > 1.0;
                        }
                        if (_10093)
                        {
                            _10093 = true;
                        }
                        else
                        {
                            _10093 = _10092.z < 0.0;
                        }
                        if (_10093)
                        {
                            _10093 = true;
                        }
                        else
                        {
                            _10093 = _10092.z > 1.0;
                        }
                        if (_10093)
                        {
                            _10091 = 1.0;
                            break;
                        }
                        float3 _10142 = _10092;
                        float2 _10146 = (_10142.xy * float2(0.5, -0.5)) + float2(0.5);
                        float3 _10695 = _10142;
                        _10695.x = _10146.x;
                        _10695.y = _10146.y;
                        _10092 = _10695;
                        float2 _10152 = _10053.zw * _9937;
                        if (_10035)
                        {
                            _10094 = 1;
                        }
                        else
                        {
                            _10094 = 0;
                        }
                        int _10157 = -_10094;
                        int _10095 = _10157;
                        float _10096 = 0.0;
                        for (;;)
                        {
                            if (!(_10095 <= _10094))
                            {
                                break;
                            }
                            int _10097 = _10157;
                            for (;;)
                            {
                                if (!(_10097 <= _10094))
                                {
                                    break;
                                }
                                float2 _10190 = _10053.xy + (fast::clamp((_10092.xy * _10152) + float2(float(_10097), float(_10095)), float2(0.5), _10152 - float2(0.5)) / _9937);
                                float _10192 = _10190.y;
                                _10190.y = mix(_10192, 1.0 - _10192, draw.options.z);
                                if ((_10092.z - draw.cascadeShadow.data[13].y) > dot(shadowImage.sample(shadowImageSmplr, _10190, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    _10099 = 1.0;
                                }
                                else
                                {
                                    _10099 = 0.0;
                                }
                                _10097++;
                                _10096 += _10099;
                                continue;
                            }
                            _10095++;
                            continue;
                        }
                        float _10223 = _10096;
                        if (_10094 == 1)
                        {
                            _10096 = 9.0;
                        }
                        else
                        {
                            _10096 = 1.0;
                        }
                        _10091 = 1.0 - ((draw.cascadeShadow.data[13].z * _10223) / _10096);
                        break;
                    } while(false);
                    if (draw.cascadeShadow.data[12].w > 0.0)
                    {
                        _9943 = (_9941 + 1) < _9953;
                    }
                    else
                    {
                        _9943 = false;
                    }
                    if (_9943)
                    {
                        float _10070 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _9944);
                        if (_10070 > 0.0)
                        {
                            int _10074 = _9941 + 1;
                            if (_10074 == 1)
                            {
                                _9948 = _9919;
                            }
                            else
                            {
                                _9948 = _9923;
                            }
                            float4 _10082 = float4(draw.cascadeShadow.data[14].x + (float(_10074) * _10033), draw.cascadeShadow.data[14].y, _10033, draw.cascadeShadow.data[14].w);
                            do
                            {
                                float4 _10252 = float4(in.input_worldPosition, 1.0) * _9948;
                                float _10254 = _10252.w;
                                float3 _10240 = _10252.xyz / float3(_10254);
                                if (_10254 <= 0.0)
                                {
                                    _10241 = true;
                                }
                                else
                                {
                                    _10241 = abs(_10240.x) > 1.0;
                                }
                                if (_10241)
                                {
                                    _10241 = true;
                                }
                                else
                                {
                                    _10241 = abs(_10240.y) > 1.0;
                                }
                                if (_10241)
                                {
                                    _10241 = true;
                                }
                                else
                                {
                                    _10241 = _10240.z < 0.0;
                                }
                                if (_10241)
                                {
                                    _10241 = true;
                                }
                                else
                                {
                                    _10241 = _10240.z > 1.0;
                                }
                                if (_10241)
                                {
                                    _10239 = 1.0;
                                    break;
                                }
                                float3 _10290 = _10240;
                                float2 _10294 = (_10290.xy * float2(0.5, -0.5)) + float2(0.5);
                                float3 _10701 = _10290;
                                _10701.x = _10294.x;
                                _10701.y = _10294.y;
                                _10240 = _10701;
                                float2 _10300 = _10082.zw * _9937;
                                if (_10035)
                                {
                                    _10242 = 1;
                                }
                                else
                                {
                                    _10242 = 0;
                                }
                                int _10305 = -_10242;
                                int _10243 = _10305;
                                float _10244 = 0.0;
                                for (;;)
                                {
                                    if (!(_10243 <= _10242))
                                    {
                                        break;
                                    }
                                    int _10245 = _10305;
                                    for (;;)
                                    {
                                        if (!(_10245 <= _10242))
                                        {
                                            break;
                                        }
                                        float2 _10338 = _10082.xy + (fast::clamp((_10240.xy * _10300) + float2(float(_10245), float(_10243)), float2(0.5), _10300 - float2(0.5)) / _9937);
                                        float _10340 = _10338.y;
                                        _10338.y = mix(_10340, 1.0 - _10340, draw.options.z);
                                        if ((_10240.z - draw.cascadeShadow.data[13].y) > dot(shadowImage.sample(shadowImageSmplr, _10338, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                        {
                                            _10247 = 1.0;
                                        }
                                        else
                                        {
                                            _10247 = 0.0;
                                        }
                                        _10245++;
                                        _10244 += _10247;
                                        continue;
                                    }
                                    _10243++;
                                    continue;
                                }
                                float _10371 = _10244;
                                if (_10242 == 1)
                                {
                                    _10244 = 9.0;
                                }
                                else
                                {
                                    _10244 = 1.0;
                                }
                                _10239 = 1.0 - ((draw.cascadeShadow.data[13].z * _10371) / _10244);
                                break;
                            } while(false);
                            _9939 = mix(_10091, _10239, _10070);
                            break;
                        }
                    }
                    _9939 = _10091;
                    break;
                } while(false);
                occlusion_1 = occlusion * _9939;
            }
            else
            {
                if (draw.boundShadow.data[_4689].z > 0.0)
                {
                    float4x4 _9522 = transpose(float4x4(draw.boundShadow.data[slot], draw.boundShadow.data[slot + 1], draw.boundShadow.data[slot + 2], draw.boundShadow.data[slot + 3]));
                    int _4723 = slot + 4;
                    uint2 _9529 = uint2(shadowImage.get_width(), shadowImage.get_height());
                    float2 _9536 = float2(float(_9529.x), float(_9529.y));
                    do
                    {
                        float2 _9551 = draw.boundShadow.data[_4723].zw * _9536;
                        if (draw.boundShadow.data[_4689].z == 2.0)
                        {
                            float3 _9606 = in.input_worldPosition - float4(_9522[0].w, _9522[1].w, _9522[2].w, _10706).xyz;
                            do
                            {
                                float3 _9726 = abs(_9606);
                                float _9727 = _9726.x;
                                float _9728 = _9726.y;
                                if (_9727 >= _9728)
                                {
                                    _9719 = _9727 >= _9726.z;
                                }
                                else
                                {
                                    _9719 = false;
                                }
                                if (_9719)
                                {
                                    bool _9773 = _9606.x >= 0.0;
                                    if (_9773)
                                    {
                                        _9720 = 0;
                                    }
                                    else
                                    {
                                        _9720 = 1;
                                    }
                                    if (_9773)
                                    {
                                        _9721 = _9606.z;
                                    }
                                    else
                                    {
                                        _9721 = -_9606.z;
                                    }
                                    _9722 = float3(_9721, _9606.y, _9727);
                                }
                                else
                                {
                                    float _9737 = _9726.z;
                                    if (_9728 >= _9737)
                                    {
                                        bool _9756 = _9606.y >= 0.0;
                                        if (_9756)
                                        {
                                            _9720 = 2;
                                        }
                                        else
                                        {
                                            _9720 = 3;
                                        }
                                        if (_9756)
                                        {
                                            _9721 = -_9606.z;
                                        }
                                        else
                                        {
                                            _9721 = _9606.z;
                                        }
                                        _9722 = float3(-_9606.x, _9721, _9728);
                                    }
                                    else
                                    {
                                        bool _9741 = _9606.z >= 0.0;
                                        if (_9741)
                                        {
                                            _9720 = 4;
                                        }
                                        else
                                        {
                                            _9720 = 5;
                                        }
                                        if (_9741)
                                        {
                                            _9721 = -_9606.x;
                                        }
                                        else
                                        {
                                            _9721 = _9606.x;
                                        }
                                        _9722 = float3(_9721, _9606.y, _9737);
                                    }
                                }
                                float4 _9847 = float4(_10706, _10706, _10706, _9522[3].x);
                                float _9788 = _9847.w;
                                float4 _9866 = float4(_10706, _10706, _10706, _9522[3].y);
                                float _9790 = _9866.w;
                                if (_9722.z < _9788)
                                {
                                    _9719 = true;
                                }
                                else
                                {
                                    _9719 = _9722.z > _9790;
                                }
                                if (_9719)
                                {
                                    _9718 = float3(0.0, 0.0, -1.0);
                                    break;
                                }
                                float2 _9801 = float2(1.5, 1.0) / _9551;
                                _9718 = float3((fast::clamp(((_9722.xy * float2(0.5, -0.5)) / float2(_9722.z)) + float2(0.5), _9801, float2(1.0) - _9801) + float2(float(_9720 - 3 * (_9720 / 3)), float(_9720 / 3))) * float2(0.3333333432674407958984375, 0.5), (_9790 / (_9790 - _9788)) * (1.0 - (_9788 / _9722.z)));
                                break;
                            } while(false);
                            _9539 = _9718;
                            if (_9718.z < 0.0)
                            {
                                _9538 = 1.0;
                                break;
                            }
                        }
                        else
                        {
                            float4 _9556 = float4(in.input_worldPosition, 1.0) * _9522;
                            float _9558 = _9556.w;
                            _9539 = _9556.xyz / float3(_9558);
                            if (_9558 <= 0.0)
                            {
                                _9540 = true;
                            }
                            else
                            {
                                _9540 = abs(_9539.x) > 1.0;
                            }
                            if (_9540)
                            {
                                _9540 = true;
                            }
                            else
                            {
                                _9540 = abs(_9539.y) > 1.0;
                            }
                            if (_9540)
                            {
                                _9540 = true;
                            }
                            else
                            {
                                _9540 = _9539.z < 0.0;
                            }
                            if (_9540)
                            {
                                _9540 = true;
                            }
                            else
                            {
                                _9540 = _9539.z > 1.0;
                            }
                            if (_9540)
                            {
                                _9538 = 1.0;
                                break;
                            }
                            float3 _9594 = _9539;
                            float2 _9598 = (_9594.xy * float2(0.5, -0.5)) + float2(0.5);
                            float3 _10677 = _9594;
                            _10677.x = _9598.x;
                            _10677.y = _9598.y;
                            _9539 = _10677;
                        }
                        if (draw.boundShadow.data[_4689].z == 3.0)
                        {
                            _9541 = 1;
                        }
                        else
                        {
                            _9541 = 0;
                        }
                        int _9618 = -_9541;
                        int _9542 = _9618;
                        float _9543 = 0.0;
                        for (;;)
                        {
                            if (!(_9542 <= _9541))
                            {
                                break;
                            }
                            int _9544 = _9618;
                            for (;;)
                            {
                                if (!(_9544 <= _9541))
                                {
                                    break;
                                }
                                float2 _9651 = draw.boundShadow.data[_4723].xy + (fast::clamp((_9539.xy * _9551) + float2(float(_9544), float(_9542)), float2(0.5), _9551 - float2(0.5)) / _9536);
                                float _9653 = _9651.y;
                                _9651.y = mix(_9653, 1.0 - _9653, draw.options.z);
                                if ((_9539.z - draw.boundShadow.data[_4689].x) > dot(shadowImage.sample(shadowImageSmplr, _9651, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    _9546 = 1.0;
                                }
                                else
                                {
                                    _9546 = 0.0;
                                }
                                _9544++;
                                _9543 += _9546;
                                continue;
                            }
                            _9542++;
                            continue;
                        }
                        float _9686 = _9543;
                        if (_9541 == 1)
                        {
                            _9543 = 9.0;
                        }
                        else
                        {
                            _9543 = 1.0;
                        }
                        _9538 = 1.0 - ((draw.boundShadow.data[_4689].y * _9686) / _9543);
                        break;
                    } while(false);
                    occlusion_1 = occlusion * _9538;
                }
                else
                {
                    occlusion_1 = occlusion;
                }
            }
            float3 radiance = ((draw.environment.data[_4602].xyz * gain) * gain) * occlusion_1;
            float3 direction = sunDir / float3(_4585);
            if (draw.physical.x > 0.0)
            {
                do
                {
                    float _10392 = precise::max(dot(normal, direction), 0.0);
                    if (_10392 <= 0.0)
                    {
                        _10387 = float3(0.0);
                        break;
                    }
                    float _10397 = precise::max(dot(normal, eye), 0.001000000047497451305389404296875);
                    float3 _10398 = eye + direction;
                    float3 _10402 = _10398 * rsqrt(precise::max(dot(_10398, _10398), 9.9999999747524270787835121154785e-07));
                    float _10404 = precise::max(dot(normal, _10402), 0.0);
                    float _10407 = precise::max(roughness, 0.0900000035762786865234375);
                    float _10410 = ((_10407 * _10407) * _10407) * _10407;
                    float _10414 = ((_10404 * _10404) * (_10410 - 1.0)) + 1.0;
                    float _10419 = 1.0 - _10410;
                    float3 _10433 = mix(float3(0.039999999105930328369140625), albedo, float3(metallic));
                    float3 _10438 = _10433 + ((float3(1.0) - _10433) * powr(1.0 - fast::clamp(dot(eye, _10402), 0.0, 1.0), 5.0));
                    _10387 = (((((float3(1.0) - _10438) * albedo) * (1.0 - metallic)) * float3(0.3183098733425140380859375)) + ((_10438 * (_10410 / ((3.1415927410125732421875 * _10414) * _10414))) * (0.5 / precise::max((_10392 * sqrt(((_10397 * _10397) * _10419) + _10410)) + (_10397 * sqrt(((_10392 * _10392) * _10419) + _10410)), 9.9999997473787516355514526367188e-06)))) * _10392;
                    break;
                } while(false);
                reflected += (radiance * _10387);
            }
            else
            {
                light += (radiance * precise::max(dot(normal, direction), 0.0));
            }
            radius++;
            continue;
        }
        int _5083 = min(int(draw.clusterParams.x + 0.5), 248);
        float3 reflected_1;
        if (_5083 > 0)
        {
            int _5108 = max(int(float2(_10706, float(uint2(clusterDataImage.get_width(), clusterDataImage.get_height()).y)).y + 0.5), 1);
            bool useCluster = draw.clusterGridParams.w > 0.5;
            if (useCluster)
            {
                int _5119 = max(int(draw.clusterGridParams.x + 0.5), 1);
                int _5124 = max(int(draw.clusterGridParams.y + 0.5), 1);
                int _5129 = max(int(draw.clusterGridParams.z + 0.5), 1);
                float2 ndc = in.input_currClip.xy / float2(precise::max(abs(in.input_currClip.w), 9.9999999747524270787835121154785e-07));
                int clusterIdx = ((clamp(int(floor((log(precise::max(-dot(draw.clusterViewZ, float4(in.input_worldPosition, 1.0)), draw.clusterDepthParams.x) / precise::max(draw.clusterDepthParams.x, 9.9999999747524270787835121154785e-07)) * draw.clusterDepthParams.y) * float(_5129))), 0, _5129 - 1) * (_5119 * _5124)) + (clamp(int(floor(((ndc.y * 0.5) + 0.5) * float(_5124))), 0, _5124 - 1) * _5119)) + clamp(int(floor(((ndc.x * 0.5) + 0.5) * float(_5119))), 0, _5119 - 1);
                if (draw.clusterDepthParams.z > 0.5)
                {
                    y = (max(int(float2(_10706, float(uint2(clusterGridImage.get_width(), clusterGridImage.get_height()).y)).y + 0.5), 1) - 1) - clusterIdx;
                }
                else
                {
                    y = clusterIdx;
                }
                int _5217 = y;
                y = min(int(clusterGridImage.read(uint2(int2(0, _5217)), 0).x + 0.5), 64);
                x = _5217;
            }
            else
            {
                y = _5083;
                x = 0;
            }
            int k = 0;
            int e;
            int row;
            float3 light_1;
            float _10479;
            float3 _10492;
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
                            directionalShadow = e_1 >= _5083;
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
                        row = (_5108 - 1) - e;
                    }
                    else
                    {
                        row = e;
                    }
                    float4 _sampled_5 = clusterDataImage.read(uint2(int2(0, row)), 0);
                    float4 _sampled_6 = clusterDataImage.read(uint2(int2(1, row)), 0);
                    float4 _sampled_7 = clusterDataImage.read(uint2(int2(2, row)), 0);
                    float _5326 = _sampled_5.w;
                    bool _5327 = _5326 > 0.0;
                    if (_5327)
                    {
                        sunDir = _sampled_5.xyz - in.input_worldPosition;
                    }
                    else
                    {
                        sunDir = _sampled_5.xyz;
                    }
                    float _5338 = precise::max(length(sunDir), 9.9999999747524270787835121154785e-07);
                    if (_5327)
                    {
                        directionalShadow = _5338 >= _5326;
                    }
                    else
                    {
                        directionalShadow = false;
                    }
                    if (directionalShadow)
                    {
                        break;
                    }
                    if (_5327)
                    {
                        rawIdx = precise::max(1.0 - (_5338 / _5326), 0.0);
                    }
                    else
                    {
                        rawIdx = 1.0;
                    }
                    float3 direction_1 = sunDir / float3(_5338);
                    float3 _5359 = _sampled_7.xyz;
                    if (dot(_5359, _5359) > 0.0)
                    {
                        _10479 = smoothstep(_sampled_7.w, _sampled_6.w, dot(-direction_1, _5359));
                    }
                    else
                    {
                        _10479 = 1.0;
                    }
                    float gain_1 = rawIdx * _10479;
                    float3 radiance_1 = (_sampled_6.xyz * gain_1) * gain_1;
                    if (draw.physical.x > 0.0)
                    {
                        do
                        {
                            float _10497 = precise::max(dot(normal, direction_1), 0.0);
                            if (_10497 <= 0.0)
                            {
                                _10492 = float3(0.0);
                                break;
                            }
                            float _10502 = precise::max(dot(normal, eye), 0.001000000047497451305389404296875);
                            float3 _10503 = eye + direction_1;
                            float3 _10507 = _10503 * rsqrt(precise::max(dot(_10503, _10503), 9.9999999747524270787835121154785e-07));
                            float _10509 = precise::max(dot(normal, _10507), 0.0);
                            float _10512 = precise::max(roughness, 0.0900000035762786865234375);
                            float _10515 = ((_10512 * _10512) * _10512) * _10512;
                            float _10519 = ((_10509 * _10509) * (_10515 - 1.0)) + 1.0;
                            float _10524 = 1.0 - _10515;
                            float3 _10538 = mix(float3(0.039999999105930328369140625), albedo, float3(metallic));
                            float3 _10543 = _10538 + ((float3(1.0) - _10538) * powr(1.0 - fast::clamp(dot(eye, _10507), 0.0, 1.0), 5.0));
                            _10492 = (((((float3(1.0) - _10543) * albedo) * (1.0 - metallic)) * float3(0.3183098733425140380859375)) + ((_10543 * (_10515 / ((3.1415927410125732421875 * _10519) * _10519))) * (0.5 / precise::max((_10497 * sqrt(((_10502 * _10502) * _10524) + _10515)) + (_10502 * sqrt(((_10497 * _10497) * _10524) + _10515)), 9.9999997473787516355514526367188e-06)))) * _10497;
                            break;
                        } while(false);
                        reflected_1 = reflected + (radiance_1 * _10492);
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
        float fog = (draw.environment.data[1].w * length(in.input_worldPosition - draw.environment.data[2].xyz)) * exp(fast::clamp((-(in.input_worldPosition.y - draw.environment.data[3].x)) * draw.environment.data[2].w, -20.0, 20.0));
        float3 fogOffset = in.input_worldPosition - draw.environment.data[2].xyz;
        float3 _5455 = fogOffset / float3(precise::max(length(fogOffset), 9.9999999747524270787835121154785e-07));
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
                    int _5470 = 2 * radius;
                    int _5471 = 4 + _5470;
                    if (draw.environment.data[_5471].w != 0.0)
                    {
                        break;
                    }
                    if (length(draw.environment.data[22].xyz) > 0.0)
                    {
                        reflected_1 = draw.environment.data[22].xyz;
                    }
                    else
                    {
                        reflected_1 = draw.environment.data[_5471].xyz;
                    }
                    float _5509 = draw.environment.data[3].z * draw.environment.data[3].z;
                    reflected_1 = draw.environment.data[1].xyz + (((draw.environment.data[5 + _5470].xyz * draw.environment.data[3].y) * (1.0 - _5509)) / float3(powr(precise::max((1.0 + _5509) - ((2.0 * draw.environment.data[3].z) * dot(_5455, fast::normalize(reflected_1))), 9.9999997473787516355514526367188e-05), 1.5)));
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
        float localFog = (draw.environment.data[20].w * length(in.input_worldPosition - draw.environment.data[2].xyz)) * exp(fast::clamp((-(in.input_worldPosition.y - draw.environment.data[21].x)) * draw.environment.data[21].y, -20.0, 20.0));
        float3 _5562 = mix(mix(sunDir, reflected_1, float3(1.0 - exp((-fog) * fog))), draw.environment.data[20].xyz, float3(1.0 - exp((-localFog) * localFog)));
        if (draw.material.x == 4.0)
        {
            out.entryPointParam_mesh3dFragment = float4(mix(float3(1.0), _5562, float3(alpha)), alpha);
            break;
        }
        out.entryPointParam_mesh3dFragment = float4(_5562 * alpha, alpha);
        break;
    } while(false);
    return out;
}

