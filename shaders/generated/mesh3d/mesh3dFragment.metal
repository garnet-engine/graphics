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
};

constant float _5859 = {};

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
};

fragment mesh3dFragment_out mesh3dFragment(mesh3dFragment_in in [[stage_in]], constant Draw3D_std140& draw [[buffer(2)]], texture2d<float> base [[texture(0)]], texture2d<float> shadowImage [[texture(1)]], texture2d<float> metallicRoughnessMap [[texture(3)]], texture2d<float> normalMap [[texture(4)]], texture2d<float> occlusionMap [[texture(5)]], texture2d<float> emissiveMap [[texture(6)]], texture2d<float> specularImage [[texture(7)]], texture2d<float> sceneDepthImage [[texture(8)]], texture2d<float> lightmapImage [[texture(10)]], sampler baseSmplr [[sampler(0)]], sampler shadowImageSmplr [[sampler(1)]], sampler metallicRoughnessMapSmplr [[sampler(3)]], sampler normalMapSmplr [[sampler(4)]], sampler occlusionMapSmplr [[sampler(5)]], sampler emissiveMapSmplr [[sampler(6)]], sampler specularImageSmplr [[sampler(7)]], sampler sceneDepthImageSmplr [[sampler(8)]], sampler lightmapImageSmplr [[sampler(10)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    bool _3686 = false;
    mesh3dFragment_out out = {};
    do
    {
        if ((dot(draw.clipPlane.xyz, in.input_worldPosition) + draw.clipPlane.w) < 0.0)
        {
            discard_fragment();
        }
        float2 _5730 = in.input_texcoord;
        float2 _5731 = in.input_texcoord1;
        float2 _5732 = in.input_texcoord2;
        float2 _5733 = in.input_texcoord3;
        float2 _3250;
        do
        {
            if (draw.material.w > 2.5)
            {
                _3250 = _5733;
                break;
            }
            if (draw.material.w > 1.5)
            {
                _3250 = _5732;
                break;
            }
            if (draw.material.w > 0.5)
            {
                _3250 = _5731;
                break;
            }
            _3250 = _5730;
            break;
        } while(false);
        float3 _3276 = float3(_3250, 1.0);
        float _3280 = dot(draw.uvU.xyz, _3276);
        float _3284 = dot(draw.uvV.xyz, _3276);
        float2 _3273;
        if (draw.options.y > 0.0)
        {
            _3273 = float2(_3280, 1.0 - _3284);
        }
        else
        {
            _3273 = float2(_3280, _3284);
        }
        float4 _sampled = base.sample(baseSmplr, _3273);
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
            float3 _438 = fract(float3(1.0, 255.0, 65025.0) * fast::clamp(gl_FragCoord.z, 0.0, 0.999999940395355224609375));
            float2 _444 = _438.xy - (_438.yz * float2(0.0039215688593685626983642578125));
            float3 _5789 = _438;
            _5789.x = _444.x;
            _5789.y = _444.y;
            out.entryPointParam_mesh3dFragment = float4(_5789, 1.0);
            break;
        }
        float alpha;
        if (draw.material.x != 2.0)
        {
            alpha = 1.0;
        }
        else
        {
            alpha = alpha_1;
        }
        if (draw.material.x == 2.0)
        {
            directionalShadow = draw.sceneDepthParams.z > 0.0;
        }
        else
        {
            directionalShadow = false;
        }
        if (directionalShadow)
        {
            uint2 _3302 = uint2(sceneDepthImage.get_width(), sceneDepthImage.get_height());
            float4 _sampled_1 = sceneDepthImage.read(uint2(int3(clamp(int2(floor(gl_FragCoord.xy)), int2(0), int2(float2(float(_3302.x), float(_3302.y))) - int2(1)), 0).xy), 0);
            float sceneD = _sampled_1.x;
            if (sceneD < 1.0)
            {
                float2 _526 = ((gl_FragCoord.xy * draw.sceneDepthParams.xy) * 2.0) - float2(1.0);
                _526.y = _526.y * draw.sceneDepthParams.w;
                float4 _540 = draw.inverseViewProjection * float4(_526, sceneD, 1.0);
                alpha *= smoothstep(0.0, draw.sceneDepthParams.z, length((_540.xyz / float3(_540.w)) - in.input_worldPosition));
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
            float4 _5795 = texel;
            _5795.x = normal.x;
            _5795.y = normal.y;
            _5795.z = normal.z;
            texel = _5795;
        }
        float metallic;
        if (dot(in.input_worldNormal, in.input_worldNormal) > 0.0)
        {
            if (gl_FrontFacing)
            {
                metallic = 1.0;
            }
            else
            {
                metallic = -1.0;
            }
            normal = fast::normalize(in.input_worldNormal) * metallic;
        }
        else
        {
            normal = fast::normalize(cross(dfdx(in.input_worldPosition), -dfdy(in.input_worldPosition)));
        }
        float roughness;
        if (draw.mapFlags.x != 0.0)
        {
            float _3329 = abs(draw.mapFlags.x) - 1.0;
            float2 _5738 = in.input_texcoord;
            float2 _5739 = in.input_texcoord1;
            float2 _5740 = in.input_texcoord2;
            float2 _5741 = in.input_texcoord3;
            float2 _3331;
            do
            {
                if (_3329 > 2.5)
                {
                    _3331 = _5741;
                    break;
                }
                if (_3329 > 1.5)
                {
                    _3331 = _5740;
                    break;
                }
                if (_3329 > 0.5)
                {
                    _3331 = _5739;
                    break;
                }
                _3331 = _5738;
                break;
            } while(false);
            float2 _3354;
            if (draw.mapFlags.x < 0.0)
            {
                _3354 = float2(_3331.x, 1.0 - _3331.y);
            }
            else
            {
                _3354 = _3331;
            }
            float4 _sampled_2 = metallicRoughnessMap.sample(metallicRoughnessMapSmplr, _3354);
            metallic = draw.physical.y * _sampled_2.z;
            roughness = draw.physical.z * _sampled_2.y;
        }
        else
        {
            metallic = draw.physical.y;
            roughness = draw.physical.z;
        }
        if (draw.mapFlags.y != 0.0)
        {
            float _3369 = abs(draw.mapFlags.y) - 1.0;
            float2 _5746 = in.input_texcoord;
            float2 _5747 = in.input_texcoord1;
            float2 _5748 = in.input_texcoord2;
            float2 _5749 = in.input_texcoord3;
            float2 _3371;
            do
            {
                if (_3369 > 2.5)
                {
                    _3371 = _5749;
                    break;
                }
                if (_3369 > 1.5)
                {
                    _3371 = _5748;
                    break;
                }
                if (_3369 > 0.5)
                {
                    _3371 = _5747;
                    break;
                }
                _3371 = _5746;
                break;
            } while(false);
            float2 _3394;
            if (draw.mapFlags.y < 0.0)
            {
                _3394 = float2(_3371.x, 1.0 - _3371.y);
            }
            else
            {
                _3394 = _3371;
            }
            float4 _sampled_3 = normalMap.sample(normalMapSmplr, _3394);
            float3 _3408 = dfdx(in.input_worldPosition);
            float3 _3415 = dfdy(in.input_worldPosition);
            float3 _3412 = -_3415;
            float2 _3418 = dfdx(_3371);
            float2 _3425 = dfdy(_3371);
            float2 _3422 = -_3425;
            float3 _3427;
            do
            {
                float _3433 = _3418.x;
                float _3434 = _3422.y;
                float _3436 = _3418.y;
                float _3437 = _3422.x;
                float _3439 = (_3433 * _3434) - (_3436 * _3437);
                if (abs(_3439) < 9.999999717180685365747194737196e-10)
                {
                    _3427 = normal;
                    break;
                }
                float _3492;
                if (_3439 > 0.0)
                {
                    _3492 = 1.0;
                }
                else
                {
                    if (_3439 < 0.0)
                    {
                        _3492 = -1.0;
                    }
                    else
                    {
                        _3492 = 0.0;
                    }
                }
                float3 _3448 = ((_3408 * _3434) - (_3412 * _3436)) * _3492;
                float3 _3451 = _3448 - (normal * dot(normal, _3448));
                float _3452 = dot(_3451, _3451);
                if (_3452 < 9.9999999600419720025001879548654e-13)
                {
                    _3427 = normal;
                    break;
                }
                float3 _3457 = _3451 * rsqrt(_3452);
                float3 _3458 = cross(normal, _3457);
                float _3428;
                if (dot(_3458, ((_3412 * _3433) - (_3408 * _3437)) * _3492) < 0.0)
                {
                    _3428 = -1.0;
                }
                else
                {
                    _3428 = 1.0;
                }
                float3 _3472 = (_sampled_3.xyz * 2.0) - float3(1.0);
                float3 _3482 = ((_3457 * (_3472.x * draw.physical.w)) + ((_3458 * _3428) * (_3472.y * draw.physical.w))) + (normal * _3472.z);
                float3 _3429;
                if (dot(_3482, _3482) > 9.9999999600419720025001879548654e-13)
                {
                    _3429 = fast::normalize(_3482);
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
        if (draw.mapFlags.z != 0.0)
        {
            float _3507 = abs(draw.mapFlags.z) - 1.0;
            float2 _5754 = in.input_texcoord;
            float2 _5755 = in.input_texcoord1;
            float2 _5756 = in.input_texcoord2;
            float2 _5757 = in.input_texcoord3;
            float2 _3509;
            do
            {
                if (_3507 > 2.5)
                {
                    _3509 = _5757;
                    break;
                }
                if (_3507 > 1.5)
                {
                    _3509 = _5756;
                    break;
                }
                if (_3507 > 0.5)
                {
                    _3509 = _5755;
                    break;
                }
                _3509 = _5754;
                break;
            } while(false);
            float2 _3532;
            if (draw.mapFlags.z < 0.0)
            {
                _3532 = float2(_3509.x, 1.0 - _3509.y);
            }
            else
            {
                _3532 = _3509;
            }
            ambientOcclusion = mix(1.0, occlusionMap.sample(occlusionMapSmplr, _3532).x, draw.emission.w);
        }
        else
        {
            ambientOcclusion = 1.0;
        }
        float3 mappedEmission;
        if (draw.mapFlags.w != 0.0)
        {
            float _3547 = abs(draw.mapFlags.w) - 1.0;
            float2 _5762 = in.input_texcoord;
            float2 _5763 = in.input_texcoord1;
            float2 _5764 = in.input_texcoord2;
            float2 _5765 = in.input_texcoord3;
            float2 _3549;
            do
            {
                if (_3547 > 2.5)
                {
                    _3549 = _5765;
                    break;
                }
                if (_3547 > 1.5)
                {
                    _3549 = _5764;
                    break;
                }
                if (_3547 > 0.5)
                {
                    _3549 = _5763;
                    break;
                }
                _3549 = _5762;
                break;
            } while(false);
            float2 _3572;
            if (draw.mapFlags.w < 0.0)
            {
                _3572 = float2(_3549.x, 1.0 - _3549.y);
            }
            else
            {
                _3572 = _3549;
            }
            mappedEmission = draw.emission.xyz * emissiveMap.sample(emissiveMapSmplr, _3572).xyz;
        }
        else
        {
            mappedEmission = draw.emission.xyz;
        }
        float3 albedo = (texel.xyz * draw.tint.xyz) * in.input_vertexColor.xyz;
        int debugView = int(draw.options.w + 0.5);
        if (debugView != 0)
        {
            float4 _3585;
            do
            {
                if (debugView == 1)
                {
                    _3585 = float4(0.819999992847442626953125, 0.89999997615814208984375, 1.0, 1.0);
                    break;
                }
                if (debugView == 2)
                {
                    _3585 = float4(albedo * alpha, alpha);
                    break;
                }
                if (debugView == 3)
                {
                    _3585 = float4((normal * 0.5) + float3(0.5), 1.0);
                    break;
                }
                if (debugView == 4)
                {
                    float _3616 = exp(length(in.input_worldPosition - draw.environment.data[2].xyz) * (-0.039999999105930328369140625));
                    _3585 = float4(_3616, _3616, _3616, 1.0);
                    break;
                }
                if (debugView == 5)
                {
                    _3585 = float4(0.10999999940395355224609375, 0.04500000178813934326171875, 0.017999999225139617919921875, 0.10999999940395355224609375);
                    break;
                }
                float4x4 _3677 = transpose(float4x4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                float4x4 _3681 = transpose(float4x4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                float4x4 _3685 = transpose(float4x4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                _3686 = false;
                int _3687;
                do
                {
                    int _3698 = int(draw.cascadeShadow.data[13].x);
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
                        float4 _3726 = float4(in.input_worldPosition, 1.0) * _3689;
                        float _3728 = _3726.w;
                        float3 _3730 = _3726.xyz / float3(_3728);
                        if (_3728 > 0.0)
                        {
                            _3690 = abs(_3730.x) <= 1.0;
                        }
                        else
                        {
                            _3690 = false;
                        }
                        if (_3690)
                        {
                            _3691 = abs(_3730.y) <= 1.0;
                        }
                        else
                        {
                            _3691 = false;
                        }
                        if (_3691)
                        {
                            _3692 = _3730.z >= 0.0;
                        }
                        else
                        {
                            _3692 = false;
                        }
                        if (_3692)
                        {
                            _3693 = _3730.z <= 1.0;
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
                    _3586 = float3(1.0, 0.25, 0.20000000298023223876953125);
                }
                else
                {
                    if (_3687 == 1)
                    {
                        _3586 = float3(0.25, 1.0, 0.300000011920928955078125);
                    }
                    else
                    {
                        if (_3687 == 2)
                        {
                            _3586 = float3(0.300000011920928955078125, 0.449999988079071044921875, 1.0);
                        }
                        else
                        {
                            _3586 = float3(0.5);
                        }
                    }
                }
                _3585 = float4(_3586 * ((dot(albedo, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)) * 0.5) + 0.5), 1.0);
                break;
            } while(false);
            out.entryPointParam_mesh3dFragment = _3585;
            break;
        }
        float3 toEye = draw.environment.data[2].xyz - in.input_worldPosition;
        float3 eye = toEye * rsqrt(precise::max(dot(toEye, toEye), 9.9999999747524270787835121154785e-07));
        float3 _3774 = normal * normal;
        float3 _3771;
        if (normal.x >= 0.0)
        {
            _3771 = draw.diffuseProbe.data[0].xyz;
        }
        else
        {
            _3771 = draw.diffuseProbe.data[1].xyz;
        }
        float3 _3781 = _3771;
        if (normal.y >= 0.0)
        {
            _3771 = draw.diffuseProbe.data[2].xyz;
        }
        else
        {
            _3771 = draw.diffuseProbe.data[3].xyz;
        }
        float3 _3789 = _3771;
        if (normal.z >= 0.0)
        {
            _3771 = draw.diffuseProbe.data[4].xyz;
        }
        else
        {
            _3771 = draw.diffuseProbe.data[5].xyz;
        }
        float3 probe;
        float3 light;
        if (draw.lightmap.x != 0.0)
        {
            float2 _5770 = in.input_texcoord;
            float2 _5771 = in.input_texcoord1;
            float2 _5772 = in.input_texcoord2;
            float2 _5773 = in.input_texcoord3;
            float _3834 = abs(draw.lightmap.x) - 1.0;
            float2 _3836;
            do
            {
                if (_3834 > 2.5)
                {
                    _3836 = _5773;
                    break;
                }
                if (_3834 > 1.5)
                {
                    _3836 = _5772;
                    break;
                }
                if (_3834 > 0.5)
                {
                    _3836 = _5771;
                    break;
                }
                _3836 = _5770;
                break;
            } while(false);
            float2 _3820 = (_3836 * draw.lightmapRect.xy) + draw.lightmapRect.zw;
            float2 _3859;
            if (draw.lightmap.x < 0.0)
            {
                _3859 = float2(_3820.x, 1.0 - _3820.y);
            }
            else
            {
                _3859 = _3820;
            }
            probe = float3(0.0);
            light = lightmapImage.sample(lightmapImageSmplr, _3859).xyz * draw.lightmap.y;
        }
        else
        {
            probe = ((_3781 * _3774.x) + (_3789 * _3774.y)) + (_3771 * _3774.z);
            light = draw.environment.data[0].xyz;
        }
        float3 reflected_1 = (((light + probe) * albedo) * (1.0 - metallic)) * ambientOcclusion;
        if (draw.physical.x > 0.0)
        {
            directionalShadow = draw.environment.data[21].z > 0.0;
        }
        else
        {
            directionalShadow = false;
        }
        float3 reflected;
        if (directionalShadow)
        {
            float3 _3871;
            if (dot(eye, eye) > 0.0)
            {
                _3871 = fast::normalize(reflect(-eye, normal));
            }
            else
            {
                _3871 = normal;
            }
            float3 _3872;
            if (abs(_3871.y) < 0.89999997615814208984375)
            {
                _3872 = float3(0.0, 1.0, 0.0);
            }
            else
            {
                _3872 = float3(1.0, 0.0, 0.0);
            }
            float3 _3893 = fast::normalize(cross(_3872, _3871));
            float _3896 = roughness * roughness;
            float _3968 = acos(fast::clamp(_3871.y, -1.0, 1.0)) * 0.3183098733425140380859375;
            float3 _3903 = _3893 * _3896;
            float3 _3906 = fast::normalize(_3871 + _3903);
            float _3982 = acos(fast::clamp(_3906.y, -1.0, 1.0)) * 0.3183098733425140380859375;
            float3 _3914 = fast::normalize(_3871 - _3903);
            float _3996 = acos(fast::clamp(_3914.y, -1.0, 1.0)) * 0.3183098733425140380859375;
            float3 _3921 = cross(_3871, _3893) * _3896;
            float3 _3924 = fast::normalize(_3871 + _3921);
            float _4010 = acos(fast::clamp(_3924.y, -1.0, 1.0)) * 0.3183098733425140380859375;
            float3 _3933 = fast::normalize(_3871 - _3921);
            float _4024 = acos(fast::clamp(_3933.y, -1.0, 1.0)) * 0.3183098733425140380859375;
            float3 _3941 = mix(float3(0.039999999105930328369140625), albedo, float3(metallic));
            float3 _3956 = mix(specularImage.sample(specularImageSmplr, float2(fract(precise::atan2(_3871.z, _3871.x) * 0.15915493667125701904296875), mix(_3968, 1.0 - _3968, draw.environment.data[21].w))).xyz, (((specularImage.sample(specularImageSmplr, float2(fract(precise::atan2(_3906.z, _3906.x) * 0.15915493667125701904296875), mix(_3982, 1.0 - _3982, draw.environment.data[21].w))).xyz + specularImage.sample(specularImageSmplr, float2(fract(precise::atan2(_3914.z, _3914.x) * 0.15915493667125701904296875), mix(_3996, 1.0 - _3996, draw.environment.data[21].w))).xyz) + specularImage.sample(specularImageSmplr, float2(fract(precise::atan2(_3924.z, _3924.x) * 0.15915493667125701904296875), mix(_4010, 1.0 - _4010, draw.environment.data[21].w))).xyz) + specularImage.sample(specularImageSmplr, float2(fract(precise::atan2(_3933.z, _3933.x) * 0.15915493667125701904296875), mix(_4024, 1.0 - _4024, draw.environment.data[21].w))).xyz) * 0.25, float3(_3896 * 0.800000011920928955078125)) * (_3941 + ((precise::max(float3(1.0 - roughness), _3941) - _3941) * powr(1.0 - precise::max(dot(normal, eye), 0.0), 5.0)));
            reflected = reflected_1 + ((_3956 * draw.environment.data[21].z) * ambientOcclusion);
        }
        else
        {
            reflected = reflected_1;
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
        if (draw.shadow.w == 2.0)
        {
            float3 _1625 = in.input_worldPosition - float4(draw.shadowView[3][0], draw.shadowView[3][1], draw.shadowView[3][2], _5859).xyz;
            uint2 _4604 = uint2(shadowImage.get_width(), shadowImage.get_height());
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
                    bool _4668 = _1625.x >= 0.0;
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
                        bool _4651 = _1625.y >= 0.0;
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
                        bool _4636 = _1625.z >= 0.0;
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
                float4 _4742 = float4(_5859, _5859, _5859, draw.shadowView[0][3]);
                float _4683 = _4742.w;
                float4 _4761 = float4(_5859, _5859, _5859, draw.shadowView[1][3]);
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
                    _4613 = float3(0.0, 0.0, -1.0);
                    break;
                }
                float2 _4696 = float2(1.5, 1.0) / float2(float(_4604.x), float(_4604.y));
                _4613 = float3((fast::clamp(((_4617.xy * float2(0.5, -0.5)) / float2(_4617.z)) + float2(0.5), _4696, float2(1.0) - _4696) + float2(float(_4615 - 3 * (_4615 / 3)), float(_4615 / 3))) * float2(0.3333333432674407958984375, 0.5), (_4685 / (_4685 - _4683)) * (1.0 - (_4683 / _4617.z)));
                break;
            } while(false);
            float2 _41;
            if (draw.options.z > 0.0)
            {
                _41 = float2(_4613.x, 1.0 - _4613.y);
            }
            else
            {
                _41 = _4613.xy;
            }
            if ((_4613.z - draw.shadow.x) > dot(shadowImage.sample(shadowImageSmplr, _41, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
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
                float4x4 _4108 = transpose(float4x4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                float4x4 _4112 = transpose(float4x4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                float4x4 _4116 = transpose(float4x4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                uint2 _4123 = uint2(shadowImage.get_width(), shadowImage.get_height());
                float2 _4130 = float2(float(_4123.x), float(_4123.y));
                float _4132;
                do
                {
                    int _4146 = int(draw.cascadeShadow.data[13].x);
                    if (_4146 < 2)
                    {
                        _4132 = 1.0;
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
                            _4137 = 0.0;
                            break;
                        }
                        if (_4133 >= _4146)
                        {
                            _4134 = -1;
                            _4137 = 0.0;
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
                        float4 _4174 = float4(in.input_worldPosition, 1.0) * _4135;
                        float _4176 = _4174.w;
                        float3 _4178 = _4174.xyz / float3(_4176);
                        if (_4176 > 0.0)
                        {
                            _4136 = abs(_4178.x) <= 1.0;
                        }
                        else
                        {
                            _4136 = false;
                        }
                        if (_4136)
                        {
                            _4138 = abs(_4178.y) <= 1.0;
                        }
                        else
                        {
                            _4138 = false;
                        }
                        if (_4138)
                        {
                            _4139 = _4178.z >= 0.0;
                        }
                        else
                        {
                            _4139 = false;
                        }
                        if (_4139)
                        {
                            _4140 = _4178.z <= 1.0;
                        }
                        else
                        {
                            _4140 = false;
                        }
                        if (_4140)
                        {
                            _4134 = _4133;
                            _4137 = precise::max(abs(_4178.x), abs(_4178.y));
                            break;
                        }
                        _4133++;
                        continue;
                    }
                    if (_4134 < 0)
                    {
                        _4132 = 1.0;
                        break;
                    }
                    float _4226 = draw.cascadeShadow.data[14].z / float(_4146);
                    bool _4228 = draw.cascadeShadow.data[13].w > 0.5;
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
                    float4 _4246 = float4(draw.cascadeShadow.data[14].x + (float(_4134) * _4226), draw.cascadeShadow.data[14].y, _4226, draw.cascadeShadow.data[14].w);
                    float _4284;
                    do
                    {
                        float4 _4297 = float4(in.input_worldPosition, 1.0) * _4135;
                        float _4299 = _4297.w;
                        float3 _4285 = _4297.xyz / float3(_4299);
                        bool _4286;
                        if (_4299 <= 0.0)
                        {
                            _4286 = true;
                        }
                        else
                        {
                            _4286 = abs(_4285.x) > 1.0;
                        }
                        if (_4286)
                        {
                            _4286 = true;
                        }
                        else
                        {
                            _4286 = abs(_4285.y) > 1.0;
                        }
                        if (_4286)
                        {
                            _4286 = true;
                        }
                        else
                        {
                            _4286 = _4285.z < 0.0;
                        }
                        if (_4286)
                        {
                            _4286 = true;
                        }
                        else
                        {
                            _4286 = _4285.z > 1.0;
                        }
                        if (_4286)
                        {
                            _4284 = 1.0;
                            break;
                        }
                        float3 _4335 = _4285;
                        float2 _4339 = (_4335.xy * float2(0.5, -0.5)) + float2(0.5);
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
                        float _4289 = 0.0;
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
                                float2 _4383 = _4246.xy + (fast::clamp((_4285.xy * _4345) + float2(float(_4290), float(_4288)), float2(0.5), _4345 - float2(0.5)) / _4130);
                                float _4385 = _4383.y;
                                _4383.y = mix(_4385, 1.0 - _4385, draw.options.z);
                                if ((_4285.z - draw.cascadeShadow.data[13].y) > dot(shadowImage.sample(shadowImageSmplr, _4383, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    _4292 = 1.0;
                                }
                                else
                                {
                                    _4292 = 0.0;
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
                            _4289 = 9.0;
                        }
                        else
                        {
                            _4289 = 1.0;
                        }
                        _4284 = 1.0 - ((draw.cascadeShadow.data[13].z * _4416) / _4289);
                        break;
                    } while(false);
                    if (draw.cascadeShadow.data[12].w > 0.0)
                    {
                        _4136 = (_4134 + 1) < _4146;
                    }
                    else
                    {
                        _4136 = false;
                    }
                    if (_4136)
                    {
                        float _4263 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _4137);
                        if (_4263 > 0.0)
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
                            float4 _4275 = float4(draw.cascadeShadow.data[14].x + (float(_4267) * _4226), draw.cascadeShadow.data[14].y, _4226, draw.cascadeShadow.data[14].w);
                            float _4432;
                            do
                            {
                                float4 _4445 = float4(in.input_worldPosition, 1.0) * _4141;
                                float _4447 = _4445.w;
                                float3 _4433 = _4445.xyz / float3(_4447);
                                bool _4434;
                                if (_4447 <= 0.0)
                                {
                                    _4434 = true;
                                }
                                else
                                {
                                    _4434 = abs(_4433.x) > 1.0;
                                }
                                if (_4434)
                                {
                                    _4434 = true;
                                }
                                else
                                {
                                    _4434 = abs(_4433.y) > 1.0;
                                }
                                if (_4434)
                                {
                                    _4434 = true;
                                }
                                else
                                {
                                    _4434 = _4433.z < 0.0;
                                }
                                if (_4434)
                                {
                                    _4434 = true;
                                }
                                else
                                {
                                    _4434 = _4433.z > 1.0;
                                }
                                if (_4434)
                                {
                                    _4432 = 1.0;
                                    break;
                                }
                                float3 _4483 = _4433;
                                float2 _4487 = (_4483.xy * float2(0.5, -0.5)) + float2(0.5);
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
                                float _4437 = 0.0;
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
                                        float2 _4531 = _4275.xy + (fast::clamp((_4433.xy * _4493) + float2(float(_4438), float(_4436)), float2(0.5), _4493 - float2(0.5)) / _4130);
                                        float _4533 = _4531.y;
                                        _4531.y = mix(_4533, 1.0 - _4533, draw.options.z);
                                        if ((_4433.z - draw.cascadeShadow.data[13].y) > dot(shadowImage.sample(shadowImageSmplr, _4531, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                        {
                                            _4440 = 1.0;
                                        }
                                        else
                                        {
                                            _4440 = 0.0;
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
                                    _4437 = 9.0;
                                }
                                else
                                {
                                    _4437 = 1.0;
                                }
                                _4432 = 1.0 - ((draw.cascadeShadow.data[13].z * _4564) / _4437);
                                break;
                            } while(false);
                            _4132 = mix(_4284, _4432, _4263);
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
                    float4 _2364 = draw.shadowView * float4(in.input_worldPosition, 1.0);
                    float _2366 = _2364.w;
                    float3 q = _2364.xyz / float3(_2366);
                    if (_2366 > 0.0)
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
                        float2 _4033 = (q.xy * float2(0.5, -0.5)) + float2(0.5);
                        float2 _4028;
                        if (draw.options.z > 0.0)
                        {
                            _4028 = float2(_4033.x, 1.0 - _4033.y);
                        }
                        else
                        {
                            _4028 = _4033;
                        }
                        uint2 _4052 = uint2(shadowImage.get_width(), shadowImage.get_height());
                        float2 _2429 = float2(1.0) / float2(float(_4052.x), float(_4052.y));
                        if (draw.shadow.w == 3.0)
                        {
                            radius = 1;
                        }
                        else
                        {
                            radius = 0;
                        }
                        int _2439 = -radius;
                        int y = _2439;
                        blocked = 0.0;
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
                                if ((q.z - draw.shadow.x) > dot(shadowImage.sample(shadowImageSmplr, (_4028 + (float2(float(x), float(y)) * _2429)), level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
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
            if (!(radius < int(draw.environment.data[0].w)))
            {
                break;
            }
            int _2522 = 2 * radius;
            int _2523 = 4 + _2522;
            bool _2527 = draw.environment.data[_2523].w > 0.0;
            if (_2527)
            {
                rgb = draw.environment.data[_2523].xyz - in.input_worldPosition;
            }
            else
            {
                rgb = draw.environment.data[_2523].xyz;
            }
            float _2538 = precise::max(length(rgb), 9.9999999747524270787835121154785e-07);
            if (_2527)
            {
                gain = precise::max(1.0 - (_2538 / draw.environment.data[_2523].w), 0.0);
            }
            else
            {
                gain = 1.0;
            }
            int _2556 = 5 + _2522;
            if (dot(draw.spotCones.data[radius].xyz, draw.spotCones.data[radius].xyz) > 0.0)
            {
                _4765 = smoothstep(draw.spotCones.data[radius].w, draw.environment.data[_2556].w, dot(-(rgb / float3(_2538)), draw.spotCones.data[radius].xyz));
            }
            else
            {
                _4765 = 1.0;
            }
            float gain_1 = gain * _4765;
            if (directionalShadow)
            {
                _36 = draw.environment.data[_2523].w == 0.0;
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
                    caster = _2527;
                }
                else
                {
                    caster = false;
                }
                if (caster)
                {
                    _47 = length(draw.environment.data[_2523].xyz - float4(draw.shadowView[3][0], draw.shadowView[3][1], draw.shadowView[3][2], _5859).xyz) < 9.9999997473787516355514526367188e-05;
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
            int _2643 = slot + 5;
            if (draw.boundShadow.data[_2643].z == 4.0)
            {
                _47 = true;
            }
            else
            {
                _47 = draw.boundShadow.data[_2643].z == 5.0;
            }
            if (_47)
            {
                float4x4 _5192 = transpose(float4x4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                float4x4 _5196 = transpose(float4x4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                float4x4 _5200 = transpose(float4x4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                uint2 _5207 = uint2(shadowImage.get_width(), shadowImage.get_height());
                float2 _5214 = float2(float(_5207.x), float(_5207.y));
                do
                {
                    int _5230 = int(draw.cascadeShadow.data[13].x);
                    if (_5230 < 2)
                    {
                        _5216 = 1.0;
                        break;
                    }
                    int _5217 = 0;
                    for (;;)
                    {
                        if (!(_5217 < 3))
                        {
                            _5218 = -1;
                            _5221 = 0.0;
                            break;
                        }
                        if (_5217 >= _5230)
                        {
                            _5218 = -1;
                            _5221 = 0.0;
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
                        float4 _5258 = float4(in.input_worldPosition, 1.0) * _5219;
                        float _5260 = _5258.w;
                        float3 _5262 = _5258.xyz / float3(_5260);
                        if (_5260 > 0.0)
                        {
                            _5220 = abs(_5262.x) <= 1.0;
                        }
                        else
                        {
                            _5220 = false;
                        }
                        if (_5220)
                        {
                            _5222 = abs(_5262.y) <= 1.0;
                        }
                        else
                        {
                            _5222 = false;
                        }
                        if (_5222)
                        {
                            _5223 = _5262.z >= 0.0;
                        }
                        else
                        {
                            _5223 = false;
                        }
                        if (_5223)
                        {
                            _5224 = _5262.z <= 1.0;
                        }
                        else
                        {
                            _5224 = false;
                        }
                        if (_5224)
                        {
                            _5218 = _5217;
                            _5221 = precise::max(abs(_5262.x), abs(_5262.y));
                            break;
                        }
                        _5217++;
                        continue;
                    }
                    if (_5218 < 0)
                    {
                        _5216 = 1.0;
                        break;
                    }
                    float _5310 = draw.cascadeShadow.data[14].z / float(_5230);
                    bool _5312 = draw.cascadeShadow.data[13].w > 0.5;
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
                    float4 _5330 = float4(draw.cascadeShadow.data[14].x + (float(_5218) * _5310), draw.cascadeShadow.data[14].y, _5310, draw.cascadeShadow.data[14].w);
                    do
                    {
                        float4 _5381 = float4(in.input_worldPosition, 1.0) * _5219;
                        float _5383 = _5381.w;
                        float3 _5369 = _5381.xyz / float3(_5383);
                        if (_5383 <= 0.0)
                        {
                            _5370 = true;
                        }
                        else
                        {
                            _5370 = abs(_5369.x) > 1.0;
                        }
                        if (_5370)
                        {
                            _5370 = true;
                        }
                        else
                        {
                            _5370 = abs(_5369.y) > 1.0;
                        }
                        if (_5370)
                        {
                            _5370 = true;
                        }
                        else
                        {
                            _5370 = _5369.z < 0.0;
                        }
                        if (_5370)
                        {
                            _5370 = true;
                        }
                        else
                        {
                            _5370 = _5369.z > 1.0;
                        }
                        if (_5370)
                        {
                            _5368 = 1.0;
                            break;
                        }
                        float3 _5419 = _5369;
                        float2 _5423 = (_5419.xy * float2(0.5, -0.5)) + float2(0.5);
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
                        float _5373 = 0.0;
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
                                float2 _5467 = _5330.xy + (fast::clamp((_5369.xy * _5429) + float2(float(_5374), float(_5372)), float2(0.5), _5429 - float2(0.5)) / _5214);
                                float _5469 = _5467.y;
                                _5467.y = mix(_5469, 1.0 - _5469, draw.options.z);
                                if ((_5369.z - draw.cascadeShadow.data[13].y) > dot(shadowImage.sample(shadowImageSmplr, _5467, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    _5376 = 1.0;
                                }
                                else
                                {
                                    _5376 = 0.0;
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
                            _5373 = 9.0;
                        }
                        else
                        {
                            _5373 = 1.0;
                        }
                        _5368 = 1.0 - ((draw.cascadeShadow.data[13].z * _5500) / _5373);
                        break;
                    } while(false);
                    if (draw.cascadeShadow.data[12].w > 0.0)
                    {
                        _5220 = (_5218 + 1) < _5230;
                    }
                    else
                    {
                        _5220 = false;
                    }
                    if (_5220)
                    {
                        float _5347 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _5221);
                        if (_5347 > 0.0)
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
                            float4 _5359 = float4(draw.cascadeShadow.data[14].x + (float(_5351) * _5310), draw.cascadeShadow.data[14].y, _5310, draw.cascadeShadow.data[14].w);
                            do
                            {
                                float4 _5529 = float4(in.input_worldPosition, 1.0) * _5225;
                                float _5531 = _5529.w;
                                float3 _5517 = _5529.xyz / float3(_5531);
                                if (_5531 <= 0.0)
                                {
                                    _5518 = true;
                                }
                                else
                                {
                                    _5518 = abs(_5517.x) > 1.0;
                                }
                                if (_5518)
                                {
                                    _5518 = true;
                                }
                                else
                                {
                                    _5518 = abs(_5517.y) > 1.0;
                                }
                                if (_5518)
                                {
                                    _5518 = true;
                                }
                                else
                                {
                                    _5518 = _5517.z < 0.0;
                                }
                                if (_5518)
                                {
                                    _5518 = true;
                                }
                                else
                                {
                                    _5518 = _5517.z > 1.0;
                                }
                                if (_5518)
                                {
                                    _5516 = 1.0;
                                    break;
                                }
                                float3 _5567 = _5517;
                                float2 _5571 = (_5567.xy * float2(0.5, -0.5)) + float2(0.5);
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
                                float _5521 = 0.0;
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
                                        float2 _5615 = _5359.xy + (fast::clamp((_5517.xy * _5577) + float2(float(_5522), float(_5520)), float2(0.5), _5577 - float2(0.5)) / _5214);
                                        float _5617 = _5615.y;
                                        _5615.y = mix(_5617, 1.0 - _5617, draw.options.z);
                                        if ((_5517.z - draw.cascadeShadow.data[13].y) > dot(shadowImage.sample(shadowImageSmplr, _5615, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                        {
                                            _5524 = 1.0;
                                        }
                                        else
                                        {
                                            _5524 = 0.0;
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
                                    _5521 = 9.0;
                                }
                                else
                                {
                                    _5521 = 1.0;
                                }
                                _5516 = 1.0 - ((draw.cascadeShadow.data[13].z * _5648) / _5521);
                                break;
                            } while(false);
                            _5216 = mix(_5368, _5516, _5347);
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
                if (draw.boundShadow.data[_2643].z > 0.0)
                {
                    float4x4 _4799 = transpose(float4x4(draw.boundShadow.data[slot], draw.boundShadow.data[slot + 1], draw.boundShadow.data[slot + 2], draw.boundShadow.data[slot + 3]));
                    int _2677 = slot + 4;
                    uint2 _4806 = uint2(shadowImage.get_width(), shadowImage.get_height());
                    float2 _4813 = float2(float(_4806.x), float(_4806.y));
                    do
                    {
                        float2 _4828 = draw.boundShadow.data[_2677].zw * _4813;
                        if (draw.boundShadow.data[_2643].z == 2.0)
                        {
                            float3 _4883 = in.input_worldPosition - float4(_4799[0].w, _4799[1].w, _4799[2].w, _5859).xyz;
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
                                    bool _5050 = _4883.x >= 0.0;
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
                                        bool _5033 = _4883.y >= 0.0;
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
                                        bool _5018 = _4883.z >= 0.0;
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
                                    _4995 = float3(0.0, 0.0, -1.0);
                                    break;
                                }
                                float2 _5078 = float2(1.5, 1.0) / _4828;
                                _4995 = float3((fast::clamp(((_4999.xy * float2(0.5, -0.5)) / float2(_4999.z)) + float2(0.5), _5078, float2(1.0) - _5078) + float2(float(_4997 - 3 * (_4997 / 3)), float(_4997 / 3))) * float2(0.3333333432674407958984375, 0.5), (_5067 / (_5067 - _5065)) * (1.0 - (_5065 / _4999.z)));
                                break;
                            } while(false);
                            _4816 = _4995;
                            if (_4995.z < 0.0)
                            {
                                _4815 = 1.0;
                                break;
                            }
                        }
                        else
                        {
                            float4 _4833 = float4(in.input_worldPosition, 1.0) * _4799;
                            float _4835 = _4833.w;
                            _4816 = _4833.xyz / float3(_4835);
                            if (_4835 <= 0.0)
                            {
                                _4817 = true;
                            }
                            else
                            {
                                _4817 = abs(_4816.x) > 1.0;
                            }
                            if (_4817)
                            {
                                _4817 = true;
                            }
                            else
                            {
                                _4817 = abs(_4816.y) > 1.0;
                            }
                            if (_4817)
                            {
                                _4817 = true;
                            }
                            else
                            {
                                _4817 = _4816.z < 0.0;
                            }
                            if (_4817)
                            {
                                _4817 = true;
                            }
                            else
                            {
                                _4817 = _4816.z > 1.0;
                            }
                            if (_4817)
                            {
                                _4815 = 1.0;
                                break;
                            }
                            float3 _4871 = _4816;
                            float2 _4875 = (_4871.xy * float2(0.5, -0.5)) + float2(0.5);
                            float3 _5830 = _4871;
                            _5830.x = _4875.x;
                            _5830.y = _4875.y;
                            _4816 = _5830;
                        }
                        if (draw.boundShadow.data[_2643].z == 3.0)
                        {
                            _4818 = 1;
                        }
                        else
                        {
                            _4818 = 0;
                        }
                        int _4895 = -_4818;
                        int _4819 = _4895;
                        float _4820 = 0.0;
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
                                float2 _4928 = draw.boundShadow.data[_2677].xy + (fast::clamp((_4816.xy * _4828) + float2(float(_4821), float(_4819)), float2(0.5), _4828 - float2(0.5)) / _4813);
                                float _4930 = _4928.y;
                                _4928.y = mix(_4930, 1.0 - _4930, draw.options.z);
                                if ((_4816.z - draw.boundShadow.data[_2643].x) > dot(shadowImage.sample(shadowImageSmplr, _4928, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    _4823 = 1.0;
                                }
                                else
                                {
                                    _4823 = 0.0;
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
                            _4820 = 9.0;
                        }
                        else
                        {
                            _4820 = 1.0;
                        }
                        _4815 = 1.0 - ((draw.boundShadow.data[_2643].y * _4963) / _4820);
                        break;
                    } while(false);
                    occlusion_1 = occlusion * _4815;
                }
                else
                {
                    occlusion_1 = occlusion;
                }
            }
            float3 radiance = ((draw.environment.data[_2556].xyz * gain_1) * gain_1) * occlusion_1;
            float3 direction = rgb / float3(_2538);
            if (draw.physical.x > 0.0)
            {
                do
                {
                    float _5669 = precise::max(dot(normal, direction), 0.0);
                    if (_5669 <= 0.0)
                    {
                        _5664 = float3(0.0);
                        break;
                    }
                    float _5674 = precise::max(dot(normal, eye), 0.001000000047497451305389404296875);
                    float3 _5675 = eye + direction;
                    float3 _5679 = _5675 * rsqrt(precise::max(dot(_5675, _5675), 9.9999999747524270787835121154785e-07));
                    float _5681 = precise::max(dot(normal, _5679), 0.0);
                    float _5684 = precise::max(roughness, 0.0900000035762786865234375);
                    float _5687 = ((_5684 * _5684) * _5684) * _5684;
                    float _5691 = ((_5681 * _5681) * (_5687 - 1.0)) + 1.0;
                    float _5696 = 1.0 - _5687;
                    float3 _5710 = mix(float3(0.039999999105930328369140625), albedo, float3(metallic));
                    float3 _5715 = _5710 + ((float3(1.0) - _5710) * powr(1.0 - fast::clamp(dot(eye, _5679), 0.0, 1.0), 5.0));
                    _5664 = (((((float3(1.0) - _5715) * albedo) * (1.0 - metallic)) * float3(0.3183098733425140380859375)) + ((_5715 * (_5687 / ((3.1415927410125732421875 * _5691) * _5691))) * (0.5 / precise::max((_5669 * sqrt(((_5674 * _5674) * _5696) + _5687)) + (_5674 * sqrt(((_5669 * _5669) * _5696) + _5687)), 9.9999997473787516355514526367188e-06)))) * _5669;
                    break;
                } while(false);
                reflected += (radiance * _5664);
            }
            else
            {
                light += (radiance * precise::max(dot(normal, direction), 0.0));
            }
            radius++;
            continue;
        }
        if (draw.material.z > 0.0)
        {
            rgb = albedo;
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
            rgb = normal;
        }
        float fog = (draw.environment.data[1].w * length(in.input_worldPosition - draw.environment.data[2].xyz)) * exp(fast::clamp((-(in.input_worldPosition.y - draw.environment.data[3].x)) * draw.environment.data[2].w, -20.0, 20.0));
        float3 fogOffset = in.input_worldPosition - draw.environment.data[2].xyz;
        float3 _3084 = fogOffset / float3(precise::max(length(fogOffset), 9.9999999747524270787835121154785e-07));
        float3 sun;
        if (draw.environment.data[3].y > 0.0)
        {
            radius = 0;
            for (;;)
            {
                bool _227_ladder_break = false;
                do
                {
                    if (!(radius < int(draw.environment.data[0].w)))
                    {
                        sun = draw.environment.data[1].xyz;
                        _227_ladder_break = true;
                        break;
                    }
                    int _3099 = 2 * radius;
                    int _3100 = 4 + _3099;
                    if (draw.environment.data[_3100].w != 0.0)
                    {
                        break;
                    }
                    if (length(draw.environment.data[22].xyz) > 0.0)
                    {
                        sun = draw.environment.data[22].xyz;
                    }
                    else
                    {
                        sun = draw.environment.data[_3100].xyz;
                    }
                    float _3138 = draw.environment.data[3].z * draw.environment.data[3].z;
                    sun = draw.environment.data[1].xyz + (((draw.environment.data[5 + _3099].xyz * draw.environment.data[3].y) * (1.0 - _3138)) / float3(powr(precise::max((1.0 + _3138) - ((2.0 * draw.environment.data[3].z) * dot(_3084, fast::normalize(sun))), 9.9999997473787516355514526367188e-05), 1.5)));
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
            sun = draw.environment.data[1].xyz;
        }
        float localFog = (draw.environment.data[20].w * length(in.input_worldPosition - draw.environment.data[2].xyz)) * exp(fast::clamp((-(in.input_worldPosition.y - draw.environment.data[21].x)) * draw.environment.data[21].y, -20.0, 20.0));
        out.entryPointParam_mesh3dFragment = float4(mix(mix(rgb, sun, float3(1.0 - exp((-fog) * fog))), draw.environment.data[20].xyz, float3(1.0 - exp((-localFog) * localFog))) * alpha, alpha);
        break;
    } while(false);
    return out;
}

