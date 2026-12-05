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

static float _7672;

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
Texture2D<float4> specularImage : register(t7, space0);
SamplerState _specularImage_sampler : register(s7, space0);
Texture2D<float4> shadowImage : register(t1, space0);
SamplerState _shadowImage_sampler : register(s1, space0);
Texture2D<float4> clusterDataImage : register(t12, space0);
SamplerState _clusterDataImage_sampler : register(s12, space0);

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
    bool _4367 = false;
    do
    {
        if ((dot(draw_clipPlane.xyz, input_worldPosition) + draw_clipPlane.w) < 0.0f)
        {
            discard;
        }
        float2 _7543 = input_texcoord;
        float2 _7544 = input_texcoord1;
        float2 _7545 = input_texcoord2;
        float2 _7546 = input_texcoord3;
        float2 _3884;
        do
        {
            if (draw_material.w > 2.5f)
            {
                _3884 = _7546;
                break;
            }
            if (draw_material.w > 1.5f)
            {
                _3884 = _7545;
                break;
            }
            if (draw_material.w > 0.5f)
            {
                _3884 = _7544;
                break;
            }
            _3884 = _7543;
            break;
        } while(false);
        float3 _3910 = float3(_3884, 1.0f);
        float _3914 = dot(draw_uvU.xyz, _3910);
        float _3918 = dot(draw_uvV.xyz, _3910);
        float2 _3907;
        if (draw_options.y > 0.0f)
        {
            _3907 = float2(_3914, 1.0f - _3918);
        }
        else
        {
            _3907 = float2(_3914, _3918);
        }
        float4 _sampled = base.Sample(_base_sampler, _3907);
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
            float3 _494 = frac(float3(1.0f, 255.0f, 65025.0f) * clamp(gl_FragCoord.z, 0.0f, 0.999999940395355224609375f));
            float2 _500 = _494.xy - (_494.yz * 0.0039215688593685626983642578125f.xx);
            float3 _7602 = _494;
            _7602.x = _500.x;
            _7602.y = _500.y;
            entryPointParam_mesh3dFragment = float4(_7602, 1.0f);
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
            uint _3936_dummy_parameter;
            uint2 _3936 = spvTextureSize(sceneDepthImage, uint(0), _3936_dummy_parameter);
            float4 _sampled_1 = sceneDepthImage.Load(int3(int3(clamp(int2(floor(gl_FragCoord.xy)), int2(0, 0), int2(float2(float(_3936.x), float(_3936.y))) - int2(1, 1)), 0).xy, 0));
            float sceneD = _sampled_1.x;
            if (sceneD < 1.0f)
            {
                float2 _644 = ((gl_FragCoord.xy * draw_sceneDepthParams.xy) * 2.0f) - 1.0f.xx;
                _644.y = _644.y * draw_sceneDepthParams.w;
                float4 _658 = mul(draw_inverseViewProjection, float4(_644, sceneD, 1.0f));
                alpha *= smoothstep(0.0f, draw_sceneDepthParams.z, length((_658.xyz / _658.w.xxx) - input_worldPosition));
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
            float4 _7608 = texel;
            _7608.x = normal.x;
            _7608.y = normal.y;
            _7608.z = normal.z;
            texel = _7608;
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
            float _3963 = abs(draw_mapFlags.x) - 1.0f;
            float2 _7551 = input_texcoord;
            float2 _7552 = input_texcoord1;
            float2 _7553 = input_texcoord2;
            float2 _7554 = input_texcoord3;
            float2 _3965;
            do
            {
                if (_3963 > 2.5f)
                {
                    _3965 = _7554;
                    break;
                }
                if (_3963 > 1.5f)
                {
                    _3965 = _7553;
                    break;
                }
                if (_3963 > 0.5f)
                {
                    _3965 = _7552;
                    break;
                }
                _3965 = _7551;
                break;
            } while(false);
            float2 _3988;
            if (draw_mapFlags.x < 0.0f)
            {
                _3988 = float2(_3965.x, 1.0f - _3965.y);
            }
            else
            {
                _3988 = _3965;
            }
            float4 _sampled_2 = metallicRoughnessMap.Sample(_metallicRoughnessMap_sampler, _3988);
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
            float _4003 = abs(draw_mapFlags.y) - 1.0f;
            float2 _7559 = input_texcoord;
            float2 _7560 = input_texcoord1;
            float2 _7561 = input_texcoord2;
            float2 _7562 = input_texcoord3;
            float2 _4005;
            do
            {
                if (_4003 > 2.5f)
                {
                    _4005 = _7562;
                    break;
                }
                if (_4003 > 1.5f)
                {
                    _4005 = _7561;
                    break;
                }
                if (_4003 > 0.5f)
                {
                    _4005 = _7560;
                    break;
                }
                _4005 = _7559;
                break;
            } while(false);
            float2 _4028;
            if (draw_mapFlags.y < 0.0f)
            {
                _4028 = float2(_4005.x, 1.0f - _4005.y);
            }
            else
            {
                _4028 = _4005;
            }
            float4 _sampled_3 = normalMap.Sample(_normalMap_sampler, _4028);
            float3 encoded = _sampled_3.xyz;
            if (draw_probeGrid.w > 0.5f)
            {
                float3 _4139;
                do
                {
                    float3 _4148 = input_worldTangent.xyz - (normal * dot(normal, input_worldTangent.xyz));
                    float _4149 = dot(_4148, _4148);
                    if (_4149 < 9.9999999600419720025001879548654e-13f)
                    {
                        _4139 = normal;
                        break;
                    }
                    float3 _4154 = _4148 * rsqrt(_4149);
                    float _4140;
                    if (input_worldTangent.w < 0.0f)
                    {
                        _4140 = -1.0f;
                    }
                    else
                    {
                        _4140 = 1.0f;
                    }
                    float3 _4165 = (encoded * 2.0f) - 1.0f.xxx;
                    float3 _4175 = ((_4154 * (_4165.x * draw_physical.w)) + ((cross(normal, _4154) * _4140) * (_4165.y * draw_physical.w))) + (normal * _4165.z);
                    float3 _4141;
                    if (dot(_4175, _4175) > 9.9999999600419720025001879548654e-13f)
                    {
                        _4141 = normalize(_4175);
                    }
                    else
                    {
                        _4141 = normal;
                    }
                    _4139 = _4141;
                    break;
                } while(false);
                normal = _4139;
            }
            else
            {
                float3 _4042 = ddx(input_worldPosition);
                float3 _4049 = ddy(input_worldPosition);
                float3 _4046 = -_4049;
                float2 _4052 = ddx(_4005);
                float2 _4059 = ddy(_4005);
                float2 _4056 = -_4059;
                float3 _4061;
                do
                {
                    float _4067 = _4052.x;
                    float _4068 = _4056.y;
                    float _4070 = _4052.y;
                    float _4071 = _4056.x;
                    float _4073 = (_4067 * _4068) - (_4070 * _4071);
                    if (abs(_4073) < 9.999999717180685365747194737196e-10f)
                    {
                        _4061 = normal;
                        break;
                    }
                    float _4126;
                    if (_4073 > 0.0f)
                    {
                        _4126 = 1.0f;
                    }
                    else
                    {
                        if (_4073 < 0.0f)
                        {
                            _4126 = -1.0f;
                        }
                        else
                        {
                            _4126 = 0.0f;
                        }
                    }
                    float3 _4082 = ((_4042 * _4068) - (_4046 * _4070)) * _4126;
                    float3 _4085 = _4082 - (normal * dot(normal, _4082));
                    float _4086 = dot(_4085, _4085);
                    if (_4086 < 9.9999999600419720025001879548654e-13f)
                    {
                        _4061 = normal;
                        break;
                    }
                    float3 _4091 = _4085 * rsqrt(_4086);
                    float3 _4092 = cross(normal, _4091);
                    float _4062;
                    if (dot(_4092, ((_4046 * _4067) - (_4042 * _4071)) * _4126) < 0.0f)
                    {
                        _4062 = -1.0f;
                    }
                    else
                    {
                        _4062 = 1.0f;
                    }
                    float3 _4106 = (encoded * 2.0f) - 1.0f.xxx;
                    float3 _4116 = ((_4091 * (_4106.x * draw_physical.w)) + ((_4092 * _4062) * (_4106.y * draw_physical.w))) + (normal * _4106.z);
                    float3 _4063;
                    if (dot(_4116, _4116) > 9.9999999600419720025001879548654e-13f)
                    {
                        _4063 = normalize(_4116);
                    }
                    else
                    {
                        _4063 = normal;
                    }
                    _4061 = _4063;
                    break;
                } while(false);
                normal = _4061;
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
            float _4188 = abs(draw_mapFlags.z) - 1.0f;
            float2 _7567 = input_texcoord;
            float2 _7568 = input_texcoord1;
            float2 _7569 = input_texcoord2;
            float2 _7570 = input_texcoord3;
            float2 _4190;
            do
            {
                if (_4188 > 2.5f)
                {
                    _4190 = _7570;
                    break;
                }
                if (_4188 > 1.5f)
                {
                    _4190 = _7569;
                    break;
                }
                if (_4188 > 0.5f)
                {
                    _4190 = _7568;
                    break;
                }
                _4190 = _7567;
                break;
            } while(false);
            float2 _4213;
            if (draw_mapFlags.z < 0.0f)
            {
                _4213 = float2(_4190.x, 1.0f - _4190.y);
            }
            else
            {
                _4213 = _4190;
            }
            ambientOcclusion = lerp(1.0f, occlusionMap.Sample(_occlusionMap_sampler, _4213).x, draw_emission.w);
        }
        else
        {
            ambientOcclusion = 1.0f;
        }
        float3 mappedEmission;
        if (draw_mapFlags.w != 0.0f)
        {
            float _4228 = abs(draw_mapFlags.w) - 1.0f;
            float2 _7575 = input_texcoord;
            float2 _7576 = input_texcoord1;
            float2 _7577 = input_texcoord2;
            float2 _7578 = input_texcoord3;
            float2 _4230;
            do
            {
                if (_4228 > 2.5f)
                {
                    _4230 = _7578;
                    break;
                }
                if (_4228 > 1.5f)
                {
                    _4230 = _7577;
                    break;
                }
                if (_4228 > 0.5f)
                {
                    _4230 = _7576;
                    break;
                }
                _4230 = _7575;
                break;
            } while(false);
            float2 _4253;
            if (draw_mapFlags.w < 0.0f)
            {
                _4253 = float2(_4230.x, 1.0f - _4230.y);
            }
            else
            {
                _4253 = _4230;
            }
            mappedEmission = draw_emission.xyz * emissiveMap.Sample(_emissiveMap_sampler, _4253).xyz;
        }
        else
        {
            mappedEmission = draw_emission.xyz;
        }
        float3 albedo = (texel.xyz * draw_tint.xyz) * input_vertexColor.xyz;
        int debugView = int(draw_options.w + 0.5f);
        if (debugView != 0)
        {
            float4 _4266;
            do
            {
                if (debugView == 1)
                {
                    _4266 = float4(0.819999992847442626953125f, 0.89999997615814208984375f, 1.0f, 1.0f);
                    break;
                }
                if (debugView == 2)
                {
                    _4266 = float4(albedo * alpha, alpha);
                    break;
                }
                if (debugView == 3)
                {
                    _4266 = float4((normal * 0.5f) + 0.5f.xxx, 1.0f);
                    break;
                }
                if (debugView == 4)
                {
                    float _4297 = exp(length(input_worldPosition - draw_environment.data[2].xyz) * (-0.039999999105930328369140625f));
                    _4266 = float4(_4297, _4297, _4297, 1.0f);
                    break;
                }
                if (debugView == 5)
                {
                    _4266 = float4(0.10999999940395355224609375f, 0.04500000178813934326171875f, 0.017999999225139617919921875f, 0.10999999940395355224609375f);
                    break;
                }
                float4x4 _4358 = transpose(float4x4(draw_cascadeShadow.data[0], draw_cascadeShadow.data[1], draw_cascadeShadow.data[2], draw_cascadeShadow.data[3]));
                float4x4 _4362 = transpose(float4x4(draw_cascadeShadow.data[4], draw_cascadeShadow.data[5], draw_cascadeShadow.data[6], draw_cascadeShadow.data[7]));
                float4x4 _4366 = transpose(float4x4(draw_cascadeShadow.data[8], draw_cascadeShadow.data[9], draw_cascadeShadow.data[10], draw_cascadeShadow.data[11]));
                _4367 = false;
                int _4368;
                do
                {
                    int _4379 = int(draw_cascadeShadow.data[13].x);
                    if (_4379 < 2)
                    {
                        _4367 = true;
                        _4368 = -1;
                        break;
                    }
                    int _4369 = 0;
                    float4x4 _4370;
                    bool _4371;
                    bool _4372;
                    bool _4373;
                    bool _4374;
                    for (;;)
                    {
                        if (!(_4369 < 3))
                        {
                            break;
                        }
                        if (_4369 >= _4379)
                        {
                            break;
                        }
                        if (_4369 == 0)
                        {
                            _4370 = _4358;
                        }
                        else
                        {
                            if (_4369 == 1)
                            {
                                _4370 = _4362;
                            }
                            else
                            {
                                _4370 = _4366;
                            }
                        }
                        float4 _4407 = mul(_4370, float4(input_worldPosition, 1.0f));
                        float _4409 = _4407.w;
                        float3 _4411 = _4407.xyz / _4409.xxx;
                        if (_4409 > 0.0f)
                        {
                            _4371 = abs(_4411.x) <= 1.0f;
                        }
                        else
                        {
                            _4371 = false;
                        }
                        if (_4371)
                        {
                            _4372 = abs(_4411.y) <= 1.0f;
                        }
                        else
                        {
                            _4372 = false;
                        }
                        if (_4372)
                        {
                            _4373 = _4411.z >= 0.0f;
                        }
                        else
                        {
                            _4373 = false;
                        }
                        if (_4373)
                        {
                            _4374 = _4411.z <= 1.0f;
                        }
                        else
                        {
                            _4374 = false;
                        }
                        if (_4374)
                        {
                            _4367 = true;
                            _4368 = _4369;
                            break;
                        }
                        _4369++;
                        continue;
                    }
                    if (_4367)
                    {
                        break;
                    }
                    _4367 = true;
                    _4368 = -1;
                    break;
                } while(false);
                float3 _4267;
                if (_4368 == 0)
                {
                    _4267 = float3(1.0f, 0.25f, 0.20000000298023223876953125f);
                }
                else
                {
                    if (_4368 == 1)
                    {
                        _4267 = float3(0.25f, 1.0f, 0.300000011920928955078125f);
                    }
                    else
                    {
                        if (_4368 == 2)
                        {
                            _4267 = float3(0.300000011920928955078125f, 0.449999988079071044921875f, 1.0f);
                        }
                        else
                        {
                            _4267 = 0.5f.xxx;
                        }
                    }
                }
                _4266 = float4(_4267 * ((dot(albedo, float3(0.2989999949932098388671875f, 0.58700001239776611328125f, 0.114000000059604644775390625f)) * 0.5f) + 0.5f), 1.0f);
                break;
            } while(false);
            entryPointParam_mesh3dFragment = _4266;
            break;
        }
        float3 toEye = draw_environment.data[2].xyz - input_worldPosition;
        float3 eye = toEye * rsqrt(max(dot(toEye, toEye), 9.9999999747524270787835121154785e-07f));
        float3 _4455 = normal * normal;
        float3 _4452;
        if (normal.x >= 0.0f)
        {
            _4452 = draw_diffuseProbe.data[0].xyz;
        }
        else
        {
            _4452 = draw_diffuseProbe.data[1].xyz;
        }
        float3 _4462 = _4452;
        if (normal.y >= 0.0f)
        {
            _4452 = draw_diffuseProbe.data[2].xyz;
        }
        else
        {
            _4452 = draw_diffuseProbe.data[3].xyz;
        }
        float3 _4470 = _4452;
        if (normal.z >= 0.0f)
        {
            _4452 = draw_diffuseProbe.data[4].xyz;
        }
        else
        {
            _4452 = draw_diffuseProbe.data[5].xyz;
        }
        float3 probe;
        float3 light;
        if (draw_lightmap.x != 0.0f)
        {
            float2 _7583 = input_texcoord;
            float2 _7584 = input_texcoord1;
            float2 _7585 = input_texcoord2;
            float2 _7586 = input_texcoord3;
            float _5556 = abs(draw_lightmap.x) - 1.0f;
            float2 _5558;
            do
            {
                if (_5556 > 2.5f)
                {
                    _5558 = _7586;
                    break;
                }
                if (_5556 > 1.5f)
                {
                    _5558 = _7585;
                    break;
                }
                if (_5556 > 0.5f)
                {
                    _5558 = _7584;
                    break;
                }
                _5558 = _7583;
                break;
            } while(false);
            float2 _5542 = (_5558 * draw_lightmapRect.xy) + draw_lightmapRect.zw;
            float2 _5581;
            if (draw_lightmap.x < 0.0f)
            {
                _5581 = float2(_5542.x, 1.0f - _5542.y);
            }
            else
            {
                _5581 = _5542;
            }
            probe = 0.0f.xxx;
            light = lightmapImage.Sample(_lightmapImage_sampler, _5581).xyz * draw_lightmap.y;
        }
        else
        {
            if (draw_probeBoundsMin.w > 0.5f)
            {
                int _4512 = max(int(draw_probeGrid.x + 0.5f), 1);
                int _4516 = max(int(draw_probeGrid.y + 0.5f), 1);
                int _4525 = max(int(draw_probeBoundsMax.w + 0.5f), 1) - 1;
                int _4527 = _4512 - 1;
                int _4529 = _4516 - 1;
                float3 _4532 = clamp((input_worldPosition - draw_probeBoundsMin.xyz) / max(draw_probeBoundsMax.xyz - draw_probeBoundsMin.xyz, 9.9999997473787516355514526367188e-06f.xxx), 0.0f.xxx, 1.0f.xxx) * float3(float(_4525), float(_4527), float(_4529));
                int _4536 = clamp(int(floor(_4532.x)), 0, _4525);
                int _4540 = clamp(int(floor(_4532.y)), 0, _4527);
                int _4544 = clamp(int(floor(_4532.z)), 0, _4529);
                int _4546 = min((_4536 + 1), _4525);
                int _4548 = min((_4540 + 1), _4527);
                int _4550 = min((_4544 + 1), _4529);
                float3 _4555 = _4532 - float3(float(_4536), float(_4540), float(_4544));
                int _4581 = (_4544 * _4512) + _4540;
                int _4577;
                if (draw_probeGrid.z > 0.5f)
                {
                    _4577 = ((_4512 * _4516) - 1) - _4581;
                }
                else
                {
                    _4577 = _4581;
                }
                int _4589 = _4536 * 7;
                float4 _4594 = probeVolumeImage.Load(int3(int2(_4589, _4577), 0));
                float4 _4601 = probeVolumeImage.Load(int3(int2(_4589 + 1, _4577), 0));
                float4 _4608 = probeVolumeImage.Load(int3(int2(_4589 + 2, _4577), 0));
                float4 _4615 = probeVolumeImage.Load(int3(int2(_4589 + 3, _4577), 0));
                float4 _4622 = probeVolumeImage.Load(int3(int2(_4589 + 4, _4577), 0));
                float4 _4629 = probeVolumeImage.Load(int3(int2(_4589 + 5, _4577), 0));
                float _4665 = 1.09254801273345947265625f * normal.x;
                float3 _4695 = max(((((((((_4594.xyz * 0.2820949852466583251953125f) + (float3(_4594.w, _4601.xy) * (0.48860299587249755859375f * normal.y))) + (float3(_4601.zw, _4608.x) * (0.48860299587249755859375f * normal.z))) + (_4608.yzw * (0.48860299587249755859375f * normal.x))) + (_4615.xyz * (_4665 * normal.y))) + (float3(_4615.w, _4622.xy) * ((1.09254801273345947265625f * normal.y) * normal.z))) + (float3(_4622.zw, _4629.x) * (0.3153919875621795654296875f * (((3.0f * normal.z) * normal.z) - 1.0f)))) + (_4629.yzw * (_4665 * normal.z))) + (probeVolumeImage.Load(int3(int2(_4589 + 6, _4577), 0)).xyz * (0.546274006366729736328125f * ((normal.x * normal.x) - (normal.y * normal.y)))), 0.0f.xxx);
                int _4700 = (_4544 * _4512) + _4540;
                int _4696;
                if (draw_probeGrid.z > 0.5f)
                {
                    _4696 = ((_4512 * _4516) - 1) - _4700;
                }
                else
                {
                    _4696 = _4700;
                }
                int _4708 = _4546 * 7;
                float4 _4713 = probeVolumeImage.Load(int3(int2(_4708, _4696), 0));
                float4 _4720 = probeVolumeImage.Load(int3(int2(_4708 + 1, _4696), 0));
                float4 _4727 = probeVolumeImage.Load(int3(int2(_4708 + 2, _4696), 0));
                float4 _4734 = probeVolumeImage.Load(int3(int2(_4708 + 3, _4696), 0));
                float4 _4741 = probeVolumeImage.Load(int3(int2(_4708 + 4, _4696), 0));
                float4 _4748 = probeVolumeImage.Load(int3(int2(_4708 + 5, _4696), 0));
                float _4784 = 1.09254801273345947265625f * normal.x;
                float3 _4814 = max(((((((((_4713.xyz * 0.2820949852466583251953125f) + (float3(_4713.w, _4720.xy) * (0.48860299587249755859375f * normal.y))) + (float3(_4720.zw, _4727.x) * (0.48860299587249755859375f * normal.z))) + (_4727.yzw * (0.48860299587249755859375f * normal.x))) + (_4734.xyz * (_4784 * normal.y))) + (float3(_4734.w, _4741.xy) * ((1.09254801273345947265625f * normal.y) * normal.z))) + (float3(_4741.zw, _4748.x) * (0.3153919875621795654296875f * (((3.0f * normal.z) * normal.z) - 1.0f)))) + (_4748.yzw * (_4784 * normal.z))) + (probeVolumeImage.Load(int3(int2(_4708 + 6, _4696), 0)).xyz * (0.546274006366729736328125f * ((normal.x * normal.x) - (normal.y * normal.y)))), 0.0f.xxx);
                int _4819 = (_4544 * _4512) + _4548;
                int _4815;
                if (draw_probeGrid.z > 0.5f)
                {
                    _4815 = ((_4512 * _4516) - 1) - _4819;
                }
                else
                {
                    _4815 = _4819;
                }
                int _4827 = _4536 * 7;
                float4 _4832 = probeVolumeImage.Load(int3(int2(_4827, _4815), 0));
                float4 _4839 = probeVolumeImage.Load(int3(int2(_4827 + 1, _4815), 0));
                float4 _4846 = probeVolumeImage.Load(int3(int2(_4827 + 2, _4815), 0));
                float4 _4853 = probeVolumeImage.Load(int3(int2(_4827 + 3, _4815), 0));
                float4 _4860 = probeVolumeImage.Load(int3(int2(_4827 + 4, _4815), 0));
                float4 _4867 = probeVolumeImage.Load(int3(int2(_4827 + 5, _4815), 0));
                float _4903 = 1.09254801273345947265625f * normal.x;
                float3 _4933 = max(((((((((_4832.xyz * 0.2820949852466583251953125f) + (float3(_4832.w, _4839.xy) * (0.48860299587249755859375f * normal.y))) + (float3(_4839.zw, _4846.x) * (0.48860299587249755859375f * normal.z))) + (_4846.yzw * (0.48860299587249755859375f * normal.x))) + (_4853.xyz * (_4903 * normal.y))) + (float3(_4853.w, _4860.xy) * ((1.09254801273345947265625f * normal.y) * normal.z))) + (float3(_4860.zw, _4867.x) * (0.3153919875621795654296875f * (((3.0f * normal.z) * normal.z) - 1.0f)))) + (_4867.yzw * (_4903 * normal.z))) + (probeVolumeImage.Load(int3(int2(_4827 + 6, _4815), 0)).xyz * (0.546274006366729736328125f * ((normal.x * normal.x) - (normal.y * normal.y)))), 0.0f.xxx);
                int _4938 = (_4544 * _4512) + _4548;
                int _4934;
                if (draw_probeGrid.z > 0.5f)
                {
                    _4934 = ((_4512 * _4516) - 1) - _4938;
                }
                else
                {
                    _4934 = _4938;
                }
                int _4946 = _4546 * 7;
                float4 _4951 = probeVolumeImage.Load(int3(int2(_4946, _4934), 0));
                float4 _4958 = probeVolumeImage.Load(int3(int2(_4946 + 1, _4934), 0));
                float4 _4965 = probeVolumeImage.Load(int3(int2(_4946 + 2, _4934), 0));
                float4 _4972 = probeVolumeImage.Load(int3(int2(_4946 + 3, _4934), 0));
                float4 _4979 = probeVolumeImage.Load(int3(int2(_4946 + 4, _4934), 0));
                float4 _4986 = probeVolumeImage.Load(int3(int2(_4946 + 5, _4934), 0));
                float _5022 = 1.09254801273345947265625f * normal.x;
                float3 _5052 = max(((((((((_4951.xyz * 0.2820949852466583251953125f) + (float3(_4951.w, _4958.xy) * (0.48860299587249755859375f * normal.y))) + (float3(_4958.zw, _4965.x) * (0.48860299587249755859375f * normal.z))) + (_4965.yzw * (0.48860299587249755859375f * normal.x))) + (_4972.xyz * (_5022 * normal.y))) + (float3(_4972.w, _4979.xy) * ((1.09254801273345947265625f * normal.y) * normal.z))) + (float3(_4979.zw, _4986.x) * (0.3153919875621795654296875f * (((3.0f * normal.z) * normal.z) - 1.0f)))) + (_4986.yzw * (_5022 * normal.z))) + (probeVolumeImage.Load(int3(int2(_4946 + 6, _4934), 0)).xyz * (0.546274006366729736328125f * ((normal.x * normal.x) - (normal.y * normal.y)))), 0.0f.xxx);
                int _5057 = (_4550 * _4512) + _4540;
                int _5053;
                if (draw_probeGrid.z > 0.5f)
                {
                    _5053 = ((_4512 * _4516) - 1) - _5057;
                }
                else
                {
                    _5053 = _5057;
                }
                int _5065 = _4536 * 7;
                float4 _5070 = probeVolumeImage.Load(int3(int2(_5065, _5053), 0));
                float4 _5077 = probeVolumeImage.Load(int3(int2(_5065 + 1, _5053), 0));
                float4 _5084 = probeVolumeImage.Load(int3(int2(_5065 + 2, _5053), 0));
                float4 _5091 = probeVolumeImage.Load(int3(int2(_5065 + 3, _5053), 0));
                float4 _5098 = probeVolumeImage.Load(int3(int2(_5065 + 4, _5053), 0));
                float4 _5105 = probeVolumeImage.Load(int3(int2(_5065 + 5, _5053), 0));
                float _5141 = 1.09254801273345947265625f * normal.x;
                float3 _5171 = max(((((((((_5070.xyz * 0.2820949852466583251953125f) + (float3(_5070.w, _5077.xy) * (0.48860299587249755859375f * normal.y))) + (float3(_5077.zw, _5084.x) * (0.48860299587249755859375f * normal.z))) + (_5084.yzw * (0.48860299587249755859375f * normal.x))) + (_5091.xyz * (_5141 * normal.y))) + (float3(_5091.w, _5098.xy) * ((1.09254801273345947265625f * normal.y) * normal.z))) + (float3(_5098.zw, _5105.x) * (0.3153919875621795654296875f * (((3.0f * normal.z) * normal.z) - 1.0f)))) + (_5105.yzw * (_5141 * normal.z))) + (probeVolumeImage.Load(int3(int2(_5065 + 6, _5053), 0)).xyz * (0.546274006366729736328125f * ((normal.x * normal.x) - (normal.y * normal.y)))), 0.0f.xxx);
                int _5176 = (_4550 * _4512) + _4540;
                int _5172;
                if (draw_probeGrid.z > 0.5f)
                {
                    _5172 = ((_4512 * _4516) - 1) - _5176;
                }
                else
                {
                    _5172 = _5176;
                }
                int _5184 = _4546 * 7;
                float4 _5189 = probeVolumeImage.Load(int3(int2(_5184, _5172), 0));
                float4 _5196 = probeVolumeImage.Load(int3(int2(_5184 + 1, _5172), 0));
                float4 _5203 = probeVolumeImage.Load(int3(int2(_5184 + 2, _5172), 0));
                float4 _5210 = probeVolumeImage.Load(int3(int2(_5184 + 3, _5172), 0));
                float4 _5217 = probeVolumeImage.Load(int3(int2(_5184 + 4, _5172), 0));
                float4 _5224 = probeVolumeImage.Load(int3(int2(_5184 + 5, _5172), 0));
                float _5260 = 1.09254801273345947265625f * normal.x;
                float3 _5290 = max(((((((((_5189.xyz * 0.2820949852466583251953125f) + (float3(_5189.w, _5196.xy) * (0.48860299587249755859375f * normal.y))) + (float3(_5196.zw, _5203.x) * (0.48860299587249755859375f * normal.z))) + (_5203.yzw * (0.48860299587249755859375f * normal.x))) + (_5210.xyz * (_5260 * normal.y))) + (float3(_5210.w, _5217.xy) * ((1.09254801273345947265625f * normal.y) * normal.z))) + (float3(_5217.zw, _5224.x) * (0.3153919875621795654296875f * (((3.0f * normal.z) * normal.z) - 1.0f)))) + (_5224.yzw * (_5260 * normal.z))) + (probeVolumeImage.Load(int3(int2(_5184 + 6, _5172), 0)).xyz * (0.546274006366729736328125f * ((normal.x * normal.x) - (normal.y * normal.y)))), 0.0f.xxx);
                int _5295 = (_4550 * _4512) + _4548;
                int _5291;
                if (draw_probeGrid.z > 0.5f)
                {
                    _5291 = ((_4512 * _4516) - 1) - _5295;
                }
                else
                {
                    _5291 = _5295;
                }
                int _5303 = _4536 * 7;
                float4 _5308 = probeVolumeImage.Load(int3(int2(_5303, _5291), 0));
                float4 _5315 = probeVolumeImage.Load(int3(int2(_5303 + 1, _5291), 0));
                float4 _5322 = probeVolumeImage.Load(int3(int2(_5303 + 2, _5291), 0));
                float4 _5329 = probeVolumeImage.Load(int3(int2(_5303 + 3, _5291), 0));
                float4 _5336 = probeVolumeImage.Load(int3(int2(_5303 + 4, _5291), 0));
                float4 _5343 = probeVolumeImage.Load(int3(int2(_5303 + 5, _5291), 0));
                float _5379 = 1.09254801273345947265625f * normal.x;
                float3 _5409 = max(((((((((_5308.xyz * 0.2820949852466583251953125f) + (float3(_5308.w, _5315.xy) * (0.48860299587249755859375f * normal.y))) + (float3(_5315.zw, _5322.x) * (0.48860299587249755859375f * normal.z))) + (_5322.yzw * (0.48860299587249755859375f * normal.x))) + (_5329.xyz * (_5379 * normal.y))) + (float3(_5329.w, _5336.xy) * ((1.09254801273345947265625f * normal.y) * normal.z))) + (float3(_5336.zw, _5343.x) * (0.3153919875621795654296875f * (((3.0f * normal.z) * normal.z) - 1.0f)))) + (_5343.yzw * (_5379 * normal.z))) + (probeVolumeImage.Load(int3(int2(_5303 + 6, _5291), 0)).xyz * (0.546274006366729736328125f * ((normal.x * normal.x) - (normal.y * normal.y)))), 0.0f.xxx);
                int _5414 = (_4550 * _4512) + _4548;
                int _5410;
                if (draw_probeGrid.z > 0.5f)
                {
                    _5410 = ((_4512 * _4516) - 1) - _5414;
                }
                else
                {
                    _5410 = _5414;
                }
                int _5422 = _4546 * 7;
                float4 _5427 = probeVolumeImage.Load(int3(int2(_5422, _5410), 0));
                float4 _5434 = probeVolumeImage.Load(int3(int2(_5422 + 1, _5410), 0));
                float4 _5441 = probeVolumeImage.Load(int3(int2(_5422 + 2, _5410), 0));
                float4 _5448 = probeVolumeImage.Load(int3(int2(_5422 + 3, _5410), 0));
                float4 _5455 = probeVolumeImage.Load(int3(int2(_5422 + 4, _5410), 0));
                float4 _5462 = probeVolumeImage.Load(int3(int2(_5422 + 5, _5410), 0));
                float _5498 = 1.09254801273345947265625f * normal.x;
                float3 _5528 = max(((((((((_5427.xyz * 0.2820949852466583251953125f) + (float3(_5427.w, _5434.xy) * (0.48860299587249755859375f * normal.y))) + (float3(_5434.zw, _5441.x) * (0.48860299587249755859375f * normal.z))) + (_5441.yzw * (0.48860299587249755859375f * normal.x))) + (_5448.xyz * (_5498 * normal.y))) + (float3(_5448.w, _5455.xy) * ((1.09254801273345947265625f * normal.y) * normal.z))) + (float3(_5455.zw, _5462.x) * (0.3153919875621795654296875f * (((3.0f * normal.z) * normal.z) - 1.0f)))) + (_5462.yzw * (_5498 * normal.z))) + (probeVolumeImage.Load(int3(int2(_5422 + 6, _5410), 0)).xyz * (0.546274006366729736328125f * ((normal.x * normal.x) - (normal.y * normal.y)))), 0.0f.xxx);
                float3 _4565 = _4555.x.xxx;
                float3 _4571 = _4555.y.xxx;
                probe = lerp(lerp(lerp(_4695, _4814, _4565), lerp(_4933, _5052, _4565), _4571), lerp(lerp(_5171, _5290, _4565), lerp(_5409, _5528, _4565), _4571), _4555.z.xxx);
            }
            else
            {
                probe = ((_4462 * _4455.x) + (_4470 * _4455.y)) + (_4452 * _4455.z);
            }
            light = draw_environment.data[0].xyz;
        }
        float3 reflected_2 = (((light + probe) * albedo) * (1.0f - metallic)) * ambientOcclusion;
        if (draw_physical.x > 0.0f)
        {
            directionalShadow = draw_environment.data[21].z > 0.0f;
        }
        else
        {
            directionalShadow = false;
        }
        float3 reflected;
        if (directionalShadow)
        {
            float3 _5593;
            if (dot(eye, eye) > 0.0f)
            {
                _5593 = normalize(reflect(-eye, normal));
            }
            else
            {
                _5593 = normal;
            }
            float3 _5594;
            if (abs(_5593.y) < 0.89999997615814208984375f)
            {
                _5594 = float3(0.0f, 1.0f, 0.0f);
            }
            else
            {
                _5594 = float3(1.0f, 0.0f, 0.0f);
            }
            float3 _5615 = normalize(cross(_5594, _5593));
            float _5618 = roughness * roughness;
            float _5690 = acos(clamp(_5593.y, -1.0f, 1.0f)) * 0.3183098733425140380859375f;
            float3 _5625 = _5615 * _5618;
            float3 _5628 = normalize(_5593 + _5625);
            float _5704 = acos(clamp(_5628.y, -1.0f, 1.0f)) * 0.3183098733425140380859375f;
            float3 _5636 = normalize(_5593 - _5625);
            float _5718 = acos(clamp(_5636.y, -1.0f, 1.0f)) * 0.3183098733425140380859375f;
            float3 _5643 = cross(_5593, _5615) * _5618;
            float3 _5646 = normalize(_5593 + _5643);
            float _5732 = acos(clamp(_5646.y, -1.0f, 1.0f)) * 0.3183098733425140380859375f;
            float3 _5655 = normalize(_5593 - _5643);
            float _5746 = acos(clamp(_5655.y, -1.0f, 1.0f)) * 0.3183098733425140380859375f;
            float3 _5663 = lerp(0.039999999105930328369140625f.xxx, albedo, metallic.xxx);
            float3 _5678 = lerp(specularImage.Sample(_specularImage_sampler, float2(frac(atan2(_5593.z, _5593.x) * 0.15915493667125701904296875f), lerp(_5690, 1.0f - _5690, draw_environment.data[21].w))).xyz, (((specularImage.Sample(_specularImage_sampler, float2(frac(atan2(_5628.z, _5628.x) * 0.15915493667125701904296875f), lerp(_5704, 1.0f - _5704, draw_environment.data[21].w))).xyz + specularImage.Sample(_specularImage_sampler, float2(frac(atan2(_5636.z, _5636.x) * 0.15915493667125701904296875f), lerp(_5718, 1.0f - _5718, draw_environment.data[21].w))).xyz) + specularImage.Sample(_specularImage_sampler, float2(frac(atan2(_5646.z, _5646.x) * 0.15915493667125701904296875f), lerp(_5732, 1.0f - _5732, draw_environment.data[21].w))).xyz) + specularImage.Sample(_specularImage_sampler, float2(frac(atan2(_5655.z, _5655.x) * 0.15915493667125701904296875f), lerp(_5746, 1.0f - _5746, draw_environment.data[21].w))).xyz) * 0.25f, (_5618 * 0.800000011920928955078125f).xxx) * (_5663 + ((max((1.0f - roughness).xxx, _5663) - _5663) * pow(1.0f - max(dot(normal, eye), 0.0f), 5.0f)));
            reflected = reflected_2 + ((_5678 * draw_environment.data[21].z) * ambientOcclusion);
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
            float3 _2094 = input_worldPosition - float4(draw_shadowView[0].w, draw_shadowView[1].w, draw_shadowView[2].w, _7672).xyz;
            uint _6326_dummy_parameter;
            uint2 _6326 = spvTextureSize(shadowImage, uint(0), _6326_dummy_parameter);
            float3 _6335;
            do
            {
                float3 _6343 = abs(_2094);
                float _6344 = _6343.x;
                float _6345 = _6343.y;
                bool _6336;
                if (_6344 >= _6345)
                {
                    _6336 = _6344 >= _6343.z;
                }
                else
                {
                    _6336 = false;
                }
                int _6337;
                float _6338;
                float3 _6339;
                if (_6336)
                {
                    bool _6390 = _2094.x >= 0.0f;
                    if (_6390)
                    {
                        _6337 = 0;
                    }
                    else
                    {
                        _6337 = 1;
                    }
                    if (_6390)
                    {
                        _6338 = _2094.z;
                    }
                    else
                    {
                        _6338 = -_2094.z;
                    }
                    _6339 = float3(_6338, _2094.y, _6344);
                }
                else
                {
                    float _6354 = _6343.z;
                    if (_6345 >= _6354)
                    {
                        bool _6373 = _2094.y >= 0.0f;
                        if (_6373)
                        {
                            _6337 = 2;
                        }
                        else
                        {
                            _6337 = 3;
                        }
                        if (_6373)
                        {
                            _6338 = -_2094.z;
                        }
                        else
                        {
                            _6338 = _2094.z;
                        }
                        _6339 = float3(-_2094.x, _6338, _6345);
                    }
                    else
                    {
                        bool _6358 = _2094.z >= 0.0f;
                        if (_6358)
                        {
                            _6337 = 4;
                        }
                        else
                        {
                            _6337 = 5;
                        }
                        if (_6358)
                        {
                            _6338 = -_2094.x;
                        }
                        else
                        {
                            _6338 = _2094.x;
                        }
                        _6339 = float3(_6338, _2094.y, _6354);
                    }
                }
                float4 _6464 = float4(_7672, _7672, _7672, draw_shadowView[3].x);
                float _6405 = _6464.w;
                float4 _6483 = float4(_7672, _7672, _7672, draw_shadowView[3].y);
                float _6407 = _6483.w;
                if (_6339.z < _6405)
                {
                    _6336 = true;
                }
                else
                {
                    _6336 = _6339.z > _6407;
                }
                if (_6336)
                {
                    _6335 = float3(0.0f, 0.0f, -1.0f);
                    break;
                }
                float2 _6418 = float2(1.5f, 1.0f) / float2(float(_6326.x), float(_6326.y));
                _6335 = float3((clamp(((_6339.xy * float2(0.5f, -0.5f)) / _6339.z.xx) + 0.5f.xx, _6418, 1.0f.xx - _6418) + float2(float(_6337 - 3 * (_6337 / 3)), float(_6337 / 3))) * float2(0.3333333432674407958984375f, 0.5f), (_6407 / (_6407 - _6405)) * (1.0f - (_6405 / _6339.z)));
                break;
            } while(false);
            float2 _43;
            if (draw_options.z > 0.0f)
            {
                _43 = float2(_6335.x, 1.0f - _6335.y);
            }
            else
            {
                _43 = _6335.xy;
            }
            if ((_6335.z - draw_shadow.x) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _43, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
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
                float4x4 _5830 = transpose(float4x4(draw_cascadeShadow.data[0], draw_cascadeShadow.data[1], draw_cascadeShadow.data[2], draw_cascadeShadow.data[3]));
                float4x4 _5834 = transpose(float4x4(draw_cascadeShadow.data[4], draw_cascadeShadow.data[5], draw_cascadeShadow.data[6], draw_cascadeShadow.data[7]));
                float4x4 _5838 = transpose(float4x4(draw_cascadeShadow.data[8], draw_cascadeShadow.data[9], draw_cascadeShadow.data[10], draw_cascadeShadow.data[11]));
                uint _5845_dummy_parameter;
                uint2 _5845 = spvTextureSize(shadowImage, uint(0), _5845_dummy_parameter);
                float2 _5852 = float2(float(_5845.x), float(_5845.y));
                float _5854;
                do
                {
                    int _5868 = int(draw_cascadeShadow.data[13].x);
                    if (_5868 < 2)
                    {
                        _5854 = 1.0f;
                        break;
                    }
                    int _5855 = 0;
                    int _5856;
                    float4x4 _5857;
                    bool _5858;
                    float _5859;
                    bool _5860;
                    bool _5861;
                    bool _5862;
                    for (;;)
                    {
                        if (!(_5855 < 3))
                        {
                            _5856 = -1;
                            _5859 = 0.0f;
                            break;
                        }
                        if (_5855 >= _5868)
                        {
                            _5856 = -1;
                            _5859 = 0.0f;
                            break;
                        }
                        if (_5855 == 0)
                        {
                            _5857 = _5830;
                        }
                        else
                        {
                            if (_5855 == 1)
                            {
                                _5857 = _5834;
                            }
                            else
                            {
                                _5857 = _5838;
                            }
                        }
                        float4 _5896 = mul(_5857, float4(input_worldPosition, 1.0f));
                        float _5898 = _5896.w;
                        float3 _5900 = _5896.xyz / _5898.xxx;
                        if (_5898 > 0.0f)
                        {
                            _5858 = abs(_5900.x) <= 1.0f;
                        }
                        else
                        {
                            _5858 = false;
                        }
                        if (_5858)
                        {
                            _5860 = abs(_5900.y) <= 1.0f;
                        }
                        else
                        {
                            _5860 = false;
                        }
                        if (_5860)
                        {
                            _5861 = _5900.z >= 0.0f;
                        }
                        else
                        {
                            _5861 = false;
                        }
                        if (_5861)
                        {
                            _5862 = _5900.z <= 1.0f;
                        }
                        else
                        {
                            _5862 = false;
                        }
                        if (_5862)
                        {
                            _5856 = _5855;
                            _5859 = max(abs(_5900.x), abs(_5900.y));
                            break;
                        }
                        _5855++;
                        continue;
                    }
                    if (_5856 < 0)
                    {
                        _5854 = 1.0f;
                        break;
                    }
                    float _5948 = draw_cascadeShadow.data[14].z / float(_5868);
                    bool _5950 = draw_cascadeShadow.data[13].w > 0.5f;
                    if (_5856 == 0)
                    {
                        _5857 = _5830;
                    }
                    else
                    {
                        if (_5856 == 1)
                        {
                            _5857 = _5834;
                        }
                        else
                        {
                            _5857 = _5838;
                        }
                    }
                    float4 _5968 = float4(draw_cascadeShadow.data[14].x + (float(_5856) * _5948), draw_cascadeShadow.data[14].y, _5948, draw_cascadeShadow.data[14].w);
                    float _6006;
                    do
                    {
                        float4 _6019 = mul(_5857, float4(input_worldPosition, 1.0f));
                        float _6021 = _6019.w;
                        float3 _6007 = _6019.xyz / _6021.xxx;
                        bool _6008;
                        if (_6021 <= 0.0f)
                        {
                            _6008 = true;
                        }
                        else
                        {
                            _6008 = abs(_6007.x) > 1.0f;
                        }
                        if (_6008)
                        {
                            _6008 = true;
                        }
                        else
                        {
                            _6008 = abs(_6007.y) > 1.0f;
                        }
                        if (_6008)
                        {
                            _6008 = true;
                        }
                        else
                        {
                            _6008 = _6007.z < 0.0f;
                        }
                        if (_6008)
                        {
                            _6008 = true;
                        }
                        else
                        {
                            _6008 = _6007.z > 1.0f;
                        }
                        if (_6008)
                        {
                            _6006 = 1.0f;
                            break;
                        }
                        float3 _6057 = _6007;
                        float2 _6061 = (_6057.xy * float2(0.5f, -0.5f)) + 0.5f.xx;
                        float3 _7615 = _6057;
                        _7615.x = _6061.x;
                        _7615.y = _6061.y;
                        _6007 = _7615;
                        float2 _6067 = _5968.zw * _5852;
                        int _6009;
                        if (_5950)
                        {
                            _6009 = 1;
                        }
                        else
                        {
                            _6009 = 0;
                        }
                        int _6072 = -_6009;
                        int _6010 = _6072;
                        float _6011 = 0.0f;
                        float _6014;
                        for (;;)
                        {
                            if (!(_6010 <= _6009))
                            {
                                break;
                            }
                            int _6012 = _6072;
                            for (;;)
                            {
                                if (!(_6012 <= _6009))
                                {
                                    break;
                                }
                                float2 _6105 = _5968.xy + (clamp((_6007.xy * _6067) + float2(float(_6012), float(_6010)), 0.5f.xx, _6067 - 0.5f.xx) / _5852);
                                float _6107 = _6105.y;
                                _6105.y = lerp(_6107, 1.0f - _6107, draw_options.z);
                                if ((_6007.z - draw_cascadeShadow.data[13].y) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _6105, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                                {
                                    _6014 = 1.0f;
                                }
                                else
                                {
                                    _6014 = 0.0f;
                                }
                                _6012++;
                                _6011 += _6014;
                                continue;
                            }
                            _6010++;
                            continue;
                        }
                        float _6138 = _6011;
                        if (_6009 == 1)
                        {
                            _6011 = 9.0f;
                        }
                        else
                        {
                            _6011 = 1.0f;
                        }
                        _6006 = 1.0f - ((draw_cascadeShadow.data[13].z * _6138) / _6011);
                        break;
                    } while(false);
                    if (draw_cascadeShadow.data[12].w > 0.0f)
                    {
                        _5858 = (_5856 + 1) < _5868;
                    }
                    else
                    {
                        _5858 = false;
                    }
                    if (_5858)
                    {
                        float _5985 = smoothstep(1.0f - draw_cascadeShadow.data[12].w, 1.0f, _5859);
                        if (_5985 > 0.0f)
                        {
                            int _5989 = _5856 + 1;
                            float4x4 _5863;
                            if (_5989 == 1)
                            {
                                _5863 = _5834;
                            }
                            else
                            {
                                _5863 = _5838;
                            }
                            float4 _5997 = float4(draw_cascadeShadow.data[14].x + (float(_5989) * _5948), draw_cascadeShadow.data[14].y, _5948, draw_cascadeShadow.data[14].w);
                            float _6154;
                            do
                            {
                                float4 _6167 = mul(_5863, float4(input_worldPosition, 1.0f));
                                float _6169 = _6167.w;
                                float3 _6155 = _6167.xyz / _6169.xxx;
                                bool _6156;
                                if (_6169 <= 0.0f)
                                {
                                    _6156 = true;
                                }
                                else
                                {
                                    _6156 = abs(_6155.x) > 1.0f;
                                }
                                if (_6156)
                                {
                                    _6156 = true;
                                }
                                else
                                {
                                    _6156 = abs(_6155.y) > 1.0f;
                                }
                                if (_6156)
                                {
                                    _6156 = true;
                                }
                                else
                                {
                                    _6156 = _6155.z < 0.0f;
                                }
                                if (_6156)
                                {
                                    _6156 = true;
                                }
                                else
                                {
                                    _6156 = _6155.z > 1.0f;
                                }
                                if (_6156)
                                {
                                    _6154 = 1.0f;
                                    break;
                                }
                                float3 _6205 = _6155;
                                float2 _6209 = (_6205.xy * float2(0.5f, -0.5f)) + 0.5f.xx;
                                float3 _7621 = _6205;
                                _7621.x = _6209.x;
                                _7621.y = _6209.y;
                                _6155 = _7621;
                                float2 _6215 = _5997.zw * _5852;
                                int _6157;
                                if (_5950)
                                {
                                    _6157 = 1;
                                }
                                else
                                {
                                    _6157 = 0;
                                }
                                int _6220 = -_6157;
                                int _6158 = _6220;
                                float _6159 = 0.0f;
                                float _6162;
                                for (;;)
                                {
                                    if (!(_6158 <= _6157))
                                    {
                                        break;
                                    }
                                    int _6160 = _6220;
                                    for (;;)
                                    {
                                        if (!(_6160 <= _6157))
                                        {
                                            break;
                                        }
                                        float2 _6253 = _5997.xy + (clamp((_6155.xy * _6215) + float2(float(_6160), float(_6158)), 0.5f.xx, _6215 - 0.5f.xx) / _5852);
                                        float _6255 = _6253.y;
                                        _6253.y = lerp(_6255, 1.0f - _6255, draw_options.z);
                                        if ((_6155.z - draw_cascadeShadow.data[13].y) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _6253, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                                        {
                                            _6162 = 1.0f;
                                        }
                                        else
                                        {
                                            _6162 = 0.0f;
                                        }
                                        _6160++;
                                        _6159 += _6162;
                                        continue;
                                    }
                                    _6158++;
                                    continue;
                                }
                                float _6286 = _6159;
                                if (_6157 == 1)
                                {
                                    _6159 = 9.0f;
                                }
                                else
                                {
                                    _6159 = 1.0f;
                                }
                                _6154 = 1.0f - ((draw_cascadeShadow.data[13].z * _6286) / _6159);
                                break;
                            } while(false);
                            _5854 = lerp(_6006, _6154, _5985);
                            break;
                        }
                    }
                    _5854 = _6006;
                    break;
                } while(false);
                blocked = _5854;
            }
            else
            {
                if (directionalShadow)
                {
                    float4 _2833 = mul(draw_shadowView, float4(input_worldPosition, 1.0f));
                    float _2835 = _2833.w;
                    float3 q = _2833.xyz / _2835.xxx;
                    if (_2835 > 0.0f)
                    {
                        float2 _2841 = abs(q.xy);
                        _36 = all(bool2(_2841.x <= 1.0f.xx.x, _2841.y <= 1.0f.xx.y));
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
                        float2 _5755 = (q.xy * float2(0.5f, -0.5f)) + 0.5f.xx;
                        float2 _5750;
                        if (draw_options.z > 0.0f)
                        {
                            _5750 = float2(_5755.x, 1.0f - _5755.y);
                        }
                        else
                        {
                            _5750 = _5755;
                        }
                        uint _5774_dummy_parameter;
                        uint2 _5774 = spvTextureSize(shadowImage, uint(0), _5774_dummy_parameter);
                        float2 _2898 = 1.0f.xx / float2(float(_5774.x), float(_5774.y));
                        if (draw_shadow.w == 3.0f)
                        {
                            radius = 1;
                        }
                        else
                        {
                            radius = 0;
                        }
                        int _2908 = -radius;
                        y = _2908;
                        blocked = 0.0f;
                        for (;;)
                        {
                            if (!(y <= radius))
                            {
                                break;
                            }
                            x = _2908;
                            for (;;)
                            {
                                if (!(x <= radius))
                                {
                                    break;
                                }
                                if ((q.z - draw_shadow.x) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _5750 + (float2(float(x), float(y)) * _2898), 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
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
        float gain;
        float3 toLight;
        bool caster;
        bool _47;
        float occlusion;
        float occlusion_1;
        float _6487;
        float _6537;
        float3 _6538;
        bool _6539;
        int _6540;
        float _6545;
        float3 _6717;
        bool _6718;
        int _6719;
        float _6720;
        float3 _6721;
        float _6938;
        int _6940;
        float4x4 _6941;
        bool _6942;
        float _6943;
        bool _6944;
        bool _6945;
        bool _6946;
        float4x4 _6947;
        float _7090;
        bool _7092;
        int _7093;
        float _7098;
        float _7238;
        bool _7240;
        int _7241;
        float _7246;
        float3 _7386;
        for (;;)
        {
            if (!(radius < int(draw_environment.data[0].w)))
            {
                break;
            }
            int _2991 = 2 * radius;
            int _2992 = 4 + _2991;
            bool _2996 = draw_environment.data[_2992].w > 0.0f;
            if (_2996)
            {
                toLight = draw_environment.data[_2992].xyz - input_worldPosition;
            }
            else
            {
                toLight = draw_environment.data[_2992].xyz;
            }
            float _3007 = max(length(toLight), 9.9999999747524270787835121154785e-07f);
            if (_2996)
            {
                gain = max(1.0f - (_3007 / draw_environment.data[_2992].w), 0.0f);
            }
            else
            {
                gain = 1.0f;
            }
            int _3025 = 5 + _2991;
            if (dot(draw_spotCones.data[radius].xyz, draw_spotCones.data[radius].xyz) > 0.0f)
            {
                _6487 = smoothstep(draw_spotCones.data[radius].w, draw_environment.data[_3025].w, dot(-(toLight / _3007.xxx), draw_spotCones.data[radius].xyz));
            }
            else
            {
                _6487 = 1.0f;
            }
            float gain_1 = gain * _6487;
            if (directionalShadow)
            {
                _36 = draw_environment.data[_2992].w == 0.0f;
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
                    caster = _2996;
                }
                else
                {
                    caster = false;
                }
                if (caster)
                {
                    _47 = length(draw_environment.data[_2992].xyz - float4(draw_shadowView[0].w, draw_shadowView[1].w, draw_shadowView[2].w, _7672).xyz) < 9.9999997473787516355514526367188e-05f;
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
            int _3112 = slot + 5;
            if (draw_boundShadow.data[_3112].z == 4.0f)
            {
                _47 = true;
            }
            else
            {
                _47 = draw_boundShadow.data[_3112].z == 5.0f;
            }
            if (_47)
            {
                float4x4 _6914 = transpose(float4x4(draw_cascadeShadow.data[0], draw_cascadeShadow.data[1], draw_cascadeShadow.data[2], draw_cascadeShadow.data[3]));
                float4x4 _6918 = transpose(float4x4(draw_cascadeShadow.data[4], draw_cascadeShadow.data[5], draw_cascadeShadow.data[6], draw_cascadeShadow.data[7]));
                float4x4 _6922 = transpose(float4x4(draw_cascadeShadow.data[8], draw_cascadeShadow.data[9], draw_cascadeShadow.data[10], draw_cascadeShadow.data[11]));
                uint _6929_dummy_parameter;
                uint2 _6929 = spvTextureSize(shadowImage, uint(0), _6929_dummy_parameter);
                float2 _6936 = float2(float(_6929.x), float(_6929.y));
                do
                {
                    int _6952 = int(draw_cascadeShadow.data[13].x);
                    if (_6952 < 2)
                    {
                        _6938 = 1.0f;
                        break;
                    }
                    int _6939 = 0;
                    for (;;)
                    {
                        if (!(_6939 < 3))
                        {
                            _6940 = -1;
                            _6943 = 0.0f;
                            break;
                        }
                        if (_6939 >= _6952)
                        {
                            _6940 = -1;
                            _6943 = 0.0f;
                            break;
                        }
                        if (_6939 == 0)
                        {
                            _6941 = _6914;
                        }
                        else
                        {
                            if (_6939 == 1)
                            {
                                _6941 = _6918;
                            }
                            else
                            {
                                _6941 = _6922;
                            }
                        }
                        float4 _6980 = mul(_6941, float4(input_worldPosition, 1.0f));
                        float _6982 = _6980.w;
                        float3 _6984 = _6980.xyz / _6982.xxx;
                        if (_6982 > 0.0f)
                        {
                            _6942 = abs(_6984.x) <= 1.0f;
                        }
                        else
                        {
                            _6942 = false;
                        }
                        if (_6942)
                        {
                            _6944 = abs(_6984.y) <= 1.0f;
                        }
                        else
                        {
                            _6944 = false;
                        }
                        if (_6944)
                        {
                            _6945 = _6984.z >= 0.0f;
                        }
                        else
                        {
                            _6945 = false;
                        }
                        if (_6945)
                        {
                            _6946 = _6984.z <= 1.0f;
                        }
                        else
                        {
                            _6946 = false;
                        }
                        if (_6946)
                        {
                            _6940 = _6939;
                            _6943 = max(abs(_6984.x), abs(_6984.y));
                            break;
                        }
                        _6939++;
                        continue;
                    }
                    if (_6940 < 0)
                    {
                        _6938 = 1.0f;
                        break;
                    }
                    float _7032 = draw_cascadeShadow.data[14].z / float(_6952);
                    bool _7034 = draw_cascadeShadow.data[13].w > 0.5f;
                    if (_6940 == 0)
                    {
                        _6941 = _6914;
                    }
                    else
                    {
                        if (_6940 == 1)
                        {
                            _6941 = _6918;
                        }
                        else
                        {
                            _6941 = _6922;
                        }
                    }
                    float4 _7052 = float4(draw_cascadeShadow.data[14].x + (float(_6940) * _7032), draw_cascadeShadow.data[14].y, _7032, draw_cascadeShadow.data[14].w);
                    do
                    {
                        float4 _7103 = mul(_6941, float4(input_worldPosition, 1.0f));
                        float _7105 = _7103.w;
                        float3 _7091 = _7103.xyz / _7105.xxx;
                        if (_7105 <= 0.0f)
                        {
                            _7092 = true;
                        }
                        else
                        {
                            _7092 = abs(_7091.x) > 1.0f;
                        }
                        if (_7092)
                        {
                            _7092 = true;
                        }
                        else
                        {
                            _7092 = abs(_7091.y) > 1.0f;
                        }
                        if (_7092)
                        {
                            _7092 = true;
                        }
                        else
                        {
                            _7092 = _7091.z < 0.0f;
                        }
                        if (_7092)
                        {
                            _7092 = true;
                        }
                        else
                        {
                            _7092 = _7091.z > 1.0f;
                        }
                        if (_7092)
                        {
                            _7090 = 1.0f;
                            break;
                        }
                        float3 _7141 = _7091;
                        float2 _7145 = (_7141.xy * float2(0.5f, -0.5f)) + 0.5f.xx;
                        float3 _7661 = _7141;
                        _7661.x = _7145.x;
                        _7661.y = _7145.y;
                        _7091 = _7661;
                        float2 _7151 = _7052.zw * _6936;
                        if (_7034)
                        {
                            _7093 = 1;
                        }
                        else
                        {
                            _7093 = 0;
                        }
                        int _7156 = -_7093;
                        int _7094 = _7156;
                        float _7095 = 0.0f;
                        for (;;)
                        {
                            if (!(_7094 <= _7093))
                            {
                                break;
                            }
                            int _7096 = _7156;
                            for (;;)
                            {
                                if (!(_7096 <= _7093))
                                {
                                    break;
                                }
                                float2 _7189 = _7052.xy + (clamp((_7091.xy * _7151) + float2(float(_7096), float(_7094)), 0.5f.xx, _7151 - 0.5f.xx) / _6936);
                                float _7191 = _7189.y;
                                _7189.y = lerp(_7191, 1.0f - _7191, draw_options.z);
                                if ((_7091.z - draw_cascadeShadow.data[13].y) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _7189, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                                {
                                    _7098 = 1.0f;
                                }
                                else
                                {
                                    _7098 = 0.0f;
                                }
                                _7096++;
                                _7095 += _7098;
                                continue;
                            }
                            _7094++;
                            continue;
                        }
                        float _7222 = _7095;
                        if (_7093 == 1)
                        {
                            _7095 = 9.0f;
                        }
                        else
                        {
                            _7095 = 1.0f;
                        }
                        _7090 = 1.0f - ((draw_cascadeShadow.data[13].z * _7222) / _7095);
                        break;
                    } while(false);
                    if (draw_cascadeShadow.data[12].w > 0.0f)
                    {
                        _6942 = (_6940 + 1) < _6952;
                    }
                    else
                    {
                        _6942 = false;
                    }
                    if (_6942)
                    {
                        float _7069 = smoothstep(1.0f - draw_cascadeShadow.data[12].w, 1.0f, _6943);
                        if (_7069 > 0.0f)
                        {
                            int _7073 = _6940 + 1;
                            if (_7073 == 1)
                            {
                                _6947 = _6918;
                            }
                            else
                            {
                                _6947 = _6922;
                            }
                            float4 _7081 = float4(draw_cascadeShadow.data[14].x + (float(_7073) * _7032), draw_cascadeShadow.data[14].y, _7032, draw_cascadeShadow.data[14].w);
                            do
                            {
                                float4 _7251 = mul(_6947, float4(input_worldPosition, 1.0f));
                                float _7253 = _7251.w;
                                float3 _7239 = _7251.xyz / _7253.xxx;
                                if (_7253 <= 0.0f)
                                {
                                    _7240 = true;
                                }
                                else
                                {
                                    _7240 = abs(_7239.x) > 1.0f;
                                }
                                if (_7240)
                                {
                                    _7240 = true;
                                }
                                else
                                {
                                    _7240 = abs(_7239.y) > 1.0f;
                                }
                                if (_7240)
                                {
                                    _7240 = true;
                                }
                                else
                                {
                                    _7240 = _7239.z < 0.0f;
                                }
                                if (_7240)
                                {
                                    _7240 = true;
                                }
                                else
                                {
                                    _7240 = _7239.z > 1.0f;
                                }
                                if (_7240)
                                {
                                    _7238 = 1.0f;
                                    break;
                                }
                                float3 _7289 = _7239;
                                float2 _7293 = (_7289.xy * float2(0.5f, -0.5f)) + 0.5f.xx;
                                float3 _7667 = _7289;
                                _7667.x = _7293.x;
                                _7667.y = _7293.y;
                                _7239 = _7667;
                                float2 _7299 = _7081.zw * _6936;
                                if (_7034)
                                {
                                    _7241 = 1;
                                }
                                else
                                {
                                    _7241 = 0;
                                }
                                int _7304 = -_7241;
                                int _7242 = _7304;
                                float _7243 = 0.0f;
                                for (;;)
                                {
                                    if (!(_7242 <= _7241))
                                    {
                                        break;
                                    }
                                    int _7244 = _7304;
                                    for (;;)
                                    {
                                        if (!(_7244 <= _7241))
                                        {
                                            break;
                                        }
                                        float2 _7337 = _7081.xy + (clamp((_7239.xy * _7299) + float2(float(_7244), float(_7242)), 0.5f.xx, _7299 - 0.5f.xx) / _6936);
                                        float _7339 = _7337.y;
                                        _7337.y = lerp(_7339, 1.0f - _7339, draw_options.z);
                                        if ((_7239.z - draw_cascadeShadow.data[13].y) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _7337, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                                        {
                                            _7246 = 1.0f;
                                        }
                                        else
                                        {
                                            _7246 = 0.0f;
                                        }
                                        _7244++;
                                        _7243 += _7246;
                                        continue;
                                    }
                                    _7242++;
                                    continue;
                                }
                                float _7370 = _7243;
                                if (_7241 == 1)
                                {
                                    _7243 = 9.0f;
                                }
                                else
                                {
                                    _7243 = 1.0f;
                                }
                                _7238 = 1.0f - ((draw_cascadeShadow.data[13].z * _7370) / _7243);
                                break;
                            } while(false);
                            _6938 = lerp(_7090, _7238, _7069);
                            break;
                        }
                    }
                    _6938 = _7090;
                    break;
                } while(false);
                occlusion_1 = occlusion * _6938;
            }
            else
            {
                if (draw_boundShadow.data[_3112].z > 0.0f)
                {
                    float4x4 _6521 = transpose(float4x4(draw_boundShadow.data[slot], draw_boundShadow.data[slot + 1], draw_boundShadow.data[slot + 2], draw_boundShadow.data[slot + 3]));
                    int _3146 = slot + 4;
                    uint _6528_dummy_parameter;
                    uint2 _6528 = spvTextureSize(shadowImage, uint(0), _6528_dummy_parameter);
                    float2 _6535 = float2(float(_6528.x), float(_6528.y));
                    do
                    {
                        float2 _6550 = draw_boundShadow.data[_3146].zw * _6535;
                        if (draw_boundShadow.data[_3112].z == 2.0f)
                        {
                            float3 _6605 = input_worldPosition - float4(_6521[0].w, _6521[1].w, _6521[2].w, _7672).xyz;
                            do
                            {
                                float3 _6725 = abs(_6605);
                                float _6726 = _6725.x;
                                float _6727 = _6725.y;
                                if (_6726 >= _6727)
                                {
                                    _6718 = _6726 >= _6725.z;
                                }
                                else
                                {
                                    _6718 = false;
                                }
                                if (_6718)
                                {
                                    bool _6772 = _6605.x >= 0.0f;
                                    if (_6772)
                                    {
                                        _6719 = 0;
                                    }
                                    else
                                    {
                                        _6719 = 1;
                                    }
                                    if (_6772)
                                    {
                                        _6720 = _6605.z;
                                    }
                                    else
                                    {
                                        _6720 = -_6605.z;
                                    }
                                    _6721 = float3(_6720, _6605.y, _6726);
                                }
                                else
                                {
                                    float _6736 = _6725.z;
                                    if (_6727 >= _6736)
                                    {
                                        bool _6755 = _6605.y >= 0.0f;
                                        if (_6755)
                                        {
                                            _6719 = 2;
                                        }
                                        else
                                        {
                                            _6719 = 3;
                                        }
                                        if (_6755)
                                        {
                                            _6720 = -_6605.z;
                                        }
                                        else
                                        {
                                            _6720 = _6605.z;
                                        }
                                        _6721 = float3(-_6605.x, _6720, _6727);
                                    }
                                    else
                                    {
                                        bool _6740 = _6605.z >= 0.0f;
                                        if (_6740)
                                        {
                                            _6719 = 4;
                                        }
                                        else
                                        {
                                            _6719 = 5;
                                        }
                                        if (_6740)
                                        {
                                            _6720 = -_6605.x;
                                        }
                                        else
                                        {
                                            _6720 = _6605.x;
                                        }
                                        _6721 = float3(_6720, _6605.y, _6736);
                                    }
                                }
                                float4 _6846 = float4(_7672, _7672, _7672, _6521[3].x);
                                float _6787 = _6846.w;
                                float4 _6865 = float4(_7672, _7672, _7672, _6521[3].y);
                                float _6789 = _6865.w;
                                if (_6721.z < _6787)
                                {
                                    _6718 = true;
                                }
                                else
                                {
                                    _6718 = _6721.z > _6789;
                                }
                                if (_6718)
                                {
                                    _6717 = float3(0.0f, 0.0f, -1.0f);
                                    break;
                                }
                                float2 _6800 = float2(1.5f, 1.0f) / _6550;
                                _6717 = float3((clamp(((_6721.xy * float2(0.5f, -0.5f)) / _6721.z.xx) + 0.5f.xx, _6800, 1.0f.xx - _6800) + float2(float(_6719 - 3 * (_6719 / 3)), float(_6719 / 3))) * float2(0.3333333432674407958984375f, 0.5f), (_6789 / (_6789 - _6787)) * (1.0f - (_6787 / _6721.z)));
                                break;
                            } while(false);
                            _6538 = _6717;
                            if (_6717.z < 0.0f)
                            {
                                _6537 = 1.0f;
                                break;
                            }
                        }
                        else
                        {
                            float4 _6555 = mul(_6521, float4(input_worldPosition, 1.0f));
                            float _6557 = _6555.w;
                            _6538 = _6555.xyz / _6557.xxx;
                            if (_6557 <= 0.0f)
                            {
                                _6539 = true;
                            }
                            else
                            {
                                _6539 = abs(_6538.x) > 1.0f;
                            }
                            if (_6539)
                            {
                                _6539 = true;
                            }
                            else
                            {
                                _6539 = abs(_6538.y) > 1.0f;
                            }
                            if (_6539)
                            {
                                _6539 = true;
                            }
                            else
                            {
                                _6539 = _6538.z < 0.0f;
                            }
                            if (_6539)
                            {
                                _6539 = true;
                            }
                            else
                            {
                                _6539 = _6538.z > 1.0f;
                            }
                            if (_6539)
                            {
                                _6537 = 1.0f;
                                break;
                            }
                            float3 _6593 = _6538;
                            float2 _6597 = (_6593.xy * float2(0.5f, -0.5f)) + 0.5f.xx;
                            float3 _7643 = _6593;
                            _7643.x = _6597.x;
                            _7643.y = _6597.y;
                            _6538 = _7643;
                        }
                        if (draw_boundShadow.data[_3112].z == 3.0f)
                        {
                            _6540 = 1;
                        }
                        else
                        {
                            _6540 = 0;
                        }
                        int _6617 = -_6540;
                        int _6541 = _6617;
                        float _6542 = 0.0f;
                        for (;;)
                        {
                            if (!(_6541 <= _6540))
                            {
                                break;
                            }
                            int _6543 = _6617;
                            for (;;)
                            {
                                if (!(_6543 <= _6540))
                                {
                                    break;
                                }
                                float2 _6650 = draw_boundShadow.data[_3146].xy + (clamp((_6538.xy * _6550) + float2(float(_6543), float(_6541)), 0.5f.xx, _6550 - 0.5f.xx) / _6535);
                                float _6652 = _6650.y;
                                _6650.y = lerp(_6652, 1.0f - _6652, draw_options.z);
                                if ((_6538.z - draw_boundShadow.data[_3112].x) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _6650, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                                {
                                    _6545 = 1.0f;
                                }
                                else
                                {
                                    _6545 = 0.0f;
                                }
                                _6543++;
                                _6542 += _6545;
                                continue;
                            }
                            _6541++;
                            continue;
                        }
                        float _6685 = _6542;
                        if (_6540 == 1)
                        {
                            _6542 = 9.0f;
                        }
                        else
                        {
                            _6542 = 1.0f;
                        }
                        _6537 = 1.0f - ((draw_boundShadow.data[_3112].y * _6685) / _6542);
                        break;
                    } while(false);
                    occlusion_1 = occlusion * _6537;
                }
                else
                {
                    occlusion_1 = occlusion;
                }
            }
            float3 radiance = ((draw_environment.data[_3025].xyz * gain_1) * gain_1) * occlusion_1;
            float3 direction = toLight / _3007.xxx;
            if (draw_physical.x > 0.0f)
            {
                do
                {
                    float _7391 = max(dot(normal, direction), 0.0f);
                    if (_7391 <= 0.0f)
                    {
                        _7386 = 0.0f.xxx;
                        break;
                    }
                    float _7396 = max(dot(normal, eye), 0.001000000047497451305389404296875f);
                    float3 _7397 = eye + direction;
                    float3 _7401 = _7397 * rsqrt(max(dot(_7397, _7397), 9.9999999747524270787835121154785e-07f));
                    float _7403 = max(dot(normal, _7401), 0.0f);
                    float _7406 = max(roughness, 0.0900000035762786865234375f);
                    float _7409 = ((_7406 * _7406) * _7406) * _7406;
                    float _7413 = ((_7403 * _7403) * (_7409 - 1.0f)) + 1.0f;
                    float _7418 = 1.0f - _7409;
                    float3 _7432 = lerp(0.039999999105930328369140625f.xxx, albedo, metallic.xxx);
                    float3 _7437 = _7432 + ((1.0f.xxx - _7432) * pow(1.0f - clamp(dot(eye, _7401), 0.0f, 1.0f), 5.0f));
                    _7386 = (((((1.0f.xxx - _7437) * albedo) * (1.0f - metallic)) * 0.3183098733425140380859375f.xxx) + ((_7437 * (_7409 / ((3.1415927410125732421875f * _7413) * _7413))) * (0.5f / max((_7391 * sqrt(((_7396 * _7396) * _7418) + _7409)) + (_7396 * sqrt(((_7391 * _7391) * _7418) + _7409)), 9.9999997473787516355514526367188e-06f)))) * _7391;
                    break;
                } while(false);
                reflected += (radiance * _7386);
            }
            else
            {
                light += (radiance * max(dot(normal, direction), 0.0f));
            }
            radius++;
            continue;
        }
        int _3508 = min(int(draw_clusterParams.x + 0.5f), 248);
        float3 reflected_1;
        if (_3508 > 0)
        {
            uint _7456_dummy_parameter;
            int _3533 = max(int(float2(_7672, float(spvTextureSize(clusterDataImage, uint(0), _7456_dummy_parameter).y)).y + 0.5f), 1);
            y = 0;
            float3 light_1;
            float _7464;
            float3 _7477;
            for (;;)
            {
                bool _238_ladder_break = false;
                do
                {
                    if (!(y < 248))
                    {
                        _238_ladder_break = true;
                        break;
                    }
                    if (y >= _3508)
                    {
                        _238_ladder_break = true;
                        break;
                    }
                    if (draw_clusterParams.y > 0.5f)
                    {
                        x = (_3533 - 1) - y;
                    }
                    else
                    {
                        x = y;
                    }
                    float4 _sampled_4 = clusterDataImage.Load(int3(int2(0, x), 0));
                    float4 _sampled_5 = clusterDataImage.Load(int3(int2(1, x), 0));
                    float4 _sampled_6 = clusterDataImage.Load(int3(int2(2, x), 0));
                    float _3572 = _sampled_4.w;
                    bool _3573 = _3572 > 0.0f;
                    if (_3573)
                    {
                        toLight = _sampled_4.xyz - input_worldPosition;
                    }
                    else
                    {
                        toLight = _sampled_4.xyz;
                    }
                    float _3584 = max(length(toLight), 9.9999999747524270787835121154785e-07f);
                    if (_3573)
                    {
                        directionalShadow = _3584 >= _3572;
                    }
                    else
                    {
                        directionalShadow = false;
                    }
                    if (directionalShadow)
                    {
                        break;
                    }
                    if (_3573)
                    {
                        gain = max(1.0f - (_3584 / _3572), 0.0f);
                    }
                    else
                    {
                        gain = 1.0f;
                    }
                    float3 direction_1 = toLight / _3584.xxx;
                    float3 _3605 = _sampled_6.xyz;
                    if (dot(_3605, _3605) > 0.0f)
                    {
                        _7464 = smoothstep(_sampled_6.w, _sampled_5.w, dot(-direction_1, _3605));
                    }
                    else
                    {
                        _7464 = 1.0f;
                    }
                    float gain_2 = gain * _7464;
                    float3 radiance_1 = (_sampled_5.xyz * gain_2) * gain_2;
                    if (draw_physical.x > 0.0f)
                    {
                        do
                        {
                            float _7482 = max(dot(normal, direction_1), 0.0f);
                            if (_7482 <= 0.0f)
                            {
                                _7477 = 0.0f.xxx;
                                break;
                            }
                            float _7487 = max(dot(normal, eye), 0.001000000047497451305389404296875f);
                            float3 _7488 = eye + direction_1;
                            float3 _7492 = _7488 * rsqrt(max(dot(_7488, _7488), 9.9999999747524270787835121154785e-07f));
                            float _7494 = max(dot(normal, _7492), 0.0f);
                            float _7497 = max(roughness, 0.0900000035762786865234375f);
                            float _7500 = ((_7497 * _7497) * _7497) * _7497;
                            float _7504 = ((_7494 * _7494) * (_7500 - 1.0f)) + 1.0f;
                            float _7509 = 1.0f - _7500;
                            float3 _7523 = lerp(0.039999999105930328369140625f.xxx, albedo, metallic.xxx);
                            float3 _7528 = _7523 + ((1.0f.xxx - _7523) * pow(1.0f - clamp(dot(eye, _7492), 0.0f, 1.0f), 5.0f));
                            _7477 = (((((1.0f.xxx - _7528) * albedo) * (1.0f - metallic)) * 0.3183098733425140380859375f.xxx) + ((_7528 * (_7500 / ((3.1415927410125732421875f * _7504) * _7504))) * (0.5f / max((_7482 * sqrt(((_7487 * _7487) * _7509) + _7500)) + (_7487 * sqrt(((_7482 * _7482) * _7509) + _7500)), 9.9999997473787516355514526367188e-06f)))) * _7482;
                            break;
                        } while(false);
                        reflected_1 = reflected + (radiance_1 * _7477);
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
                if (_238_ladder_break)
                {
                    break;
                }
                y++;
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
        float3 _3701 = fogOffset / max(length(fogOffset), 9.9999999747524270787835121154785e-07f).xxx;
        if (draw_environment.data[3].y > 0.0f)
        {
            radius = 0;
            for (;;)
            {
                bool _275_ladder_break = false;
                do
                {
                    if (!(radius < int(draw_environment.data[0].w)))
                    {
                        reflected_1 = draw_environment.data[1].xyz;
                        _275_ladder_break = true;
                        break;
                    }
                    int _3716 = 2 * radius;
                    int _3717 = 4 + _3716;
                    if (draw_environment.data[_3717].w != 0.0f)
                    {
                        break;
                    }
                    if (length(draw_environment.data[22].xyz) > 0.0f)
                    {
                        reflected_1 = draw_environment.data[22].xyz;
                    }
                    else
                    {
                        reflected_1 = draw_environment.data[_3717].xyz;
                    }
                    float _3755 = draw_environment.data[3].z * draw_environment.data[3].z;
                    reflected_1 = draw_environment.data[1].xyz + (((draw_environment.data[5 + _3716].xyz * draw_environment.data[3].y) * (1.0f - _3755)) / pow(max((1.0f + _3755) - ((2.0f * draw_environment.data[3].z) * dot(_3701, normalize(reflected_1))), 9.9999997473787516355514526367188e-05f), 1.5f).xxx);
                    _275_ladder_break = true;
                    break;
                } while(false);
                if (_275_ladder_break)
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
        float3 _3808 = lerp(lerp(toLight, reflected_1, (1.0f - exp((-fog) * fog)).xxx), draw_environment.data[20].xyz, (1.0f - exp((-localFog) * localFog)).xxx);
        if (draw_material.x == 4.0f)
        {
            entryPointParam_mesh3dFragment = float4(lerp(1.0f.xxx, _3808, alpha.xxx), alpha);
            break;
        }
        entryPointParam_mesh3dFragment = float4(_3808 * alpha, alpha);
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
