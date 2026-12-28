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

static float _10706;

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
    bool _6173 = false;
    do
    {
        if ((dot(draw_clipPlane.xyz, input_worldPosition) + draw_clipPlane.w) < 0.0f)
        {
            discard;
        }
        float2 _10558 = input_texcoord;
        float2 _10559 = input_texcoord1;
        float2 _10560 = input_texcoord2;
        float2 _10561 = input_texcoord3;
        float2 _5658;
        do
        {
            if (draw_material.w > 2.5f)
            {
                _5658 = _10561;
                break;
            }
            if (draw_material.w > 1.5f)
            {
                _5658 = _10560;
                break;
            }
            if (draw_material.w > 0.5f)
            {
                _5658 = _10559;
                break;
            }
            _5658 = _10558;
            break;
        } while(false);
        float3 _5684 = float3(_5658, 1.0f);
        float _5688 = dot(draw_uvU.xyz, _5684);
        float _5692 = dot(draw_uvV.xyz, _5684);
        float2 _5681;
        if (draw_options.y > 0.0f)
        {
            _5681 = float2(_5688, 1.0f - _5692);
        }
        else
        {
            _5681 = float2(_5688, _5692);
        }
        float4 _sampled = base.Sample(_base_sampler, _5681);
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
            float3 _553 = frac(float3(1.0f, 255.0f, 65025.0f) * clamp(gl_FragCoord.z, 0.0f, 0.999999940395355224609375f));
            float2 _559 = _553.xy - (_553.yz * 0.0039215688593685626983642578125f.xx);
            float3 _10628 = _553;
            _10628.x = _559.x;
            _10628.y = _559.y;
            entryPointParam_mesh3dFragment = float4(_10628, 1.0f);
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
            uint _5710_dummy_parameter;
            uint2 _5710 = spvTextureSize(sceneDepthImage, uint(0), _5710_dummy_parameter);
            float4 _sampled_1 = sceneDepthImage.Load(int3(int3(clamp(int2(floor(gl_FragCoord.xy)), int2(0, 0), int2(float2(float(_5710.x), float(_5710.y))) - int2(1, 1)), 0).xy, 0));
            float sceneD = _sampled_1.x;
            if (sceneD < 1.0f)
            {
                float2 _703 = ((gl_FragCoord.xy * draw_sceneDepthParams.xy) * 2.0f) - 1.0f.xx;
                _703.y = _703.y * draw_sceneDepthParams.w;
                float4 _717 = mul(draw_inverseViewProjection, float4(_703, sceneD, 1.0f));
                alpha *= smoothstep(0.0f, draw_sceneDepthParams.z, length((_717.xyz / _717.w.xxx) - input_worldPosition));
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
            float4 _10634 = texel;
            _10634.x = geomNormal.x;
            _10634.y = geomNormal.y;
            _10634.z = geomNormal.z;
            texel = _10634;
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
            float _5737 = abs(draw_mapFlags.x) - 1.0f;
            float2 _10566 = input_texcoord;
            float2 _10567 = input_texcoord1;
            float2 _10568 = input_texcoord2;
            float2 _10569 = input_texcoord3;
            float2 _5739;
            do
            {
                if (_5737 > 2.5f)
                {
                    _5739 = _10569;
                    break;
                }
                if (_5737 > 1.5f)
                {
                    _5739 = _10568;
                    break;
                }
                if (_5737 > 0.5f)
                {
                    _5739 = _10567;
                    break;
                }
                _5739 = _10566;
                break;
            } while(false);
            float2 _5762;
            if (draw_mapFlags.x < 0.0f)
            {
                _5762 = float2(_5739.x, 1.0f - _5739.y);
            }
            else
            {
                _5762 = _5739;
            }
            float4 _sampled_2 = metallicRoughnessMap.Sample(_metallicRoughnessMap_sampler, _5762);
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
            float _5777 = abs(draw_mapFlags.y) - 1.0f;
            float2 _10574 = input_texcoord;
            float2 _10575 = input_texcoord1;
            float2 _10576 = input_texcoord2;
            float2 _10577 = input_texcoord3;
            float2 _5779;
            do
            {
                if (_5777 > 2.5f)
                {
                    _5779 = _10577;
                    break;
                }
                if (_5777 > 1.5f)
                {
                    _5779 = _10576;
                    break;
                }
                if (_5777 > 0.5f)
                {
                    _5779 = _10575;
                    break;
                }
                _5779 = _10574;
                break;
            } while(false);
            float2 _5802;
            if (draw_mapFlags.y < 0.0f)
            {
                _5802 = float2(_5779.x, 1.0f - _5779.y);
            }
            else
            {
                _5802 = _5779;
            }
            float4 _sampled_3 = normalMap.Sample(_normalMap_sampler, _5802);
            float3 encoded = _sampled_3.xyz;
            if (draw_probeGrid.w > 0.5f)
            {
                float3 _5913;
                do
                {
                    float3 _5922 = input_worldTangent.xyz - (geomNormal * dot(geomNormal, input_worldTangent.xyz));
                    float _5923 = dot(_5922, _5922);
                    if (_5923 < 9.9999999600419720025001879548654e-13f)
                    {
                        _5913 = geomNormal;
                        break;
                    }
                    float3 _5928 = _5922 * rsqrt(_5923);
                    float _5914;
                    if (input_worldTangent.w < 0.0f)
                    {
                        _5914 = -1.0f;
                    }
                    else
                    {
                        _5914 = 1.0f;
                    }
                    float3 _5939 = (encoded * 2.0f) - 1.0f.xxx;
                    float3 _5949 = ((_5928 * (_5939.x * draw_physical.w)) + ((cross(geomNormal, _5928) * _5914) * (_5939.y * draw_physical.w))) + (geomNormal * _5939.z);
                    float3 _5915;
                    if (dot(_5949, _5949) > 9.9999999600419720025001879548654e-13f)
                    {
                        _5915 = normalize(_5949);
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
                float3 _5816 = ddx(input_worldPosition);
                float3 _5823 = ddy(input_worldPosition);
                float3 _5820 = -_5823;
                float2 _5826 = ddx(_5779);
                float2 _5833 = ddy(_5779);
                float2 _5830 = -_5833;
                float3 _5835;
                do
                {
                    float _5841 = _5826.x;
                    float _5842 = _5830.y;
                    float _5844 = _5826.y;
                    float _5845 = _5830.x;
                    float _5847 = (_5841 * _5842) - (_5844 * _5845);
                    if (abs(_5847) < 9.999999717180685365747194737196e-10f)
                    {
                        _5835 = geomNormal;
                        break;
                    }
                    float _5900;
                    if (_5847 > 0.0f)
                    {
                        _5900 = 1.0f;
                    }
                    else
                    {
                        if (_5847 < 0.0f)
                        {
                            _5900 = -1.0f;
                        }
                        else
                        {
                            _5900 = 0.0f;
                        }
                    }
                    float3 _5856 = ((_5816 * _5842) - (_5820 * _5844)) * _5900;
                    float3 _5859 = _5856 - (geomNormal * dot(geomNormal, _5856));
                    float _5860 = dot(_5859, _5859);
                    if (_5860 < 9.9999999600419720025001879548654e-13f)
                    {
                        _5835 = geomNormal;
                        break;
                    }
                    float3 _5865 = _5859 * rsqrt(_5860);
                    float3 _5866 = cross(geomNormal, _5865);
                    float _5836;
                    if (dot(_5866, ((_5820 * _5841) - (_5816 * _5845)) * _5900) < 0.0f)
                    {
                        _5836 = -1.0f;
                    }
                    else
                    {
                        _5836 = 1.0f;
                    }
                    float3 _5880 = (encoded * 2.0f) - 1.0f.xxx;
                    float3 _5890 = ((_5865 * (_5880.x * draw_physical.w)) + ((_5866 * _5836) * (_5880.y * draw_physical.w))) + (geomNormal * _5880.z);
                    float3 _5837;
                    if (dot(_5890, _5890) > 9.9999999600419720025001879548654e-13f)
                    {
                        _5837 = normalize(_5890);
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
        if (draw_shadow.z == 4.0f)
        {
            entryPointParam_mesh3dFragment = float4((normal * 0.5f) + 0.5f.xxx, roughness);
            break;
        }
        float ambientOcclusion;
        if (draw_mapFlags.z != 0.0f)
        {
            float _5962 = abs(draw_mapFlags.z) - 1.0f;
            float2 _10582 = input_texcoord;
            float2 _10583 = input_texcoord1;
            float2 _10584 = input_texcoord2;
            float2 _10585 = input_texcoord3;
            float2 _5964;
            do
            {
                if (_5962 > 2.5f)
                {
                    _5964 = _10585;
                    break;
                }
                if (_5962 > 1.5f)
                {
                    _5964 = _10584;
                    break;
                }
                if (_5962 > 0.5f)
                {
                    _5964 = _10583;
                    break;
                }
                _5964 = _10582;
                break;
            } while(false);
            float2 _5987;
            if (draw_mapFlags.z < 0.0f)
            {
                _5987 = float2(_5964.x, 1.0f - _5964.y);
            }
            else
            {
                _5987 = _5964;
            }
            ambientOcclusion = lerp(1.0f, occlusionMap.Sample(_occlusionMap_sampler, _5987).x, draw_emission.w);
        }
        else
        {
            ambientOcclusion = 1.0f;
        }
        float3 mappedEmission;
        if (draw_mapFlags.w != 0.0f)
        {
            float _6002 = abs(draw_mapFlags.w) - 1.0f;
            float2 _10590 = input_texcoord;
            float2 _10591 = input_texcoord1;
            float2 _10592 = input_texcoord2;
            float2 _10593 = input_texcoord3;
            float2 _6004;
            do
            {
                if (_6002 > 2.5f)
                {
                    _6004 = _10593;
                    break;
                }
                if (_6002 > 1.5f)
                {
                    _6004 = _10592;
                    break;
                }
                if (_6002 > 0.5f)
                {
                    _6004 = _10591;
                    break;
                }
                _6004 = _10590;
                break;
            } while(false);
            float2 _6027;
            if (draw_mapFlags.w < 0.0f)
            {
                _6027 = float2(_6004.x, 1.0f - _6004.y);
            }
            else
            {
                _6027 = _6004;
            }
            mappedEmission = draw_emission.xyz * emissiveMap.Sample(_emissiveMap_sampler, _6027).xyz;
        }
        else
        {
            mappedEmission = draw_emission.xyz;
        }
        float3 albedo = (texel.xyz * draw_tint.xyz) * input_vertexColor.xyz;
        int debugView = int(draw_options.w + 0.5f);
        if (debugView != 0)
        {
            if (debugView == 8)
            {
                entryPointParam_mesh3dFragment = float4((roughness * alpha).xxx, alpha);
                break;
            }
            if (debugView == 9)
            {
                entryPointParam_mesh3dFragment = float4((metallic * alpha).xxx, alpha);
                break;
            }
            if (debugView == 10)
            {
                float2 _10598 = input_texcoord;
                float2 _10599 = input_texcoord1;
                float2 _10600 = input_texcoord2;
                float2 _10601 = input_texcoord3;
                float2 _6040;
                do
                {
                    if (draw_material.w > 2.5f)
                    {
                        _6040 = _10601;
                        break;
                    }
                    if (draw_material.w > 1.5f)
                    {
                        _6040 = _10600;
                        break;
                    }
                    if (draw_material.w > 0.5f)
                    {
                        _6040 = _10599;
                        break;
                    }
                    _6040 = _10598;
                    break;
                } while(false);
                entryPointParam_mesh3dFragment = float4(float3(frac(_6040), 0.20000000298023223876953125f) * alpha, alpha);
                break;
            }
            if (debugView == 11)
            {
                entryPointParam_mesh3dFragment = float4((ambientOcclusion * alpha).xxx, alpha);
                break;
            }
            if (debugView == 12)
            {
                entryPointParam_mesh3dFragment = float4(mappedEmission * alpha, alpha);
                break;
            }
            float4 _6064;
            do
            {
                if (debugView == 1)
                {
                    _6064 = float4(0.819999992847442626953125f, 0.89999997615814208984375f, 1.0f, 1.0f);
                    break;
                }
                if (debugView == 2)
                {
                    _6064 = float4(albedo * alpha, alpha);
                    break;
                }
                if (debugView == 3)
                {
                    _6064 = float4((normal * 0.5f) + 0.5f.xxx, 1.0f);
                    break;
                }
                if (debugView == 4)
                {
                    float _6095 = exp(length(input_worldPosition - draw_environment.data[2].xyz) * (-0.039999999105930328369140625f));
                    _6064 = float4(_6095, _6095, _6095, 1.0f);
                    break;
                }
                if (debugView == 7)
                {
                    _6064 = float4(draw_tint.xyz * alpha, alpha);
                    break;
                }
                if (debugView == 5)
                {
                    _6064 = float4(0.10999999940395355224609375f, 0.04500000178813934326171875f, 0.017999999225139617919921875f, 0.10999999940395355224609375f);
                    break;
                }
                float4x4 _6164 = transpose(float4x4(draw_cascadeShadow.data[0], draw_cascadeShadow.data[1], draw_cascadeShadow.data[2], draw_cascadeShadow.data[3]));
                float4x4 _6168 = transpose(float4x4(draw_cascadeShadow.data[4], draw_cascadeShadow.data[5], draw_cascadeShadow.data[6], draw_cascadeShadow.data[7]));
                float4x4 _6172 = transpose(float4x4(draw_cascadeShadow.data[8], draw_cascadeShadow.data[9], draw_cascadeShadow.data[10], draw_cascadeShadow.data[11]));
                _6173 = false;
                int _6174;
                do
                {
                    int _6185 = int(draw_cascadeShadow.data[13].x);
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
                        float4 _6213 = mul(_6176, float4(input_worldPosition, 1.0f));
                        float _6215 = _6213.w;
                        float3 _6217 = _6213.xyz / _6215.xxx;
                        if (_6215 > 0.0f)
                        {
                            _6177 = abs(_6217.x) <= 1.0f;
                        }
                        else
                        {
                            _6177 = false;
                        }
                        if (_6177)
                        {
                            _6178 = abs(_6217.y) <= 1.0f;
                        }
                        else
                        {
                            _6178 = false;
                        }
                        if (_6178)
                        {
                            _6179 = _6217.z >= 0.0f;
                        }
                        else
                        {
                            _6179 = false;
                        }
                        if (_6179)
                        {
                            _6180 = _6217.z <= 1.0f;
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
                    _6065 = float3(1.0f, 0.25f, 0.20000000298023223876953125f);
                }
                else
                {
                    if (_6174 == 1)
                    {
                        _6065 = float3(0.25f, 1.0f, 0.300000011920928955078125f);
                    }
                    else
                    {
                        if (_6174 == 2)
                        {
                            _6065 = float3(0.300000011920928955078125f, 0.449999988079071044921875f, 1.0f);
                        }
                        else
                        {
                            _6065 = 0.5f.xxx;
                        }
                    }
                }
                _6064 = float4(_6065 * ((dot(albedo, float3(0.2989999949932098388671875f, 0.58700001239776611328125f, 0.114000000059604644775390625f)) * 0.5f) + 0.5f), 1.0f);
                break;
            } while(false);
            entryPointParam_mesh3dFragment = _6064;
            break;
        }
        float3 toEye = draw_environment.data[2].xyz - input_worldPosition;
        float3 eye = toEye * rsqrt(max(dot(toEye, toEye), 9.9999999747524270787835121154785e-07f));
        float3 _6261 = normal * normal;
        float3 _6258;
        if (normal.x >= 0.0f)
        {
            _6258 = draw_diffuseProbe.data[0].xyz;
        }
        else
        {
            _6258 = draw_diffuseProbe.data[1].xyz;
        }
        float3 _6268 = _6258;
        if (normal.y >= 0.0f)
        {
            _6258 = draw_diffuseProbe.data[2].xyz;
        }
        else
        {
            _6258 = draw_diffuseProbe.data[3].xyz;
        }
        float3 _6276 = _6258;
        if (normal.z >= 0.0f)
        {
            _6258 = draw_diffuseProbe.data[4].xyz;
        }
        else
        {
            _6258 = draw_diffuseProbe.data[5].xyz;
        }
        float3 probe;
        float3 light;
        if (draw_lightmap.x != 0.0f)
        {
            float2 _10606 = input_texcoord;
            float2 _10607 = input_texcoord1;
            float2 _10608 = input_texcoord2;
            float2 _10609 = input_texcoord3;
            float _7362 = abs(draw_lightmap.x) - 1.0f;
            float2 _7364;
            do
            {
                if (_7362 > 2.5f)
                {
                    _7364 = _10609;
                    break;
                }
                if (_7362 > 1.5f)
                {
                    _7364 = _10608;
                    break;
                }
                if (_7362 > 0.5f)
                {
                    _7364 = _10607;
                    break;
                }
                _7364 = _10606;
                break;
            } while(false);
            float2 _7348 = (_7364 * draw_lightmapRect.xy) + draw_lightmapRect.zw;
            float2 _7387;
            if (draw_lightmap.x < 0.0f)
            {
                _7387 = float2(_7348.x, 1.0f - _7348.y);
            }
            else
            {
                _7387 = _7348;
            }
            probe = 0.0f.xxx;
            light = lightmapImage.Sample(_lightmapImage_sampler, _7387).xyz * draw_lightmap.y;
        }
        else
        {
            if (draw_probeBoundsMin.w > 0.5f)
            {
                int _6318 = max(int(draw_probeGrid.x + 0.5f), 1);
                int _6322 = max(int(draw_probeGrid.y + 0.5f), 1);
                int _6331 = max(int(draw_probeBoundsMax.w + 0.5f), 1) - 1;
                int _6333 = _6318 - 1;
                int _6335 = _6322 - 1;
                float3 _6338 = clamp((input_worldPosition - draw_probeBoundsMin.xyz) / max(draw_probeBoundsMax.xyz - draw_probeBoundsMin.xyz, 9.9999997473787516355514526367188e-06f.xxx), 0.0f.xxx, 1.0f.xxx) * float3(float(_6331), float(_6333), float(_6335));
                int _6342 = clamp(int(floor(_6338.x)), 0, _6331);
                int _6346 = clamp(int(floor(_6338.y)), 0, _6333);
                int _6350 = clamp(int(floor(_6338.z)), 0, _6335);
                int _6352 = min((_6342 + 1), _6331);
                int _6354 = min((_6346 + 1), _6333);
                int _6356 = min((_6350 + 1), _6335);
                float3 _6361 = _6338 - float3(float(_6342), float(_6346), float(_6350));
                int _6387 = (_6350 * _6318) + _6346;
                int _6383;
                if (draw_probeGrid.z > 0.5f)
                {
                    _6383 = ((_6318 * _6322) - 1) - _6387;
                }
                else
                {
                    _6383 = _6387;
                }
                int _6395 = _6342 * 7;
                float4 _6400 = probeVolumeImage.Load(int3(int2(_6395, _6383), 0));
                float4 _6407 = probeVolumeImage.Load(int3(int2(_6395 + 1, _6383), 0));
                float4 _6414 = probeVolumeImage.Load(int3(int2(_6395 + 2, _6383), 0));
                float4 _6421 = probeVolumeImage.Load(int3(int2(_6395 + 3, _6383), 0));
                float4 _6428 = probeVolumeImage.Load(int3(int2(_6395 + 4, _6383), 0));
                float4 _6435 = probeVolumeImage.Load(int3(int2(_6395 + 5, _6383), 0));
                float _6471 = 1.09254801273345947265625f * normal.x;
                float3 _6501 = max(((((((((_6400.xyz * 0.2820949852466583251953125f) + (float3(_6400.w, _6407.xy) * (0.48860299587249755859375f * normal.y))) + (float3(_6407.zw, _6414.x) * (0.48860299587249755859375f * normal.z))) + (_6414.yzw * (0.48860299587249755859375f * normal.x))) + (_6421.xyz * (_6471 * normal.y))) + (float3(_6421.w, _6428.xy) * ((1.09254801273345947265625f * normal.y) * normal.z))) + (float3(_6428.zw, _6435.x) * (0.3153919875621795654296875f * (((3.0f * normal.z) * normal.z) - 1.0f)))) + (_6435.yzw * (_6471 * normal.z))) + (probeVolumeImage.Load(int3(int2(_6395 + 6, _6383), 0)).xyz * (0.546274006366729736328125f * ((normal.x * normal.x) - (normal.y * normal.y)))), 0.0f.xxx);
                int _6506 = (_6350 * _6318) + _6346;
                int _6502;
                if (draw_probeGrid.z > 0.5f)
                {
                    _6502 = ((_6318 * _6322) - 1) - _6506;
                }
                else
                {
                    _6502 = _6506;
                }
                int _6514 = _6352 * 7;
                float4 _6519 = probeVolumeImage.Load(int3(int2(_6514, _6502), 0));
                float4 _6526 = probeVolumeImage.Load(int3(int2(_6514 + 1, _6502), 0));
                float4 _6533 = probeVolumeImage.Load(int3(int2(_6514 + 2, _6502), 0));
                float4 _6540 = probeVolumeImage.Load(int3(int2(_6514 + 3, _6502), 0));
                float4 _6547 = probeVolumeImage.Load(int3(int2(_6514 + 4, _6502), 0));
                float4 _6554 = probeVolumeImage.Load(int3(int2(_6514 + 5, _6502), 0));
                float _6590 = 1.09254801273345947265625f * normal.x;
                float3 _6620 = max(((((((((_6519.xyz * 0.2820949852466583251953125f) + (float3(_6519.w, _6526.xy) * (0.48860299587249755859375f * normal.y))) + (float3(_6526.zw, _6533.x) * (0.48860299587249755859375f * normal.z))) + (_6533.yzw * (0.48860299587249755859375f * normal.x))) + (_6540.xyz * (_6590 * normal.y))) + (float3(_6540.w, _6547.xy) * ((1.09254801273345947265625f * normal.y) * normal.z))) + (float3(_6547.zw, _6554.x) * (0.3153919875621795654296875f * (((3.0f * normal.z) * normal.z) - 1.0f)))) + (_6554.yzw * (_6590 * normal.z))) + (probeVolumeImage.Load(int3(int2(_6514 + 6, _6502), 0)).xyz * (0.546274006366729736328125f * ((normal.x * normal.x) - (normal.y * normal.y)))), 0.0f.xxx);
                int _6625 = (_6350 * _6318) + _6354;
                int _6621;
                if (draw_probeGrid.z > 0.5f)
                {
                    _6621 = ((_6318 * _6322) - 1) - _6625;
                }
                else
                {
                    _6621 = _6625;
                }
                int _6633 = _6342 * 7;
                float4 _6638 = probeVolumeImage.Load(int3(int2(_6633, _6621), 0));
                float4 _6645 = probeVolumeImage.Load(int3(int2(_6633 + 1, _6621), 0));
                float4 _6652 = probeVolumeImage.Load(int3(int2(_6633 + 2, _6621), 0));
                float4 _6659 = probeVolumeImage.Load(int3(int2(_6633 + 3, _6621), 0));
                float4 _6666 = probeVolumeImage.Load(int3(int2(_6633 + 4, _6621), 0));
                float4 _6673 = probeVolumeImage.Load(int3(int2(_6633 + 5, _6621), 0));
                float _6709 = 1.09254801273345947265625f * normal.x;
                float3 _6739 = max(((((((((_6638.xyz * 0.2820949852466583251953125f) + (float3(_6638.w, _6645.xy) * (0.48860299587249755859375f * normal.y))) + (float3(_6645.zw, _6652.x) * (0.48860299587249755859375f * normal.z))) + (_6652.yzw * (0.48860299587249755859375f * normal.x))) + (_6659.xyz * (_6709 * normal.y))) + (float3(_6659.w, _6666.xy) * ((1.09254801273345947265625f * normal.y) * normal.z))) + (float3(_6666.zw, _6673.x) * (0.3153919875621795654296875f * (((3.0f * normal.z) * normal.z) - 1.0f)))) + (_6673.yzw * (_6709 * normal.z))) + (probeVolumeImage.Load(int3(int2(_6633 + 6, _6621), 0)).xyz * (0.546274006366729736328125f * ((normal.x * normal.x) - (normal.y * normal.y)))), 0.0f.xxx);
                int _6744 = (_6350 * _6318) + _6354;
                int _6740;
                if (draw_probeGrid.z > 0.5f)
                {
                    _6740 = ((_6318 * _6322) - 1) - _6744;
                }
                else
                {
                    _6740 = _6744;
                }
                int _6752 = _6352 * 7;
                float4 _6757 = probeVolumeImage.Load(int3(int2(_6752, _6740), 0));
                float4 _6764 = probeVolumeImage.Load(int3(int2(_6752 + 1, _6740), 0));
                float4 _6771 = probeVolumeImage.Load(int3(int2(_6752 + 2, _6740), 0));
                float4 _6778 = probeVolumeImage.Load(int3(int2(_6752 + 3, _6740), 0));
                float4 _6785 = probeVolumeImage.Load(int3(int2(_6752 + 4, _6740), 0));
                float4 _6792 = probeVolumeImage.Load(int3(int2(_6752 + 5, _6740), 0));
                float _6828 = 1.09254801273345947265625f * normal.x;
                float3 _6858 = max(((((((((_6757.xyz * 0.2820949852466583251953125f) + (float3(_6757.w, _6764.xy) * (0.48860299587249755859375f * normal.y))) + (float3(_6764.zw, _6771.x) * (0.48860299587249755859375f * normal.z))) + (_6771.yzw * (0.48860299587249755859375f * normal.x))) + (_6778.xyz * (_6828 * normal.y))) + (float3(_6778.w, _6785.xy) * ((1.09254801273345947265625f * normal.y) * normal.z))) + (float3(_6785.zw, _6792.x) * (0.3153919875621795654296875f * (((3.0f * normal.z) * normal.z) - 1.0f)))) + (_6792.yzw * (_6828 * normal.z))) + (probeVolumeImage.Load(int3(int2(_6752 + 6, _6740), 0)).xyz * (0.546274006366729736328125f * ((normal.x * normal.x) - (normal.y * normal.y)))), 0.0f.xxx);
                int _6863 = (_6356 * _6318) + _6346;
                int _6859;
                if (draw_probeGrid.z > 0.5f)
                {
                    _6859 = ((_6318 * _6322) - 1) - _6863;
                }
                else
                {
                    _6859 = _6863;
                }
                int _6871 = _6342 * 7;
                float4 _6876 = probeVolumeImage.Load(int3(int2(_6871, _6859), 0));
                float4 _6883 = probeVolumeImage.Load(int3(int2(_6871 + 1, _6859), 0));
                float4 _6890 = probeVolumeImage.Load(int3(int2(_6871 + 2, _6859), 0));
                float4 _6897 = probeVolumeImage.Load(int3(int2(_6871 + 3, _6859), 0));
                float4 _6904 = probeVolumeImage.Load(int3(int2(_6871 + 4, _6859), 0));
                float4 _6911 = probeVolumeImage.Load(int3(int2(_6871 + 5, _6859), 0));
                float _6947 = 1.09254801273345947265625f * normal.x;
                float3 _6977 = max(((((((((_6876.xyz * 0.2820949852466583251953125f) + (float3(_6876.w, _6883.xy) * (0.48860299587249755859375f * normal.y))) + (float3(_6883.zw, _6890.x) * (0.48860299587249755859375f * normal.z))) + (_6890.yzw * (0.48860299587249755859375f * normal.x))) + (_6897.xyz * (_6947 * normal.y))) + (float3(_6897.w, _6904.xy) * ((1.09254801273345947265625f * normal.y) * normal.z))) + (float3(_6904.zw, _6911.x) * (0.3153919875621795654296875f * (((3.0f * normal.z) * normal.z) - 1.0f)))) + (_6911.yzw * (_6947 * normal.z))) + (probeVolumeImage.Load(int3(int2(_6871 + 6, _6859), 0)).xyz * (0.546274006366729736328125f * ((normal.x * normal.x) - (normal.y * normal.y)))), 0.0f.xxx);
                int _6982 = (_6356 * _6318) + _6346;
                int _6978;
                if (draw_probeGrid.z > 0.5f)
                {
                    _6978 = ((_6318 * _6322) - 1) - _6982;
                }
                else
                {
                    _6978 = _6982;
                }
                int _6990 = _6352 * 7;
                float4 _6995 = probeVolumeImage.Load(int3(int2(_6990, _6978), 0));
                float4 _7002 = probeVolumeImage.Load(int3(int2(_6990 + 1, _6978), 0));
                float4 _7009 = probeVolumeImage.Load(int3(int2(_6990 + 2, _6978), 0));
                float4 _7016 = probeVolumeImage.Load(int3(int2(_6990 + 3, _6978), 0));
                float4 _7023 = probeVolumeImage.Load(int3(int2(_6990 + 4, _6978), 0));
                float4 _7030 = probeVolumeImage.Load(int3(int2(_6990 + 5, _6978), 0));
                float _7066 = 1.09254801273345947265625f * normal.x;
                float3 _7096 = max(((((((((_6995.xyz * 0.2820949852466583251953125f) + (float3(_6995.w, _7002.xy) * (0.48860299587249755859375f * normal.y))) + (float3(_7002.zw, _7009.x) * (0.48860299587249755859375f * normal.z))) + (_7009.yzw * (0.48860299587249755859375f * normal.x))) + (_7016.xyz * (_7066 * normal.y))) + (float3(_7016.w, _7023.xy) * ((1.09254801273345947265625f * normal.y) * normal.z))) + (float3(_7023.zw, _7030.x) * (0.3153919875621795654296875f * (((3.0f * normal.z) * normal.z) - 1.0f)))) + (_7030.yzw * (_7066 * normal.z))) + (probeVolumeImage.Load(int3(int2(_6990 + 6, _6978), 0)).xyz * (0.546274006366729736328125f * ((normal.x * normal.x) - (normal.y * normal.y)))), 0.0f.xxx);
                int _7101 = (_6356 * _6318) + _6354;
                int _7097;
                if (draw_probeGrid.z > 0.5f)
                {
                    _7097 = ((_6318 * _6322) - 1) - _7101;
                }
                else
                {
                    _7097 = _7101;
                }
                int _7109 = _6342 * 7;
                float4 _7114 = probeVolumeImage.Load(int3(int2(_7109, _7097), 0));
                float4 _7121 = probeVolumeImage.Load(int3(int2(_7109 + 1, _7097), 0));
                float4 _7128 = probeVolumeImage.Load(int3(int2(_7109 + 2, _7097), 0));
                float4 _7135 = probeVolumeImage.Load(int3(int2(_7109 + 3, _7097), 0));
                float4 _7142 = probeVolumeImage.Load(int3(int2(_7109 + 4, _7097), 0));
                float4 _7149 = probeVolumeImage.Load(int3(int2(_7109 + 5, _7097), 0));
                float _7185 = 1.09254801273345947265625f * normal.x;
                float3 _7215 = max(((((((((_7114.xyz * 0.2820949852466583251953125f) + (float3(_7114.w, _7121.xy) * (0.48860299587249755859375f * normal.y))) + (float3(_7121.zw, _7128.x) * (0.48860299587249755859375f * normal.z))) + (_7128.yzw * (0.48860299587249755859375f * normal.x))) + (_7135.xyz * (_7185 * normal.y))) + (float3(_7135.w, _7142.xy) * ((1.09254801273345947265625f * normal.y) * normal.z))) + (float3(_7142.zw, _7149.x) * (0.3153919875621795654296875f * (((3.0f * normal.z) * normal.z) - 1.0f)))) + (_7149.yzw * (_7185 * normal.z))) + (probeVolumeImage.Load(int3(int2(_7109 + 6, _7097), 0)).xyz * (0.546274006366729736328125f * ((normal.x * normal.x) - (normal.y * normal.y)))), 0.0f.xxx);
                int _7220 = (_6356 * _6318) + _6354;
                int _7216;
                if (draw_probeGrid.z > 0.5f)
                {
                    _7216 = ((_6318 * _6322) - 1) - _7220;
                }
                else
                {
                    _7216 = _7220;
                }
                int _7228 = _6352 * 7;
                float4 _7233 = probeVolumeImage.Load(int3(int2(_7228, _7216), 0));
                float4 _7240 = probeVolumeImage.Load(int3(int2(_7228 + 1, _7216), 0));
                float4 _7247 = probeVolumeImage.Load(int3(int2(_7228 + 2, _7216), 0));
                float4 _7254 = probeVolumeImage.Load(int3(int2(_7228 + 3, _7216), 0));
                float4 _7261 = probeVolumeImage.Load(int3(int2(_7228 + 4, _7216), 0));
                float4 _7268 = probeVolumeImage.Load(int3(int2(_7228 + 5, _7216), 0));
                float _7304 = 1.09254801273345947265625f * normal.x;
                float3 _7334 = max(((((((((_7233.xyz * 0.2820949852466583251953125f) + (float3(_7233.w, _7240.xy) * (0.48860299587249755859375f * normal.y))) + (float3(_7240.zw, _7247.x) * (0.48860299587249755859375f * normal.z))) + (_7247.yzw * (0.48860299587249755859375f * normal.x))) + (_7254.xyz * (_7304 * normal.y))) + (float3(_7254.w, _7261.xy) * ((1.09254801273345947265625f * normal.y) * normal.z))) + (float3(_7261.zw, _7268.x) * (0.3153919875621795654296875f * (((3.0f * normal.z) * normal.z) - 1.0f)))) + (_7268.yzw * (_7304 * normal.z))) + (probeVolumeImage.Load(int3(int2(_7228 + 6, _7216), 0)).xyz * (0.546274006366729736328125f * ((normal.x * normal.x) - (normal.y * normal.y)))), 0.0f.xxx);
                float3 _6371 = _6361.x.xxx;
                float3 _6377 = _6361.y.xxx;
                probe = lerp(lerp(lerp(_6501, _6620, _6371), lerp(_6739, _6858, _6371), _6377), lerp(lerp(_6977, _7096, _6371), lerp(_7215, _7334, _6371), _6377), _6361.z.xxx);
            }
            else
            {
                probe = ((_6268 * _6261.x) + (_6276 * _6261.y)) + (_6258 * _6261.z);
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
                float _7400;
                do
                {
                    float3 _7406 = min(input_worldPosition - draw_reflectionBoundsMin.xyz, draw_reflectionBoundsMax.xyz - input_worldPosition);
                    float _7411 = min(min(_7406.x, _7406.y), _7406.z);
                    if (_7411 <= 0.0f)
                    {
                        _7400 = 0.0f;
                        break;
                    }
                    if (draw_reflectionBoundsMax.w <= 9.9999997473787516355514526367188e-06f)
                    {
                        _7400 = 1.0f;
                        break;
                    }
                    _7400 = clamp(_7411 / draw_reflectionBoundsMax.w, 0.0f, 1.0f);
                    break;
                } while(false);
                if (_7400 > 0.0f)
                {
                    uint _7428_dummy_parameter;
                    uint2 _7428 = spvTextureSize(reflectionProbeImage, uint(0), _7428_dummy_parameter);
                    float2 _7435 = float2(float(_7428.x), float(_7428.y));
                    float3 _7436;
                    if (dot(eye, eye) > 0.0f)
                    {
                        _7436 = normalize(reflect(-eye, normal));
                    }
                    else
                    {
                        _7436 = normal;
                    }
                    float3 _7437;
                    if (draw_reflectionBoundsMin.w > 0.5f)
                    {
                        float3 _7550;
                        do
                        {
                            float _7551;
                            if (abs(_7436.x) < 9.9999999747524270787835121154785e-07f)
                            {
                                if (_7436.x < 0.0f)
                                {
                                    _7551 = -9.9999999747524270787835121154785e-07f;
                                }
                                else
                                {
                                    _7551 = 9.9999999747524270787835121154785e-07f;
                                }
                            }
                            else
                            {
                                _7551 = _7436.x;
                            }
                            float _7552;
                            if (abs(_7436.y) < 9.9999999747524270787835121154785e-07f)
                            {
                                if (_7436.y < 0.0f)
                                {
                                    _7552 = -9.9999999747524270787835121154785e-07f;
                                }
                                else
                                {
                                    _7552 = 9.9999999747524270787835121154785e-07f;
                                }
                            }
                            else
                            {
                                _7552 = _7436.y;
                            }
                            float _7553;
                            if (abs(_7436.z) < 9.9999999747524270787835121154785e-07f)
                            {
                                if (_7436.z < 0.0f)
                                {
                                    _7553 = -9.9999999747524270787835121154785e-07f;
                                }
                                else
                                {
                                    _7553 = 9.9999999747524270787835121154785e-07f;
                                }
                            }
                            else
                            {
                                _7553 = _7436.z;
                            }
                            float3 _7591 = float3(_7551, _7552, _7553);
                            float3 _7596 = max((draw_reflectionBoundsMin.xyz - input_worldPosition) / _7591, (draw_reflectionBoundsMax.xyz - input_worldPosition) / _7591);
                            float _7601 = min(min(_7596.x, _7596.y), _7596.z);
                            if (_7601 <= 0.0f)
                            {
                                _7550 = _7436;
                                break;
                            }
                            float3 _7607 = (input_worldPosition + (_7436 * _7601)) - draw_reflectionOrigin.xyz;
                            float3 _7554;
                            if (dot(_7607, _7607) > 1.0000000133514319600180897396058e-10f)
                            {
                                _7554 = normalize(_7607);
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
                    if (abs(_7437.y) < 0.89999997615814208984375f)
                    {
                        _7438 = float3(0.0f, 1.0f, 0.0f);
                    }
                    else
                    {
                        _7438 = float3(1.0f, 0.0f, 0.0f);
                    }
                    float3 _7477 = normalize(cross(_7438, _7437));
                    float3 _7479 = cross(_7437, _7477);
                    float _7480 = roughness * roughness;
                    float3 _7439 = 0.0f.xxx;
                    int _7441 = 0;
                    float3 _7440 = 0.0f.xxx;
                    float3 _7442;
                    float _7443;
                    float3 _7444;
                    float3 _7445;
                    float2 _7617;
                    bool _7645;
                    int _7646;
                    float _7647;
                    float2 _7648;
                    [loop]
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
                            _7444 = normalize(_7437 + (_7442 * _7443));
                        }
                        if (draw_clusterParams.z > 0.5f)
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
                                bool _7704 = _7444.x >= 0.0f;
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
                                _7648 = float2(_7647, -_7444.y) / max(_7652, 9.9999999747524270787835121154785e-07f).xx;
                            }
                            else
                            {
                                float _7662 = _7651.z;
                                if (_7653 >= _7662)
                                {
                                    bool _7685 = _7444.y >= 0.0f;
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
                                    _7648 = float2(_7444.x, _7647) / max(_7653, 9.9999999747524270787835121154785e-07f).xx;
                                }
                                else
                                {
                                    bool _7666 = _7444.z >= 0.0f;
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
                                    _7648 = float2(_7647, -_7444.y) / max(_7662, 9.9999999747524270787835121154785e-07f).xx;
                                }
                            }
                            float2 _7724 = 0.5f.xx / max(_7435 * float2(0.3333333432674407958984375f, 0.5f), 1.0f.xx);
                            float2 _7740 = (clamp((_7648 * 0.5f) + 0.5f.xx, _7724, 1.0f.xx - _7724) + float2(float(_7646 - 3 * (_7646 / 3)), float(_7646 / 3))) * float2(0.3333333432674407958984375f, 0.5f);
                            float _7742 = _7740.y;
                            _7617 = float2(_7740.x, lerp(_7742, 1.0f - _7742, draw_clusterDepthParams.w));
                        }
                        else
                        {
                            float _7641 = acos(clamp(_7444.y, -1.0f, 1.0f)) * 0.3183098733425140380859375f;
                            _7617 = float2(frac(atan2(_7444.z, _7444.x) * 0.15915493667125701904296875f), lerp(_7641, 1.0f - _7641, draw_clusterDepthParams.w));
                        }
                        float3 _7630 = reflectionProbeImage.SampleLevel(_reflectionProbeImage_sampler, _7617, 0.0f).xyz;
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
                    float3 _7529 = lerp(0.039999999105930328369140625f.xxx, albedo, metallic.xxx);
                    reflected = reflected_2 + (((lerp(_7439, _7440 * 0.25f, (_7480 * 0.800000011920928955078125f).xxx) * (_7529 + ((max((1.0f - roughness).xxx, _7529) - _7529) * pow(1.0f - max(dot(normal, eye), 0.0f), 5.0f)))) * draw_reflectionOrigin.w) * (ambientOcclusion * _7400));
                }
                else
                {
                    reflected = reflected_2;
                }
                probeW = _7400;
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
                float3 _7746;
                if (dot(eye, eye) > 0.0f)
                {
                    _7746 = normalize(reflect(-eye, normal));
                }
                else
                {
                    _7746 = normal;
                }
                float3 _7747;
                if (abs(_7746.y) < 0.89999997615814208984375f)
                {
                    _7747 = float3(0.0f, 1.0f, 0.0f);
                }
                else
                {
                    _7747 = float3(1.0f, 0.0f, 0.0f);
                }
                float3 _7772 = normalize(cross(_7747, _7746));
                float3 _7774 = cross(_7746, _7772);
                float _7775 = roughness * roughness;
                float _7776 = _7775 * 5.0f;
                float _7856 = acos(clamp(_7746.y, -1.0f, 1.0f)) * 0.3183098733425140380859375f;
                int _7749 = 0;
                float3 _7748 = 0.0f.xxx;
                float3 _7750;
                float _7751;
                [loop]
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
                    float3 _7808 = normalize(_7746 + (_7750 * _7751));
                    float _7870 = acos(clamp(_7808.y, -1.0f, 1.0f)) * 0.3183098733425140380859375f;
                    _7749++;
                    _7748 += specularImage.SampleLevel(_specularImage_sampler, float2(frac(atan2(_7808.z, _7808.x) * 0.15915493667125701904296875f), lerp(_7870, 1.0f - _7870, draw_environment.data[21].w)), _7776).xyz;
                    continue;
                }
                float3 _7825 = lerp(0.039999999105930328369140625f.xxx, albedo, metallic.xxx);
                reflected += ((((lerp(specularImage.SampleLevel(_specularImage_sampler, float2(frac(atan2(_7746.z, _7746.x) * 0.15915493667125701904296875f), lerp(_7856, 1.0f - _7856, draw_environment.data[21].w)), _7776).xyz, _7748 * 0.25f, (_7775 * 0.800000011920928955078125f).xxx) * (_7825 + ((max((1.0f - roughness).xxx, _7825) - _7825) * pow(1.0f - clamp(dot(normal, eye), 0.0f, 1.0f), 5.0f)))) * (1.0f.xxx + (_7825 * ((_7775 * 0.449999988079071044921875f) * metallic)))) * draw_environment.data[21].z) * (ambientOcclusion * (1.0f - probeW)));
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
        bool _39;
        float3 sunDir;
        int radius;
        int y;
        int x;
        if (draw_shadow.w == 2.0f)
        {
            float3 _2827 = input_worldPosition - float4(draw_shadowView[0].w, draw_shadowView[1].w, draw_shadowView[2].w, _10706).xyz;
            uint _9327_dummy_parameter;
            uint2 _9327 = spvTextureSize(shadowImage, uint(0), _9327_dummy_parameter);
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
                    bool _9391 = _2827.x >= 0.0f;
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
                        bool _9374 = _2827.y >= 0.0f;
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
                        bool _9359 = _2827.z >= 0.0f;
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
                float4 _9465 = float4(_10706, _10706, _10706, draw_shadowView[3].x);
                float _9406 = _9465.w;
                float4 _9484 = float4(_10706, _10706, _10706, draw_shadowView[3].y);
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
                    _9336 = float3(0.0f, 0.0f, -1.0f);
                    break;
                }
                float2 _9419 = float2(1.5f, 1.0f) / float2(float(_9327.x), float(_9327.y));
                _9336 = float3((clamp(((_9340.xy * float2(0.5f, -0.5f)) / _9340.z.xx) + 0.5f.xx, _9419, 1.0f.xx - _9419) + float2(float(_9338 - 3 * (_9338 / 3)), float(_9338 / 3))) * float2(0.3333333432674407958984375f, 0.5f), (_9408 / (_9408 - _9406)) * (1.0f - (_9406 / _9340.z)));
                break;
            } while(false);
            float2 _46;
            if (draw_options.z > 0.0f)
            {
                _46 = float2(_9336.x, 1.0f - _9336.y);
            }
            else
            {
                _46 = _9336.xy;
            }
            if ((_9336.z - draw_shadow.x) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _46, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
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
                    int _3073 = 4 + (2 * radius);
                    if (draw_environment.data[_3073].w == 0.0f)
                    {
                        sunDir = normalize(draw_environment.data[_3073].xyz);
                        break;
                    }
                    radius++;
                    continue;
                }
                float _8426;
                do
                {
                    float _8442 = clamp(dot(geomNormal, sunDir), 0.0f, 1.0f);
                    float _8444 = frac(52.98291778564453125f * frac(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375f, 0.005837149918079376220703125f)))) * 6.283185482025146484375f;
                    bool _8427;
                    if (draw_shadow.w == 4.0f)
                    {
                        _8427 = true;
                    }
                    else
                    {
                        _8427 = draw_shadow.w == 5.0f;
                    }
                    int _8428;
                    int _8429;
                    float _8430;
                    float _8431;
                    if (_8427)
                    {
                        int _8462 = int(draw_cascadeShadow.data[13].x);
                        if (_8462 < 2)
                        {
                            _8426 = 1.0f;
                            break;
                        }
                        float4x4 _8823 = transpose(float4x4(draw_cascadeShadow.data[0], draw_cascadeShadow.data[1], draw_cascadeShadow.data[2], draw_cascadeShadow.data[3]));
                        float4x4 _8827 = transpose(float4x4(draw_cascadeShadow.data[4], draw_cascadeShadow.data[5], draw_cascadeShadow.data[6], draw_cascadeShadow.data[7]));
                        float4x4 _8831 = transpose(float4x4(draw_cascadeShadow.data[8], draw_cascadeShadow.data[9], draw_cascadeShadow.data[10], draw_cascadeShadow.data[11]));
                        float _8493 = 1.0f - _8442;
                        float3 _8497 = input_worldPosition + (geomNormal * (0.0599999986588954925537109375f + (0.10999999940395355224609375f * _8493)));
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
                                _8430 = 0.0f;
                                break;
                            }
                            if (_8428 >= _8462)
                            {
                                _8429 = -1;
                                _8430 = 0.0f;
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
                            float4 _8522 = mul(_8432, float4(_8497, 1.0f));
                            float _8524 = _8522.w;
                            float3 _8526 = _8522.xyz / _8524.xxx;
                            if (_8524 > 0.0f)
                            {
                                _8427 = abs(_8526.x) <= 0.9900000095367431640625f;
                            }
                            else
                            {
                                _8427 = false;
                            }
                            if (_8427)
                            {
                                _8433 = abs(_8526.y) <= 0.9900000095367431640625f;
                            }
                            else
                            {
                                _8433 = false;
                            }
                            if (_8433)
                            {
                                _8434 = _8526.z >= 0.0f;
                            }
                            else
                            {
                                _8434 = false;
                            }
                            if (_8434)
                            {
                                _8435 = _8526.z <= 1.0f;
                            }
                            else
                            {
                                _8435 = false;
                            }
                            if (_8435)
                            {
                                _8429 = _8428;
                                _8430 = max(abs(_8526.x), abs(_8526.y));
                                break;
                            }
                            _8428++;
                            continue;
                        }
                        if (_8429 < 0)
                        {
                            _8426 = 1.0f;
                            break;
                        }
                        float _8576 = draw_cascadeShadow.data[14].z / float(_8462);
                        float _8581 = draw_cascadeShadow.data[13].y * (1.0f + (1.35000002384185791015625f * _8493));
                        bool _8585 = _8429 == 0;
                        if (_8585)
                        {
                            _8431 = 1.0f;
                        }
                        else
                        {
                            if (_8429 == 1)
                            {
                                _8431 = 1.85000002384185791015625f;
                            }
                            else
                            {
                                _8431 = 3.0f;
                            }
                        }
                        float _8595 = 0.054999999701976776123046875f + (0.0949999988079071044921875f * _8493);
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
                        float4 _8615 = float4(draw_cascadeShadow.data[14].x + (float(_8429) * _8576), draw_cascadeShadow.data[14].y, _8576, draw_cascadeShadow.data[14].w);
                        float _8617 = _8581 * _8431;
                        float _8833;
                        do
                        {
                            float4 _8845 = mul(_8432, float4(input_worldPosition + (geomNormal * (_8595 * _8431)), 1.0f));
                            float _8847 = _8845.w;
                            float3 _8849 = _8845.xyz / _8847.xxx;
                            bool _8834;
                            if (_8847 <= 0.0f)
                            {
                                _8834 = true;
                            }
                            else
                            {
                                float2 _8853 = abs(_8849.xy);
                                _8834 = any(bool2(_8853.x > 0.99500000476837158203125f.xx.x, _8853.y > 0.99500000476837158203125f.xx.y));
                            }
                            if (_8834)
                            {
                                _8834 = true;
                            }
                            else
                            {
                                _8834 = _8849.z < 0.0f;
                            }
                            if (_8834)
                            {
                                _8834 = true;
                            }
                            else
                            {
                                _8834 = _8849.z > 1.0f;
                            }
                            if (_8834)
                            {
                                _8833 = 1.0f;
                                break;
                            }
                            uint _8995_dummy_parameter;
                            uint2 _8995 = spvTextureSize(shadowImage, uint(0), _8995_dummy_parameter);
                            float2 _9002 = float2(float(_8995.x), float(_8995.y));
                            float2 _8875 = _8615.zw * _9002;
                            float2 _8880 = ((_8849.xy * float2(0.5f, -0.5f)) + 0.5f.xx) * _8875;
                            int _8835 = 0;
                            float _8837 = 0.0f;
                            int _8836 = 0;
                            for (;;)
                            {
                                if (!(_8835 < 8))
                                {
                                    break;
                                }
                                float _9005 = float(_8835);
                                float _9011 = (_9005 * 2.3999631404876708984375f) + _8444;
                                float2 _8901 = _8615.xy + (clamp(_8880 + ((float2(cos(_9011), sin(_9011)) * sqrt((_9005 + 0.5f) * 0.125f)) * 5.5f), 0.5f.xx, _8875 - 0.5f.xx) / _9002);
                                float _8903 = _8901.y;
                                _8901.y = lerp(_8903, 1.0f - _8903, draw_options.z);
                                float _9018 = dot(shadowImage.SampleLevel(_shadowImage_sampler, _8901, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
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
                                _8833 = 1.0f;
                                break;
                            }
                            float _8935 = _8849.z;
                            float _8940 = clamp(1.14999997615814208984375f + (max(_8935 - (_8837 / float(_8836)), 0.0f) * (130.0f / _8431)), 1.14999997615814208984375f, 7.5f);
                            _8835 = 0;
                            float _8839 = 0.0f;
                            for (;;)
                            {
                                if (!(_8835 < 16))
                                {
                                    break;
                                }
                                float _9021 = float(_8835);
                                float _9027 = (_9021 * 2.3999631404876708984375f) + _8444;
                                float2 _8958 = _8615.xy + (clamp(_8880 + ((float2(cos(_9027), sin(_9027)) * sqrt((_9021 + 0.5f) * 0.0625f)) * _8940), 0.5f.xx, _8875 - 0.5f.xx) / _9002);
                                float _8960 = _8958.y;
                                _8958.y = lerp(_8960, 1.0f - _8960, draw_options.z);
                                if ((_8935 - _8617) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _8958, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                                {
                                    _8837 = 1.0f;
                                }
                                else
                                {
                                    _8837 = 0.0f;
                                }
                                _8835++;
                                _8839 += _8837;
                                continue;
                            }
                            _8833 = 1.0f - (draw_cascadeShadow.data[13].z * (_8839 * 0.0625f));
                            break;
                        } while(false);
                        if (draw_cascadeShadow.data[12].w > 0.0f)
                        {
                            _8427 = (_8429 + 1) < _8462;
                        }
                        else
                        {
                            _8427 = false;
                        }
                        if (_8427)
                        {
                            float _8636 = smoothstep(1.0f - draw_cascadeShadow.data[12].w, 1.0f, _8430);
                            if (_8636 > 0.0f)
                            {
                                int _8640 = _8429 + 1;
                                bool _8641 = _8640 == 1;
                                float _8436;
                                if (_8641)
                                {
                                    _8436 = 1.85000002384185791015625f;
                                }
                                else
                                {
                                    _8436 = 3.0f;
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
                                float4 _8655 = float4(draw_cascadeShadow.data[14].x + (float(_8640) * _8576), draw_cascadeShadow.data[14].y, _8576, draw_cascadeShadow.data[14].w);
                                float _8657 = _8581 * _8436;
                                float _9036;
                                do
                                {
                                    float4 _9048 = mul(_8437, float4(input_worldPosition + (geomNormal * (_8595 * _8436)), 1.0f));
                                    float _9050 = _9048.w;
                                    float3 _9052 = _9048.xyz / _9050.xxx;
                                    bool _9037;
                                    if (_9050 <= 0.0f)
                                    {
                                        _9037 = true;
                                    }
                                    else
                                    {
                                        float2 _9056 = abs(_9052.xy);
                                        _9037 = any(bool2(_9056.x > 0.99500000476837158203125f.xx.x, _9056.y > 0.99500000476837158203125f.xx.y));
                                    }
                                    if (_9037)
                                    {
                                        _9037 = true;
                                    }
                                    else
                                    {
                                        _9037 = _9052.z < 0.0f;
                                    }
                                    if (_9037)
                                    {
                                        _9037 = true;
                                    }
                                    else
                                    {
                                        _9037 = _9052.z > 1.0f;
                                    }
                                    if (_9037)
                                    {
                                        _9036 = 1.0f;
                                        break;
                                    }
                                    uint _9198_dummy_parameter;
                                    uint2 _9198 = spvTextureSize(shadowImage, uint(0), _9198_dummy_parameter);
                                    float2 _9205 = float2(float(_9198.x), float(_9198.y));
                                    float2 _9078 = _8655.zw * _9205;
                                    float2 _9083 = ((_9052.xy * float2(0.5f, -0.5f)) + 0.5f.xx) * _9078;
                                    int _9038 = 0;
                                    float _9040 = 0.0f;
                                    int _9039 = 0;
                                    for (;;)
                                    {
                                        if (!(_9038 < 8))
                                        {
                                            break;
                                        }
                                        float _9208 = float(_9038);
                                        float _9214 = (_9208 * 2.3999631404876708984375f) + _8444;
                                        float2 _9104 = _8655.xy + (clamp(_9083 + ((float2(cos(_9214), sin(_9214)) * sqrt((_9208 + 0.5f) * 0.125f)) * 5.5f), 0.5f.xx, _9078 - 0.5f.xx) / _9205);
                                        float _9106 = _9104.y;
                                        _9104.y = lerp(_9106, 1.0f - _9106, draw_options.z);
                                        float _9221 = dot(shadowImage.SampleLevel(_shadowImage_sampler, _9104, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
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
                                        _9036 = 1.0f;
                                        break;
                                    }
                                    float _9138 = _9052.z;
                                    float _9143 = clamp(1.14999997615814208984375f + (max(_9138 - (_9040 / float(_9039)), 0.0f) * (130.0f / _8436)), 1.14999997615814208984375f, 7.5f);
                                    _9038 = 0;
                                    float _9042 = 0.0f;
                                    for (;;)
                                    {
                                        if (!(_9038 < 16))
                                        {
                                            break;
                                        }
                                        float _9224 = float(_9038);
                                        float _9230 = (_9224 * 2.3999631404876708984375f) + _8444;
                                        float2 _9161 = _8655.xy + (clamp(_9083 + ((float2(cos(_9230), sin(_9230)) * sqrt((_9224 + 0.5f) * 0.0625f)) * _9143), 0.5f.xx, _9078 - 0.5f.xx) / _9205);
                                        float _9163 = _9161.y;
                                        _9161.y = lerp(_9163, 1.0f - _9163, draw_options.z);
                                        if ((_9138 - _8657) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _9161, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                                        {
                                            _9040 = 1.0f;
                                        }
                                        else
                                        {
                                            _9040 = 0.0f;
                                        }
                                        _9038++;
                                        _9042 += _9040;
                                        continue;
                                    }
                                    _9036 = 1.0f - (draw_cascadeShadow.data[13].z * (_9042 * 0.0625f));
                                    break;
                                } while(false);
                                _8426 = lerp(_8833, _9036, _8636);
                                break;
                            }
                        }
                        _8426 = _8833;
                        break;
                    }
                    if (draw_shadow.w == 1.0f)
                    {
                        _8427 = true;
                    }
                    else
                    {
                        _8427 = draw_shadow.w == 3.0f;
                    }
                    if (!_8427)
                    {
                        _8426 = 1.0f;
                        break;
                    }
                    float _8679 = 1.0f - _8442;
                    float _8688 = draw_shadow.x * (1.0f + (1.35000002384185791015625f * _8679));
                    float4 _8692 = mul(draw_shadowView, float4(input_worldPosition + (geomNormal * (0.054999999701976776123046875f + (0.0949999988079071044921875f * _8679))), 1.0f));
                    float _8694 = _8692.w;
                    float3 _8696 = _8692.xyz / _8694.xxx;
                    if (_8694 <= 0.0f)
                    {
                        _8427 = true;
                    }
                    else
                    {
                        float2 _8700 = abs(_8696.xy);
                        _8427 = any(bool2(_8700.x > 0.99500000476837158203125f.xx.x, _8700.y > 0.99500000476837158203125f.xx.y));
                    }
                    if (_8427)
                    {
                        _8427 = true;
                    }
                    else
                    {
                        _8427 = _8696.z < 0.0f;
                    }
                    if (_8427)
                    {
                        _8427 = true;
                    }
                    else
                    {
                        _8427 = _8696.z > 1.0f;
                    }
                    if (_8427)
                    {
                        _8426 = 1.0f;
                        break;
                    }
                    float2 _9243 = (_8696.xy * float2(0.5f, -0.5f)) + 0.5f.xx;
                    float2 _9238;
                    if (draw_options.z > 0.0f)
                    {
                        _9238 = float2(_9243.x, 1.0f - _9243.y);
                    }
                    else
                    {
                        _9238 = _9243;
                    }
                    uint _9262_dummy_parameter;
                    uint2 _9262 = spvTextureSize(shadowImage, uint(0), _9262_dummy_parameter);
                    float2 _8724 = 1.0f.xx / float2(float(_9262.x), float(_9262.y));
                    _8428 = 0;
                    _8430 = 0.0f;
                    _8429 = 0;
                    for (;;)
                    {
                        if (!(_8428 < 8))
                        {
                            break;
                        }
                        float _9272 = float(_8428);
                        float _9278 = (_9272 * 2.3999631404876708984375f) + _8444;
                        float _9285 = dot(shadowImage.SampleLevel(_shadowImage_sampler, clamp(_9238 + (((float2(cos(_9278), sin(_9278)) * sqrt((_9272 + 0.5f) * 0.125f)) * 6.5f) * _8724), 0.001000000047497451305389404296875f.xx, 0.999000012874603271484375f.xx), 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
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
                        _8426 = 1.0f;
                        break;
                    }
                    float _8763 = _8696.z;
                    float _8772 = clamp(1.25f + (max(_8763 - (_8430 / float(_8429)), 0.0f) * 140.0f), 1.25f, 8.5f);
                    _8428 = 0;
                    _8431 = 0.0f;
                    for (;;)
                    {
                        if (!(_8428 < 16))
                        {
                            break;
                        }
                        float _9288 = float(_8428);
                        float _9294 = (_9288 * 2.3999631404876708984375f) + _8444;
                        if ((_8763 - _8688) > dot(shadowImage.SampleLevel(_shadowImage_sampler, clamp(_9238 + (((float2(cos(_9294), sin(_9294)) * sqrt((_9288 + 0.5f) * 0.0625f)) * _8772) * _8724), 0.001000000047497451305389404296875f.xx, 0.999000012874603271484375f.xx), 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                        {
                            _8430 = 1.0f;
                        }
                        else
                        {
                            _8430 = 0.0f;
                        }
                        _8428++;
                        _8431 += _8430;
                        continue;
                    }
                    _8426 = 1.0f - (draw_shadow.y * (_8431 * 0.0625f));
                    break;
                } while(false);
                probeW = _8426;
            }
            else
            {
                if (draw_shadow.w == 4.0f)
                {
                    float4x4 _7954 = transpose(float4x4(draw_cascadeShadow.data[0], draw_cascadeShadow.data[1], draw_cascadeShadow.data[2], draw_cascadeShadow.data[3]));
                    float4x4 _7958 = transpose(float4x4(draw_cascadeShadow.data[4], draw_cascadeShadow.data[5], draw_cascadeShadow.data[6], draw_cascadeShadow.data[7]));
                    float4x4 _7962 = transpose(float4x4(draw_cascadeShadow.data[8], draw_cascadeShadow.data[9], draw_cascadeShadow.data[10], draw_cascadeShadow.data[11]));
                    uint _7969_dummy_parameter;
                    uint2 _7969 = spvTextureSize(shadowImage, uint(0), _7969_dummy_parameter);
                    float2 _7976 = float2(float(_7969.x), float(_7969.y));
                    float _7978;
                    do
                    {
                        int _7992 = int(draw_cascadeShadow.data[13].x);
                        if (_7992 < 2)
                        {
                            _7978 = 1.0f;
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
                                _7983 = 0.0f;
                                break;
                            }
                            if (_7979 >= _7992)
                            {
                                _7980 = -1;
                                _7983 = 0.0f;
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
                            float4 _8020 = mul(_7981, float4(input_worldPosition, 1.0f));
                            float _8022 = _8020.w;
                            float3 _8024 = _8020.xyz / _8022.xxx;
                            if (_8022 > 0.0f)
                            {
                                _7982 = abs(_8024.x) <= 1.0f;
                            }
                            else
                            {
                                _7982 = false;
                            }
                            if (_7982)
                            {
                                _7984 = abs(_8024.y) <= 1.0f;
                            }
                            else
                            {
                                _7984 = false;
                            }
                            if (_7984)
                            {
                                _7985 = _8024.z >= 0.0f;
                            }
                            else
                            {
                                _7985 = false;
                            }
                            if (_7985)
                            {
                                _7986 = _8024.z <= 1.0f;
                            }
                            else
                            {
                                _7986 = false;
                            }
                            if (_7986)
                            {
                                _7980 = _7979;
                                _7983 = max(abs(_8024.x), abs(_8024.y));
                                break;
                            }
                            _7979++;
                            continue;
                        }
                        if (_7980 < 0)
                        {
                            _7978 = 1.0f;
                            break;
                        }
                        float _8072 = draw_cascadeShadow.data[14].z / float(_7992);
                        bool _8074 = draw_cascadeShadow.data[13].w > 0.5f;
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
                        float4 _8092 = float4(draw_cascadeShadow.data[14].x + (float(_7980) * _8072), draw_cascadeShadow.data[14].y, _8072, draw_cascadeShadow.data[14].w);
                        float _8130;
                        do
                        {
                            float4 _8143 = mul(_7981, float4(input_worldPosition, 1.0f));
                            float _8145 = _8143.w;
                            float3 _8131 = _8143.xyz / _8145.xxx;
                            bool _8132;
                            if (_8145 <= 0.0f)
                            {
                                _8132 = true;
                            }
                            else
                            {
                                _8132 = abs(_8131.x) > 1.0f;
                            }
                            if (_8132)
                            {
                                _8132 = true;
                            }
                            else
                            {
                                _8132 = abs(_8131.y) > 1.0f;
                            }
                            if (_8132)
                            {
                                _8132 = true;
                            }
                            else
                            {
                                _8132 = _8131.z < 0.0f;
                            }
                            if (_8132)
                            {
                                _8132 = true;
                            }
                            else
                            {
                                _8132 = _8131.z > 1.0f;
                            }
                            if (_8132)
                            {
                                _8130 = 1.0f;
                                break;
                            }
                            float3 _8181 = _8131;
                            float2 _8185 = (_8181.xy * float2(0.5f, -0.5f)) + 0.5f.xx;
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
                            float _8135 = 0.0f;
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
                                    float2 _8229 = _8092.xy + (clamp((_8131.xy * _8191) + float2(float(_8136), float(_8134)), 0.5f.xx, _8191 - 0.5f.xx) / _7976);
                                    float _8231 = _8229.y;
                                    _8229.y = lerp(_8231, 1.0f - _8231, draw_options.z);
                                    if ((_8131.z - draw_cascadeShadow.data[13].y) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _8229, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                                    {
                                        _8138 = 1.0f;
                                    }
                                    else
                                    {
                                        _8138 = 0.0f;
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
                                _8135 = 9.0f;
                            }
                            else
                            {
                                _8135 = 1.0f;
                            }
                            _8130 = 1.0f - ((draw_cascadeShadow.data[13].z * _8262) / _8135);
                            break;
                        } while(false);
                        if (draw_cascadeShadow.data[12].w > 0.0f)
                        {
                            _7982 = (_7980 + 1) < _7992;
                        }
                        else
                        {
                            _7982 = false;
                        }
                        if (_7982)
                        {
                            float _8109 = smoothstep(1.0f - draw_cascadeShadow.data[12].w, 1.0f, _7983);
                            if (_8109 > 0.0f)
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
                                float4 _8121 = float4(draw_cascadeShadow.data[14].x + (float(_8113) * _8072), draw_cascadeShadow.data[14].y, _8072, draw_cascadeShadow.data[14].w);
                                float _8278;
                                do
                                {
                                    float4 _8291 = mul(_7987, float4(input_worldPosition, 1.0f));
                                    float _8293 = _8291.w;
                                    float3 _8279 = _8291.xyz / _8293.xxx;
                                    bool _8280;
                                    if (_8293 <= 0.0f)
                                    {
                                        _8280 = true;
                                    }
                                    else
                                    {
                                        _8280 = abs(_8279.x) > 1.0f;
                                    }
                                    if (_8280)
                                    {
                                        _8280 = true;
                                    }
                                    else
                                    {
                                        _8280 = abs(_8279.y) > 1.0f;
                                    }
                                    if (_8280)
                                    {
                                        _8280 = true;
                                    }
                                    else
                                    {
                                        _8280 = _8279.z < 0.0f;
                                    }
                                    if (_8280)
                                    {
                                        _8280 = true;
                                    }
                                    else
                                    {
                                        _8280 = _8279.z > 1.0f;
                                    }
                                    if (_8280)
                                    {
                                        _8278 = 1.0f;
                                        break;
                                    }
                                    float3 _8329 = _8279;
                                    float2 _8333 = (_8329.xy * float2(0.5f, -0.5f)) + 0.5f.xx;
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
                                    float _8283 = 0.0f;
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
                                            float2 _8377 = _8121.xy + (clamp((_8279.xy * _8339) + float2(float(_8284), float(_8282)), 0.5f.xx, _8339 - 0.5f.xx) / _7976);
                                            float _8379 = _8377.y;
                                            _8377.y = lerp(_8379, 1.0f - _8379, draw_options.z);
                                            if ((_8279.z - draw_cascadeShadow.data[13].y) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _8377, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                                            {
                                                _8286 = 1.0f;
                                            }
                                            else
                                            {
                                                _8286 = 0.0f;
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
                                        _8283 = 9.0f;
                                    }
                                    else
                                    {
                                        _8283 = 1.0f;
                                    }
                                    _8278 = 1.0f - ((draw_cascadeShadow.data[13].z * _8410) / _8283);
                                    break;
                                } while(false);
                                _7978 = lerp(_8130, _8278, _8109);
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
                        float4 _4437 = mul(draw_shadowView, float4(input_worldPosition, 1.0f));
                        float _4439 = _4437.w;
                        float3 q = _4437.xyz / _4439.xxx;
                        if (_4439 > 0.0f)
                        {
                            float2 _4445 = abs(q.xy);
                            _39 = all(bool2(_4445.x <= 1.0f.xx.x, _4445.y <= 1.0f.xx.y));
                        }
                        else
                        {
                            _39 = false;
                        }
                        if (_39)
                        {
                            _39 = q.z >= 0.0f;
                        }
                        else
                        {
                            _39 = false;
                        }
                        if (_39)
                        {
                            _39 = q.z <= 1.0f;
                        }
                        else
                        {
                            _39 = false;
                        }
                        if (_39)
                        {
                            float2 _7879 = (q.xy * float2(0.5f, -0.5f)) + 0.5f.xx;
                            float2 _7874;
                            if (draw_options.z > 0.0f)
                            {
                                _7874 = float2(_7879.x, 1.0f - _7879.y);
                            }
                            else
                            {
                                _7874 = _7879;
                            }
                            uint _7898_dummy_parameter;
                            uint2 _7898 = spvTextureSize(shadowImage, uint(0), _7898_dummy_parameter);
                            float2 _4475 = 1.0f.xx / float2(float(_7898.x), float(_7898.y));
                            if (draw_shadow.w == 3.0f)
                            {
                                radius = 1;
                            }
                            else
                            {
                                radius = 0;
                            }
                            int _4485 = -radius;
                            y = _4485;
                            probeW = 0.0f;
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
                                    if ((q.z - draw_shadow.x) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _7874 + (float2(float(x), float(y)) * _4475), 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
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
            if (!(radius < int(draw_environment.data[0].w)))
            {
                break;
            }
            int _4569 = 2 * radius;
            int _4570 = 4 + _4569;
            bool _4574 = draw_environment.data[_4570].w > 0.0f;
            if (_4574)
            {
                sunDir = draw_environment.data[_4570].xyz - input_worldPosition;
            }
            else
            {
                sunDir = draw_environment.data[_4570].xyz;
            }
            float _4585 = max(length(sunDir), 9.9999999747524270787835121154785e-07f);
            if (_4574)
            {
                rawIdx = max(1.0f - (_4585 / draw_environment.data[_4570].w), 0.0f);
            }
            else
            {
                rawIdx = 1.0f;
            }
            int _4602 = 5 + _4569;
            if (dot(draw_spotCones.data[radius].xyz, draw_spotCones.data[radius].xyz) > 0.0f)
            {
                _9488 = smoothstep(draw_spotCones.data[radius].w, draw_environment.data[_4602].w, dot(-(sunDir / _4585.xxx), draw_spotCones.data[radius].xyz));
            }
            else
            {
                _9488 = 1.0f;
            }
            float gain = rawIdx * _9488;
            if (directionalShadow)
            {
                _39 = draw_environment.data[_4570].w == 0.0f;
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
                if (draw_shadow.w == 2.0f)
                {
                    caster = _4574;
                }
                else
                {
                    caster = false;
                }
                if (caster)
                {
                    _49 = length(draw_environment.data[_4570].xyz - float4(draw_shadowView[0].w, draw_shadowView[1].w, draw_shadowView[2].w, _10706).xyz) < 9.9999997473787516355514526367188e-05f;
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
                occlusion = 1.0f;
            }
            if (caster)
            {
                probeW = 1.0f;
            }
            int slot = radius * 6;
            int _4689 = slot + 5;
            if (draw_boundShadow.data[_4689].z == 4.0f)
            {
                _49 = true;
            }
            else
            {
                _49 = draw_boundShadow.data[_4689].z == 5.0f;
            }
            if (_49)
            {
                float4x4 _9915 = transpose(float4x4(draw_cascadeShadow.data[0], draw_cascadeShadow.data[1], draw_cascadeShadow.data[2], draw_cascadeShadow.data[3]));
                float4x4 _9919 = transpose(float4x4(draw_cascadeShadow.data[4], draw_cascadeShadow.data[5], draw_cascadeShadow.data[6], draw_cascadeShadow.data[7]));
                float4x4 _9923 = transpose(float4x4(draw_cascadeShadow.data[8], draw_cascadeShadow.data[9], draw_cascadeShadow.data[10], draw_cascadeShadow.data[11]));
                uint _9930_dummy_parameter;
                uint2 _9930 = spvTextureSize(shadowImage, uint(0), _9930_dummy_parameter);
                float2 _9937 = float2(float(_9930.x), float(_9930.y));
                do
                {
                    int _9953 = int(draw_cascadeShadow.data[13].x);
                    if (_9953 < 2)
                    {
                        _9939 = 1.0f;
                        break;
                    }
                    int _9940 = 0;
                    for (;;)
                    {
                        if (!(_9940 < 3))
                        {
                            _9941 = -1;
                            _9944 = 0.0f;
                            break;
                        }
                        if (_9940 >= _9953)
                        {
                            _9941 = -1;
                            _9944 = 0.0f;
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
                        float4 _9981 = mul(_9942, float4(input_worldPosition, 1.0f));
                        float _9983 = _9981.w;
                        float3 _9985 = _9981.xyz / _9983.xxx;
                        if (_9983 > 0.0f)
                        {
                            _9943 = abs(_9985.x) <= 1.0f;
                        }
                        else
                        {
                            _9943 = false;
                        }
                        if (_9943)
                        {
                            _9945 = abs(_9985.y) <= 1.0f;
                        }
                        else
                        {
                            _9945 = false;
                        }
                        if (_9945)
                        {
                            _9946 = _9985.z >= 0.0f;
                        }
                        else
                        {
                            _9946 = false;
                        }
                        if (_9946)
                        {
                            _9947 = _9985.z <= 1.0f;
                        }
                        else
                        {
                            _9947 = false;
                        }
                        if (_9947)
                        {
                            _9941 = _9940;
                            _9944 = max(abs(_9985.x), abs(_9985.y));
                            break;
                        }
                        _9940++;
                        continue;
                    }
                    if (_9941 < 0)
                    {
                        _9939 = 1.0f;
                        break;
                    }
                    float _10033 = draw_cascadeShadow.data[14].z / float(_9953);
                    bool _10035 = draw_cascadeShadow.data[13].w > 0.5f;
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
                    float4 _10053 = float4(draw_cascadeShadow.data[14].x + (float(_9941) * _10033), draw_cascadeShadow.data[14].y, _10033, draw_cascadeShadow.data[14].w);
                    do
                    {
                        float4 _10104 = mul(_9942, float4(input_worldPosition, 1.0f));
                        float _10106 = _10104.w;
                        float3 _10092 = _10104.xyz / _10106.xxx;
                        if (_10106 <= 0.0f)
                        {
                            _10093 = true;
                        }
                        else
                        {
                            _10093 = abs(_10092.x) > 1.0f;
                        }
                        if (_10093)
                        {
                            _10093 = true;
                        }
                        else
                        {
                            _10093 = abs(_10092.y) > 1.0f;
                        }
                        if (_10093)
                        {
                            _10093 = true;
                        }
                        else
                        {
                            _10093 = _10092.z < 0.0f;
                        }
                        if (_10093)
                        {
                            _10093 = true;
                        }
                        else
                        {
                            _10093 = _10092.z > 1.0f;
                        }
                        if (_10093)
                        {
                            _10091 = 1.0f;
                            break;
                        }
                        float3 _10142 = _10092;
                        float2 _10146 = (_10142.xy * float2(0.5f, -0.5f)) + 0.5f.xx;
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
                        float _10096 = 0.0f;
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
                                float2 _10190 = _10053.xy + (clamp((_10092.xy * _10152) + float2(float(_10097), float(_10095)), 0.5f.xx, _10152 - 0.5f.xx) / _9937);
                                float _10192 = _10190.y;
                                _10190.y = lerp(_10192, 1.0f - _10192, draw_options.z);
                                if ((_10092.z - draw_cascadeShadow.data[13].y) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _10190, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                                {
                                    _10099 = 1.0f;
                                }
                                else
                                {
                                    _10099 = 0.0f;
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
                            _10096 = 9.0f;
                        }
                        else
                        {
                            _10096 = 1.0f;
                        }
                        _10091 = 1.0f - ((draw_cascadeShadow.data[13].z * _10223) / _10096);
                        break;
                    } while(false);
                    if (draw_cascadeShadow.data[12].w > 0.0f)
                    {
                        _9943 = (_9941 + 1) < _9953;
                    }
                    else
                    {
                        _9943 = false;
                    }
                    if (_9943)
                    {
                        float _10070 = smoothstep(1.0f - draw_cascadeShadow.data[12].w, 1.0f, _9944);
                        if (_10070 > 0.0f)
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
                            float4 _10082 = float4(draw_cascadeShadow.data[14].x + (float(_10074) * _10033), draw_cascadeShadow.data[14].y, _10033, draw_cascadeShadow.data[14].w);
                            do
                            {
                                float4 _10252 = mul(_9948, float4(input_worldPosition, 1.0f));
                                float _10254 = _10252.w;
                                float3 _10240 = _10252.xyz / _10254.xxx;
                                if (_10254 <= 0.0f)
                                {
                                    _10241 = true;
                                }
                                else
                                {
                                    _10241 = abs(_10240.x) > 1.0f;
                                }
                                if (_10241)
                                {
                                    _10241 = true;
                                }
                                else
                                {
                                    _10241 = abs(_10240.y) > 1.0f;
                                }
                                if (_10241)
                                {
                                    _10241 = true;
                                }
                                else
                                {
                                    _10241 = _10240.z < 0.0f;
                                }
                                if (_10241)
                                {
                                    _10241 = true;
                                }
                                else
                                {
                                    _10241 = _10240.z > 1.0f;
                                }
                                if (_10241)
                                {
                                    _10239 = 1.0f;
                                    break;
                                }
                                float3 _10290 = _10240;
                                float2 _10294 = (_10290.xy * float2(0.5f, -0.5f)) + 0.5f.xx;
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
                                float _10244 = 0.0f;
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
                                        float2 _10338 = _10082.xy + (clamp((_10240.xy * _10300) + float2(float(_10245), float(_10243)), 0.5f.xx, _10300 - 0.5f.xx) / _9937);
                                        float _10340 = _10338.y;
                                        _10338.y = lerp(_10340, 1.0f - _10340, draw_options.z);
                                        if ((_10240.z - draw_cascadeShadow.data[13].y) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _10338, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                                        {
                                            _10247 = 1.0f;
                                        }
                                        else
                                        {
                                            _10247 = 0.0f;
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
                                    _10244 = 9.0f;
                                }
                                else
                                {
                                    _10244 = 1.0f;
                                }
                                _10239 = 1.0f - ((draw_cascadeShadow.data[13].z * _10371) / _10244);
                                break;
                            } while(false);
                            _9939 = lerp(_10091, _10239, _10070);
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
                if (draw_boundShadow.data[_4689].z > 0.0f)
                {
                    float4x4 _9522 = transpose(float4x4(draw_boundShadow.data[slot], draw_boundShadow.data[slot + 1], draw_boundShadow.data[slot + 2], draw_boundShadow.data[slot + 3]));
                    int _4723 = slot + 4;
                    uint _9529_dummy_parameter;
                    uint2 _9529 = spvTextureSize(shadowImage, uint(0), _9529_dummy_parameter);
                    float2 _9536 = float2(float(_9529.x), float(_9529.y));
                    do
                    {
                        float2 _9551 = draw_boundShadow.data[_4723].zw * _9536;
                        if (draw_boundShadow.data[_4689].z == 2.0f)
                        {
                            float3 _9606 = input_worldPosition - float4(_9522[0].w, _9522[1].w, _9522[2].w, _10706).xyz;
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
                                    bool _9773 = _9606.x >= 0.0f;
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
                                        bool _9756 = _9606.y >= 0.0f;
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
                                        bool _9741 = _9606.z >= 0.0f;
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
                                    _9718 = float3(0.0f, 0.0f, -1.0f);
                                    break;
                                }
                                float2 _9801 = float2(1.5f, 1.0f) / _9551;
                                _9718 = float3((clamp(((_9722.xy * float2(0.5f, -0.5f)) / _9722.z.xx) + 0.5f.xx, _9801, 1.0f.xx - _9801) + float2(float(_9720 - 3 * (_9720 / 3)), float(_9720 / 3))) * float2(0.3333333432674407958984375f, 0.5f), (_9790 / (_9790 - _9788)) * (1.0f - (_9788 / _9722.z)));
                                break;
                            } while(false);
                            _9539 = _9718;
                            if (_9718.z < 0.0f)
                            {
                                _9538 = 1.0f;
                                break;
                            }
                        }
                        else
                        {
                            float4 _9556 = mul(_9522, float4(input_worldPosition, 1.0f));
                            float _9558 = _9556.w;
                            _9539 = _9556.xyz / _9558.xxx;
                            if (_9558 <= 0.0f)
                            {
                                _9540 = true;
                            }
                            else
                            {
                                _9540 = abs(_9539.x) > 1.0f;
                            }
                            if (_9540)
                            {
                                _9540 = true;
                            }
                            else
                            {
                                _9540 = abs(_9539.y) > 1.0f;
                            }
                            if (_9540)
                            {
                                _9540 = true;
                            }
                            else
                            {
                                _9540 = _9539.z < 0.0f;
                            }
                            if (_9540)
                            {
                                _9540 = true;
                            }
                            else
                            {
                                _9540 = _9539.z > 1.0f;
                            }
                            if (_9540)
                            {
                                _9538 = 1.0f;
                                break;
                            }
                            float3 _9594 = _9539;
                            float2 _9598 = (_9594.xy * float2(0.5f, -0.5f)) + 0.5f.xx;
                            float3 _10677 = _9594;
                            _10677.x = _9598.x;
                            _10677.y = _9598.y;
                            _9539 = _10677;
                        }
                        if (draw_boundShadow.data[_4689].z == 3.0f)
                        {
                            _9541 = 1;
                        }
                        else
                        {
                            _9541 = 0;
                        }
                        int _9618 = -_9541;
                        int _9542 = _9618;
                        float _9543 = 0.0f;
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
                                float2 _9651 = draw_boundShadow.data[_4723].xy + (clamp((_9539.xy * _9551) + float2(float(_9544), float(_9542)), 0.5f.xx, _9551 - 0.5f.xx) / _9536);
                                float _9653 = _9651.y;
                                _9651.y = lerp(_9653, 1.0f - _9653, draw_options.z);
                                if ((_9539.z - draw_boundShadow.data[_4689].x) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _9651, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                                {
                                    _9546 = 1.0f;
                                }
                                else
                                {
                                    _9546 = 0.0f;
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
                            _9543 = 9.0f;
                        }
                        else
                        {
                            _9543 = 1.0f;
                        }
                        _9538 = 1.0f - ((draw_boundShadow.data[_4689].y * _9686) / _9543);
                        break;
                    } while(false);
                    occlusion_1 = occlusion * _9538;
                }
                else
                {
                    occlusion_1 = occlusion;
                }
            }
            float3 radiance = ((draw_environment.data[_4602].xyz * gain) * gain) * occlusion_1;
            float3 direction = sunDir / _4585.xxx;
            if (draw_physical.x > 0.0f)
            {
                do
                {
                    float _10392 = max(dot(normal, direction), 0.0f);
                    if (_10392 <= 0.0f)
                    {
                        _10387 = 0.0f.xxx;
                        break;
                    }
                    float _10397 = max(dot(normal, eye), 0.001000000047497451305389404296875f);
                    float3 _10398 = eye + direction;
                    float3 _10402 = _10398 * rsqrt(max(dot(_10398, _10398), 9.9999999747524270787835121154785e-07f));
                    float _10404 = max(dot(normal, _10402), 0.0f);
                    float _10407 = max(roughness, 0.0900000035762786865234375f);
                    float _10410 = ((_10407 * _10407) * _10407) * _10407;
                    float _10414 = ((_10404 * _10404) * (_10410 - 1.0f)) + 1.0f;
                    float _10419 = 1.0f - _10410;
                    float3 _10433 = lerp(0.039999999105930328369140625f.xxx, albedo, metallic.xxx);
                    float3 _10438 = _10433 + ((1.0f.xxx - _10433) * pow(1.0f - clamp(dot(eye, _10402), 0.0f, 1.0f), 5.0f));
                    _10387 = (((((1.0f.xxx - _10438) * albedo) * (1.0f - metallic)) * 0.3183098733425140380859375f.xxx) + ((_10438 * (_10410 / ((3.1415927410125732421875f * _10414) * _10414))) * (0.5f / max((_10392 * sqrt(((_10397 * _10397) * _10419) + _10410)) + (_10397 * sqrt(((_10392 * _10392) * _10419) + _10410)), 9.9999997473787516355514526367188e-06f)))) * _10392;
                    break;
                } while(false);
                reflected += (radiance * _10387);
            }
            else
            {
                light += (radiance * max(dot(normal, direction), 0.0f));
            }
            radius++;
            continue;
        }
        int _5083 = min(int(draw_clusterParams.x + 0.5f), 248);
        float3 reflected_1;
        if (_5083 > 0)
        {
            uint _10457_dummy_parameter;
            int _5108 = max(int(float2(_10706, float(spvTextureSize(clusterDataImage, uint(0), _10457_dummy_parameter).y)).y + 0.5f), 1);
            bool useCluster = draw_clusterGridParams.w > 0.5f;
            if (useCluster)
            {
                int _5119 = max(int(draw_clusterGridParams.x + 0.5f), 1);
                int _5124 = max(int(draw_clusterGridParams.y + 0.5f), 1);
                int _5129 = max(int(draw_clusterGridParams.z + 0.5f), 1);
                float2 ndc = input_currClip.xy / max(abs(input_currClip.w), 9.9999999747524270787835121154785e-07f).xx;
                int clusterIdx = ((clamp(int(floor((log(max(-dot(draw_clusterViewZ, float4(input_worldPosition, 1.0f)), draw_clusterDepthParams.x) / max(draw_clusterDepthParams.x, 9.9999999747524270787835121154785e-07f)) * draw_clusterDepthParams.y) * float(_5129))), 0, _5129 - 1) * (_5119 * _5124)) + (clamp(int(floor(((ndc.y * 0.5f) + 0.5f) * float(_5124))), 0, _5124 - 1) * _5119)) + clamp(int(floor(((ndc.x * 0.5f) + 0.5f) * float(_5119))), 0, _5119 - 1);
                uint _10471_dummy_parameter;
                if (draw_clusterDepthParams.z > 0.5f)
                {
                    y = (max(int(float2(_10706, float(spvTextureSize(clusterGridImage, uint(0), _10471_dummy_parameter).y)).y + 0.5f), 1) - 1) - clusterIdx;
                }
                else
                {
                    y = clusterIdx;
                }
                int _5217 = y;
                y = min(int(clusterGridImage.Load(int3(int2(0, _5217), 0)).x + 0.5f), 64);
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
                    if (draw_clusterParams.y > 0.5f)
                    {
                        row = (_5108 - 1) - e;
                    }
                    else
                    {
                        row = e;
                    }
                    float4 _sampled_5 = clusterDataImage.Load(int3(int2(0, row), 0));
                    float4 _sampled_6 = clusterDataImage.Load(int3(int2(1, row), 0));
                    float4 _sampled_7 = clusterDataImage.Load(int3(int2(2, row), 0));
                    float _5326 = _sampled_5.w;
                    bool _5327 = _5326 > 0.0f;
                    if (_5327)
                    {
                        sunDir = _sampled_5.xyz - input_worldPosition;
                    }
                    else
                    {
                        sunDir = _sampled_5.xyz;
                    }
                    float _5338 = max(length(sunDir), 9.9999999747524270787835121154785e-07f);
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
                        rawIdx = max(1.0f - (_5338 / _5326), 0.0f);
                    }
                    else
                    {
                        rawIdx = 1.0f;
                    }
                    float3 direction_1 = sunDir / _5338.xxx;
                    float3 _5359 = _sampled_7.xyz;
                    if (dot(_5359, _5359) > 0.0f)
                    {
                        _10479 = smoothstep(_sampled_7.w, _sampled_6.w, dot(-direction_1, _5359));
                    }
                    else
                    {
                        _10479 = 1.0f;
                    }
                    float gain_1 = rawIdx * _10479;
                    float3 radiance_1 = (_sampled_6.xyz * gain_1) * gain_1;
                    if (draw_physical.x > 0.0f)
                    {
                        do
                        {
                            float _10497 = max(dot(normal, direction_1), 0.0f);
                            if (_10497 <= 0.0f)
                            {
                                _10492 = 0.0f.xxx;
                                break;
                            }
                            float _10502 = max(dot(normal, eye), 0.001000000047497451305389404296875f);
                            float3 _10503 = eye + direction_1;
                            float3 _10507 = _10503 * rsqrt(max(dot(_10503, _10503), 9.9999999747524270787835121154785e-07f));
                            float _10509 = max(dot(normal, _10507), 0.0f);
                            float _10512 = max(roughness, 0.0900000035762786865234375f);
                            float _10515 = ((_10512 * _10512) * _10512) * _10512;
                            float _10519 = ((_10509 * _10509) * (_10515 - 1.0f)) + 1.0f;
                            float _10524 = 1.0f - _10515;
                            float3 _10538 = lerp(0.039999999105930328369140625f.xxx, albedo, metallic.xxx);
                            float3 _10543 = _10538 + ((1.0f.xxx - _10538) * pow(1.0f - clamp(dot(eye, _10507), 0.0f, 1.0f), 5.0f));
                            _10492 = (((((1.0f.xxx - _10543) * albedo) * (1.0f - metallic)) * 0.3183098733425140380859375f.xxx) + ((_10543 * (_10515 / ((3.1415927410125732421875f * _10519) * _10519))) * (0.5f / max((_10497 * sqrt(((_10502 * _10502) * _10524) + _10515)) + (_10502 * sqrt(((_10497 * _10497) * _10524) + _10515)), 9.9999997473787516355514526367188e-06f)))) * _10497;
                            break;
                        } while(false);
                        reflected_1 = reflected + (radiance_1 * _10492);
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
                if (_280_ladder_break)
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
        float3 _5455 = fogOffset / max(length(fogOffset), 9.9999999747524270787835121154785e-07f).xxx;
        if (draw_environment.data[3].y > 0.0f)
        {
            radius = 0;
            for (;;)
            {
                bool _334_ladder_break = false;
                do
                {
                    if (!(radius < int(draw_environment.data[0].w)))
                    {
                        reflected_1 = draw_environment.data[1].xyz;
                        _334_ladder_break = true;
                        break;
                    }
                    int _5470 = 2 * radius;
                    int _5471 = 4 + _5470;
                    if (draw_environment.data[_5471].w != 0.0f)
                    {
                        break;
                    }
                    if (length(draw_environment.data[22].xyz) > 0.0f)
                    {
                        reflected_1 = draw_environment.data[22].xyz;
                    }
                    else
                    {
                        reflected_1 = draw_environment.data[_5471].xyz;
                    }
                    float _5509 = draw_environment.data[3].z * draw_environment.data[3].z;
                    reflected_1 = draw_environment.data[1].xyz + (((draw_environment.data[5 + _5470].xyz * draw_environment.data[3].y) * (1.0f - _5509)) / pow(max((1.0f + _5509) - ((2.0f * draw_environment.data[3].z) * dot(_5455, normalize(reflected_1))), 9.9999997473787516355514526367188e-05f), 1.5f).xxx);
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
            reflected_1 = draw_environment.data[1].xyz;
        }
        float localFog = (draw_environment.data[20].w * length(input_worldPosition - draw_environment.data[2].xyz)) * exp(clamp((-(input_worldPosition.y - draw_environment.data[21].x)) * draw_environment.data[21].y, -20.0f, 20.0f));
        float3 _5562 = lerp(lerp(sunDir, reflected_1, (1.0f - exp((-fog) * fog)).xxx), draw_environment.data[20].xyz, (1.0f - exp((-localFog) * localFog)).xxx);
        if (draw_material.x == 4.0f)
        {
            entryPointParam_mesh3dFragment = float4(lerp(1.0f.xxx, _5562, alpha.xxx), alpha);
            break;
        }
        entryPointParam_mesh3dFragment = float4(_5562 * alpha, alpha);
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
