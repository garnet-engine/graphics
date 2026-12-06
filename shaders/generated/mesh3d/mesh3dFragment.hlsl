struct _Array_std140_matrix_float_4_4_32
{
    column_major float4x4 data[32];
};

struct _Array_std140_vector_float_4_23
{
    float4 data[23];
};

struct _Array_std140_matrix_float_4_4_128
{
    column_major float4x4 data[128];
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

static float _9680;

cbuffer Draw3D_std140 : register(b2, space0)
{
    column_major float4x4 draw_viewProjection : packoffset(c0);
    _Array_std140_matrix_float_4_4_32 draw_models : packoffset(c4);
    float4 draw_tint : packoffset(c132);
    float4 draw_material : packoffset(c133);
    float4 draw_attributes : packoffset(c134);
    float4 draw_uvU : packoffset(c135);
    float4 draw_uvV : packoffset(c136);
    _Array_std140_vector_float_4_23 draw_environment : packoffset(c137);
    float4 draw_options : packoffset(c160);
    column_major float4x4 draw_shadowView : packoffset(c161);
    float4 draw_shadow : packoffset(c165);
    _Array_std140_matrix_float_4_4_128 draw_joints : packoffset(c166);
    float4 draw_physical : packoffset(c678);
    float4 draw_emission : packoffset(c679);
    float4 draw_mapFlags : packoffset(c680);
    _Array_std140_vector_float_4_6 draw_diffuseProbe : packoffset(c681);
    _Array_std140_vector_float_4_8 draw_spotCones : packoffset(c687);
    _Array_std140_vector_float_4_48 draw_boundShadow : packoffset(c695);
    float4 draw_outline : packoffset(c743);
    float4 draw_clipPlane : packoffset(c744);
    column_major float4x4 draw_inverseViewProjection : packoffset(c745);
    float4 draw_sceneDepthParams : packoffset(c749);
    _Array_std140_vector_float_4_15 draw_cascadeShadow : packoffset(c750);
    _Array_std140_vector_float_4_2 draw_sceneEnv : packoffset(c765);
    float4 draw_lightmap : packoffset(c767);
    float4 draw_lightmapRect : packoffset(c768);
    column_major float4x4 draw_previousViewProjection : packoffset(c769);
    column_major float4x4 draw_previousModel : packoffset(c773);
    float4 draw_probeBoundsMin : packoffset(c777);
    float4 draw_probeBoundsMax : packoffset(c778);
    float4 draw_probeGrid : packoffset(c779);
    float4 draw_clusterParams : packoffset(c780);
    float4 draw_reflectionBoundsMin : packoffset(c781);
    float4 draw_reflectionBoundsMax : packoffset(c782);
    float4 draw_reflectionOrigin : packoffset(c783);
    _Array_std140_vector_float_4_2 draw_morphWeights : packoffset(c784);
    float4 draw_morphParams : packoffset(c786);
    float4 draw_clusterGridParams : packoffset(c787);
    float4 draw_clusterDepthParams : packoffset(c788);
    float4 draw_clusterViewZ : packoffset(c789);
    float4 draw_instanceParams : packoffset(c790);
};

Texture2D<float4> base : register(t0, space0);
SamplerState _base_sampler : register(s0, space0);
Texture2D<float4> sceneDepthImage : register(t8, space0);
SamplerState _sceneDepthImage_sampler : register(s8, space0);
Texture2D<float4> metallicRoughnessMap : register(t3, space0);
SamplerState _metallicRoughnessMap_sampler : register(s3, space0);
Texture2D<float4> normalMap : register(t4, space0);
SamplerState _normalMap_sampler : register(s4, space0);
Texture2D<float4> occlusionMap : register(t5, space0);
SamplerState _occlusionMap_sampler : register(s5, space0);
Texture2D<float4> emissiveMap : register(t6, space0);
SamplerState _emissiveMap_sampler : register(s6, space0);
Texture2D<float4> lightmapImage : register(t10, space0);
SamplerState _lightmapImage_sampler : register(s10, space0);
Texture2D<float4> probeVolumeImage : register(t11, space0);
SamplerState _probeVolumeImage_sampler : register(s11, space0);
Texture2D<float4> reflectionProbeImage : register(t14, space0);
SamplerState _reflectionProbeImage_sampler : register(s14, space0);
Texture2D<float4> specularImage : register(t7, space0);
SamplerState _specularImage_sampler : register(s7, space0);
Texture2D<float4> shadowImage : register(t1, space0);
SamplerState _shadowImage_sampler : register(s1, space0);
Texture2D<float4> clusterDataImage : register(t12, space0);
SamplerState _clusterDataImage_sampler : register(s12, space0);
Texture2D<float4> clusterGridImage : register(t15, space0);
SamplerState _clusterGridImage_sampler : register(s15, space0);

static float4 gl_FragCoord;
static bool gl_FrontFacing;
static float3 input_worldPosition;
static float3 input_worldNormal;
static float2 input_texcoord;
static float4 input_vertexColor;
static float2 input_texcoord1;
static float2 input_texcoord2;
static float2 input_texcoord3;
static float4 input_worldTangent;
static float4 input_currClip;
static float4 input_prevClip;
static float4 entryPointParam_mesh3dFragment;

struct SPIRV_Cross_Input
{
    float3 input_worldPosition : TEXCOORD0;
    float3 input_worldNormal : TEXCOORD1;
    float2 input_texcoord : TEXCOORD2;
    float4 input_vertexColor : TEXCOORD3;
    float3 garnet_link4 : TEXCOORD4;
    float2 input_texcoord1 : TEXCOORD5;
    float2 input_texcoord2 : TEXCOORD6;
    float2 input_texcoord3 : TEXCOORD7;
    float4 input_worldTangent : TEXCOORD8;
    float4 input_currClip : TEXCOORD9;
    float4 input_prevClip : TEXCOORD10;
    float4 gl_FragCoord : SV_Position;
    bool gl_FrontFacing : SV_IsFrontFace;
};

struct SPIRV_Cross_Output
{
    float4 entryPointParam_mesh3dFragment : SV_Target0;
};

uint2 spvTextureSize(Texture2D<float4> Tex, uint Level, out uint Param)
{
    uint2 ret;
    Tex.GetDimensions(Level, ret.x, ret.y, Param);
    return ret;
}

void frag_main()
{
    bool _5123 = false;
    do
    {
        if ((dot(draw_clipPlane.xyz, input_worldPosition) + draw_clipPlane.w) < 0.0f)
        {
            discard;
        }
        float2 _9551 = input_texcoord;
        float2 _9552 = input_texcoord1;
        float2 _9553 = input_texcoord2;
        float2 _9554 = input_texcoord3;
        float2 _4640;
        do
        {
            if (draw_material.w > 2.5f)
            {
                _4640 = _9554;
                break;
            }
            if (draw_material.w > 1.5f)
            {
                _4640 = _9553;
                break;
            }
            if (draw_material.w > 0.5f)
            {
                _4640 = _9552;
                break;
            }
            _4640 = _9551;
            break;
        } while(false);
        float3 _4666 = float3(_4640, 1.0f);
        float _4670 = dot(draw_uvU.xyz, _4666);
        float _4674 = dot(draw_uvV.xyz, _4666);
        float2 _4663;
        if (draw_options.y > 0.0f)
        {
            _4663 = float2(_4670, 1.0f - _4674);
        }
        else
        {
            _4663 = float2(_4670, _4674);
        }
        float4 _sampled = base.Sample(_base_sampler, _4663);
        float4 texel = _sampled;
        float alpha_1 = (draw_tint.w * _sampled.w) * input_vertexColor.w;
        bool directionalShadow;
        if (draw_material.x == 1.0f)
        {
            directionalShadow = alpha_1 < draw_material.y;
        }
        else
        {
            directionalShadow = false;
        }
        if (directionalShadow)
        {
            discard;
        }
        if (draw_shadow.z == 2.0f)
        {
            entryPointParam_mesh3dFragment = float4(draw_tint.xyz, 1.0f);
            break;
        }
        if (draw_shadow.z == 1.0f)
        {
            float3 _516 = frac(float3(1.0f, 255.0f, 65025.0f) * clamp(gl_FragCoord.z, 0.0f, 0.999999940395355224609375f));
            float2 _522 = _516.xy - (_516.yz * 0.0039215688593685626983642578125f.xx);
            float3 _9610 = _516;
            _9610.x = _522.x;
            _9610.y = _522.y;
            entryPointParam_mesh3dFragment = float4(_9610, 1.0f);
            break;
        }
        if (draw_shadow.z == 3.0f)
        {
            float2 currNdc = input_currClip.xy / max(abs(input_currClip.w), 9.9999999747524270787835121154785e-07f).xx;
            float2 prevNdc = input_prevClip.xy / max(abs(input_prevClip.w), 9.9999999747524270787835121154785e-07f).xx;
            entryPointParam_mesh3dFragment = float4(float2((currNdc.x * 0.5f) + 0.5f, 0.5f - (currNdc.y * 0.5f)) - float2((prevNdc.x * 0.5f) + 0.5f, 0.5f - (prevNdc.y * 0.5f)), 0.0f, 1.0f);
            break;
        }
        if (draw_material.x != 2.0f)
        {
            directionalShadow = draw_material.x != 4.0f;
        }
        else
        {
            directionalShadow = false;
        }
        float alpha;
        if (directionalShadow)
        {
            alpha = 1.0f;
        }
        else
        {
            alpha = alpha_1;
        }
        if (draw_material.x == 2.0f)
        {
            directionalShadow = true;
        }
        else
        {
            directionalShadow = draw_material.x == 4.0f;
        }
        if (directionalShadow)
        {
            directionalShadow = draw_sceneDepthParams.z > 0.0f;
        }
        else
        {
            directionalShadow = false;
        }
        if (directionalShadow)
        {
            uint _4692_dummy_parameter;
            uint2 _4692 = spvTextureSize(sceneDepthImage, uint(0), _4692_dummy_parameter);
            float4 _sampled_1 = sceneDepthImage.Load(int3(int3(clamp(int2(floor(gl_FragCoord.xy)), int2(0, 0), int2(float2(float(_4692.x), float(_4692.y))) - int2(1, 1)), 0).xy, 0));
            float sceneD = _sampled_1.x;
            if (sceneD < 1.0f)
            {
                float2 _666 = ((gl_FragCoord.xy * draw_sceneDepthParams.xy) * 2.0f) - 1.0f.xx;
                _666.y = _666.y * draw_sceneDepthParams.w;
                float4 _680 = mul(draw_inverseViewProjection, float4(_666, sceneD, 1.0f));
                alpha *= smoothstep(0.0f, draw_sceneDepthParams.z, length((_680.xyz / _680.w.xxx) - input_worldPosition));
            }
        }
        float3 normal;
        if (draw_attributes.z > 0.0f)
        {
            if (texel.w > 0.0f)
            {
                normal = texel.xyz / texel.w.xxx;
            }
            else
            {
                normal = 0.0f.xxx;
            }
            float4 _9616 = texel;
            _9616.x = normal.x;
            _9616.y = normal.y;
            _9616.z = normal.z;
            texel = _9616;
        }
        float roughness;
        if (dot(input_worldNormal, input_worldNormal) > 0.0f)
        {
            if (gl_FrontFacing)
            {
                roughness = 1.0f;
            }
            else
            {
                roughness = -1.0f;
            }
            normal = normalize(input_worldNormal) * roughness;
        }
        else
        {
            normal = normalize(cross(ddx(input_worldPosition), -ddy(input_worldPosition)));
        }
        float metallic;
        if (draw_mapFlags.x != 0.0f)
        {
            float _4719 = abs(draw_mapFlags.x) - 1.0f;
            float2 _9559 = input_texcoord;
            float2 _9560 = input_texcoord1;
            float2 _9561 = input_texcoord2;
            float2 _9562 = input_texcoord3;
            float2 _4721;
            do
            {
                if (_4719 > 2.5f)
                {
                    _4721 = _9562;
                    break;
                }
                if (_4719 > 1.5f)
                {
                    _4721 = _9561;
                    break;
                }
                if (_4719 > 0.5f)
                {
                    _4721 = _9560;
                    break;
                }
                _4721 = _9559;
                break;
            } while(false);
            float2 _4744;
            if (draw_mapFlags.x < 0.0f)
            {
                _4744 = float2(_4721.x, 1.0f - _4721.y);
            }
            else
            {
                _4744 = _4721;
            }
            float4 _sampled_2 = metallicRoughnessMap.Sample(_metallicRoughnessMap_sampler, _4744);
            roughness = draw_physical.z * _sampled_2.y;
            metallic = draw_physical.y * _sampled_2.z;
        }
        else
        {
            roughness = draw_physical.z;
            metallic = draw_physical.y;
        }
        if (draw_mapFlags.y != 0.0f)
        {
            float _4759 = abs(draw_mapFlags.y) - 1.0f;
            float2 _9567 = input_texcoord;
            float2 _9568 = input_texcoord1;
            float2 _9569 = input_texcoord2;
            float2 _9570 = input_texcoord3;
            float2 _4761;
            do
            {
                if (_4759 > 2.5f)
                {
                    _4761 = _9570;
                    break;
                }
                if (_4759 > 1.5f)
                {
                    _4761 = _9569;
                    break;
                }
                if (_4759 > 0.5f)
                {
                    _4761 = _9568;
                    break;
                }
                _4761 = _9567;
                break;
            } while(false);
            float2 _4784;
            if (draw_mapFlags.y < 0.0f)
            {
                _4784 = float2(_4761.x, 1.0f - _4761.y);
            }
            else
            {
                _4784 = _4761;
            }
            float4 _sampled_3 = normalMap.Sample(_normalMap_sampler, _4784);
            float3 encoded = _sampled_3.xyz;
            if (draw_probeGrid.w > 0.5f)
            {
                float3 _4895;
                do
                {
                    float3 _4904 = input_worldTangent.xyz - (normal * dot(normal, input_worldTangent.xyz));
                    float _4905 = dot(_4904, _4904);
                    if (_4905 < 9.9999999600419720025001879548654e-13f)
                    {
                        _4895 = normal;
                        break;
                    }
                    float3 _4910 = _4904 * rsqrt(_4905);
                    float _4896;
                    if (input_worldTangent.w < 0.0f)
                    {
                        _4896 = -1.0f;
                    }
                    else
                    {
                        _4896 = 1.0f;
                    }
                    float3 _4921 = (encoded * 2.0f) - 1.0f.xxx;
                    float3 _4931 = ((_4910 * (_4921.x * draw_physical.w)) + ((cross(normal, _4910) * _4896) * (_4921.y * draw_physical.w))) + (normal * _4921.z);
                    float3 _4897;
                    if (dot(_4931, _4931) > 9.9999999600419720025001879548654e-13f)
                    {
                        _4897 = normalize(_4931);
                    }
                    else
                    {
                        _4897 = normal;
                    }
                    _4895 = _4897;
                    break;
                } while(false);
                normal = _4895;
            }
            else
            {
                float3 _4798 = ddx(input_worldPosition);
                float3 _4805 = ddy(input_worldPosition);
                float3 _4802 = -_4805;
                float2 _4808 = ddx(_4761);
                float2 _4815 = ddy(_4761);
                float2 _4812 = -_4815;
                float3 _4817;
                do
                {
                    float _4823 = _4808.x;
                    float _4824 = _4812.y;
                    float _4826 = _4808.y;
                    float _4827 = _4812.x;
                    float _4829 = (_4823 * _4824) - (_4826 * _4827);
                    if (abs(_4829) < 9.999999717180685365747194737196e-10f)
                    {
                        _4817 = normal;
                        break;
                    }
                    float _4882;
                    if (_4829 > 0.0f)
                    {
                        _4882 = 1.0f;
                    }
                    else
                    {
                        if (_4829 < 0.0f)
                        {
                            _4882 = -1.0f;
                        }
                        else
                        {
                            _4882 = 0.0f;
                        }
                    }
                    float3 _4838 = ((_4798 * _4824) - (_4802 * _4826)) * _4882;
                    float3 _4841 = _4838 - (normal * dot(normal, _4838));
                    float _4842 = dot(_4841, _4841);
                    if (_4842 < 9.9999999600419720025001879548654e-13f)
                    {
                        _4817 = normal;
                        break;
                    }
                    float3 _4847 = _4841 * rsqrt(_4842);
                    float3 _4848 = cross(normal, _4847);
                    float _4818;
                    if (dot(_4848, ((_4802 * _4823) - (_4798 * _4827)) * _4882) < 0.0f)
                    {
                        _4818 = -1.0f;
                    }
                    else
                    {
                        _4818 = 1.0f;
                    }
                    float3 _4862 = (encoded * 2.0f) - 1.0f.xxx;
                    float3 _4872 = ((_4847 * (_4862.x * draw_physical.w)) + ((_4848 * _4818) * (_4862.y * draw_physical.w))) + (normal * _4862.z);
                    float3 _4819;
                    if (dot(_4872, _4872) > 9.9999999600419720025001879548654e-13f)
                    {
                        _4819 = normalize(_4872);
                    }
                    else
                    {
                        _4819 = normal;
                    }
                    _4817 = _4819;
                    break;
                } while(false);
                normal = _4817;
            }
        }
        if (draw_shadow.z == 4.0f)
        {
            entryPointParam_mesh3dFragment = float4((normal * 0.5f) + 0.5f.xxx, roughness);
            break;
        }
        float ambientOcclusion;
        if (draw_mapFlags.z != 0.0f)
        {
            float _4944 = abs(draw_mapFlags.z) - 1.0f;
            float2 _9575 = input_texcoord;
            float2 _9576 = input_texcoord1;
            float2 _9577 = input_texcoord2;
            float2 _9578 = input_texcoord3;
            float2 _4946;
            do
            {
                if (_4944 > 2.5f)
                {
                    _4946 = _9578;
                    break;
                }
                if (_4944 > 1.5f)
                {
                    _4946 = _9577;
                    break;
                }
                if (_4944 > 0.5f)
                {
                    _4946 = _9576;
                    break;
                }
                _4946 = _9575;
                break;
            } while(false);
            float2 _4969;
            if (draw_mapFlags.z < 0.0f)
            {
                _4969 = float2(_4946.x, 1.0f - _4946.y);
            }
            else
            {
                _4969 = _4946;
            }
            ambientOcclusion = lerp(1.0f, occlusionMap.Sample(_occlusionMap_sampler, _4969).x, draw_emission.w);
        }
        else
        {
            ambientOcclusion = 1.0f;
        }
        float3 mappedEmission;
        if (draw_mapFlags.w != 0.0f)
        {
            float _4984 = abs(draw_mapFlags.w) - 1.0f;
            float2 _9583 = input_texcoord;
            float2 _9584 = input_texcoord1;
            float2 _9585 = input_texcoord2;
            float2 _9586 = input_texcoord3;
            float2 _4986;
            do
            {
                if (_4984 > 2.5f)
                {
                    _4986 = _9586;
                    break;
                }
                if (_4984 > 1.5f)
                {
                    _4986 = _9585;
                    break;
                }
                if (_4984 > 0.5f)
                {
                    _4986 = _9584;
                    break;
                }
                _4986 = _9583;
                break;
            } while(false);
            float2 _5009;
            if (draw_mapFlags.w < 0.0f)
            {
                _5009 = float2(_4986.x, 1.0f - _4986.y);
            }
            else
            {
                _5009 = _4986;
            }
            mappedEmission = draw_emission.xyz * emissiveMap.Sample(_emissiveMap_sampler, _5009).xyz;
        }
        else
        {
            mappedEmission = draw_emission.xyz;
        }
        float3 albedo = (texel.xyz * draw_tint.xyz) * input_vertexColor.xyz;
        int debugView = int(draw_options.w + 0.5f);
        if (debugView != 0)
        {
            float4 _5022;
            do
            {
                if (debugView == 1)
                {
                    _5022 = float4(0.819999992847442626953125f, 0.89999997615814208984375f, 1.0f, 1.0f);
                    break;
                }
                if (debugView == 2)
                {
                    _5022 = float4(albedo * alpha, alpha);
                    break;
                }
                if (debugView == 3)
                {
                    _5022 = float4((normal * 0.5f) + 0.5f.xxx, 1.0f);
                    break;
                }
                if (debugView == 4)
                {
                    float _5053 = exp(length(input_worldPosition - draw_environment.data[2].xyz) * (-0.039999999105930328369140625f));
                    _5022 = float4(_5053, _5053, _5053, 1.0f);
                    break;
                }
                if (debugView == 5)
                {
                    _5022 = float4(0.10999999940395355224609375f, 0.04500000178813934326171875f, 0.017999999225139617919921875f, 0.10999999940395355224609375f);
                    break;
                }
                float4x4 _5114 = transpose(float4x4(draw_cascadeShadow.data[0], draw_cascadeShadow.data[1], draw_cascadeShadow.data[2], draw_cascadeShadow.data[3]));
                float4x4 _5118 = transpose(float4x4(draw_cascadeShadow.data[4], draw_cascadeShadow.data[5], draw_cascadeShadow.data[6], draw_cascadeShadow.data[7]));
                float4x4 _5122 = transpose(float4x4(draw_cascadeShadow.data[8], draw_cascadeShadow.data[9], draw_cascadeShadow.data[10], draw_cascadeShadow.data[11]));
                _5123 = false;
                int _5124;
                do
                {
                    int _5135 = int(draw_cascadeShadow.data[13].x);
                    if (_5135 < 2)
                    {
                        _5123 = true;
                        _5124 = -1;
                        break;
                    }
                    int _5125 = 0;
                    float4x4 _5126;
                    bool _5127;
                    bool _5128;
                    bool _5129;
                    bool _5130;
                    for (;;)
                    {
                        if (!(_5125 < 3))
                        {
                            break;
                        }
                        if (_5125 >= _5135)
                        {
                            break;
                        }
                        if (_5125 == 0)
                        {
                            _5126 = _5114;
                        }
                        else
                        {
                            if (_5125 == 1)
                            {
                                _5126 = _5118;
                            }
                            else
                            {
                                _5126 = _5122;
                            }
                        }
                        float4 _5163 = mul(_5126, float4(input_worldPosition, 1.0f));
                        float _5165 = _5163.w;
                        float3 _5167 = _5163.xyz / _5165.xxx;
                        if (_5165 > 0.0f)
                        {
                            _5127 = abs(_5167.x) <= 1.0f;
                        }
                        else
                        {
                            _5127 = false;
                        }
                        if (_5127)
                        {
                            _5128 = abs(_5167.y) <= 1.0f;
                        }
                        else
                        {
                            _5128 = false;
                        }
                        if (_5128)
                        {
                            _5129 = _5167.z >= 0.0f;
                        }
                        else
                        {
                            _5129 = false;
                        }
                        if (_5129)
                        {
                            _5130 = _5167.z <= 1.0f;
                        }
                        else
                        {
                            _5130 = false;
                        }
                        if (_5130)
                        {
                            _5123 = true;
                            _5124 = _5125;
                            break;
                        }
                        _5125++;
                        continue;
                    }
                    if (_5123)
                    {
                        break;
                    }
                    _5123 = true;
                    _5124 = -1;
                    break;
                } while(false);
                float3 _5023;
                if (_5124 == 0)
                {
                    _5023 = float3(1.0f, 0.25f, 0.20000000298023223876953125f);
                }
                else
                {
                    if (_5124 == 1)
                    {
                        _5023 = float3(0.25f, 1.0f, 0.300000011920928955078125f);
                    }
                    else
                    {
                        if (_5124 == 2)
                        {
                            _5023 = float3(0.300000011920928955078125f, 0.449999988079071044921875f, 1.0f);
                        }
                        else
                        {
                            _5023 = 0.5f.xxx;
                        }
                    }
                }
                _5022 = float4(_5023 * ((dot(albedo, float3(0.2989999949932098388671875f, 0.58700001239776611328125f, 0.114000000059604644775390625f)) * 0.5f) + 0.5f), 1.0f);
                break;
            } while(false);
            entryPointParam_mesh3dFragment = _5022;
            break;
        }
        float3 toEye = draw_environment.data[2].xyz - input_worldPosition;
        float3 eye = toEye * rsqrt(max(dot(toEye, toEye), 9.9999999747524270787835121154785e-07f));
        float3 light = draw_environment.data[0].xyz;
        float3 _5211 = normal * normal;
        float3 _5208;
        if (normal.x >= 0.0f)
        {
            _5208 = draw_diffuseProbe.data[0].xyz;
        }
        else
        {
            _5208 = draw_diffuseProbe.data[1].xyz;
        }
        float3 _5218 = _5208;
        if (normal.y >= 0.0f)
        {
            _5208 = draw_diffuseProbe.data[2].xyz;
        }
        else
        {
            _5208 = draw_diffuseProbe.data[3].xyz;
        }
        float3 _5226 = _5208;
        if (normal.z >= 0.0f)
        {
            _5208 = draw_diffuseProbe.data[4].xyz;
        }
        else
        {
            _5208 = draw_diffuseProbe.data[5].xyz;
        }
        float3 probe;
        if (draw_lightmap.x != 0.0f)
        {
            float2 _9591 = input_texcoord;
            float2 _9592 = input_texcoord1;
            float2 _9593 = input_texcoord2;
            float2 _9594 = input_texcoord3;
            float _6312 = abs(draw_lightmap.x) - 1.0f;
            float2 _6314;
            do
            {
                if (_6312 > 2.5f)
                {
                    _6314 = _9594;
                    break;
                }
                if (_6312 > 1.5f)
                {
                    _6314 = _9593;
                    break;
                }
                if (_6312 > 0.5f)
                {
                    _6314 = _9592;
                    break;
                }
                _6314 = _9591;
                break;
            } while(false);
            float2 _6298 = (_6314 * draw_lightmapRect.xy) + draw_lightmapRect.zw;
            float2 _6337;
            if (draw_lightmap.x < 0.0f)
            {
                _6337 = float2(_6298.x, 1.0f - _6298.y);
            }
            else
            {
                _6337 = _6298;
            }
            light = lightmapImage.Sample(_lightmapImage_sampler, _6337).xyz * draw_lightmap.y;
            probe = 0.0f.xxx;
        }
        else
        {
            if (draw_probeBoundsMin.w > 0.5f)
            {
                int _5268 = max(int(draw_probeGrid.x + 0.5f), 1);
                int _5272 = max(int(draw_probeGrid.y + 0.5f), 1);
                int _5281 = max(int(draw_probeBoundsMax.w + 0.5f), 1) - 1;
                int _5283 = _5268 - 1;
                int _5285 = _5272 - 1;
                float3 _5288 = clamp((input_worldPosition - draw_probeBoundsMin.xyz) / max(draw_probeBoundsMax.xyz - draw_probeBoundsMin.xyz, 9.9999997473787516355514526367188e-06f.xxx), 0.0f.xxx, 1.0f.xxx) * float3(float(_5281), float(_5283), float(_5285));
                int _5292 = clamp(int(floor(_5288.x)), 0, _5281);
                int _5296 = clamp(int(floor(_5288.y)), 0, _5283);
                int _5300 = clamp(int(floor(_5288.z)), 0, _5285);
                int _5302 = min((_5292 + 1), _5281);
                int _5304 = min((_5296 + 1), _5283);
                int _5306 = min((_5300 + 1), _5285);
                float3 _5311 = _5288 - float3(float(_5292), float(_5296), float(_5300));
                int _5337 = (_5300 * _5268) + _5296;
                int _5333;
                if (draw_probeGrid.z > 0.5f)
                {
                    _5333 = ((_5268 * _5272) - 1) - _5337;
                }
                else
                {
                    _5333 = _5337;
                }
                int _5345 = _5292 * 7;
                float4 _5350 = probeVolumeImage.Load(int3(int2(_5345, _5333), 0));
                float4 _5357 = probeVolumeImage.Load(int3(int2(_5345 + 1, _5333), 0));
                float4 _5364 = probeVolumeImage.Load(int3(int2(_5345 + 2, _5333), 0));
                float4 _5371 = probeVolumeImage.Load(int3(int2(_5345 + 3, _5333), 0));
                float4 _5378 = probeVolumeImage.Load(int3(int2(_5345 + 4, _5333), 0));
                float4 _5385 = probeVolumeImage.Load(int3(int2(_5345 + 5, _5333), 0));
                float _5421 = 1.09254801273345947265625f * normal.x;
                float3 _5451 = max(((((((((_5350.xyz * 0.2820949852466583251953125f) + (float3(_5350.w, _5357.xy) * (0.48860299587249755859375f * normal.y))) + (float3(_5357.zw, _5364.x) * (0.48860299587249755859375f * normal.z))) + (_5364.yzw * (0.48860299587249755859375f * normal.x))) + (_5371.xyz * (_5421 * normal.y))) + (float3(_5371.w, _5378.xy) * ((1.09254801273345947265625f * normal.y) * normal.z))) + (float3(_5378.zw, _5385.x) * (0.3153919875621795654296875f * (((3.0f * normal.z) * normal.z) - 1.0f)))) + (_5385.yzw * (_5421 * normal.z))) + (probeVolumeImage.Load(int3(int2(_5345 + 6, _5333), 0)).xyz * (0.546274006366729736328125f * ((normal.x * normal.x) - (normal.y * normal.y)))), 0.0f.xxx);
                int _5456 = (_5300 * _5268) + _5296;
                int _5452;
                if (draw_probeGrid.z > 0.5f)
                {
                    _5452 = ((_5268 * _5272) - 1) - _5456;
                }
                else
                {
                    _5452 = _5456;
                }
                int _5464 = _5302 * 7;
                float4 _5469 = probeVolumeImage.Load(int3(int2(_5464, _5452), 0));
                float4 _5476 = probeVolumeImage.Load(int3(int2(_5464 + 1, _5452), 0));
                float4 _5483 = probeVolumeImage.Load(int3(int2(_5464 + 2, _5452), 0));
                float4 _5490 = probeVolumeImage.Load(int3(int2(_5464 + 3, _5452), 0));
                float4 _5497 = probeVolumeImage.Load(int3(int2(_5464 + 4, _5452), 0));
                float4 _5504 = probeVolumeImage.Load(int3(int2(_5464 + 5, _5452), 0));
                float _5540 = 1.09254801273345947265625f * normal.x;
                float3 _5570 = max(((((((((_5469.xyz * 0.2820949852466583251953125f) + (float3(_5469.w, _5476.xy) * (0.48860299587249755859375f * normal.y))) + (float3(_5476.zw, _5483.x) * (0.48860299587249755859375f * normal.z))) + (_5483.yzw * (0.48860299587249755859375f * normal.x))) + (_5490.xyz * (_5540 * normal.y))) + (float3(_5490.w, _5497.xy) * ((1.09254801273345947265625f * normal.y) * normal.z))) + (float3(_5497.zw, _5504.x) * (0.3153919875621795654296875f * (((3.0f * normal.z) * normal.z) - 1.0f)))) + (_5504.yzw * (_5540 * normal.z))) + (probeVolumeImage.Load(int3(int2(_5464 + 6, _5452), 0)).xyz * (0.546274006366729736328125f * ((normal.x * normal.x) - (normal.y * normal.y)))), 0.0f.xxx);
                int _5575 = (_5300 * _5268) + _5304;
                int _5571;
                if (draw_probeGrid.z > 0.5f)
                {
                    _5571 = ((_5268 * _5272) - 1) - _5575;
                }
                else
                {
                    _5571 = _5575;
                }
                int _5583 = _5292 * 7;
                float4 _5588 = probeVolumeImage.Load(int3(int2(_5583, _5571), 0));
                float4 _5595 = probeVolumeImage.Load(int3(int2(_5583 + 1, _5571), 0));
                float4 _5602 = probeVolumeImage.Load(int3(int2(_5583 + 2, _5571), 0));
                float4 _5609 = probeVolumeImage.Load(int3(int2(_5583 + 3, _5571), 0));
                float4 _5616 = probeVolumeImage.Load(int3(int2(_5583 + 4, _5571), 0));
                float4 _5623 = probeVolumeImage.Load(int3(int2(_5583 + 5, _5571), 0));
                float _5659 = 1.09254801273345947265625f * normal.x;
                float3 _5689 = max(((((((((_5588.xyz * 0.2820949852466583251953125f) + (float3(_5588.w, _5595.xy) * (0.48860299587249755859375f * normal.y))) + (float3(_5595.zw, _5602.x) * (0.48860299587249755859375f * normal.z))) + (_5602.yzw * (0.48860299587249755859375f * normal.x))) + (_5609.xyz * (_5659 * normal.y))) + (float3(_5609.w, _5616.xy) * ((1.09254801273345947265625f * normal.y) * normal.z))) + (float3(_5616.zw, _5623.x) * (0.3153919875621795654296875f * (((3.0f * normal.z) * normal.z) - 1.0f)))) + (_5623.yzw * (_5659 * normal.z))) + (probeVolumeImage.Load(int3(int2(_5583 + 6, _5571), 0)).xyz * (0.546274006366729736328125f * ((normal.x * normal.x) - (normal.y * normal.y)))), 0.0f.xxx);
                int _5694 = (_5300 * _5268) + _5304;
                int _5690;
                if (draw_probeGrid.z > 0.5f)
                {
                    _5690 = ((_5268 * _5272) - 1) - _5694;
                }
                else
                {
                    _5690 = _5694;
                }
                int _5702 = _5302 * 7;
                float4 _5707 = probeVolumeImage.Load(int3(int2(_5702, _5690), 0));
                float4 _5714 = probeVolumeImage.Load(int3(int2(_5702 + 1, _5690), 0));
                float4 _5721 = probeVolumeImage.Load(int3(int2(_5702 + 2, _5690), 0));
                float4 _5728 = probeVolumeImage.Load(int3(int2(_5702 + 3, _5690), 0));
                float4 _5735 = probeVolumeImage.Load(int3(int2(_5702 + 4, _5690), 0));
                float4 _5742 = probeVolumeImage.Load(int3(int2(_5702 + 5, _5690), 0));
                float _5778 = 1.09254801273345947265625f * normal.x;
                float3 _5808 = max(((((((((_5707.xyz * 0.2820949852466583251953125f) + (float3(_5707.w, _5714.xy) * (0.48860299587249755859375f * normal.y))) + (float3(_5714.zw, _5721.x) * (0.48860299587249755859375f * normal.z))) + (_5721.yzw * (0.48860299587249755859375f * normal.x))) + (_5728.xyz * (_5778 * normal.y))) + (float3(_5728.w, _5735.xy) * ((1.09254801273345947265625f * normal.y) * normal.z))) + (float3(_5735.zw, _5742.x) * (0.3153919875621795654296875f * (((3.0f * normal.z) * normal.z) - 1.0f)))) + (_5742.yzw * (_5778 * normal.z))) + (probeVolumeImage.Load(int3(int2(_5702 + 6, _5690), 0)).xyz * (0.546274006366729736328125f * ((normal.x * normal.x) - (normal.y * normal.y)))), 0.0f.xxx);
                int _5813 = (_5306 * _5268) + _5296;
                int _5809;
                if (draw_probeGrid.z > 0.5f)
                {
                    _5809 = ((_5268 * _5272) - 1) - _5813;
                }
                else
                {
                    _5809 = _5813;
                }
                int _5821 = _5292 * 7;
                float4 _5826 = probeVolumeImage.Load(int3(int2(_5821, _5809), 0));
                float4 _5833 = probeVolumeImage.Load(int3(int2(_5821 + 1, _5809), 0));
                float4 _5840 = probeVolumeImage.Load(int3(int2(_5821 + 2, _5809), 0));
                float4 _5847 = probeVolumeImage.Load(int3(int2(_5821 + 3, _5809), 0));
                float4 _5854 = probeVolumeImage.Load(int3(int2(_5821 + 4, _5809), 0));
                float4 _5861 = probeVolumeImage.Load(int3(int2(_5821 + 5, _5809), 0));
                float _5897 = 1.09254801273345947265625f * normal.x;
                float3 _5927 = max(((((((((_5826.xyz * 0.2820949852466583251953125f) + (float3(_5826.w, _5833.xy) * (0.48860299587249755859375f * normal.y))) + (float3(_5833.zw, _5840.x) * (0.48860299587249755859375f * normal.z))) + (_5840.yzw * (0.48860299587249755859375f * normal.x))) + (_5847.xyz * (_5897 * normal.y))) + (float3(_5847.w, _5854.xy) * ((1.09254801273345947265625f * normal.y) * normal.z))) + (float3(_5854.zw, _5861.x) * (0.3153919875621795654296875f * (((3.0f * normal.z) * normal.z) - 1.0f)))) + (_5861.yzw * (_5897 * normal.z))) + (probeVolumeImage.Load(int3(int2(_5821 + 6, _5809), 0)).xyz * (0.546274006366729736328125f * ((normal.x * normal.x) - (normal.y * normal.y)))), 0.0f.xxx);
                int _5932 = (_5306 * _5268) + _5296;
                int _5928;
                if (draw_probeGrid.z > 0.5f)
                {
                    _5928 = ((_5268 * _5272) - 1) - _5932;
                }
                else
                {
                    _5928 = _5932;
                }
                int _5940 = _5302 * 7;
                float4 _5945 = probeVolumeImage.Load(int3(int2(_5940, _5928), 0));
                float4 _5952 = probeVolumeImage.Load(int3(int2(_5940 + 1, _5928), 0));
                float4 _5959 = probeVolumeImage.Load(int3(int2(_5940 + 2, _5928), 0));
                float4 _5966 = probeVolumeImage.Load(int3(int2(_5940 + 3, _5928), 0));
                float4 _5973 = probeVolumeImage.Load(int3(int2(_5940 + 4, _5928), 0));
                float4 _5980 = probeVolumeImage.Load(int3(int2(_5940 + 5, _5928), 0));
                float _6016 = 1.09254801273345947265625f * normal.x;
                float3 _6046 = max(((((((((_5945.xyz * 0.2820949852466583251953125f) + (float3(_5945.w, _5952.xy) * (0.48860299587249755859375f * normal.y))) + (float3(_5952.zw, _5959.x) * (0.48860299587249755859375f * normal.z))) + (_5959.yzw * (0.48860299587249755859375f * normal.x))) + (_5966.xyz * (_6016 * normal.y))) + (float3(_5966.w, _5973.xy) * ((1.09254801273345947265625f * normal.y) * normal.z))) + (float3(_5973.zw, _5980.x) * (0.3153919875621795654296875f * (((3.0f * normal.z) * normal.z) - 1.0f)))) + (_5980.yzw * (_6016 * normal.z))) + (probeVolumeImage.Load(int3(int2(_5940 + 6, _5928), 0)).xyz * (0.546274006366729736328125f * ((normal.x * normal.x) - (normal.y * normal.y)))), 0.0f.xxx);
                int _6051 = (_5306 * _5268) + _5304;
                int _6047;
                if (draw_probeGrid.z > 0.5f)
                {
                    _6047 = ((_5268 * _5272) - 1) - _6051;
                }
                else
                {
                    _6047 = _6051;
                }
                int _6059 = _5292 * 7;
                float4 _6064 = probeVolumeImage.Load(int3(int2(_6059, _6047), 0));
                float4 _6071 = probeVolumeImage.Load(int3(int2(_6059 + 1, _6047), 0));
                float4 _6078 = probeVolumeImage.Load(int3(int2(_6059 + 2, _6047), 0));
                float4 _6085 = probeVolumeImage.Load(int3(int2(_6059 + 3, _6047), 0));
                float4 _6092 = probeVolumeImage.Load(int3(int2(_6059 + 4, _6047), 0));
                float4 _6099 = probeVolumeImage.Load(int3(int2(_6059 + 5, _6047), 0));
                float _6135 = 1.09254801273345947265625f * normal.x;
                float3 _6165 = max(((((((((_6064.xyz * 0.2820949852466583251953125f) + (float3(_6064.w, _6071.xy) * (0.48860299587249755859375f * normal.y))) + (float3(_6071.zw, _6078.x) * (0.48860299587249755859375f * normal.z))) + (_6078.yzw * (0.48860299587249755859375f * normal.x))) + (_6085.xyz * (_6135 * normal.y))) + (float3(_6085.w, _6092.xy) * ((1.09254801273345947265625f * normal.y) * normal.z))) + (float3(_6092.zw, _6099.x) * (0.3153919875621795654296875f * (((3.0f * normal.z) * normal.z) - 1.0f)))) + (_6099.yzw * (_6135 * normal.z))) + (probeVolumeImage.Load(int3(int2(_6059 + 6, _6047), 0)).xyz * (0.546274006366729736328125f * ((normal.x * normal.x) - (normal.y * normal.y)))), 0.0f.xxx);
                int _6170 = (_5306 * _5268) + _5304;
                int _6166;
                if (draw_probeGrid.z > 0.5f)
                {
                    _6166 = ((_5268 * _5272) - 1) - _6170;
                }
                else
                {
                    _6166 = _6170;
                }
                int _6178 = _5302 * 7;
                float4 _6183 = probeVolumeImage.Load(int3(int2(_6178, _6166), 0));
                float4 _6190 = probeVolumeImage.Load(int3(int2(_6178 + 1, _6166), 0));
                float4 _6197 = probeVolumeImage.Load(int3(int2(_6178 + 2, _6166), 0));
                float4 _6204 = probeVolumeImage.Load(int3(int2(_6178 + 3, _6166), 0));
                float4 _6211 = probeVolumeImage.Load(int3(int2(_6178 + 4, _6166), 0));
                float4 _6218 = probeVolumeImage.Load(int3(int2(_6178 + 5, _6166), 0));
                float _6254 = 1.09254801273345947265625f * normal.x;
                float3 _6284 = max(((((((((_6183.xyz * 0.2820949852466583251953125f) + (float3(_6183.w, _6190.xy) * (0.48860299587249755859375f * normal.y))) + (float3(_6190.zw, _6197.x) * (0.48860299587249755859375f * normal.z))) + (_6197.yzw * (0.48860299587249755859375f * normal.x))) + (_6204.xyz * (_6254 * normal.y))) + (float3(_6204.w, _6211.xy) * ((1.09254801273345947265625f * normal.y) * normal.z))) + (float3(_6211.zw, _6218.x) * (0.3153919875621795654296875f * (((3.0f * normal.z) * normal.z) - 1.0f)))) + (_6218.yzw * (_6254 * normal.z))) + (probeVolumeImage.Load(int3(int2(_6178 + 6, _6166), 0)).xyz * (0.546274006366729736328125f * ((normal.x * normal.x) - (normal.y * normal.y)))), 0.0f.xxx);
                float3 _5321 = _5311.x.xxx;
                float3 _5327 = _5311.y.xxx;
                probe = lerp(lerp(lerp(_5451, _5570, _5321), lerp(_5689, _5808, _5321), _5327), lerp(lerp(_5927, _6046, _5321), lerp(_6165, _6284, _5321), _5327), _5311.z.xxx);
            }
            else
            {
                probe = ((_5218 * _5211.x) + (_5226 * _5211.y)) + (_5208 * _5211.z);
            }
        }
        float3 reflected = (((light + probe) * albedo) * (1.0f - metallic)) * ambientOcclusion;
        if (draw_physical.x > 0.0f)
        {
            if (draw_reflectionOrigin.w > 0.0f)
            {
                float _6507;
                do
                {
                    float3 _6513 = min(input_worldPosition - draw_reflectionBoundsMin.xyz, draw_reflectionBoundsMax.xyz - input_worldPosition);
                    float _6518 = min(min(_6513.x, _6513.y), _6513.z);
                    if (_6518 <= 0.0f)
                    {
                        _6507 = 0.0f;
                        break;
                    }
                    if (draw_reflectionBoundsMax.w <= 9.9999997473787516355514526367188e-06f)
                    {
                        _6507 = 1.0f;
                        break;
                    }
                    _6507 = clamp(_6518 / draw_reflectionBoundsMax.w, 0.0f, 1.0f);
                    break;
                } while(false);
                if (_6507 > 0.0f)
                {
                    uint _6535_dummy_parameter;
                    uint2 _6535 = spvTextureSize(reflectionProbeImage, uint(0), _6535_dummy_parameter);
                    float2 _6542 = float2(float(_6535.x), float(_6535.y));
                    float3 _6543;
                    if (dot(eye, eye) > 0.0f)
                    {
                        _6543 = normalize(reflect(-eye, normal));
                    }
                    else
                    {
                        _6543 = normal;
                    }
                    float3 _6544;
                    if (draw_reflectionBoundsMin.w > 0.5f)
                    {
                        float3 _6624;
                        do
                        {
                            float _6625;
                            if (abs(_6543.x) < 9.9999999747524270787835121154785e-07f)
                            {
                                if (_6543.x < 0.0f)
                                {
                                    _6625 = -9.9999999747524270787835121154785e-07f;
                                }
                                else
                                {
                                    _6625 = 9.9999999747524270787835121154785e-07f;
                                }
                            }
                            else
                            {
                                _6625 = _6543.x;
                            }
                            float _6626;
                            if (abs(_6543.y) < 9.9999999747524270787835121154785e-07f)
                            {
                                if (_6543.y < 0.0f)
                                {
                                    _6626 = -9.9999999747524270787835121154785e-07f;
                                }
                                else
                                {
                                    _6626 = 9.9999999747524270787835121154785e-07f;
                                }
                            }
                            else
                            {
                                _6626 = _6543.y;
                            }
                            float _6627;
                            if (abs(_6543.z) < 9.9999999747524270787835121154785e-07f)
                            {
                                if (_6543.z < 0.0f)
                                {
                                    _6627 = -9.9999999747524270787835121154785e-07f;
                                }
                                else
                                {
                                    _6627 = 9.9999999747524270787835121154785e-07f;
                                }
                            }
                            else
                            {
                                _6627 = _6543.z;
                            }
                            float3 _6665 = float3(_6625, _6626, _6627);
                            float3 _6670 = max((draw_reflectionBoundsMin.xyz - input_worldPosition) / _6665, (draw_reflectionBoundsMax.xyz - input_worldPosition) / _6665);
                            float _6675 = min(min(_6670.x, _6670.y), _6670.z);
                            if (_6675 <= 0.0f)
                            {
                                _6624 = _6543;
                                break;
                            }
                            float3 _6681 = (input_worldPosition + (_6543 * _6675)) - draw_reflectionOrigin.xyz;
                            float3 _6628;
                            if (dot(_6681, _6681) > 1.0000000133514319600180897396058e-10f)
                            {
                                _6628 = normalize(_6681);
                            }
                            else
                            {
                                _6628 = _6543;
                            }
                            _6624 = _6628;
                            break;
                        } while(false);
                        _6544 = _6624;
                    }
                    else
                    {
                        _6544 = _6543;
                    }
                    float3 _6545;
                    if (abs(_6544.y) < 0.89999997615814208984375f)
                    {
                        _6545 = float3(0.0f, 1.0f, 0.0f);
                    }
                    else
                    {
                        _6545 = float3(1.0f, 0.0f, 0.0f);
                    }
                    float3 _6577 = normalize(cross(_6545, _6544));
                    float _6580 = roughness * roughness;
                    float2 _6691;
                    if (draw_clusterParams.z > 0.5f)
                    {
                        float3 _6725 = abs(_6544);
                        float _6726 = _6725.x;
                        float _6727 = _6725.y;
                        bool _6719;
                        if (_6726 >= _6727)
                        {
                            _6719 = _6726 >= _6725.z;
                        }
                        else
                        {
                            _6719 = false;
                        }
                        int _6720;
                        float _6721;
                        float2 _6722;
                        if (_6719)
                        {
                            bool _6778 = _6544.x >= 0.0f;
                            if (_6778)
                            {
                                _6720 = 0;
                            }
                            else
                            {
                                _6720 = 1;
                            }
                            if (_6778)
                            {
                                _6721 = -_6544.z;
                            }
                            else
                            {
                                _6721 = _6544.z;
                            }
                            _6722 = float2(_6721, -_6544.y) / max(_6726, 9.9999999747524270787835121154785e-07f).xx;
                        }
                        else
                        {
                            float _6736 = _6725.z;
                            if (_6727 >= _6736)
                            {
                                bool _6759 = _6544.y >= 0.0f;
                                if (_6759)
                                {
                                    _6720 = 2;
                                }
                                else
                                {
                                    _6720 = 3;
                                }
                                if (_6759)
                                {
                                    _6721 = _6544.z;
                                }
                                else
                                {
                                    _6721 = -_6544.z;
                                }
                                _6722 = float2(_6544.x, _6721) / max(_6727, 9.9999999747524270787835121154785e-07f).xx;
                            }
                            else
                            {
                                bool _6740 = _6544.z >= 0.0f;
                                if (_6740)
                                {
                                    _6720 = 4;
                                }
                                else
                                {
                                    _6720 = 5;
                                }
                                if (_6740)
                                {
                                    _6721 = _6544.x;
                                }
                                else
                                {
                                    _6721 = -_6544.x;
                                }
                                _6722 = float2(_6721, -_6544.y) / max(_6736, 9.9999999747524270787835121154785e-07f).xx;
                            }
                        }
                        float2 _6798 = 0.5f.xx / max(_6542 * float2(0.3333333432674407958984375f, 0.5f), 1.0f.xx);
                        float2 _6814 = (clamp((_6722 * 0.5f) + 0.5f.xx, _6798, 1.0f.xx - _6798) + float2(float(_6720 - 3 * (_6720 / 3)), float(_6720 / 3))) * float2(0.3333333432674407958984375f, 0.5f);
                        float _6816 = _6814.y;
                        _6691 = float2(_6814.x, lerp(_6816, 1.0f - _6816, draw_clusterDepthParams.w));
                    }
                    else
                    {
                        float _6715 = acos(clamp(_6544.y, -1.0f, 1.0f)) * 0.3183098733425140380859375f;
                        _6691 = float2(frac(atan2(_6544.z, _6544.x) * 0.15915493667125701904296875f), lerp(_6715, 1.0f - _6715, draw_clusterDepthParams.w));
                    }
                    float3 _6583 = _6577 * _6580;
                    float3 _6586 = normalize(_6544 + _6583);
                    float2 _6820;
                    if (draw_clusterParams.z > 0.5f)
                    {
                        float3 _6854 = abs(_6586);
                        float _6855 = _6854.x;
                        float _6856 = _6854.y;
                        bool _6848;
                        if (_6855 >= _6856)
                        {
                            _6848 = _6855 >= _6854.z;
                        }
                        else
                        {
                            _6848 = false;
                        }
                        int _6849;
                        float _6850;
                        float2 _6851;
                        if (_6848)
                        {
                            bool _6907 = _6586.x >= 0.0f;
                            if (_6907)
                            {
                                _6849 = 0;
                            }
                            else
                            {
                                _6849 = 1;
                            }
                            if (_6907)
                            {
                                _6850 = -_6586.z;
                            }
                            else
                            {
                                _6850 = _6586.z;
                            }
                            _6851 = float2(_6850, -_6586.y) / max(_6855, 9.9999999747524270787835121154785e-07f).xx;
                        }
                        else
                        {
                            float _6865 = _6854.z;
                            if (_6856 >= _6865)
                            {
                                bool _6888 = _6586.y >= 0.0f;
                                if (_6888)
                                {
                                    _6849 = 2;
                                }
                                else
                                {
                                    _6849 = 3;
                                }
                                if (_6888)
                                {
                                    _6850 = _6586.z;
                                }
                                else
                                {
                                    _6850 = -_6586.z;
                                }
                                _6851 = float2(_6586.x, _6850) / max(_6856, 9.9999999747524270787835121154785e-07f).xx;
                            }
                            else
                            {
                                bool _6869 = _6586.z >= 0.0f;
                                if (_6869)
                                {
                                    _6849 = 4;
                                }
                                else
                                {
                                    _6849 = 5;
                                }
                                if (_6869)
                                {
                                    _6850 = _6586.x;
                                }
                                else
                                {
                                    _6850 = -_6586.x;
                                }
                                _6851 = float2(_6850, -_6586.y) / max(_6865, 9.9999999747524270787835121154785e-07f).xx;
                            }
                        }
                        float2 _6927 = 0.5f.xx / max(_6542 * float2(0.3333333432674407958984375f, 0.5f), 1.0f.xx);
                        float2 _6943 = (clamp((_6851 * 0.5f) + 0.5f.xx, _6927, 1.0f.xx - _6927) + float2(float(_6849 - 3 * (_6849 / 3)), float(_6849 / 3))) * float2(0.3333333432674407958984375f, 0.5f);
                        float _6945 = _6943.y;
                        _6820 = float2(_6943.x, lerp(_6945, 1.0f - _6945, draw_clusterDepthParams.w));
                    }
                    else
                    {
                        float _6844 = acos(clamp(_6586.y, -1.0f, 1.0f)) * 0.3183098733425140380859375f;
                        _6820 = float2(frac(atan2(_6586.z, _6586.x) * 0.15915493667125701904296875f), lerp(_6844, 1.0f - _6844, draw_clusterDepthParams.w));
                    }
                    float3 _6590 = normalize(_6544 - _6583);
                    float2 _6949;
                    if (draw_clusterParams.z > 0.5f)
                    {
                        float3 _6983 = abs(_6590);
                        float _6984 = _6983.x;
                        float _6985 = _6983.y;
                        bool _6977;
                        if (_6984 >= _6985)
                        {
                            _6977 = _6984 >= _6983.z;
                        }
                        else
                        {
                            _6977 = false;
                        }
                        int _6978;
                        float _6979;
                        float2 _6980;
                        if (_6977)
                        {
                            bool _7036 = _6590.x >= 0.0f;
                            if (_7036)
                            {
                                _6978 = 0;
                            }
                            else
                            {
                                _6978 = 1;
                            }
                            if (_7036)
                            {
                                _6979 = -_6590.z;
                            }
                            else
                            {
                                _6979 = _6590.z;
                            }
                            _6980 = float2(_6979, -_6590.y) / max(_6984, 9.9999999747524270787835121154785e-07f).xx;
                        }
                        else
                        {
                            float _6994 = _6983.z;
                            if (_6985 >= _6994)
                            {
                                bool _7017 = _6590.y >= 0.0f;
                                if (_7017)
                                {
                                    _6978 = 2;
                                }
                                else
                                {
                                    _6978 = 3;
                                }
                                if (_7017)
                                {
                                    _6979 = _6590.z;
                                }
                                else
                                {
                                    _6979 = -_6590.z;
                                }
                                _6980 = float2(_6590.x, _6979) / max(_6985, 9.9999999747524270787835121154785e-07f).xx;
                            }
                            else
                            {
                                bool _6998 = _6590.z >= 0.0f;
                                if (_6998)
                                {
                                    _6978 = 4;
                                }
                                else
                                {
                                    _6978 = 5;
                                }
                                if (_6998)
                                {
                                    _6979 = _6590.x;
                                }
                                else
                                {
                                    _6979 = -_6590.x;
                                }
                                _6980 = float2(_6979, -_6590.y) / max(_6994, 9.9999999747524270787835121154785e-07f).xx;
                            }
                        }
                        float2 _7056 = 0.5f.xx / max(_6542 * float2(0.3333333432674407958984375f, 0.5f), 1.0f.xx);
                        float2 _7072 = (clamp((_6980 * 0.5f) + 0.5f.xx, _7056, 1.0f.xx - _7056) + float2(float(_6978 - 3 * (_6978 / 3)), float(_6978 / 3))) * float2(0.3333333432674407958984375f, 0.5f);
                        float _7074 = _7072.y;
                        _6949 = float2(_7072.x, lerp(_7074, 1.0f - _7074, draw_clusterDepthParams.w));
                    }
                    else
                    {
                        float _6973 = acos(clamp(_6590.y, -1.0f, 1.0f)) * 0.3183098733425140380859375f;
                        _6949 = float2(frac(atan2(_6590.z, _6590.x) * 0.15915493667125701904296875f), lerp(_6973, 1.0f - _6973, draw_clusterDepthParams.w));
                    }
                    float3 _6593 = cross(_6544, _6577) * _6580;
                    float3 _6596 = normalize(_6544 + _6593);
                    float2 _7078;
                    if (draw_clusterParams.z > 0.5f)
                    {
                        float3 _7112 = abs(_6596);
                        float _7113 = _7112.x;
                        float _7114 = _7112.y;
                        bool _7106;
                        if (_7113 >= _7114)
                        {
                            _7106 = _7113 >= _7112.z;
                        }
                        else
                        {
                            _7106 = false;
                        }
                        int _7107;
                        float _7108;
                        float2 _7109;
                        if (_7106)
                        {
                            bool _7165 = _6596.x >= 0.0f;
                            if (_7165)
                            {
                                _7107 = 0;
                            }
                            else
                            {
                                _7107 = 1;
                            }
                            if (_7165)
                            {
                                _7108 = -_6596.z;
                            }
                            else
                            {
                                _7108 = _6596.z;
                            }
                            _7109 = float2(_7108, -_6596.y) / max(_7113, 9.9999999747524270787835121154785e-07f).xx;
                        }
                        else
                        {
                            float _7123 = _7112.z;
                            if (_7114 >= _7123)
                            {
                                bool _7146 = _6596.y >= 0.0f;
                                if (_7146)
                                {
                                    _7107 = 2;
                                }
                                else
                                {
                                    _7107 = 3;
                                }
                                if (_7146)
                                {
                                    _7108 = _6596.z;
                                }
                                else
                                {
                                    _7108 = -_6596.z;
                                }
                                _7109 = float2(_6596.x, _7108) / max(_7114, 9.9999999747524270787835121154785e-07f).xx;
                            }
                            else
                            {
                                bool _7127 = _6596.z >= 0.0f;
                                if (_7127)
                                {
                                    _7107 = 4;
                                }
                                else
                                {
                                    _7107 = 5;
                                }
                                if (_7127)
                                {
                                    _7108 = _6596.x;
                                }
                                else
                                {
                                    _7108 = -_6596.x;
                                }
                                _7109 = float2(_7108, -_6596.y) / max(_7123, 9.9999999747524270787835121154785e-07f).xx;
                            }
                        }
                        float2 _7185 = 0.5f.xx / max(_6542 * float2(0.3333333432674407958984375f, 0.5f), 1.0f.xx);
                        float2 _7201 = (clamp((_7109 * 0.5f) + 0.5f.xx, _7185, 1.0f.xx - _7185) + float2(float(_7107 - 3 * (_7107 / 3)), float(_7107 / 3))) * float2(0.3333333432674407958984375f, 0.5f);
                        float _7203 = _7201.y;
                        _7078 = float2(_7201.x, lerp(_7203, 1.0f - _7203, draw_clusterDepthParams.w));
                    }
                    else
                    {
                        float _7102 = acos(clamp(_6596.y, -1.0f, 1.0f)) * 0.3183098733425140380859375f;
                        _7078 = float2(frac(atan2(_6596.z, _6596.x) * 0.15915493667125701904296875f), lerp(_7102, 1.0f - _7102, draw_clusterDepthParams.w));
                    }
                    float3 _6601 = normalize(_6544 - _6593);
                    float2 _7207;
                    if (draw_clusterParams.z > 0.5f)
                    {
                        float3 _7241 = abs(_6601);
                        float _7242 = _7241.x;
                        float _7243 = _7241.y;
                        bool _7235;
                        if (_7242 >= _7243)
                        {
                            _7235 = _7242 >= _7241.z;
                        }
                        else
                        {
                            _7235 = false;
                        }
                        int _7236;
                        float _7237;
                        float2 _7238;
                        if (_7235)
                        {
                            bool _7294 = _6601.x >= 0.0f;
                            if (_7294)
                            {
                                _7236 = 0;
                            }
                            else
                            {
                                _7236 = 1;
                            }
                            if (_7294)
                            {
                                _7237 = -_6601.z;
                            }
                            else
                            {
                                _7237 = _6601.z;
                            }
                            _7238 = float2(_7237, -_6601.y) / max(_7242, 9.9999999747524270787835121154785e-07f).xx;
                        }
                        else
                        {
                            float _7252 = _7241.z;
                            if (_7243 >= _7252)
                            {
                                bool _7275 = _6601.y >= 0.0f;
                                if (_7275)
                                {
                                    _7236 = 2;
                                }
                                else
                                {
                                    _7236 = 3;
                                }
                                if (_7275)
                                {
                                    _7237 = _6601.z;
                                }
                                else
                                {
                                    _7237 = -_6601.z;
                                }
                                _7238 = float2(_6601.x, _7237) / max(_7243, 9.9999999747524270787835121154785e-07f).xx;
                            }
                            else
                            {
                                bool _7256 = _6601.z >= 0.0f;
                                if (_7256)
                                {
                                    _7236 = 4;
                                }
                                else
                                {
                                    _7236 = 5;
                                }
                                if (_7256)
                                {
                                    _7237 = _6601.x;
                                }
                                else
                                {
                                    _7237 = -_6601.x;
                                }
                                _7238 = float2(_7237, -_6601.y) / max(_7252, 9.9999999747524270787835121154785e-07f).xx;
                            }
                        }
                        float2 _7314 = 0.5f.xx / max(_6542 * float2(0.3333333432674407958984375f, 0.5f), 1.0f.xx);
                        float2 _7330 = (clamp((_7238 * 0.5f) + 0.5f.xx, _7314, 1.0f.xx - _7314) + float2(float(_7236 - 3 * (_7236 / 3)), float(_7236 / 3))) * float2(0.3333333432674407958984375f, 0.5f);
                        float _7332 = _7330.y;
                        _7207 = float2(_7330.x, lerp(_7332, 1.0f - _7332, draw_clusterDepthParams.w));
                    }
                    else
                    {
                        float _7231 = acos(clamp(_6601.y, -1.0f, 1.0f)) * 0.3183098733425140380859375f;
                        _7207 = float2(frac(atan2(_6601.z, _6601.x) * 0.15915493667125701904296875f), lerp(_7231, 1.0f - _7231, draw_clusterDepthParams.w));
                    }
                    float3 _6605 = lerp(0.039999999105930328369140625f.xxx, albedo, metallic.xxx);
                    reflected += (((lerp(reflectionProbeImage.SampleLevel(_reflectionProbeImage_sampler, _6691, 0.0f).xyz, (((reflectionProbeImage.SampleLevel(_reflectionProbeImage_sampler, _6820, 0.0f).xyz + reflectionProbeImage.SampleLevel(_reflectionProbeImage_sampler, _6949, 0.0f).xyz) + reflectionProbeImage.SampleLevel(_reflectionProbeImage_sampler, _7078, 0.0f).xyz) + reflectionProbeImage.SampleLevel(_reflectionProbeImage_sampler, _7207, 0.0f).xyz) * 0.25f, (_6580 * 0.800000011920928955078125f).xxx) * (_6605 + ((max((1.0f - roughness).xxx, _6605) - _6605) * pow(1.0f - max(dot(normal, eye), 0.0f), 5.0f)))) * draw_reflectionOrigin.w) * (ambientOcclusion * _6507));
                }
                if (_6507 < 1.0f)
                {
                    directionalShadow = draw_environment.data[21].z > 0.0f;
                }
                else
                {
                    directionalShadow = false;
                }
                if (directionalShadow)
                {
                    float3 _7336;
                    if (dot(eye, eye) > 0.0f)
                    {
                        _7336 = normalize(reflect(-eye, normal));
                    }
                    else
                    {
                        _7336 = normal;
                    }
                    float3 _7337;
                    if (abs(_7336.y) < 0.89999997615814208984375f)
                    {
                        _7337 = float3(0.0f, 1.0f, 0.0f);
                    }
                    else
                    {
                        _7337 = float3(1.0f, 0.0f, 0.0f);
                    }
                    float3 _7358 = normalize(cross(_7337, _7336));
                    float _7361 = roughness * roughness;
                    float _7433 = acos(clamp(_7336.y, -1.0f, 1.0f)) * 0.3183098733425140380859375f;
                    float3 _7368 = _7358 * _7361;
                    float3 _7371 = normalize(_7336 + _7368);
                    float _7447 = acos(clamp(_7371.y, -1.0f, 1.0f)) * 0.3183098733425140380859375f;
                    float3 _7379 = normalize(_7336 - _7368);
                    float _7461 = acos(clamp(_7379.y, -1.0f, 1.0f)) * 0.3183098733425140380859375f;
                    float3 _7386 = cross(_7336, _7358) * _7361;
                    float3 _7389 = normalize(_7336 + _7386);
                    float _7475 = acos(clamp(_7389.y, -1.0f, 1.0f)) * 0.3183098733425140380859375f;
                    float3 _7398 = normalize(_7336 - _7386);
                    float _7489 = acos(clamp(_7398.y, -1.0f, 1.0f)) * 0.3183098733425140380859375f;
                    float3 _7406 = lerp(0.039999999105930328369140625f.xxx, albedo, metallic.xxx);
                    float3 _7421 = lerp(specularImage.Sample(_specularImage_sampler, float2(frac(atan2(_7336.z, _7336.x) * 0.15915493667125701904296875f), lerp(_7433, 1.0f - _7433, draw_environment.data[21].w))).xyz, (((specularImage.Sample(_specularImage_sampler, float2(frac(atan2(_7371.z, _7371.x) * 0.15915493667125701904296875f), lerp(_7447, 1.0f - _7447, draw_environment.data[21].w))).xyz + specularImage.Sample(_specularImage_sampler, float2(frac(atan2(_7379.z, _7379.x) * 0.15915493667125701904296875f), lerp(_7461, 1.0f - _7461, draw_environment.data[21].w))).xyz) + specularImage.Sample(_specularImage_sampler, float2(frac(atan2(_7389.z, _7389.x) * 0.15915493667125701904296875f), lerp(_7475, 1.0f - _7475, draw_environment.data[21].w))).xyz) + specularImage.Sample(_specularImage_sampler, float2(frac(atan2(_7398.z, _7398.x) * 0.15915493667125701904296875f), lerp(_7489, 1.0f - _7489, draw_environment.data[21].w))).xyz) * 0.25f, (_7361 * 0.800000011920928955078125f).xxx) * (_7406 + ((max((1.0f - roughness).xxx, _7406) - _7406) * pow(1.0f - max(dot(normal, eye), 0.0f), 5.0f)));
                    reflected += ((_7421 * draw_environment.data[21].z) * (ambientOcclusion * (1.0f - _6507)));
                }
            }
            else
            {
                if (draw_environment.data[21].z > 0.0f)
                {
                    float3 _6349;
                    if (dot(eye, eye) > 0.0f)
                    {
                        _6349 = normalize(reflect(-eye, normal));
                    }
                    else
                    {
                        _6349 = normal;
                    }
                    float3 _6350;
                    if (abs(_6349.y) < 0.89999997615814208984375f)
                    {
                        _6350 = float3(0.0f, 1.0f, 0.0f);
                    }
                    else
                    {
                        _6350 = float3(1.0f, 0.0f, 0.0f);
                    }
                    float3 _6371 = normalize(cross(_6350, _6349));
                    float _6374 = roughness * roughness;
                    float _6446 = acos(clamp(_6349.y, -1.0f, 1.0f)) * 0.3183098733425140380859375f;
                    float3 _6381 = _6371 * _6374;
                    float3 _6384 = normalize(_6349 + _6381);
                    float _6460 = acos(clamp(_6384.y, -1.0f, 1.0f)) * 0.3183098733425140380859375f;
                    float3 _6392 = normalize(_6349 - _6381);
                    float _6474 = acos(clamp(_6392.y, -1.0f, 1.0f)) * 0.3183098733425140380859375f;
                    float3 _6399 = cross(_6349, _6371) * _6374;
                    float3 _6402 = normalize(_6349 + _6399);
                    float _6488 = acos(clamp(_6402.y, -1.0f, 1.0f)) * 0.3183098733425140380859375f;
                    float3 _6411 = normalize(_6349 - _6399);
                    float _6502 = acos(clamp(_6411.y, -1.0f, 1.0f)) * 0.3183098733425140380859375f;
                    float3 _6419 = lerp(0.039999999105930328369140625f.xxx, albedo, metallic.xxx);
                    float3 _6434 = lerp(specularImage.Sample(_specularImage_sampler, float2(frac(atan2(_6349.z, _6349.x) * 0.15915493667125701904296875f), lerp(_6446, 1.0f - _6446, draw_environment.data[21].w))).xyz, (((specularImage.Sample(_specularImage_sampler, float2(frac(atan2(_6384.z, _6384.x) * 0.15915493667125701904296875f), lerp(_6460, 1.0f - _6460, draw_environment.data[21].w))).xyz + specularImage.Sample(_specularImage_sampler, float2(frac(atan2(_6392.z, _6392.x) * 0.15915493667125701904296875f), lerp(_6474, 1.0f - _6474, draw_environment.data[21].w))).xyz) + specularImage.Sample(_specularImage_sampler, float2(frac(atan2(_6402.z, _6402.x) * 0.15915493667125701904296875f), lerp(_6488, 1.0f - _6488, draw_environment.data[21].w))).xyz) + specularImage.Sample(_specularImage_sampler, float2(frac(atan2(_6411.z, _6411.x) * 0.15915493667125701904296875f), lerp(_6502, 1.0f - _6502, draw_environment.data[21].w))).xyz) * 0.25f, (_6374 * 0.800000011920928955078125f).xxx) * (_6419 + ((max((1.0f - roughness).xxx, _6419) - _6419) * pow(1.0f - max(dot(normal, eye), 0.0f), 5.0f)));
                    reflected += ((_6434 * draw_environment.data[21].z) * ambientOcclusion);
                }
            }
        }
        if (draw_shadow.w == 1.0f)
        {
            directionalShadow = true;
        }
        else
        {
            directionalShadow = draw_shadow.w == 3.0f;
        }
        if (directionalShadow)
        {
            directionalShadow = true;
        }
        else
        {
            directionalShadow = draw_shadow.w == 4.0f;
        }
        if (directionalShadow)
        {
            directionalShadow = true;
        }
        else
        {
            directionalShadow = draw_shadow.w == 5.0f;
        }
        bool _36;
        float blocked;
        int radius;
        int y;
        int x;
        if (draw_shadow.w == 2.0f)
        {
            float3 _2624 = input_worldPosition - float4(draw_shadowView[0].w, draw_shadowView[1].w, draw_shadowView[2].w, _9680).xyz;
            uint _8069_dummy_parameter;
            uint2 _8069 = spvTextureSize(shadowImage, uint(0), _8069_dummy_parameter);
            float3 _8078;
            do
            {
                float3 _8086 = abs(_2624);
                float _8087 = _8086.x;
                float _8088 = _8086.y;
                bool _8079;
                if (_8087 >= _8088)
                {
                    _8079 = _8087 >= _8086.z;
                }
                else
                {
                    _8079 = false;
                }
                int _8080;
                float _8081;
                float3 _8082;
                if (_8079)
                {
                    bool _8133 = _2624.x >= 0.0f;
                    if (_8133)
                    {
                        _8080 = 0;
                    }
                    else
                    {
                        _8080 = 1;
                    }
                    if (_8133)
                    {
                        _8081 = _2624.z;
                    }
                    else
                    {
                        _8081 = -_2624.z;
                    }
                    _8082 = float3(_8081, _2624.y, _8087);
                }
                else
                {
                    float _8097 = _8086.z;
                    if (_8088 >= _8097)
                    {
                        bool _8116 = _2624.y >= 0.0f;
                        if (_8116)
                        {
                            _8080 = 2;
                        }
                        else
                        {
                            _8080 = 3;
                        }
                        if (_8116)
                        {
                            _8081 = -_2624.z;
                        }
                        else
                        {
                            _8081 = _2624.z;
                        }
                        _8082 = float3(-_2624.x, _8081, _8088);
                    }
                    else
                    {
                        bool _8101 = _2624.z >= 0.0f;
                        if (_8101)
                        {
                            _8080 = 4;
                        }
                        else
                        {
                            _8080 = 5;
                        }
                        if (_8101)
                        {
                            _8081 = -_2624.x;
                        }
                        else
                        {
                            _8081 = _2624.x;
                        }
                        _8082 = float3(_8081, _2624.y, _8097);
                    }
                }
                float4 _8207 = float4(_9680, _9680, _9680, draw_shadowView[3].x);
                float _8148 = _8207.w;
                float4 _8226 = float4(_9680, _9680, _9680, draw_shadowView[3].y);
                float _8150 = _8226.w;
                if (_8082.z < _8148)
                {
                    _8079 = true;
                }
                else
                {
                    _8079 = _8082.z > _8150;
                }
                if (_8079)
                {
                    _8078 = float3(0.0f, 0.0f, -1.0f);
                    break;
                }
                float2 _8161 = float2(1.5f, 1.0f) / float2(float(_8069.x), float(_8069.y));
                _8078 = float3((clamp(((_8082.xy * float2(0.5f, -0.5f)) / _8082.z.xx) + 0.5f.xx, _8161, 1.0f.xx - _8161) + float2(float(_8080 - 3 * (_8080 / 3)), float(_8080 / 3))) * float2(0.3333333432674407958984375f, 0.5f), (_8150 / (_8150 - _8148)) * (1.0f - (_8148 / _8082.z)));
                break;
            } while(false);
            float2 _43;
            if (draw_options.z > 0.0f)
            {
                _43 = float2(_8078.x, 1.0f - _8078.y);
            }
            else
            {
                _43 = _8078.xy;
            }
            if ((_8078.z - draw_shadow.x) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _43, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
            {
                ambientOcclusion = 1.0f - draw_shadow.y;
            }
            else
            {
                ambientOcclusion = 1.0f;
            }
            blocked = ambientOcclusion;
        }
        else
        {
            if (draw_shadow.w == 4.0f)
            {
                _36 = true;
            }
            else
            {
                _36 = draw_shadow.w == 5.0f;
            }
            if (_36)
            {
                float4x4 _7573 = transpose(float4x4(draw_cascadeShadow.data[0], draw_cascadeShadow.data[1], draw_cascadeShadow.data[2], draw_cascadeShadow.data[3]));
                float4x4 _7577 = transpose(float4x4(draw_cascadeShadow.data[4], draw_cascadeShadow.data[5], draw_cascadeShadow.data[6], draw_cascadeShadow.data[7]));
                float4x4 _7581 = transpose(float4x4(draw_cascadeShadow.data[8], draw_cascadeShadow.data[9], draw_cascadeShadow.data[10], draw_cascadeShadow.data[11]));
                uint _7588_dummy_parameter;
                uint2 _7588 = spvTextureSize(shadowImage, uint(0), _7588_dummy_parameter);
                float2 _7595 = float2(float(_7588.x), float(_7588.y));
                float _7597;
                do
                {
                    int _7611 = int(draw_cascadeShadow.data[13].x);
                    if (_7611 < 2)
                    {
                        _7597 = 1.0f;
                        break;
                    }
                    int _7598 = 0;
                    int _7599;
                    float4x4 _7600;
                    bool _7601;
                    float _7602;
                    bool _7603;
                    bool _7604;
                    bool _7605;
                    for (;;)
                    {
                        if (!(_7598 < 3))
                        {
                            _7599 = -1;
                            _7602 = 0.0f;
                            break;
                        }
                        if (_7598 >= _7611)
                        {
                            _7599 = -1;
                            _7602 = 0.0f;
                            break;
                        }
                        if (_7598 == 0)
                        {
                            _7600 = _7573;
                        }
                        else
                        {
                            if (_7598 == 1)
                            {
                                _7600 = _7577;
                            }
                            else
                            {
                                _7600 = _7581;
                            }
                        }
                        float4 _7639 = mul(_7600, float4(input_worldPosition, 1.0f));
                        float _7641 = _7639.w;
                        float3 _7643 = _7639.xyz / _7641.xxx;
                        if (_7641 > 0.0f)
                        {
                            _7601 = abs(_7643.x) <= 1.0f;
                        }
                        else
                        {
                            _7601 = false;
                        }
                        if (_7601)
                        {
                            _7603 = abs(_7643.y) <= 1.0f;
                        }
                        else
                        {
                            _7603 = false;
                        }
                        if (_7603)
                        {
                            _7604 = _7643.z >= 0.0f;
                        }
                        else
                        {
                            _7604 = false;
                        }
                        if (_7604)
                        {
                            _7605 = _7643.z <= 1.0f;
                        }
                        else
                        {
                            _7605 = false;
                        }
                        if (_7605)
                        {
                            _7599 = _7598;
                            _7602 = max(abs(_7643.x), abs(_7643.y));
                            break;
                        }
                        _7598++;
                        continue;
                    }
                    if (_7599 < 0)
                    {
                        _7597 = 1.0f;
                        break;
                    }
                    float _7691 = draw_cascadeShadow.data[14].z / float(_7611);
                    bool _7693 = draw_cascadeShadow.data[13].w > 0.5f;
                    if (_7599 == 0)
                    {
                        _7600 = _7573;
                    }
                    else
                    {
                        if (_7599 == 1)
                        {
                            _7600 = _7577;
                        }
                        else
                        {
                            _7600 = _7581;
                        }
                    }
                    float4 _7711 = float4(draw_cascadeShadow.data[14].x + (float(_7599) * _7691), draw_cascadeShadow.data[14].y, _7691, draw_cascadeShadow.data[14].w);
                    float _7749;
                    do
                    {
                        float4 _7762 = mul(_7600, float4(input_worldPosition, 1.0f));
                        float _7764 = _7762.w;
                        float3 _7750 = _7762.xyz / _7764.xxx;
                        bool _7751;
                        if (_7764 <= 0.0f)
                        {
                            _7751 = true;
                        }
                        else
                        {
                            _7751 = abs(_7750.x) > 1.0f;
                        }
                        if (_7751)
                        {
                            _7751 = true;
                        }
                        else
                        {
                            _7751 = abs(_7750.y) > 1.0f;
                        }
                        if (_7751)
                        {
                            _7751 = true;
                        }
                        else
                        {
                            _7751 = _7750.z < 0.0f;
                        }
                        if (_7751)
                        {
                            _7751 = true;
                        }
                        else
                        {
                            _7751 = _7750.z > 1.0f;
                        }
                        if (_7751)
                        {
                            _7749 = 1.0f;
                            break;
                        }
                        float3 _7800 = _7750;
                        float2 _7804 = (_7800.xy * float2(0.5f, -0.5f)) + 0.5f.xx;
                        float3 _9623 = _7800;
                        _9623.x = _7804.x;
                        _9623.y = _7804.y;
                        _7750 = _9623;
                        float2 _7810 = _7711.zw * _7595;
                        int _7752;
                        if (_7693)
                        {
                            _7752 = 1;
                        }
                        else
                        {
                            _7752 = 0;
                        }
                        int _7815 = -_7752;
                        int _7753 = _7815;
                        float _7754 = 0.0f;
                        float _7757;
                        for (;;)
                        {
                            if (!(_7753 <= _7752))
                            {
                                break;
                            }
                            int _7755 = _7815;
                            for (;;)
                            {
                                if (!(_7755 <= _7752))
                                {
                                    break;
                                }
                                float2 _7848 = _7711.xy + (clamp((_7750.xy * _7810) + float2(float(_7755), float(_7753)), 0.5f.xx, _7810 - 0.5f.xx) / _7595);
                                float _7850 = _7848.y;
                                _7848.y = lerp(_7850, 1.0f - _7850, draw_options.z);
                                if ((_7750.z - draw_cascadeShadow.data[13].y) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _7848, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                                {
                                    _7757 = 1.0f;
                                }
                                else
                                {
                                    _7757 = 0.0f;
                                }
                                _7755++;
                                _7754 += _7757;
                                continue;
                            }
                            _7753++;
                            continue;
                        }
                        float _7881 = _7754;
                        if (_7752 == 1)
                        {
                            _7754 = 9.0f;
                        }
                        else
                        {
                            _7754 = 1.0f;
                        }
                        _7749 = 1.0f - ((draw_cascadeShadow.data[13].z * _7881) / _7754);
                        break;
                    } while(false);
                    if (draw_cascadeShadow.data[12].w > 0.0f)
                    {
                        _7601 = (_7599 + 1) < _7611;
                    }
                    else
                    {
                        _7601 = false;
                    }
                    if (_7601)
                    {
                        float _7728 = smoothstep(1.0f - draw_cascadeShadow.data[12].w, 1.0f, _7602);
                        if (_7728 > 0.0f)
                        {
                            int _7732 = _7599 + 1;
                            float4x4 _7606;
                            if (_7732 == 1)
                            {
                                _7606 = _7577;
                            }
                            else
                            {
                                _7606 = _7581;
                            }
                            float4 _7740 = float4(draw_cascadeShadow.data[14].x + (float(_7732) * _7691), draw_cascadeShadow.data[14].y, _7691, draw_cascadeShadow.data[14].w);
                            float _7897;
                            do
                            {
                                float4 _7910 = mul(_7606, float4(input_worldPosition, 1.0f));
                                float _7912 = _7910.w;
                                float3 _7898 = _7910.xyz / _7912.xxx;
                                bool _7899;
                                if (_7912 <= 0.0f)
                                {
                                    _7899 = true;
                                }
                                else
                                {
                                    _7899 = abs(_7898.x) > 1.0f;
                                }
                                if (_7899)
                                {
                                    _7899 = true;
                                }
                                else
                                {
                                    _7899 = abs(_7898.y) > 1.0f;
                                }
                                if (_7899)
                                {
                                    _7899 = true;
                                }
                                else
                                {
                                    _7899 = _7898.z < 0.0f;
                                }
                                if (_7899)
                                {
                                    _7899 = true;
                                }
                                else
                                {
                                    _7899 = _7898.z > 1.0f;
                                }
                                if (_7899)
                                {
                                    _7897 = 1.0f;
                                    break;
                                }
                                float3 _7948 = _7898;
                                float2 _7952 = (_7948.xy * float2(0.5f, -0.5f)) + 0.5f.xx;
                                float3 _9629 = _7948;
                                _9629.x = _7952.x;
                                _9629.y = _7952.y;
                                _7898 = _9629;
                                float2 _7958 = _7740.zw * _7595;
                                int _7900;
                                if (_7693)
                                {
                                    _7900 = 1;
                                }
                                else
                                {
                                    _7900 = 0;
                                }
                                int _7963 = -_7900;
                                int _7901 = _7963;
                                float _7902 = 0.0f;
                                float _7905;
                                for (;;)
                                {
                                    if (!(_7901 <= _7900))
                                    {
                                        break;
                                    }
                                    int _7903 = _7963;
                                    for (;;)
                                    {
                                        if (!(_7903 <= _7900))
                                        {
                                            break;
                                        }
                                        float2 _7996 = _7740.xy + (clamp((_7898.xy * _7958) + float2(float(_7903), float(_7901)), 0.5f.xx, _7958 - 0.5f.xx) / _7595);
                                        float _7998 = _7996.y;
                                        _7996.y = lerp(_7998, 1.0f - _7998, draw_options.z);
                                        if ((_7898.z - draw_cascadeShadow.data[13].y) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _7996, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                                        {
                                            _7905 = 1.0f;
                                        }
                                        else
                                        {
                                            _7905 = 0.0f;
                                        }
                                        _7903++;
                                        _7902 += _7905;
                                        continue;
                                    }
                                    _7901++;
                                    continue;
                                }
                                float _8029 = _7902;
                                if (_7900 == 1)
                                {
                                    _7902 = 9.0f;
                                }
                                else
                                {
                                    _7902 = 1.0f;
                                }
                                _7897 = 1.0f - ((draw_cascadeShadow.data[13].z * _8029) / _7902);
                                break;
                            } while(false);
                            _7597 = lerp(_7749, _7897, _7728);
                            break;
                        }
                    }
                    _7597 = _7749;
                    break;
                } while(false);
                blocked = _7597;
            }
            else
            {
                if (directionalShadow)
                {
                    float4 _3363 = mul(draw_shadowView, float4(input_worldPosition, 1.0f));
                    float _3365 = _3363.w;
                    float3 q = _3363.xyz / _3365.xxx;
                    if (_3365 > 0.0f)
                    {
                        float2 _3371 = abs(q.xy);
                        _36 = all(bool2(_3371.x <= 1.0f.xx.x, _3371.y <= 1.0f.xx.y));
                    }
                    else
                    {
                        _36 = false;
                    }
                    if (_36)
                    {
                        _36 = q.z >= 0.0f;
                    }
                    else
                    {
                        _36 = false;
                    }
                    if (_36)
                    {
                        _36 = q.z <= 1.0f;
                    }
                    else
                    {
                        _36 = false;
                    }
                    if (_36)
                    {
                        float2 _7498 = (q.xy * float2(0.5f, -0.5f)) + 0.5f.xx;
                        float2 _7493;
                        if (draw_options.z > 0.0f)
                        {
                            _7493 = float2(_7498.x, 1.0f - _7498.y);
                        }
                        else
                        {
                            _7493 = _7498;
                        }
                        uint _7517_dummy_parameter;
                        uint2 _7517 = spvTextureSize(shadowImage, uint(0), _7517_dummy_parameter);
                        float2 _3428 = 1.0f.xx / float2(float(_7517.x), float(_7517.y));
                        if (draw_shadow.w == 3.0f)
                        {
                            radius = 1;
                        }
                        else
                        {
                            radius = 0;
                        }
                        int _3438 = -radius;
                        y = _3438;
                        blocked = 0.0f;
                        for (;;)
                        {
                            if (!(y <= radius))
                            {
                                break;
                            }
                            x = _3438;
                            for (;;)
                            {
                                if (!(x <= radius))
                                {
                                    break;
                                }
                                if ((q.z - draw_shadow.x) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _7493 + (float2(float(x), float(y)) * _3428), 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                                {
                                    ambientOcclusion = 1.0f;
                                }
                                else
                                {
                                    ambientOcclusion = 0.0f;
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
                            ambientOcclusion = 9.0f;
                        }
                        else
                        {
                            ambientOcclusion = 1.0f;
                        }
                        blocked = 1.0f - ((draw_shadow.y * blocked) / ambientOcclusion);
                    }
                    else
                    {
                        blocked = 1.0f;
                    }
                }
                else
                {
                    blocked = 1.0f;
                }
            }
        }
        radius = 0;
        float rawIdx;
        float3 rgb;
        bool caster;
        bool _47;
        float occlusion;
        float occlusion_1;
        float _8230;
        float _8280;
        float3 _8281;
        bool _8282;
        int _8283;
        float _8288;
        float3 _8460;
        bool _8461;
        int _8462;
        float _8463;
        float3 _8464;
        float _8681;
        int _8683;
        float4x4 _8684;
        bool _8685;
        float _8686;
        bool _8687;
        bool _8688;
        bool _8689;
        float4x4 _8690;
        float _8833;
        bool _8835;
        int _8836;
        float _8841;
        float _8981;
        bool _8983;
        int _8984;
        float _8989;
        float3 _9129;
        for (;;)
        {
            if (!(radius < int(draw_environment.data[0].w)))
            {
                break;
            }
            int _3521 = 2 * radius;
            int _3522 = 4 + _3521;
            bool _3526 = draw_environment.data[_3522].w > 0.0f;
            if (_3526)
            {
                rgb = draw_environment.data[_3522].xyz - input_worldPosition;
            }
            else
            {
                rgb = draw_environment.data[_3522].xyz;
            }
            float _3537 = max(length(rgb), 9.9999999747524270787835121154785e-07f);
            if (_3526)
            {
                rawIdx = max(1.0f - (_3537 / draw_environment.data[_3522].w), 0.0f);
            }
            else
            {
                rawIdx = 1.0f;
            }
            int _3555 = 5 + _3521;
            if (dot(draw_spotCones.data[radius].xyz, draw_spotCones.data[radius].xyz) > 0.0f)
            {
                _8230 = smoothstep(draw_spotCones.data[radius].w, draw_environment.data[_3555].w, dot(-(rgb / _3537.xxx), draw_spotCones.data[radius].xyz));
            }
            else
            {
                _8230 = 1.0f;
            }
            float gain = rawIdx * _8230;
            if (directionalShadow)
            {
                _36 = draw_environment.data[_3522].w == 0.0f;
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
                if (draw_shadow.w == 2.0f)
                {
                    caster = _3526;
                }
                else
                {
                    caster = false;
                }
                if (caster)
                {
                    _47 = length(draw_environment.data[_3522].xyz - float4(draw_shadowView[0].w, draw_shadowView[1].w, draw_shadowView[2].w, _9680).xyz) < 9.9999997473787516355514526367188e-05f;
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
                occlusion = 1.0f;
            }
            if (caster)
            {
                blocked = 1.0f;
            }
            int slot = radius * 6;
            int _3642 = slot + 5;
            if (draw_boundShadow.data[_3642].z == 4.0f)
            {
                _47 = true;
            }
            else
            {
                _47 = draw_boundShadow.data[_3642].z == 5.0f;
            }
            if (_47)
            {
                float4x4 _8657 = transpose(float4x4(draw_cascadeShadow.data[0], draw_cascadeShadow.data[1], draw_cascadeShadow.data[2], draw_cascadeShadow.data[3]));
                float4x4 _8661 = transpose(float4x4(draw_cascadeShadow.data[4], draw_cascadeShadow.data[5], draw_cascadeShadow.data[6], draw_cascadeShadow.data[7]));
                float4x4 _8665 = transpose(float4x4(draw_cascadeShadow.data[8], draw_cascadeShadow.data[9], draw_cascadeShadow.data[10], draw_cascadeShadow.data[11]));
                uint _8672_dummy_parameter;
                uint2 _8672 = spvTextureSize(shadowImage, uint(0), _8672_dummy_parameter);
                float2 _8679 = float2(float(_8672.x), float(_8672.y));
                do
                {
                    int _8695 = int(draw_cascadeShadow.data[13].x);
                    if (_8695 < 2)
                    {
                        _8681 = 1.0f;
                        break;
                    }
                    int _8682 = 0;
                    for (;;)
                    {
                        if (!(_8682 < 3))
                        {
                            _8683 = -1;
                            _8686 = 0.0f;
                            break;
                        }
                        if (_8682 >= _8695)
                        {
                            _8683 = -1;
                            _8686 = 0.0f;
                            break;
                        }
                        if (_8682 == 0)
                        {
                            _8684 = _8657;
                        }
                        else
                        {
                            if (_8682 == 1)
                            {
                                _8684 = _8661;
                            }
                            else
                            {
                                _8684 = _8665;
                            }
                        }
                        float4 _8723 = mul(_8684, float4(input_worldPosition, 1.0f));
                        float _8725 = _8723.w;
                        float3 _8727 = _8723.xyz / _8725.xxx;
                        if (_8725 > 0.0f)
                        {
                            _8685 = abs(_8727.x) <= 1.0f;
                        }
                        else
                        {
                            _8685 = false;
                        }
                        if (_8685)
                        {
                            _8687 = abs(_8727.y) <= 1.0f;
                        }
                        else
                        {
                            _8687 = false;
                        }
                        if (_8687)
                        {
                            _8688 = _8727.z >= 0.0f;
                        }
                        else
                        {
                            _8688 = false;
                        }
                        if (_8688)
                        {
                            _8689 = _8727.z <= 1.0f;
                        }
                        else
                        {
                            _8689 = false;
                        }
                        if (_8689)
                        {
                            _8683 = _8682;
                            _8686 = max(abs(_8727.x), abs(_8727.y));
                            break;
                        }
                        _8682++;
                        continue;
                    }
                    if (_8683 < 0)
                    {
                        _8681 = 1.0f;
                        break;
                    }
                    float _8775 = draw_cascadeShadow.data[14].z / float(_8695);
                    bool _8777 = draw_cascadeShadow.data[13].w > 0.5f;
                    if (_8683 == 0)
                    {
                        _8684 = _8657;
                    }
                    else
                    {
                        if (_8683 == 1)
                        {
                            _8684 = _8661;
                        }
                        else
                        {
                            _8684 = _8665;
                        }
                    }
                    float4 _8795 = float4(draw_cascadeShadow.data[14].x + (float(_8683) * _8775), draw_cascadeShadow.data[14].y, _8775, draw_cascadeShadow.data[14].w);
                    do
                    {
                        float4 _8846 = mul(_8684, float4(input_worldPosition, 1.0f));
                        float _8848 = _8846.w;
                        float3 _8834 = _8846.xyz / _8848.xxx;
                        if (_8848 <= 0.0f)
                        {
                            _8835 = true;
                        }
                        else
                        {
                            _8835 = abs(_8834.x) > 1.0f;
                        }
                        if (_8835)
                        {
                            _8835 = true;
                        }
                        else
                        {
                            _8835 = abs(_8834.y) > 1.0f;
                        }
                        if (_8835)
                        {
                            _8835 = true;
                        }
                        else
                        {
                            _8835 = _8834.z < 0.0f;
                        }
                        if (_8835)
                        {
                            _8835 = true;
                        }
                        else
                        {
                            _8835 = _8834.z > 1.0f;
                        }
                        if (_8835)
                        {
                            _8833 = 1.0f;
                            break;
                        }
                        float3 _8884 = _8834;
                        float2 _8888 = (_8884.xy * float2(0.5f, -0.5f)) + 0.5f.xx;
                        float3 _9669 = _8884;
                        _9669.x = _8888.x;
                        _9669.y = _8888.y;
                        _8834 = _9669;
                        float2 _8894 = _8795.zw * _8679;
                        if (_8777)
                        {
                            _8836 = 1;
                        }
                        else
                        {
                            _8836 = 0;
                        }
                        int _8899 = -_8836;
                        int _8837 = _8899;
                        float _8838 = 0.0f;
                        for (;;)
                        {
                            if (!(_8837 <= _8836))
                            {
                                break;
                            }
                            int _8839 = _8899;
                            for (;;)
                            {
                                if (!(_8839 <= _8836))
                                {
                                    break;
                                }
                                float2 _8932 = _8795.xy + (clamp((_8834.xy * _8894) + float2(float(_8839), float(_8837)), 0.5f.xx, _8894 - 0.5f.xx) / _8679);
                                float _8934 = _8932.y;
                                _8932.y = lerp(_8934, 1.0f - _8934, draw_options.z);
                                if ((_8834.z - draw_cascadeShadow.data[13].y) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _8932, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                                {
                                    _8841 = 1.0f;
                                }
                                else
                                {
                                    _8841 = 0.0f;
                                }
                                _8839++;
                                _8838 += _8841;
                                continue;
                            }
                            _8837++;
                            continue;
                        }
                        float _8965 = _8838;
                        if (_8836 == 1)
                        {
                            _8838 = 9.0f;
                        }
                        else
                        {
                            _8838 = 1.0f;
                        }
                        _8833 = 1.0f - ((draw_cascadeShadow.data[13].z * _8965) / _8838);
                        break;
                    } while(false);
                    if (draw_cascadeShadow.data[12].w > 0.0f)
                    {
                        _8685 = (_8683 + 1) < _8695;
                    }
                    else
                    {
                        _8685 = false;
                    }
                    if (_8685)
                    {
                        float _8812 = smoothstep(1.0f - draw_cascadeShadow.data[12].w, 1.0f, _8686);
                        if (_8812 > 0.0f)
                        {
                            int _8816 = _8683 + 1;
                            if (_8816 == 1)
                            {
                                _8690 = _8661;
                            }
                            else
                            {
                                _8690 = _8665;
                            }
                            float4 _8824 = float4(draw_cascadeShadow.data[14].x + (float(_8816) * _8775), draw_cascadeShadow.data[14].y, _8775, draw_cascadeShadow.data[14].w);
                            do
                            {
                                float4 _8994 = mul(_8690, float4(input_worldPosition, 1.0f));
                                float _8996 = _8994.w;
                                float3 _8982 = _8994.xyz / _8996.xxx;
                                if (_8996 <= 0.0f)
                                {
                                    _8983 = true;
                                }
                                else
                                {
                                    _8983 = abs(_8982.x) > 1.0f;
                                }
                                if (_8983)
                                {
                                    _8983 = true;
                                }
                                else
                                {
                                    _8983 = abs(_8982.y) > 1.0f;
                                }
                                if (_8983)
                                {
                                    _8983 = true;
                                }
                                else
                                {
                                    _8983 = _8982.z < 0.0f;
                                }
                                if (_8983)
                                {
                                    _8983 = true;
                                }
                                else
                                {
                                    _8983 = _8982.z > 1.0f;
                                }
                                if (_8983)
                                {
                                    _8981 = 1.0f;
                                    break;
                                }
                                float3 _9032 = _8982;
                                float2 _9036 = (_9032.xy * float2(0.5f, -0.5f)) + 0.5f.xx;
                                float3 _9675 = _9032;
                                _9675.x = _9036.x;
                                _9675.y = _9036.y;
                                _8982 = _9675;
                                float2 _9042 = _8824.zw * _8679;
                                if (_8777)
                                {
                                    _8984 = 1;
                                }
                                else
                                {
                                    _8984 = 0;
                                }
                                int _9047 = -_8984;
                                int _8985 = _9047;
                                float _8986 = 0.0f;
                                for (;;)
                                {
                                    if (!(_8985 <= _8984))
                                    {
                                        break;
                                    }
                                    int _8987 = _9047;
                                    for (;;)
                                    {
                                        if (!(_8987 <= _8984))
                                        {
                                            break;
                                        }
                                        float2 _9080 = _8824.xy + (clamp((_8982.xy * _9042) + float2(float(_8987), float(_8985)), 0.5f.xx, _9042 - 0.5f.xx) / _8679);
                                        float _9082 = _9080.y;
                                        _9080.y = lerp(_9082, 1.0f - _9082, draw_options.z);
                                        if ((_8982.z - draw_cascadeShadow.data[13].y) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _9080, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                                        {
                                            _8989 = 1.0f;
                                        }
                                        else
                                        {
                                            _8989 = 0.0f;
                                        }
                                        _8987++;
                                        _8986 += _8989;
                                        continue;
                                    }
                                    _8985++;
                                    continue;
                                }
                                float _9113 = _8986;
                                if (_8984 == 1)
                                {
                                    _8986 = 9.0f;
                                }
                                else
                                {
                                    _8986 = 1.0f;
                                }
                                _8981 = 1.0f - ((draw_cascadeShadow.data[13].z * _9113) / _8986);
                                break;
                            } while(false);
                            _8681 = lerp(_8833, _8981, _8812);
                            break;
                        }
                    }
                    _8681 = _8833;
                    break;
                } while(false);
                occlusion_1 = occlusion * _8681;
            }
            else
            {
                if (draw_boundShadow.data[_3642].z > 0.0f)
                {
                    float4x4 _8264 = transpose(float4x4(draw_boundShadow.data[slot], draw_boundShadow.data[slot + 1], draw_boundShadow.data[slot + 2], draw_boundShadow.data[slot + 3]));
                    int _3676 = slot + 4;
                    uint _8271_dummy_parameter;
                    uint2 _8271 = spvTextureSize(shadowImage, uint(0), _8271_dummy_parameter);
                    float2 _8278 = float2(float(_8271.x), float(_8271.y));
                    do
                    {
                        float2 _8293 = draw_boundShadow.data[_3676].zw * _8278;
                        if (draw_boundShadow.data[_3642].z == 2.0f)
                        {
                            float3 _8348 = input_worldPosition - float4(_8264[0].w, _8264[1].w, _8264[2].w, _9680).xyz;
                            do
                            {
                                float3 _8468 = abs(_8348);
                                float _8469 = _8468.x;
                                float _8470 = _8468.y;
                                if (_8469 >= _8470)
                                {
                                    _8461 = _8469 >= _8468.z;
                                }
                                else
                                {
                                    _8461 = false;
                                }
                                if (_8461)
                                {
                                    bool _8515 = _8348.x >= 0.0f;
                                    if (_8515)
                                    {
                                        _8462 = 0;
                                    }
                                    else
                                    {
                                        _8462 = 1;
                                    }
                                    if (_8515)
                                    {
                                        _8463 = _8348.z;
                                    }
                                    else
                                    {
                                        _8463 = -_8348.z;
                                    }
                                    _8464 = float3(_8463, _8348.y, _8469);
                                }
                                else
                                {
                                    float _8479 = _8468.z;
                                    if (_8470 >= _8479)
                                    {
                                        bool _8498 = _8348.y >= 0.0f;
                                        if (_8498)
                                        {
                                            _8462 = 2;
                                        }
                                        else
                                        {
                                            _8462 = 3;
                                        }
                                        if (_8498)
                                        {
                                            _8463 = -_8348.z;
                                        }
                                        else
                                        {
                                            _8463 = _8348.z;
                                        }
                                        _8464 = float3(-_8348.x, _8463, _8470);
                                    }
                                    else
                                    {
                                        bool _8483 = _8348.z >= 0.0f;
                                        if (_8483)
                                        {
                                            _8462 = 4;
                                        }
                                        else
                                        {
                                            _8462 = 5;
                                        }
                                        if (_8483)
                                        {
                                            _8463 = -_8348.x;
                                        }
                                        else
                                        {
                                            _8463 = _8348.x;
                                        }
                                        _8464 = float3(_8463, _8348.y, _8479);
                                    }
                                }
                                float4 _8589 = float4(_9680, _9680, _9680, _8264[3].x);
                                float _8530 = _8589.w;
                                float4 _8608 = float4(_9680, _9680, _9680, _8264[3].y);
                                float _8532 = _8608.w;
                                if (_8464.z < _8530)
                                {
                                    _8461 = true;
                                }
                                else
                                {
                                    _8461 = _8464.z > _8532;
                                }
                                if (_8461)
                                {
                                    _8460 = float3(0.0f, 0.0f, -1.0f);
                                    break;
                                }
                                float2 _8543 = float2(1.5f, 1.0f) / _8293;
                                _8460 = float3((clamp(((_8464.xy * float2(0.5f, -0.5f)) / _8464.z.xx) + 0.5f.xx, _8543, 1.0f.xx - _8543) + float2(float(_8462 - 3 * (_8462 / 3)), float(_8462 / 3))) * float2(0.3333333432674407958984375f, 0.5f), (_8532 / (_8532 - _8530)) * (1.0f - (_8530 / _8464.z)));
                                break;
                            } while(false);
                            _8281 = _8460;
                            if (_8460.z < 0.0f)
                            {
                                _8280 = 1.0f;
                                break;
                            }
                        }
                        else
                        {
                            float4 _8298 = mul(_8264, float4(input_worldPosition, 1.0f));
                            float _8300 = _8298.w;
                            _8281 = _8298.xyz / _8300.xxx;
                            if (_8300 <= 0.0f)
                            {
                                _8282 = true;
                            }
                            else
                            {
                                _8282 = abs(_8281.x) > 1.0f;
                            }
                            if (_8282)
                            {
                                _8282 = true;
                            }
                            else
                            {
                                _8282 = abs(_8281.y) > 1.0f;
                            }
                            if (_8282)
                            {
                                _8282 = true;
                            }
                            else
                            {
                                _8282 = _8281.z < 0.0f;
                            }
                            if (_8282)
                            {
                                _8282 = true;
                            }
                            else
                            {
                                _8282 = _8281.z > 1.0f;
                            }
                            if (_8282)
                            {
                                _8280 = 1.0f;
                                break;
                            }
                            float3 _8336 = _8281;
                            float2 _8340 = (_8336.xy * float2(0.5f, -0.5f)) + 0.5f.xx;
                            float3 _9651 = _8336;
                            _9651.x = _8340.x;
                            _9651.y = _8340.y;
                            _8281 = _9651;
                        }
                        if (draw_boundShadow.data[_3642].z == 3.0f)
                        {
                            _8283 = 1;
                        }
                        else
                        {
                            _8283 = 0;
                        }
                        int _8360 = -_8283;
                        int _8284 = _8360;
                        float _8285 = 0.0f;
                        for (;;)
                        {
                            if (!(_8284 <= _8283))
                            {
                                break;
                            }
                            int _8286 = _8360;
                            for (;;)
                            {
                                if (!(_8286 <= _8283))
                                {
                                    break;
                                }
                                float2 _8393 = draw_boundShadow.data[_3676].xy + (clamp((_8281.xy * _8293) + float2(float(_8286), float(_8284)), 0.5f.xx, _8293 - 0.5f.xx) / _8278);
                                float _8395 = _8393.y;
                                _8393.y = lerp(_8395, 1.0f - _8395, draw_options.z);
                                if ((_8281.z - draw_boundShadow.data[_3642].x) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _8393, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                                {
                                    _8288 = 1.0f;
                                }
                                else
                                {
                                    _8288 = 0.0f;
                                }
                                _8286++;
                                _8285 += _8288;
                                continue;
                            }
                            _8284++;
                            continue;
                        }
                        float _8428 = _8285;
                        if (_8283 == 1)
                        {
                            _8285 = 9.0f;
                        }
                        else
                        {
                            _8285 = 1.0f;
                        }
                        _8280 = 1.0f - ((draw_boundShadow.data[_3642].y * _8428) / _8285);
                        break;
                    } while(false);
                    occlusion_1 = occlusion * _8280;
                }
                else
                {
                    occlusion_1 = occlusion;
                }
            }
            float3 radiance = ((draw_environment.data[_3555].xyz * gain) * gain) * occlusion_1;
            float3 direction = rgb / _3537.xxx;
            if (draw_physical.x > 0.0f)
            {
                do
                {
                    float _9134 = max(dot(normal, direction), 0.0f);
                    if (_9134 <= 0.0f)
                    {
                        _9129 = 0.0f.xxx;
                        break;
                    }
                    float _9139 = max(dot(normal, eye), 0.001000000047497451305389404296875f);
                    float3 _9140 = eye + direction;
                    float3 _9144 = _9140 * rsqrt(max(dot(_9140, _9140), 9.9999999747524270787835121154785e-07f));
                    float _9146 = max(dot(normal, _9144), 0.0f);
                    float _9149 = max(roughness, 0.0900000035762786865234375f);
                    float _9152 = ((_9149 * _9149) * _9149) * _9149;
                    float _9156 = ((_9146 * _9146) * (_9152 - 1.0f)) + 1.0f;
                    float _9161 = 1.0f - _9152;
                    float3 _9175 = lerp(0.039999999105930328369140625f.xxx, albedo, metallic.xxx);
                    float3 _9180 = _9175 + ((1.0f.xxx - _9175) * pow(1.0f - clamp(dot(eye, _9144), 0.0f, 1.0f), 5.0f));
                    _9129 = (((((1.0f.xxx - _9180) * albedo) * (1.0f - metallic)) * 0.3183098733425140380859375f.xxx) + ((_9180 * (_9152 / ((3.1415927410125732421875f * _9156) * _9156))) * (0.5f / max((_9134 * sqrt(((_9139 * _9139) * _9161) + _9152)) + (_9139 * sqrt(((_9134 * _9134) * _9161) + _9152)), 9.9999997473787516355514526367188e-06f)))) * _9134;
                    break;
                } while(false);
                reflected += (radiance * _9129);
            }
            else
            {
                light += (radiance * max(dot(normal, direction), 0.0f));
            }
            radius++;
            continue;
        }
        int _4037 = min(int(draw_clusterParams.x + 0.5f), 248);
        if (_4037 > 0)
        {
            uint _9199_dummy_parameter;
            int _4062 = max(int(float2(_9680, float(spvTextureSize(clusterDataImage, uint(0), _9199_dummy_parameter).y)).y + 0.5f), 1);
            if (draw_clusterGridParams.w > 0.5f)
            {
                int _4073 = max(int(draw_clusterGridParams.x + 0.5f), 1);
                int _4078 = max(int(draw_clusterGridParams.y + 0.5f), 1);
                int _4083 = max(int(draw_clusterGridParams.z + 0.5f), 1);
                float2 ndc = input_currClip.xy / max(abs(input_currClip.w), 9.9999999747524270787835121154785e-07f).xx;
                int clusterIdx = ((clamp(int(floor((log(max(-dot(draw_clusterViewZ, float4(input_worldPosition, 1.0f)), draw_clusterDepthParams.x) / max(draw_clusterDepthParams.x, 9.9999999747524270787835121154785e-07f)) * draw_clusterDepthParams.y) * float(_4083))), 0, _4083 - 1) * (_4073 * _4078)) + (clamp(int(floor(((ndc.y * 0.5f) + 0.5f) * float(_4078))), 0, _4078 - 1) * _4073)) + clamp(int(floor(((ndc.x * 0.5f) + 0.5f) * float(_4073))), 0, _4073 - 1);
                uint _9377_dummy_parameter;
                if (draw_clusterDepthParams.z > 0.5f)
                {
                    y = (max(int(float2(_9680, float(spvTextureSize(clusterGridImage, uint(0), _9377_dummy_parameter).y)).y + 0.5f), 1) - 1) - clusterIdx;
                }
                else
                {
                    y = clusterIdx;
                }
                int _4180 = min(int(clusterGridImage.Load(int3(int2(0, y), 0)).x + 0.5f), 64);
                x = 0;
                int _9386;
                float3 _9387;
                bool _9388;
                float _9389;
                float _9472;
                float3 _9485;
                for (;;)
                {
                    if (!(x < 64))
                    {
                        break;
                    }
                    if (x >= _4180)
                    {
                        break;
                    }
                    float4 _sampled_4 = clusterGridImage.Load(int3(int2(1 + (x >> 2), y), 0));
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
                    int e = int(rawIdx + 0.5f);
                    if (e >= 0)
                    {
                        directionalShadow = e < _4037;
                    }
                    else
                    {
                        directionalShadow = false;
                    }
                    if (directionalShadow)
                    {
                        do
                        {
                            if (draw_clusterParams.y > 0.5f)
                            {
                                _9386 = (_4062 - 1) - e;
                            }
                            else
                            {
                                _9386 = e;
                            }
                            float4 _9405 = clusterDataImage.Load(int3(int2(0, _9386), 0));
                            float4 _9411 = clusterDataImage.Load(int3(int2(1, _9386), 0));
                            float4 _9417 = clusterDataImage.Load(int3(int2(2, _9386), 0));
                            float _9419 = _9405.w;
                            bool _9420 = _9419 > 0.0f;
                            if (_9420)
                            {
                                _9387 = _9405.xyz - input_worldPosition;
                            }
                            else
                            {
                                _9387 = _9405.xyz;
                            }
                            float _9429 = max(length(_9387), 9.9999999747524270787835121154785e-07f);
                            if (_9420)
                            {
                                _9388 = _9429 >= _9419;
                            }
                            else
                            {
                                _9388 = false;
                            }
                            if (_9388)
                            {
                                break;
                            }
                            if (_9420)
                            {
                                _9389 = max(1.0f - (_9429 / _9419), 0.0f);
                            }
                            else
                            {
                                _9389 = 1.0f;
                            }
                            float3 _9445 = _9387 / _9429.xxx;
                            float3 _9446 = _9417.xyz;
                            if (dot(_9446, _9446) > 0.0f)
                            {
                                _9472 = smoothstep(_9417.w, _9411.w, dot(-_9445, _9446));
                            }
                            else
                            {
                                _9472 = 1.0f;
                            }
                            float _9451 = _9389 * _9472;
                            float3 _9454 = (_9411.xyz * _9451) * _9451;
                            if (draw_physical.x > 0.0f)
                            {
                                do
                                {
                                    float _9490 = max(dot(normal, _9445), 0.0f);
                                    if (_9490 <= 0.0f)
                                    {
                                        _9485 = 0.0f.xxx;
                                        break;
                                    }
                                    float _9495 = max(dot(normal, eye), 0.001000000047497451305389404296875f);
                                    float3 _9496 = eye + _9445;
                                    float3 _9500 = _9496 * rsqrt(max(dot(_9496, _9496), 9.9999999747524270787835121154785e-07f));
                                    float _9502 = max(dot(normal, _9500), 0.0f);
                                    float _9505 = max(roughness, 0.0900000035762786865234375f);
                                    float _9508 = ((_9505 * _9505) * _9505) * _9505;
                                    float _9512 = ((_9502 * _9502) * (_9508 - 1.0f)) + 1.0f;
                                    float _9517 = 1.0f - _9508;
                                    float3 _9531 = lerp(0.039999999105930328369140625f.xxx, albedo, metallic.xxx);
                                    float3 _9536 = _9531 + ((1.0f.xxx - _9531) * pow(1.0f - clamp(dot(eye, _9500), 0.0f, 1.0f), 5.0f));
                                    _9485 = (((((1.0f.xxx - _9536) * albedo) * (1.0f - metallic)) * 0.3183098733425140380859375f.xxx) + ((_9536 * (_9508 / ((3.1415927410125732421875f * _9512) * _9512))) * (0.5f / max((_9490 * sqrt(((_9495 * _9495) * _9517) + _9508)) + (_9495 * sqrt(((_9490 * _9490) * _9517) + _9508)), 9.9999997473787516355514526367188e-06f)))) * _9490;
                                    break;
                                } while(false);
                                reflected += (_9454 * _9485);
                            }
                            else
                            {
                                light += (_9454 * max(dot(normal, _9445), 0.0f));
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
                int _9208;
                float3 _9209;
                bool _9210;
                float _9211;
                float _9294;
                float3 _9307;
                for (;;)
                {
                    if (!(y < 248))
                    {
                        break;
                    }
                    if (y >= _4037)
                    {
                        break;
                    }
                    do
                    {
                        if (draw_clusterParams.y > 0.5f)
                        {
                            _9208 = (_4062 - 1) - y;
                        }
                        else
                        {
                            _9208 = y;
                        }
                        float4 _9227 = clusterDataImage.Load(int3(int2(0, _9208), 0));
                        float4 _9233 = clusterDataImage.Load(int3(int2(1, _9208), 0));
                        float4 _9239 = clusterDataImage.Load(int3(int2(2, _9208), 0));
                        float _9241 = _9227.w;
                        bool _9242 = _9241 > 0.0f;
                        if (_9242)
                        {
                            _9209 = _9227.xyz - input_worldPosition;
                        }
                        else
                        {
                            _9209 = _9227.xyz;
                        }
                        float _9251 = max(length(_9209), 9.9999999747524270787835121154785e-07f);
                        if (_9242)
                        {
                            _9210 = _9251 >= _9241;
                        }
                        else
                        {
                            _9210 = false;
                        }
                        if (_9210)
                        {
                            break;
                        }
                        if (_9242)
                        {
                            _9211 = max(1.0f - (_9251 / _9241), 0.0f);
                        }
                        else
                        {
                            _9211 = 1.0f;
                        }
                        float3 _9267 = _9209 / _9251.xxx;
                        float3 _9268 = _9239.xyz;
                        if (dot(_9268, _9268) > 0.0f)
                        {
                            _9294 = smoothstep(_9239.w, _9233.w, dot(-_9267, _9268));
                        }
                        else
                        {
                            _9294 = 1.0f;
                        }
                        float _9273 = _9211 * _9294;
                        float3 _9276 = (_9233.xyz * _9273) * _9273;
                        if (draw_physical.x > 0.0f)
                        {
                            do
                            {
                                float _9312 = max(dot(normal, _9267), 0.0f);
                                if (_9312 <= 0.0f)
                                {
                                    _9307 = 0.0f.xxx;
                                    break;
                                }
                                float _9317 = max(dot(normal, eye), 0.001000000047497451305389404296875f);
                                float3 _9318 = eye + _9267;
                                float3 _9322 = _9318 * rsqrt(max(dot(_9318, _9318), 9.9999999747524270787835121154785e-07f));
                                float _9324 = max(dot(normal, _9322), 0.0f);
                                float _9327 = max(roughness, 0.0900000035762786865234375f);
                                float _9330 = ((_9327 * _9327) * _9327) * _9327;
                                float _9334 = ((_9324 * _9324) * (_9330 - 1.0f)) + 1.0f;
                                float _9339 = 1.0f - _9330;
                                float3 _9353 = lerp(0.039999999105930328369140625f.xxx, albedo, metallic.xxx);
                                float3 _9358 = _9353 + ((1.0f.xxx - _9353) * pow(1.0f - clamp(dot(eye, _9322), 0.0f, 1.0f), 5.0f));
                                _9307 = (((((1.0f.xxx - _9358) * albedo) * (1.0f - metallic)) * 0.3183098733425140380859375f.xxx) + ((_9358 * (_9330 / ((3.1415927410125732421875f * _9334) * _9334))) * (0.5f / max((_9312 * sqrt(((_9317 * _9317) * _9339) + _9330)) + (_9317 * sqrt(((_9312 * _9312) * _9339) + _9330)), 9.9999997473787516355514526367188e-06f)))) * _9312;
                                break;
                            } while(false);
                            reflected += (_9276 * _9307);
                        }
                        else
                        {
                            light += (_9276 * max(dot(normal, _9267), 0.0f));
                        }
                        break;
                    } while(false);
                    y++;
                    continue;
                }
            }
        }
        if (draw_material.z > 0.0f)
        {
            rgb = albedo;
        }
        else
        {
            if (draw_physical.x > 0.0f)
            {
                normal = reflected + mappedEmission;
            }
            else
            {
                normal = albedo * light;
            }
            rgb = normal;
        }
        float fog = (draw_environment.data[1].w * length(input_worldPosition - draw_environment.data[2].xyz)) * exp(clamp((-(input_worldPosition.y - draw_environment.data[3].x)) * draw_environment.data[2].w, -20.0f, 20.0f));
        float3 fogOffset = input_worldPosition - draw_environment.data[2].xyz;
        float3 _4444 = fogOffset / max(length(fogOffset), 9.9999999747524270787835121154785e-07f).xxx;
        float3 sun;
        if (draw_environment.data[3].y > 0.0f)
        {
            radius = 0;
            for (;;)
            {
                bool _297_ladder_break = false;
                do
                {
                    if (!(radius < int(draw_environment.data[0].w)))
                    {
                        sun = draw_environment.data[1].xyz;
                        _297_ladder_break = true;
                        break;
                    }
                    int _4459 = 2 * radius;
                    int _4460 = 4 + _4459;
                    if (draw_environment.data[_4460].w != 0.0f)
                    {
                        break;
                    }
                    if (length(draw_environment.data[22].xyz) > 0.0f)
                    {
                        sun = draw_environment.data[22].xyz;
                    }
                    else
                    {
                        sun = draw_environment.data[_4460].xyz;
                    }
                    float _4498 = draw_environment.data[3].z * draw_environment.data[3].z;
                    sun = draw_environment.data[1].xyz + (((draw_environment.data[5 + _4459].xyz * draw_environment.data[3].y) * (1.0f - _4498)) / pow(max((1.0f + _4498) - ((2.0f * draw_environment.data[3].z) * dot(_4444, normalize(sun))), 9.9999997473787516355514526367188e-05f), 1.5f).xxx);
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
            sun = draw_environment.data[1].xyz;
        }
        float localFog = (draw_environment.data[20].w * length(input_worldPosition - draw_environment.data[2].xyz)) * exp(clamp((-(input_worldPosition.y - draw_environment.data[21].x)) * draw_environment.data[21].y, -20.0f, 20.0f));
        float3 _4551 = lerp(lerp(rgb, sun, (1.0f - exp((-fog) * fog)).xxx), draw_environment.data[20].xyz, (1.0f - exp((-localFog) * localFog)).xxx);
        if (draw_material.x == 4.0f)
        {
            entryPointParam_mesh3dFragment = float4(lerp(1.0f.xxx, _4551, alpha.xxx), alpha);
            break;
        }
        entryPointParam_mesh3dFragment = float4(_4551 * alpha, alpha);
        break;
    } while(false);
}

SPIRV_Cross_Output main(SPIRV_Cross_Input stage_input)
{
    gl_FragCoord = stage_input.gl_FragCoord;
    gl_FragCoord.w = 1.0 / gl_FragCoord.w;
    gl_FrontFacing = stage_input.gl_FrontFacing;
    input_worldPosition = stage_input.input_worldPosition;
    input_worldNormal = stage_input.input_worldNormal;
    input_texcoord = stage_input.input_texcoord;
    input_vertexColor = stage_input.input_vertexColor;
    input_texcoord1 = stage_input.input_texcoord1;
    input_texcoord2 = stage_input.input_texcoord2;
    input_texcoord3 = stage_input.input_texcoord3;
    input_worldTangent = stage_input.input_worldTangent;
    input_currClip = stage_input.input_currClip;
    input_prevClip = stage_input.input_prevClip;
    frag_main();
    SPIRV_Cross_Output stage_output;
    stage_output.entryPointParam_mesh3dFragment = entryPointParam_mesh3dFragment;
    return stage_output;
}
