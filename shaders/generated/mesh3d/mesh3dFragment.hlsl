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

static float _5695;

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
    float4 draw_uvSets : packoffset(c767);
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
Texture2D<float4> specularImage : register(t7, space0);
SamplerState _specularImage_sampler : register(s7, space0);
Texture2D<float4> shadowImage : register(t1, space0);
SamplerState _shadowImage_sampler : register(s1, space0);

static float4 gl_FragCoord;
static bool gl_FrontFacing;
static float3 input_worldPosition;
static float3 input_worldNormal;
static float2 input_texcoord;
static float4 input_vertexColor;
static float2 input_texcoord1;
static float2 input_texcoord2;
static float2 input_texcoord3;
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
    bool _3600 = false;
    do
    {
        if ((dot(draw_clipPlane.xyz, input_worldPosition) + draw_clipPlane.w) < 0.0f)
        {
            discard;
        }
        float2 _5574 = input_texcoord;
        float2 _5575 = input_texcoord1;
        float2 _5576 = input_texcoord2;
        float2 _5577 = input_texcoord3;
        float2 _3180;
        do
        {
            if (draw_material.w > 2.5f)
            {
                _3180 = _5577;
                break;
            }
            if (draw_material.w > 1.5f)
            {
                _3180 = _5576;
                break;
            }
            if (draw_material.w > 0.5f)
            {
                _3180 = _5575;
                break;
            }
            _3180 = _5574;
            break;
        } while(false);
        float3 _3206 = float3(_3180, 1.0f);
        float _3210 = dot(draw_uvU.xyz, _3206);
        float _3214 = dot(draw_uvV.xyz, _3206);
        float2 _3203;
        if (draw_options.y > 0.0f)
        {
            _3203 = float2(_3210, 1.0f - _3214);
        }
        else
        {
            _3203 = float2(_3210, _3214);
        }
        float4 _sampled = base.Sample(_base_sampler, _3203);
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
            float3 _433 = frac(float3(1.0f, 255.0f, 65025.0f) * clamp(gl_FragCoord.z, 0.0f, 0.999999940395355224609375f));
            float2 _439 = _433.xy - (_433.yz * 0.0039215688593685626983642578125f.xx);
            float3 _5625 = _433;
            _5625.x = _439.x;
            _5625.y = _439.y;
            entryPointParam_mesh3dFragment = float4(_5625, 1.0f);
            break;
        }
        float alpha;
        if (draw_material.x != 2.0f)
        {
            alpha = 1.0f;
        }
        else
        {
            alpha = alpha_1;
        }
        if (draw_material.x == 2.0f)
        {
            directionalShadow = draw_sceneDepthParams.z > 0.0f;
        }
        else
        {
            directionalShadow = false;
        }
        if (directionalShadow)
        {
            uint _3232_dummy_parameter;
            uint2 _3232 = spvTextureSize(sceneDepthImage, uint(0), _3232_dummy_parameter);
            float4 _sampled_1 = sceneDepthImage.Load(int3(int3(clamp(int2(floor(gl_FragCoord.xy)), int2(0, 0), int2(float2(float(_3232.x), float(_3232.y))) - int2(1, 1)), 0).xy, 0));
            float sceneD = _sampled_1.x;
            if (sceneD < 1.0f)
            {
                float2 _521 = ((gl_FragCoord.xy * draw_sceneDepthParams.xy) * 2.0f) - 1.0f.xx;
                _521.y = _521.y * draw_sceneDepthParams.w;
                float4 _535 = mul(draw_inverseViewProjection, float4(_521, sceneD, 1.0f));
                alpha *= smoothstep(0.0f, draw_sceneDepthParams.z, length((_535.xyz / _535.w.xxx) - input_worldPosition));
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
            float4 _5631 = texel;
            _5631.x = normal.x;
            _5631.y = normal.y;
            _5631.z = normal.z;
            texel = _5631;
        }
        float metallic;
        if (dot(input_worldNormal, input_worldNormal) > 0.0f)
        {
            if (gl_FrontFacing)
            {
                metallic = 1.0f;
            }
            else
            {
                metallic = -1.0f;
            }
            normal = normalize(input_worldNormal) * metallic;
        }
        else
        {
            normal = normalize(cross(ddx(input_worldPosition), -ddy(input_worldPosition)));
        }
        float roughness;
        if (draw_mapFlags.x != 0.0f)
        {
            float2 _5582 = input_texcoord;
            float2 _5583 = input_texcoord1;
            float2 _5584 = input_texcoord2;
            float2 _5585 = input_texcoord3;
            float2 _3257;
            do
            {
                if (draw_uvSets.x > 2.5f)
                {
                    _3257 = _5585;
                    break;
                }
                if (draw_uvSets.x > 1.5f)
                {
                    _3257 = _5584;
                    break;
                }
                if (draw_uvSets.x > 0.5f)
                {
                    _3257 = _5583;
                    break;
                }
                _3257 = _5582;
                break;
            } while(false);
            float2 _3280;
            if (draw_mapFlags.x < 0.0f)
            {
                _3280 = float2(_3257.x, 1.0f - _3257.y);
            }
            else
            {
                _3280 = _3257;
            }
            float4 _sampled_2 = metallicRoughnessMap.Sample(_metallicRoughnessMap_sampler, _3280);
            metallic = draw_physical.y * _sampled_2.z;
            roughness = draw_physical.z * _sampled_2.y;
        }
        else
        {
            metallic = draw_physical.y;
            roughness = draw_physical.z;
        }
        if (draw_mapFlags.y != 0.0f)
        {
            float2 _5590 = input_texcoord;
            float2 _5591 = input_texcoord1;
            float2 _5592 = input_texcoord2;
            float2 _5593 = input_texcoord3;
            float2 _3293;
            do
            {
                if (draw_uvSets.y > 2.5f)
                {
                    _3293 = _5593;
                    break;
                }
                if (draw_uvSets.y > 1.5f)
                {
                    _3293 = _5592;
                    break;
                }
                if (draw_uvSets.y > 0.5f)
                {
                    _3293 = _5591;
                    break;
                }
                _3293 = _5590;
                break;
            } while(false);
            float2 _3316;
            if (draw_mapFlags.y < 0.0f)
            {
                _3316 = float2(_3293.x, 1.0f - _3293.y);
            }
            else
            {
                _3316 = _3293;
            }
            float4 _sampled_3 = normalMap.Sample(_normalMap_sampler, _3316);
            float3 _3330 = ddx(input_worldPosition);
            float3 _3337 = ddy(input_worldPosition);
            float3 _3334 = -_3337;
            float2 _3340 = ddx(_3293);
            float2 _3347 = ddy(_3293);
            float2 _3344 = -_3347;
            float3 _3349;
            do
            {
                float _3355 = _3340.x;
                float _3356 = _3344.y;
                float _3358 = _3340.y;
                float _3359 = _3344.x;
                float _3361 = (_3355 * _3356) - (_3358 * _3359);
                if (abs(_3361) < 9.999999717180685365747194737196e-10f)
                {
                    _3349 = normal;
                    break;
                }
                float _3414;
                if (_3361 > 0.0f)
                {
                    _3414 = 1.0f;
                }
                else
                {
                    if (_3361 < 0.0f)
                    {
                        _3414 = -1.0f;
                    }
                    else
                    {
                        _3414 = 0.0f;
                    }
                }
                float3 _3370 = ((_3330 * _3356) - (_3334 * _3358)) * _3414;
                float3 _3373 = _3370 - (normal * dot(normal, _3370));
                float _3374 = dot(_3373, _3373);
                if (_3374 < 9.9999999600419720025001879548654e-13f)
                {
                    _3349 = normal;
                    break;
                }
                float3 _3379 = _3373 * rsqrt(_3374);
                float3 _3380 = cross(normal, _3379);
                float _3350;
                if (dot(_3380, ((_3334 * _3355) - (_3330 * _3359)) * _3414) < 0.0f)
                {
                    _3350 = -1.0f;
                }
                else
                {
                    _3350 = 1.0f;
                }
                float3 _3394 = (_sampled_3.xyz * 2.0f) - 1.0f.xxx;
                float3 _3404 = ((_3379 * (_3394.x * draw_physical.w)) + ((_3380 * _3350) * (_3394.y * draw_physical.w))) + (normal * _3394.z);
                float3 _3351;
                if (dot(_3404, _3404) > 9.9999999600419720025001879548654e-13f)
                {
                    _3351 = normalize(_3404);
                }
                else
                {
                    _3351 = normal;
                }
                _3349 = _3351;
                break;
            } while(false);
            normal = _3349;
        }
        float ambientOcclusion;
        if (draw_mapFlags.z != 0.0f)
        {
            float2 _5598 = input_texcoord;
            float2 _5599 = input_texcoord1;
            float2 _5600 = input_texcoord2;
            float2 _5601 = input_texcoord3;
            float2 _3427;
            do
            {
                if (draw_uvSets.z > 2.5f)
                {
                    _3427 = _5601;
                    break;
                }
                if (draw_uvSets.z > 1.5f)
                {
                    _3427 = _5600;
                    break;
                }
                if (draw_uvSets.z > 0.5f)
                {
                    _3427 = _5599;
                    break;
                }
                _3427 = _5598;
                break;
            } while(false);
            float2 _3450;
            if (draw_mapFlags.z < 0.0f)
            {
                _3450 = float2(_3427.x, 1.0f - _3427.y);
            }
            else
            {
                _3450 = _3427;
            }
            ambientOcclusion = lerp(1.0f, occlusionMap.Sample(_occlusionMap_sampler, _3450).x, draw_emission.w);
        }
        else
        {
            ambientOcclusion = 1.0f;
        }
        float3 mappedEmission;
        if (draw_mapFlags.w != 0.0f)
        {
            float2 _5606 = input_texcoord;
            float2 _5607 = input_texcoord1;
            float2 _5608 = input_texcoord2;
            float2 _5609 = input_texcoord3;
            float2 _3463;
            do
            {
                if (draw_uvSets.w > 2.5f)
                {
                    _3463 = _5609;
                    break;
                }
                if (draw_uvSets.w > 1.5f)
                {
                    _3463 = _5608;
                    break;
                }
                if (draw_uvSets.w > 0.5f)
                {
                    _3463 = _5607;
                    break;
                }
                _3463 = _5606;
                break;
            } while(false);
            float2 _3486;
            if (draw_mapFlags.w < 0.0f)
            {
                _3486 = float2(_3463.x, 1.0f - _3463.y);
            }
            else
            {
                _3486 = _3463;
            }
            mappedEmission = draw_emission.xyz * emissiveMap.Sample(_emissiveMap_sampler, _3486).xyz;
        }
        else
        {
            mappedEmission = draw_emission.xyz;
        }
        float3 albedo = (texel.xyz * draw_tint.xyz) * input_vertexColor.xyz;
        int debugView = int(draw_options.w + 0.5f);
        if (debugView != 0)
        {
            float4 _3499;
            do
            {
                if (debugView == 1)
                {
                    _3499 = float4(0.819999992847442626953125f, 0.89999997615814208984375f, 1.0f, 1.0f);
                    break;
                }
                if (debugView == 2)
                {
                    _3499 = float4(albedo * alpha, alpha);
                    break;
                }
                if (debugView == 3)
                {
                    _3499 = float4((normal * 0.5f) + 0.5f.xxx, 1.0f);
                    break;
                }
                if (debugView == 4)
                {
                    float _3530 = exp(length(input_worldPosition - draw_environment.data[2].xyz) * (-0.039999999105930328369140625f));
                    _3499 = float4(_3530, _3530, _3530, 1.0f);
                    break;
                }
                if (debugView == 5)
                {
                    _3499 = float4(0.10999999940395355224609375f, 0.04500000178813934326171875f, 0.017999999225139617919921875f, 0.10999999940395355224609375f);
                    break;
                }
                float4x4 _3591 = transpose(float4x4(draw_cascadeShadow.data[0], draw_cascadeShadow.data[1], draw_cascadeShadow.data[2], draw_cascadeShadow.data[3]));
                float4x4 _3595 = transpose(float4x4(draw_cascadeShadow.data[4], draw_cascadeShadow.data[5], draw_cascadeShadow.data[6], draw_cascadeShadow.data[7]));
                float4x4 _3599 = transpose(float4x4(draw_cascadeShadow.data[8], draw_cascadeShadow.data[9], draw_cascadeShadow.data[10], draw_cascadeShadow.data[11]));
                _3600 = false;
                int _3601;
                do
                {
                    int _3612 = int(draw_cascadeShadow.data[13].x);
                    if (_3612 < 2)
                    {
                        _3600 = true;
                        _3601 = -1;
                        break;
                    }
                    int _3602 = 0;
                    float4x4 _3603;
                    bool _3604;
                    bool _3605;
                    bool _3606;
                    bool _3607;
                    for (;;)
                    {
                        if (!(_3602 < 3))
                        {
                            break;
                        }
                        if (_3602 >= _3612)
                        {
                            break;
                        }
                        if (_3602 == 0)
                        {
                            _3603 = _3591;
                        }
                        else
                        {
                            if (_3602 == 1)
                            {
                                _3603 = _3595;
                            }
                            else
                            {
                                _3603 = _3599;
                            }
                        }
                        float4 _3640 = mul(_3603, float4(input_worldPosition, 1.0f));
                        float _3642 = _3640.w;
                        float3 _3644 = _3640.xyz / _3642.xxx;
                        if (_3642 > 0.0f)
                        {
                            _3604 = abs(_3644.x) <= 1.0f;
                        }
                        else
                        {
                            _3604 = false;
                        }
                        if (_3604)
                        {
                            _3605 = abs(_3644.y) <= 1.0f;
                        }
                        else
                        {
                            _3605 = false;
                        }
                        if (_3605)
                        {
                            _3606 = _3644.z >= 0.0f;
                        }
                        else
                        {
                            _3606 = false;
                        }
                        if (_3606)
                        {
                            _3607 = _3644.z <= 1.0f;
                        }
                        else
                        {
                            _3607 = false;
                        }
                        if (_3607)
                        {
                            _3600 = true;
                            _3601 = _3602;
                            break;
                        }
                        _3602++;
                        continue;
                    }
                    if (_3600)
                    {
                        break;
                    }
                    _3600 = true;
                    _3601 = -1;
                    break;
                } while(false);
                float3 _3500;
                if (_3601 == 0)
                {
                    _3500 = float3(1.0f, 0.25f, 0.20000000298023223876953125f);
                }
                else
                {
                    if (_3601 == 1)
                    {
                        _3500 = float3(0.25f, 1.0f, 0.300000011920928955078125f);
                    }
                    else
                    {
                        if (_3601 == 2)
                        {
                            _3500 = float3(0.300000011920928955078125f, 0.449999988079071044921875f, 1.0f);
                        }
                        else
                        {
                            _3500 = 0.5f.xxx;
                        }
                    }
                }
                _3499 = float4(_3500 * ((dot(albedo, float3(0.2989999949932098388671875f, 0.58700001239776611328125f, 0.114000000059604644775390625f)) * 0.5f) + 0.5f), 1.0f);
                break;
            } while(false);
            entryPointParam_mesh3dFragment = _3499;
            break;
        }
        float3 toEye = draw_environment.data[2].xyz - input_worldPosition;
        float3 eye = toEye * rsqrt(max(dot(toEye, toEye), 9.9999999747524270787835121154785e-07f));
        float3 _3688 = normal * normal;
        float3 _3685;
        if (normal.x >= 0.0f)
        {
            _3685 = draw_diffuseProbe.data[0].xyz;
        }
        else
        {
            _3685 = draw_diffuseProbe.data[1].xyz;
        }
        float3 _3695 = _3685;
        if (normal.y >= 0.0f)
        {
            _3685 = draw_diffuseProbe.data[2].xyz;
        }
        else
        {
            _3685 = draw_diffuseProbe.data[3].xyz;
        }
        float3 _3703 = _3685;
        if (normal.z >= 0.0f)
        {
            _3685 = draw_diffuseProbe.data[4].xyz;
        }
        else
        {
            _3685 = draw_diffuseProbe.data[5].xyz;
        }
        float3 reflected_1 = (((draw_environment.data[0].xyz + (((_3695 * _3688.x) + (_3703 * _3688.y)) + (_3685 * _3688.z))) * albedo) * (1.0f - metallic)) * ambientOcclusion;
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
            float3 _3715;
            if (dot(eye, eye) > 0.0f)
            {
                _3715 = normalize(reflect(-eye, normal));
            }
            else
            {
                _3715 = normal;
            }
            float3 _3716;
            if (abs(_3715.y) < 0.89999997615814208984375f)
            {
                _3716 = float3(0.0f, 1.0f, 0.0f);
            }
            else
            {
                _3716 = float3(1.0f, 0.0f, 0.0f);
            }
            float3 _3737 = normalize(cross(_3716, _3715));
            float _3740 = roughness * roughness;
            float _3812 = acos(clamp(_3715.y, -1.0f, 1.0f)) * 0.3183098733425140380859375f;
            float3 _3747 = _3737 * _3740;
            float3 _3750 = normalize(_3715 + _3747);
            float _3826 = acos(clamp(_3750.y, -1.0f, 1.0f)) * 0.3183098733425140380859375f;
            float3 _3758 = normalize(_3715 - _3747);
            float _3840 = acos(clamp(_3758.y, -1.0f, 1.0f)) * 0.3183098733425140380859375f;
            float3 _3765 = cross(_3715, _3737) * _3740;
            float3 _3768 = normalize(_3715 + _3765);
            float _3854 = acos(clamp(_3768.y, -1.0f, 1.0f)) * 0.3183098733425140380859375f;
            float3 _3777 = normalize(_3715 - _3765);
            float _3868 = acos(clamp(_3777.y, -1.0f, 1.0f)) * 0.3183098733425140380859375f;
            float3 _3785 = lerp(0.039999999105930328369140625f.xxx, albedo, metallic.xxx);
            float3 _3800 = lerp(specularImage.Sample(_specularImage_sampler, float2(frac(atan2(_3715.z, _3715.x) * 0.15915493667125701904296875f), lerp(_3812, 1.0f - _3812, draw_environment.data[21].w))).xyz, (((specularImage.Sample(_specularImage_sampler, float2(frac(atan2(_3750.z, _3750.x) * 0.15915493667125701904296875f), lerp(_3826, 1.0f - _3826, draw_environment.data[21].w))).xyz + specularImage.Sample(_specularImage_sampler, float2(frac(atan2(_3758.z, _3758.x) * 0.15915493667125701904296875f), lerp(_3840, 1.0f - _3840, draw_environment.data[21].w))).xyz) + specularImage.Sample(_specularImage_sampler, float2(frac(atan2(_3768.z, _3768.x) * 0.15915493667125701904296875f), lerp(_3854, 1.0f - _3854, draw_environment.data[21].w))).xyz) + specularImage.Sample(_specularImage_sampler, float2(frac(atan2(_3777.z, _3777.x) * 0.15915493667125701904296875f), lerp(_3868, 1.0f - _3868, draw_environment.data[21].w))).xyz) * 0.25f, (_3740 * 0.800000011920928955078125f).xxx) * (_3785 + ((max((1.0f - roughness).xxx, _3785) - _3785) * pow(1.0f - max(dot(normal, eye), 0.0f), 5.0f)));
            reflected = reflected_1 + ((_3800 * draw_environment.data[21].z) * ambientOcclusion);
        }
        else
        {
            reflected = reflected_1;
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
        bool _33;
        float blocked;
        int radius;
        if (draw_shadow.w == 2.0f)
        {
            float3 _1554 = input_worldPosition - float4(draw_shadowView[0].w, draw_shadowView[1].w, draw_shadowView[2].w, _5695).xyz;
            uint _4448_dummy_parameter;
            uint2 _4448 = spvTextureSize(shadowImage, uint(0), _4448_dummy_parameter);
            float3 _4457;
            do
            {
                float3 _4465 = abs(_1554);
                float _4466 = _4465.x;
                float _4467 = _4465.y;
                bool _4458;
                if (_4466 >= _4467)
                {
                    _4458 = _4466 >= _4465.z;
                }
                else
                {
                    _4458 = false;
                }
                int _4459;
                float _4460;
                float3 _4461;
                if (_4458)
                {
                    bool _4512 = _1554.x >= 0.0f;
                    if (_4512)
                    {
                        _4459 = 0;
                    }
                    else
                    {
                        _4459 = 1;
                    }
                    if (_4512)
                    {
                        _4460 = _1554.z;
                    }
                    else
                    {
                        _4460 = -_1554.z;
                    }
                    _4461 = float3(_4460, _1554.y, _4466);
                }
                else
                {
                    float _4476 = _4465.z;
                    if (_4467 >= _4476)
                    {
                        bool _4495 = _1554.y >= 0.0f;
                        if (_4495)
                        {
                            _4459 = 2;
                        }
                        else
                        {
                            _4459 = 3;
                        }
                        if (_4495)
                        {
                            _4460 = -_1554.z;
                        }
                        else
                        {
                            _4460 = _1554.z;
                        }
                        _4461 = float3(-_1554.x, _4460, _4467);
                    }
                    else
                    {
                        bool _4480 = _1554.z >= 0.0f;
                        if (_4480)
                        {
                            _4459 = 4;
                        }
                        else
                        {
                            _4459 = 5;
                        }
                        if (_4480)
                        {
                            _4460 = -_1554.x;
                        }
                        else
                        {
                            _4460 = _1554.x;
                        }
                        _4461 = float3(_4460, _1554.y, _4476);
                    }
                }
                float4 _4586 = float4(_5695, _5695, _5695, draw_shadowView[3].x);
                float _4527 = _4586.w;
                float4 _4605 = float4(_5695, _5695, _5695, draw_shadowView[3].y);
                float _4529 = _4605.w;
                if (_4461.z < _4527)
                {
                    _4458 = true;
                }
                else
                {
                    _4458 = _4461.z > _4529;
                }
                if (_4458)
                {
                    _4457 = float3(0.0f, 0.0f, -1.0f);
                    break;
                }
                float2 _4540 = float2(1.5f, 1.0f) / float2(float(_4448.x), float(_4448.y));
                _4457 = float3((clamp(((_4461.xy * float2(0.5f, -0.5f)) / _4461.z.xx) + 0.5f.xx, _4540, 1.0f.xx - _4540) + float2(float(_4459 - 3 * (_4459 / 3)), float(_4459 / 3))) * float2(0.3333333432674407958984375f, 0.5f), (_4529 / (_4529 - _4527)) * (1.0f - (_4527 / _4461.z)));
                break;
            } while(false);
            float2 _38;
            if (draw_options.z > 0.0f)
            {
                _38 = float2(_4457.x, 1.0f - _4457.y);
            }
            else
            {
                _38 = _4457.xy;
            }
            if ((_4457.z - draw_shadow.x) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _38, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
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
                _33 = true;
            }
            else
            {
                _33 = draw_shadow.w == 5.0f;
            }
            if (_33)
            {
                float4x4 _3952 = transpose(float4x4(draw_cascadeShadow.data[0], draw_cascadeShadow.data[1], draw_cascadeShadow.data[2], draw_cascadeShadow.data[3]));
                float4x4 _3956 = transpose(float4x4(draw_cascadeShadow.data[4], draw_cascadeShadow.data[5], draw_cascadeShadow.data[6], draw_cascadeShadow.data[7]));
                float4x4 _3960 = transpose(float4x4(draw_cascadeShadow.data[8], draw_cascadeShadow.data[9], draw_cascadeShadow.data[10], draw_cascadeShadow.data[11]));
                uint _3967_dummy_parameter;
                uint2 _3967 = spvTextureSize(shadowImage, uint(0), _3967_dummy_parameter);
                float2 _3974 = float2(float(_3967.x), float(_3967.y));
                float _3976;
                do
                {
                    int _3990 = int(draw_cascadeShadow.data[13].x);
                    if (_3990 < 2)
                    {
                        _3976 = 1.0f;
                        break;
                    }
                    int _3977 = 0;
                    int _3978;
                    float4x4 _3979;
                    bool _3980;
                    float _3981;
                    bool _3982;
                    bool _3983;
                    bool _3984;
                    for (;;)
                    {
                        if (!(_3977 < 3))
                        {
                            _3978 = -1;
                            _3981 = 0.0f;
                            break;
                        }
                        if (_3977 >= _3990)
                        {
                            _3978 = -1;
                            _3981 = 0.0f;
                            break;
                        }
                        if (_3977 == 0)
                        {
                            _3979 = _3952;
                        }
                        else
                        {
                            if (_3977 == 1)
                            {
                                _3979 = _3956;
                            }
                            else
                            {
                                _3979 = _3960;
                            }
                        }
                        float4 _4018 = mul(_3979, float4(input_worldPosition, 1.0f));
                        float _4020 = _4018.w;
                        float3 _4022 = _4018.xyz / _4020.xxx;
                        if (_4020 > 0.0f)
                        {
                            _3980 = abs(_4022.x) <= 1.0f;
                        }
                        else
                        {
                            _3980 = false;
                        }
                        if (_3980)
                        {
                            _3982 = abs(_4022.y) <= 1.0f;
                        }
                        else
                        {
                            _3982 = false;
                        }
                        if (_3982)
                        {
                            _3983 = _4022.z >= 0.0f;
                        }
                        else
                        {
                            _3983 = false;
                        }
                        if (_3983)
                        {
                            _3984 = _4022.z <= 1.0f;
                        }
                        else
                        {
                            _3984 = false;
                        }
                        if (_3984)
                        {
                            _3978 = _3977;
                            _3981 = max(abs(_4022.x), abs(_4022.y));
                            break;
                        }
                        _3977++;
                        continue;
                    }
                    if (_3978 < 0)
                    {
                        _3976 = 1.0f;
                        break;
                    }
                    float _4070 = draw_cascadeShadow.data[14].z / float(_3990);
                    bool _4072 = draw_cascadeShadow.data[13].w > 0.5f;
                    if (_3978 == 0)
                    {
                        _3979 = _3952;
                    }
                    else
                    {
                        if (_3978 == 1)
                        {
                            _3979 = _3956;
                        }
                        else
                        {
                            _3979 = _3960;
                        }
                    }
                    float4 _4090 = float4(draw_cascadeShadow.data[14].x + (float(_3978) * _4070), draw_cascadeShadow.data[14].y, _4070, draw_cascadeShadow.data[14].w);
                    float _4128;
                    do
                    {
                        float4 _4141 = mul(_3979, float4(input_worldPosition, 1.0f));
                        float _4143 = _4141.w;
                        float3 _4129 = _4141.xyz / _4143.xxx;
                        bool _4130;
                        if (_4143 <= 0.0f)
                        {
                            _4130 = true;
                        }
                        else
                        {
                            _4130 = abs(_4129.x) > 1.0f;
                        }
                        if (_4130)
                        {
                            _4130 = true;
                        }
                        else
                        {
                            _4130 = abs(_4129.y) > 1.0f;
                        }
                        if (_4130)
                        {
                            _4130 = true;
                        }
                        else
                        {
                            _4130 = _4129.z < 0.0f;
                        }
                        if (_4130)
                        {
                            _4130 = true;
                        }
                        else
                        {
                            _4130 = _4129.z > 1.0f;
                        }
                        if (_4130)
                        {
                            _4128 = 1.0f;
                            break;
                        }
                        float3 _4179 = _4129;
                        float2 _4183 = (_4179.xy * float2(0.5f, -0.5f)) + 0.5f.xx;
                        float3 _5638 = _4179;
                        _5638.x = _4183.x;
                        _5638.y = _4183.y;
                        _4129 = _5638;
                        float2 _4189 = _4090.zw * _3974;
                        int _4131;
                        if (_4072)
                        {
                            _4131 = 1;
                        }
                        else
                        {
                            _4131 = 0;
                        }
                        int _4194 = -_4131;
                        int _4132 = _4194;
                        float _4133 = 0.0f;
                        float _4136;
                        for (;;)
                        {
                            if (!(_4132 <= _4131))
                            {
                                break;
                            }
                            int _4134 = _4194;
                            for (;;)
                            {
                                if (!(_4134 <= _4131))
                                {
                                    break;
                                }
                                float2 _4227 = _4090.xy + (clamp((_4129.xy * _4189) + float2(float(_4134), float(_4132)), 0.5f.xx, _4189 - 0.5f.xx) / _3974);
                                float _4229 = _4227.y;
                                _4227.y = lerp(_4229, 1.0f - _4229, draw_options.z);
                                if ((_4129.z - draw_cascadeShadow.data[13].y) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _4227, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                                {
                                    _4136 = 1.0f;
                                }
                                else
                                {
                                    _4136 = 0.0f;
                                }
                                _4134++;
                                _4133 += _4136;
                                continue;
                            }
                            _4132++;
                            continue;
                        }
                        float _4260 = _4133;
                        if (_4131 == 1)
                        {
                            _4133 = 9.0f;
                        }
                        else
                        {
                            _4133 = 1.0f;
                        }
                        _4128 = 1.0f - ((draw_cascadeShadow.data[13].z * _4260) / _4133);
                        break;
                    } while(false);
                    if (draw_cascadeShadow.data[12].w > 0.0f)
                    {
                        _3980 = (_3978 + 1) < _3990;
                    }
                    else
                    {
                        _3980 = false;
                    }
                    if (_3980)
                    {
                        float _4107 = smoothstep(1.0f - draw_cascadeShadow.data[12].w, 1.0f, _3981);
                        if (_4107 > 0.0f)
                        {
                            int _4111 = _3978 + 1;
                            float4x4 _3985;
                            if (_4111 == 1)
                            {
                                _3985 = _3956;
                            }
                            else
                            {
                                _3985 = _3960;
                            }
                            float4 _4119 = float4(draw_cascadeShadow.data[14].x + (float(_4111) * _4070), draw_cascadeShadow.data[14].y, _4070, draw_cascadeShadow.data[14].w);
                            float _4276;
                            do
                            {
                                float4 _4289 = mul(_3985, float4(input_worldPosition, 1.0f));
                                float _4291 = _4289.w;
                                float3 _4277 = _4289.xyz / _4291.xxx;
                                bool _4278;
                                if (_4291 <= 0.0f)
                                {
                                    _4278 = true;
                                }
                                else
                                {
                                    _4278 = abs(_4277.x) > 1.0f;
                                }
                                if (_4278)
                                {
                                    _4278 = true;
                                }
                                else
                                {
                                    _4278 = abs(_4277.y) > 1.0f;
                                }
                                if (_4278)
                                {
                                    _4278 = true;
                                }
                                else
                                {
                                    _4278 = _4277.z < 0.0f;
                                }
                                if (_4278)
                                {
                                    _4278 = true;
                                }
                                else
                                {
                                    _4278 = _4277.z > 1.0f;
                                }
                                if (_4278)
                                {
                                    _4276 = 1.0f;
                                    break;
                                }
                                float3 _4327 = _4277;
                                float2 _4331 = (_4327.xy * float2(0.5f, -0.5f)) + 0.5f.xx;
                                float3 _5644 = _4327;
                                _5644.x = _4331.x;
                                _5644.y = _4331.y;
                                _4277 = _5644;
                                float2 _4337 = _4119.zw * _3974;
                                int _4279;
                                if (_4072)
                                {
                                    _4279 = 1;
                                }
                                else
                                {
                                    _4279 = 0;
                                }
                                int _4342 = -_4279;
                                int _4280 = _4342;
                                float _4281 = 0.0f;
                                float _4284;
                                for (;;)
                                {
                                    if (!(_4280 <= _4279))
                                    {
                                        break;
                                    }
                                    int _4282 = _4342;
                                    for (;;)
                                    {
                                        if (!(_4282 <= _4279))
                                        {
                                            break;
                                        }
                                        float2 _4375 = _4119.xy + (clamp((_4277.xy * _4337) + float2(float(_4282), float(_4280)), 0.5f.xx, _4337 - 0.5f.xx) / _3974);
                                        float _4377 = _4375.y;
                                        _4375.y = lerp(_4377, 1.0f - _4377, draw_options.z);
                                        if ((_4277.z - draw_cascadeShadow.data[13].y) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _4375, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                                        {
                                            _4284 = 1.0f;
                                        }
                                        else
                                        {
                                            _4284 = 0.0f;
                                        }
                                        _4282++;
                                        _4281 += _4284;
                                        continue;
                                    }
                                    _4280++;
                                    continue;
                                }
                                float _4408 = _4281;
                                if (_4279 == 1)
                                {
                                    _4281 = 9.0f;
                                }
                                else
                                {
                                    _4281 = 1.0f;
                                }
                                _4276 = 1.0f - ((draw_cascadeShadow.data[13].z * _4408) / _4281);
                                break;
                            } while(false);
                            _3976 = lerp(_4128, _4276, _4107);
                            break;
                        }
                    }
                    _3976 = _4128;
                    break;
                } while(false);
                blocked = _3976;
            }
            else
            {
                if (directionalShadow)
                {
                    float4 _2293 = mul(draw_shadowView, float4(input_worldPosition, 1.0f));
                    float _2295 = _2293.w;
                    float3 q = _2293.xyz / _2295.xxx;
                    if (_2295 > 0.0f)
                    {
                        float2 _2301 = abs(q.xy);
                        _33 = all(bool2(_2301.x <= 1.0f.xx.x, _2301.y <= 1.0f.xx.y));
                    }
                    else
                    {
                        _33 = false;
                    }
                    if (_33)
                    {
                        _33 = q.z >= 0.0f;
                    }
                    else
                    {
                        _33 = false;
                    }
                    if (_33)
                    {
                        _33 = q.z <= 1.0f;
                    }
                    else
                    {
                        _33 = false;
                    }
                    if (_33)
                    {
                        float2 _3877 = (q.xy * float2(0.5f, -0.5f)) + 0.5f.xx;
                        float2 _3872;
                        if (draw_options.z > 0.0f)
                        {
                            _3872 = float2(_3877.x, 1.0f - _3877.y);
                        }
                        else
                        {
                            _3872 = _3877;
                        }
                        uint _3896_dummy_parameter;
                        uint2 _3896 = spvTextureSize(shadowImage, uint(0), _3896_dummy_parameter);
                        float2 _2358 = 1.0f.xx / float2(float(_3896.x), float(_3896.y));
                        if (draw_shadow.w == 3.0f)
                        {
                            radius = 1;
                        }
                        else
                        {
                            radius = 0;
                        }
                        int _2368 = -radius;
                        int y = _2368;
                        blocked = 0.0f;
                        for (;;)
                        {
                            if (!(y <= radius))
                            {
                                break;
                            }
                            int x = _2368;
                            for (;;)
                            {
                                if (!(x <= radius))
                                {
                                    break;
                                }
                                if ((q.z - draw_shadow.x) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _3872 + (float2(float(x), float(y)) * _2358), 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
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
        float3 light = draw_environment.data[0].xyz;
        float3 rgb;
        float gain;
        bool caster;
        bool _45;
        float occlusion;
        float occlusion_1;
        float _4609;
        float _4659;
        float3 _4660;
        bool _4661;
        int _4662;
        float _4667;
        float3 _4839;
        bool _4840;
        int _4841;
        float _4842;
        float3 _4843;
        float _5060;
        int _5062;
        float4x4 _5063;
        bool _5064;
        float _5065;
        bool _5066;
        bool _5067;
        bool _5068;
        float4x4 _5069;
        float _5212;
        bool _5214;
        int _5215;
        float _5220;
        float _5360;
        bool _5362;
        int _5363;
        float _5368;
        float3 _5508;
        for (;;)
        {
            if (!(radius < int(draw_environment.data[0].w)))
            {
                break;
            }
            int _2452 = 2 * radius;
            int _2453 = 4 + _2452;
            bool _2457 = draw_environment.data[_2453].w > 0.0f;
            if (_2457)
            {
                rgb = draw_environment.data[_2453].xyz - input_worldPosition;
            }
            else
            {
                rgb = draw_environment.data[_2453].xyz;
            }
            float _2468 = max(length(rgb), 9.9999999747524270787835121154785e-07f);
            if (_2457)
            {
                gain = max(1.0f - (_2468 / draw_environment.data[_2453].w), 0.0f);
            }
            else
            {
                gain = 1.0f;
            }
            int _2486 = 5 + _2452;
            if (dot(draw_spotCones.data[radius].xyz, draw_spotCones.data[radius].xyz) > 0.0f)
            {
                _4609 = smoothstep(draw_spotCones.data[radius].w, draw_environment.data[_2486].w, dot(-(rgb / _2468.xxx), draw_spotCones.data[radius].xyz));
            }
            else
            {
                _4609 = 1.0f;
            }
            float gain_1 = gain * _4609;
            if (directionalShadow)
            {
                _33 = draw_environment.data[_2453].w == 0.0f;
            }
            else
            {
                _33 = false;
            }
            if (_33)
            {
                caster = true;
            }
            else
            {
                if (draw_shadow.w == 2.0f)
                {
                    caster = _2457;
                }
                else
                {
                    caster = false;
                }
                if (caster)
                {
                    _45 = length(draw_environment.data[_2453].xyz - float4(draw_shadowView[0].w, draw_shadowView[1].w, draw_shadowView[2].w, _5695).xyz) < 9.9999997473787516355514526367188e-05f;
                }
                else
                {
                    _45 = false;
                }
                caster = _45;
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
            int _2573 = slot + 5;
            if (draw_boundShadow.data[_2573].z == 4.0f)
            {
                _45 = true;
            }
            else
            {
                _45 = draw_boundShadow.data[_2573].z == 5.0f;
            }
            if (_45)
            {
                float4x4 _5036 = transpose(float4x4(draw_cascadeShadow.data[0], draw_cascadeShadow.data[1], draw_cascadeShadow.data[2], draw_cascadeShadow.data[3]));
                float4x4 _5040 = transpose(float4x4(draw_cascadeShadow.data[4], draw_cascadeShadow.data[5], draw_cascadeShadow.data[6], draw_cascadeShadow.data[7]));
                float4x4 _5044 = transpose(float4x4(draw_cascadeShadow.data[8], draw_cascadeShadow.data[9], draw_cascadeShadow.data[10], draw_cascadeShadow.data[11]));
                uint _5051_dummy_parameter;
                uint2 _5051 = spvTextureSize(shadowImage, uint(0), _5051_dummy_parameter);
                float2 _5058 = float2(float(_5051.x), float(_5051.y));
                do
                {
                    int _5074 = int(draw_cascadeShadow.data[13].x);
                    if (_5074 < 2)
                    {
                        _5060 = 1.0f;
                        break;
                    }
                    int _5061 = 0;
                    for (;;)
                    {
                        if (!(_5061 < 3))
                        {
                            _5062 = -1;
                            _5065 = 0.0f;
                            break;
                        }
                        if (_5061 >= _5074)
                        {
                            _5062 = -1;
                            _5065 = 0.0f;
                            break;
                        }
                        if (_5061 == 0)
                        {
                            _5063 = _5036;
                        }
                        else
                        {
                            if (_5061 == 1)
                            {
                                _5063 = _5040;
                            }
                            else
                            {
                                _5063 = _5044;
                            }
                        }
                        float4 _5102 = mul(_5063, float4(input_worldPosition, 1.0f));
                        float _5104 = _5102.w;
                        float3 _5106 = _5102.xyz / _5104.xxx;
                        if (_5104 > 0.0f)
                        {
                            _5064 = abs(_5106.x) <= 1.0f;
                        }
                        else
                        {
                            _5064 = false;
                        }
                        if (_5064)
                        {
                            _5066 = abs(_5106.y) <= 1.0f;
                        }
                        else
                        {
                            _5066 = false;
                        }
                        if (_5066)
                        {
                            _5067 = _5106.z >= 0.0f;
                        }
                        else
                        {
                            _5067 = false;
                        }
                        if (_5067)
                        {
                            _5068 = _5106.z <= 1.0f;
                        }
                        else
                        {
                            _5068 = false;
                        }
                        if (_5068)
                        {
                            _5062 = _5061;
                            _5065 = max(abs(_5106.x), abs(_5106.y));
                            break;
                        }
                        _5061++;
                        continue;
                    }
                    if (_5062 < 0)
                    {
                        _5060 = 1.0f;
                        break;
                    }
                    float _5154 = draw_cascadeShadow.data[14].z / float(_5074);
                    bool _5156 = draw_cascadeShadow.data[13].w > 0.5f;
                    if (_5062 == 0)
                    {
                        _5063 = _5036;
                    }
                    else
                    {
                        if (_5062 == 1)
                        {
                            _5063 = _5040;
                        }
                        else
                        {
                            _5063 = _5044;
                        }
                    }
                    float4 _5174 = float4(draw_cascadeShadow.data[14].x + (float(_5062) * _5154), draw_cascadeShadow.data[14].y, _5154, draw_cascadeShadow.data[14].w);
                    do
                    {
                        float4 _5225 = mul(_5063, float4(input_worldPosition, 1.0f));
                        float _5227 = _5225.w;
                        float3 _5213 = _5225.xyz / _5227.xxx;
                        if (_5227 <= 0.0f)
                        {
                            _5214 = true;
                        }
                        else
                        {
                            _5214 = abs(_5213.x) > 1.0f;
                        }
                        if (_5214)
                        {
                            _5214 = true;
                        }
                        else
                        {
                            _5214 = abs(_5213.y) > 1.0f;
                        }
                        if (_5214)
                        {
                            _5214 = true;
                        }
                        else
                        {
                            _5214 = _5213.z < 0.0f;
                        }
                        if (_5214)
                        {
                            _5214 = true;
                        }
                        else
                        {
                            _5214 = _5213.z > 1.0f;
                        }
                        if (_5214)
                        {
                            _5212 = 1.0f;
                            break;
                        }
                        float3 _5263 = _5213;
                        float2 _5267 = (_5263.xy * float2(0.5f, -0.5f)) + 0.5f.xx;
                        float3 _5684 = _5263;
                        _5684.x = _5267.x;
                        _5684.y = _5267.y;
                        _5213 = _5684;
                        float2 _5273 = _5174.zw * _5058;
                        if (_5156)
                        {
                            _5215 = 1;
                        }
                        else
                        {
                            _5215 = 0;
                        }
                        int _5278 = -_5215;
                        int _5216 = _5278;
                        float _5217 = 0.0f;
                        for (;;)
                        {
                            if (!(_5216 <= _5215))
                            {
                                break;
                            }
                            int _5218 = _5278;
                            for (;;)
                            {
                                if (!(_5218 <= _5215))
                                {
                                    break;
                                }
                                float2 _5311 = _5174.xy + (clamp((_5213.xy * _5273) + float2(float(_5218), float(_5216)), 0.5f.xx, _5273 - 0.5f.xx) / _5058);
                                float _5313 = _5311.y;
                                _5311.y = lerp(_5313, 1.0f - _5313, draw_options.z);
                                if ((_5213.z - draw_cascadeShadow.data[13].y) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _5311, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                                {
                                    _5220 = 1.0f;
                                }
                                else
                                {
                                    _5220 = 0.0f;
                                }
                                _5218++;
                                _5217 += _5220;
                                continue;
                            }
                            _5216++;
                            continue;
                        }
                        float _5344 = _5217;
                        if (_5215 == 1)
                        {
                            _5217 = 9.0f;
                        }
                        else
                        {
                            _5217 = 1.0f;
                        }
                        _5212 = 1.0f - ((draw_cascadeShadow.data[13].z * _5344) / _5217);
                        break;
                    } while(false);
                    if (draw_cascadeShadow.data[12].w > 0.0f)
                    {
                        _5064 = (_5062 + 1) < _5074;
                    }
                    else
                    {
                        _5064 = false;
                    }
                    if (_5064)
                    {
                        float _5191 = smoothstep(1.0f - draw_cascadeShadow.data[12].w, 1.0f, _5065);
                        if (_5191 > 0.0f)
                        {
                            int _5195 = _5062 + 1;
                            if (_5195 == 1)
                            {
                                _5069 = _5040;
                            }
                            else
                            {
                                _5069 = _5044;
                            }
                            float4 _5203 = float4(draw_cascadeShadow.data[14].x + (float(_5195) * _5154), draw_cascadeShadow.data[14].y, _5154, draw_cascadeShadow.data[14].w);
                            do
                            {
                                float4 _5373 = mul(_5069, float4(input_worldPosition, 1.0f));
                                float _5375 = _5373.w;
                                float3 _5361 = _5373.xyz / _5375.xxx;
                                if (_5375 <= 0.0f)
                                {
                                    _5362 = true;
                                }
                                else
                                {
                                    _5362 = abs(_5361.x) > 1.0f;
                                }
                                if (_5362)
                                {
                                    _5362 = true;
                                }
                                else
                                {
                                    _5362 = abs(_5361.y) > 1.0f;
                                }
                                if (_5362)
                                {
                                    _5362 = true;
                                }
                                else
                                {
                                    _5362 = _5361.z < 0.0f;
                                }
                                if (_5362)
                                {
                                    _5362 = true;
                                }
                                else
                                {
                                    _5362 = _5361.z > 1.0f;
                                }
                                if (_5362)
                                {
                                    _5360 = 1.0f;
                                    break;
                                }
                                float3 _5411 = _5361;
                                float2 _5415 = (_5411.xy * float2(0.5f, -0.5f)) + 0.5f.xx;
                                float3 _5690 = _5411;
                                _5690.x = _5415.x;
                                _5690.y = _5415.y;
                                _5361 = _5690;
                                float2 _5421 = _5203.zw * _5058;
                                if (_5156)
                                {
                                    _5363 = 1;
                                }
                                else
                                {
                                    _5363 = 0;
                                }
                                int _5426 = -_5363;
                                int _5364 = _5426;
                                float _5365 = 0.0f;
                                for (;;)
                                {
                                    if (!(_5364 <= _5363))
                                    {
                                        break;
                                    }
                                    int _5366 = _5426;
                                    for (;;)
                                    {
                                        if (!(_5366 <= _5363))
                                        {
                                            break;
                                        }
                                        float2 _5459 = _5203.xy + (clamp((_5361.xy * _5421) + float2(float(_5366), float(_5364)), 0.5f.xx, _5421 - 0.5f.xx) / _5058);
                                        float _5461 = _5459.y;
                                        _5459.y = lerp(_5461, 1.0f - _5461, draw_options.z);
                                        if ((_5361.z - draw_cascadeShadow.data[13].y) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _5459, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                                        {
                                            _5368 = 1.0f;
                                        }
                                        else
                                        {
                                            _5368 = 0.0f;
                                        }
                                        _5366++;
                                        _5365 += _5368;
                                        continue;
                                    }
                                    _5364++;
                                    continue;
                                }
                                float _5492 = _5365;
                                if (_5363 == 1)
                                {
                                    _5365 = 9.0f;
                                }
                                else
                                {
                                    _5365 = 1.0f;
                                }
                                _5360 = 1.0f - ((draw_cascadeShadow.data[13].z * _5492) / _5365);
                                break;
                            } while(false);
                            _5060 = lerp(_5212, _5360, _5191);
                            break;
                        }
                    }
                    _5060 = _5212;
                    break;
                } while(false);
                occlusion_1 = occlusion * _5060;
            }
            else
            {
                if (draw_boundShadow.data[_2573].z > 0.0f)
                {
                    float4x4 _4643 = transpose(float4x4(draw_boundShadow.data[slot], draw_boundShadow.data[slot + 1], draw_boundShadow.data[slot + 2], draw_boundShadow.data[slot + 3]));
                    int _2607 = slot + 4;
                    uint _4650_dummy_parameter;
                    uint2 _4650 = spvTextureSize(shadowImage, uint(0), _4650_dummy_parameter);
                    float2 _4657 = float2(float(_4650.x), float(_4650.y));
                    do
                    {
                        float2 _4672 = draw_boundShadow.data[_2607].zw * _4657;
                        if (draw_boundShadow.data[_2573].z == 2.0f)
                        {
                            float3 _4727 = input_worldPosition - float4(_4643[0].w, _4643[1].w, _4643[2].w, _5695).xyz;
                            do
                            {
                                float3 _4847 = abs(_4727);
                                float _4848 = _4847.x;
                                float _4849 = _4847.y;
                                if (_4848 >= _4849)
                                {
                                    _4840 = _4848 >= _4847.z;
                                }
                                else
                                {
                                    _4840 = false;
                                }
                                if (_4840)
                                {
                                    bool _4894 = _4727.x >= 0.0f;
                                    if (_4894)
                                    {
                                        _4841 = 0;
                                    }
                                    else
                                    {
                                        _4841 = 1;
                                    }
                                    if (_4894)
                                    {
                                        _4842 = _4727.z;
                                    }
                                    else
                                    {
                                        _4842 = -_4727.z;
                                    }
                                    _4843 = float3(_4842, _4727.y, _4848);
                                }
                                else
                                {
                                    float _4858 = _4847.z;
                                    if (_4849 >= _4858)
                                    {
                                        bool _4877 = _4727.y >= 0.0f;
                                        if (_4877)
                                        {
                                            _4841 = 2;
                                        }
                                        else
                                        {
                                            _4841 = 3;
                                        }
                                        if (_4877)
                                        {
                                            _4842 = -_4727.z;
                                        }
                                        else
                                        {
                                            _4842 = _4727.z;
                                        }
                                        _4843 = float3(-_4727.x, _4842, _4849);
                                    }
                                    else
                                    {
                                        bool _4862 = _4727.z >= 0.0f;
                                        if (_4862)
                                        {
                                            _4841 = 4;
                                        }
                                        else
                                        {
                                            _4841 = 5;
                                        }
                                        if (_4862)
                                        {
                                            _4842 = -_4727.x;
                                        }
                                        else
                                        {
                                            _4842 = _4727.x;
                                        }
                                        _4843 = float3(_4842, _4727.y, _4858);
                                    }
                                }
                                float4 _4968 = float4(_5695, _5695, _5695, _4643[3].x);
                                float _4909 = _4968.w;
                                float4 _4987 = float4(_5695, _5695, _5695, _4643[3].y);
                                float _4911 = _4987.w;
                                if (_4843.z < _4909)
                                {
                                    _4840 = true;
                                }
                                else
                                {
                                    _4840 = _4843.z > _4911;
                                }
                                if (_4840)
                                {
                                    _4839 = float3(0.0f, 0.0f, -1.0f);
                                    break;
                                }
                                float2 _4922 = float2(1.5f, 1.0f) / _4672;
                                _4839 = float3((clamp(((_4843.xy * float2(0.5f, -0.5f)) / _4843.z.xx) + 0.5f.xx, _4922, 1.0f.xx - _4922) + float2(float(_4841 - 3 * (_4841 / 3)), float(_4841 / 3))) * float2(0.3333333432674407958984375f, 0.5f), (_4911 / (_4911 - _4909)) * (1.0f - (_4909 / _4843.z)));
                                break;
                            } while(false);
                            _4660 = _4839;
                            if (_4839.z < 0.0f)
                            {
                                _4659 = 1.0f;
                                break;
                            }
                        }
                        else
                        {
                            float4 _4677 = mul(_4643, float4(input_worldPosition, 1.0f));
                            float _4679 = _4677.w;
                            _4660 = _4677.xyz / _4679.xxx;
                            if (_4679 <= 0.0f)
                            {
                                _4661 = true;
                            }
                            else
                            {
                                _4661 = abs(_4660.x) > 1.0f;
                            }
                            if (_4661)
                            {
                                _4661 = true;
                            }
                            else
                            {
                                _4661 = abs(_4660.y) > 1.0f;
                            }
                            if (_4661)
                            {
                                _4661 = true;
                            }
                            else
                            {
                                _4661 = _4660.z < 0.0f;
                            }
                            if (_4661)
                            {
                                _4661 = true;
                            }
                            else
                            {
                                _4661 = _4660.z > 1.0f;
                            }
                            if (_4661)
                            {
                                _4659 = 1.0f;
                                break;
                            }
                            float3 _4715 = _4660;
                            float2 _4719 = (_4715.xy * float2(0.5f, -0.5f)) + 0.5f.xx;
                            float3 _5666 = _4715;
                            _5666.x = _4719.x;
                            _5666.y = _4719.y;
                            _4660 = _5666;
                        }
                        if (draw_boundShadow.data[_2573].z == 3.0f)
                        {
                            _4662 = 1;
                        }
                        else
                        {
                            _4662 = 0;
                        }
                        int _4739 = -_4662;
                        int _4663 = _4739;
                        float _4664 = 0.0f;
                        for (;;)
                        {
                            if (!(_4663 <= _4662))
                            {
                                break;
                            }
                            int _4665 = _4739;
                            for (;;)
                            {
                                if (!(_4665 <= _4662))
                                {
                                    break;
                                }
                                float2 _4772 = draw_boundShadow.data[_2607].xy + (clamp((_4660.xy * _4672) + float2(float(_4665), float(_4663)), 0.5f.xx, _4672 - 0.5f.xx) / _4657);
                                float _4774 = _4772.y;
                                _4772.y = lerp(_4774, 1.0f - _4774, draw_options.z);
                                if ((_4660.z - draw_boundShadow.data[_2573].x) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _4772, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                                {
                                    _4667 = 1.0f;
                                }
                                else
                                {
                                    _4667 = 0.0f;
                                }
                                _4665++;
                                _4664 += _4667;
                                continue;
                            }
                            _4663++;
                            continue;
                        }
                        float _4807 = _4664;
                        if (_4662 == 1)
                        {
                            _4664 = 9.0f;
                        }
                        else
                        {
                            _4664 = 1.0f;
                        }
                        _4659 = 1.0f - ((draw_boundShadow.data[_2573].y * _4807) / _4664);
                        break;
                    } while(false);
                    occlusion_1 = occlusion * _4659;
                }
                else
                {
                    occlusion_1 = occlusion;
                }
            }
            float3 radiance = ((draw_environment.data[_2486].xyz * gain_1) * gain_1) * occlusion_1;
            float3 direction = rgb / _2468.xxx;
            if (draw_physical.x > 0.0f)
            {
                do
                {
                    float _5513 = max(dot(normal, direction), 0.0f);
                    if (_5513 <= 0.0f)
                    {
                        _5508 = 0.0f.xxx;
                        break;
                    }
                    float _5518 = max(dot(normal, eye), 0.001000000047497451305389404296875f);
                    float3 _5519 = eye + direction;
                    float3 _5523 = _5519 * rsqrt(max(dot(_5519, _5519), 9.9999999747524270787835121154785e-07f));
                    float _5525 = max(dot(normal, _5523), 0.0f);
                    float _5528 = max(roughness, 0.0900000035762786865234375f);
                    float _5531 = ((_5528 * _5528) * _5528) * _5528;
                    float _5535 = ((_5525 * _5525) * (_5531 - 1.0f)) + 1.0f;
                    float _5540 = 1.0f - _5531;
                    float3 _5554 = lerp(0.039999999105930328369140625f.xxx, albedo, metallic.xxx);
                    float3 _5559 = _5554 + ((1.0f.xxx - _5554) * pow(1.0f - clamp(dot(eye, _5523), 0.0f, 1.0f), 5.0f));
                    _5508 = (((((1.0f.xxx - _5559) * albedo) * (1.0f - metallic)) * 0.3183098733425140380859375f.xxx) + ((_5559 * (_5531 / ((3.1415927410125732421875f * _5535) * _5535))) * (0.5f / max((_5513 * sqrt(((_5518 * _5518) * _5540) + _5531)) + (_5518 * sqrt(((_5513 * _5513) * _5540) + _5531)), 9.9999997473787516355514526367188e-06f)))) * _5513;
                    break;
                } while(false);
                reflected += (radiance * _5508);
            }
            else
            {
                light += (radiance * max(dot(normal, direction), 0.0f));
            }
            radius++;
            continue;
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
        float3 _3014 = fogOffset / max(length(fogOffset), 9.9999999747524270787835121154785e-07f).xxx;
        float3 sun;
        if (draw_environment.data[3].y > 0.0f)
        {
            radius = 0;
            for (;;)
            {
                bool _222_ladder_break = false;
                do
                {
                    if (!(radius < int(draw_environment.data[0].w)))
                    {
                        sun = draw_environment.data[1].xyz;
                        _222_ladder_break = true;
                        break;
                    }
                    int _3029 = 2 * radius;
                    int _3030 = 4 + _3029;
                    if (draw_environment.data[_3030].w != 0.0f)
                    {
                        break;
                    }
                    if (length(draw_environment.data[22].xyz) > 0.0f)
                    {
                        sun = draw_environment.data[22].xyz;
                    }
                    else
                    {
                        sun = draw_environment.data[_3030].xyz;
                    }
                    float _3068 = draw_environment.data[3].z * draw_environment.data[3].z;
                    sun = draw_environment.data[1].xyz + (((draw_environment.data[5 + _3029].xyz * draw_environment.data[3].y) * (1.0f - _3068)) / pow(max((1.0f + _3068) - ((2.0f * draw_environment.data[3].z) * dot(_3014, normalize(sun))), 9.9999997473787516355514526367188e-05f), 1.5f).xxx);
                    _222_ladder_break = true;
                    break;
                } while(false);
                if (_222_ladder_break)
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
        entryPointParam_mesh3dFragment = float4(lerp(lerp(rgb, sun, (1.0f - exp((-fog) * fog)).xxx), draw_environment.data[20].xyz, (1.0f - exp((-localFog) * localFog)).xxx) * alpha, alpha);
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
    frag_main();
    SPIRV_Cross_Output stage_output;
    stage_output.entryPointParam_mesh3dFragment = entryPointParam_mesh3dFragment;
    return stage_output;
}
