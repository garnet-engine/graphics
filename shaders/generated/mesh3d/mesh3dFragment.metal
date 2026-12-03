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
    float4 uvSets;
};

constant float _5695 = {};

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

fragment mesh3dFragment_out mesh3dFragment(mesh3dFragment_in in [[stage_in]], constant Draw3D_std140& draw [[buffer(2)]], texture2d<float> base [[texture(0)]], texture2d<float> shadowImage [[texture(1)]], texture2d<float> metallicRoughnessMap [[texture(3)]], texture2d<float> normalMap [[texture(4)]], texture2d<float> occlusionMap [[texture(5)]], texture2d<float> emissiveMap [[texture(6)]], texture2d<float> specularImage [[texture(7)]], texture2d<float> sceneDepthImage [[texture(8)]], sampler baseSmplr [[sampler(0)]], sampler shadowImageSmplr [[sampler(1)]], sampler metallicRoughnessMapSmplr [[sampler(3)]], sampler normalMapSmplr [[sampler(4)]], sampler occlusionMapSmplr [[sampler(5)]], sampler emissiveMapSmplr [[sampler(6)]], sampler specularImageSmplr [[sampler(7)]], sampler sceneDepthImageSmplr [[sampler(8)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    bool _3600 = false;
    mesh3dFragment_out out = {};
    do
    {
        if ((dot(draw.clipPlane.xyz, in.input_worldPosition) + draw.clipPlane.w) < 0.0)
        {
            discard_fragment();
        }
        float2 _5574 = in.input_texcoord;
        float2 _5575 = in.input_texcoord1;
        float2 _5576 = in.input_texcoord2;
        float2 _5577 = in.input_texcoord3;
        float2 _3180;
        do
        {
            if (draw.material.w > 2.5)
            {
                _3180 = _5577;
                break;
            }
            if (draw.material.w > 1.5)
            {
                _3180 = _5576;
                break;
            }
            if (draw.material.w > 0.5)
            {
                _3180 = _5575;
                break;
            }
            _3180 = _5574;
            break;
        } while(false);
        float3 _3206 = float3(_3180, 1.0);
        float _3210 = dot(draw.uvU.xyz, _3206);
        float _3214 = dot(draw.uvV.xyz, _3206);
        float2 _3203;
        if (draw.options.y > 0.0)
        {
            _3203 = float2(_3210, 1.0 - _3214);
        }
        else
        {
            _3203 = float2(_3210, _3214);
        }
        float4 _sampled = base.sample(baseSmplr, _3203);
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
            float3 _433 = fract(float3(1.0, 255.0, 65025.0) * fast::clamp(gl_FragCoord.z, 0.0, 0.999999940395355224609375));
            float2 _439 = _433.xy - (_433.yz * float2(0.0039215688593685626983642578125));
            float3 _5625 = _433;
            _5625.x = _439.x;
            _5625.y = _439.y;
            out.entryPointParam_mesh3dFragment = float4(_5625, 1.0);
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
            uint2 _3232 = uint2(sceneDepthImage.get_width(), sceneDepthImage.get_height());
            float4 _sampled_1 = sceneDepthImage.read(uint2(int3(clamp(int2(floor(gl_FragCoord.xy)), int2(0), int2(float2(float(_3232.x), float(_3232.y))) - int2(1)), 0).xy), 0);
            float sceneD = _sampled_1.x;
            if (sceneD < 1.0)
            {
                float2 _521 = ((gl_FragCoord.xy * draw.sceneDepthParams.xy) * 2.0) - float2(1.0);
                _521.y = _521.y * draw.sceneDepthParams.w;
                float4 _535 = draw.inverseViewProjection * float4(_521, sceneD, 1.0);
                alpha *= smoothstep(0.0, draw.sceneDepthParams.z, length((_535.xyz / float3(_535.w)) - in.input_worldPosition));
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
            float4 _5631 = texel;
            _5631.x = normal.x;
            _5631.y = normal.y;
            _5631.z = normal.z;
            texel = _5631;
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
            float2 _5582 = in.input_texcoord;
            float2 _5583 = in.input_texcoord1;
            float2 _5584 = in.input_texcoord2;
            float2 _5585 = in.input_texcoord3;
            float2 _3257;
            do
            {
                if (draw.uvSets.x > 2.5)
                {
                    _3257 = _5585;
                    break;
                }
                if (draw.uvSets.x > 1.5)
                {
                    _3257 = _5584;
                    break;
                }
                if (draw.uvSets.x > 0.5)
                {
                    _3257 = _5583;
                    break;
                }
                _3257 = _5582;
                break;
            } while(false);
            float2 _3280;
            if (draw.mapFlags.x < 0.0)
            {
                _3280 = float2(_3257.x, 1.0 - _3257.y);
            }
            else
            {
                _3280 = _3257;
            }
            float4 _sampled_2 = metallicRoughnessMap.sample(metallicRoughnessMapSmplr, _3280);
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
            float2 _5590 = in.input_texcoord;
            float2 _5591 = in.input_texcoord1;
            float2 _5592 = in.input_texcoord2;
            float2 _5593 = in.input_texcoord3;
            float2 _3293;
            do
            {
                if (draw.uvSets.y > 2.5)
                {
                    _3293 = _5593;
                    break;
                }
                if (draw.uvSets.y > 1.5)
                {
                    _3293 = _5592;
                    break;
                }
                if (draw.uvSets.y > 0.5)
                {
                    _3293 = _5591;
                    break;
                }
                _3293 = _5590;
                break;
            } while(false);
            float2 _3316;
            if (draw.mapFlags.y < 0.0)
            {
                _3316 = float2(_3293.x, 1.0 - _3293.y);
            }
            else
            {
                _3316 = _3293;
            }
            float4 _sampled_3 = normalMap.sample(normalMapSmplr, _3316);
            float3 _3330 = dfdx(in.input_worldPosition);
            float3 _3337 = dfdy(in.input_worldPosition);
            float3 _3334 = -_3337;
            float2 _3340 = dfdx(_3293);
            float2 _3347 = dfdy(_3293);
            float2 _3344 = -_3347;
            float3 _3349;
            do
            {
                float _3355 = _3340.x;
                float _3356 = _3344.y;
                float _3358 = _3340.y;
                float _3359 = _3344.x;
                float _3361 = (_3355 * _3356) - (_3358 * _3359);
                if (abs(_3361) < 9.999999717180685365747194737196e-10)
                {
                    _3349 = normal;
                    break;
                }
                float _3414;
                if (_3361 > 0.0)
                {
                    _3414 = 1.0;
                }
                else
                {
                    if (_3361 < 0.0)
                    {
                        _3414 = -1.0;
                    }
                    else
                    {
                        _3414 = 0.0;
                    }
                }
                float3 _3370 = ((_3330 * _3356) - (_3334 * _3358)) * _3414;
                float3 _3373 = _3370 - (normal * dot(normal, _3370));
                float _3374 = dot(_3373, _3373);
                if (_3374 < 9.9999999600419720025001879548654e-13)
                {
                    _3349 = normal;
                    break;
                }
                float3 _3379 = _3373 * rsqrt(_3374);
                float3 _3380 = cross(normal, _3379);
                float _3350;
                if (dot(_3380, ((_3334 * _3355) - (_3330 * _3359)) * _3414) < 0.0)
                {
                    _3350 = -1.0;
                }
                else
                {
                    _3350 = 1.0;
                }
                float3 _3394 = (_sampled_3.xyz * 2.0) - float3(1.0);
                float3 _3404 = ((_3379 * (_3394.x * draw.physical.w)) + ((_3380 * _3350) * (_3394.y * draw.physical.w))) + (normal * _3394.z);
                float3 _3351;
                if (dot(_3404, _3404) > 9.9999999600419720025001879548654e-13)
                {
                    _3351 = fast::normalize(_3404);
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
        if (draw.mapFlags.z != 0.0)
        {
            float2 _5598 = in.input_texcoord;
            float2 _5599 = in.input_texcoord1;
            float2 _5600 = in.input_texcoord2;
            float2 _5601 = in.input_texcoord3;
            float2 _3427;
            do
            {
                if (draw.uvSets.z > 2.5)
                {
                    _3427 = _5601;
                    break;
                }
                if (draw.uvSets.z > 1.5)
                {
                    _3427 = _5600;
                    break;
                }
                if (draw.uvSets.z > 0.5)
                {
                    _3427 = _5599;
                    break;
                }
                _3427 = _5598;
                break;
            } while(false);
            float2 _3450;
            if (draw.mapFlags.z < 0.0)
            {
                _3450 = float2(_3427.x, 1.0 - _3427.y);
            }
            else
            {
                _3450 = _3427;
            }
            ambientOcclusion = mix(1.0, occlusionMap.sample(occlusionMapSmplr, _3450).x, draw.emission.w);
        }
        else
        {
            ambientOcclusion = 1.0;
        }
        float3 mappedEmission;
        if (draw.mapFlags.w != 0.0)
        {
            float2 _5606 = in.input_texcoord;
            float2 _5607 = in.input_texcoord1;
            float2 _5608 = in.input_texcoord2;
            float2 _5609 = in.input_texcoord3;
            float2 _3463;
            do
            {
                if (draw.uvSets.w > 2.5)
                {
                    _3463 = _5609;
                    break;
                }
                if (draw.uvSets.w > 1.5)
                {
                    _3463 = _5608;
                    break;
                }
                if (draw.uvSets.w > 0.5)
                {
                    _3463 = _5607;
                    break;
                }
                _3463 = _5606;
                break;
            } while(false);
            float2 _3486;
            if (draw.mapFlags.w < 0.0)
            {
                _3486 = float2(_3463.x, 1.0 - _3463.y);
            }
            else
            {
                _3486 = _3463;
            }
            mappedEmission = draw.emission.xyz * emissiveMap.sample(emissiveMapSmplr, _3486).xyz;
        }
        else
        {
            mappedEmission = draw.emission.xyz;
        }
        float3 albedo = (texel.xyz * draw.tint.xyz) * in.input_vertexColor.xyz;
        int debugView = int(draw.options.w + 0.5);
        if (debugView != 0)
        {
            float4 _3499;
            do
            {
                if (debugView == 1)
                {
                    _3499 = float4(0.819999992847442626953125, 0.89999997615814208984375, 1.0, 1.0);
                    break;
                }
                if (debugView == 2)
                {
                    _3499 = float4(albedo * alpha, alpha);
                    break;
                }
                if (debugView == 3)
                {
                    _3499 = float4((normal * 0.5) + float3(0.5), 1.0);
                    break;
                }
                if (debugView == 4)
                {
                    float _3530 = exp(length(in.input_worldPosition - draw.environment.data[2].xyz) * (-0.039999999105930328369140625));
                    _3499 = float4(_3530, _3530, _3530, 1.0);
                    break;
                }
                if (debugView == 5)
                {
                    _3499 = float4(0.10999999940395355224609375, 0.04500000178813934326171875, 0.017999999225139617919921875, 0.10999999940395355224609375);
                    break;
                }
                float4x4 _3591 = transpose(float4x4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                float4x4 _3595 = transpose(float4x4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                float4x4 _3599 = transpose(float4x4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                _3600 = false;
                int _3601;
                do
                {
                    int _3612 = int(draw.cascadeShadow.data[13].x);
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
                        float4 _3640 = float4(in.input_worldPosition, 1.0) * _3603;
                        float _3642 = _3640.w;
                        float3 _3644 = _3640.xyz / float3(_3642);
                        if (_3642 > 0.0)
                        {
                            _3604 = abs(_3644.x) <= 1.0;
                        }
                        else
                        {
                            _3604 = false;
                        }
                        if (_3604)
                        {
                            _3605 = abs(_3644.y) <= 1.0;
                        }
                        else
                        {
                            _3605 = false;
                        }
                        if (_3605)
                        {
                            _3606 = _3644.z >= 0.0;
                        }
                        else
                        {
                            _3606 = false;
                        }
                        if (_3606)
                        {
                            _3607 = _3644.z <= 1.0;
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
                    _3500 = float3(1.0, 0.25, 0.20000000298023223876953125);
                }
                else
                {
                    if (_3601 == 1)
                    {
                        _3500 = float3(0.25, 1.0, 0.300000011920928955078125);
                    }
                    else
                    {
                        if (_3601 == 2)
                        {
                            _3500 = float3(0.300000011920928955078125, 0.449999988079071044921875, 1.0);
                        }
                        else
                        {
                            _3500 = float3(0.5);
                        }
                    }
                }
                _3499 = float4(_3500 * ((dot(albedo, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)) * 0.5) + 0.5), 1.0);
                break;
            } while(false);
            out.entryPointParam_mesh3dFragment = _3499;
            break;
        }
        float3 toEye = draw.environment.data[2].xyz - in.input_worldPosition;
        float3 eye = toEye * rsqrt(precise::max(dot(toEye, toEye), 9.9999999747524270787835121154785e-07));
        float3 _3688 = normal * normal;
        float3 _3685;
        if (normal.x >= 0.0)
        {
            _3685 = draw.diffuseProbe.data[0].xyz;
        }
        else
        {
            _3685 = draw.diffuseProbe.data[1].xyz;
        }
        float3 _3695 = _3685;
        if (normal.y >= 0.0)
        {
            _3685 = draw.diffuseProbe.data[2].xyz;
        }
        else
        {
            _3685 = draw.diffuseProbe.data[3].xyz;
        }
        float3 _3703 = _3685;
        if (normal.z >= 0.0)
        {
            _3685 = draw.diffuseProbe.data[4].xyz;
        }
        else
        {
            _3685 = draw.diffuseProbe.data[5].xyz;
        }
        float3 reflected_1 = (((draw.environment.data[0].xyz + (((_3695 * _3688.x) + (_3703 * _3688.y)) + (_3685 * _3688.z))) * albedo) * (1.0 - metallic)) * ambientOcclusion;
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
            float3 _3715;
            if (dot(eye, eye) > 0.0)
            {
                _3715 = fast::normalize(reflect(-eye, normal));
            }
            else
            {
                _3715 = normal;
            }
            float3 _3716;
            if (abs(_3715.y) < 0.89999997615814208984375)
            {
                _3716 = float3(0.0, 1.0, 0.0);
            }
            else
            {
                _3716 = float3(1.0, 0.0, 0.0);
            }
            float3 _3737 = fast::normalize(cross(_3716, _3715));
            float _3740 = roughness * roughness;
            float _3812 = acos(fast::clamp(_3715.y, -1.0, 1.0)) * 0.3183098733425140380859375;
            float3 _3747 = _3737 * _3740;
            float3 _3750 = fast::normalize(_3715 + _3747);
            float _3826 = acos(fast::clamp(_3750.y, -1.0, 1.0)) * 0.3183098733425140380859375;
            float3 _3758 = fast::normalize(_3715 - _3747);
            float _3840 = acos(fast::clamp(_3758.y, -1.0, 1.0)) * 0.3183098733425140380859375;
            float3 _3765 = cross(_3715, _3737) * _3740;
            float3 _3768 = fast::normalize(_3715 + _3765);
            float _3854 = acos(fast::clamp(_3768.y, -1.0, 1.0)) * 0.3183098733425140380859375;
            float3 _3777 = fast::normalize(_3715 - _3765);
            float _3868 = acos(fast::clamp(_3777.y, -1.0, 1.0)) * 0.3183098733425140380859375;
            float3 _3785 = mix(float3(0.039999999105930328369140625), albedo, float3(metallic));
            float3 _3800 = mix(specularImage.sample(specularImageSmplr, float2(fract(precise::atan2(_3715.z, _3715.x) * 0.15915493667125701904296875), mix(_3812, 1.0 - _3812, draw.environment.data[21].w))).xyz, (((specularImage.sample(specularImageSmplr, float2(fract(precise::atan2(_3750.z, _3750.x) * 0.15915493667125701904296875), mix(_3826, 1.0 - _3826, draw.environment.data[21].w))).xyz + specularImage.sample(specularImageSmplr, float2(fract(precise::atan2(_3758.z, _3758.x) * 0.15915493667125701904296875), mix(_3840, 1.0 - _3840, draw.environment.data[21].w))).xyz) + specularImage.sample(specularImageSmplr, float2(fract(precise::atan2(_3768.z, _3768.x) * 0.15915493667125701904296875), mix(_3854, 1.0 - _3854, draw.environment.data[21].w))).xyz) + specularImage.sample(specularImageSmplr, float2(fract(precise::atan2(_3777.z, _3777.x) * 0.15915493667125701904296875), mix(_3868, 1.0 - _3868, draw.environment.data[21].w))).xyz) * 0.25, float3(_3740 * 0.800000011920928955078125)) * (_3785 + ((precise::max(float3(1.0 - roughness), _3785) - _3785) * powr(1.0 - precise::max(dot(normal, eye), 0.0), 5.0)));
            reflected = reflected_1 + ((_3800 * draw.environment.data[21].z) * ambientOcclusion);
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
        bool _33;
        float blocked;
        int radius;
        if (draw.shadow.w == 2.0)
        {
            float3 _1554 = in.input_worldPosition - float4(draw.shadowView[3][0], draw.shadowView[3][1], draw.shadowView[3][2], _5695).xyz;
            uint2 _4448 = uint2(shadowImage.get_width(), shadowImage.get_height());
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
                    bool _4512 = _1554.x >= 0.0;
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
                        bool _4495 = _1554.y >= 0.0;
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
                        bool _4480 = _1554.z >= 0.0;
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
                float4 _4586 = float4(_5695, _5695, _5695, draw.shadowView[0][3]);
                float _4527 = _4586.w;
                float4 _4605 = float4(_5695, _5695, _5695, draw.shadowView[1][3]);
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
                    _4457 = float3(0.0, 0.0, -1.0);
                    break;
                }
                float2 _4540 = float2(1.5, 1.0) / float2(float(_4448.x), float(_4448.y));
                _4457 = float3((fast::clamp(((_4461.xy * float2(0.5, -0.5)) / float2(_4461.z)) + float2(0.5), _4540, float2(1.0) - _4540) + float2(float(_4459 - 3 * (_4459 / 3)), float(_4459 / 3))) * float2(0.3333333432674407958984375, 0.5), (_4529 / (_4529 - _4527)) * (1.0 - (_4527 / _4461.z)));
                break;
            } while(false);
            float2 _38;
            if (draw.options.z > 0.0)
            {
                _38 = float2(_4457.x, 1.0 - _4457.y);
            }
            else
            {
                _38 = _4457.xy;
            }
            if ((_4457.z - draw.shadow.x) > dot(shadowImage.sample(shadowImageSmplr, _38, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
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
                _33 = true;
            }
            else
            {
                _33 = draw.shadow.w == 5.0;
            }
            if (_33)
            {
                float4x4 _3952 = transpose(float4x4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                float4x4 _3956 = transpose(float4x4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                float4x4 _3960 = transpose(float4x4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                uint2 _3967 = uint2(shadowImage.get_width(), shadowImage.get_height());
                float2 _3974 = float2(float(_3967.x), float(_3967.y));
                float _3976;
                do
                {
                    int _3990 = int(draw.cascadeShadow.data[13].x);
                    if (_3990 < 2)
                    {
                        _3976 = 1.0;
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
                            _3981 = 0.0;
                            break;
                        }
                        if (_3977 >= _3990)
                        {
                            _3978 = -1;
                            _3981 = 0.0;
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
                        float4 _4018 = float4(in.input_worldPosition, 1.0) * _3979;
                        float _4020 = _4018.w;
                        float3 _4022 = _4018.xyz / float3(_4020);
                        if (_4020 > 0.0)
                        {
                            _3980 = abs(_4022.x) <= 1.0;
                        }
                        else
                        {
                            _3980 = false;
                        }
                        if (_3980)
                        {
                            _3982 = abs(_4022.y) <= 1.0;
                        }
                        else
                        {
                            _3982 = false;
                        }
                        if (_3982)
                        {
                            _3983 = _4022.z >= 0.0;
                        }
                        else
                        {
                            _3983 = false;
                        }
                        if (_3983)
                        {
                            _3984 = _4022.z <= 1.0;
                        }
                        else
                        {
                            _3984 = false;
                        }
                        if (_3984)
                        {
                            _3978 = _3977;
                            _3981 = precise::max(abs(_4022.x), abs(_4022.y));
                            break;
                        }
                        _3977++;
                        continue;
                    }
                    if (_3978 < 0)
                    {
                        _3976 = 1.0;
                        break;
                    }
                    float _4070 = draw.cascadeShadow.data[14].z / float(_3990);
                    bool _4072 = draw.cascadeShadow.data[13].w > 0.5;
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
                    float4 _4090 = float4(draw.cascadeShadow.data[14].x + (float(_3978) * _4070), draw.cascadeShadow.data[14].y, _4070, draw.cascadeShadow.data[14].w);
                    float _4128;
                    do
                    {
                        float4 _4141 = float4(in.input_worldPosition, 1.0) * _3979;
                        float _4143 = _4141.w;
                        float3 _4129 = _4141.xyz / float3(_4143);
                        bool _4130;
                        if (_4143 <= 0.0)
                        {
                            _4130 = true;
                        }
                        else
                        {
                            _4130 = abs(_4129.x) > 1.0;
                        }
                        if (_4130)
                        {
                            _4130 = true;
                        }
                        else
                        {
                            _4130 = abs(_4129.y) > 1.0;
                        }
                        if (_4130)
                        {
                            _4130 = true;
                        }
                        else
                        {
                            _4130 = _4129.z < 0.0;
                        }
                        if (_4130)
                        {
                            _4130 = true;
                        }
                        else
                        {
                            _4130 = _4129.z > 1.0;
                        }
                        if (_4130)
                        {
                            _4128 = 1.0;
                            break;
                        }
                        float3 _4179 = _4129;
                        float2 _4183 = (_4179.xy * float2(0.5, -0.5)) + float2(0.5);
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
                        float _4133 = 0.0;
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
                                float2 _4227 = _4090.xy + (fast::clamp((_4129.xy * _4189) + float2(float(_4134), float(_4132)), float2(0.5), _4189 - float2(0.5)) / _3974);
                                float _4229 = _4227.y;
                                _4227.y = mix(_4229, 1.0 - _4229, draw.options.z);
                                if ((_4129.z - draw.cascadeShadow.data[13].y) > dot(shadowImage.sample(shadowImageSmplr, _4227, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    _4136 = 1.0;
                                }
                                else
                                {
                                    _4136 = 0.0;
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
                            _4133 = 9.0;
                        }
                        else
                        {
                            _4133 = 1.0;
                        }
                        _4128 = 1.0 - ((draw.cascadeShadow.data[13].z * _4260) / _4133);
                        break;
                    } while(false);
                    if (draw.cascadeShadow.data[12].w > 0.0)
                    {
                        _3980 = (_3978 + 1) < _3990;
                    }
                    else
                    {
                        _3980 = false;
                    }
                    if (_3980)
                    {
                        float _4107 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _3981);
                        if (_4107 > 0.0)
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
                            float4 _4119 = float4(draw.cascadeShadow.data[14].x + (float(_4111) * _4070), draw.cascadeShadow.data[14].y, _4070, draw.cascadeShadow.data[14].w);
                            float _4276;
                            do
                            {
                                float4 _4289 = float4(in.input_worldPosition, 1.0) * _3985;
                                float _4291 = _4289.w;
                                float3 _4277 = _4289.xyz / float3(_4291);
                                bool _4278;
                                if (_4291 <= 0.0)
                                {
                                    _4278 = true;
                                }
                                else
                                {
                                    _4278 = abs(_4277.x) > 1.0;
                                }
                                if (_4278)
                                {
                                    _4278 = true;
                                }
                                else
                                {
                                    _4278 = abs(_4277.y) > 1.0;
                                }
                                if (_4278)
                                {
                                    _4278 = true;
                                }
                                else
                                {
                                    _4278 = _4277.z < 0.0;
                                }
                                if (_4278)
                                {
                                    _4278 = true;
                                }
                                else
                                {
                                    _4278 = _4277.z > 1.0;
                                }
                                if (_4278)
                                {
                                    _4276 = 1.0;
                                    break;
                                }
                                float3 _4327 = _4277;
                                float2 _4331 = (_4327.xy * float2(0.5, -0.5)) + float2(0.5);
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
                                float _4281 = 0.0;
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
                                        float2 _4375 = _4119.xy + (fast::clamp((_4277.xy * _4337) + float2(float(_4282), float(_4280)), float2(0.5), _4337 - float2(0.5)) / _3974);
                                        float _4377 = _4375.y;
                                        _4375.y = mix(_4377, 1.0 - _4377, draw.options.z);
                                        if ((_4277.z - draw.cascadeShadow.data[13].y) > dot(shadowImage.sample(shadowImageSmplr, _4375, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                        {
                                            _4284 = 1.0;
                                        }
                                        else
                                        {
                                            _4284 = 0.0;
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
                                    _4281 = 9.0;
                                }
                                else
                                {
                                    _4281 = 1.0;
                                }
                                _4276 = 1.0 - ((draw.cascadeShadow.data[13].z * _4408) / _4281);
                                break;
                            } while(false);
                            _3976 = mix(_4128, _4276, _4107);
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
                    float4 _2293 = draw.shadowView * float4(in.input_worldPosition, 1.0);
                    float _2295 = _2293.w;
                    float3 q = _2293.xyz / float3(_2295);
                    if (_2295 > 0.0)
                    {
                        _33 = all(abs(q.xy) <= float2(1.0));
                    }
                    else
                    {
                        _33 = false;
                    }
                    if (_33)
                    {
                        _33 = q.z >= 0.0;
                    }
                    else
                    {
                        _33 = false;
                    }
                    if (_33)
                    {
                        _33 = q.z <= 1.0;
                    }
                    else
                    {
                        _33 = false;
                    }
                    if (_33)
                    {
                        float2 _3877 = (q.xy * float2(0.5, -0.5)) + float2(0.5);
                        float2 _3872;
                        if (draw.options.z > 0.0)
                        {
                            _3872 = float2(_3877.x, 1.0 - _3877.y);
                        }
                        else
                        {
                            _3872 = _3877;
                        }
                        uint2 _3896 = uint2(shadowImage.get_width(), shadowImage.get_height());
                        float2 _2358 = float2(1.0) / float2(float(_3896.x), float(_3896.y));
                        if (draw.shadow.w == 3.0)
                        {
                            radius = 1;
                        }
                        else
                        {
                            radius = 0;
                        }
                        int _2368 = -radius;
                        int y = _2368;
                        blocked = 0.0;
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
                                if ((q.z - draw.shadow.x) > dot(shadowImage.sample(shadowImageSmplr, (_3872 + (float2(float(x), float(y)) * _2358)), level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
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
        float3 light = draw.environment.data[0].xyz;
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
            if (!(radius < int(draw.environment.data[0].w)))
            {
                break;
            }
            int _2452 = 2 * radius;
            int _2453 = 4 + _2452;
            bool _2457 = draw.environment.data[_2453].w > 0.0;
            if (_2457)
            {
                rgb = draw.environment.data[_2453].xyz - in.input_worldPosition;
            }
            else
            {
                rgb = draw.environment.data[_2453].xyz;
            }
            float _2468 = precise::max(length(rgb), 9.9999999747524270787835121154785e-07);
            if (_2457)
            {
                gain = precise::max(1.0 - (_2468 / draw.environment.data[_2453].w), 0.0);
            }
            else
            {
                gain = 1.0;
            }
            int _2486 = 5 + _2452;
            if (dot(draw.spotCones.data[radius].xyz, draw.spotCones.data[radius].xyz) > 0.0)
            {
                _4609 = smoothstep(draw.spotCones.data[radius].w, draw.environment.data[_2486].w, dot(-(rgb / float3(_2468)), draw.spotCones.data[radius].xyz));
            }
            else
            {
                _4609 = 1.0;
            }
            float gain_1 = gain * _4609;
            if (directionalShadow)
            {
                _33 = draw.environment.data[_2453].w == 0.0;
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
                if (draw.shadow.w == 2.0)
                {
                    caster = _2457;
                }
                else
                {
                    caster = false;
                }
                if (caster)
                {
                    _45 = length(draw.environment.data[_2453].xyz - float4(draw.shadowView[3][0], draw.shadowView[3][1], draw.shadowView[3][2], _5695).xyz) < 9.9999997473787516355514526367188e-05;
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
                occlusion = 1.0;
            }
            if (caster)
            {
                blocked = 1.0;
            }
            int slot = radius * 6;
            int _2573 = slot + 5;
            if (draw.boundShadow.data[_2573].z == 4.0)
            {
                _45 = true;
            }
            else
            {
                _45 = draw.boundShadow.data[_2573].z == 5.0;
            }
            if (_45)
            {
                float4x4 _5036 = transpose(float4x4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                float4x4 _5040 = transpose(float4x4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                float4x4 _5044 = transpose(float4x4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                uint2 _5051 = uint2(shadowImage.get_width(), shadowImage.get_height());
                float2 _5058 = float2(float(_5051.x), float(_5051.y));
                do
                {
                    int _5074 = int(draw.cascadeShadow.data[13].x);
                    if (_5074 < 2)
                    {
                        _5060 = 1.0;
                        break;
                    }
                    int _5061 = 0;
                    for (;;)
                    {
                        if (!(_5061 < 3))
                        {
                            _5062 = -1;
                            _5065 = 0.0;
                            break;
                        }
                        if (_5061 >= _5074)
                        {
                            _5062 = -1;
                            _5065 = 0.0;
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
                        float4 _5102 = float4(in.input_worldPosition, 1.0) * _5063;
                        float _5104 = _5102.w;
                        float3 _5106 = _5102.xyz / float3(_5104);
                        if (_5104 > 0.0)
                        {
                            _5064 = abs(_5106.x) <= 1.0;
                        }
                        else
                        {
                            _5064 = false;
                        }
                        if (_5064)
                        {
                            _5066 = abs(_5106.y) <= 1.0;
                        }
                        else
                        {
                            _5066 = false;
                        }
                        if (_5066)
                        {
                            _5067 = _5106.z >= 0.0;
                        }
                        else
                        {
                            _5067 = false;
                        }
                        if (_5067)
                        {
                            _5068 = _5106.z <= 1.0;
                        }
                        else
                        {
                            _5068 = false;
                        }
                        if (_5068)
                        {
                            _5062 = _5061;
                            _5065 = precise::max(abs(_5106.x), abs(_5106.y));
                            break;
                        }
                        _5061++;
                        continue;
                    }
                    if (_5062 < 0)
                    {
                        _5060 = 1.0;
                        break;
                    }
                    float _5154 = draw.cascadeShadow.data[14].z / float(_5074);
                    bool _5156 = draw.cascadeShadow.data[13].w > 0.5;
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
                    float4 _5174 = float4(draw.cascadeShadow.data[14].x + (float(_5062) * _5154), draw.cascadeShadow.data[14].y, _5154, draw.cascadeShadow.data[14].w);
                    do
                    {
                        float4 _5225 = float4(in.input_worldPosition, 1.0) * _5063;
                        float _5227 = _5225.w;
                        float3 _5213 = _5225.xyz / float3(_5227);
                        if (_5227 <= 0.0)
                        {
                            _5214 = true;
                        }
                        else
                        {
                            _5214 = abs(_5213.x) > 1.0;
                        }
                        if (_5214)
                        {
                            _5214 = true;
                        }
                        else
                        {
                            _5214 = abs(_5213.y) > 1.0;
                        }
                        if (_5214)
                        {
                            _5214 = true;
                        }
                        else
                        {
                            _5214 = _5213.z < 0.0;
                        }
                        if (_5214)
                        {
                            _5214 = true;
                        }
                        else
                        {
                            _5214 = _5213.z > 1.0;
                        }
                        if (_5214)
                        {
                            _5212 = 1.0;
                            break;
                        }
                        float3 _5263 = _5213;
                        float2 _5267 = (_5263.xy * float2(0.5, -0.5)) + float2(0.5);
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
                        float _5217 = 0.0;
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
                                float2 _5311 = _5174.xy + (fast::clamp((_5213.xy * _5273) + float2(float(_5218), float(_5216)), float2(0.5), _5273 - float2(0.5)) / _5058);
                                float _5313 = _5311.y;
                                _5311.y = mix(_5313, 1.0 - _5313, draw.options.z);
                                if ((_5213.z - draw.cascadeShadow.data[13].y) > dot(shadowImage.sample(shadowImageSmplr, _5311, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    _5220 = 1.0;
                                }
                                else
                                {
                                    _5220 = 0.0;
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
                            _5217 = 9.0;
                        }
                        else
                        {
                            _5217 = 1.0;
                        }
                        _5212 = 1.0 - ((draw.cascadeShadow.data[13].z * _5344) / _5217);
                        break;
                    } while(false);
                    if (draw.cascadeShadow.data[12].w > 0.0)
                    {
                        _5064 = (_5062 + 1) < _5074;
                    }
                    else
                    {
                        _5064 = false;
                    }
                    if (_5064)
                    {
                        float _5191 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _5065);
                        if (_5191 > 0.0)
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
                            float4 _5203 = float4(draw.cascadeShadow.data[14].x + (float(_5195) * _5154), draw.cascadeShadow.data[14].y, _5154, draw.cascadeShadow.data[14].w);
                            do
                            {
                                float4 _5373 = float4(in.input_worldPosition, 1.0) * _5069;
                                float _5375 = _5373.w;
                                float3 _5361 = _5373.xyz / float3(_5375);
                                if (_5375 <= 0.0)
                                {
                                    _5362 = true;
                                }
                                else
                                {
                                    _5362 = abs(_5361.x) > 1.0;
                                }
                                if (_5362)
                                {
                                    _5362 = true;
                                }
                                else
                                {
                                    _5362 = abs(_5361.y) > 1.0;
                                }
                                if (_5362)
                                {
                                    _5362 = true;
                                }
                                else
                                {
                                    _5362 = _5361.z < 0.0;
                                }
                                if (_5362)
                                {
                                    _5362 = true;
                                }
                                else
                                {
                                    _5362 = _5361.z > 1.0;
                                }
                                if (_5362)
                                {
                                    _5360 = 1.0;
                                    break;
                                }
                                float3 _5411 = _5361;
                                float2 _5415 = (_5411.xy * float2(0.5, -0.5)) + float2(0.5);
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
                                float _5365 = 0.0;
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
                                        float2 _5459 = _5203.xy + (fast::clamp((_5361.xy * _5421) + float2(float(_5366), float(_5364)), float2(0.5), _5421 - float2(0.5)) / _5058);
                                        float _5461 = _5459.y;
                                        _5459.y = mix(_5461, 1.0 - _5461, draw.options.z);
                                        if ((_5361.z - draw.cascadeShadow.data[13].y) > dot(shadowImage.sample(shadowImageSmplr, _5459, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                        {
                                            _5368 = 1.0;
                                        }
                                        else
                                        {
                                            _5368 = 0.0;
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
                                    _5365 = 9.0;
                                }
                                else
                                {
                                    _5365 = 1.0;
                                }
                                _5360 = 1.0 - ((draw.cascadeShadow.data[13].z * _5492) / _5365);
                                break;
                            } while(false);
                            _5060 = mix(_5212, _5360, _5191);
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
                if (draw.boundShadow.data[_2573].z > 0.0)
                {
                    float4x4 _4643 = transpose(float4x4(draw.boundShadow.data[slot], draw.boundShadow.data[slot + 1], draw.boundShadow.data[slot + 2], draw.boundShadow.data[slot + 3]));
                    int _2607 = slot + 4;
                    uint2 _4650 = uint2(shadowImage.get_width(), shadowImage.get_height());
                    float2 _4657 = float2(float(_4650.x), float(_4650.y));
                    do
                    {
                        float2 _4672 = draw.boundShadow.data[_2607].zw * _4657;
                        if (draw.boundShadow.data[_2573].z == 2.0)
                        {
                            float3 _4727 = in.input_worldPosition - float4(_4643[0].w, _4643[1].w, _4643[2].w, _5695).xyz;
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
                                    bool _4894 = _4727.x >= 0.0;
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
                                        bool _4877 = _4727.y >= 0.0;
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
                                        bool _4862 = _4727.z >= 0.0;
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
                                    _4839 = float3(0.0, 0.0, -1.0);
                                    break;
                                }
                                float2 _4922 = float2(1.5, 1.0) / _4672;
                                _4839 = float3((fast::clamp(((_4843.xy * float2(0.5, -0.5)) / float2(_4843.z)) + float2(0.5), _4922, float2(1.0) - _4922) + float2(float(_4841 - 3 * (_4841 / 3)), float(_4841 / 3))) * float2(0.3333333432674407958984375, 0.5), (_4911 / (_4911 - _4909)) * (1.0 - (_4909 / _4843.z)));
                                break;
                            } while(false);
                            _4660 = _4839;
                            if (_4839.z < 0.0)
                            {
                                _4659 = 1.0;
                                break;
                            }
                        }
                        else
                        {
                            float4 _4677 = float4(in.input_worldPosition, 1.0) * _4643;
                            float _4679 = _4677.w;
                            _4660 = _4677.xyz / float3(_4679);
                            if (_4679 <= 0.0)
                            {
                                _4661 = true;
                            }
                            else
                            {
                                _4661 = abs(_4660.x) > 1.0;
                            }
                            if (_4661)
                            {
                                _4661 = true;
                            }
                            else
                            {
                                _4661 = abs(_4660.y) > 1.0;
                            }
                            if (_4661)
                            {
                                _4661 = true;
                            }
                            else
                            {
                                _4661 = _4660.z < 0.0;
                            }
                            if (_4661)
                            {
                                _4661 = true;
                            }
                            else
                            {
                                _4661 = _4660.z > 1.0;
                            }
                            if (_4661)
                            {
                                _4659 = 1.0;
                                break;
                            }
                            float3 _4715 = _4660;
                            float2 _4719 = (_4715.xy * float2(0.5, -0.5)) + float2(0.5);
                            float3 _5666 = _4715;
                            _5666.x = _4719.x;
                            _5666.y = _4719.y;
                            _4660 = _5666;
                        }
                        if (draw.boundShadow.data[_2573].z == 3.0)
                        {
                            _4662 = 1;
                        }
                        else
                        {
                            _4662 = 0;
                        }
                        int _4739 = -_4662;
                        int _4663 = _4739;
                        float _4664 = 0.0;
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
                                float2 _4772 = draw.boundShadow.data[_2607].xy + (fast::clamp((_4660.xy * _4672) + float2(float(_4665), float(_4663)), float2(0.5), _4672 - float2(0.5)) / _4657);
                                float _4774 = _4772.y;
                                _4772.y = mix(_4774, 1.0 - _4774, draw.options.z);
                                if ((_4660.z - draw.boundShadow.data[_2573].x) > dot(shadowImage.sample(shadowImageSmplr, _4772, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    _4667 = 1.0;
                                }
                                else
                                {
                                    _4667 = 0.0;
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
                            _4664 = 9.0;
                        }
                        else
                        {
                            _4664 = 1.0;
                        }
                        _4659 = 1.0 - ((draw.boundShadow.data[_2573].y * _4807) / _4664);
                        break;
                    } while(false);
                    occlusion_1 = occlusion * _4659;
                }
                else
                {
                    occlusion_1 = occlusion;
                }
            }
            float3 radiance = ((draw.environment.data[_2486].xyz * gain_1) * gain_1) * occlusion_1;
            float3 direction = rgb / float3(_2468);
            if (draw.physical.x > 0.0)
            {
                do
                {
                    float _5513 = precise::max(dot(normal, direction), 0.0);
                    if (_5513 <= 0.0)
                    {
                        _5508 = float3(0.0);
                        break;
                    }
                    float _5518 = precise::max(dot(normal, eye), 0.001000000047497451305389404296875);
                    float3 _5519 = eye + direction;
                    float3 _5523 = _5519 * rsqrt(precise::max(dot(_5519, _5519), 9.9999999747524270787835121154785e-07));
                    float _5525 = precise::max(dot(normal, _5523), 0.0);
                    float _5528 = precise::max(roughness, 0.0900000035762786865234375);
                    float _5531 = ((_5528 * _5528) * _5528) * _5528;
                    float _5535 = ((_5525 * _5525) * (_5531 - 1.0)) + 1.0;
                    float _5540 = 1.0 - _5531;
                    float3 _5554 = mix(float3(0.039999999105930328369140625), albedo, float3(metallic));
                    float3 _5559 = _5554 + ((float3(1.0) - _5554) * powr(1.0 - fast::clamp(dot(eye, _5523), 0.0, 1.0), 5.0));
                    _5508 = (((((float3(1.0) - _5559) * albedo) * (1.0 - metallic)) * float3(0.3183098733425140380859375)) + ((_5559 * (_5531 / ((3.1415927410125732421875 * _5535) * _5535))) * (0.5 / precise::max((_5513 * sqrt(((_5518 * _5518) * _5540) + _5531)) + (_5518 * sqrt(((_5513 * _5513) * _5540) + _5531)), 9.9999997473787516355514526367188e-06)))) * _5513;
                    break;
                } while(false);
                reflected += (radiance * _5508);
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
        float3 _3014 = fogOffset / float3(precise::max(length(fogOffset), 9.9999999747524270787835121154785e-07));
        float3 sun;
        if (draw.environment.data[3].y > 0.0)
        {
            radius = 0;
            for (;;)
            {
                bool _222_ladder_break = false;
                do
                {
                    if (!(radius < int(draw.environment.data[0].w)))
                    {
                        sun = draw.environment.data[1].xyz;
                        _222_ladder_break = true;
                        break;
                    }
                    int _3029 = 2 * radius;
                    int _3030 = 4 + _3029;
                    if (draw.environment.data[_3030].w != 0.0)
                    {
                        break;
                    }
                    if (length(draw.environment.data[22].xyz) > 0.0)
                    {
                        sun = draw.environment.data[22].xyz;
                    }
                    else
                    {
                        sun = draw.environment.data[_3030].xyz;
                    }
                    float _3068 = draw.environment.data[3].z * draw.environment.data[3].z;
                    sun = draw.environment.data[1].xyz + (((draw.environment.data[5 + _3029].xyz * draw.environment.data[3].y) * (1.0 - _3068)) / float3(powr(precise::max((1.0 + _3068) - ((2.0 * draw.environment.data[3].z) * dot(_3014, fast::normalize(sun))), 9.9999997473787516355514526367188e-05), 1.5)));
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
            sun = draw.environment.data[1].xyz;
        }
        float localFog = (draw.environment.data[20].w * length(in.input_worldPosition - draw.environment.data[2].xyz)) * exp(fast::clamp((-(in.input_worldPosition.y - draw.environment.data[21].x)) * draw.environment.data[21].y, -20.0, 20.0));
        out.entryPointParam_mesh3dFragment = float4(mix(mix(rgb, sun, float3(1.0 - exp((-fog) * fog))), draw.environment.data[20].xyz, float3(1.0 - exp((-localFog) * localFog))) * alpha, alpha);
        break;
    } while(false);
    return out;
}

