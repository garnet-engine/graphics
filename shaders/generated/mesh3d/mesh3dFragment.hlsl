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

static float _5859;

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
    bool _3686 = false;
    do
    {
        if ((dot(draw_clipPlane.xyz, input_worldPosition) + draw_clipPlane.w) < 0.0f)
        {
            discard;
        }
        float2 _5730 = input_texcoord;
        float2 _5731 = input_texcoord1;
        float2 _5732 = input_texcoord2;
        float2 _5733 = input_texcoord3;
        float2 _3250;
        do
        {
            if (draw_material.w > 2.5f)
            {
                _3250 = _5733;
                break;
            }
            if (draw_material.w > 1.5f)
            {
                _3250 = _5732;
                break;
            }
            if (draw_material.w > 0.5f)
            {
                _3250 = _5731;
                break;
            }
            _3250 = _5730;
            break;
        } while(false);
        float3 _3276 = float3(_3250, 1.0f);
        float _3280 = dot(draw_uvU.xyz, _3276);
        float _3284 = dot(draw_uvV.xyz, _3276);
        float2 _3273;
        if (draw_options.y > 0.0f)
        {
            _3273 = float2(_3280, 1.0f - _3284);
        }
        else
        {
            _3273 = float2(_3280, _3284);
        }
        float4 _sampled = base.Sample(_base_sampler, _3273);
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
            float3 _438 = frac(float3(1.0f, 255.0f, 65025.0f) * clamp(gl_FragCoord.z, 0.0f, 0.999999940395355224609375f));
            float2 _444 = _438.xy - (_438.yz * 0.0039215688593685626983642578125f.xx);
            float3 _5789 = _438;
            _5789.x = _444.x;
            _5789.y = _444.y;
            entryPointParam_mesh3dFragment = float4(_5789, 1.0f);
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
            uint _3302_dummy_parameter;
            uint2 _3302 = spvTextureSize(sceneDepthImage, uint(0), _3302_dummy_parameter);
            float4 _sampled_1 = sceneDepthImage.Load(int3(int3(clamp(int2(floor(gl_FragCoord.xy)), int2(0, 0), int2(float2(float(_3302.x), float(_3302.y))) - int2(1, 1)), 0).xy, 0));
            float sceneD = _sampled_1.x;
            if (sceneD < 1.0f)
            {
                float2 _526 = ((gl_FragCoord.xy * draw_sceneDepthParams.xy) * 2.0f) - 1.0f.xx;
                _526.y = _526.y * draw_sceneDepthParams.w;
                float4 _540 = mul(draw_inverseViewProjection, float4(_526, sceneD, 1.0f));
                alpha *= smoothstep(0.0f, draw_sceneDepthParams.z, length((_540.xyz / _540.w.xxx) - input_worldPosition));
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
            float4 _5795 = texel;
            _5795.x = normal.x;
            _5795.y = normal.y;
            _5795.z = normal.z;
            texel = _5795;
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
            float _3329 = abs(draw_mapFlags.x) - 1.0f;
            float2 _5738 = input_texcoord;
            float2 _5739 = input_texcoord1;
            float2 _5740 = input_texcoord2;
            float2 _5741 = input_texcoord3;
            float2 _3331;
            do
            {
                if (_3329 > 2.5f)
                {
                    _3331 = _5741;
                    break;
                }
                if (_3329 > 1.5f)
                {
                    _3331 = _5740;
                    break;
                }
                if (_3329 > 0.5f)
                {
                    _3331 = _5739;
                    break;
                }
                _3331 = _5738;
                break;
            } while(false);
            float2 _3354;
            if (draw_mapFlags.x < 0.0f)
            {
                _3354 = float2(_3331.x, 1.0f - _3331.y);
            }
            else
            {
                _3354 = _3331;
            }
            float4 _sampled_2 = metallicRoughnessMap.Sample(_metallicRoughnessMap_sampler, _3354);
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
            float _3369 = abs(draw_mapFlags.y) - 1.0f;
            float2 _5746 = input_texcoord;
            float2 _5747 = input_texcoord1;
            float2 _5748 = input_texcoord2;
            float2 _5749 = input_texcoord3;
            float2 _3371;
            do
            {
                if (_3369 > 2.5f)
                {
                    _3371 = _5749;
                    break;
                }
                if (_3369 > 1.5f)
                {
                    _3371 = _5748;
                    break;
                }
                if (_3369 > 0.5f)
                {
                    _3371 = _5747;
                    break;
                }
                _3371 = _5746;
                break;
            } while(false);
            float2 _3394;
            if (draw_mapFlags.y < 0.0f)
            {
                _3394 = float2(_3371.x, 1.0f - _3371.y);
            }
            else
            {
                _3394 = _3371;
            }
            float4 _sampled_3 = normalMap.Sample(_normalMap_sampler, _3394);
            float3 _3408 = ddx(input_worldPosition);
            float3 _3415 = ddy(input_worldPosition);
            float3 _3412 = -_3415;
            float2 _3418 = ddx(_3371);
            float2 _3425 = ddy(_3371);
            float2 _3422 = -_3425;
            float3 _3427;
            do
            {
                float _3433 = _3418.x;
                float _3434 = _3422.y;
                float _3436 = _3418.y;
                float _3437 = _3422.x;
                float _3439 = (_3433 * _3434) - (_3436 * _3437);
                if (abs(_3439) < 9.999999717180685365747194737196e-10f)
                {
                    _3427 = normal;
                    break;
                }
                float _3492;
                if (_3439 > 0.0f)
                {
                    _3492 = 1.0f;
                }
                else
                {
                    if (_3439 < 0.0f)
                    {
                        _3492 = -1.0f;
                    }
                    else
                    {
                        _3492 = 0.0f;
                    }
                }
                float3 _3448 = ((_3408 * _3434) - (_3412 * _3436)) * _3492;
                float3 _3451 = _3448 - (normal * dot(normal, _3448));
                float _3452 = dot(_3451, _3451);
                if (_3452 < 9.9999999600419720025001879548654e-13f)
                {
                    _3427 = normal;
                    break;
                }
                float3 _3457 = _3451 * rsqrt(_3452);
                float3 _3458 = cross(normal, _3457);
                float _3428;
                if (dot(_3458, ((_3412 * _3433) - (_3408 * _3437)) * _3492) < 0.0f)
                {
                    _3428 = -1.0f;
                }
                else
                {
                    _3428 = 1.0f;
                }
                float3 _3472 = (_sampled_3.xyz * 2.0f) - 1.0f.xxx;
                float3 _3482 = ((_3457 * (_3472.x * draw_physical.w)) + ((_3458 * _3428) * (_3472.y * draw_physical.w))) + (normal * _3472.z);
                float3 _3429;
                if (dot(_3482, _3482) > 9.9999999600419720025001879548654e-13f)
                {
                    _3429 = normalize(_3482);
                }
                else
                {
                    _3429 = normal;
                }
                _3427 = _3429;
                break;
            } while(false);
            normal = _3427;
        }
        float ambientOcclusion;
        if (draw_mapFlags.z != 0.0f)
        {
            float _3507 = abs(draw_mapFlags.z) - 1.0f;
            float2 _5754 = input_texcoord;
            float2 _5755 = input_texcoord1;
            float2 _5756 = input_texcoord2;
            float2 _5757 = input_texcoord3;
            float2 _3509;
            do
            {
                if (_3507 > 2.5f)
                {
                    _3509 = _5757;
                    break;
                }
                if (_3507 > 1.5f)
                {
                    _3509 = _5756;
                    break;
                }
                if (_3507 > 0.5f)
                {
                    _3509 = _5755;
                    break;
                }
                _3509 = _5754;
                break;
            } while(false);
            float2 _3532;
            if (draw_mapFlags.z < 0.0f)
            {
                _3532 = float2(_3509.x, 1.0f - _3509.y);
            }
            else
            {
                _3532 = _3509;
            }
            ambientOcclusion = lerp(1.0f, occlusionMap.Sample(_occlusionMap_sampler, _3532).x, draw_emission.w);
        }
        else
        {
            ambientOcclusion = 1.0f;
        }
        float3 mappedEmission;
        if (draw_mapFlags.w != 0.0f)
        {
            float _3547 = abs(draw_mapFlags.w) - 1.0f;
            float2 _5762 = input_texcoord;
            float2 _5763 = input_texcoord1;
            float2 _5764 = input_texcoord2;
            float2 _5765 = input_texcoord3;
            float2 _3549;
            do
            {
                if (_3547 > 2.5f)
                {
                    _3549 = _5765;
                    break;
                }
                if (_3547 > 1.5f)
                {
                    _3549 = _5764;
                    break;
                }
                if (_3547 > 0.5f)
                {
                    _3549 = _5763;
                    break;
                }
                _3549 = _5762;
                break;
            } while(false);
            float2 _3572;
            if (draw_mapFlags.w < 0.0f)
            {
                _3572 = float2(_3549.x, 1.0f - _3549.y);
            }
            else
            {
                _3572 = _3549;
            }
            mappedEmission = draw_emission.xyz * emissiveMap.Sample(_emissiveMap_sampler, _3572).xyz;
        }
        else
        {
            mappedEmission = draw_emission.xyz;
        }
        float3 albedo = (texel.xyz * draw_tint.xyz) * input_vertexColor.xyz;
        int debugView = int(draw_options.w + 0.5f);
        if (debugView != 0)
        {
            float4 _3585;
            do
            {
                if (debugView == 1)
                {
                    _3585 = float4(0.819999992847442626953125f, 0.89999997615814208984375f, 1.0f, 1.0f);
                    break;
                }
                if (debugView == 2)
                {
                    _3585 = float4(albedo * alpha, alpha);
                    break;
                }
                if (debugView == 3)
                {
                    _3585 = float4((normal * 0.5f) + 0.5f.xxx, 1.0f);
                    break;
                }
                if (debugView == 4)
                {
                    float _3616 = exp(length(input_worldPosition - draw_environment.data[2].xyz) * (-0.039999999105930328369140625f));
                    _3585 = float4(_3616, _3616, _3616, 1.0f);
                    break;
                }
                if (debugView == 5)
                {
                    _3585 = float4(0.10999999940395355224609375f, 0.04500000178813934326171875f, 0.017999999225139617919921875f, 0.10999999940395355224609375f);
                    break;
                }
                float4x4 _3677 = transpose(float4x4(draw_cascadeShadow.data[0], draw_cascadeShadow.data[1], draw_cascadeShadow.data[2], draw_cascadeShadow.data[3]));
                float4x4 _3681 = transpose(float4x4(draw_cascadeShadow.data[4], draw_cascadeShadow.data[5], draw_cascadeShadow.data[6], draw_cascadeShadow.data[7]));
                float4x4 _3685 = transpose(float4x4(draw_cascadeShadow.data[8], draw_cascadeShadow.data[9], draw_cascadeShadow.data[10], draw_cascadeShadow.data[11]));
                _3686 = false;
                int _3687;
                do
                {
                    int _3698 = int(draw_cascadeShadow.data[13].x);
                    if (_3698 < 2)
                    {
                        _3686 = true;
                        _3687 = -1;
                        break;
                    }
                    int _3688 = 0;
                    float4x4 _3689;
                    bool _3690;
                    bool _3691;
                    bool _3692;
                    bool _3693;
                    for (;;)
                    {
                        if (!(_3688 < 3))
                        {
                            break;
                        }
                        if (_3688 >= _3698)
                        {
                            break;
                        }
                        if (_3688 == 0)
                        {
                            _3689 = _3677;
                        }
                        else
                        {
                            if (_3688 == 1)
                            {
                                _3689 = _3681;
                            }
                            else
                            {
                                _3689 = _3685;
                            }
                        }
                        float4 _3726 = mul(_3689, float4(input_worldPosition, 1.0f));
                        float _3728 = _3726.w;
                        float3 _3730 = _3726.xyz / _3728.xxx;
                        if (_3728 > 0.0f)
                        {
                            _3690 = abs(_3730.x) <= 1.0f;
                        }
                        else
                        {
                            _3690 = false;
                        }
                        if (_3690)
                        {
                            _3691 = abs(_3730.y) <= 1.0f;
                        }
                        else
                        {
                            _3691 = false;
                        }
                        if (_3691)
                        {
                            _3692 = _3730.z >= 0.0f;
                        }
                        else
                        {
                            _3692 = false;
                        }
                        if (_3692)
                        {
                            _3693 = _3730.z <= 1.0f;
                        }
                        else
                        {
                            _3693 = false;
                        }
                        if (_3693)
                        {
                            _3686 = true;
                            _3687 = _3688;
                            break;
                        }
                        _3688++;
                        continue;
                    }
                    if (_3686)
                    {
                        break;
                    }
                    _3686 = true;
                    _3687 = -1;
                    break;
                } while(false);
                float3 _3586;
                if (_3687 == 0)
                {
                    _3586 = float3(1.0f, 0.25f, 0.20000000298023223876953125f);
                }
                else
                {
                    if (_3687 == 1)
                    {
                        _3586 = float3(0.25f, 1.0f, 0.300000011920928955078125f);
                    }
                    else
                    {
                        if (_3687 == 2)
                        {
                            _3586 = float3(0.300000011920928955078125f, 0.449999988079071044921875f, 1.0f);
                        }
                        else
                        {
                            _3586 = 0.5f.xxx;
                        }
                    }
                }
                _3585 = float4(_3586 * ((dot(albedo, float3(0.2989999949932098388671875f, 0.58700001239776611328125f, 0.114000000059604644775390625f)) * 0.5f) + 0.5f), 1.0f);
                break;
            } while(false);
            entryPointParam_mesh3dFragment = _3585;
            break;
        }
        float3 toEye = draw_environment.data[2].xyz - input_worldPosition;
        float3 eye = toEye * rsqrt(max(dot(toEye, toEye), 9.9999999747524270787835121154785e-07f));
        float3 _3774 = normal * normal;
        float3 _3771;
        if (normal.x >= 0.0f)
        {
            _3771 = draw_diffuseProbe.data[0].xyz;
        }
        else
        {
            _3771 = draw_diffuseProbe.data[1].xyz;
        }
        float3 _3781 = _3771;
        if (normal.y >= 0.0f)
        {
            _3771 = draw_diffuseProbe.data[2].xyz;
        }
        else
        {
            _3771 = draw_diffuseProbe.data[3].xyz;
        }
        float3 _3789 = _3771;
        if (normal.z >= 0.0f)
        {
            _3771 = draw_diffuseProbe.data[4].xyz;
        }
        else
        {
            _3771 = draw_diffuseProbe.data[5].xyz;
        }
        float3 probe;
        float3 light;
        if (draw_lightmap.x != 0.0f)
        {
            float2 _5770 = input_texcoord;
            float2 _5771 = input_texcoord1;
            float2 _5772 = input_texcoord2;
            float2 _5773 = input_texcoord3;
            float _3834 = abs(draw_lightmap.x) - 1.0f;
            float2 _3836;
            do
            {
                if (_3834 > 2.5f)
                {
                    _3836 = _5773;
                    break;
                }
                if (_3834 > 1.5f)
                {
                    _3836 = _5772;
                    break;
                }
                if (_3834 > 0.5f)
                {
                    _3836 = _5771;
                    break;
                }
                _3836 = _5770;
                break;
            } while(false);
            float2 _3820 = (_3836 * draw_lightmapRect.xy) + draw_lightmapRect.zw;
            float2 _3859;
            if (draw_lightmap.x < 0.0f)
            {
                _3859 = float2(_3820.x, 1.0f - _3820.y);
            }
            else
            {
                _3859 = _3820;
            }
            probe = 0.0f.xxx;
            light = lightmapImage.Sample(_lightmapImage_sampler, _3859).xyz * draw_lightmap.y;
        }
        else
        {
            probe = ((_3781 * _3774.x) + (_3789 * _3774.y)) + (_3771 * _3774.z);
            light = draw_environment.data[0].xyz;
        }
        float3 reflected_1 = (((light + probe) * albedo) * (1.0f - metallic)) * ambientOcclusion;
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
            float3 _3871;
            if (dot(eye, eye) > 0.0f)
            {
                _3871 = normalize(reflect(-eye, normal));
            }
            else
            {
                _3871 = normal;
            }
            float3 _3872;
            if (abs(_3871.y) < 0.89999997615814208984375f)
            {
                _3872 = float3(0.0f, 1.0f, 0.0f);
            }
            else
            {
                _3872 = float3(1.0f, 0.0f, 0.0f);
            }
            float3 _3893 = normalize(cross(_3872, _3871));
            float _3896 = roughness * roughness;
            float _3968 = acos(clamp(_3871.y, -1.0f, 1.0f)) * 0.3183098733425140380859375f;
            float3 _3903 = _3893 * _3896;
            float3 _3906 = normalize(_3871 + _3903);
            float _3982 = acos(clamp(_3906.y, -1.0f, 1.0f)) * 0.3183098733425140380859375f;
            float3 _3914 = normalize(_3871 - _3903);
            float _3996 = acos(clamp(_3914.y, -1.0f, 1.0f)) * 0.3183098733425140380859375f;
            float3 _3921 = cross(_3871, _3893) * _3896;
            float3 _3924 = normalize(_3871 + _3921);
            float _4010 = acos(clamp(_3924.y, -1.0f, 1.0f)) * 0.3183098733425140380859375f;
            float3 _3933 = normalize(_3871 - _3921);
            float _4024 = acos(clamp(_3933.y, -1.0f, 1.0f)) * 0.3183098733425140380859375f;
            float3 _3941 = lerp(0.039999999105930328369140625f.xxx, albedo, metallic.xxx);
            float3 _3956 = lerp(specularImage.Sample(_specularImage_sampler, float2(frac(atan2(_3871.z, _3871.x) * 0.15915493667125701904296875f), lerp(_3968, 1.0f - _3968, draw_environment.data[21].w))).xyz, (((specularImage.Sample(_specularImage_sampler, float2(frac(atan2(_3906.z, _3906.x) * 0.15915493667125701904296875f), lerp(_3982, 1.0f - _3982, draw_environment.data[21].w))).xyz + specularImage.Sample(_specularImage_sampler, float2(frac(atan2(_3914.z, _3914.x) * 0.15915493667125701904296875f), lerp(_3996, 1.0f - _3996, draw_environment.data[21].w))).xyz) + specularImage.Sample(_specularImage_sampler, float2(frac(atan2(_3924.z, _3924.x) * 0.15915493667125701904296875f), lerp(_4010, 1.0f - _4010, draw_environment.data[21].w))).xyz) + specularImage.Sample(_specularImage_sampler, float2(frac(atan2(_3933.z, _3933.x) * 0.15915493667125701904296875f), lerp(_4024, 1.0f - _4024, draw_environment.data[21].w))).xyz) * 0.25f, (_3896 * 0.800000011920928955078125f).xxx) * (_3941 + ((max((1.0f - roughness).xxx, _3941) - _3941) * pow(1.0f - max(dot(normal, eye), 0.0f), 5.0f)));
            reflected = reflected_1 + ((_3956 * draw_environment.data[21].z) * ambientOcclusion);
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
        bool _36;
        float blocked;
        int radius;
        if (draw_shadow.w == 2.0f)
        {
            float3 _1625 = input_worldPosition - float4(draw_shadowView[0].w, draw_shadowView[1].w, draw_shadowView[2].w, _5859).xyz;
            uint _4604_dummy_parameter;
            uint2 _4604 = spvTextureSize(shadowImage, uint(0), _4604_dummy_parameter);
            float3 _4613;
            do
            {
                float3 _4621 = abs(_1625);
                float _4622 = _4621.x;
                float _4623 = _4621.y;
                bool _4614;
                if (_4622 >= _4623)
                {
                    _4614 = _4622 >= _4621.z;
                }
                else
                {
                    _4614 = false;
                }
                int _4615;
                float _4616;
                float3 _4617;
                if (_4614)
                {
                    bool _4668 = _1625.x >= 0.0f;
                    if (_4668)
                    {
                        _4615 = 0;
                    }
                    else
                    {
                        _4615 = 1;
                    }
                    if (_4668)
                    {
                        _4616 = _1625.z;
                    }
                    else
                    {
                        _4616 = -_1625.z;
                    }
                    _4617 = float3(_4616, _1625.y, _4622);
                }
                else
                {
                    float _4632 = _4621.z;
                    if (_4623 >= _4632)
                    {
                        bool _4651 = _1625.y >= 0.0f;
                        if (_4651)
                        {
                            _4615 = 2;
                        }
                        else
                        {
                            _4615 = 3;
                        }
                        if (_4651)
                        {
                            _4616 = -_1625.z;
                        }
                        else
                        {
                            _4616 = _1625.z;
                        }
                        _4617 = float3(-_1625.x, _4616, _4623);
                    }
                    else
                    {
                        bool _4636 = _1625.z >= 0.0f;
                        if (_4636)
                        {
                            _4615 = 4;
                        }
                        else
                        {
                            _4615 = 5;
                        }
                        if (_4636)
                        {
                            _4616 = -_1625.x;
                        }
                        else
                        {
                            _4616 = _1625.x;
                        }
                        _4617 = float3(_4616, _1625.y, _4632);
                    }
                }
                float4 _4742 = float4(_5859, _5859, _5859, draw_shadowView[3].x);
                float _4683 = _4742.w;
                float4 _4761 = float4(_5859, _5859, _5859, draw_shadowView[3].y);
                float _4685 = _4761.w;
                if (_4617.z < _4683)
                {
                    _4614 = true;
                }
                else
                {
                    _4614 = _4617.z > _4685;
                }
                if (_4614)
                {
                    _4613 = float3(0.0f, 0.0f, -1.0f);
                    break;
                }
                float2 _4696 = float2(1.5f, 1.0f) / float2(float(_4604.x), float(_4604.y));
                _4613 = float3((clamp(((_4617.xy * float2(0.5f, -0.5f)) / _4617.z.xx) + 0.5f.xx, _4696, 1.0f.xx - _4696) + float2(float(_4615 - 3 * (_4615 / 3)), float(_4615 / 3))) * float2(0.3333333432674407958984375f, 0.5f), (_4685 / (_4685 - _4683)) * (1.0f - (_4683 / _4617.z)));
                break;
            } while(false);
            float2 _41;
            if (draw_options.z > 0.0f)
            {
                _41 = float2(_4613.x, 1.0f - _4613.y);
            }
            else
            {
                _41 = _4613.xy;
            }
            if ((_4613.z - draw_shadow.x) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _41, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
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
                float4x4 _4108 = transpose(float4x4(draw_cascadeShadow.data[0], draw_cascadeShadow.data[1], draw_cascadeShadow.data[2], draw_cascadeShadow.data[3]));
                float4x4 _4112 = transpose(float4x4(draw_cascadeShadow.data[4], draw_cascadeShadow.data[5], draw_cascadeShadow.data[6], draw_cascadeShadow.data[7]));
                float4x4 _4116 = transpose(float4x4(draw_cascadeShadow.data[8], draw_cascadeShadow.data[9], draw_cascadeShadow.data[10], draw_cascadeShadow.data[11]));
                uint _4123_dummy_parameter;
                uint2 _4123 = spvTextureSize(shadowImage, uint(0), _4123_dummy_parameter);
                float2 _4130 = float2(float(_4123.x), float(_4123.y));
                float _4132;
                do
                {
                    int _4146 = int(draw_cascadeShadow.data[13].x);
                    if (_4146 < 2)
                    {
                        _4132 = 1.0f;
                        break;
                    }
                    int _4133 = 0;
                    int _4134;
                    float4x4 _4135;
                    bool _4136;
                    float _4137;
                    bool _4138;
                    bool _4139;
                    bool _4140;
                    for (;;)
                    {
                        if (!(_4133 < 3))
                        {
                            _4134 = -1;
                            _4137 = 0.0f;
                            break;
                        }
                        if (_4133 >= _4146)
                        {
                            _4134 = -1;
                            _4137 = 0.0f;
                            break;
                        }
                        if (_4133 == 0)
                        {
                            _4135 = _4108;
                        }
                        else
                        {
                            if (_4133 == 1)
                            {
                                _4135 = _4112;
                            }
                            else
                            {
                                _4135 = _4116;
                            }
                        }
                        float4 _4174 = mul(_4135, float4(input_worldPosition, 1.0f));
                        float _4176 = _4174.w;
                        float3 _4178 = _4174.xyz / _4176.xxx;
                        if (_4176 > 0.0f)
                        {
                            _4136 = abs(_4178.x) <= 1.0f;
                        }
                        else
                        {
                            _4136 = false;
                        }
                        if (_4136)
                        {
                            _4138 = abs(_4178.y) <= 1.0f;
                        }
                        else
                        {
                            _4138 = false;
                        }
                        if (_4138)
                        {
                            _4139 = _4178.z >= 0.0f;
                        }
                        else
                        {
                            _4139 = false;
                        }
                        if (_4139)
                        {
                            _4140 = _4178.z <= 1.0f;
                        }
                        else
                        {
                            _4140 = false;
                        }
                        if (_4140)
                        {
                            _4134 = _4133;
                            _4137 = max(abs(_4178.x), abs(_4178.y));
                            break;
                        }
                        _4133++;
                        continue;
                    }
                    if (_4134 < 0)
                    {
                        _4132 = 1.0f;
                        break;
                    }
                    float _4226 = draw_cascadeShadow.data[14].z / float(_4146);
                    bool _4228 = draw_cascadeShadow.data[13].w > 0.5f;
                    if (_4134 == 0)
                    {
                        _4135 = _4108;
                    }
                    else
                    {
                        if (_4134 == 1)
                        {
                            _4135 = _4112;
                        }
                        else
                        {
                            _4135 = _4116;
                        }
                    }
                    float4 _4246 = float4(draw_cascadeShadow.data[14].x + (float(_4134) * _4226), draw_cascadeShadow.data[14].y, _4226, draw_cascadeShadow.data[14].w);
                    float _4284;
                    do
                    {
                        float4 _4297 = mul(_4135, float4(input_worldPosition, 1.0f));
                        float _4299 = _4297.w;
                        float3 _4285 = _4297.xyz / _4299.xxx;
                        bool _4286;
                        if (_4299 <= 0.0f)
                        {
                            _4286 = true;
                        }
                        else
                        {
                            _4286 = abs(_4285.x) > 1.0f;
                        }
                        if (_4286)
                        {
                            _4286 = true;
                        }
                        else
                        {
                            _4286 = abs(_4285.y) > 1.0f;
                        }
                        if (_4286)
                        {
                            _4286 = true;
                        }
                        else
                        {
                            _4286 = _4285.z < 0.0f;
                        }
                        if (_4286)
                        {
                            _4286 = true;
                        }
                        else
                        {
                            _4286 = _4285.z > 1.0f;
                        }
                        if (_4286)
                        {
                            _4284 = 1.0f;
                            break;
                        }
                        float3 _4335 = _4285;
                        float2 _4339 = (_4335.xy * float2(0.5f, -0.5f)) + 0.5f.xx;
                        float3 _5802 = _4335;
                        _5802.x = _4339.x;
                        _5802.y = _4339.y;
                        _4285 = _5802;
                        float2 _4345 = _4246.zw * _4130;
                        int _4287;
                        if (_4228)
                        {
                            _4287 = 1;
                        }
                        else
                        {
                            _4287 = 0;
                        }
                        int _4350 = -_4287;
                        int _4288 = _4350;
                        float _4289 = 0.0f;
                        float _4292;
                        for (;;)
                        {
                            if (!(_4288 <= _4287))
                            {
                                break;
                            }
                            int _4290 = _4350;
                            for (;;)
                            {
                                if (!(_4290 <= _4287))
                                {
                                    break;
                                }
                                float2 _4383 = _4246.xy + (clamp((_4285.xy * _4345) + float2(float(_4290), float(_4288)), 0.5f.xx, _4345 - 0.5f.xx) / _4130);
                                float _4385 = _4383.y;
                                _4383.y = lerp(_4385, 1.0f - _4385, draw_options.z);
                                if ((_4285.z - draw_cascadeShadow.data[13].y) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _4383, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                                {
                                    _4292 = 1.0f;
                                }
                                else
                                {
                                    _4292 = 0.0f;
                                }
                                _4290++;
                                _4289 += _4292;
                                continue;
                            }
                            _4288++;
                            continue;
                        }
                        float _4416 = _4289;
                        if (_4287 == 1)
                        {
                            _4289 = 9.0f;
                        }
                        else
                        {
                            _4289 = 1.0f;
                        }
                        _4284 = 1.0f - ((draw_cascadeShadow.data[13].z * _4416) / _4289);
                        break;
                    } while(false);
                    if (draw_cascadeShadow.data[12].w > 0.0f)
                    {
                        _4136 = (_4134 + 1) < _4146;
                    }
                    else
                    {
                        _4136 = false;
                    }
                    if (_4136)
                    {
                        float _4263 = smoothstep(1.0f - draw_cascadeShadow.data[12].w, 1.0f, _4137);
                        if (_4263 > 0.0f)
                        {
                            int _4267 = _4134 + 1;
                            float4x4 _4141;
                            if (_4267 == 1)
                            {
                                _4141 = _4112;
                            }
                            else
                            {
                                _4141 = _4116;
                            }
                            float4 _4275 = float4(draw_cascadeShadow.data[14].x + (float(_4267) * _4226), draw_cascadeShadow.data[14].y, _4226, draw_cascadeShadow.data[14].w);
                            float _4432;
                            do
                            {
                                float4 _4445 = mul(_4141, float4(input_worldPosition, 1.0f));
                                float _4447 = _4445.w;
                                float3 _4433 = _4445.xyz / _4447.xxx;
                                bool _4434;
                                if (_4447 <= 0.0f)
                                {
                                    _4434 = true;
                                }
                                else
                                {
                                    _4434 = abs(_4433.x) > 1.0f;
                                }
                                if (_4434)
                                {
                                    _4434 = true;
                                }
                                else
                                {
                                    _4434 = abs(_4433.y) > 1.0f;
                                }
                                if (_4434)
                                {
                                    _4434 = true;
                                }
                                else
                                {
                                    _4434 = _4433.z < 0.0f;
                                }
                                if (_4434)
                                {
                                    _4434 = true;
                                }
                                else
                                {
                                    _4434 = _4433.z > 1.0f;
                                }
                                if (_4434)
                                {
                                    _4432 = 1.0f;
                                    break;
                                }
                                float3 _4483 = _4433;
                                float2 _4487 = (_4483.xy * float2(0.5f, -0.5f)) + 0.5f.xx;
                                float3 _5808 = _4483;
                                _5808.x = _4487.x;
                                _5808.y = _4487.y;
                                _4433 = _5808;
                                float2 _4493 = _4275.zw * _4130;
                                int _4435;
                                if (_4228)
                                {
                                    _4435 = 1;
                                }
                                else
                                {
                                    _4435 = 0;
                                }
                                int _4498 = -_4435;
                                int _4436 = _4498;
                                float _4437 = 0.0f;
                                float _4440;
                                for (;;)
                                {
                                    if (!(_4436 <= _4435))
                                    {
                                        break;
                                    }
                                    int _4438 = _4498;
                                    for (;;)
                                    {
                                        if (!(_4438 <= _4435))
                                        {
                                            break;
                                        }
                                        float2 _4531 = _4275.xy + (clamp((_4433.xy * _4493) + float2(float(_4438), float(_4436)), 0.5f.xx, _4493 - 0.5f.xx) / _4130);
                                        float _4533 = _4531.y;
                                        _4531.y = lerp(_4533, 1.0f - _4533, draw_options.z);
                                        if ((_4433.z - draw_cascadeShadow.data[13].y) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _4531, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                                        {
                                            _4440 = 1.0f;
                                        }
                                        else
                                        {
                                            _4440 = 0.0f;
                                        }
                                        _4438++;
                                        _4437 += _4440;
                                        continue;
                                    }
                                    _4436++;
                                    continue;
                                }
                                float _4564 = _4437;
                                if (_4435 == 1)
                                {
                                    _4437 = 9.0f;
                                }
                                else
                                {
                                    _4437 = 1.0f;
                                }
                                _4432 = 1.0f - ((draw_cascadeShadow.data[13].z * _4564) / _4437);
                                break;
                            } while(false);
                            _4132 = lerp(_4284, _4432, _4263);
                            break;
                        }
                    }
                    _4132 = _4284;
                    break;
                } while(false);
                blocked = _4132;
            }
            else
            {
                if (directionalShadow)
                {
                    float4 _2364 = mul(draw_shadowView, float4(input_worldPosition, 1.0f));
                    float _2366 = _2364.w;
                    float3 q = _2364.xyz / _2366.xxx;
                    if (_2366 > 0.0f)
                    {
                        float2 _2372 = abs(q.xy);
                        _36 = all(bool2(_2372.x <= 1.0f.xx.x, _2372.y <= 1.0f.xx.y));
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
                        float2 _4033 = (q.xy * float2(0.5f, -0.5f)) + 0.5f.xx;
                        float2 _4028;
                        if (draw_options.z > 0.0f)
                        {
                            _4028 = float2(_4033.x, 1.0f - _4033.y);
                        }
                        else
                        {
                            _4028 = _4033;
                        }
                        uint _4052_dummy_parameter;
                        uint2 _4052 = spvTextureSize(shadowImage, uint(0), _4052_dummy_parameter);
                        float2 _2429 = 1.0f.xx / float2(float(_4052.x), float(_4052.y));
                        if (draw_shadow.w == 3.0f)
                        {
                            radius = 1;
                        }
                        else
                        {
                            radius = 0;
                        }
                        int _2439 = -radius;
                        int y = _2439;
                        blocked = 0.0f;
                        for (;;)
                        {
                            if (!(y <= radius))
                            {
                                break;
                            }
                            int x = _2439;
                            for (;;)
                            {
                                if (!(x <= radius))
                                {
                                    break;
                                }
                                if ((q.z - draw_shadow.x) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _4028 + (float2(float(x), float(y)) * _2429), 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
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
        float3 rgb;
        float gain;
        bool caster;
        bool _47;
        float occlusion;
        float occlusion_1;
        float _4765;
        float _4815;
        float3 _4816;
        bool _4817;
        int _4818;
        float _4823;
        float3 _4995;
        bool _4996;
        int _4997;
        float _4998;
        float3 _4999;
        float _5216;
        int _5218;
        float4x4 _5219;
        bool _5220;
        float _5221;
        bool _5222;
        bool _5223;
        bool _5224;
        float4x4 _5225;
        float _5368;
        bool _5370;
        int _5371;
        float _5376;
        float _5516;
        bool _5518;
        int _5519;
        float _5524;
        float3 _5664;
        for (;;)
        {
            if (!(radius < int(draw_environment.data[0].w)))
            {
                break;
            }
            int _2522 = 2 * radius;
            int _2523 = 4 + _2522;
            bool _2527 = draw_environment.data[_2523].w > 0.0f;
            if (_2527)
            {
                rgb = draw_environment.data[_2523].xyz - input_worldPosition;
            }
            else
            {
                rgb = draw_environment.data[_2523].xyz;
            }
            float _2538 = max(length(rgb), 9.9999999747524270787835121154785e-07f);
            if (_2527)
            {
                gain = max(1.0f - (_2538 / draw_environment.data[_2523].w), 0.0f);
            }
            else
            {
                gain = 1.0f;
            }
            int _2556 = 5 + _2522;
            if (dot(draw_spotCones.data[radius].xyz, draw_spotCones.data[radius].xyz) > 0.0f)
            {
                _4765 = smoothstep(draw_spotCones.data[radius].w, draw_environment.data[_2556].w, dot(-(rgb / _2538.xxx), draw_spotCones.data[radius].xyz));
            }
            else
            {
                _4765 = 1.0f;
            }
            float gain_1 = gain * _4765;
            if (directionalShadow)
            {
                _36 = draw_environment.data[_2523].w == 0.0f;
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
                    caster = _2527;
                }
                else
                {
                    caster = false;
                }
                if (caster)
                {
                    _47 = length(draw_environment.data[_2523].xyz - float4(draw_shadowView[0].w, draw_shadowView[1].w, draw_shadowView[2].w, _5859).xyz) < 9.9999997473787516355514526367188e-05f;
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
            int _2643 = slot + 5;
            if (draw_boundShadow.data[_2643].z == 4.0f)
            {
                _47 = true;
            }
            else
            {
                _47 = draw_boundShadow.data[_2643].z == 5.0f;
            }
            if (_47)
            {
                float4x4 _5192 = transpose(float4x4(draw_cascadeShadow.data[0], draw_cascadeShadow.data[1], draw_cascadeShadow.data[2], draw_cascadeShadow.data[3]));
                float4x4 _5196 = transpose(float4x4(draw_cascadeShadow.data[4], draw_cascadeShadow.data[5], draw_cascadeShadow.data[6], draw_cascadeShadow.data[7]));
                float4x4 _5200 = transpose(float4x4(draw_cascadeShadow.data[8], draw_cascadeShadow.data[9], draw_cascadeShadow.data[10], draw_cascadeShadow.data[11]));
                uint _5207_dummy_parameter;
                uint2 _5207 = spvTextureSize(shadowImage, uint(0), _5207_dummy_parameter);
                float2 _5214 = float2(float(_5207.x), float(_5207.y));
                do
                {
                    int _5230 = int(draw_cascadeShadow.data[13].x);
                    if (_5230 < 2)
                    {
                        _5216 = 1.0f;
                        break;
                    }
                    int _5217 = 0;
                    for (;;)
                    {
                        if (!(_5217 < 3))
                        {
                            _5218 = -1;
                            _5221 = 0.0f;
                            break;
                        }
                        if (_5217 >= _5230)
                        {
                            _5218 = -1;
                            _5221 = 0.0f;
                            break;
                        }
                        if (_5217 == 0)
                        {
                            _5219 = _5192;
                        }
                        else
                        {
                            if (_5217 == 1)
                            {
                                _5219 = _5196;
                            }
                            else
                            {
                                _5219 = _5200;
                            }
                        }
                        float4 _5258 = mul(_5219, float4(input_worldPosition, 1.0f));
                        float _5260 = _5258.w;
                        float3 _5262 = _5258.xyz / _5260.xxx;
                        if (_5260 > 0.0f)
                        {
                            _5220 = abs(_5262.x) <= 1.0f;
                        }
                        else
                        {
                            _5220 = false;
                        }
                        if (_5220)
                        {
                            _5222 = abs(_5262.y) <= 1.0f;
                        }
                        else
                        {
                            _5222 = false;
                        }
                        if (_5222)
                        {
                            _5223 = _5262.z >= 0.0f;
                        }
                        else
                        {
                            _5223 = false;
                        }
                        if (_5223)
                        {
                            _5224 = _5262.z <= 1.0f;
                        }
                        else
                        {
                            _5224 = false;
                        }
                        if (_5224)
                        {
                            _5218 = _5217;
                            _5221 = max(abs(_5262.x), abs(_5262.y));
                            break;
                        }
                        _5217++;
                        continue;
                    }
                    if (_5218 < 0)
                    {
                        _5216 = 1.0f;
                        break;
                    }
                    float _5310 = draw_cascadeShadow.data[14].z / float(_5230);
                    bool _5312 = draw_cascadeShadow.data[13].w > 0.5f;
                    if (_5218 == 0)
                    {
                        _5219 = _5192;
                    }
                    else
                    {
                        if (_5218 == 1)
                        {
                            _5219 = _5196;
                        }
                        else
                        {
                            _5219 = _5200;
                        }
                    }
                    float4 _5330 = float4(draw_cascadeShadow.data[14].x + (float(_5218) * _5310), draw_cascadeShadow.data[14].y, _5310, draw_cascadeShadow.data[14].w);
                    do
                    {
                        float4 _5381 = mul(_5219, float4(input_worldPosition, 1.0f));
                        float _5383 = _5381.w;
                        float3 _5369 = _5381.xyz / _5383.xxx;
                        if (_5383 <= 0.0f)
                        {
                            _5370 = true;
                        }
                        else
                        {
                            _5370 = abs(_5369.x) > 1.0f;
                        }
                        if (_5370)
                        {
                            _5370 = true;
                        }
                        else
                        {
                            _5370 = abs(_5369.y) > 1.0f;
                        }
                        if (_5370)
                        {
                            _5370 = true;
                        }
                        else
                        {
                            _5370 = _5369.z < 0.0f;
                        }
                        if (_5370)
                        {
                            _5370 = true;
                        }
                        else
                        {
                            _5370 = _5369.z > 1.0f;
                        }
                        if (_5370)
                        {
                            _5368 = 1.0f;
                            break;
                        }
                        float3 _5419 = _5369;
                        float2 _5423 = (_5419.xy * float2(0.5f, -0.5f)) + 0.5f.xx;
                        float3 _5848 = _5419;
                        _5848.x = _5423.x;
                        _5848.y = _5423.y;
                        _5369 = _5848;
                        float2 _5429 = _5330.zw * _5214;
                        if (_5312)
                        {
                            _5371 = 1;
                        }
                        else
                        {
                            _5371 = 0;
                        }
                        int _5434 = -_5371;
                        int _5372 = _5434;
                        float _5373 = 0.0f;
                        for (;;)
                        {
                            if (!(_5372 <= _5371))
                            {
                                break;
                            }
                            int _5374 = _5434;
                            for (;;)
                            {
                                if (!(_5374 <= _5371))
                                {
                                    break;
                                }
                                float2 _5467 = _5330.xy + (clamp((_5369.xy * _5429) + float2(float(_5374), float(_5372)), 0.5f.xx, _5429 - 0.5f.xx) / _5214);
                                float _5469 = _5467.y;
                                _5467.y = lerp(_5469, 1.0f - _5469, draw_options.z);
                                if ((_5369.z - draw_cascadeShadow.data[13].y) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _5467, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                                {
                                    _5376 = 1.0f;
                                }
                                else
                                {
                                    _5376 = 0.0f;
                                }
                                _5374++;
                                _5373 += _5376;
                                continue;
                            }
                            _5372++;
                            continue;
                        }
                        float _5500 = _5373;
                        if (_5371 == 1)
                        {
                            _5373 = 9.0f;
                        }
                        else
                        {
                            _5373 = 1.0f;
                        }
                        _5368 = 1.0f - ((draw_cascadeShadow.data[13].z * _5500) / _5373);
                        break;
                    } while(false);
                    if (draw_cascadeShadow.data[12].w > 0.0f)
                    {
                        _5220 = (_5218 + 1) < _5230;
                    }
                    else
                    {
                        _5220 = false;
                    }
                    if (_5220)
                    {
                        float _5347 = smoothstep(1.0f - draw_cascadeShadow.data[12].w, 1.0f, _5221);
                        if (_5347 > 0.0f)
                        {
                            int _5351 = _5218 + 1;
                            if (_5351 == 1)
                            {
                                _5225 = _5196;
                            }
                            else
                            {
                                _5225 = _5200;
                            }
                            float4 _5359 = float4(draw_cascadeShadow.data[14].x + (float(_5351) * _5310), draw_cascadeShadow.data[14].y, _5310, draw_cascadeShadow.data[14].w);
                            do
                            {
                                float4 _5529 = mul(_5225, float4(input_worldPosition, 1.0f));
                                float _5531 = _5529.w;
                                float3 _5517 = _5529.xyz / _5531.xxx;
                                if (_5531 <= 0.0f)
                                {
                                    _5518 = true;
                                }
                                else
                                {
                                    _5518 = abs(_5517.x) > 1.0f;
                                }
                                if (_5518)
                                {
                                    _5518 = true;
                                }
                                else
                                {
                                    _5518 = abs(_5517.y) > 1.0f;
                                }
                                if (_5518)
                                {
                                    _5518 = true;
                                }
                                else
                                {
                                    _5518 = _5517.z < 0.0f;
                                }
                                if (_5518)
                                {
                                    _5518 = true;
                                }
                                else
                                {
                                    _5518 = _5517.z > 1.0f;
                                }
                                if (_5518)
                                {
                                    _5516 = 1.0f;
                                    break;
                                }
                                float3 _5567 = _5517;
                                float2 _5571 = (_5567.xy * float2(0.5f, -0.5f)) + 0.5f.xx;
                                float3 _5854 = _5567;
                                _5854.x = _5571.x;
                                _5854.y = _5571.y;
                                _5517 = _5854;
                                float2 _5577 = _5359.zw * _5214;
                                if (_5312)
                                {
                                    _5519 = 1;
                                }
                                else
                                {
                                    _5519 = 0;
                                }
                                int _5582 = -_5519;
                                int _5520 = _5582;
                                float _5521 = 0.0f;
                                for (;;)
                                {
                                    if (!(_5520 <= _5519))
                                    {
                                        break;
                                    }
                                    int _5522 = _5582;
                                    for (;;)
                                    {
                                        if (!(_5522 <= _5519))
                                        {
                                            break;
                                        }
                                        float2 _5615 = _5359.xy + (clamp((_5517.xy * _5577) + float2(float(_5522), float(_5520)), 0.5f.xx, _5577 - 0.5f.xx) / _5214);
                                        float _5617 = _5615.y;
                                        _5615.y = lerp(_5617, 1.0f - _5617, draw_options.z);
                                        if ((_5517.z - draw_cascadeShadow.data[13].y) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _5615, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                                        {
                                            _5524 = 1.0f;
                                        }
                                        else
                                        {
                                            _5524 = 0.0f;
                                        }
                                        _5522++;
                                        _5521 += _5524;
                                        continue;
                                    }
                                    _5520++;
                                    continue;
                                }
                                float _5648 = _5521;
                                if (_5519 == 1)
                                {
                                    _5521 = 9.0f;
                                }
                                else
                                {
                                    _5521 = 1.0f;
                                }
                                _5516 = 1.0f - ((draw_cascadeShadow.data[13].z * _5648) / _5521);
                                break;
                            } while(false);
                            _5216 = lerp(_5368, _5516, _5347);
                            break;
                        }
                    }
                    _5216 = _5368;
                    break;
                } while(false);
                occlusion_1 = occlusion * _5216;
            }
            else
            {
                if (draw_boundShadow.data[_2643].z > 0.0f)
                {
                    float4x4 _4799 = transpose(float4x4(draw_boundShadow.data[slot], draw_boundShadow.data[slot + 1], draw_boundShadow.data[slot + 2], draw_boundShadow.data[slot + 3]));
                    int _2677 = slot + 4;
                    uint _4806_dummy_parameter;
                    uint2 _4806 = spvTextureSize(shadowImage, uint(0), _4806_dummy_parameter);
                    float2 _4813 = float2(float(_4806.x), float(_4806.y));
                    do
                    {
                        float2 _4828 = draw_boundShadow.data[_2677].zw * _4813;
                        if (draw_boundShadow.data[_2643].z == 2.0f)
                        {
                            float3 _4883 = input_worldPosition - float4(_4799[0].w, _4799[1].w, _4799[2].w, _5859).xyz;
                            do
                            {
                                float3 _5003 = abs(_4883);
                                float _5004 = _5003.x;
                                float _5005 = _5003.y;
                                if (_5004 >= _5005)
                                {
                                    _4996 = _5004 >= _5003.z;
                                }
                                else
                                {
                                    _4996 = false;
                                }
                                if (_4996)
                                {
                                    bool _5050 = _4883.x >= 0.0f;
                                    if (_5050)
                                    {
                                        _4997 = 0;
                                    }
                                    else
                                    {
                                        _4997 = 1;
                                    }
                                    if (_5050)
                                    {
                                        _4998 = _4883.z;
                                    }
                                    else
                                    {
                                        _4998 = -_4883.z;
                                    }
                                    _4999 = float3(_4998, _4883.y, _5004);
                                }
                                else
                                {
                                    float _5014 = _5003.z;
                                    if (_5005 >= _5014)
                                    {
                                        bool _5033 = _4883.y >= 0.0f;
                                        if (_5033)
                                        {
                                            _4997 = 2;
                                        }
                                        else
                                        {
                                            _4997 = 3;
                                        }
                                        if (_5033)
                                        {
                                            _4998 = -_4883.z;
                                        }
                                        else
                                        {
                                            _4998 = _4883.z;
                                        }
                                        _4999 = float3(-_4883.x, _4998, _5005);
                                    }
                                    else
                                    {
                                        bool _5018 = _4883.z >= 0.0f;
                                        if (_5018)
                                        {
                                            _4997 = 4;
                                        }
                                        else
                                        {
                                            _4997 = 5;
                                        }
                                        if (_5018)
                                        {
                                            _4998 = -_4883.x;
                                        }
                                        else
                                        {
                                            _4998 = _4883.x;
                                        }
                                        _4999 = float3(_4998, _4883.y, _5014);
                                    }
                                }
                                float4 _5124 = float4(_5859, _5859, _5859, _4799[3].x);
                                float _5065 = _5124.w;
                                float4 _5143 = float4(_5859, _5859, _5859, _4799[3].y);
                                float _5067 = _5143.w;
                                if (_4999.z < _5065)
                                {
                                    _4996 = true;
                                }
                                else
                                {
                                    _4996 = _4999.z > _5067;
                                }
                                if (_4996)
                                {
                                    _4995 = float3(0.0f, 0.0f, -1.0f);
                                    break;
                                }
                                float2 _5078 = float2(1.5f, 1.0f) / _4828;
                                _4995 = float3((clamp(((_4999.xy * float2(0.5f, -0.5f)) / _4999.z.xx) + 0.5f.xx, _5078, 1.0f.xx - _5078) + float2(float(_4997 - 3 * (_4997 / 3)), float(_4997 / 3))) * float2(0.3333333432674407958984375f, 0.5f), (_5067 / (_5067 - _5065)) * (1.0f - (_5065 / _4999.z)));
                                break;
                            } while(false);
                            _4816 = _4995;
                            if (_4995.z < 0.0f)
                            {
                                _4815 = 1.0f;
                                break;
                            }
                        }
                        else
                        {
                            float4 _4833 = mul(_4799, float4(input_worldPosition, 1.0f));
                            float _4835 = _4833.w;
                            _4816 = _4833.xyz / _4835.xxx;
                            if (_4835 <= 0.0f)
                            {
                                _4817 = true;
                            }
                            else
                            {
                                _4817 = abs(_4816.x) > 1.0f;
                            }
                            if (_4817)
                            {
                                _4817 = true;
                            }
                            else
                            {
                                _4817 = abs(_4816.y) > 1.0f;
                            }
                            if (_4817)
                            {
                                _4817 = true;
                            }
                            else
                            {
                                _4817 = _4816.z < 0.0f;
                            }
                            if (_4817)
                            {
                                _4817 = true;
                            }
                            else
                            {
                                _4817 = _4816.z > 1.0f;
                            }
                            if (_4817)
                            {
                                _4815 = 1.0f;
                                break;
                            }
                            float3 _4871 = _4816;
                            float2 _4875 = (_4871.xy * float2(0.5f, -0.5f)) + 0.5f.xx;
                            float3 _5830 = _4871;
                            _5830.x = _4875.x;
                            _5830.y = _4875.y;
                            _4816 = _5830;
                        }
                        if (draw_boundShadow.data[_2643].z == 3.0f)
                        {
                            _4818 = 1;
                        }
                        else
                        {
                            _4818 = 0;
                        }
                        int _4895 = -_4818;
                        int _4819 = _4895;
                        float _4820 = 0.0f;
                        for (;;)
                        {
                            if (!(_4819 <= _4818))
                            {
                                break;
                            }
                            int _4821 = _4895;
                            for (;;)
                            {
                                if (!(_4821 <= _4818))
                                {
                                    break;
                                }
                                float2 _4928 = draw_boundShadow.data[_2677].xy + (clamp((_4816.xy * _4828) + float2(float(_4821), float(_4819)), 0.5f.xx, _4828 - 0.5f.xx) / _4813);
                                float _4930 = _4928.y;
                                _4928.y = lerp(_4930, 1.0f - _4930, draw_options.z);
                                if ((_4816.z - draw_boundShadow.data[_2643].x) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _4928, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                                {
                                    _4823 = 1.0f;
                                }
                                else
                                {
                                    _4823 = 0.0f;
                                }
                                _4821++;
                                _4820 += _4823;
                                continue;
                            }
                            _4819++;
                            continue;
                        }
                        float _4963 = _4820;
                        if (_4818 == 1)
                        {
                            _4820 = 9.0f;
                        }
                        else
                        {
                            _4820 = 1.0f;
                        }
                        _4815 = 1.0f - ((draw_boundShadow.data[_2643].y * _4963) / _4820);
                        break;
                    } while(false);
                    occlusion_1 = occlusion * _4815;
                }
                else
                {
                    occlusion_1 = occlusion;
                }
            }
            float3 radiance = ((draw_environment.data[_2556].xyz * gain_1) * gain_1) * occlusion_1;
            float3 direction = rgb / _2538.xxx;
            if (draw_physical.x > 0.0f)
            {
                do
                {
                    float _5669 = max(dot(normal, direction), 0.0f);
                    if (_5669 <= 0.0f)
                    {
                        _5664 = 0.0f.xxx;
                        break;
                    }
                    float _5674 = max(dot(normal, eye), 0.001000000047497451305389404296875f);
                    float3 _5675 = eye + direction;
                    float3 _5679 = _5675 * rsqrt(max(dot(_5675, _5675), 9.9999999747524270787835121154785e-07f));
                    float _5681 = max(dot(normal, _5679), 0.0f);
                    float _5684 = max(roughness, 0.0900000035762786865234375f);
                    float _5687 = ((_5684 * _5684) * _5684) * _5684;
                    float _5691 = ((_5681 * _5681) * (_5687 - 1.0f)) + 1.0f;
                    float _5696 = 1.0f - _5687;
                    float3 _5710 = lerp(0.039999999105930328369140625f.xxx, albedo, metallic.xxx);
                    float3 _5715 = _5710 + ((1.0f.xxx - _5710) * pow(1.0f - clamp(dot(eye, _5679), 0.0f, 1.0f), 5.0f));
                    _5664 = (((((1.0f.xxx - _5715) * albedo) * (1.0f - metallic)) * 0.3183098733425140380859375f.xxx) + ((_5715 * (_5687 / ((3.1415927410125732421875f * _5691) * _5691))) * (0.5f / max((_5669 * sqrt(((_5674 * _5674) * _5696) + _5687)) + (_5674 * sqrt(((_5669 * _5669) * _5696) + _5687)), 9.9999997473787516355514526367188e-06f)))) * _5669;
                    break;
                } while(false);
                reflected += (radiance * _5664);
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
        float3 _3084 = fogOffset / max(length(fogOffset), 9.9999999747524270787835121154785e-07f).xxx;
        float3 sun;
        if (draw_environment.data[3].y > 0.0f)
        {
            radius = 0;
            for (;;)
            {
                bool _227_ladder_break = false;
                do
                {
                    if (!(radius < int(draw_environment.data[0].w)))
                    {
                        sun = draw_environment.data[1].xyz;
                        _227_ladder_break = true;
                        break;
                    }
                    int _3099 = 2 * radius;
                    int _3100 = 4 + _3099;
                    if (draw_environment.data[_3100].w != 0.0f)
                    {
                        break;
                    }
                    if (length(draw_environment.data[22].xyz) > 0.0f)
                    {
                        sun = draw_environment.data[22].xyz;
                    }
                    else
                    {
                        sun = draw_environment.data[_3100].xyz;
                    }
                    float _3138 = draw_environment.data[3].z * draw_environment.data[3].z;
                    sun = draw_environment.data[1].xyz + (((draw_environment.data[5 + _3099].xyz * draw_environment.data[3].y) * (1.0f - _3138)) / pow(max((1.0f + _3138) - ((2.0f * draw_environment.data[3].z) * dot(_3084, normalize(sun))), 9.9999997473787516355514526367188e-05f), 1.5f).xxx);
                    _227_ladder_break = true;
                    break;
                } while(false);
                if (_227_ladder_break)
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
