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

static float _9409;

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
    bool _5103 = false;
    do
    {
        if ((dot(draw_clipPlane.xyz, input_worldPosition) + draw_clipPlane.w) < 0.0f)
        {
            discard;
        }
        float2 _9280 = input_texcoord;
        float2 _9281 = input_texcoord1;
        float2 _9282 = input_texcoord2;
        float2 _9283 = input_texcoord3;
        float2 _4620;
        do
        {
            if (draw_material.w > 2.5f)
            {
                _4620 = _9283;
                break;
            }
            if (draw_material.w > 1.5f)
            {
                _4620 = _9282;
                break;
            }
            if (draw_material.w > 0.5f)
            {
                _4620 = _9281;
                break;
            }
            _4620 = _9280;
            break;
        } while(false);
        float3 _4646 = float3(_4620, 1.0f);
        float _4650 = dot(draw_uvU.xyz, _4646);
        float _4654 = dot(draw_uvV.xyz, _4646);
        float2 _4643;
        if (draw_options.y > 0.0f)
        {
            _4643 = float2(_4650, 1.0f - _4654);
        }
        else
        {
            _4643 = float2(_4650, _4654);
        }
        float4 _sampled = base.Sample(_base_sampler, _4643);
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
            float3 _531 = frac(float3(1.0f, 255.0f, 65025.0f) * clamp(gl_FragCoord.z, 0.0f, 0.999999940395355224609375f));
            float2 _537 = _531.xy - (_531.yz * 0.0039215688593685626983642578125f.xx);
            float3 _9339 = _531;
            _9339.x = _537.x;
            _9339.y = _537.y;
            entryPointParam_mesh3dFragment = float4(_9339, 1.0f);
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
            uint _4672_dummy_parameter;
            uint2 _4672 = spvTextureSize(sceneDepthImage, uint(0), _4672_dummy_parameter);
            float4 _sampled_1 = sceneDepthImage.Load(int3(int3(clamp(int2(floor(gl_FragCoord.xy)), int2(0, 0), int2(float2(float(_4672.x), float(_4672.y))) - int2(1, 1)), 0).xy, 0));
            float sceneD = _sampled_1.x;
            if (sceneD < 1.0f)
            {
                float2 _681 = ((gl_FragCoord.xy * draw_sceneDepthParams.xy) * 2.0f) - 1.0f.xx;
                _681.y = _681.y * draw_sceneDepthParams.w;
                float4 _695 = mul(draw_inverseViewProjection, float4(_681, sceneD, 1.0f));
                alpha *= smoothstep(0.0f, draw_sceneDepthParams.z, length((_695.xyz / _695.w.xxx) - input_worldPosition));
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
            float4 _9345 = texel;
            _9345.x = normal.x;
            _9345.y = normal.y;
            _9345.z = normal.z;
            texel = _9345;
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
            float _4699 = abs(draw_mapFlags.x) - 1.0f;
            float2 _9288 = input_texcoord;
            float2 _9289 = input_texcoord1;
            float2 _9290 = input_texcoord2;
            float2 _9291 = input_texcoord3;
            float2 _4701;
            do
            {
                if (_4699 > 2.5f)
                {
                    _4701 = _9291;
                    break;
                }
                if (_4699 > 1.5f)
                {
                    _4701 = _9290;
                    break;
                }
                if (_4699 > 0.5f)
                {
                    _4701 = _9289;
                    break;
                }
                _4701 = _9288;
                break;
            } while(false);
            float2 _4724;
            if (draw_mapFlags.x < 0.0f)
            {
                _4724 = float2(_4701.x, 1.0f - _4701.y);
            }
            else
            {
                _4724 = _4701;
            }
            float4 _sampled_2 = metallicRoughnessMap.Sample(_metallicRoughnessMap_sampler, _4724);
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
            float _4739 = abs(draw_mapFlags.y) - 1.0f;
            float2 _9296 = input_texcoord;
            float2 _9297 = input_texcoord1;
            float2 _9298 = input_texcoord2;
            float2 _9299 = input_texcoord3;
            float2 _4741;
            do
            {
                if (_4739 > 2.5f)
                {
                    _4741 = _9299;
                    break;
                }
                if (_4739 > 1.5f)
                {
                    _4741 = _9298;
                    break;
                }
                if (_4739 > 0.5f)
                {
                    _4741 = _9297;
                    break;
                }
                _4741 = _9296;
                break;
            } while(false);
            float2 _4764;
            if (draw_mapFlags.y < 0.0f)
            {
                _4764 = float2(_4741.x, 1.0f - _4741.y);
            }
            else
            {
                _4764 = _4741;
            }
            float4 _sampled_3 = normalMap.Sample(_normalMap_sampler, _4764);
            float3 encoded = _sampled_3.xyz;
            if (draw_probeGrid.w > 0.5f)
            {
                float3 _4875;
                do
                {
                    float3 _4884 = input_worldTangent.xyz - (normal * dot(normal, input_worldTangent.xyz));
                    float _4885 = dot(_4884, _4884);
                    if (_4885 < 9.9999999600419720025001879548654e-13f)
                    {
                        _4875 = normal;
                        break;
                    }
                    float3 _4890 = _4884 * rsqrt(_4885);
                    float _4876;
                    if (input_worldTangent.w < 0.0f)
                    {
                        _4876 = -1.0f;
                    }
                    else
                    {
                        _4876 = 1.0f;
                    }
                    float3 _4901 = (encoded * 2.0f) - 1.0f.xxx;
                    float3 _4911 = ((_4890 * (_4901.x * draw_physical.w)) + ((cross(normal, _4890) * _4876) * (_4901.y * draw_physical.w))) + (normal * _4901.z);
                    float3 _4877;
                    if (dot(_4911, _4911) > 9.9999999600419720025001879548654e-13f)
                    {
                        _4877 = normalize(_4911);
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
                float3 _4778 = ddx(input_worldPosition);
                float3 _4785 = ddy(input_worldPosition);
                float3 _4782 = -_4785;
                float2 _4788 = ddx(_4741);
                float2 _4795 = ddy(_4741);
                float2 _4792 = -_4795;
                float3 _4797;
                do
                {
                    float _4803 = _4788.x;
                    float _4804 = _4792.y;
                    float _4806 = _4788.y;
                    float _4807 = _4792.x;
                    float _4809 = (_4803 * _4804) - (_4806 * _4807);
                    if (abs(_4809) < 9.999999717180685365747194737196e-10f)
                    {
                        _4797 = normal;
                        break;
                    }
                    float _4862;
                    if (_4809 > 0.0f)
                    {
                        _4862 = 1.0f;
                    }
                    else
                    {
                        if (_4809 < 0.0f)
                        {
                            _4862 = -1.0f;
                        }
                        else
                        {
                            _4862 = 0.0f;
                        }
                    }
                    float3 _4818 = ((_4778 * _4804) - (_4782 * _4806)) * _4862;
                    float3 _4821 = _4818 - (normal * dot(normal, _4818));
                    float _4822 = dot(_4821, _4821);
                    if (_4822 < 9.9999999600419720025001879548654e-13f)
                    {
                        _4797 = normal;
                        break;
                    }
                    float3 _4827 = _4821 * rsqrt(_4822);
                    float3 _4828 = cross(normal, _4827);
                    float _4798;
                    if (dot(_4828, ((_4782 * _4803) - (_4778 * _4807)) * _4862) < 0.0f)
                    {
                        _4798 = -1.0f;
                    }
                    else
                    {
                        _4798 = 1.0f;
                    }
                    float3 _4842 = (encoded * 2.0f) - 1.0f.xxx;
                    float3 _4852 = ((_4827 * (_4842.x * draw_physical.w)) + ((_4828 * _4798) * (_4842.y * draw_physical.w))) + (normal * _4842.z);
                    float3 _4799;
                    if (dot(_4852, _4852) > 9.9999999600419720025001879548654e-13f)
                    {
                        _4799 = normalize(_4852);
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
        if (draw_shadow.z == 4.0f)
        {
            entryPointParam_mesh3dFragment = float4((normal * 0.5f) + 0.5f.xxx, roughness);
            break;
        }
        float ambientOcclusion;
        if (draw_mapFlags.z != 0.0f)
        {
            float _4924 = abs(draw_mapFlags.z) - 1.0f;
            float2 _9304 = input_texcoord;
            float2 _9305 = input_texcoord1;
            float2 _9306 = input_texcoord2;
            float2 _9307 = input_texcoord3;
            float2 _4926;
            do
            {
                if (_4924 > 2.5f)
                {
                    _4926 = _9307;
                    break;
                }
                if (_4924 > 1.5f)
                {
                    _4926 = _9306;
                    break;
                }
                if (_4924 > 0.5f)
                {
                    _4926 = _9305;
                    break;
                }
                _4926 = _9304;
                break;
            } while(false);
            float2 _4949;
            if (draw_mapFlags.z < 0.0f)
            {
                _4949 = float2(_4926.x, 1.0f - _4926.y);
            }
            else
            {
                _4949 = _4926;
            }
            ambientOcclusion = lerp(1.0f, occlusionMap.Sample(_occlusionMap_sampler, _4949).x, draw_emission.w);
        }
        else
        {
            ambientOcclusion = 1.0f;
        }
        float3 mappedEmission;
        if (draw_mapFlags.w != 0.0f)
        {
            float _4964 = abs(draw_mapFlags.w) - 1.0f;
            float2 _9312 = input_texcoord;
            float2 _9313 = input_texcoord1;
            float2 _9314 = input_texcoord2;
            float2 _9315 = input_texcoord3;
            float2 _4966;
            do
            {
                if (_4964 > 2.5f)
                {
                    _4966 = _9315;
                    break;
                }
                if (_4964 > 1.5f)
                {
                    _4966 = _9314;
                    break;
                }
                if (_4964 > 0.5f)
                {
                    _4966 = _9313;
                    break;
                }
                _4966 = _9312;
                break;
            } while(false);
            float2 _4989;
            if (draw_mapFlags.w < 0.0f)
            {
                _4989 = float2(_4966.x, 1.0f - _4966.y);
            }
            else
            {
                _4989 = _4966;
            }
            mappedEmission = draw_emission.xyz * emissiveMap.Sample(_emissiveMap_sampler, _4989).xyz;
        }
        else
        {
            mappedEmission = draw_emission.xyz;
        }
        float3 albedo = (texel.xyz * draw_tint.xyz) * input_vertexColor.xyz;
        int debugView = int(draw_options.w + 0.5f);
        if (debugView != 0)
        {
            float4 _5002;
            do
            {
                if (debugView == 1)
                {
                    _5002 = float4(0.819999992847442626953125f, 0.89999997615814208984375f, 1.0f, 1.0f);
                    break;
                }
                if (debugView == 2)
                {
                    _5002 = float4(albedo * alpha, alpha);
                    break;
                }
                if (debugView == 3)
                {
                    _5002 = float4((normal * 0.5f) + 0.5f.xxx, 1.0f);
                    break;
                }
                if (debugView == 4)
                {
                    float _5033 = exp(length(input_worldPosition - draw_environment.data[2].xyz) * (-0.039999999105930328369140625f));
                    _5002 = float4(_5033, _5033, _5033, 1.0f);
                    break;
                }
                if (debugView == 5)
                {
                    _5002 = float4(0.10999999940395355224609375f, 0.04500000178813934326171875f, 0.017999999225139617919921875f, 0.10999999940395355224609375f);
                    break;
                }
                float4x4 _5094 = transpose(float4x4(draw_cascadeShadow.data[0], draw_cascadeShadow.data[1], draw_cascadeShadow.data[2], draw_cascadeShadow.data[3]));
                float4x4 _5098 = transpose(float4x4(draw_cascadeShadow.data[4], draw_cascadeShadow.data[5], draw_cascadeShadow.data[6], draw_cascadeShadow.data[7]));
                float4x4 _5102 = transpose(float4x4(draw_cascadeShadow.data[8], draw_cascadeShadow.data[9], draw_cascadeShadow.data[10], draw_cascadeShadow.data[11]));
                _5103 = false;
                int _5104;
                do
                {
                    int _5115 = int(draw_cascadeShadow.data[13].x);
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
                        float4 _5143 = mul(_5106, float4(input_worldPosition, 1.0f));
                        float _5145 = _5143.w;
                        float3 _5147 = _5143.xyz / _5145.xxx;
                        if (_5145 > 0.0f)
                        {
                            _5107 = abs(_5147.x) <= 1.0f;
                        }
                        else
                        {
                            _5107 = false;
                        }
                        if (_5107)
                        {
                            _5108 = abs(_5147.y) <= 1.0f;
                        }
                        else
                        {
                            _5108 = false;
                        }
                        if (_5108)
                        {
                            _5109 = _5147.z >= 0.0f;
                        }
                        else
                        {
                            _5109 = false;
                        }
                        if (_5109)
                        {
                            _5110 = _5147.z <= 1.0f;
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
                    _5003 = float3(1.0f, 0.25f, 0.20000000298023223876953125f);
                }
                else
                {
                    if (_5104 == 1)
                    {
                        _5003 = float3(0.25f, 1.0f, 0.300000011920928955078125f);
                    }
                    else
                    {
                        if (_5104 == 2)
                        {
                            _5003 = float3(0.300000011920928955078125f, 0.449999988079071044921875f, 1.0f);
                        }
                        else
                        {
                            _5003 = 0.5f.xxx;
                        }
                    }
                }
                _5002 = float4(_5003 * ((dot(albedo, float3(0.2989999949932098388671875f, 0.58700001239776611328125f, 0.114000000059604644775390625f)) * 0.5f) + 0.5f), 1.0f);
                break;
            } while(false);
            entryPointParam_mesh3dFragment = _5002;
            break;
        }
        float3 toEye = draw_environment.data[2].xyz - input_worldPosition;
        float3 eye = toEye * rsqrt(max(dot(toEye, toEye), 9.9999999747524270787835121154785e-07f));
        float3 _5191 = normal * normal;
        float3 _5188;
        if (normal.x >= 0.0f)
        {
            _5188 = draw_diffuseProbe.data[0].xyz;
        }
        else
        {
            _5188 = draw_diffuseProbe.data[1].xyz;
        }
        float3 _5198 = _5188;
        if (normal.y >= 0.0f)
        {
            _5188 = draw_diffuseProbe.data[2].xyz;
        }
        else
        {
            _5188 = draw_diffuseProbe.data[3].xyz;
        }
        float3 _5206 = _5188;
        if (normal.z >= 0.0f)
        {
            _5188 = draw_diffuseProbe.data[4].xyz;
        }
        else
        {
            _5188 = draw_diffuseProbe.data[5].xyz;
        }
        float3 probe;
        float3 light;
        if (draw_lightmap.x != 0.0f)
        {
            float2 _9320 = input_texcoord;
            float2 _9321 = input_texcoord1;
            float2 _9322 = input_texcoord2;
            float2 _9323 = input_texcoord3;
            float _6292 = abs(draw_lightmap.x) - 1.0f;
            float2 _6294;
            do
            {
                if (_6292 > 2.5f)
                {
                    _6294 = _9323;
                    break;
                }
                if (_6292 > 1.5f)
                {
                    _6294 = _9322;
                    break;
                }
                if (_6292 > 0.5f)
                {
                    _6294 = _9321;
                    break;
                }
                _6294 = _9320;
                break;
            } while(false);
            float2 _6278 = (_6294 * draw_lightmapRect.xy) + draw_lightmapRect.zw;
            float2 _6317;
            if (draw_lightmap.x < 0.0f)
            {
                _6317 = float2(_6278.x, 1.0f - _6278.y);
            }
            else
            {
                _6317 = _6278;
            }
            probe = 0.0f.xxx;
            light = lightmapImage.Sample(_lightmapImage_sampler, _6317).xyz * draw_lightmap.y;
        }
        else
        {
            if (draw_probeBoundsMin.w > 0.5f)
            {
                int _5248 = max(int(draw_probeGrid.x + 0.5f), 1);
                int _5252 = max(int(draw_probeGrid.y + 0.5f), 1);
                int _5261 = max(int(draw_probeBoundsMax.w + 0.5f), 1) - 1;
                int _5263 = _5248 - 1;
                int _5265 = _5252 - 1;
                float3 _5268 = clamp((input_worldPosition - draw_probeBoundsMin.xyz) / max(draw_probeBoundsMax.xyz - draw_probeBoundsMin.xyz, 9.9999997473787516355514526367188e-06f.xxx), 0.0f.xxx, 1.0f.xxx) * float3(float(_5261), float(_5263), float(_5265));
                int _5272 = clamp(int(floor(_5268.x)), 0, _5261);
                int _5276 = clamp(int(floor(_5268.y)), 0, _5263);
                int _5280 = clamp(int(floor(_5268.z)), 0, _5265);
                int _5282 = min((_5272 + 1), _5261);
                int _5284 = min((_5276 + 1), _5263);
                int _5286 = min((_5280 + 1), _5265);
                float3 _5291 = _5268 - float3(float(_5272), float(_5276), float(_5280));
                int _5317 = (_5280 * _5248) + _5276;
                int _5313;
                if (draw_probeGrid.z > 0.5f)
                {
                    _5313 = ((_5248 * _5252) - 1) - _5317;
                }
                else
                {
                    _5313 = _5317;
                }
                int _5325 = _5272 * 7;
                float4 _5330 = probeVolumeImage.Load(int3(int2(_5325, _5313), 0));
                float4 _5337 = probeVolumeImage.Load(int3(int2(_5325 + 1, _5313), 0));
                float4 _5344 = probeVolumeImage.Load(int3(int2(_5325 + 2, _5313), 0));
                float4 _5351 = probeVolumeImage.Load(int3(int2(_5325 + 3, _5313), 0));
                float4 _5358 = probeVolumeImage.Load(int3(int2(_5325 + 4, _5313), 0));
                float4 _5365 = probeVolumeImage.Load(int3(int2(_5325 + 5, _5313), 0));
                float _5401 = 1.09254801273345947265625f * normal.x;
                float3 _5431 = max(((((((((_5330.xyz * 0.2820949852466583251953125f) + (float3(_5330.w, _5337.xy) * (0.48860299587249755859375f * normal.y))) + (float3(_5337.zw, _5344.x) * (0.48860299587249755859375f * normal.z))) + (_5344.yzw * (0.48860299587249755859375f * normal.x))) + (_5351.xyz * (_5401 * normal.y))) + (float3(_5351.w, _5358.xy) * ((1.09254801273345947265625f * normal.y) * normal.z))) + (float3(_5358.zw, _5365.x) * (0.3153919875621795654296875f * (((3.0f * normal.z) * normal.z) - 1.0f)))) + (_5365.yzw * (_5401 * normal.z))) + (probeVolumeImage.Load(int3(int2(_5325 + 6, _5313), 0)).xyz * (0.546274006366729736328125f * ((normal.x * normal.x) - (normal.y * normal.y)))), 0.0f.xxx);
                int _5436 = (_5280 * _5248) + _5276;
                int _5432;
                if (draw_probeGrid.z > 0.5f)
                {
                    _5432 = ((_5248 * _5252) - 1) - _5436;
                }
                else
                {
                    _5432 = _5436;
                }
                int _5444 = _5282 * 7;
                float4 _5449 = probeVolumeImage.Load(int3(int2(_5444, _5432), 0));
                float4 _5456 = probeVolumeImage.Load(int3(int2(_5444 + 1, _5432), 0));
                float4 _5463 = probeVolumeImage.Load(int3(int2(_5444 + 2, _5432), 0));
                float4 _5470 = probeVolumeImage.Load(int3(int2(_5444 + 3, _5432), 0));
                float4 _5477 = probeVolumeImage.Load(int3(int2(_5444 + 4, _5432), 0));
                float4 _5484 = probeVolumeImage.Load(int3(int2(_5444 + 5, _5432), 0));
                float _5520 = 1.09254801273345947265625f * normal.x;
                float3 _5550 = max(((((((((_5449.xyz * 0.2820949852466583251953125f) + (float3(_5449.w, _5456.xy) * (0.48860299587249755859375f * normal.y))) + (float3(_5456.zw, _5463.x) * (0.48860299587249755859375f * normal.z))) + (_5463.yzw * (0.48860299587249755859375f * normal.x))) + (_5470.xyz * (_5520 * normal.y))) + (float3(_5470.w, _5477.xy) * ((1.09254801273345947265625f * normal.y) * normal.z))) + (float3(_5477.zw, _5484.x) * (0.3153919875621795654296875f * (((3.0f * normal.z) * normal.z) - 1.0f)))) + (_5484.yzw * (_5520 * normal.z))) + (probeVolumeImage.Load(int3(int2(_5444 + 6, _5432), 0)).xyz * (0.546274006366729736328125f * ((normal.x * normal.x) - (normal.y * normal.y)))), 0.0f.xxx);
                int _5555 = (_5280 * _5248) + _5284;
                int _5551;
                if (draw_probeGrid.z > 0.5f)
                {
                    _5551 = ((_5248 * _5252) - 1) - _5555;
                }
                else
                {
                    _5551 = _5555;
                }
                int _5563 = _5272 * 7;
                float4 _5568 = probeVolumeImage.Load(int3(int2(_5563, _5551), 0));
                float4 _5575 = probeVolumeImage.Load(int3(int2(_5563 + 1, _5551), 0));
                float4 _5582 = probeVolumeImage.Load(int3(int2(_5563 + 2, _5551), 0));
                float4 _5589 = probeVolumeImage.Load(int3(int2(_5563 + 3, _5551), 0));
                float4 _5596 = probeVolumeImage.Load(int3(int2(_5563 + 4, _5551), 0));
                float4 _5603 = probeVolumeImage.Load(int3(int2(_5563 + 5, _5551), 0));
                float _5639 = 1.09254801273345947265625f * normal.x;
                float3 _5669 = max(((((((((_5568.xyz * 0.2820949852466583251953125f) + (float3(_5568.w, _5575.xy) * (0.48860299587249755859375f * normal.y))) + (float3(_5575.zw, _5582.x) * (0.48860299587249755859375f * normal.z))) + (_5582.yzw * (0.48860299587249755859375f * normal.x))) + (_5589.xyz * (_5639 * normal.y))) + (float3(_5589.w, _5596.xy) * ((1.09254801273345947265625f * normal.y) * normal.z))) + (float3(_5596.zw, _5603.x) * (0.3153919875621795654296875f * (((3.0f * normal.z) * normal.z) - 1.0f)))) + (_5603.yzw * (_5639 * normal.z))) + (probeVolumeImage.Load(int3(int2(_5563 + 6, _5551), 0)).xyz * (0.546274006366729736328125f * ((normal.x * normal.x) - (normal.y * normal.y)))), 0.0f.xxx);
                int _5674 = (_5280 * _5248) + _5284;
                int _5670;
                if (draw_probeGrid.z > 0.5f)
                {
                    _5670 = ((_5248 * _5252) - 1) - _5674;
                }
                else
                {
                    _5670 = _5674;
                }
                int _5682 = _5282 * 7;
                float4 _5687 = probeVolumeImage.Load(int3(int2(_5682, _5670), 0));
                float4 _5694 = probeVolumeImage.Load(int3(int2(_5682 + 1, _5670), 0));
                float4 _5701 = probeVolumeImage.Load(int3(int2(_5682 + 2, _5670), 0));
                float4 _5708 = probeVolumeImage.Load(int3(int2(_5682 + 3, _5670), 0));
                float4 _5715 = probeVolumeImage.Load(int3(int2(_5682 + 4, _5670), 0));
                float4 _5722 = probeVolumeImage.Load(int3(int2(_5682 + 5, _5670), 0));
                float _5758 = 1.09254801273345947265625f * normal.x;
                float3 _5788 = max(((((((((_5687.xyz * 0.2820949852466583251953125f) + (float3(_5687.w, _5694.xy) * (0.48860299587249755859375f * normal.y))) + (float3(_5694.zw, _5701.x) * (0.48860299587249755859375f * normal.z))) + (_5701.yzw * (0.48860299587249755859375f * normal.x))) + (_5708.xyz * (_5758 * normal.y))) + (float3(_5708.w, _5715.xy) * ((1.09254801273345947265625f * normal.y) * normal.z))) + (float3(_5715.zw, _5722.x) * (0.3153919875621795654296875f * (((3.0f * normal.z) * normal.z) - 1.0f)))) + (_5722.yzw * (_5758 * normal.z))) + (probeVolumeImage.Load(int3(int2(_5682 + 6, _5670), 0)).xyz * (0.546274006366729736328125f * ((normal.x * normal.x) - (normal.y * normal.y)))), 0.0f.xxx);
                int _5793 = (_5286 * _5248) + _5276;
                int _5789;
                if (draw_probeGrid.z > 0.5f)
                {
                    _5789 = ((_5248 * _5252) - 1) - _5793;
                }
                else
                {
                    _5789 = _5793;
                }
                int _5801 = _5272 * 7;
                float4 _5806 = probeVolumeImage.Load(int3(int2(_5801, _5789), 0));
                float4 _5813 = probeVolumeImage.Load(int3(int2(_5801 + 1, _5789), 0));
                float4 _5820 = probeVolumeImage.Load(int3(int2(_5801 + 2, _5789), 0));
                float4 _5827 = probeVolumeImage.Load(int3(int2(_5801 + 3, _5789), 0));
                float4 _5834 = probeVolumeImage.Load(int3(int2(_5801 + 4, _5789), 0));
                float4 _5841 = probeVolumeImage.Load(int3(int2(_5801 + 5, _5789), 0));
                float _5877 = 1.09254801273345947265625f * normal.x;
                float3 _5907 = max(((((((((_5806.xyz * 0.2820949852466583251953125f) + (float3(_5806.w, _5813.xy) * (0.48860299587249755859375f * normal.y))) + (float3(_5813.zw, _5820.x) * (0.48860299587249755859375f * normal.z))) + (_5820.yzw * (0.48860299587249755859375f * normal.x))) + (_5827.xyz * (_5877 * normal.y))) + (float3(_5827.w, _5834.xy) * ((1.09254801273345947265625f * normal.y) * normal.z))) + (float3(_5834.zw, _5841.x) * (0.3153919875621795654296875f * (((3.0f * normal.z) * normal.z) - 1.0f)))) + (_5841.yzw * (_5877 * normal.z))) + (probeVolumeImage.Load(int3(int2(_5801 + 6, _5789), 0)).xyz * (0.546274006366729736328125f * ((normal.x * normal.x) - (normal.y * normal.y)))), 0.0f.xxx);
                int _5912 = (_5286 * _5248) + _5276;
                int _5908;
                if (draw_probeGrid.z > 0.5f)
                {
                    _5908 = ((_5248 * _5252) - 1) - _5912;
                }
                else
                {
                    _5908 = _5912;
                }
                int _5920 = _5282 * 7;
                float4 _5925 = probeVolumeImage.Load(int3(int2(_5920, _5908), 0));
                float4 _5932 = probeVolumeImage.Load(int3(int2(_5920 + 1, _5908), 0));
                float4 _5939 = probeVolumeImage.Load(int3(int2(_5920 + 2, _5908), 0));
                float4 _5946 = probeVolumeImage.Load(int3(int2(_5920 + 3, _5908), 0));
                float4 _5953 = probeVolumeImage.Load(int3(int2(_5920 + 4, _5908), 0));
                float4 _5960 = probeVolumeImage.Load(int3(int2(_5920 + 5, _5908), 0));
                float _5996 = 1.09254801273345947265625f * normal.x;
                float3 _6026 = max(((((((((_5925.xyz * 0.2820949852466583251953125f) + (float3(_5925.w, _5932.xy) * (0.48860299587249755859375f * normal.y))) + (float3(_5932.zw, _5939.x) * (0.48860299587249755859375f * normal.z))) + (_5939.yzw * (0.48860299587249755859375f * normal.x))) + (_5946.xyz * (_5996 * normal.y))) + (float3(_5946.w, _5953.xy) * ((1.09254801273345947265625f * normal.y) * normal.z))) + (float3(_5953.zw, _5960.x) * (0.3153919875621795654296875f * (((3.0f * normal.z) * normal.z) - 1.0f)))) + (_5960.yzw * (_5996 * normal.z))) + (probeVolumeImage.Load(int3(int2(_5920 + 6, _5908), 0)).xyz * (0.546274006366729736328125f * ((normal.x * normal.x) - (normal.y * normal.y)))), 0.0f.xxx);
                int _6031 = (_5286 * _5248) + _5284;
                int _6027;
                if (draw_probeGrid.z > 0.5f)
                {
                    _6027 = ((_5248 * _5252) - 1) - _6031;
                }
                else
                {
                    _6027 = _6031;
                }
                int _6039 = _5272 * 7;
                float4 _6044 = probeVolumeImage.Load(int3(int2(_6039, _6027), 0));
                float4 _6051 = probeVolumeImage.Load(int3(int2(_6039 + 1, _6027), 0));
                float4 _6058 = probeVolumeImage.Load(int3(int2(_6039 + 2, _6027), 0));
                float4 _6065 = probeVolumeImage.Load(int3(int2(_6039 + 3, _6027), 0));
                float4 _6072 = probeVolumeImage.Load(int3(int2(_6039 + 4, _6027), 0));
                float4 _6079 = probeVolumeImage.Load(int3(int2(_6039 + 5, _6027), 0));
                float _6115 = 1.09254801273345947265625f * normal.x;
                float3 _6145 = max(((((((((_6044.xyz * 0.2820949852466583251953125f) + (float3(_6044.w, _6051.xy) * (0.48860299587249755859375f * normal.y))) + (float3(_6051.zw, _6058.x) * (0.48860299587249755859375f * normal.z))) + (_6058.yzw * (0.48860299587249755859375f * normal.x))) + (_6065.xyz * (_6115 * normal.y))) + (float3(_6065.w, _6072.xy) * ((1.09254801273345947265625f * normal.y) * normal.z))) + (float3(_6072.zw, _6079.x) * (0.3153919875621795654296875f * (((3.0f * normal.z) * normal.z) - 1.0f)))) + (_6079.yzw * (_6115 * normal.z))) + (probeVolumeImage.Load(int3(int2(_6039 + 6, _6027), 0)).xyz * (0.546274006366729736328125f * ((normal.x * normal.x) - (normal.y * normal.y)))), 0.0f.xxx);
                int _6150 = (_5286 * _5248) + _5284;
                int _6146;
                if (draw_probeGrid.z > 0.5f)
                {
                    _6146 = ((_5248 * _5252) - 1) - _6150;
                }
                else
                {
                    _6146 = _6150;
                }
                int _6158 = _5282 * 7;
                float4 _6163 = probeVolumeImage.Load(int3(int2(_6158, _6146), 0));
                float4 _6170 = probeVolumeImage.Load(int3(int2(_6158 + 1, _6146), 0));
                float4 _6177 = probeVolumeImage.Load(int3(int2(_6158 + 2, _6146), 0));
                float4 _6184 = probeVolumeImage.Load(int3(int2(_6158 + 3, _6146), 0));
                float4 _6191 = probeVolumeImage.Load(int3(int2(_6158 + 4, _6146), 0));
                float4 _6198 = probeVolumeImage.Load(int3(int2(_6158 + 5, _6146), 0));
                float _6234 = 1.09254801273345947265625f * normal.x;
                float3 _6264 = max(((((((((_6163.xyz * 0.2820949852466583251953125f) + (float3(_6163.w, _6170.xy) * (0.48860299587249755859375f * normal.y))) + (float3(_6170.zw, _6177.x) * (0.48860299587249755859375f * normal.z))) + (_6177.yzw * (0.48860299587249755859375f * normal.x))) + (_6184.xyz * (_6234 * normal.y))) + (float3(_6184.w, _6191.xy) * ((1.09254801273345947265625f * normal.y) * normal.z))) + (float3(_6191.zw, _6198.x) * (0.3153919875621795654296875f * (((3.0f * normal.z) * normal.z) - 1.0f)))) + (_6198.yzw * (_6234 * normal.z))) + (probeVolumeImage.Load(int3(int2(_6158 + 6, _6146), 0)).xyz * (0.546274006366729736328125f * ((normal.x * normal.x) - (normal.y * normal.y)))), 0.0f.xxx);
                float3 _5301 = _5291.x.xxx;
                float3 _5307 = _5291.y.xxx;
                probe = lerp(lerp(lerp(_5431, _5550, _5301), lerp(_5669, _5788, _5301), _5307), lerp(lerp(_5907, _6026, _5301), lerp(_6145, _6264, _5301), _5307), _5291.z.xxx);
            }
            else
            {
                probe = ((_5198 * _5191.x) + (_5206 * _5191.y)) + (_5188 * _5191.z);
            }
            light = draw_environment.data[0].xyz;
        }
        float3 reflected_2 = (((light + probe) * albedo) * (1.0f - metallic)) * ambientOcclusion;
        float3 reflected;
        if (draw_physical.x > 0.0f)
        {
            if (draw_reflectionOrigin.w > 0.0f)
            {
                float _6487;
                do
                {
                    float3 _6493 = min(input_worldPosition - draw_reflectionBoundsMin.xyz, draw_reflectionBoundsMax.xyz - input_worldPosition);
                    float _6498 = min(min(_6493.x, _6493.y), _6493.z);
                    if (_6498 <= 0.0f)
                    {
                        _6487 = 0.0f;
                        break;
                    }
                    if (draw_reflectionBoundsMax.w <= 9.9999997473787516355514526367188e-06f)
                    {
                        _6487 = 1.0f;
                        break;
                    }
                    _6487 = clamp(_6498 / draw_reflectionBoundsMax.w, 0.0f, 1.0f);
                    break;
                } while(false);
                if (_6487 > 0.0f)
                {
                    uint _6515_dummy_parameter;
                    uint2 _6515 = spvTextureSize(reflectionProbeImage, uint(0), _6515_dummy_parameter);
                    float2 _6522 = float2(float(_6515.x), float(_6515.y));
                    float3 _6523;
                    if (dot(eye, eye) > 0.0f)
                    {
                        _6523 = normalize(reflect(-eye, normal));
                    }
                    else
                    {
                        _6523 = normal;
                    }
                    float3 _6524;
                    if (draw_reflectionBoundsMin.w > 0.5f)
                    {
                        float3 _6604;
                        do
                        {
                            float _6605;
                            if (abs(_6523.x) < 9.9999999747524270787835121154785e-07f)
                            {
                                if (_6523.x < 0.0f)
                                {
                                    _6605 = -9.9999999747524270787835121154785e-07f;
                                }
                                else
                                {
                                    _6605 = 9.9999999747524270787835121154785e-07f;
                                }
                            }
                            else
                            {
                                _6605 = _6523.x;
                            }
                            float _6606;
                            if (abs(_6523.y) < 9.9999999747524270787835121154785e-07f)
                            {
                                if (_6523.y < 0.0f)
                                {
                                    _6606 = -9.9999999747524270787835121154785e-07f;
                                }
                                else
                                {
                                    _6606 = 9.9999999747524270787835121154785e-07f;
                                }
                            }
                            else
                            {
                                _6606 = _6523.y;
                            }
                            float _6607;
                            if (abs(_6523.z) < 9.9999999747524270787835121154785e-07f)
                            {
                                if (_6523.z < 0.0f)
                                {
                                    _6607 = -9.9999999747524270787835121154785e-07f;
                                }
                                else
                                {
                                    _6607 = 9.9999999747524270787835121154785e-07f;
                                }
                            }
                            else
                            {
                                _6607 = _6523.z;
                            }
                            float3 _6645 = float3(_6605, _6606, _6607);
                            float3 _6650 = max((draw_reflectionBoundsMin.xyz - input_worldPosition) / _6645, (draw_reflectionBoundsMax.xyz - input_worldPosition) / _6645);
                            float _6655 = min(min(_6650.x, _6650.y), _6650.z);
                            if (_6655 <= 0.0f)
                            {
                                _6604 = _6523;
                                break;
                            }
                            float3 _6661 = (input_worldPosition + (_6523 * _6655)) - draw_reflectionOrigin.xyz;
                            float3 _6608;
                            if (dot(_6661, _6661) > 1.0000000133514319600180897396058e-10f)
                            {
                                _6608 = normalize(_6661);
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
                    if (abs(_6524.y) < 0.89999997615814208984375f)
                    {
                        _6525 = float3(0.0f, 1.0f, 0.0f);
                    }
                    else
                    {
                        _6525 = float3(1.0f, 0.0f, 0.0f);
                    }
                    float3 _6557 = normalize(cross(_6525, _6524));
                    float _6560 = roughness * roughness;
                    float2 _6671;
                    if (draw_clusterParams.z > 0.5f)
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
                            bool _6758 = _6524.x >= 0.0f;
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
                            _6702 = float2(_6701, -_6524.y) / max(_6706, 9.9999999747524270787835121154785e-07f).xx;
                        }
                        else
                        {
                            float _6716 = _6705.z;
                            if (_6707 >= _6716)
                            {
                                bool _6739 = _6524.y >= 0.0f;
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
                                _6702 = float2(_6524.x, _6701) / max(_6707, 9.9999999747524270787835121154785e-07f).xx;
                            }
                            else
                            {
                                bool _6720 = _6524.z >= 0.0f;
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
                                _6702 = float2(_6701, -_6524.y) / max(_6716, 9.9999999747524270787835121154785e-07f).xx;
                            }
                        }
                        float2 _6778 = 0.5f.xx / max(_6522 * float2(0.3333333432674407958984375f, 0.5f), 1.0f.xx);
                        float2 _6794 = (clamp((_6702 * 0.5f) + 0.5f.xx, _6778, 1.0f.xx - _6778) + float2(float(_6700 - 3 * (_6700 / 3)), float(_6700 / 3))) * float2(0.3333333432674407958984375f, 0.5f);
                        float _6796 = _6794.y;
                        _6671 = float2(_6794.x, lerp(_6796, 1.0f - _6796, draw_clusterDepthParams.w));
                    }
                    else
                    {
                        float _6695 = acos(clamp(_6524.y, -1.0f, 1.0f)) * 0.3183098733425140380859375f;
                        _6671 = float2(frac(atan2(_6524.z, _6524.x) * 0.15915493667125701904296875f), lerp(_6695, 1.0f - _6695, draw_clusterDepthParams.w));
                    }
                    float3 _6563 = _6557 * _6560;
                    float3 _6566 = normalize(_6524 + _6563);
                    float2 _6800;
                    if (draw_clusterParams.z > 0.5f)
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
                            bool _6887 = _6566.x >= 0.0f;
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
                            _6831 = float2(_6830, -_6566.y) / max(_6835, 9.9999999747524270787835121154785e-07f).xx;
                        }
                        else
                        {
                            float _6845 = _6834.z;
                            if (_6836 >= _6845)
                            {
                                bool _6868 = _6566.y >= 0.0f;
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
                                _6831 = float2(_6566.x, _6830) / max(_6836, 9.9999999747524270787835121154785e-07f).xx;
                            }
                            else
                            {
                                bool _6849 = _6566.z >= 0.0f;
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
                                _6831 = float2(_6830, -_6566.y) / max(_6845, 9.9999999747524270787835121154785e-07f).xx;
                            }
                        }
                        float2 _6907 = 0.5f.xx / max(_6522 * float2(0.3333333432674407958984375f, 0.5f), 1.0f.xx);
                        float2 _6923 = (clamp((_6831 * 0.5f) + 0.5f.xx, _6907, 1.0f.xx - _6907) + float2(float(_6829 - 3 * (_6829 / 3)), float(_6829 / 3))) * float2(0.3333333432674407958984375f, 0.5f);
                        float _6925 = _6923.y;
                        _6800 = float2(_6923.x, lerp(_6925, 1.0f - _6925, draw_clusterDepthParams.w));
                    }
                    else
                    {
                        float _6824 = acos(clamp(_6566.y, -1.0f, 1.0f)) * 0.3183098733425140380859375f;
                        _6800 = float2(frac(atan2(_6566.z, _6566.x) * 0.15915493667125701904296875f), lerp(_6824, 1.0f - _6824, draw_clusterDepthParams.w));
                    }
                    float3 _6570 = normalize(_6524 - _6563);
                    float2 _6929;
                    if (draw_clusterParams.z > 0.5f)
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
                            bool _7016 = _6570.x >= 0.0f;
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
                            _6960 = float2(_6959, -_6570.y) / max(_6964, 9.9999999747524270787835121154785e-07f).xx;
                        }
                        else
                        {
                            float _6974 = _6963.z;
                            if (_6965 >= _6974)
                            {
                                bool _6997 = _6570.y >= 0.0f;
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
                                _6960 = float2(_6570.x, _6959) / max(_6965, 9.9999999747524270787835121154785e-07f).xx;
                            }
                            else
                            {
                                bool _6978 = _6570.z >= 0.0f;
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
                                _6960 = float2(_6959, -_6570.y) / max(_6974, 9.9999999747524270787835121154785e-07f).xx;
                            }
                        }
                        float2 _7036 = 0.5f.xx / max(_6522 * float2(0.3333333432674407958984375f, 0.5f), 1.0f.xx);
                        float2 _7052 = (clamp((_6960 * 0.5f) + 0.5f.xx, _7036, 1.0f.xx - _7036) + float2(float(_6958 - 3 * (_6958 / 3)), float(_6958 / 3))) * float2(0.3333333432674407958984375f, 0.5f);
                        float _7054 = _7052.y;
                        _6929 = float2(_7052.x, lerp(_7054, 1.0f - _7054, draw_clusterDepthParams.w));
                    }
                    else
                    {
                        float _6953 = acos(clamp(_6570.y, -1.0f, 1.0f)) * 0.3183098733425140380859375f;
                        _6929 = float2(frac(atan2(_6570.z, _6570.x) * 0.15915493667125701904296875f), lerp(_6953, 1.0f - _6953, draw_clusterDepthParams.w));
                    }
                    float3 _6573 = cross(_6524, _6557) * _6560;
                    float3 _6576 = normalize(_6524 + _6573);
                    float2 _7058;
                    if (draw_clusterParams.z > 0.5f)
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
                            bool _7145 = _6576.x >= 0.0f;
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
                            _7089 = float2(_7088, -_6576.y) / max(_7093, 9.9999999747524270787835121154785e-07f).xx;
                        }
                        else
                        {
                            float _7103 = _7092.z;
                            if (_7094 >= _7103)
                            {
                                bool _7126 = _6576.y >= 0.0f;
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
                                _7089 = float2(_6576.x, _7088) / max(_7094, 9.9999999747524270787835121154785e-07f).xx;
                            }
                            else
                            {
                                bool _7107 = _6576.z >= 0.0f;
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
                                _7089 = float2(_7088, -_6576.y) / max(_7103, 9.9999999747524270787835121154785e-07f).xx;
                            }
                        }
                        float2 _7165 = 0.5f.xx / max(_6522 * float2(0.3333333432674407958984375f, 0.5f), 1.0f.xx);
                        float2 _7181 = (clamp((_7089 * 0.5f) + 0.5f.xx, _7165, 1.0f.xx - _7165) + float2(float(_7087 - 3 * (_7087 / 3)), float(_7087 / 3))) * float2(0.3333333432674407958984375f, 0.5f);
                        float _7183 = _7181.y;
                        _7058 = float2(_7181.x, lerp(_7183, 1.0f - _7183, draw_clusterDepthParams.w));
                    }
                    else
                    {
                        float _7082 = acos(clamp(_6576.y, -1.0f, 1.0f)) * 0.3183098733425140380859375f;
                        _7058 = float2(frac(atan2(_6576.z, _6576.x) * 0.15915493667125701904296875f), lerp(_7082, 1.0f - _7082, draw_clusterDepthParams.w));
                    }
                    float3 _6581 = normalize(_6524 - _6573);
                    float2 _7187;
                    if (draw_clusterParams.z > 0.5f)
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
                            bool _7274 = _6581.x >= 0.0f;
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
                            _7218 = float2(_7217, -_6581.y) / max(_7222, 9.9999999747524270787835121154785e-07f).xx;
                        }
                        else
                        {
                            float _7232 = _7221.z;
                            if (_7223 >= _7232)
                            {
                                bool _7255 = _6581.y >= 0.0f;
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
                                _7218 = float2(_6581.x, _7217) / max(_7223, 9.9999999747524270787835121154785e-07f).xx;
                            }
                            else
                            {
                                bool _7236 = _6581.z >= 0.0f;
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
                                _7218 = float2(_7217, -_6581.y) / max(_7232, 9.9999999747524270787835121154785e-07f).xx;
                            }
                        }
                        float2 _7294 = 0.5f.xx / max(_6522 * float2(0.3333333432674407958984375f, 0.5f), 1.0f.xx);
                        float2 _7310 = (clamp((_7218 * 0.5f) + 0.5f.xx, _7294, 1.0f.xx - _7294) + float2(float(_7216 - 3 * (_7216 / 3)), float(_7216 / 3))) * float2(0.3333333432674407958984375f, 0.5f);
                        float _7312 = _7310.y;
                        _7187 = float2(_7310.x, lerp(_7312, 1.0f - _7312, draw_clusterDepthParams.w));
                    }
                    else
                    {
                        float _7211 = acos(clamp(_6581.y, -1.0f, 1.0f)) * 0.3183098733425140380859375f;
                        _7187 = float2(frac(atan2(_6581.z, _6581.x) * 0.15915493667125701904296875f), lerp(_7211, 1.0f - _7211, draw_clusterDepthParams.w));
                    }
                    float3 _6585 = lerp(0.039999999105930328369140625f.xxx, albedo, metallic.xxx);
                    reflected = reflected_2 + (((lerp(reflectionProbeImage.SampleLevel(_reflectionProbeImage_sampler, _6671, 0.0f).xyz, (((reflectionProbeImage.SampleLevel(_reflectionProbeImage_sampler, _6800, 0.0f).xyz + reflectionProbeImage.SampleLevel(_reflectionProbeImage_sampler, _6929, 0.0f).xyz) + reflectionProbeImage.SampleLevel(_reflectionProbeImage_sampler, _7058, 0.0f).xyz) + reflectionProbeImage.SampleLevel(_reflectionProbeImage_sampler, _7187, 0.0f).xyz) * 0.25f, (_6560 * 0.800000011920928955078125f).xxx) * (_6585 + ((max((1.0f - roughness).xxx, _6585) - _6585) * pow(1.0f - max(dot(normal, eye), 0.0f), 5.0f)))) * draw_reflectionOrigin.w) * (ambientOcclusion * _6487));
                }
                else
                {
                    reflected = reflected_2;
                }
                if (_6487 < 1.0f)
                {
                    directionalShadow = draw_environment.data[21].z > 0.0f;
                }
                else
                {
                    directionalShadow = false;
                }
                if (directionalShadow)
                {
                    float3 _7316;
                    if (dot(eye, eye) > 0.0f)
                    {
                        _7316 = normalize(reflect(-eye, normal));
                    }
                    else
                    {
                        _7316 = normal;
                    }
                    float3 _7317;
                    if (abs(_7316.y) < 0.89999997615814208984375f)
                    {
                        _7317 = float3(0.0f, 1.0f, 0.0f);
                    }
                    else
                    {
                        _7317 = float3(1.0f, 0.0f, 0.0f);
                    }
                    float3 _7338 = normalize(cross(_7317, _7316));
                    float _7341 = roughness * roughness;
                    float _7413 = acos(clamp(_7316.y, -1.0f, 1.0f)) * 0.3183098733425140380859375f;
                    float3 _7348 = _7338 * _7341;
                    float3 _7351 = normalize(_7316 + _7348);
                    float _7427 = acos(clamp(_7351.y, -1.0f, 1.0f)) * 0.3183098733425140380859375f;
                    float3 _7359 = normalize(_7316 - _7348);
                    float _7441 = acos(clamp(_7359.y, -1.0f, 1.0f)) * 0.3183098733425140380859375f;
                    float3 _7366 = cross(_7316, _7338) * _7341;
                    float3 _7369 = normalize(_7316 + _7366);
                    float _7455 = acos(clamp(_7369.y, -1.0f, 1.0f)) * 0.3183098733425140380859375f;
                    float3 _7378 = normalize(_7316 - _7366);
                    float _7469 = acos(clamp(_7378.y, -1.0f, 1.0f)) * 0.3183098733425140380859375f;
                    float3 _7386 = lerp(0.039999999105930328369140625f.xxx, albedo, metallic.xxx);
                    float3 _7401 = lerp(specularImage.Sample(_specularImage_sampler, float2(frac(atan2(_7316.z, _7316.x) * 0.15915493667125701904296875f), lerp(_7413, 1.0f - _7413, draw_environment.data[21].w))).xyz, (((specularImage.Sample(_specularImage_sampler, float2(frac(atan2(_7351.z, _7351.x) * 0.15915493667125701904296875f), lerp(_7427, 1.0f - _7427, draw_environment.data[21].w))).xyz + specularImage.Sample(_specularImage_sampler, float2(frac(atan2(_7359.z, _7359.x) * 0.15915493667125701904296875f), lerp(_7441, 1.0f - _7441, draw_environment.data[21].w))).xyz) + specularImage.Sample(_specularImage_sampler, float2(frac(atan2(_7369.z, _7369.x) * 0.15915493667125701904296875f), lerp(_7455, 1.0f - _7455, draw_environment.data[21].w))).xyz) + specularImage.Sample(_specularImage_sampler, float2(frac(atan2(_7378.z, _7378.x) * 0.15915493667125701904296875f), lerp(_7469, 1.0f - _7469, draw_environment.data[21].w))).xyz) * 0.25f, (_7341 * 0.800000011920928955078125f).xxx) * (_7386 + ((max((1.0f - roughness).xxx, _7386) - _7386) * pow(1.0f - max(dot(normal, eye), 0.0f), 5.0f)));
                    reflected += ((_7401 * draw_environment.data[21].z) * (ambientOcclusion * (1.0f - _6487)));
                }
            }
            else
            {
                if (draw_environment.data[21].z > 0.0f)
                {
                    float3 _6329;
                    if (dot(eye, eye) > 0.0f)
                    {
                        _6329 = normalize(reflect(-eye, normal));
                    }
                    else
                    {
                        _6329 = normal;
                    }
                    float3 _6330;
                    if (abs(_6329.y) < 0.89999997615814208984375f)
                    {
                        _6330 = float3(0.0f, 1.0f, 0.0f);
                    }
                    else
                    {
                        _6330 = float3(1.0f, 0.0f, 0.0f);
                    }
                    float3 _6351 = normalize(cross(_6330, _6329));
                    float _6354 = roughness * roughness;
                    float _6426 = acos(clamp(_6329.y, -1.0f, 1.0f)) * 0.3183098733425140380859375f;
                    float3 _6361 = _6351 * _6354;
                    float3 _6364 = normalize(_6329 + _6361);
                    float _6440 = acos(clamp(_6364.y, -1.0f, 1.0f)) * 0.3183098733425140380859375f;
                    float3 _6372 = normalize(_6329 - _6361);
                    float _6454 = acos(clamp(_6372.y, -1.0f, 1.0f)) * 0.3183098733425140380859375f;
                    float3 _6379 = cross(_6329, _6351) * _6354;
                    float3 _6382 = normalize(_6329 + _6379);
                    float _6468 = acos(clamp(_6382.y, -1.0f, 1.0f)) * 0.3183098733425140380859375f;
                    float3 _6391 = normalize(_6329 - _6379);
                    float _6482 = acos(clamp(_6391.y, -1.0f, 1.0f)) * 0.3183098733425140380859375f;
                    float3 _6399 = lerp(0.039999999105930328369140625f.xxx, albedo, metallic.xxx);
                    float3 _6414 = lerp(specularImage.Sample(_specularImage_sampler, float2(frac(atan2(_6329.z, _6329.x) * 0.15915493667125701904296875f), lerp(_6426, 1.0f - _6426, draw_environment.data[21].w))).xyz, (((specularImage.Sample(_specularImage_sampler, float2(frac(atan2(_6364.z, _6364.x) * 0.15915493667125701904296875f), lerp(_6440, 1.0f - _6440, draw_environment.data[21].w))).xyz + specularImage.Sample(_specularImage_sampler, float2(frac(atan2(_6372.z, _6372.x) * 0.15915493667125701904296875f), lerp(_6454, 1.0f - _6454, draw_environment.data[21].w))).xyz) + specularImage.Sample(_specularImage_sampler, float2(frac(atan2(_6382.z, _6382.x) * 0.15915493667125701904296875f), lerp(_6468, 1.0f - _6468, draw_environment.data[21].w))).xyz) + specularImage.Sample(_specularImage_sampler, float2(frac(atan2(_6391.z, _6391.x) * 0.15915493667125701904296875f), lerp(_6482, 1.0f - _6482, draw_environment.data[21].w))).xyz) * 0.25f, (_6354 * 0.800000011920928955078125f).xxx) * (_6399 + ((max((1.0f - roughness).xxx, _6399) - _6399) * pow(1.0f - max(dot(normal, eye), 0.0f), 5.0f)));
                    reflected = reflected_2 + ((_6414 * draw_environment.data[21].z) * ambientOcclusion);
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
            float3 _2642 = input_worldPosition - float4(draw_shadowView[0].w, draw_shadowView[1].w, draw_shadowView[2].w, _9409).xyz;
            uint _8049_dummy_parameter;
            uint2 _8049 = spvTextureSize(shadowImage, uint(0), _8049_dummy_parameter);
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
                    bool _8113 = _2642.x >= 0.0f;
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
                        bool _8096 = _2642.y >= 0.0f;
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
                        bool _8081 = _2642.z >= 0.0f;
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
                float4 _8187 = float4(_9409, _9409, _9409, draw_shadowView[3].x);
                float _8128 = _8187.w;
                float4 _8206 = float4(_9409, _9409, _9409, draw_shadowView[3].y);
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
                    _8058 = float3(0.0f, 0.0f, -1.0f);
                    break;
                }
                float2 _8141 = float2(1.5f, 1.0f) / float2(float(_8049.x), float(_8049.y));
                _8058 = float3((clamp(((_8062.xy * float2(0.5f, -0.5f)) / _8062.z.xx) + 0.5f.xx, _8141, 1.0f.xx - _8141) + float2(float(_8060 - 3 * (_8060 / 3)), float(_8060 / 3))) * float2(0.3333333432674407958984375f, 0.5f), (_8130 / (_8130 - _8128)) * (1.0f - (_8128 / _8062.z)));
                break;
            } while(false);
            float2 _43;
            if (draw_options.z > 0.0f)
            {
                _43 = float2(_8058.x, 1.0f - _8058.y);
            }
            else
            {
                _43 = _8058.xy;
            }
            if ((_8058.z - draw_shadow.x) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _43, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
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
                float4x4 _7553 = transpose(float4x4(draw_cascadeShadow.data[0], draw_cascadeShadow.data[1], draw_cascadeShadow.data[2], draw_cascadeShadow.data[3]));
                float4x4 _7557 = transpose(float4x4(draw_cascadeShadow.data[4], draw_cascadeShadow.data[5], draw_cascadeShadow.data[6], draw_cascadeShadow.data[7]));
                float4x4 _7561 = transpose(float4x4(draw_cascadeShadow.data[8], draw_cascadeShadow.data[9], draw_cascadeShadow.data[10], draw_cascadeShadow.data[11]));
                uint _7568_dummy_parameter;
                uint2 _7568 = spvTextureSize(shadowImage, uint(0), _7568_dummy_parameter);
                float2 _7575 = float2(float(_7568.x), float(_7568.y));
                float _7577;
                do
                {
                    int _7591 = int(draw_cascadeShadow.data[13].x);
                    if (_7591 < 2)
                    {
                        _7577 = 1.0f;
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
                            _7582 = 0.0f;
                            break;
                        }
                        if (_7578 >= _7591)
                        {
                            _7579 = -1;
                            _7582 = 0.0f;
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
                        float4 _7619 = mul(_7580, float4(input_worldPosition, 1.0f));
                        float _7621 = _7619.w;
                        float3 _7623 = _7619.xyz / _7621.xxx;
                        if (_7621 > 0.0f)
                        {
                            _7581 = abs(_7623.x) <= 1.0f;
                        }
                        else
                        {
                            _7581 = false;
                        }
                        if (_7581)
                        {
                            _7583 = abs(_7623.y) <= 1.0f;
                        }
                        else
                        {
                            _7583 = false;
                        }
                        if (_7583)
                        {
                            _7584 = _7623.z >= 0.0f;
                        }
                        else
                        {
                            _7584 = false;
                        }
                        if (_7584)
                        {
                            _7585 = _7623.z <= 1.0f;
                        }
                        else
                        {
                            _7585 = false;
                        }
                        if (_7585)
                        {
                            _7579 = _7578;
                            _7582 = max(abs(_7623.x), abs(_7623.y));
                            break;
                        }
                        _7578++;
                        continue;
                    }
                    if (_7579 < 0)
                    {
                        _7577 = 1.0f;
                        break;
                    }
                    float _7671 = draw_cascadeShadow.data[14].z / float(_7591);
                    bool _7673 = draw_cascadeShadow.data[13].w > 0.5f;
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
                    float4 _7691 = float4(draw_cascadeShadow.data[14].x + (float(_7579) * _7671), draw_cascadeShadow.data[14].y, _7671, draw_cascadeShadow.data[14].w);
                    float _7729;
                    do
                    {
                        float4 _7742 = mul(_7580, float4(input_worldPosition, 1.0f));
                        float _7744 = _7742.w;
                        float3 _7730 = _7742.xyz / _7744.xxx;
                        bool _7731;
                        if (_7744 <= 0.0f)
                        {
                            _7731 = true;
                        }
                        else
                        {
                            _7731 = abs(_7730.x) > 1.0f;
                        }
                        if (_7731)
                        {
                            _7731 = true;
                        }
                        else
                        {
                            _7731 = abs(_7730.y) > 1.0f;
                        }
                        if (_7731)
                        {
                            _7731 = true;
                        }
                        else
                        {
                            _7731 = _7730.z < 0.0f;
                        }
                        if (_7731)
                        {
                            _7731 = true;
                        }
                        else
                        {
                            _7731 = _7730.z > 1.0f;
                        }
                        if (_7731)
                        {
                            _7729 = 1.0f;
                            break;
                        }
                        float3 _7780 = _7730;
                        float2 _7784 = (_7780.xy * float2(0.5f, -0.5f)) + 0.5f.xx;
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
                        float _7734 = 0.0f;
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
                                float2 _7828 = _7691.xy + (clamp((_7730.xy * _7790) + float2(float(_7735), float(_7733)), 0.5f.xx, _7790 - 0.5f.xx) / _7575);
                                float _7830 = _7828.y;
                                _7828.y = lerp(_7830, 1.0f - _7830, draw_options.z);
                                if ((_7730.z - draw_cascadeShadow.data[13].y) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _7828, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                                {
                                    _7737 = 1.0f;
                                }
                                else
                                {
                                    _7737 = 0.0f;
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
                            _7734 = 9.0f;
                        }
                        else
                        {
                            _7734 = 1.0f;
                        }
                        _7729 = 1.0f - ((draw_cascadeShadow.data[13].z * _7861) / _7734);
                        break;
                    } while(false);
                    if (draw_cascadeShadow.data[12].w > 0.0f)
                    {
                        _7581 = (_7579 + 1) < _7591;
                    }
                    else
                    {
                        _7581 = false;
                    }
                    if (_7581)
                    {
                        float _7708 = smoothstep(1.0f - draw_cascadeShadow.data[12].w, 1.0f, _7582);
                        if (_7708 > 0.0f)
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
                            float4 _7720 = float4(draw_cascadeShadow.data[14].x + (float(_7712) * _7671), draw_cascadeShadow.data[14].y, _7671, draw_cascadeShadow.data[14].w);
                            float _7877;
                            do
                            {
                                float4 _7890 = mul(_7586, float4(input_worldPosition, 1.0f));
                                float _7892 = _7890.w;
                                float3 _7878 = _7890.xyz / _7892.xxx;
                                bool _7879;
                                if (_7892 <= 0.0f)
                                {
                                    _7879 = true;
                                }
                                else
                                {
                                    _7879 = abs(_7878.x) > 1.0f;
                                }
                                if (_7879)
                                {
                                    _7879 = true;
                                }
                                else
                                {
                                    _7879 = abs(_7878.y) > 1.0f;
                                }
                                if (_7879)
                                {
                                    _7879 = true;
                                }
                                else
                                {
                                    _7879 = _7878.z < 0.0f;
                                }
                                if (_7879)
                                {
                                    _7879 = true;
                                }
                                else
                                {
                                    _7879 = _7878.z > 1.0f;
                                }
                                if (_7879)
                                {
                                    _7877 = 1.0f;
                                    break;
                                }
                                float3 _7928 = _7878;
                                float2 _7932 = (_7928.xy * float2(0.5f, -0.5f)) + 0.5f.xx;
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
                                float _7882 = 0.0f;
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
                                        float2 _7976 = _7720.xy + (clamp((_7878.xy * _7938) + float2(float(_7883), float(_7881)), 0.5f.xx, _7938 - 0.5f.xx) / _7575);
                                        float _7978 = _7976.y;
                                        _7976.y = lerp(_7978, 1.0f - _7978, draw_options.z);
                                        if ((_7878.z - draw_cascadeShadow.data[13].y) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _7976, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                                        {
                                            _7885 = 1.0f;
                                        }
                                        else
                                        {
                                            _7885 = 0.0f;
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
                                    _7882 = 9.0f;
                                }
                                else
                                {
                                    _7882 = 1.0f;
                                }
                                _7877 = 1.0f - ((draw_cascadeShadow.data[13].z * _8009) / _7882);
                                break;
                            } while(false);
                            _7577 = lerp(_7729, _7877, _7708);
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
                    float4 _3381 = mul(draw_shadowView, float4(input_worldPosition, 1.0f));
                    float _3383 = _3381.w;
                    float3 q = _3381.xyz / _3383.xxx;
                    if (_3383 > 0.0f)
                    {
                        float2 _3389 = abs(q.xy);
                        _36 = all(bool2(_3389.x <= 1.0f.xx.x, _3389.y <= 1.0f.xx.y));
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
                        float2 _7478 = (q.xy * float2(0.5f, -0.5f)) + 0.5f.xx;
                        float2 _7473;
                        if (draw_options.z > 0.0f)
                        {
                            _7473 = float2(_7478.x, 1.0f - _7478.y);
                        }
                        else
                        {
                            _7473 = _7478;
                        }
                        uint _7497_dummy_parameter;
                        uint2 _7497 = spvTextureSize(shadowImage, uint(0), _7497_dummy_parameter);
                        float2 _3446 = 1.0f.xx / float2(float(_7497.x), float(_7497.y));
                        if (draw_shadow.w == 3.0f)
                        {
                            radius = 1;
                        }
                        else
                        {
                            radius = 0;
                        }
                        int _3456 = -radius;
                        y = _3456;
                        blocked = 0.0f;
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
                                if ((q.z - draw_shadow.x) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _7473 + (float2(float(x), float(y)) * _3446), 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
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
            if (!(radius < int(draw_environment.data[0].w)))
            {
                break;
            }
            int _3539 = 2 * radius;
            int _3540 = 4 + _3539;
            bool _3544 = draw_environment.data[_3540].w > 0.0f;
            if (_3544)
            {
                toLight = draw_environment.data[_3540].xyz - input_worldPosition;
            }
            else
            {
                toLight = draw_environment.data[_3540].xyz;
            }
            float _3555 = max(length(toLight), 9.9999999747524270787835121154785e-07f);
            if (_3544)
            {
                rawIdx = max(1.0f - (_3555 / draw_environment.data[_3540].w), 0.0f);
            }
            else
            {
                rawIdx = 1.0f;
            }
            int _3573 = 5 + _3539;
            if (dot(draw_spotCones.data[radius].xyz, draw_spotCones.data[radius].xyz) > 0.0f)
            {
                _8210 = smoothstep(draw_spotCones.data[radius].w, draw_environment.data[_3573].w, dot(-(toLight / _3555.xxx), draw_spotCones.data[radius].xyz));
            }
            else
            {
                _8210 = 1.0f;
            }
            float gain = rawIdx * _8210;
            if (directionalShadow)
            {
                _36 = draw_environment.data[_3540].w == 0.0f;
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
                    caster = _3544;
                }
                else
                {
                    caster = false;
                }
                if (caster)
                {
                    _47 = length(draw_environment.data[_3540].xyz - float4(draw_shadowView[0].w, draw_shadowView[1].w, draw_shadowView[2].w, _9409).xyz) < 9.9999997473787516355514526367188e-05f;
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
            int _3660 = slot + 5;
            if (draw_boundShadow.data[_3660].z == 4.0f)
            {
                _47 = true;
            }
            else
            {
                _47 = draw_boundShadow.data[_3660].z == 5.0f;
            }
            if (_47)
            {
                float4x4 _8637 = transpose(float4x4(draw_cascadeShadow.data[0], draw_cascadeShadow.data[1], draw_cascadeShadow.data[2], draw_cascadeShadow.data[3]));
                float4x4 _8641 = transpose(float4x4(draw_cascadeShadow.data[4], draw_cascadeShadow.data[5], draw_cascadeShadow.data[6], draw_cascadeShadow.data[7]));
                float4x4 _8645 = transpose(float4x4(draw_cascadeShadow.data[8], draw_cascadeShadow.data[9], draw_cascadeShadow.data[10], draw_cascadeShadow.data[11]));
                uint _8652_dummy_parameter;
                uint2 _8652 = spvTextureSize(shadowImage, uint(0), _8652_dummy_parameter);
                float2 _8659 = float2(float(_8652.x), float(_8652.y));
                do
                {
                    int _8675 = int(draw_cascadeShadow.data[13].x);
                    if (_8675 < 2)
                    {
                        _8661 = 1.0f;
                        break;
                    }
                    int _8662 = 0;
                    for (;;)
                    {
                        if (!(_8662 < 3))
                        {
                            _8663 = -1;
                            _8666 = 0.0f;
                            break;
                        }
                        if (_8662 >= _8675)
                        {
                            _8663 = -1;
                            _8666 = 0.0f;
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
                        float4 _8703 = mul(_8664, float4(input_worldPosition, 1.0f));
                        float _8705 = _8703.w;
                        float3 _8707 = _8703.xyz / _8705.xxx;
                        if (_8705 > 0.0f)
                        {
                            _8665 = abs(_8707.x) <= 1.0f;
                        }
                        else
                        {
                            _8665 = false;
                        }
                        if (_8665)
                        {
                            _8667 = abs(_8707.y) <= 1.0f;
                        }
                        else
                        {
                            _8667 = false;
                        }
                        if (_8667)
                        {
                            _8668 = _8707.z >= 0.0f;
                        }
                        else
                        {
                            _8668 = false;
                        }
                        if (_8668)
                        {
                            _8669 = _8707.z <= 1.0f;
                        }
                        else
                        {
                            _8669 = false;
                        }
                        if (_8669)
                        {
                            _8663 = _8662;
                            _8666 = max(abs(_8707.x), abs(_8707.y));
                            break;
                        }
                        _8662++;
                        continue;
                    }
                    if (_8663 < 0)
                    {
                        _8661 = 1.0f;
                        break;
                    }
                    float _8755 = draw_cascadeShadow.data[14].z / float(_8675);
                    bool _8757 = draw_cascadeShadow.data[13].w > 0.5f;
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
                    float4 _8775 = float4(draw_cascadeShadow.data[14].x + (float(_8663) * _8755), draw_cascadeShadow.data[14].y, _8755, draw_cascadeShadow.data[14].w);
                    do
                    {
                        float4 _8826 = mul(_8664, float4(input_worldPosition, 1.0f));
                        float _8828 = _8826.w;
                        float3 _8814 = _8826.xyz / _8828.xxx;
                        if (_8828 <= 0.0f)
                        {
                            _8815 = true;
                        }
                        else
                        {
                            _8815 = abs(_8814.x) > 1.0f;
                        }
                        if (_8815)
                        {
                            _8815 = true;
                        }
                        else
                        {
                            _8815 = abs(_8814.y) > 1.0f;
                        }
                        if (_8815)
                        {
                            _8815 = true;
                        }
                        else
                        {
                            _8815 = _8814.z < 0.0f;
                        }
                        if (_8815)
                        {
                            _8815 = true;
                        }
                        else
                        {
                            _8815 = _8814.z > 1.0f;
                        }
                        if (_8815)
                        {
                            _8813 = 1.0f;
                            break;
                        }
                        float3 _8864 = _8814;
                        float2 _8868 = (_8864.xy * float2(0.5f, -0.5f)) + 0.5f.xx;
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
                        float _8818 = 0.0f;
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
                                float2 _8912 = _8775.xy + (clamp((_8814.xy * _8874) + float2(float(_8819), float(_8817)), 0.5f.xx, _8874 - 0.5f.xx) / _8659);
                                float _8914 = _8912.y;
                                _8912.y = lerp(_8914, 1.0f - _8914, draw_options.z);
                                if ((_8814.z - draw_cascadeShadow.data[13].y) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _8912, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                                {
                                    _8821 = 1.0f;
                                }
                                else
                                {
                                    _8821 = 0.0f;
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
                            _8818 = 9.0f;
                        }
                        else
                        {
                            _8818 = 1.0f;
                        }
                        _8813 = 1.0f - ((draw_cascadeShadow.data[13].z * _8945) / _8818);
                        break;
                    } while(false);
                    if (draw_cascadeShadow.data[12].w > 0.0f)
                    {
                        _8665 = (_8663 + 1) < _8675;
                    }
                    else
                    {
                        _8665 = false;
                    }
                    if (_8665)
                    {
                        float _8792 = smoothstep(1.0f - draw_cascadeShadow.data[12].w, 1.0f, _8666);
                        if (_8792 > 0.0f)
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
                            float4 _8804 = float4(draw_cascadeShadow.data[14].x + (float(_8796) * _8755), draw_cascadeShadow.data[14].y, _8755, draw_cascadeShadow.data[14].w);
                            do
                            {
                                float4 _8974 = mul(_8670, float4(input_worldPosition, 1.0f));
                                float _8976 = _8974.w;
                                float3 _8962 = _8974.xyz / _8976.xxx;
                                if (_8976 <= 0.0f)
                                {
                                    _8963 = true;
                                }
                                else
                                {
                                    _8963 = abs(_8962.x) > 1.0f;
                                }
                                if (_8963)
                                {
                                    _8963 = true;
                                }
                                else
                                {
                                    _8963 = abs(_8962.y) > 1.0f;
                                }
                                if (_8963)
                                {
                                    _8963 = true;
                                }
                                else
                                {
                                    _8963 = _8962.z < 0.0f;
                                }
                                if (_8963)
                                {
                                    _8963 = true;
                                }
                                else
                                {
                                    _8963 = _8962.z > 1.0f;
                                }
                                if (_8963)
                                {
                                    _8961 = 1.0f;
                                    break;
                                }
                                float3 _9012 = _8962;
                                float2 _9016 = (_9012.xy * float2(0.5f, -0.5f)) + 0.5f.xx;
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
                                float _8966 = 0.0f;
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
                                        float2 _9060 = _8804.xy + (clamp((_8962.xy * _9022) + float2(float(_8967), float(_8965)), 0.5f.xx, _9022 - 0.5f.xx) / _8659);
                                        float _9062 = _9060.y;
                                        _9060.y = lerp(_9062, 1.0f - _9062, draw_options.z);
                                        if ((_8962.z - draw_cascadeShadow.data[13].y) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _9060, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                                        {
                                            _8969 = 1.0f;
                                        }
                                        else
                                        {
                                            _8969 = 0.0f;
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
                                    _8966 = 9.0f;
                                }
                                else
                                {
                                    _8966 = 1.0f;
                                }
                                _8961 = 1.0f - ((draw_cascadeShadow.data[13].z * _9093) / _8966);
                                break;
                            } while(false);
                            _8661 = lerp(_8813, _8961, _8792);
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
                if (draw_boundShadow.data[_3660].z > 0.0f)
                {
                    float4x4 _8244 = transpose(float4x4(draw_boundShadow.data[slot], draw_boundShadow.data[slot + 1], draw_boundShadow.data[slot + 2], draw_boundShadow.data[slot + 3]));
                    int _3694 = slot + 4;
                    uint _8251_dummy_parameter;
                    uint2 _8251 = spvTextureSize(shadowImage, uint(0), _8251_dummy_parameter);
                    float2 _8258 = float2(float(_8251.x), float(_8251.y));
                    do
                    {
                        float2 _8273 = draw_boundShadow.data[_3694].zw * _8258;
                        if (draw_boundShadow.data[_3660].z == 2.0f)
                        {
                            float3 _8328 = input_worldPosition - float4(_8244[0].w, _8244[1].w, _8244[2].w, _9409).xyz;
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
                                    bool _8495 = _8328.x >= 0.0f;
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
                                        bool _8478 = _8328.y >= 0.0f;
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
                                        bool _8463 = _8328.z >= 0.0f;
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
                                    _8440 = float3(0.0f, 0.0f, -1.0f);
                                    break;
                                }
                                float2 _8523 = float2(1.5f, 1.0f) / _8273;
                                _8440 = float3((clamp(((_8444.xy * float2(0.5f, -0.5f)) / _8444.z.xx) + 0.5f.xx, _8523, 1.0f.xx - _8523) + float2(float(_8442 - 3 * (_8442 / 3)), float(_8442 / 3))) * float2(0.3333333432674407958984375f, 0.5f), (_8512 / (_8512 - _8510)) * (1.0f - (_8510 / _8444.z)));
                                break;
                            } while(false);
                            _8261 = _8440;
                            if (_8440.z < 0.0f)
                            {
                                _8260 = 1.0f;
                                break;
                            }
                        }
                        else
                        {
                            float4 _8278 = mul(_8244, float4(input_worldPosition, 1.0f));
                            float _8280 = _8278.w;
                            _8261 = _8278.xyz / _8280.xxx;
                            if (_8280 <= 0.0f)
                            {
                                _8262 = true;
                            }
                            else
                            {
                                _8262 = abs(_8261.x) > 1.0f;
                            }
                            if (_8262)
                            {
                                _8262 = true;
                            }
                            else
                            {
                                _8262 = abs(_8261.y) > 1.0f;
                            }
                            if (_8262)
                            {
                                _8262 = true;
                            }
                            else
                            {
                                _8262 = _8261.z < 0.0f;
                            }
                            if (_8262)
                            {
                                _8262 = true;
                            }
                            else
                            {
                                _8262 = _8261.z > 1.0f;
                            }
                            if (_8262)
                            {
                                _8260 = 1.0f;
                                break;
                            }
                            float3 _8316 = _8261;
                            float2 _8320 = (_8316.xy * float2(0.5f, -0.5f)) + 0.5f.xx;
                            float3 _9380 = _8316;
                            _9380.x = _8320.x;
                            _9380.y = _8320.y;
                            _8261 = _9380;
                        }
                        if (draw_boundShadow.data[_3660].z == 3.0f)
                        {
                            _8263 = 1;
                        }
                        else
                        {
                            _8263 = 0;
                        }
                        int _8340 = -_8263;
                        int _8264 = _8340;
                        float _8265 = 0.0f;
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
                                float2 _8373 = draw_boundShadow.data[_3694].xy + (clamp((_8261.xy * _8273) + float2(float(_8266), float(_8264)), 0.5f.xx, _8273 - 0.5f.xx) / _8258);
                                float _8375 = _8373.y;
                                _8373.y = lerp(_8375, 1.0f - _8375, draw_options.z);
                                if ((_8261.z - draw_boundShadow.data[_3660].x) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _8373, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                                {
                                    _8268 = 1.0f;
                                }
                                else
                                {
                                    _8268 = 0.0f;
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
                            _8265 = 9.0f;
                        }
                        else
                        {
                            _8265 = 1.0f;
                        }
                        _8260 = 1.0f - ((draw_boundShadow.data[_3660].y * _8408) / _8265);
                        break;
                    } while(false);
                    occlusion_1 = occlusion * _8260;
                }
                else
                {
                    occlusion_1 = occlusion;
                }
            }
            float3 radiance = ((draw_environment.data[_3573].xyz * gain) * gain) * occlusion_1;
            float3 direction = toLight / _3555.xxx;
            if (draw_physical.x > 0.0f)
            {
                do
                {
                    float _9114 = max(dot(normal, direction), 0.0f);
                    if (_9114 <= 0.0f)
                    {
                        _9109 = 0.0f.xxx;
                        break;
                    }
                    float _9119 = max(dot(normal, eye), 0.001000000047497451305389404296875f);
                    float3 _9120 = eye + direction;
                    float3 _9124 = _9120 * rsqrt(max(dot(_9120, _9120), 9.9999999747524270787835121154785e-07f));
                    float _9126 = max(dot(normal, _9124), 0.0f);
                    float _9129 = max(roughness, 0.0900000035762786865234375f);
                    float _9132 = ((_9129 * _9129) * _9129) * _9129;
                    float _9136 = ((_9126 * _9126) * (_9132 - 1.0f)) + 1.0f;
                    float _9141 = 1.0f - _9132;
                    float3 _9155 = lerp(0.039999999105930328369140625f.xxx, albedo, metallic.xxx);
                    float3 _9160 = _9155 + ((1.0f.xxx - _9155) * pow(1.0f - clamp(dot(eye, _9124), 0.0f, 1.0f), 5.0f));
                    _9109 = (((((1.0f.xxx - _9160) * albedo) * (1.0f - metallic)) * 0.3183098733425140380859375f.xxx) + ((_9160 * (_9132 / ((3.1415927410125732421875f * _9136) * _9136))) * (0.5f / max((_9114 * sqrt(((_9119 * _9119) * _9141) + _9132)) + (_9119 * sqrt(((_9114 * _9114) * _9141) + _9132)), 9.9999997473787516355514526367188e-06f)))) * _9114;
                    break;
                } while(false);
                reflected += (radiance * _9109);
            }
            else
            {
                light += (radiance * max(dot(normal, direction), 0.0f));
            }
            radius++;
            continue;
        }
        int _4055 = min(int(draw_clusterParams.x + 0.5f), 248);
        float3 reflected_1;
        if (_4055 > 0)
        {
            uint _9179_dummy_parameter;
            int _4080 = max(int(float2(_9409, float(spvTextureSize(clusterDataImage, uint(0), _9179_dummy_parameter).y)).y + 0.5f), 1);
            bool useCluster = draw_clusterGridParams.w > 0.5f;
            if (useCluster)
            {
                int _4091 = max(int(draw_clusterGridParams.x + 0.5f), 1);
                int _4096 = max(int(draw_clusterGridParams.y + 0.5f), 1);
                int _4101 = max(int(draw_clusterGridParams.z + 0.5f), 1);
                float2 ndc = input_currClip.xy / max(abs(input_currClip.w), 9.9999999747524270787835121154785e-07f).xx;
                int clusterIdx = ((clamp(int(floor((log(max(-dot(draw_clusterViewZ, float4(input_worldPosition, 1.0f)), draw_clusterDepthParams.x) / max(draw_clusterDepthParams.x, 9.9999999747524270787835121154785e-07f)) * draw_clusterDepthParams.y) * float(_4101))), 0, _4101 - 1) * (_4091 * _4096)) + (clamp(int(floor(((ndc.y * 0.5f) + 0.5f) * float(_4096))), 0, _4096 - 1) * _4091)) + clamp(int(floor(((ndc.x * 0.5f) + 0.5f) * float(_4091))), 0, _4091 - 1);
                uint _9193_dummy_parameter;
                if (draw_clusterDepthParams.z > 0.5f)
                {
                    y = (max(int(float2(_9409, float(spvTextureSize(clusterGridImage, uint(0), _9193_dummy_parameter).y)).y + 0.5f), 1) - 1) - clusterIdx;
                }
                else
                {
                    y = clusterIdx;
                }
                int _4189 = y;
                y = min(int(clusterGridImage.Load(int3(int2(0, _4189), 0)).x + 0.5f), 64);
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
                        float4 _sampled_4 = clusterGridImage.Load(int3(int2(1 + (k >> 2), x), 0));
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
                        int e_1 = int(rawIdx + 0.5f);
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
                    if (draw_clusterParams.y > 0.5f)
                    {
                        row = (_4080 - 1) - e;
                    }
                    else
                    {
                        row = e;
                    }
                    float4 _sampled_5 = clusterDataImage.Load(int3(int2(0, row), 0));
                    float4 _sampled_6 = clusterDataImage.Load(int3(int2(1, row), 0));
                    float4 _sampled_7 = clusterDataImage.Load(int3(int2(2, row), 0));
                    float _4298 = _sampled_5.w;
                    bool _4299 = _4298 > 0.0f;
                    if (_4299)
                    {
                        toLight = _sampled_5.xyz - input_worldPosition;
                    }
                    else
                    {
                        toLight = _sampled_5.xyz;
                    }
                    float _4310 = max(length(toLight), 9.9999999747524270787835121154785e-07f);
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
                        rawIdx = max(1.0f - (_4310 / _4298), 0.0f);
                    }
                    else
                    {
                        rawIdx = 1.0f;
                    }
                    float3 direction_1 = toLight / _4310.xxx;
                    float3 _4331 = _sampled_7.xyz;
                    if (dot(_4331, _4331) > 0.0f)
                    {
                        _9201 = smoothstep(_sampled_7.w, _sampled_6.w, dot(-direction_1, _4331));
                    }
                    else
                    {
                        _9201 = 1.0f;
                    }
                    float gain_1 = rawIdx * _9201;
                    float3 radiance_1 = (_sampled_6.xyz * gain_1) * gain_1;
                    if (draw_physical.x > 0.0f)
                    {
                        do
                        {
                            float _9219 = max(dot(normal, direction_1), 0.0f);
                            if (_9219 <= 0.0f)
                            {
                                _9214 = 0.0f.xxx;
                                break;
                            }
                            float _9224 = max(dot(normal, eye), 0.001000000047497451305389404296875f);
                            float3 _9225 = eye + direction_1;
                            float3 _9229 = _9225 * rsqrt(max(dot(_9225, _9225), 9.9999999747524270787835121154785e-07f));
                            float _9231 = max(dot(normal, _9229), 0.0f);
                            float _9234 = max(roughness, 0.0900000035762786865234375f);
                            float _9237 = ((_9234 * _9234) * _9234) * _9234;
                            float _9241 = ((_9231 * _9231) * (_9237 - 1.0f)) + 1.0f;
                            float _9246 = 1.0f - _9237;
                            float3 _9260 = lerp(0.039999999105930328369140625f.xxx, albedo, metallic.xxx);
                            float3 _9265 = _9260 + ((1.0f.xxx - _9260) * pow(1.0f - clamp(dot(eye, _9229), 0.0f, 1.0f), 5.0f));
                            _9214 = (((((1.0f.xxx - _9265) * albedo) * (1.0f - metallic)) * 0.3183098733425140380859375f.xxx) + ((_9265 * (_9237 / ((3.1415927410125732421875f * _9241) * _9241))) * (0.5f / max((_9219 * sqrt(((_9224 * _9224) * _9246) + _9237)) + (_9224 * sqrt(((_9219 * _9219) * _9246) + _9237)), 9.9999997473787516355514526367188e-06f)))) * _9219;
                            break;
                        } while(false);
                        reflected_1 = reflected + (radiance_1 * _9214);
                        light_1 = light;
                    }
                    else
                    {
                        reflected_1 = reflected;
                        light_1 = light + (radiance_1 * max(dot(normal, direction_1), 0.0f));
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
        if (draw_material.z > 0.0f)
        {
            toLight = albedo;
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
            toLight = normal;
        }
        float fog = (draw_environment.data[1].w * length(input_worldPosition - draw_environment.data[2].xyz)) * exp(clamp((-(input_worldPosition.y - draw_environment.data[3].x)) * draw_environment.data[2].w, -20.0f, 20.0f));
        float3 fogOffset = input_worldPosition - draw_environment.data[2].xyz;
        float3 _4427 = fogOffset / max(length(fogOffset), 9.9999999747524270787835121154785e-07f).xxx;
        if (draw_environment.data[3].y > 0.0f)
        {
            radius = 0;
            for (;;)
            {
                bool _312_ladder_break = false;
                do
                {
                    if (!(radius < int(draw_environment.data[0].w)))
                    {
                        reflected_1 = draw_environment.data[1].xyz;
                        _312_ladder_break = true;
                        break;
                    }
                    int _4442 = 2 * radius;
                    int _4443 = 4 + _4442;
                    if (draw_environment.data[_4443].w != 0.0f)
                    {
                        break;
                    }
                    if (length(draw_environment.data[22].xyz) > 0.0f)
                    {
                        reflected_1 = draw_environment.data[22].xyz;
                    }
                    else
                    {
                        reflected_1 = draw_environment.data[_4443].xyz;
                    }
                    float _4481 = draw_environment.data[3].z * draw_environment.data[3].z;
                    reflected_1 = draw_environment.data[1].xyz + (((draw_environment.data[5 + _4442].xyz * draw_environment.data[3].y) * (1.0f - _4481)) / pow(max((1.0f + _4481) - ((2.0f * draw_environment.data[3].z) * dot(_4427, normalize(reflected_1))), 9.9999997473787516355514526367188e-05f), 1.5f).xxx);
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
            reflected_1 = draw_environment.data[1].xyz;
        }
        float localFog = (draw_environment.data[20].w * length(input_worldPosition - draw_environment.data[2].xyz)) * exp(clamp((-(input_worldPosition.y - draw_environment.data[21].x)) * draw_environment.data[21].y, -20.0f, 20.0f));
        float3 _4534 = lerp(lerp(toLight, reflected_1, (1.0f - exp((-fog) * fog)).xxx), draw_environment.data[20].xyz, (1.0f - exp((-localFog) * localFog)).xxx);
        if (draw_material.x == 4.0f)
        {
            entryPointParam_mesh3dFragment = float4(lerp(1.0f.xxx, _4534, alpha.xxx), alpha);
            break;
        }
        entryPointParam_mesh3dFragment = float4(_4534 * alpha, alpha);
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
