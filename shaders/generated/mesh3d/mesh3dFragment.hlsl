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

static float _10579;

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
    bool _6054 = false;
    do
    {
        if ((dot(draw_clipPlane.xyz, input_worldPosition) + draw_clipPlane.w) < 0.0f)
        {
            discard;
        }
        float2 _10439 = input_texcoord;
        float2 _10440 = input_texcoord1;
        float2 _10441 = input_texcoord2;
        float2 _10442 = input_texcoord3;
        float2 _5571;
        do
        {
            if (draw_material.w > 2.5f)
            {
                _5571 = _10442;
                break;
            }
            if (draw_material.w > 1.5f)
            {
                _5571 = _10441;
                break;
            }
            if (draw_material.w > 0.5f)
            {
                _5571 = _10440;
                break;
            }
            _5571 = _10439;
            break;
        } while(false);
        float3 _5597 = float3(_5571, 1.0f);
        float _5601 = dot(draw_uvU.xyz, _5597);
        float _5605 = dot(draw_uvV.xyz, _5597);
        float2 _5594;
        if (draw_options.y > 0.0f)
        {
            _5594 = float2(_5601, 1.0f - _5605);
        }
        else
        {
            _5594 = float2(_5601, _5605);
        }
        float4 _sampled = base.Sample(_base_sampler, _5594);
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
            float3 _542 = frac(float3(1.0f, 255.0f, 65025.0f) * clamp(gl_FragCoord.z, 0.0f, 0.999999940395355224609375f));
            float2 _548 = _542.xy - (_542.yz * 0.0039215688593685626983642578125f.xx);
            float3 _10501 = _542;
            _10501.x = _548.x;
            _10501.y = _548.y;
            entryPointParam_mesh3dFragment = float4(_10501, 1.0f);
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
            uint _5623_dummy_parameter;
            uint2 _5623 = spvTextureSize(sceneDepthImage, uint(0), _5623_dummy_parameter);
            float4 _sampled_1 = sceneDepthImage.Load(int3(int3(clamp(int2(floor(gl_FragCoord.xy)), int2(0, 0), int2(float2(float(_5623.x), float(_5623.y))) - int2(1, 1)), 0).xy, 0));
            float sceneD = _sampled_1.x;
            if (sceneD < 1.0f)
            {
                float2 _692 = ((gl_FragCoord.xy * draw_sceneDepthParams.xy) * 2.0f) - 1.0f.xx;
                _692.y = _692.y * draw_sceneDepthParams.w;
                float4 _706 = mul(draw_inverseViewProjection, float4(_692, sceneD, 1.0f));
                alpha *= smoothstep(0.0f, draw_sceneDepthParams.z, length((_706.xyz / _706.w.xxx) - input_worldPosition));
            }
        }
        float3 geomNormal;
        if (draw_attributes.z > 0.0f)
        {
            if (texel.w > 0.0f)
            {
                geomNormal = texel.xyz / texel.w.xxx;
            }
            else
            {
                geomNormal = 0.0f.xxx;
            }
            float4 _10507 = texel;
            _10507.x = geomNormal.x;
            _10507.y = geomNormal.y;
            _10507.z = geomNormal.z;
            texel = _10507;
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
            geomNormal = normalize(input_worldNormal) * roughness;
        }
        else
        {
            geomNormal = normalize(cross(ddx(input_worldPosition), -ddy(input_worldPosition)));
        }
        float metallic;
        if (draw_mapFlags.x != 0.0f)
        {
            float _5650 = abs(draw_mapFlags.x) - 1.0f;
            float2 _10447 = input_texcoord;
            float2 _10448 = input_texcoord1;
            float2 _10449 = input_texcoord2;
            float2 _10450 = input_texcoord3;
            float2 _5652;
            do
            {
                if (_5650 > 2.5f)
                {
                    _5652 = _10450;
                    break;
                }
                if (_5650 > 1.5f)
                {
                    _5652 = _10449;
                    break;
                }
                if (_5650 > 0.5f)
                {
                    _5652 = _10448;
                    break;
                }
                _5652 = _10447;
                break;
            } while(false);
            float2 _5675;
            if (draw_mapFlags.x < 0.0f)
            {
                _5675 = float2(_5652.x, 1.0f - _5652.y);
            }
            else
            {
                _5675 = _5652;
            }
            float4 _sampled_2 = metallicRoughnessMap.Sample(_metallicRoughnessMap_sampler, _5675);
            roughness = draw_physical.z * _sampled_2.y;
            metallic = draw_physical.y * _sampled_2.z;
        }
        else
        {
            roughness = draw_physical.z;
            metallic = draw_physical.y;
        }
        float3 normal;
        if (draw_mapFlags.y != 0.0f)
        {
            float _5690 = abs(draw_mapFlags.y) - 1.0f;
            float2 _10455 = input_texcoord;
            float2 _10456 = input_texcoord1;
            float2 _10457 = input_texcoord2;
            float2 _10458 = input_texcoord3;
            float2 _5692;
            do
            {
                if (_5690 > 2.5f)
                {
                    _5692 = _10458;
                    break;
                }
                if (_5690 > 1.5f)
                {
                    _5692 = _10457;
                    break;
                }
                if (_5690 > 0.5f)
                {
                    _5692 = _10456;
                    break;
                }
                _5692 = _10455;
                break;
            } while(false);
            float2 _5715;
            if (draw_mapFlags.y < 0.0f)
            {
                _5715 = float2(_5692.x, 1.0f - _5692.y);
            }
            else
            {
                _5715 = _5692;
            }
            float4 _sampled_3 = normalMap.Sample(_normalMap_sampler, _5715);
            float3 encoded = _sampled_3.xyz;
            if (draw_probeGrid.w > 0.5f)
            {
                float3 _5826;
                do
                {
                    float3 _5835 = input_worldTangent.xyz - (geomNormal * dot(geomNormal, input_worldTangent.xyz));
                    float _5836 = dot(_5835, _5835);
                    if (_5836 < 9.9999999600419720025001879548654e-13f)
                    {
                        _5826 = geomNormal;
                        break;
                    }
                    float3 _5841 = _5835 * rsqrt(_5836);
                    float _5827;
                    if (input_worldTangent.w < 0.0f)
                    {
                        _5827 = -1.0f;
                    }
                    else
                    {
                        _5827 = 1.0f;
                    }
                    float3 _5852 = (encoded * 2.0f) - 1.0f.xxx;
                    float3 _5862 = ((_5841 * (_5852.x * draw_physical.w)) + ((cross(geomNormal, _5841) * _5827) * (_5852.y * draw_physical.w))) + (geomNormal * _5852.z);
                    float3 _5828;
                    if (dot(_5862, _5862) > 9.9999999600419720025001879548654e-13f)
                    {
                        _5828 = normalize(_5862);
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
                float3 _5729 = ddx(input_worldPosition);
                float3 _5736 = ddy(input_worldPosition);
                float3 _5733 = -_5736;
                float2 _5739 = ddx(_5692);
                float2 _5746 = ddy(_5692);
                float2 _5743 = -_5746;
                float3 _5748;
                do
                {
                    float _5754 = _5739.x;
                    float _5755 = _5743.y;
                    float _5757 = _5739.y;
                    float _5758 = _5743.x;
                    float _5760 = (_5754 * _5755) - (_5757 * _5758);
                    if (abs(_5760) < 9.999999717180685365747194737196e-10f)
                    {
                        _5748 = geomNormal;
                        break;
                    }
                    float _5813;
                    if (_5760 > 0.0f)
                    {
                        _5813 = 1.0f;
                    }
                    else
                    {
                        if (_5760 < 0.0f)
                        {
                            _5813 = -1.0f;
                        }
                        else
                        {
                            _5813 = 0.0f;
                        }
                    }
                    float3 _5769 = ((_5729 * _5755) - (_5733 * _5757)) * _5813;
                    float3 _5772 = _5769 - (geomNormal * dot(geomNormal, _5769));
                    float _5773 = dot(_5772, _5772);
                    if (_5773 < 9.9999999600419720025001879548654e-13f)
                    {
                        _5748 = geomNormal;
                        break;
                    }
                    float3 _5778 = _5772 * rsqrt(_5773);
                    float3 _5779 = cross(geomNormal, _5778);
                    float _5749;
                    if (dot(_5779, ((_5733 * _5754) - (_5729 * _5758)) * _5813) < 0.0f)
                    {
                        _5749 = -1.0f;
                    }
                    else
                    {
                        _5749 = 1.0f;
                    }
                    float3 _5793 = (encoded * 2.0f) - 1.0f.xxx;
                    float3 _5803 = ((_5778 * (_5793.x * draw_physical.w)) + ((_5779 * _5749) * (_5793.y * draw_physical.w))) + (geomNormal * _5793.z);
                    float3 _5750;
                    if (dot(_5803, _5803) > 9.9999999600419720025001879548654e-13f)
                    {
                        _5750 = normalize(_5803);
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
        if (draw_shadow.z == 4.0f)
        {
            entryPointParam_mesh3dFragment = float4((normal * 0.5f) + 0.5f.xxx, roughness);
            break;
        }
        float ambientOcclusion;
        if (draw_mapFlags.z != 0.0f)
        {
            float _5875 = abs(draw_mapFlags.z) - 1.0f;
            float2 _10463 = input_texcoord;
            float2 _10464 = input_texcoord1;
            float2 _10465 = input_texcoord2;
            float2 _10466 = input_texcoord3;
            float2 _5877;
            do
            {
                if (_5875 > 2.5f)
                {
                    _5877 = _10466;
                    break;
                }
                if (_5875 > 1.5f)
                {
                    _5877 = _10465;
                    break;
                }
                if (_5875 > 0.5f)
                {
                    _5877 = _10464;
                    break;
                }
                _5877 = _10463;
                break;
            } while(false);
            float2 _5900;
            if (draw_mapFlags.z < 0.0f)
            {
                _5900 = float2(_5877.x, 1.0f - _5877.y);
            }
            else
            {
                _5900 = _5877;
            }
            ambientOcclusion = lerp(1.0f, occlusionMap.Sample(_occlusionMap_sampler, _5900).x, draw_emission.w);
        }
        else
        {
            ambientOcclusion = 1.0f;
        }
        float3 mappedEmission;
        if (draw_mapFlags.w != 0.0f)
        {
            float _5915 = abs(draw_mapFlags.w) - 1.0f;
            float2 _10471 = input_texcoord;
            float2 _10472 = input_texcoord1;
            float2 _10473 = input_texcoord2;
            float2 _10474 = input_texcoord3;
            float2 _5917;
            do
            {
                if (_5915 > 2.5f)
                {
                    _5917 = _10474;
                    break;
                }
                if (_5915 > 1.5f)
                {
                    _5917 = _10473;
                    break;
                }
                if (_5915 > 0.5f)
                {
                    _5917 = _10472;
                    break;
                }
                _5917 = _10471;
                break;
            } while(false);
            float2 _5940;
            if (draw_mapFlags.w < 0.0f)
            {
                _5940 = float2(_5917.x, 1.0f - _5917.y);
            }
            else
            {
                _5940 = _5917;
            }
            mappedEmission = draw_emission.xyz * emissiveMap.Sample(_emissiveMap_sampler, _5940).xyz;
        }
        else
        {
            mappedEmission = draw_emission.xyz;
        }
        float3 albedo = (texel.xyz * draw_tint.xyz) * input_vertexColor.xyz;
        int debugView = int(draw_options.w + 0.5f);
        if (debugView != 0)
        {
            float4 _5953;
            do
            {
                if (debugView == 1)
                {
                    _5953 = float4(0.819999992847442626953125f, 0.89999997615814208984375f, 1.0f, 1.0f);
                    break;
                }
                if (debugView == 2)
                {
                    _5953 = float4(albedo * alpha, alpha);
                    break;
                }
                if (debugView == 3)
                {
                    _5953 = float4((normal * 0.5f) + 0.5f.xxx, 1.0f);
                    break;
                }
                if (debugView == 4)
                {
                    float _5984 = exp(length(input_worldPosition - draw_environment.data[2].xyz) * (-0.039999999105930328369140625f));
                    _5953 = float4(_5984, _5984, _5984, 1.0f);
                    break;
                }
                if (debugView == 5)
                {
                    _5953 = float4(0.10999999940395355224609375f, 0.04500000178813934326171875f, 0.017999999225139617919921875f, 0.10999999940395355224609375f);
                    break;
                }
                float4x4 _6045 = transpose(float4x4(draw_cascadeShadow.data[0], draw_cascadeShadow.data[1], draw_cascadeShadow.data[2], draw_cascadeShadow.data[3]));
                float4x4 _6049 = transpose(float4x4(draw_cascadeShadow.data[4], draw_cascadeShadow.data[5], draw_cascadeShadow.data[6], draw_cascadeShadow.data[7]));
                float4x4 _6053 = transpose(float4x4(draw_cascadeShadow.data[8], draw_cascadeShadow.data[9], draw_cascadeShadow.data[10], draw_cascadeShadow.data[11]));
                _6054 = false;
                int _6055;
                do
                {
                    int _6066 = int(draw_cascadeShadow.data[13].x);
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
                        float4 _6094 = mul(_6057, float4(input_worldPosition, 1.0f));
                        float _6096 = _6094.w;
                        float3 _6098 = _6094.xyz / _6096.xxx;
                        if (_6096 > 0.0f)
                        {
                            _6058 = abs(_6098.x) <= 1.0f;
                        }
                        else
                        {
                            _6058 = false;
                        }
                        if (_6058)
                        {
                            _6059 = abs(_6098.y) <= 1.0f;
                        }
                        else
                        {
                            _6059 = false;
                        }
                        if (_6059)
                        {
                            _6060 = _6098.z >= 0.0f;
                        }
                        else
                        {
                            _6060 = false;
                        }
                        if (_6060)
                        {
                            _6061 = _6098.z <= 1.0f;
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
                    _5954 = float3(1.0f, 0.25f, 0.20000000298023223876953125f);
                }
                else
                {
                    if (_6055 == 1)
                    {
                        _5954 = float3(0.25f, 1.0f, 0.300000011920928955078125f);
                    }
                    else
                    {
                        if (_6055 == 2)
                        {
                            _5954 = float3(0.300000011920928955078125f, 0.449999988079071044921875f, 1.0f);
                        }
                        else
                        {
                            _5954 = 0.5f.xxx;
                        }
                    }
                }
                _5953 = float4(_5954 * ((dot(albedo, float3(0.2989999949932098388671875f, 0.58700001239776611328125f, 0.114000000059604644775390625f)) * 0.5f) + 0.5f), 1.0f);
                break;
            } while(false);
            entryPointParam_mesh3dFragment = _5953;
            break;
        }
        float3 toEye = draw_environment.data[2].xyz - input_worldPosition;
        float3 eye = toEye * rsqrt(max(dot(toEye, toEye), 9.9999999747524270787835121154785e-07f));
        float3 _6142 = normal * normal;
        float3 _6139;
        if (normal.x >= 0.0f)
        {
            _6139 = draw_diffuseProbe.data[0].xyz;
        }
        else
        {
            _6139 = draw_diffuseProbe.data[1].xyz;
        }
        float3 _6149 = _6139;
        if (normal.y >= 0.0f)
        {
            _6139 = draw_diffuseProbe.data[2].xyz;
        }
        else
        {
            _6139 = draw_diffuseProbe.data[3].xyz;
        }
        float3 _6157 = _6139;
        if (normal.z >= 0.0f)
        {
            _6139 = draw_diffuseProbe.data[4].xyz;
        }
        else
        {
            _6139 = draw_diffuseProbe.data[5].xyz;
        }
        float3 probe;
        float3 light;
        if (draw_lightmap.x != 0.0f)
        {
            float2 _10479 = input_texcoord;
            float2 _10480 = input_texcoord1;
            float2 _10481 = input_texcoord2;
            float2 _10482 = input_texcoord3;
            float _7243 = abs(draw_lightmap.x) - 1.0f;
            float2 _7245;
            do
            {
                if (_7243 > 2.5f)
                {
                    _7245 = _10482;
                    break;
                }
                if (_7243 > 1.5f)
                {
                    _7245 = _10481;
                    break;
                }
                if (_7243 > 0.5f)
                {
                    _7245 = _10480;
                    break;
                }
                _7245 = _10479;
                break;
            } while(false);
            float2 _7229 = (_7245 * draw_lightmapRect.xy) + draw_lightmapRect.zw;
            float2 _7268;
            if (draw_lightmap.x < 0.0f)
            {
                _7268 = float2(_7229.x, 1.0f - _7229.y);
            }
            else
            {
                _7268 = _7229;
            }
            probe = 0.0f.xxx;
            light = lightmapImage.Sample(_lightmapImage_sampler, _7268).xyz * draw_lightmap.y;
        }
        else
        {
            if (draw_probeBoundsMin.w > 0.5f)
            {
                int _6199 = max(int(draw_probeGrid.x + 0.5f), 1);
                int _6203 = max(int(draw_probeGrid.y + 0.5f), 1);
                int _6212 = max(int(draw_probeBoundsMax.w + 0.5f), 1) - 1;
                int _6214 = _6199 - 1;
                int _6216 = _6203 - 1;
                float3 _6219 = clamp((input_worldPosition - draw_probeBoundsMin.xyz) / max(draw_probeBoundsMax.xyz - draw_probeBoundsMin.xyz, 9.9999997473787516355514526367188e-06f.xxx), 0.0f.xxx, 1.0f.xxx) * float3(float(_6212), float(_6214), float(_6216));
                int _6223 = clamp(int(floor(_6219.x)), 0, _6212);
                int _6227 = clamp(int(floor(_6219.y)), 0, _6214);
                int _6231 = clamp(int(floor(_6219.z)), 0, _6216);
                int _6233 = min((_6223 + 1), _6212);
                int _6235 = min((_6227 + 1), _6214);
                int _6237 = min((_6231 + 1), _6216);
                float3 _6242 = _6219 - float3(float(_6223), float(_6227), float(_6231));
                int _6268 = (_6231 * _6199) + _6227;
                int _6264;
                if (draw_probeGrid.z > 0.5f)
                {
                    _6264 = ((_6199 * _6203) - 1) - _6268;
                }
                else
                {
                    _6264 = _6268;
                }
                int _6276 = _6223 * 7;
                float4 _6281 = probeVolumeImage.Load(int3(int2(_6276, _6264), 0));
                float4 _6288 = probeVolumeImage.Load(int3(int2(_6276 + 1, _6264), 0));
                float4 _6295 = probeVolumeImage.Load(int3(int2(_6276 + 2, _6264), 0));
                float4 _6302 = probeVolumeImage.Load(int3(int2(_6276 + 3, _6264), 0));
                float4 _6309 = probeVolumeImage.Load(int3(int2(_6276 + 4, _6264), 0));
                float4 _6316 = probeVolumeImage.Load(int3(int2(_6276 + 5, _6264), 0));
                float _6352 = 1.09254801273345947265625f * normal.x;
                float3 _6382 = max(((((((((_6281.xyz * 0.2820949852466583251953125f) + (float3(_6281.w, _6288.xy) * (0.48860299587249755859375f * normal.y))) + (float3(_6288.zw, _6295.x) * (0.48860299587249755859375f * normal.z))) + (_6295.yzw * (0.48860299587249755859375f * normal.x))) + (_6302.xyz * (_6352 * normal.y))) + (float3(_6302.w, _6309.xy) * ((1.09254801273345947265625f * normal.y) * normal.z))) + (float3(_6309.zw, _6316.x) * (0.3153919875621795654296875f * (((3.0f * normal.z) * normal.z) - 1.0f)))) + (_6316.yzw * (_6352 * normal.z))) + (probeVolumeImage.Load(int3(int2(_6276 + 6, _6264), 0)).xyz * (0.546274006366729736328125f * ((normal.x * normal.x) - (normal.y * normal.y)))), 0.0f.xxx);
                int _6387 = (_6231 * _6199) + _6227;
                int _6383;
                if (draw_probeGrid.z > 0.5f)
                {
                    _6383 = ((_6199 * _6203) - 1) - _6387;
                }
                else
                {
                    _6383 = _6387;
                }
                int _6395 = _6233 * 7;
                float4 _6400 = probeVolumeImage.Load(int3(int2(_6395, _6383), 0));
                float4 _6407 = probeVolumeImage.Load(int3(int2(_6395 + 1, _6383), 0));
                float4 _6414 = probeVolumeImage.Load(int3(int2(_6395 + 2, _6383), 0));
                float4 _6421 = probeVolumeImage.Load(int3(int2(_6395 + 3, _6383), 0));
                float4 _6428 = probeVolumeImage.Load(int3(int2(_6395 + 4, _6383), 0));
                float4 _6435 = probeVolumeImage.Load(int3(int2(_6395 + 5, _6383), 0));
                float _6471 = 1.09254801273345947265625f * normal.x;
                float3 _6501 = max(((((((((_6400.xyz * 0.2820949852466583251953125f) + (float3(_6400.w, _6407.xy) * (0.48860299587249755859375f * normal.y))) + (float3(_6407.zw, _6414.x) * (0.48860299587249755859375f * normal.z))) + (_6414.yzw * (0.48860299587249755859375f * normal.x))) + (_6421.xyz * (_6471 * normal.y))) + (float3(_6421.w, _6428.xy) * ((1.09254801273345947265625f * normal.y) * normal.z))) + (float3(_6428.zw, _6435.x) * (0.3153919875621795654296875f * (((3.0f * normal.z) * normal.z) - 1.0f)))) + (_6435.yzw * (_6471 * normal.z))) + (probeVolumeImage.Load(int3(int2(_6395 + 6, _6383), 0)).xyz * (0.546274006366729736328125f * ((normal.x * normal.x) - (normal.y * normal.y)))), 0.0f.xxx);
                int _6506 = (_6231 * _6199) + _6235;
                int _6502;
                if (draw_probeGrid.z > 0.5f)
                {
                    _6502 = ((_6199 * _6203) - 1) - _6506;
                }
                else
                {
                    _6502 = _6506;
                }
                int _6514 = _6223 * 7;
                float4 _6519 = probeVolumeImage.Load(int3(int2(_6514, _6502), 0));
                float4 _6526 = probeVolumeImage.Load(int3(int2(_6514 + 1, _6502), 0));
                float4 _6533 = probeVolumeImage.Load(int3(int2(_6514 + 2, _6502), 0));
                float4 _6540 = probeVolumeImage.Load(int3(int2(_6514 + 3, _6502), 0));
                float4 _6547 = probeVolumeImage.Load(int3(int2(_6514 + 4, _6502), 0));
                float4 _6554 = probeVolumeImage.Load(int3(int2(_6514 + 5, _6502), 0));
                float _6590 = 1.09254801273345947265625f * normal.x;
                float3 _6620 = max(((((((((_6519.xyz * 0.2820949852466583251953125f) + (float3(_6519.w, _6526.xy) * (0.48860299587249755859375f * normal.y))) + (float3(_6526.zw, _6533.x) * (0.48860299587249755859375f * normal.z))) + (_6533.yzw * (0.48860299587249755859375f * normal.x))) + (_6540.xyz * (_6590 * normal.y))) + (float3(_6540.w, _6547.xy) * ((1.09254801273345947265625f * normal.y) * normal.z))) + (float3(_6547.zw, _6554.x) * (0.3153919875621795654296875f * (((3.0f * normal.z) * normal.z) - 1.0f)))) + (_6554.yzw * (_6590 * normal.z))) + (probeVolumeImage.Load(int3(int2(_6514 + 6, _6502), 0)).xyz * (0.546274006366729736328125f * ((normal.x * normal.x) - (normal.y * normal.y)))), 0.0f.xxx);
                int _6625 = (_6231 * _6199) + _6235;
                int _6621;
                if (draw_probeGrid.z > 0.5f)
                {
                    _6621 = ((_6199 * _6203) - 1) - _6625;
                }
                else
                {
                    _6621 = _6625;
                }
                int _6633 = _6233 * 7;
                float4 _6638 = probeVolumeImage.Load(int3(int2(_6633, _6621), 0));
                float4 _6645 = probeVolumeImage.Load(int3(int2(_6633 + 1, _6621), 0));
                float4 _6652 = probeVolumeImage.Load(int3(int2(_6633 + 2, _6621), 0));
                float4 _6659 = probeVolumeImage.Load(int3(int2(_6633 + 3, _6621), 0));
                float4 _6666 = probeVolumeImage.Load(int3(int2(_6633 + 4, _6621), 0));
                float4 _6673 = probeVolumeImage.Load(int3(int2(_6633 + 5, _6621), 0));
                float _6709 = 1.09254801273345947265625f * normal.x;
                float3 _6739 = max(((((((((_6638.xyz * 0.2820949852466583251953125f) + (float3(_6638.w, _6645.xy) * (0.48860299587249755859375f * normal.y))) + (float3(_6645.zw, _6652.x) * (0.48860299587249755859375f * normal.z))) + (_6652.yzw * (0.48860299587249755859375f * normal.x))) + (_6659.xyz * (_6709 * normal.y))) + (float3(_6659.w, _6666.xy) * ((1.09254801273345947265625f * normal.y) * normal.z))) + (float3(_6666.zw, _6673.x) * (0.3153919875621795654296875f * (((3.0f * normal.z) * normal.z) - 1.0f)))) + (_6673.yzw * (_6709 * normal.z))) + (probeVolumeImage.Load(int3(int2(_6633 + 6, _6621), 0)).xyz * (0.546274006366729736328125f * ((normal.x * normal.x) - (normal.y * normal.y)))), 0.0f.xxx);
                int _6744 = (_6237 * _6199) + _6227;
                int _6740;
                if (draw_probeGrid.z > 0.5f)
                {
                    _6740 = ((_6199 * _6203) - 1) - _6744;
                }
                else
                {
                    _6740 = _6744;
                }
                int _6752 = _6223 * 7;
                float4 _6757 = probeVolumeImage.Load(int3(int2(_6752, _6740), 0));
                float4 _6764 = probeVolumeImage.Load(int3(int2(_6752 + 1, _6740), 0));
                float4 _6771 = probeVolumeImage.Load(int3(int2(_6752 + 2, _6740), 0));
                float4 _6778 = probeVolumeImage.Load(int3(int2(_6752 + 3, _6740), 0));
                float4 _6785 = probeVolumeImage.Load(int3(int2(_6752 + 4, _6740), 0));
                float4 _6792 = probeVolumeImage.Load(int3(int2(_6752 + 5, _6740), 0));
                float _6828 = 1.09254801273345947265625f * normal.x;
                float3 _6858 = max(((((((((_6757.xyz * 0.2820949852466583251953125f) + (float3(_6757.w, _6764.xy) * (0.48860299587249755859375f * normal.y))) + (float3(_6764.zw, _6771.x) * (0.48860299587249755859375f * normal.z))) + (_6771.yzw * (0.48860299587249755859375f * normal.x))) + (_6778.xyz * (_6828 * normal.y))) + (float3(_6778.w, _6785.xy) * ((1.09254801273345947265625f * normal.y) * normal.z))) + (float3(_6785.zw, _6792.x) * (0.3153919875621795654296875f * (((3.0f * normal.z) * normal.z) - 1.0f)))) + (_6792.yzw * (_6828 * normal.z))) + (probeVolumeImage.Load(int3(int2(_6752 + 6, _6740), 0)).xyz * (0.546274006366729736328125f * ((normal.x * normal.x) - (normal.y * normal.y)))), 0.0f.xxx);
                int _6863 = (_6237 * _6199) + _6227;
                int _6859;
                if (draw_probeGrid.z > 0.5f)
                {
                    _6859 = ((_6199 * _6203) - 1) - _6863;
                }
                else
                {
                    _6859 = _6863;
                }
                int _6871 = _6233 * 7;
                float4 _6876 = probeVolumeImage.Load(int3(int2(_6871, _6859), 0));
                float4 _6883 = probeVolumeImage.Load(int3(int2(_6871 + 1, _6859), 0));
                float4 _6890 = probeVolumeImage.Load(int3(int2(_6871 + 2, _6859), 0));
                float4 _6897 = probeVolumeImage.Load(int3(int2(_6871 + 3, _6859), 0));
                float4 _6904 = probeVolumeImage.Load(int3(int2(_6871 + 4, _6859), 0));
                float4 _6911 = probeVolumeImage.Load(int3(int2(_6871 + 5, _6859), 0));
                float _6947 = 1.09254801273345947265625f * normal.x;
                float3 _6977 = max(((((((((_6876.xyz * 0.2820949852466583251953125f) + (float3(_6876.w, _6883.xy) * (0.48860299587249755859375f * normal.y))) + (float3(_6883.zw, _6890.x) * (0.48860299587249755859375f * normal.z))) + (_6890.yzw * (0.48860299587249755859375f * normal.x))) + (_6897.xyz * (_6947 * normal.y))) + (float3(_6897.w, _6904.xy) * ((1.09254801273345947265625f * normal.y) * normal.z))) + (float3(_6904.zw, _6911.x) * (0.3153919875621795654296875f * (((3.0f * normal.z) * normal.z) - 1.0f)))) + (_6911.yzw * (_6947 * normal.z))) + (probeVolumeImage.Load(int3(int2(_6871 + 6, _6859), 0)).xyz * (0.546274006366729736328125f * ((normal.x * normal.x) - (normal.y * normal.y)))), 0.0f.xxx);
                int _6982 = (_6237 * _6199) + _6235;
                int _6978;
                if (draw_probeGrid.z > 0.5f)
                {
                    _6978 = ((_6199 * _6203) - 1) - _6982;
                }
                else
                {
                    _6978 = _6982;
                }
                int _6990 = _6223 * 7;
                float4 _6995 = probeVolumeImage.Load(int3(int2(_6990, _6978), 0));
                float4 _7002 = probeVolumeImage.Load(int3(int2(_6990 + 1, _6978), 0));
                float4 _7009 = probeVolumeImage.Load(int3(int2(_6990 + 2, _6978), 0));
                float4 _7016 = probeVolumeImage.Load(int3(int2(_6990 + 3, _6978), 0));
                float4 _7023 = probeVolumeImage.Load(int3(int2(_6990 + 4, _6978), 0));
                float4 _7030 = probeVolumeImage.Load(int3(int2(_6990 + 5, _6978), 0));
                float _7066 = 1.09254801273345947265625f * normal.x;
                float3 _7096 = max(((((((((_6995.xyz * 0.2820949852466583251953125f) + (float3(_6995.w, _7002.xy) * (0.48860299587249755859375f * normal.y))) + (float3(_7002.zw, _7009.x) * (0.48860299587249755859375f * normal.z))) + (_7009.yzw * (0.48860299587249755859375f * normal.x))) + (_7016.xyz * (_7066 * normal.y))) + (float3(_7016.w, _7023.xy) * ((1.09254801273345947265625f * normal.y) * normal.z))) + (float3(_7023.zw, _7030.x) * (0.3153919875621795654296875f * (((3.0f * normal.z) * normal.z) - 1.0f)))) + (_7030.yzw * (_7066 * normal.z))) + (probeVolumeImage.Load(int3(int2(_6990 + 6, _6978), 0)).xyz * (0.546274006366729736328125f * ((normal.x * normal.x) - (normal.y * normal.y)))), 0.0f.xxx);
                int _7101 = (_6237 * _6199) + _6235;
                int _7097;
                if (draw_probeGrid.z > 0.5f)
                {
                    _7097 = ((_6199 * _6203) - 1) - _7101;
                }
                else
                {
                    _7097 = _7101;
                }
                int _7109 = _6233 * 7;
                float4 _7114 = probeVolumeImage.Load(int3(int2(_7109, _7097), 0));
                float4 _7121 = probeVolumeImage.Load(int3(int2(_7109 + 1, _7097), 0));
                float4 _7128 = probeVolumeImage.Load(int3(int2(_7109 + 2, _7097), 0));
                float4 _7135 = probeVolumeImage.Load(int3(int2(_7109 + 3, _7097), 0));
                float4 _7142 = probeVolumeImage.Load(int3(int2(_7109 + 4, _7097), 0));
                float4 _7149 = probeVolumeImage.Load(int3(int2(_7109 + 5, _7097), 0));
                float _7185 = 1.09254801273345947265625f * normal.x;
                float3 _7215 = max(((((((((_7114.xyz * 0.2820949852466583251953125f) + (float3(_7114.w, _7121.xy) * (0.48860299587249755859375f * normal.y))) + (float3(_7121.zw, _7128.x) * (0.48860299587249755859375f * normal.z))) + (_7128.yzw * (0.48860299587249755859375f * normal.x))) + (_7135.xyz * (_7185 * normal.y))) + (float3(_7135.w, _7142.xy) * ((1.09254801273345947265625f * normal.y) * normal.z))) + (float3(_7142.zw, _7149.x) * (0.3153919875621795654296875f * (((3.0f * normal.z) * normal.z) - 1.0f)))) + (_7149.yzw * (_7185 * normal.z))) + (probeVolumeImage.Load(int3(int2(_7109 + 6, _7097), 0)).xyz * (0.546274006366729736328125f * ((normal.x * normal.x) - (normal.y * normal.y)))), 0.0f.xxx);
                float3 _6252 = _6242.x.xxx;
                float3 _6258 = _6242.y.xxx;
                probe = lerp(lerp(lerp(_6382, _6501, _6252), lerp(_6620, _6739, _6252), _6258), lerp(lerp(_6858, _6977, _6252), lerp(_7096, _7215, _6252), _6258), _6242.z.xxx);
            }
            else
            {
                probe = ((_6149 * _6142.x) + (_6157 * _6142.y)) + (_6139 * _6142.z);
            }
            light = draw_environment.data[0].xyz;
        }
        float3 reflected_2 = (((light + probe) * albedo) * (1.0f - metallic)) * ambientOcclusion;
        float probeW;
        float3 reflected;
        if (draw_physical.x > 0.0f)
        {
            if (draw_reflectionOrigin.w > 0.0f)
            {
                float _7281;
                do
                {
                    float3 _7287 = min(input_worldPosition - draw_reflectionBoundsMin.xyz, draw_reflectionBoundsMax.xyz - input_worldPosition);
                    float _7292 = min(min(_7287.x, _7287.y), _7287.z);
                    if (_7292 <= 0.0f)
                    {
                        _7281 = 0.0f;
                        break;
                    }
                    if (draw_reflectionBoundsMax.w <= 9.9999997473787516355514526367188e-06f)
                    {
                        _7281 = 1.0f;
                        break;
                    }
                    _7281 = clamp(_7292 / draw_reflectionBoundsMax.w, 0.0f, 1.0f);
                    break;
                } while(false);
                if (_7281 > 0.0f)
                {
                    uint _7309_dummy_parameter;
                    uint2 _7309 = spvTextureSize(reflectionProbeImage, uint(0), _7309_dummy_parameter);
                    float2 _7316 = float2(float(_7309.x), float(_7309.y));
                    float3 _7317;
                    if (dot(eye, eye) > 0.0f)
                    {
                        _7317 = normalize(reflect(-eye, normal));
                    }
                    else
                    {
                        _7317 = normal;
                    }
                    float3 _7318;
                    if (draw_reflectionBoundsMin.w > 0.5f)
                    {
                        float3 _7431;
                        do
                        {
                            float _7432;
                            if (abs(_7317.x) < 9.9999999747524270787835121154785e-07f)
                            {
                                if (_7317.x < 0.0f)
                                {
                                    _7432 = -9.9999999747524270787835121154785e-07f;
                                }
                                else
                                {
                                    _7432 = 9.9999999747524270787835121154785e-07f;
                                }
                            }
                            else
                            {
                                _7432 = _7317.x;
                            }
                            float _7433;
                            if (abs(_7317.y) < 9.9999999747524270787835121154785e-07f)
                            {
                                if (_7317.y < 0.0f)
                                {
                                    _7433 = -9.9999999747524270787835121154785e-07f;
                                }
                                else
                                {
                                    _7433 = 9.9999999747524270787835121154785e-07f;
                                }
                            }
                            else
                            {
                                _7433 = _7317.y;
                            }
                            float _7434;
                            if (abs(_7317.z) < 9.9999999747524270787835121154785e-07f)
                            {
                                if (_7317.z < 0.0f)
                                {
                                    _7434 = -9.9999999747524270787835121154785e-07f;
                                }
                                else
                                {
                                    _7434 = 9.9999999747524270787835121154785e-07f;
                                }
                            }
                            else
                            {
                                _7434 = _7317.z;
                            }
                            float3 _7472 = float3(_7432, _7433, _7434);
                            float3 _7477 = max((draw_reflectionBoundsMin.xyz - input_worldPosition) / _7472, (draw_reflectionBoundsMax.xyz - input_worldPosition) / _7472);
                            float _7482 = min(min(_7477.x, _7477.y), _7477.z);
                            if (_7482 <= 0.0f)
                            {
                                _7431 = _7317;
                                break;
                            }
                            float3 _7488 = (input_worldPosition + (_7317 * _7482)) - draw_reflectionOrigin.xyz;
                            float3 _7435;
                            if (dot(_7488, _7488) > 1.0000000133514319600180897396058e-10f)
                            {
                                _7435 = normalize(_7488);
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
                    if (abs(_7318.y) < 0.89999997615814208984375f)
                    {
                        _7319 = float3(0.0f, 1.0f, 0.0f);
                    }
                    else
                    {
                        _7319 = float3(1.0f, 0.0f, 0.0f);
                    }
                    float3 _7358 = normalize(cross(_7319, _7318));
                    float3 _7360 = cross(_7318, _7358);
                    float _7361 = roughness * roughness;
                    float3 _7320 = 0.0f.xxx;
                    int _7322 = 0;
                    float3 _7321 = 0.0f.xxx;
                    float3 _7323;
                    float _7324;
                    float3 _7325;
                    float3 _7326;
                    float2 _7498;
                    bool _7526;
                    int _7527;
                    float _7528;
                    float2 _7529;
                    [loop]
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
                            _7325 = normalize(_7318 + (_7323 * _7324));
                        }
                        if (draw_clusterParams.z > 0.5f)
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
                                bool _7585 = _7325.x >= 0.0f;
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
                                _7529 = float2(_7528, -_7325.y) / max(_7533, 9.9999999747524270787835121154785e-07f).xx;
                            }
                            else
                            {
                                float _7543 = _7532.z;
                                if (_7534 >= _7543)
                                {
                                    bool _7566 = _7325.y >= 0.0f;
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
                                    _7529 = float2(_7325.x, _7528) / max(_7534, 9.9999999747524270787835121154785e-07f).xx;
                                }
                                else
                                {
                                    bool _7547 = _7325.z >= 0.0f;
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
                                    _7529 = float2(_7528, -_7325.y) / max(_7543, 9.9999999747524270787835121154785e-07f).xx;
                                }
                            }
                            float2 _7605 = 0.5f.xx / max(_7316 * float2(0.3333333432674407958984375f, 0.5f), 1.0f.xx);
                            float2 _7621 = (clamp((_7529 * 0.5f) + 0.5f.xx, _7605, 1.0f.xx - _7605) + float2(float(_7527 - 3 * (_7527 / 3)), float(_7527 / 3))) * float2(0.3333333432674407958984375f, 0.5f);
                            float _7623 = _7621.y;
                            _7498 = float2(_7621.x, lerp(_7623, 1.0f - _7623, draw_clusterDepthParams.w));
                        }
                        else
                        {
                            float _7522 = acos(clamp(_7325.y, -1.0f, 1.0f)) * 0.3183098733425140380859375f;
                            _7498 = float2(frac(atan2(_7325.z, _7325.x) * 0.15915493667125701904296875f), lerp(_7522, 1.0f - _7522, draw_clusterDepthParams.w));
                        }
                        float3 _7511 = reflectionProbeImage.SampleLevel(_reflectionProbeImage_sampler, _7498, 0.0f).xyz;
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
                    float3 _7410 = lerp(0.039999999105930328369140625f.xxx, albedo, metallic.xxx);
                    reflected = reflected_2 + (((lerp(_7320, _7321 * 0.25f, (_7361 * 0.800000011920928955078125f).xxx) * (_7410 + ((max((1.0f - roughness).xxx, _7410) - _7410) * pow(1.0f - max(dot(normal, eye), 0.0f), 5.0f)))) * draw_reflectionOrigin.w) * (ambientOcclusion * _7281));
                }
                else
                {
                    reflected = reflected_2;
                }
                probeW = _7281;
            }
            else
            {
                probeW = 0.0f;
                reflected = reflected_2;
            }
            if (probeW < 1.0f)
            {
                directionalShadow = draw_environment.data[21].z > 0.0f;
            }
            else
            {
                directionalShadow = false;
            }
            if (directionalShadow)
            {
                float3 _7627;
                if (dot(eye, eye) > 0.0f)
                {
                    _7627 = normalize(reflect(-eye, normal));
                }
                else
                {
                    _7627 = normal;
                }
                float3 _7628;
                if (abs(_7627.y) < 0.89999997615814208984375f)
                {
                    _7628 = float3(0.0f, 1.0f, 0.0f);
                }
                else
                {
                    _7628 = float3(1.0f, 0.0f, 0.0f);
                }
                float3 _7653 = normalize(cross(_7628, _7627));
                float3 _7655 = cross(_7627, _7653);
                float _7656 = roughness * roughness;
                float _7657 = _7656 * 5.0f;
                float _7737 = acos(clamp(_7627.y, -1.0f, 1.0f)) * 0.3183098733425140380859375f;
                int _7630 = 0;
                float3 _7629 = 0.0f.xxx;
                float3 _7631;
                float _7632;
                [loop]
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
                    float3 _7689 = normalize(_7627 + (_7631 * _7632));
                    float _7751 = acos(clamp(_7689.y, -1.0f, 1.0f)) * 0.3183098733425140380859375f;
                    _7630++;
                    _7629 += specularImage.SampleLevel(_specularImage_sampler, float2(frac(atan2(_7689.z, _7689.x) * 0.15915493667125701904296875f), lerp(_7751, 1.0f - _7751, draw_environment.data[21].w)), _7657).xyz;
                    continue;
                }
                float3 _7706 = lerp(0.039999999105930328369140625f.xxx, albedo, metallic.xxx);
                reflected += ((((lerp(specularImage.SampleLevel(_specularImage_sampler, float2(frac(atan2(_7627.z, _7627.x) * 0.15915493667125701904296875f), lerp(_7737, 1.0f - _7737, draw_environment.data[21].w)), _7657).xyz, _7629 * 0.25f, (_7656 * 0.800000011920928955078125f).xxx) * (_7706 + ((max((1.0f - roughness).xxx, _7706) - _7706) * pow(1.0f - clamp(dot(normal, eye), 0.0f, 1.0f), 5.0f)))) * (1.0f.xxx + (_7706 * ((_7656 * 0.449999988079071044921875f) * metallic)))) * draw_environment.data[21].z) * (ambientOcclusion * (1.0f - probeW)));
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
        bool _38;
        float3 sunDir;
        int radius;
        int y;
        int x;
        if (draw_shadow.w == 2.0f)
        {
            float3 _2740 = input_worldPosition - float4(draw_shadowView[0].w, draw_shadowView[1].w, draw_shadowView[2].w, _10579).xyz;
            uint _9208_dummy_parameter;
            uint2 _9208 = spvTextureSize(shadowImage, uint(0), _9208_dummy_parameter);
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
                    bool _9272 = _2740.x >= 0.0f;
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
                        bool _9255 = _2740.y >= 0.0f;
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
                        bool _9240 = _2740.z >= 0.0f;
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
                float4 _9346 = float4(_10579, _10579, _10579, draw_shadowView[3].x);
                float _9287 = _9346.w;
                float4 _9365 = float4(_10579, _10579, _10579, draw_shadowView[3].y);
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
                    _9217 = float3(0.0f, 0.0f, -1.0f);
                    break;
                }
                float2 _9300 = float2(1.5f, 1.0f) / float2(float(_9208.x), float(_9208.y));
                _9217 = float3((clamp(((_9221.xy * float2(0.5f, -0.5f)) / _9221.z.xx) + 0.5f.xx, _9300, 1.0f.xx - _9300) + float2(float(_9219 - 3 * (_9219 / 3)), float(_9219 / 3))) * float2(0.3333333432674407958984375f, 0.5f), (_9289 / (_9289 - _9287)) * (1.0f - (_9287 / _9221.z)));
                break;
            } while(false);
            float2 _45;
            if (draw_options.z > 0.0f)
            {
                _45 = float2(_9217.x, 1.0f - _9217.y);
            }
            else
            {
                _45 = _9217.xy;
            }
            if ((_9217.z - draw_shadow.x) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _45, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
            {
                ambientOcclusion = 1.0f - draw_shadow.y;
            }
            else
            {
                ambientOcclusion = 1.0f;
            }
            probeW = ambientOcclusion;
        }
        else
        {
            if (draw_shadow.w == 5.0f)
            {
                radius = 0;
                for (;;)
                {
                    if (!(radius < int(draw_environment.data[0].w)))
                    {
                        sunDir = float3(0.0f, 1.0f, 0.0f);
                        break;
                    }
                    int _2986 = 4 + (2 * radius);
                    if (draw_environment.data[_2986].w == 0.0f)
                    {
                        sunDir = normalize(draw_environment.data[_2986].xyz);
                        break;
                    }
                    radius++;
                    continue;
                }
                float _8307;
                do
                {
                    float _8323 = clamp(dot(geomNormal, sunDir), 0.0f, 1.0f);
                    float _8325 = frac(52.98291778564453125f * frac(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375f, 0.005837149918079376220703125f)))) * 6.283185482025146484375f;
                    bool _8308;
                    if (draw_shadow.w == 4.0f)
                    {
                        _8308 = true;
                    }
                    else
                    {
                        _8308 = draw_shadow.w == 5.0f;
                    }
                    int _8309;
                    int _8310;
                    float _8311;
                    float _8312;
                    if (_8308)
                    {
                        int _8343 = int(draw_cascadeShadow.data[13].x);
                        if (_8343 < 2)
                        {
                            _8307 = 1.0f;
                            break;
                        }
                        float4x4 _8704 = transpose(float4x4(draw_cascadeShadow.data[0], draw_cascadeShadow.data[1], draw_cascadeShadow.data[2], draw_cascadeShadow.data[3]));
                        float4x4 _8708 = transpose(float4x4(draw_cascadeShadow.data[4], draw_cascadeShadow.data[5], draw_cascadeShadow.data[6], draw_cascadeShadow.data[7]));
                        float4x4 _8712 = transpose(float4x4(draw_cascadeShadow.data[8], draw_cascadeShadow.data[9], draw_cascadeShadow.data[10], draw_cascadeShadow.data[11]));
                        float _8374 = 1.0f - _8323;
                        float3 _8378 = input_worldPosition + (geomNormal * (0.0599999986588954925537109375f + (0.10999999940395355224609375f * _8374)));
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
                                _8311 = 0.0f;
                                break;
                            }
                            if (_8309 >= _8343)
                            {
                                _8310 = -1;
                                _8311 = 0.0f;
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
                            float4 _8403 = mul(_8313, float4(_8378, 1.0f));
                            float _8405 = _8403.w;
                            float3 _8407 = _8403.xyz / _8405.xxx;
                            if (_8405 > 0.0f)
                            {
                                _8308 = abs(_8407.x) <= 0.9900000095367431640625f;
                            }
                            else
                            {
                                _8308 = false;
                            }
                            if (_8308)
                            {
                                _8314 = abs(_8407.y) <= 0.9900000095367431640625f;
                            }
                            else
                            {
                                _8314 = false;
                            }
                            if (_8314)
                            {
                                _8315 = _8407.z >= 0.0f;
                            }
                            else
                            {
                                _8315 = false;
                            }
                            if (_8315)
                            {
                                _8316 = _8407.z <= 1.0f;
                            }
                            else
                            {
                                _8316 = false;
                            }
                            if (_8316)
                            {
                                _8310 = _8309;
                                _8311 = max(abs(_8407.x), abs(_8407.y));
                                break;
                            }
                            _8309++;
                            continue;
                        }
                        if (_8310 < 0)
                        {
                            _8307 = 1.0f;
                            break;
                        }
                        float _8457 = draw_cascadeShadow.data[14].z / float(_8343);
                        float _8462 = draw_cascadeShadow.data[13].y * (1.0f + (1.35000002384185791015625f * _8374));
                        bool _8466 = _8310 == 0;
                        if (_8466)
                        {
                            _8312 = 1.0f;
                        }
                        else
                        {
                            if (_8310 == 1)
                            {
                                _8312 = 1.85000002384185791015625f;
                            }
                            else
                            {
                                _8312 = 3.0f;
                            }
                        }
                        float _8476 = 0.054999999701976776123046875f + (0.0949999988079071044921875f * _8374);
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
                        float4 _8496 = float4(draw_cascadeShadow.data[14].x + (float(_8310) * _8457), draw_cascadeShadow.data[14].y, _8457, draw_cascadeShadow.data[14].w);
                        float _8498 = _8462 * _8312;
                        float _8714;
                        do
                        {
                            float4 _8726 = mul(_8313, float4(input_worldPosition + (geomNormal * (_8476 * _8312)), 1.0f));
                            float _8728 = _8726.w;
                            float3 _8730 = _8726.xyz / _8728.xxx;
                            bool _8715;
                            if (_8728 <= 0.0f)
                            {
                                _8715 = true;
                            }
                            else
                            {
                                float2 _8734 = abs(_8730.xy);
                                _8715 = any(bool2(_8734.x > 0.99500000476837158203125f.xx.x, _8734.y > 0.99500000476837158203125f.xx.y));
                            }
                            if (_8715)
                            {
                                _8715 = true;
                            }
                            else
                            {
                                _8715 = _8730.z < 0.0f;
                            }
                            if (_8715)
                            {
                                _8715 = true;
                            }
                            else
                            {
                                _8715 = _8730.z > 1.0f;
                            }
                            if (_8715)
                            {
                                _8714 = 1.0f;
                                break;
                            }
                            uint _8876_dummy_parameter;
                            uint2 _8876 = spvTextureSize(shadowImage, uint(0), _8876_dummy_parameter);
                            float2 _8883 = float2(float(_8876.x), float(_8876.y));
                            float2 _8756 = _8496.zw * _8883;
                            float2 _8761 = ((_8730.xy * float2(0.5f, -0.5f)) + 0.5f.xx) * _8756;
                            int _8716 = 0;
                            float _8718 = 0.0f;
                            int _8717 = 0;
                            for (;;)
                            {
                                if (!(_8716 < 8))
                                {
                                    break;
                                }
                                float _8886 = float(_8716);
                                float _8892 = (_8886 * 2.3999631404876708984375f) + _8325;
                                float2 _8782 = _8496.xy + (clamp(_8761 + ((float2(cos(_8892), sin(_8892)) * sqrt((_8886 + 0.5f) * 0.125f)) * 5.5f), 0.5f.xx, _8756 - 0.5f.xx) / _8883);
                                float _8784 = _8782.y;
                                _8782.y = lerp(_8784, 1.0f - _8784, draw_options.z);
                                float _8899 = dot(shadowImage.SampleLevel(_shadowImage_sampler, _8782, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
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
                                _8714 = 1.0f;
                                break;
                            }
                            float _8816 = _8730.z;
                            float _8821 = clamp(1.14999997615814208984375f + (max(_8816 - (_8718 / float(_8717)), 0.0f) * (130.0f / _8312)), 1.14999997615814208984375f, 7.5f);
                            _8716 = 0;
                            float _8720 = 0.0f;
                            for (;;)
                            {
                                if (!(_8716 < 16))
                                {
                                    break;
                                }
                                float _8902 = float(_8716);
                                float _8908 = (_8902 * 2.3999631404876708984375f) + _8325;
                                float2 _8839 = _8496.xy + (clamp(_8761 + ((float2(cos(_8908), sin(_8908)) * sqrt((_8902 + 0.5f) * 0.0625f)) * _8821), 0.5f.xx, _8756 - 0.5f.xx) / _8883);
                                float _8841 = _8839.y;
                                _8839.y = lerp(_8841, 1.0f - _8841, draw_options.z);
                                if ((_8816 - _8498) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _8839, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                                {
                                    _8718 = 1.0f;
                                }
                                else
                                {
                                    _8718 = 0.0f;
                                }
                                _8716++;
                                _8720 += _8718;
                                continue;
                            }
                            _8714 = 1.0f - (draw_cascadeShadow.data[13].z * (_8720 * 0.0625f));
                            break;
                        } while(false);
                        if (draw_cascadeShadow.data[12].w > 0.0f)
                        {
                            _8308 = (_8310 + 1) < _8343;
                        }
                        else
                        {
                            _8308 = false;
                        }
                        if (_8308)
                        {
                            float _8517 = smoothstep(1.0f - draw_cascadeShadow.data[12].w, 1.0f, _8311);
                            if (_8517 > 0.0f)
                            {
                                int _8521 = _8310 + 1;
                                bool _8522 = _8521 == 1;
                                float _8317;
                                if (_8522)
                                {
                                    _8317 = 1.85000002384185791015625f;
                                }
                                else
                                {
                                    _8317 = 3.0f;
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
                                float4 _8536 = float4(draw_cascadeShadow.data[14].x + (float(_8521) * _8457), draw_cascadeShadow.data[14].y, _8457, draw_cascadeShadow.data[14].w);
                                float _8538 = _8462 * _8317;
                                float _8917;
                                do
                                {
                                    float4 _8929 = mul(_8318, float4(input_worldPosition + (geomNormal * (_8476 * _8317)), 1.0f));
                                    float _8931 = _8929.w;
                                    float3 _8933 = _8929.xyz / _8931.xxx;
                                    bool _8918;
                                    if (_8931 <= 0.0f)
                                    {
                                        _8918 = true;
                                    }
                                    else
                                    {
                                        float2 _8937 = abs(_8933.xy);
                                        _8918 = any(bool2(_8937.x > 0.99500000476837158203125f.xx.x, _8937.y > 0.99500000476837158203125f.xx.y));
                                    }
                                    if (_8918)
                                    {
                                        _8918 = true;
                                    }
                                    else
                                    {
                                        _8918 = _8933.z < 0.0f;
                                    }
                                    if (_8918)
                                    {
                                        _8918 = true;
                                    }
                                    else
                                    {
                                        _8918 = _8933.z > 1.0f;
                                    }
                                    if (_8918)
                                    {
                                        _8917 = 1.0f;
                                        break;
                                    }
                                    uint _9079_dummy_parameter;
                                    uint2 _9079 = spvTextureSize(shadowImage, uint(0), _9079_dummy_parameter);
                                    float2 _9086 = float2(float(_9079.x), float(_9079.y));
                                    float2 _8959 = _8536.zw * _9086;
                                    float2 _8964 = ((_8933.xy * float2(0.5f, -0.5f)) + 0.5f.xx) * _8959;
                                    int _8919 = 0;
                                    float _8921 = 0.0f;
                                    int _8920 = 0;
                                    for (;;)
                                    {
                                        if (!(_8919 < 8))
                                        {
                                            break;
                                        }
                                        float _9089 = float(_8919);
                                        float _9095 = (_9089 * 2.3999631404876708984375f) + _8325;
                                        float2 _8985 = _8536.xy + (clamp(_8964 + ((float2(cos(_9095), sin(_9095)) * sqrt((_9089 + 0.5f) * 0.125f)) * 5.5f), 0.5f.xx, _8959 - 0.5f.xx) / _9086);
                                        float _8987 = _8985.y;
                                        _8985.y = lerp(_8987, 1.0f - _8987, draw_options.z);
                                        float _9102 = dot(shadowImage.SampleLevel(_shadowImage_sampler, _8985, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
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
                                        _8917 = 1.0f;
                                        break;
                                    }
                                    float _9019 = _8933.z;
                                    float _9024 = clamp(1.14999997615814208984375f + (max(_9019 - (_8921 / float(_8920)), 0.0f) * (130.0f / _8317)), 1.14999997615814208984375f, 7.5f);
                                    _8919 = 0;
                                    float _8923 = 0.0f;
                                    for (;;)
                                    {
                                        if (!(_8919 < 16))
                                        {
                                            break;
                                        }
                                        float _9105 = float(_8919);
                                        float _9111 = (_9105 * 2.3999631404876708984375f) + _8325;
                                        float2 _9042 = _8536.xy + (clamp(_8964 + ((float2(cos(_9111), sin(_9111)) * sqrt((_9105 + 0.5f) * 0.0625f)) * _9024), 0.5f.xx, _8959 - 0.5f.xx) / _9086);
                                        float _9044 = _9042.y;
                                        _9042.y = lerp(_9044, 1.0f - _9044, draw_options.z);
                                        if ((_9019 - _8538) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _9042, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                                        {
                                            _8921 = 1.0f;
                                        }
                                        else
                                        {
                                            _8921 = 0.0f;
                                        }
                                        _8919++;
                                        _8923 += _8921;
                                        continue;
                                    }
                                    _8917 = 1.0f - (draw_cascadeShadow.data[13].z * (_8923 * 0.0625f));
                                    break;
                                } while(false);
                                _8307 = lerp(_8714, _8917, _8517);
                                break;
                            }
                        }
                        _8307 = _8714;
                        break;
                    }
                    if (draw_shadow.w == 1.0f)
                    {
                        _8308 = true;
                    }
                    else
                    {
                        _8308 = draw_shadow.w == 3.0f;
                    }
                    if (!_8308)
                    {
                        _8307 = 1.0f;
                        break;
                    }
                    float _8560 = 1.0f - _8323;
                    float _8569 = draw_shadow.x * (1.0f + (1.35000002384185791015625f * _8560));
                    float4 _8573 = mul(draw_shadowView, float4(input_worldPosition + (geomNormal * (0.054999999701976776123046875f + (0.0949999988079071044921875f * _8560))), 1.0f));
                    float _8575 = _8573.w;
                    float3 _8577 = _8573.xyz / _8575.xxx;
                    if (_8575 <= 0.0f)
                    {
                        _8308 = true;
                    }
                    else
                    {
                        float2 _8581 = abs(_8577.xy);
                        _8308 = any(bool2(_8581.x > 0.99500000476837158203125f.xx.x, _8581.y > 0.99500000476837158203125f.xx.y));
                    }
                    if (_8308)
                    {
                        _8308 = true;
                    }
                    else
                    {
                        _8308 = _8577.z < 0.0f;
                    }
                    if (_8308)
                    {
                        _8308 = true;
                    }
                    else
                    {
                        _8308 = _8577.z > 1.0f;
                    }
                    if (_8308)
                    {
                        _8307 = 1.0f;
                        break;
                    }
                    float2 _9124 = (_8577.xy * float2(0.5f, -0.5f)) + 0.5f.xx;
                    float2 _9119;
                    if (draw_options.z > 0.0f)
                    {
                        _9119 = float2(_9124.x, 1.0f - _9124.y);
                    }
                    else
                    {
                        _9119 = _9124;
                    }
                    uint _9143_dummy_parameter;
                    uint2 _9143 = spvTextureSize(shadowImage, uint(0), _9143_dummy_parameter);
                    float2 _8605 = 1.0f.xx / float2(float(_9143.x), float(_9143.y));
                    _8309 = 0;
                    _8311 = 0.0f;
                    _8310 = 0;
                    for (;;)
                    {
                        if (!(_8309 < 8))
                        {
                            break;
                        }
                        float _9153 = float(_8309);
                        float _9159 = (_9153 * 2.3999631404876708984375f) + _8325;
                        float _9166 = dot(shadowImage.SampleLevel(_shadowImage_sampler, clamp(_9119 + (((float2(cos(_9159), sin(_9159)) * sqrt((_9153 + 0.5f) * 0.125f)) * 6.5f) * _8605), 0.001000000047497451305389404296875f.xx, 0.999000012874603271484375f.xx), 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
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
                        _8307 = 1.0f;
                        break;
                    }
                    float _8644 = _8577.z;
                    float _8653 = clamp(1.25f + (max(_8644 - (_8311 / float(_8310)), 0.0f) * 140.0f), 1.25f, 8.5f);
                    _8309 = 0;
                    _8312 = 0.0f;
                    for (;;)
                    {
                        if (!(_8309 < 16))
                        {
                            break;
                        }
                        float _9169 = float(_8309);
                        float _9175 = (_9169 * 2.3999631404876708984375f) + _8325;
                        if ((_8644 - _8569) > dot(shadowImage.SampleLevel(_shadowImage_sampler, clamp(_9119 + (((float2(cos(_9175), sin(_9175)) * sqrt((_9169 + 0.5f) * 0.0625f)) * _8653) * _8605), 0.001000000047497451305389404296875f.xx, 0.999000012874603271484375f.xx), 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                        {
                            _8311 = 1.0f;
                        }
                        else
                        {
                            _8311 = 0.0f;
                        }
                        _8309++;
                        _8312 += _8311;
                        continue;
                    }
                    _8307 = 1.0f - (draw_shadow.y * (_8312 * 0.0625f));
                    break;
                } while(false);
                probeW = _8307;
            }
            else
            {
                if (draw_shadow.w == 4.0f)
                {
                    float4x4 _7835 = transpose(float4x4(draw_cascadeShadow.data[0], draw_cascadeShadow.data[1], draw_cascadeShadow.data[2], draw_cascadeShadow.data[3]));
                    float4x4 _7839 = transpose(float4x4(draw_cascadeShadow.data[4], draw_cascadeShadow.data[5], draw_cascadeShadow.data[6], draw_cascadeShadow.data[7]));
                    float4x4 _7843 = transpose(float4x4(draw_cascadeShadow.data[8], draw_cascadeShadow.data[9], draw_cascadeShadow.data[10], draw_cascadeShadow.data[11]));
                    uint _7850_dummy_parameter;
                    uint2 _7850 = spvTextureSize(shadowImage, uint(0), _7850_dummy_parameter);
                    float2 _7857 = float2(float(_7850.x), float(_7850.y));
                    float _7859;
                    do
                    {
                        int _7873 = int(draw_cascadeShadow.data[13].x);
                        if (_7873 < 2)
                        {
                            _7859 = 1.0f;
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
                                _7864 = 0.0f;
                                break;
                            }
                            if (_7860 >= _7873)
                            {
                                _7861 = -1;
                                _7864 = 0.0f;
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
                            float4 _7901 = mul(_7862, float4(input_worldPosition, 1.0f));
                            float _7903 = _7901.w;
                            float3 _7905 = _7901.xyz / _7903.xxx;
                            if (_7903 > 0.0f)
                            {
                                _7863 = abs(_7905.x) <= 1.0f;
                            }
                            else
                            {
                                _7863 = false;
                            }
                            if (_7863)
                            {
                                _7865 = abs(_7905.y) <= 1.0f;
                            }
                            else
                            {
                                _7865 = false;
                            }
                            if (_7865)
                            {
                                _7866 = _7905.z >= 0.0f;
                            }
                            else
                            {
                                _7866 = false;
                            }
                            if (_7866)
                            {
                                _7867 = _7905.z <= 1.0f;
                            }
                            else
                            {
                                _7867 = false;
                            }
                            if (_7867)
                            {
                                _7861 = _7860;
                                _7864 = max(abs(_7905.x), abs(_7905.y));
                                break;
                            }
                            _7860++;
                            continue;
                        }
                        if (_7861 < 0)
                        {
                            _7859 = 1.0f;
                            break;
                        }
                        float _7953 = draw_cascadeShadow.data[14].z / float(_7873);
                        bool _7955 = draw_cascadeShadow.data[13].w > 0.5f;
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
                        float4 _7973 = float4(draw_cascadeShadow.data[14].x + (float(_7861) * _7953), draw_cascadeShadow.data[14].y, _7953, draw_cascadeShadow.data[14].w);
                        float _8011;
                        do
                        {
                            float4 _8024 = mul(_7862, float4(input_worldPosition, 1.0f));
                            float _8026 = _8024.w;
                            float3 _8012 = _8024.xyz / _8026.xxx;
                            bool _8013;
                            if (_8026 <= 0.0f)
                            {
                                _8013 = true;
                            }
                            else
                            {
                                _8013 = abs(_8012.x) > 1.0f;
                            }
                            if (_8013)
                            {
                                _8013 = true;
                            }
                            else
                            {
                                _8013 = abs(_8012.y) > 1.0f;
                            }
                            if (_8013)
                            {
                                _8013 = true;
                            }
                            else
                            {
                                _8013 = _8012.z < 0.0f;
                            }
                            if (_8013)
                            {
                                _8013 = true;
                            }
                            else
                            {
                                _8013 = _8012.z > 1.0f;
                            }
                            if (_8013)
                            {
                                _8011 = 1.0f;
                                break;
                            }
                            float3 _8062 = _8012;
                            float2 _8066 = (_8062.xy * float2(0.5f, -0.5f)) + 0.5f.xx;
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
                            float _8016 = 0.0f;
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
                                    float2 _8110 = _7973.xy + (clamp((_8012.xy * _8072) + float2(float(_8017), float(_8015)), 0.5f.xx, _8072 - 0.5f.xx) / _7857);
                                    float _8112 = _8110.y;
                                    _8110.y = lerp(_8112, 1.0f - _8112, draw_options.z);
                                    if ((_8012.z - draw_cascadeShadow.data[13].y) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _8110, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                                    {
                                        _8019 = 1.0f;
                                    }
                                    else
                                    {
                                        _8019 = 0.0f;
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
                                _8016 = 9.0f;
                            }
                            else
                            {
                                _8016 = 1.0f;
                            }
                            _8011 = 1.0f - ((draw_cascadeShadow.data[13].z * _8143) / _8016);
                            break;
                        } while(false);
                        if (draw_cascadeShadow.data[12].w > 0.0f)
                        {
                            _7863 = (_7861 + 1) < _7873;
                        }
                        else
                        {
                            _7863 = false;
                        }
                        if (_7863)
                        {
                            float _7990 = smoothstep(1.0f - draw_cascadeShadow.data[12].w, 1.0f, _7864);
                            if (_7990 > 0.0f)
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
                                float4 _8002 = float4(draw_cascadeShadow.data[14].x + (float(_7994) * _7953), draw_cascadeShadow.data[14].y, _7953, draw_cascadeShadow.data[14].w);
                                float _8159;
                                do
                                {
                                    float4 _8172 = mul(_7868, float4(input_worldPosition, 1.0f));
                                    float _8174 = _8172.w;
                                    float3 _8160 = _8172.xyz / _8174.xxx;
                                    bool _8161;
                                    if (_8174 <= 0.0f)
                                    {
                                        _8161 = true;
                                    }
                                    else
                                    {
                                        _8161 = abs(_8160.x) > 1.0f;
                                    }
                                    if (_8161)
                                    {
                                        _8161 = true;
                                    }
                                    else
                                    {
                                        _8161 = abs(_8160.y) > 1.0f;
                                    }
                                    if (_8161)
                                    {
                                        _8161 = true;
                                    }
                                    else
                                    {
                                        _8161 = _8160.z < 0.0f;
                                    }
                                    if (_8161)
                                    {
                                        _8161 = true;
                                    }
                                    else
                                    {
                                        _8161 = _8160.z > 1.0f;
                                    }
                                    if (_8161)
                                    {
                                        _8159 = 1.0f;
                                        break;
                                    }
                                    float3 _8210 = _8160;
                                    float2 _8214 = (_8210.xy * float2(0.5f, -0.5f)) + 0.5f.xx;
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
                                    float _8164 = 0.0f;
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
                                            float2 _8258 = _8002.xy + (clamp((_8160.xy * _8220) + float2(float(_8165), float(_8163)), 0.5f.xx, _8220 - 0.5f.xx) / _7857);
                                            float _8260 = _8258.y;
                                            _8258.y = lerp(_8260, 1.0f - _8260, draw_options.z);
                                            if ((_8160.z - draw_cascadeShadow.data[13].y) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _8258, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                                            {
                                                _8167 = 1.0f;
                                            }
                                            else
                                            {
                                                _8167 = 0.0f;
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
                                        _8164 = 9.0f;
                                    }
                                    else
                                    {
                                        _8164 = 1.0f;
                                    }
                                    _8159 = 1.0f - ((draw_cascadeShadow.data[13].z * _8291) / _8164);
                                    break;
                                } while(false);
                                _7859 = lerp(_8011, _8159, _7990);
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
                        float4 _4350 = mul(draw_shadowView, float4(input_worldPosition, 1.0f));
                        float _4352 = _4350.w;
                        float3 q = _4350.xyz / _4352.xxx;
                        if (_4352 > 0.0f)
                        {
                            float2 _4358 = abs(q.xy);
                            _38 = all(bool2(_4358.x <= 1.0f.xx.x, _4358.y <= 1.0f.xx.y));
                        }
                        else
                        {
                            _38 = false;
                        }
                        if (_38)
                        {
                            _38 = q.z >= 0.0f;
                        }
                        else
                        {
                            _38 = false;
                        }
                        if (_38)
                        {
                            _38 = q.z <= 1.0f;
                        }
                        else
                        {
                            _38 = false;
                        }
                        if (_38)
                        {
                            float2 _7760 = (q.xy * float2(0.5f, -0.5f)) + 0.5f.xx;
                            float2 _7755;
                            if (draw_options.z > 0.0f)
                            {
                                _7755 = float2(_7760.x, 1.0f - _7760.y);
                            }
                            else
                            {
                                _7755 = _7760;
                            }
                            uint _7779_dummy_parameter;
                            uint2 _7779 = spvTextureSize(shadowImage, uint(0), _7779_dummy_parameter);
                            float2 _4388 = 1.0f.xx / float2(float(_7779.x), float(_7779.y));
                            if (draw_shadow.w == 3.0f)
                            {
                                radius = 1;
                            }
                            else
                            {
                                radius = 0;
                            }
                            int _4398 = -radius;
                            y = _4398;
                            probeW = 0.0f;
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
                                    if ((q.z - draw_shadow.x) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _7755 + (float2(float(x), float(y)) * _4388), 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                                    {
                                        ambientOcclusion = 1.0f;
                                    }
                                    else
                                    {
                                        ambientOcclusion = 0.0f;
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
                                ambientOcclusion = 9.0f;
                            }
                            else
                            {
                                ambientOcclusion = 1.0f;
                            }
                            probeW = 1.0f - ((draw_shadow.y * probeW) / ambientOcclusion);
                        }
                        else
                        {
                            probeW = 1.0f;
                        }
                    }
                    else
                    {
                        probeW = 1.0f;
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
            if (!(radius < int(draw_environment.data[0].w)))
            {
                break;
            }
            int _4482 = 2 * radius;
            int _4483 = 4 + _4482;
            bool _4487 = draw_environment.data[_4483].w > 0.0f;
            if (_4487)
            {
                sunDir = draw_environment.data[_4483].xyz - input_worldPosition;
            }
            else
            {
                sunDir = draw_environment.data[_4483].xyz;
            }
            float _4498 = max(length(sunDir), 9.9999999747524270787835121154785e-07f);
            if (_4487)
            {
                rawIdx = max(1.0f - (_4498 / draw_environment.data[_4483].w), 0.0f);
            }
            else
            {
                rawIdx = 1.0f;
            }
            int _4515 = 5 + _4482;
            if (dot(draw_spotCones.data[radius].xyz, draw_spotCones.data[radius].xyz) > 0.0f)
            {
                _9369 = smoothstep(draw_spotCones.data[radius].w, draw_environment.data[_4515].w, dot(-(sunDir / _4498.xxx), draw_spotCones.data[radius].xyz));
            }
            else
            {
                _9369 = 1.0f;
            }
            float gain = rawIdx * _9369;
            if (directionalShadow)
            {
                _38 = draw_environment.data[_4483].w == 0.0f;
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
                if (draw_shadow.w == 2.0f)
                {
                    caster = _4487;
                }
                else
                {
                    caster = false;
                }
                if (caster)
                {
                    _48 = length(draw_environment.data[_4483].xyz - float4(draw_shadowView[0].w, draw_shadowView[1].w, draw_shadowView[2].w, _10579).xyz) < 9.9999997473787516355514526367188e-05f;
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
                occlusion = 1.0f;
            }
            if (caster)
            {
                probeW = 1.0f;
            }
            int slot = radius * 6;
            int _4602 = slot + 5;
            if (draw_boundShadow.data[_4602].z == 4.0f)
            {
                _48 = true;
            }
            else
            {
                _48 = draw_boundShadow.data[_4602].z == 5.0f;
            }
            if (_48)
            {
                float4x4 _9796 = transpose(float4x4(draw_cascadeShadow.data[0], draw_cascadeShadow.data[1], draw_cascadeShadow.data[2], draw_cascadeShadow.data[3]));
                float4x4 _9800 = transpose(float4x4(draw_cascadeShadow.data[4], draw_cascadeShadow.data[5], draw_cascadeShadow.data[6], draw_cascadeShadow.data[7]));
                float4x4 _9804 = transpose(float4x4(draw_cascadeShadow.data[8], draw_cascadeShadow.data[9], draw_cascadeShadow.data[10], draw_cascadeShadow.data[11]));
                uint _9811_dummy_parameter;
                uint2 _9811 = spvTextureSize(shadowImage, uint(0), _9811_dummy_parameter);
                float2 _9818 = float2(float(_9811.x), float(_9811.y));
                do
                {
                    int _9834 = int(draw_cascadeShadow.data[13].x);
                    if (_9834 < 2)
                    {
                        _9820 = 1.0f;
                        break;
                    }
                    int _9821 = 0;
                    for (;;)
                    {
                        if (!(_9821 < 3))
                        {
                            _9822 = -1;
                            _9825 = 0.0f;
                            break;
                        }
                        if (_9821 >= _9834)
                        {
                            _9822 = -1;
                            _9825 = 0.0f;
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
                        float4 _9862 = mul(_9823, float4(input_worldPosition, 1.0f));
                        float _9864 = _9862.w;
                        float3 _9866 = _9862.xyz / _9864.xxx;
                        if (_9864 > 0.0f)
                        {
                            _9824 = abs(_9866.x) <= 1.0f;
                        }
                        else
                        {
                            _9824 = false;
                        }
                        if (_9824)
                        {
                            _9826 = abs(_9866.y) <= 1.0f;
                        }
                        else
                        {
                            _9826 = false;
                        }
                        if (_9826)
                        {
                            _9827 = _9866.z >= 0.0f;
                        }
                        else
                        {
                            _9827 = false;
                        }
                        if (_9827)
                        {
                            _9828 = _9866.z <= 1.0f;
                        }
                        else
                        {
                            _9828 = false;
                        }
                        if (_9828)
                        {
                            _9822 = _9821;
                            _9825 = max(abs(_9866.x), abs(_9866.y));
                            break;
                        }
                        _9821++;
                        continue;
                    }
                    if (_9822 < 0)
                    {
                        _9820 = 1.0f;
                        break;
                    }
                    float _9914 = draw_cascadeShadow.data[14].z / float(_9834);
                    bool _9916 = draw_cascadeShadow.data[13].w > 0.5f;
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
                    float4 _9934 = float4(draw_cascadeShadow.data[14].x + (float(_9822) * _9914), draw_cascadeShadow.data[14].y, _9914, draw_cascadeShadow.data[14].w);
                    do
                    {
                        float4 _9985 = mul(_9823, float4(input_worldPosition, 1.0f));
                        float _9987 = _9985.w;
                        float3 _9973 = _9985.xyz / _9987.xxx;
                        if (_9987 <= 0.0f)
                        {
                            _9974 = true;
                        }
                        else
                        {
                            _9974 = abs(_9973.x) > 1.0f;
                        }
                        if (_9974)
                        {
                            _9974 = true;
                        }
                        else
                        {
                            _9974 = abs(_9973.y) > 1.0f;
                        }
                        if (_9974)
                        {
                            _9974 = true;
                        }
                        else
                        {
                            _9974 = _9973.z < 0.0f;
                        }
                        if (_9974)
                        {
                            _9974 = true;
                        }
                        else
                        {
                            _9974 = _9973.z > 1.0f;
                        }
                        if (_9974)
                        {
                            _9972 = 1.0f;
                            break;
                        }
                        float3 _10023 = _9973;
                        float2 _10027 = (_10023.xy * float2(0.5f, -0.5f)) + 0.5f.xx;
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
                        float _9977 = 0.0f;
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
                                float2 _10071 = _9934.xy + (clamp((_9973.xy * _10033) + float2(float(_9978), float(_9976)), 0.5f.xx, _10033 - 0.5f.xx) / _9818);
                                float _10073 = _10071.y;
                                _10071.y = lerp(_10073, 1.0f - _10073, draw_options.z);
                                if ((_9973.z - draw_cascadeShadow.data[13].y) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _10071, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                                {
                                    _9980 = 1.0f;
                                }
                                else
                                {
                                    _9980 = 0.0f;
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
                            _9977 = 9.0f;
                        }
                        else
                        {
                            _9977 = 1.0f;
                        }
                        _9972 = 1.0f - ((draw_cascadeShadow.data[13].z * _10104) / _9977);
                        break;
                    } while(false);
                    if (draw_cascadeShadow.data[12].w > 0.0f)
                    {
                        _9824 = (_9822 + 1) < _9834;
                    }
                    else
                    {
                        _9824 = false;
                    }
                    if (_9824)
                    {
                        float _9951 = smoothstep(1.0f - draw_cascadeShadow.data[12].w, 1.0f, _9825);
                        if (_9951 > 0.0f)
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
                            float4 _9963 = float4(draw_cascadeShadow.data[14].x + (float(_9955) * _9914), draw_cascadeShadow.data[14].y, _9914, draw_cascadeShadow.data[14].w);
                            do
                            {
                                float4 _10133 = mul(_9829, float4(input_worldPosition, 1.0f));
                                float _10135 = _10133.w;
                                float3 _10121 = _10133.xyz / _10135.xxx;
                                if (_10135 <= 0.0f)
                                {
                                    _10122 = true;
                                }
                                else
                                {
                                    _10122 = abs(_10121.x) > 1.0f;
                                }
                                if (_10122)
                                {
                                    _10122 = true;
                                }
                                else
                                {
                                    _10122 = abs(_10121.y) > 1.0f;
                                }
                                if (_10122)
                                {
                                    _10122 = true;
                                }
                                else
                                {
                                    _10122 = _10121.z < 0.0f;
                                }
                                if (_10122)
                                {
                                    _10122 = true;
                                }
                                else
                                {
                                    _10122 = _10121.z > 1.0f;
                                }
                                if (_10122)
                                {
                                    _10120 = 1.0f;
                                    break;
                                }
                                float3 _10171 = _10121;
                                float2 _10175 = (_10171.xy * float2(0.5f, -0.5f)) + 0.5f.xx;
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
                                float _10125 = 0.0f;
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
                                        float2 _10219 = _9963.xy + (clamp((_10121.xy * _10181) + float2(float(_10126), float(_10124)), 0.5f.xx, _10181 - 0.5f.xx) / _9818);
                                        float _10221 = _10219.y;
                                        _10219.y = lerp(_10221, 1.0f - _10221, draw_options.z);
                                        if ((_10121.z - draw_cascadeShadow.data[13].y) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _10219, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                                        {
                                            _10128 = 1.0f;
                                        }
                                        else
                                        {
                                            _10128 = 0.0f;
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
                                    _10125 = 9.0f;
                                }
                                else
                                {
                                    _10125 = 1.0f;
                                }
                                _10120 = 1.0f - ((draw_cascadeShadow.data[13].z * _10252) / _10125);
                                break;
                            } while(false);
                            _9820 = lerp(_9972, _10120, _9951);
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
                if (draw_boundShadow.data[_4602].z > 0.0f)
                {
                    float4x4 _9403 = transpose(float4x4(draw_boundShadow.data[slot], draw_boundShadow.data[slot + 1], draw_boundShadow.data[slot + 2], draw_boundShadow.data[slot + 3]));
                    int _4636 = slot + 4;
                    uint _9410_dummy_parameter;
                    uint2 _9410 = spvTextureSize(shadowImage, uint(0), _9410_dummy_parameter);
                    float2 _9417 = float2(float(_9410.x), float(_9410.y));
                    do
                    {
                        float2 _9432 = draw_boundShadow.data[_4636].zw * _9417;
                        if (draw_boundShadow.data[_4602].z == 2.0f)
                        {
                            float3 _9487 = input_worldPosition - float4(_9403[0].w, _9403[1].w, _9403[2].w, _10579).xyz;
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
                                    bool _9654 = _9487.x >= 0.0f;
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
                                        bool _9637 = _9487.y >= 0.0f;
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
                                        bool _9622 = _9487.z >= 0.0f;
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
                                    _9599 = float3(0.0f, 0.0f, -1.0f);
                                    break;
                                }
                                float2 _9682 = float2(1.5f, 1.0f) / _9432;
                                _9599 = float3((clamp(((_9603.xy * float2(0.5f, -0.5f)) / _9603.z.xx) + 0.5f.xx, _9682, 1.0f.xx - _9682) + float2(float(_9601 - 3 * (_9601 / 3)), float(_9601 / 3))) * float2(0.3333333432674407958984375f, 0.5f), (_9671 / (_9671 - _9669)) * (1.0f - (_9669 / _9603.z)));
                                break;
                            } while(false);
                            _9420 = _9599;
                            if (_9599.z < 0.0f)
                            {
                                _9419 = 1.0f;
                                break;
                            }
                        }
                        else
                        {
                            float4 _9437 = mul(_9403, float4(input_worldPosition, 1.0f));
                            float _9439 = _9437.w;
                            _9420 = _9437.xyz / _9439.xxx;
                            if (_9439 <= 0.0f)
                            {
                                _9421 = true;
                            }
                            else
                            {
                                _9421 = abs(_9420.x) > 1.0f;
                            }
                            if (_9421)
                            {
                                _9421 = true;
                            }
                            else
                            {
                                _9421 = abs(_9420.y) > 1.0f;
                            }
                            if (_9421)
                            {
                                _9421 = true;
                            }
                            else
                            {
                                _9421 = _9420.z < 0.0f;
                            }
                            if (_9421)
                            {
                                _9421 = true;
                            }
                            else
                            {
                                _9421 = _9420.z > 1.0f;
                            }
                            if (_9421)
                            {
                                _9419 = 1.0f;
                                break;
                            }
                            float3 _9475 = _9420;
                            float2 _9479 = (_9475.xy * float2(0.5f, -0.5f)) + 0.5f.xx;
                            float3 _10550 = _9475;
                            _10550.x = _9479.x;
                            _10550.y = _9479.y;
                            _9420 = _10550;
                        }
                        if (draw_boundShadow.data[_4602].z == 3.0f)
                        {
                            _9422 = 1;
                        }
                        else
                        {
                            _9422 = 0;
                        }
                        int _9499 = -_9422;
                        int _9423 = _9499;
                        float _9424 = 0.0f;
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
                                float2 _9532 = draw_boundShadow.data[_4636].xy + (clamp((_9420.xy * _9432) + float2(float(_9425), float(_9423)), 0.5f.xx, _9432 - 0.5f.xx) / _9417);
                                float _9534 = _9532.y;
                                _9532.y = lerp(_9534, 1.0f - _9534, draw_options.z);
                                if ((_9420.z - draw_boundShadow.data[_4602].x) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _9532, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                                {
                                    _9427 = 1.0f;
                                }
                                else
                                {
                                    _9427 = 0.0f;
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
                            _9424 = 9.0f;
                        }
                        else
                        {
                            _9424 = 1.0f;
                        }
                        _9419 = 1.0f - ((draw_boundShadow.data[_4602].y * _9567) / _9424);
                        break;
                    } while(false);
                    occlusion_1 = occlusion * _9419;
                }
                else
                {
                    occlusion_1 = occlusion;
                }
            }
            float3 radiance = ((draw_environment.data[_4515].xyz * gain) * gain) * occlusion_1;
            float3 direction = sunDir / _4498.xxx;
            if (draw_physical.x > 0.0f)
            {
                do
                {
                    float _10273 = max(dot(normal, direction), 0.0f);
                    if (_10273 <= 0.0f)
                    {
                        _10268 = 0.0f.xxx;
                        break;
                    }
                    float _10278 = max(dot(normal, eye), 0.001000000047497451305389404296875f);
                    float3 _10279 = eye + direction;
                    float3 _10283 = _10279 * rsqrt(max(dot(_10279, _10279), 9.9999999747524270787835121154785e-07f));
                    float _10285 = max(dot(normal, _10283), 0.0f);
                    float _10288 = max(roughness, 0.0900000035762786865234375f);
                    float _10291 = ((_10288 * _10288) * _10288) * _10288;
                    float _10295 = ((_10285 * _10285) * (_10291 - 1.0f)) + 1.0f;
                    float _10300 = 1.0f - _10291;
                    float3 _10314 = lerp(0.039999999105930328369140625f.xxx, albedo, metallic.xxx);
                    float3 _10319 = _10314 + ((1.0f.xxx - _10314) * pow(1.0f - clamp(dot(eye, _10283), 0.0f, 1.0f), 5.0f));
                    _10268 = (((((1.0f.xxx - _10319) * albedo) * (1.0f - metallic)) * 0.3183098733425140380859375f.xxx) + ((_10319 * (_10291 / ((3.1415927410125732421875f * _10295) * _10295))) * (0.5f / max((_10273 * sqrt(((_10278 * _10278) * _10300) + _10291)) + (_10278 * sqrt(((_10273 * _10273) * _10300) + _10291)), 9.9999997473787516355514526367188e-06f)))) * _10273;
                    break;
                } while(false);
                reflected += (radiance * _10268);
            }
            else
            {
                light += (radiance * max(dot(normal, direction), 0.0f));
            }
            radius++;
            continue;
        }
        int _4996 = min(int(draw_clusterParams.x + 0.5f), 248);
        float3 reflected_1;
        if (_4996 > 0)
        {
            uint _10338_dummy_parameter;
            int _5021 = max(int(float2(_10579, float(spvTextureSize(clusterDataImage, uint(0), _10338_dummy_parameter).y)).y + 0.5f), 1);
            bool useCluster = draw_clusterGridParams.w > 0.5f;
            if (useCluster)
            {
                int _5032 = max(int(draw_clusterGridParams.x + 0.5f), 1);
                int _5037 = max(int(draw_clusterGridParams.y + 0.5f), 1);
                int _5042 = max(int(draw_clusterGridParams.z + 0.5f), 1);
                float2 ndc = input_currClip.xy / max(abs(input_currClip.w), 9.9999999747524270787835121154785e-07f).xx;
                int clusterIdx = ((clamp(int(floor((log(max(-dot(draw_clusterViewZ, float4(input_worldPosition, 1.0f)), draw_clusterDepthParams.x) / max(draw_clusterDepthParams.x, 9.9999999747524270787835121154785e-07f)) * draw_clusterDepthParams.y) * float(_5042))), 0, _5042 - 1) * (_5032 * _5037)) + (clamp(int(floor(((ndc.y * 0.5f) + 0.5f) * float(_5037))), 0, _5037 - 1) * _5032)) + clamp(int(floor(((ndc.x * 0.5f) + 0.5f) * float(_5032))), 0, _5032 - 1);
                uint _10352_dummy_parameter;
                if (draw_clusterDepthParams.z > 0.5f)
                {
                    y = (max(int(float2(_10579, float(spvTextureSize(clusterGridImage, uint(0), _10352_dummy_parameter).y)).y + 0.5f), 1) - 1) - clusterIdx;
                }
                else
                {
                    y = clusterIdx;
                }
                int _5130 = y;
                y = min(int(clusterGridImage.Load(int3(int2(0, _5130), 0)).x + 0.5f), 64);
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
                    if (draw_clusterParams.y > 0.5f)
                    {
                        row = (_5021 - 1) - e;
                    }
                    else
                    {
                        row = e;
                    }
                    float4 _sampled_5 = clusterDataImage.Load(int3(int2(0, row), 0));
                    float4 _sampled_6 = clusterDataImage.Load(int3(int2(1, row), 0));
                    float4 _sampled_7 = clusterDataImage.Load(int3(int2(2, row), 0));
                    float _5239 = _sampled_5.w;
                    bool _5240 = _5239 > 0.0f;
                    if (_5240)
                    {
                        sunDir = _sampled_5.xyz - input_worldPosition;
                    }
                    else
                    {
                        sunDir = _sampled_5.xyz;
                    }
                    float _5251 = max(length(sunDir), 9.9999999747524270787835121154785e-07f);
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
                        rawIdx = max(1.0f - (_5251 / _5239), 0.0f);
                    }
                    else
                    {
                        rawIdx = 1.0f;
                    }
                    float3 direction_1 = sunDir / _5251.xxx;
                    float3 _5272 = _sampled_7.xyz;
                    if (dot(_5272, _5272) > 0.0f)
                    {
                        _10360 = smoothstep(_sampled_7.w, _sampled_6.w, dot(-direction_1, _5272));
                    }
                    else
                    {
                        _10360 = 1.0f;
                    }
                    float gain_1 = rawIdx * _10360;
                    float3 radiance_1 = (_sampled_6.xyz * gain_1) * gain_1;
                    if (draw_physical.x > 0.0f)
                    {
                        do
                        {
                            float _10378 = max(dot(normal, direction_1), 0.0f);
                            if (_10378 <= 0.0f)
                            {
                                _10373 = 0.0f.xxx;
                                break;
                            }
                            float _10383 = max(dot(normal, eye), 0.001000000047497451305389404296875f);
                            float3 _10384 = eye + direction_1;
                            float3 _10388 = _10384 * rsqrt(max(dot(_10384, _10384), 9.9999999747524270787835121154785e-07f));
                            float _10390 = max(dot(normal, _10388), 0.0f);
                            float _10393 = max(roughness, 0.0900000035762786865234375f);
                            float _10396 = ((_10393 * _10393) * _10393) * _10393;
                            float _10400 = ((_10390 * _10390) * (_10396 - 1.0f)) + 1.0f;
                            float _10405 = 1.0f - _10396;
                            float3 _10419 = lerp(0.039999999105930328369140625f.xxx, albedo, metallic.xxx);
                            float3 _10424 = _10419 + ((1.0f.xxx - _10419) * pow(1.0f - clamp(dot(eye, _10388), 0.0f, 1.0f), 5.0f));
                            _10373 = (((((1.0f.xxx - _10424) * albedo) * (1.0f - metallic)) * 0.3183098733425140380859375f.xxx) + ((_10424 * (_10396 / ((3.1415927410125732421875f * _10400) * _10400))) * (0.5f / max((_10378 * sqrt(((_10383 * _10383) * _10405) + _10396)) + (_10383 * sqrt(((_10378 * _10378) * _10405) + _10396)), 9.9999997473787516355514526367188e-06f)))) * _10378;
                            break;
                        } while(false);
                        reflected_1 = reflected + (radiance_1 * _10373);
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
                if (_269_ladder_break)
                {
                    break;
                }
                k++;
                continue;
            }
        }
        if (draw_material.z > 0.0f)
        {
            sunDir = albedo;
        }
        else
        {
            if (draw_physical.x > 0.0f)
            {
                geomNormal = reflected + mappedEmission;
            }
            else
            {
                geomNormal = albedo * light;
            }
            sunDir = geomNormal;
        }
        float fog = (draw_environment.data[1].w * length(input_worldPosition - draw_environment.data[2].xyz)) * exp(clamp((-(input_worldPosition.y - draw_environment.data[3].x)) * draw_environment.data[2].w, -20.0f, 20.0f));
        float3 fogOffset = input_worldPosition - draw_environment.data[2].xyz;
        float3 _5368 = fogOffset / max(length(fogOffset), 9.9999999747524270787835121154785e-07f).xxx;
        if (draw_environment.data[3].y > 0.0f)
        {
            radius = 0;
            for (;;)
            {
                bool _323_ladder_break = false;
                do
                {
                    if (!(radius < int(draw_environment.data[0].w)))
                    {
                        reflected_1 = draw_environment.data[1].xyz;
                        _323_ladder_break = true;
                        break;
                    }
                    int _5383 = 2 * radius;
                    int _5384 = 4 + _5383;
                    if (draw_environment.data[_5384].w != 0.0f)
                    {
                        break;
                    }
                    if (length(draw_environment.data[22].xyz) > 0.0f)
                    {
                        reflected_1 = draw_environment.data[22].xyz;
                    }
                    else
                    {
                        reflected_1 = draw_environment.data[_5384].xyz;
                    }
                    float _5422 = draw_environment.data[3].z * draw_environment.data[3].z;
                    reflected_1 = draw_environment.data[1].xyz + (((draw_environment.data[5 + _5383].xyz * draw_environment.data[3].y) * (1.0f - _5422)) / pow(max((1.0f + _5422) - ((2.0f * draw_environment.data[3].z) * dot(_5368, normalize(reflected_1))), 9.9999997473787516355514526367188e-05f), 1.5f).xxx);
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
            reflected_1 = draw_environment.data[1].xyz;
        }
        float localFog = (draw_environment.data[20].w * length(input_worldPosition - draw_environment.data[2].xyz)) * exp(clamp((-(input_worldPosition.y - draw_environment.data[21].x)) * draw_environment.data[21].y, -20.0f, 20.0f));
        float3 _5475 = lerp(lerp(sunDir, reflected_1, (1.0f - exp((-fog) * fog)).xxx), draw_environment.data[20].xyz, (1.0f - exp((-localFog) * localFog)).xxx);
        if (draw_material.x == 4.0f)
        {
            entryPointParam_mesh3dFragment = float4(lerp(1.0f.xxx, _5475, alpha.xxx), alpha);
            break;
        }
        entryPointParam_mesh3dFragment = float4(_5475 * alpha, alpha);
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
