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
};

constant float _5716 = {};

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
    bool _3621 = false;
    mesh3dFragment_out out = {};
    do
    {
        if ((dot(draw.clipPlane.xyz, in.input_worldPosition) + draw.clipPlane.w) < 0.0)
        {
            discard_fragment();
        }
        float2 _5595 = in.input_texcoord;
        float2 _5596 = in.input_texcoord1;
        float2 _5597 = in.input_texcoord2;
        float2 _5598 = in.input_texcoord3;
        float2 _3185;
        do
        {
            if (draw.material.w > 2.5)
            {
                _3185 = _5598;
                break;
            }
            if (draw.material.w > 1.5)
            {
                _3185 = _5597;
                break;
            }
            if (draw.material.w > 0.5)
            {
                _3185 = _5596;
                break;
            }
            _3185 = _5595;
            break;
        } while(false);
        float3 _3211 = float3(_3185, 1.0);
        float _3215 = dot(draw.uvU.xyz, _3211);
        float _3219 = dot(draw.uvV.xyz, _3211);
        float2 _3208;
        if (draw.options.y > 0.0)
        {
            _3208 = float2(_3215, 1.0 - _3219);
        }
        else
        {
            _3208 = float2(_3215, _3219);
        }
        float4 _sampled = base.sample(baseSmplr, _3208);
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
            float3 _5646 = _433;
            _5646.x = _439.x;
            _5646.y = _439.y;
            out.entryPointParam_mesh3dFragment = float4(_5646, 1.0);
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
            uint2 _3237 = uint2(sceneDepthImage.get_width(), sceneDepthImage.get_height());
            float4 _sampled_1 = sceneDepthImage.read(uint2(int3(clamp(int2(floor(gl_FragCoord.xy)), int2(0), int2(float2(float(_3237.x), float(_3237.y))) - int2(1)), 0).xy), 0);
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
            float4 _5652 = texel;
            _5652.x = normal.x;
            _5652.y = normal.y;
            _5652.z = normal.z;
            texel = _5652;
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
            float _3264 = abs(draw.mapFlags.x) - 1.0;
            float2 _5603 = in.input_texcoord;
            float2 _5604 = in.input_texcoord1;
            float2 _5605 = in.input_texcoord2;
            float2 _5606 = in.input_texcoord3;
            float2 _3266;
            do
            {
                if (_3264 > 2.5)
                {
                    _3266 = _5606;
                    break;
                }
                if (_3264 > 1.5)
                {
                    _3266 = _5605;
                    break;
                }
                if (_3264 > 0.5)
                {
                    _3266 = _5604;
                    break;
                }
                _3266 = _5603;
                break;
            } while(false);
            float2 _3289;
            if (draw.mapFlags.x < 0.0)
            {
                _3289 = float2(_3266.x, 1.0 - _3266.y);
            }
            else
            {
                _3289 = _3266;
            }
            float4 _sampled_2 = metallicRoughnessMap.sample(metallicRoughnessMapSmplr, _3289);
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
            float _3304 = abs(draw.mapFlags.y) - 1.0;
            float2 _5611 = in.input_texcoord;
            float2 _5612 = in.input_texcoord1;
            float2 _5613 = in.input_texcoord2;
            float2 _5614 = in.input_texcoord3;
            float2 _3306;
            do
            {
                if (_3304 > 2.5)
                {
                    _3306 = _5614;
                    break;
                }
                if (_3304 > 1.5)
                {
                    _3306 = _5613;
                    break;
                }
                if (_3304 > 0.5)
                {
                    _3306 = _5612;
                    break;
                }
                _3306 = _5611;
                break;
            } while(false);
            float2 _3329;
            if (draw.mapFlags.y < 0.0)
            {
                _3329 = float2(_3306.x, 1.0 - _3306.y);
            }
            else
            {
                _3329 = _3306;
            }
            float4 _sampled_3 = normalMap.sample(normalMapSmplr, _3329);
            float3 _3343 = dfdx(in.input_worldPosition);
            float3 _3350 = dfdy(in.input_worldPosition);
            float3 _3347 = -_3350;
            float2 _3353 = dfdx(_3306);
            float2 _3360 = dfdy(_3306);
            float2 _3357 = -_3360;
            float3 _3362;
            do
            {
                float _3368 = _3353.x;
                float _3369 = _3357.y;
                float _3371 = _3353.y;
                float _3372 = _3357.x;
                float _3374 = (_3368 * _3369) - (_3371 * _3372);
                if (abs(_3374) < 9.999999717180685365747194737196e-10)
                {
                    _3362 = normal;
                    break;
                }
                float _3427;
                if (_3374 > 0.0)
                {
                    _3427 = 1.0;
                }
                else
                {
                    if (_3374 < 0.0)
                    {
                        _3427 = -1.0;
                    }
                    else
                    {
                        _3427 = 0.0;
                    }
                }
                float3 _3383 = ((_3343 * _3369) - (_3347 * _3371)) * _3427;
                float3 _3386 = _3383 - (normal * dot(normal, _3383));
                float _3387 = dot(_3386, _3386);
                if (_3387 < 9.9999999600419720025001879548654e-13)
                {
                    _3362 = normal;
                    break;
                }
                float3 _3392 = _3386 * rsqrt(_3387);
                float3 _3393 = cross(normal, _3392);
                float _3363;
                if (dot(_3393, ((_3347 * _3368) - (_3343 * _3372)) * _3427) < 0.0)
                {
                    _3363 = -1.0;
                }
                else
                {
                    _3363 = 1.0;
                }
                float3 _3407 = (_sampled_3.xyz * 2.0) - float3(1.0);
                float3 _3417 = ((_3392 * (_3407.x * draw.physical.w)) + ((_3393 * _3363) * (_3407.y * draw.physical.w))) + (normal * _3407.z);
                float3 _3364;
                if (dot(_3417, _3417) > 9.9999999600419720025001879548654e-13)
                {
                    _3364 = fast::normalize(_3417);
                }
                else
                {
                    _3364 = normal;
                }
                _3362 = _3364;
                break;
            } while(false);
            normal = _3362;
        }
        float ambientOcclusion;
        if (draw.mapFlags.z != 0.0)
        {
            float _3442 = abs(draw.mapFlags.z) - 1.0;
            float2 _5619 = in.input_texcoord;
            float2 _5620 = in.input_texcoord1;
            float2 _5621 = in.input_texcoord2;
            float2 _5622 = in.input_texcoord3;
            float2 _3444;
            do
            {
                if (_3442 > 2.5)
                {
                    _3444 = _5622;
                    break;
                }
                if (_3442 > 1.5)
                {
                    _3444 = _5621;
                    break;
                }
                if (_3442 > 0.5)
                {
                    _3444 = _5620;
                    break;
                }
                _3444 = _5619;
                break;
            } while(false);
            float2 _3467;
            if (draw.mapFlags.z < 0.0)
            {
                _3467 = float2(_3444.x, 1.0 - _3444.y);
            }
            else
            {
                _3467 = _3444;
            }
            ambientOcclusion = mix(1.0, occlusionMap.sample(occlusionMapSmplr, _3467).x, draw.emission.w);
        }
        else
        {
            ambientOcclusion = 1.0;
        }
        float3 mappedEmission;
        if (draw.mapFlags.w != 0.0)
        {
            float _3482 = abs(draw.mapFlags.w) - 1.0;
            float2 _5627 = in.input_texcoord;
            float2 _5628 = in.input_texcoord1;
            float2 _5629 = in.input_texcoord2;
            float2 _5630 = in.input_texcoord3;
            float2 _3484;
            do
            {
                if (_3482 > 2.5)
                {
                    _3484 = _5630;
                    break;
                }
                if (_3482 > 1.5)
                {
                    _3484 = _5629;
                    break;
                }
                if (_3482 > 0.5)
                {
                    _3484 = _5628;
                    break;
                }
                _3484 = _5627;
                break;
            } while(false);
            float2 _3507;
            if (draw.mapFlags.w < 0.0)
            {
                _3507 = float2(_3484.x, 1.0 - _3484.y);
            }
            else
            {
                _3507 = _3484;
            }
            mappedEmission = draw.emission.xyz * emissiveMap.sample(emissiveMapSmplr, _3507).xyz;
        }
        else
        {
            mappedEmission = draw.emission.xyz;
        }
        float3 albedo = (texel.xyz * draw.tint.xyz) * in.input_vertexColor.xyz;
        int debugView = int(draw.options.w + 0.5);
        if (debugView != 0)
        {
            float4 _3520;
            do
            {
                if (debugView == 1)
                {
                    _3520 = float4(0.819999992847442626953125, 0.89999997615814208984375, 1.0, 1.0);
                    break;
                }
                if (debugView == 2)
                {
                    _3520 = float4(albedo * alpha, alpha);
                    break;
                }
                if (debugView == 3)
                {
                    _3520 = float4((normal * 0.5) + float3(0.5), 1.0);
                    break;
                }
                if (debugView == 4)
                {
                    float _3551 = exp(length(in.input_worldPosition - draw.environment.data[2].xyz) * (-0.039999999105930328369140625));
                    _3520 = float4(_3551, _3551, _3551, 1.0);
                    break;
                }
                if (debugView == 5)
                {
                    _3520 = float4(0.10999999940395355224609375, 0.04500000178813934326171875, 0.017999999225139617919921875, 0.10999999940395355224609375);
                    break;
                }
                float4x4 _3612 = transpose(float4x4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                float4x4 _3616 = transpose(float4x4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                float4x4 _3620 = transpose(float4x4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                _3621 = false;
                int _3622;
                do
                {
                    int _3633 = int(draw.cascadeShadow.data[13].x);
                    if (_3633 < 2)
                    {
                        _3621 = true;
                        _3622 = -1;
                        break;
                    }
                    int _3623 = 0;
                    float4x4 _3624;
                    bool _3625;
                    bool _3626;
                    bool _3627;
                    bool _3628;
                    for (;;)
                    {
                        if (!(_3623 < 3))
                        {
                            break;
                        }
                        if (_3623 >= _3633)
                        {
                            break;
                        }
                        if (_3623 == 0)
                        {
                            _3624 = _3612;
                        }
                        else
                        {
                            if (_3623 == 1)
                            {
                                _3624 = _3616;
                            }
                            else
                            {
                                _3624 = _3620;
                            }
                        }
                        float4 _3661 = float4(in.input_worldPosition, 1.0) * _3624;
                        float _3663 = _3661.w;
                        float3 _3665 = _3661.xyz / float3(_3663);
                        if (_3663 > 0.0)
                        {
                            _3625 = abs(_3665.x) <= 1.0;
                        }
                        else
                        {
                            _3625 = false;
                        }
                        if (_3625)
                        {
                            _3626 = abs(_3665.y) <= 1.0;
                        }
                        else
                        {
                            _3626 = false;
                        }
                        if (_3626)
                        {
                            _3627 = _3665.z >= 0.0;
                        }
                        else
                        {
                            _3627 = false;
                        }
                        if (_3627)
                        {
                            _3628 = _3665.z <= 1.0;
                        }
                        else
                        {
                            _3628 = false;
                        }
                        if (_3628)
                        {
                            _3621 = true;
                            _3622 = _3623;
                            break;
                        }
                        _3623++;
                        continue;
                    }
                    if (_3621)
                    {
                        break;
                    }
                    _3621 = true;
                    _3622 = -1;
                    break;
                } while(false);
                float3 _3521;
                if (_3622 == 0)
                {
                    _3521 = float3(1.0, 0.25, 0.20000000298023223876953125);
                }
                else
                {
                    if (_3622 == 1)
                    {
                        _3521 = float3(0.25, 1.0, 0.300000011920928955078125);
                    }
                    else
                    {
                        if (_3622 == 2)
                        {
                            _3521 = float3(0.300000011920928955078125, 0.449999988079071044921875, 1.0);
                        }
                        else
                        {
                            _3521 = float3(0.5);
                        }
                    }
                }
                _3520 = float4(_3521 * ((dot(albedo, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)) * 0.5) + 0.5), 1.0);
                break;
            } while(false);
            out.entryPointParam_mesh3dFragment = _3520;
            break;
        }
        float3 toEye = draw.environment.data[2].xyz - in.input_worldPosition;
        float3 eye = toEye * rsqrt(precise::max(dot(toEye, toEye), 9.9999999747524270787835121154785e-07));
        float3 _3709 = normal * normal;
        float3 _3706;
        if (normal.x >= 0.0)
        {
            _3706 = draw.diffuseProbe.data[0].xyz;
        }
        else
        {
            _3706 = draw.diffuseProbe.data[1].xyz;
        }
        float3 _3716 = _3706;
        if (normal.y >= 0.0)
        {
            _3706 = draw.diffuseProbe.data[2].xyz;
        }
        else
        {
            _3706 = draw.diffuseProbe.data[3].xyz;
        }
        float3 _3724 = _3706;
        if (normal.z >= 0.0)
        {
            _3706 = draw.diffuseProbe.data[4].xyz;
        }
        else
        {
            _3706 = draw.diffuseProbe.data[5].xyz;
        }
        float3 reflected_1 = (((draw.environment.data[0].xyz + (((_3716 * _3709.x) + (_3724 * _3709.y)) + (_3706 * _3709.z))) * albedo) * (1.0 - metallic)) * ambientOcclusion;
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
            float3 _3736;
            if (dot(eye, eye) > 0.0)
            {
                _3736 = fast::normalize(reflect(-eye, normal));
            }
            else
            {
                _3736 = normal;
            }
            float3 _3737;
            if (abs(_3736.y) < 0.89999997615814208984375)
            {
                _3737 = float3(0.0, 1.0, 0.0);
            }
            else
            {
                _3737 = float3(1.0, 0.0, 0.0);
            }
            float3 _3758 = fast::normalize(cross(_3737, _3736));
            float _3761 = roughness * roughness;
            float _3833 = acos(fast::clamp(_3736.y, -1.0, 1.0)) * 0.3183098733425140380859375;
            float3 _3768 = _3758 * _3761;
            float3 _3771 = fast::normalize(_3736 + _3768);
            float _3847 = acos(fast::clamp(_3771.y, -1.0, 1.0)) * 0.3183098733425140380859375;
            float3 _3779 = fast::normalize(_3736 - _3768);
            float _3861 = acos(fast::clamp(_3779.y, -1.0, 1.0)) * 0.3183098733425140380859375;
            float3 _3786 = cross(_3736, _3758) * _3761;
            float3 _3789 = fast::normalize(_3736 + _3786);
            float _3875 = acos(fast::clamp(_3789.y, -1.0, 1.0)) * 0.3183098733425140380859375;
            float3 _3798 = fast::normalize(_3736 - _3786);
            float _3889 = acos(fast::clamp(_3798.y, -1.0, 1.0)) * 0.3183098733425140380859375;
            float3 _3806 = mix(float3(0.039999999105930328369140625), albedo, float3(metallic));
            float3 _3821 = mix(specularImage.sample(specularImageSmplr, float2(fract(precise::atan2(_3736.z, _3736.x) * 0.15915493667125701904296875), mix(_3833, 1.0 - _3833, draw.environment.data[21].w))).xyz, (((specularImage.sample(specularImageSmplr, float2(fract(precise::atan2(_3771.z, _3771.x) * 0.15915493667125701904296875), mix(_3847, 1.0 - _3847, draw.environment.data[21].w))).xyz + specularImage.sample(specularImageSmplr, float2(fract(precise::atan2(_3779.z, _3779.x) * 0.15915493667125701904296875), mix(_3861, 1.0 - _3861, draw.environment.data[21].w))).xyz) + specularImage.sample(specularImageSmplr, float2(fract(precise::atan2(_3789.z, _3789.x) * 0.15915493667125701904296875), mix(_3875, 1.0 - _3875, draw.environment.data[21].w))).xyz) + specularImage.sample(specularImageSmplr, float2(fract(precise::atan2(_3798.z, _3798.x) * 0.15915493667125701904296875), mix(_3889, 1.0 - _3889, draw.environment.data[21].w))).xyz) * 0.25, float3(_3761 * 0.800000011920928955078125)) * (_3806 + ((precise::max(float3(1.0 - roughness), _3806) - _3806) * powr(1.0 - precise::max(dot(normal, eye), 0.0), 5.0)));
            reflected = reflected_1 + ((_3821 * draw.environment.data[21].z) * ambientOcclusion);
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
            float3 _1559 = in.input_worldPosition - float4(draw.shadowView[3][0], draw.shadowView[3][1], draw.shadowView[3][2], _5716).xyz;
            uint2 _4469 = uint2(shadowImage.get_width(), shadowImage.get_height());
            float3 _4478;
            do
            {
                float3 _4486 = abs(_1559);
                float _4487 = _4486.x;
                float _4488 = _4486.y;
                bool _4479;
                if (_4487 >= _4488)
                {
                    _4479 = _4487 >= _4486.z;
                }
                else
                {
                    _4479 = false;
                }
                int _4480;
                float _4481;
                float3 _4482;
                if (_4479)
                {
                    bool _4533 = _1559.x >= 0.0;
                    if (_4533)
                    {
                        _4480 = 0;
                    }
                    else
                    {
                        _4480 = 1;
                    }
                    if (_4533)
                    {
                        _4481 = _1559.z;
                    }
                    else
                    {
                        _4481 = -_1559.z;
                    }
                    _4482 = float3(_4481, _1559.y, _4487);
                }
                else
                {
                    float _4497 = _4486.z;
                    if (_4488 >= _4497)
                    {
                        bool _4516 = _1559.y >= 0.0;
                        if (_4516)
                        {
                            _4480 = 2;
                        }
                        else
                        {
                            _4480 = 3;
                        }
                        if (_4516)
                        {
                            _4481 = -_1559.z;
                        }
                        else
                        {
                            _4481 = _1559.z;
                        }
                        _4482 = float3(-_1559.x, _4481, _4488);
                    }
                    else
                    {
                        bool _4501 = _1559.z >= 0.0;
                        if (_4501)
                        {
                            _4480 = 4;
                        }
                        else
                        {
                            _4480 = 5;
                        }
                        if (_4501)
                        {
                            _4481 = -_1559.x;
                        }
                        else
                        {
                            _4481 = _1559.x;
                        }
                        _4482 = float3(_4481, _1559.y, _4497);
                    }
                }
                float4 _4607 = float4(_5716, _5716, _5716, draw.shadowView[0][3]);
                float _4548 = _4607.w;
                float4 _4626 = float4(_5716, _5716, _5716, draw.shadowView[1][3]);
                float _4550 = _4626.w;
                if (_4482.z < _4548)
                {
                    _4479 = true;
                }
                else
                {
                    _4479 = _4482.z > _4550;
                }
                if (_4479)
                {
                    _4478 = float3(0.0, 0.0, -1.0);
                    break;
                }
                float2 _4561 = float2(1.5, 1.0) / float2(float(_4469.x), float(_4469.y));
                _4478 = float3((fast::clamp(((_4482.xy * float2(0.5, -0.5)) / float2(_4482.z)) + float2(0.5), _4561, float2(1.0) - _4561) + float2(float(_4480 - 3 * (_4480 / 3)), float(_4480 / 3))) * float2(0.3333333432674407958984375, 0.5), (_4550 / (_4550 - _4548)) * (1.0 - (_4548 / _4482.z)));
                break;
            } while(false);
            float2 _38;
            if (draw.options.z > 0.0)
            {
                _38 = float2(_4478.x, 1.0 - _4478.y);
            }
            else
            {
                _38 = _4478.xy;
            }
            if ((_4478.z - draw.shadow.x) > dot(shadowImage.sample(shadowImageSmplr, _38, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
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
                float4x4 _3973 = transpose(float4x4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                float4x4 _3977 = transpose(float4x4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                float4x4 _3981 = transpose(float4x4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                uint2 _3988 = uint2(shadowImage.get_width(), shadowImage.get_height());
                float2 _3995 = float2(float(_3988.x), float(_3988.y));
                float _3997;
                do
                {
                    int _4011 = int(draw.cascadeShadow.data[13].x);
                    if (_4011 < 2)
                    {
                        _3997 = 1.0;
                        break;
                    }
                    int _3998 = 0;
                    int _3999;
                    float4x4 _4000;
                    bool _4001;
                    float _4002;
                    bool _4003;
                    bool _4004;
                    bool _4005;
                    for (;;)
                    {
                        if (!(_3998 < 3))
                        {
                            _3999 = -1;
                            _4002 = 0.0;
                            break;
                        }
                        if (_3998 >= _4011)
                        {
                            _3999 = -1;
                            _4002 = 0.0;
                            break;
                        }
                        if (_3998 == 0)
                        {
                            _4000 = _3973;
                        }
                        else
                        {
                            if (_3998 == 1)
                            {
                                _4000 = _3977;
                            }
                            else
                            {
                                _4000 = _3981;
                            }
                        }
                        float4 _4039 = float4(in.input_worldPosition, 1.0) * _4000;
                        float _4041 = _4039.w;
                        float3 _4043 = _4039.xyz / float3(_4041);
                        if (_4041 > 0.0)
                        {
                            _4001 = abs(_4043.x) <= 1.0;
                        }
                        else
                        {
                            _4001 = false;
                        }
                        if (_4001)
                        {
                            _4003 = abs(_4043.y) <= 1.0;
                        }
                        else
                        {
                            _4003 = false;
                        }
                        if (_4003)
                        {
                            _4004 = _4043.z >= 0.0;
                        }
                        else
                        {
                            _4004 = false;
                        }
                        if (_4004)
                        {
                            _4005 = _4043.z <= 1.0;
                        }
                        else
                        {
                            _4005 = false;
                        }
                        if (_4005)
                        {
                            _3999 = _3998;
                            _4002 = precise::max(abs(_4043.x), abs(_4043.y));
                            break;
                        }
                        _3998++;
                        continue;
                    }
                    if (_3999 < 0)
                    {
                        _3997 = 1.0;
                        break;
                    }
                    float _4091 = draw.cascadeShadow.data[14].z / float(_4011);
                    bool _4093 = draw.cascadeShadow.data[13].w > 0.5;
                    if (_3999 == 0)
                    {
                        _4000 = _3973;
                    }
                    else
                    {
                        if (_3999 == 1)
                        {
                            _4000 = _3977;
                        }
                        else
                        {
                            _4000 = _3981;
                        }
                    }
                    float4 _4111 = float4(draw.cascadeShadow.data[14].x + (float(_3999) * _4091), draw.cascadeShadow.data[14].y, _4091, draw.cascadeShadow.data[14].w);
                    float _4149;
                    do
                    {
                        float4 _4162 = float4(in.input_worldPosition, 1.0) * _4000;
                        float _4164 = _4162.w;
                        float3 _4150 = _4162.xyz / float3(_4164);
                        bool _4151;
                        if (_4164 <= 0.0)
                        {
                            _4151 = true;
                        }
                        else
                        {
                            _4151 = abs(_4150.x) > 1.0;
                        }
                        if (_4151)
                        {
                            _4151 = true;
                        }
                        else
                        {
                            _4151 = abs(_4150.y) > 1.0;
                        }
                        if (_4151)
                        {
                            _4151 = true;
                        }
                        else
                        {
                            _4151 = _4150.z < 0.0;
                        }
                        if (_4151)
                        {
                            _4151 = true;
                        }
                        else
                        {
                            _4151 = _4150.z > 1.0;
                        }
                        if (_4151)
                        {
                            _4149 = 1.0;
                            break;
                        }
                        float3 _4200 = _4150;
                        float2 _4204 = (_4200.xy * float2(0.5, -0.5)) + float2(0.5);
                        float3 _5659 = _4200;
                        _5659.x = _4204.x;
                        _5659.y = _4204.y;
                        _4150 = _5659;
                        float2 _4210 = _4111.zw * _3995;
                        int _4152;
                        if (_4093)
                        {
                            _4152 = 1;
                        }
                        else
                        {
                            _4152 = 0;
                        }
                        int _4215 = -_4152;
                        int _4153 = _4215;
                        float _4154 = 0.0;
                        float _4157;
                        for (;;)
                        {
                            if (!(_4153 <= _4152))
                            {
                                break;
                            }
                            int _4155 = _4215;
                            for (;;)
                            {
                                if (!(_4155 <= _4152))
                                {
                                    break;
                                }
                                float2 _4248 = _4111.xy + (fast::clamp((_4150.xy * _4210) + float2(float(_4155), float(_4153)), float2(0.5), _4210 - float2(0.5)) / _3995);
                                float _4250 = _4248.y;
                                _4248.y = mix(_4250, 1.0 - _4250, draw.options.z);
                                if ((_4150.z - draw.cascadeShadow.data[13].y) > dot(shadowImage.sample(shadowImageSmplr, _4248, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    _4157 = 1.0;
                                }
                                else
                                {
                                    _4157 = 0.0;
                                }
                                _4155++;
                                _4154 += _4157;
                                continue;
                            }
                            _4153++;
                            continue;
                        }
                        float _4281 = _4154;
                        if (_4152 == 1)
                        {
                            _4154 = 9.0;
                        }
                        else
                        {
                            _4154 = 1.0;
                        }
                        _4149 = 1.0 - ((draw.cascadeShadow.data[13].z * _4281) / _4154);
                        break;
                    } while(false);
                    if (draw.cascadeShadow.data[12].w > 0.0)
                    {
                        _4001 = (_3999 + 1) < _4011;
                    }
                    else
                    {
                        _4001 = false;
                    }
                    if (_4001)
                    {
                        float _4128 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _4002);
                        if (_4128 > 0.0)
                        {
                            int _4132 = _3999 + 1;
                            float4x4 _4006;
                            if (_4132 == 1)
                            {
                                _4006 = _3977;
                            }
                            else
                            {
                                _4006 = _3981;
                            }
                            float4 _4140 = float4(draw.cascadeShadow.data[14].x + (float(_4132) * _4091), draw.cascadeShadow.data[14].y, _4091, draw.cascadeShadow.data[14].w);
                            float _4297;
                            do
                            {
                                float4 _4310 = float4(in.input_worldPosition, 1.0) * _4006;
                                float _4312 = _4310.w;
                                float3 _4298 = _4310.xyz / float3(_4312);
                                bool _4299;
                                if (_4312 <= 0.0)
                                {
                                    _4299 = true;
                                }
                                else
                                {
                                    _4299 = abs(_4298.x) > 1.0;
                                }
                                if (_4299)
                                {
                                    _4299 = true;
                                }
                                else
                                {
                                    _4299 = abs(_4298.y) > 1.0;
                                }
                                if (_4299)
                                {
                                    _4299 = true;
                                }
                                else
                                {
                                    _4299 = _4298.z < 0.0;
                                }
                                if (_4299)
                                {
                                    _4299 = true;
                                }
                                else
                                {
                                    _4299 = _4298.z > 1.0;
                                }
                                if (_4299)
                                {
                                    _4297 = 1.0;
                                    break;
                                }
                                float3 _4348 = _4298;
                                float2 _4352 = (_4348.xy * float2(0.5, -0.5)) + float2(0.5);
                                float3 _5665 = _4348;
                                _5665.x = _4352.x;
                                _5665.y = _4352.y;
                                _4298 = _5665;
                                float2 _4358 = _4140.zw * _3995;
                                int _4300;
                                if (_4093)
                                {
                                    _4300 = 1;
                                }
                                else
                                {
                                    _4300 = 0;
                                }
                                int _4363 = -_4300;
                                int _4301 = _4363;
                                float _4302 = 0.0;
                                float _4305;
                                for (;;)
                                {
                                    if (!(_4301 <= _4300))
                                    {
                                        break;
                                    }
                                    int _4303 = _4363;
                                    for (;;)
                                    {
                                        if (!(_4303 <= _4300))
                                        {
                                            break;
                                        }
                                        float2 _4396 = _4140.xy + (fast::clamp((_4298.xy * _4358) + float2(float(_4303), float(_4301)), float2(0.5), _4358 - float2(0.5)) / _3995);
                                        float _4398 = _4396.y;
                                        _4396.y = mix(_4398, 1.0 - _4398, draw.options.z);
                                        if ((_4298.z - draw.cascadeShadow.data[13].y) > dot(shadowImage.sample(shadowImageSmplr, _4396, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                        {
                                            _4305 = 1.0;
                                        }
                                        else
                                        {
                                            _4305 = 0.0;
                                        }
                                        _4303++;
                                        _4302 += _4305;
                                        continue;
                                    }
                                    _4301++;
                                    continue;
                                }
                                float _4429 = _4302;
                                if (_4300 == 1)
                                {
                                    _4302 = 9.0;
                                }
                                else
                                {
                                    _4302 = 1.0;
                                }
                                _4297 = 1.0 - ((draw.cascadeShadow.data[13].z * _4429) / _4302);
                                break;
                            } while(false);
                            _3997 = mix(_4149, _4297, _4128);
                            break;
                        }
                    }
                    _3997 = _4149;
                    break;
                } while(false);
                blocked = _3997;
            }
            else
            {
                if (directionalShadow)
                {
                    float4 _2298 = draw.shadowView * float4(in.input_worldPosition, 1.0);
                    float _2300 = _2298.w;
                    float3 q = _2298.xyz / float3(_2300);
                    if (_2300 > 0.0)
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
                        float2 _3898 = (q.xy * float2(0.5, -0.5)) + float2(0.5);
                        float2 _3893;
                        if (draw.options.z > 0.0)
                        {
                            _3893 = float2(_3898.x, 1.0 - _3898.y);
                        }
                        else
                        {
                            _3893 = _3898;
                        }
                        uint2 _3917 = uint2(shadowImage.get_width(), shadowImage.get_height());
                        float2 _2363 = float2(1.0) / float2(float(_3917.x), float(_3917.y));
                        if (draw.shadow.w == 3.0)
                        {
                            radius = 1;
                        }
                        else
                        {
                            radius = 0;
                        }
                        int _2373 = -radius;
                        int y = _2373;
                        blocked = 0.0;
                        for (;;)
                        {
                            if (!(y <= radius))
                            {
                                break;
                            }
                            int x = _2373;
                            for (;;)
                            {
                                if (!(x <= radius))
                                {
                                    break;
                                }
                                if ((q.z - draw.shadow.x) > dot(shadowImage.sample(shadowImageSmplr, (_3893 + (float2(float(x), float(y)) * _2363)), level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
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
        float _4630;
        float _4680;
        float3 _4681;
        bool _4682;
        int _4683;
        float _4688;
        float3 _4860;
        bool _4861;
        int _4862;
        float _4863;
        float3 _4864;
        float _5081;
        int _5083;
        float4x4 _5084;
        bool _5085;
        float _5086;
        bool _5087;
        bool _5088;
        bool _5089;
        float4x4 _5090;
        float _5233;
        bool _5235;
        int _5236;
        float _5241;
        float _5381;
        bool _5383;
        int _5384;
        float _5389;
        float3 _5529;
        for (;;)
        {
            if (!(radius < int(draw.environment.data[0].w)))
            {
                break;
            }
            int _2457 = 2 * radius;
            int _2458 = 4 + _2457;
            bool _2462 = draw.environment.data[_2458].w > 0.0;
            if (_2462)
            {
                rgb = draw.environment.data[_2458].xyz - in.input_worldPosition;
            }
            else
            {
                rgb = draw.environment.data[_2458].xyz;
            }
            float _2473 = precise::max(length(rgb), 9.9999999747524270787835121154785e-07);
            if (_2462)
            {
                gain = precise::max(1.0 - (_2473 / draw.environment.data[_2458].w), 0.0);
            }
            else
            {
                gain = 1.0;
            }
            int _2491 = 5 + _2457;
            if (dot(draw.spotCones.data[radius].xyz, draw.spotCones.data[radius].xyz) > 0.0)
            {
                _4630 = smoothstep(draw.spotCones.data[radius].w, draw.environment.data[_2491].w, dot(-(rgb / float3(_2473)), draw.spotCones.data[radius].xyz));
            }
            else
            {
                _4630 = 1.0;
            }
            float gain_1 = gain * _4630;
            if (directionalShadow)
            {
                _33 = draw.environment.data[_2458].w == 0.0;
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
                    caster = _2462;
                }
                else
                {
                    caster = false;
                }
                if (caster)
                {
                    _45 = length(draw.environment.data[_2458].xyz - float4(draw.shadowView[3][0], draw.shadowView[3][1], draw.shadowView[3][2], _5716).xyz) < 9.9999997473787516355514526367188e-05;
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
            int _2578 = slot + 5;
            if (draw.boundShadow.data[_2578].z == 4.0)
            {
                _45 = true;
            }
            else
            {
                _45 = draw.boundShadow.data[_2578].z == 5.0;
            }
            if (_45)
            {
                float4x4 _5057 = transpose(float4x4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                float4x4 _5061 = transpose(float4x4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                float4x4 _5065 = transpose(float4x4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                uint2 _5072 = uint2(shadowImage.get_width(), shadowImage.get_height());
                float2 _5079 = float2(float(_5072.x), float(_5072.y));
                do
                {
                    int _5095 = int(draw.cascadeShadow.data[13].x);
                    if (_5095 < 2)
                    {
                        _5081 = 1.0;
                        break;
                    }
                    int _5082 = 0;
                    for (;;)
                    {
                        if (!(_5082 < 3))
                        {
                            _5083 = -1;
                            _5086 = 0.0;
                            break;
                        }
                        if (_5082 >= _5095)
                        {
                            _5083 = -1;
                            _5086 = 0.0;
                            break;
                        }
                        if (_5082 == 0)
                        {
                            _5084 = _5057;
                        }
                        else
                        {
                            if (_5082 == 1)
                            {
                                _5084 = _5061;
                            }
                            else
                            {
                                _5084 = _5065;
                            }
                        }
                        float4 _5123 = float4(in.input_worldPosition, 1.0) * _5084;
                        float _5125 = _5123.w;
                        float3 _5127 = _5123.xyz / float3(_5125);
                        if (_5125 > 0.0)
                        {
                            _5085 = abs(_5127.x) <= 1.0;
                        }
                        else
                        {
                            _5085 = false;
                        }
                        if (_5085)
                        {
                            _5087 = abs(_5127.y) <= 1.0;
                        }
                        else
                        {
                            _5087 = false;
                        }
                        if (_5087)
                        {
                            _5088 = _5127.z >= 0.0;
                        }
                        else
                        {
                            _5088 = false;
                        }
                        if (_5088)
                        {
                            _5089 = _5127.z <= 1.0;
                        }
                        else
                        {
                            _5089 = false;
                        }
                        if (_5089)
                        {
                            _5083 = _5082;
                            _5086 = precise::max(abs(_5127.x), abs(_5127.y));
                            break;
                        }
                        _5082++;
                        continue;
                    }
                    if (_5083 < 0)
                    {
                        _5081 = 1.0;
                        break;
                    }
                    float _5175 = draw.cascadeShadow.data[14].z / float(_5095);
                    bool _5177 = draw.cascadeShadow.data[13].w > 0.5;
                    if (_5083 == 0)
                    {
                        _5084 = _5057;
                    }
                    else
                    {
                        if (_5083 == 1)
                        {
                            _5084 = _5061;
                        }
                        else
                        {
                            _5084 = _5065;
                        }
                    }
                    float4 _5195 = float4(draw.cascadeShadow.data[14].x + (float(_5083) * _5175), draw.cascadeShadow.data[14].y, _5175, draw.cascadeShadow.data[14].w);
                    do
                    {
                        float4 _5246 = float4(in.input_worldPosition, 1.0) * _5084;
                        float _5248 = _5246.w;
                        float3 _5234 = _5246.xyz / float3(_5248);
                        if (_5248 <= 0.0)
                        {
                            _5235 = true;
                        }
                        else
                        {
                            _5235 = abs(_5234.x) > 1.0;
                        }
                        if (_5235)
                        {
                            _5235 = true;
                        }
                        else
                        {
                            _5235 = abs(_5234.y) > 1.0;
                        }
                        if (_5235)
                        {
                            _5235 = true;
                        }
                        else
                        {
                            _5235 = _5234.z < 0.0;
                        }
                        if (_5235)
                        {
                            _5235 = true;
                        }
                        else
                        {
                            _5235 = _5234.z > 1.0;
                        }
                        if (_5235)
                        {
                            _5233 = 1.0;
                            break;
                        }
                        float3 _5284 = _5234;
                        float2 _5288 = (_5284.xy * float2(0.5, -0.5)) + float2(0.5);
                        float3 _5705 = _5284;
                        _5705.x = _5288.x;
                        _5705.y = _5288.y;
                        _5234 = _5705;
                        float2 _5294 = _5195.zw * _5079;
                        if (_5177)
                        {
                            _5236 = 1;
                        }
                        else
                        {
                            _5236 = 0;
                        }
                        int _5299 = -_5236;
                        int _5237 = _5299;
                        float _5238 = 0.0;
                        for (;;)
                        {
                            if (!(_5237 <= _5236))
                            {
                                break;
                            }
                            int _5239 = _5299;
                            for (;;)
                            {
                                if (!(_5239 <= _5236))
                                {
                                    break;
                                }
                                float2 _5332 = _5195.xy + (fast::clamp((_5234.xy * _5294) + float2(float(_5239), float(_5237)), float2(0.5), _5294 - float2(0.5)) / _5079);
                                float _5334 = _5332.y;
                                _5332.y = mix(_5334, 1.0 - _5334, draw.options.z);
                                if ((_5234.z - draw.cascadeShadow.data[13].y) > dot(shadowImage.sample(shadowImageSmplr, _5332, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    _5241 = 1.0;
                                }
                                else
                                {
                                    _5241 = 0.0;
                                }
                                _5239++;
                                _5238 += _5241;
                                continue;
                            }
                            _5237++;
                            continue;
                        }
                        float _5365 = _5238;
                        if (_5236 == 1)
                        {
                            _5238 = 9.0;
                        }
                        else
                        {
                            _5238 = 1.0;
                        }
                        _5233 = 1.0 - ((draw.cascadeShadow.data[13].z * _5365) / _5238);
                        break;
                    } while(false);
                    if (draw.cascadeShadow.data[12].w > 0.0)
                    {
                        _5085 = (_5083 + 1) < _5095;
                    }
                    else
                    {
                        _5085 = false;
                    }
                    if (_5085)
                    {
                        float _5212 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _5086);
                        if (_5212 > 0.0)
                        {
                            int _5216 = _5083 + 1;
                            if (_5216 == 1)
                            {
                                _5090 = _5061;
                            }
                            else
                            {
                                _5090 = _5065;
                            }
                            float4 _5224 = float4(draw.cascadeShadow.data[14].x + (float(_5216) * _5175), draw.cascadeShadow.data[14].y, _5175, draw.cascadeShadow.data[14].w);
                            do
                            {
                                float4 _5394 = float4(in.input_worldPosition, 1.0) * _5090;
                                float _5396 = _5394.w;
                                float3 _5382 = _5394.xyz / float3(_5396);
                                if (_5396 <= 0.0)
                                {
                                    _5383 = true;
                                }
                                else
                                {
                                    _5383 = abs(_5382.x) > 1.0;
                                }
                                if (_5383)
                                {
                                    _5383 = true;
                                }
                                else
                                {
                                    _5383 = abs(_5382.y) > 1.0;
                                }
                                if (_5383)
                                {
                                    _5383 = true;
                                }
                                else
                                {
                                    _5383 = _5382.z < 0.0;
                                }
                                if (_5383)
                                {
                                    _5383 = true;
                                }
                                else
                                {
                                    _5383 = _5382.z > 1.0;
                                }
                                if (_5383)
                                {
                                    _5381 = 1.0;
                                    break;
                                }
                                float3 _5432 = _5382;
                                float2 _5436 = (_5432.xy * float2(0.5, -0.5)) + float2(0.5);
                                float3 _5711 = _5432;
                                _5711.x = _5436.x;
                                _5711.y = _5436.y;
                                _5382 = _5711;
                                float2 _5442 = _5224.zw * _5079;
                                if (_5177)
                                {
                                    _5384 = 1;
                                }
                                else
                                {
                                    _5384 = 0;
                                }
                                int _5447 = -_5384;
                                int _5385 = _5447;
                                float _5386 = 0.0;
                                for (;;)
                                {
                                    if (!(_5385 <= _5384))
                                    {
                                        break;
                                    }
                                    int _5387 = _5447;
                                    for (;;)
                                    {
                                        if (!(_5387 <= _5384))
                                        {
                                            break;
                                        }
                                        float2 _5480 = _5224.xy + (fast::clamp((_5382.xy * _5442) + float2(float(_5387), float(_5385)), float2(0.5), _5442 - float2(0.5)) / _5079);
                                        float _5482 = _5480.y;
                                        _5480.y = mix(_5482, 1.0 - _5482, draw.options.z);
                                        if ((_5382.z - draw.cascadeShadow.data[13].y) > dot(shadowImage.sample(shadowImageSmplr, _5480, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                        {
                                            _5389 = 1.0;
                                        }
                                        else
                                        {
                                            _5389 = 0.0;
                                        }
                                        _5387++;
                                        _5386 += _5389;
                                        continue;
                                    }
                                    _5385++;
                                    continue;
                                }
                                float _5513 = _5386;
                                if (_5384 == 1)
                                {
                                    _5386 = 9.0;
                                }
                                else
                                {
                                    _5386 = 1.0;
                                }
                                _5381 = 1.0 - ((draw.cascadeShadow.data[13].z * _5513) / _5386);
                                break;
                            } while(false);
                            _5081 = mix(_5233, _5381, _5212);
                            break;
                        }
                    }
                    _5081 = _5233;
                    break;
                } while(false);
                occlusion_1 = occlusion * _5081;
            }
            else
            {
                if (draw.boundShadow.data[_2578].z > 0.0)
                {
                    float4x4 _4664 = transpose(float4x4(draw.boundShadow.data[slot], draw.boundShadow.data[slot + 1], draw.boundShadow.data[slot + 2], draw.boundShadow.data[slot + 3]));
                    int _2612 = slot + 4;
                    uint2 _4671 = uint2(shadowImage.get_width(), shadowImage.get_height());
                    float2 _4678 = float2(float(_4671.x), float(_4671.y));
                    do
                    {
                        float2 _4693 = draw.boundShadow.data[_2612].zw * _4678;
                        if (draw.boundShadow.data[_2578].z == 2.0)
                        {
                            float3 _4748 = in.input_worldPosition - float4(_4664[0].w, _4664[1].w, _4664[2].w, _5716).xyz;
                            do
                            {
                                float3 _4868 = abs(_4748);
                                float _4869 = _4868.x;
                                float _4870 = _4868.y;
                                if (_4869 >= _4870)
                                {
                                    _4861 = _4869 >= _4868.z;
                                }
                                else
                                {
                                    _4861 = false;
                                }
                                if (_4861)
                                {
                                    bool _4915 = _4748.x >= 0.0;
                                    if (_4915)
                                    {
                                        _4862 = 0;
                                    }
                                    else
                                    {
                                        _4862 = 1;
                                    }
                                    if (_4915)
                                    {
                                        _4863 = _4748.z;
                                    }
                                    else
                                    {
                                        _4863 = -_4748.z;
                                    }
                                    _4864 = float3(_4863, _4748.y, _4869);
                                }
                                else
                                {
                                    float _4879 = _4868.z;
                                    if (_4870 >= _4879)
                                    {
                                        bool _4898 = _4748.y >= 0.0;
                                        if (_4898)
                                        {
                                            _4862 = 2;
                                        }
                                        else
                                        {
                                            _4862 = 3;
                                        }
                                        if (_4898)
                                        {
                                            _4863 = -_4748.z;
                                        }
                                        else
                                        {
                                            _4863 = _4748.z;
                                        }
                                        _4864 = float3(-_4748.x, _4863, _4870);
                                    }
                                    else
                                    {
                                        bool _4883 = _4748.z >= 0.0;
                                        if (_4883)
                                        {
                                            _4862 = 4;
                                        }
                                        else
                                        {
                                            _4862 = 5;
                                        }
                                        if (_4883)
                                        {
                                            _4863 = -_4748.x;
                                        }
                                        else
                                        {
                                            _4863 = _4748.x;
                                        }
                                        _4864 = float3(_4863, _4748.y, _4879);
                                    }
                                }
                                float4 _4989 = float4(_5716, _5716, _5716, _4664[3].x);
                                float _4930 = _4989.w;
                                float4 _5008 = float4(_5716, _5716, _5716, _4664[3].y);
                                float _4932 = _5008.w;
                                if (_4864.z < _4930)
                                {
                                    _4861 = true;
                                }
                                else
                                {
                                    _4861 = _4864.z > _4932;
                                }
                                if (_4861)
                                {
                                    _4860 = float3(0.0, 0.0, -1.0);
                                    break;
                                }
                                float2 _4943 = float2(1.5, 1.0) / _4693;
                                _4860 = float3((fast::clamp(((_4864.xy * float2(0.5, -0.5)) / float2(_4864.z)) + float2(0.5), _4943, float2(1.0) - _4943) + float2(float(_4862 - 3 * (_4862 / 3)), float(_4862 / 3))) * float2(0.3333333432674407958984375, 0.5), (_4932 / (_4932 - _4930)) * (1.0 - (_4930 / _4864.z)));
                                break;
                            } while(false);
                            _4681 = _4860;
                            if (_4860.z < 0.0)
                            {
                                _4680 = 1.0;
                                break;
                            }
                        }
                        else
                        {
                            float4 _4698 = float4(in.input_worldPosition, 1.0) * _4664;
                            float _4700 = _4698.w;
                            _4681 = _4698.xyz / float3(_4700);
                            if (_4700 <= 0.0)
                            {
                                _4682 = true;
                            }
                            else
                            {
                                _4682 = abs(_4681.x) > 1.0;
                            }
                            if (_4682)
                            {
                                _4682 = true;
                            }
                            else
                            {
                                _4682 = abs(_4681.y) > 1.0;
                            }
                            if (_4682)
                            {
                                _4682 = true;
                            }
                            else
                            {
                                _4682 = _4681.z < 0.0;
                            }
                            if (_4682)
                            {
                                _4682 = true;
                            }
                            else
                            {
                                _4682 = _4681.z > 1.0;
                            }
                            if (_4682)
                            {
                                _4680 = 1.0;
                                break;
                            }
                            float3 _4736 = _4681;
                            float2 _4740 = (_4736.xy * float2(0.5, -0.5)) + float2(0.5);
                            float3 _5687 = _4736;
                            _5687.x = _4740.x;
                            _5687.y = _4740.y;
                            _4681 = _5687;
                        }
                        if (draw.boundShadow.data[_2578].z == 3.0)
                        {
                            _4683 = 1;
                        }
                        else
                        {
                            _4683 = 0;
                        }
                        int _4760 = -_4683;
                        int _4684 = _4760;
                        float _4685 = 0.0;
                        for (;;)
                        {
                            if (!(_4684 <= _4683))
                            {
                                break;
                            }
                            int _4686 = _4760;
                            for (;;)
                            {
                                if (!(_4686 <= _4683))
                                {
                                    break;
                                }
                                float2 _4793 = draw.boundShadow.data[_2612].xy + (fast::clamp((_4681.xy * _4693) + float2(float(_4686), float(_4684)), float2(0.5), _4693 - float2(0.5)) / _4678);
                                float _4795 = _4793.y;
                                _4793.y = mix(_4795, 1.0 - _4795, draw.options.z);
                                if ((_4681.z - draw.boundShadow.data[_2578].x) > dot(shadowImage.sample(shadowImageSmplr, _4793, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    _4688 = 1.0;
                                }
                                else
                                {
                                    _4688 = 0.0;
                                }
                                _4686++;
                                _4685 += _4688;
                                continue;
                            }
                            _4684++;
                            continue;
                        }
                        float _4828 = _4685;
                        if (_4683 == 1)
                        {
                            _4685 = 9.0;
                        }
                        else
                        {
                            _4685 = 1.0;
                        }
                        _4680 = 1.0 - ((draw.boundShadow.data[_2578].y * _4828) / _4685);
                        break;
                    } while(false);
                    occlusion_1 = occlusion * _4680;
                }
                else
                {
                    occlusion_1 = occlusion;
                }
            }
            float3 radiance = ((draw.environment.data[_2491].xyz * gain_1) * gain_1) * occlusion_1;
            float3 direction = rgb / float3(_2473);
            if (draw.physical.x > 0.0)
            {
                do
                {
                    float _5534 = precise::max(dot(normal, direction), 0.0);
                    if (_5534 <= 0.0)
                    {
                        _5529 = float3(0.0);
                        break;
                    }
                    float _5539 = precise::max(dot(normal, eye), 0.001000000047497451305389404296875);
                    float3 _5540 = eye + direction;
                    float3 _5544 = _5540 * rsqrt(precise::max(dot(_5540, _5540), 9.9999999747524270787835121154785e-07));
                    float _5546 = precise::max(dot(normal, _5544), 0.0);
                    float _5549 = precise::max(roughness, 0.0900000035762786865234375);
                    float _5552 = ((_5549 * _5549) * _5549) * _5549;
                    float _5556 = ((_5546 * _5546) * (_5552 - 1.0)) + 1.0;
                    float _5561 = 1.0 - _5552;
                    float3 _5575 = mix(float3(0.039999999105930328369140625), albedo, float3(metallic));
                    float3 _5580 = _5575 + ((float3(1.0) - _5575) * powr(1.0 - fast::clamp(dot(eye, _5544), 0.0, 1.0), 5.0));
                    _5529 = (((((float3(1.0) - _5580) * albedo) * (1.0 - metallic)) * float3(0.3183098733425140380859375)) + ((_5580 * (_5552 / ((3.1415927410125732421875 * _5556) * _5556))) * (0.5 / precise::max((_5534 * sqrt(((_5539 * _5539) * _5561) + _5552)) + (_5539 * sqrt(((_5534 * _5534) * _5561) + _5552)), 9.9999997473787516355514526367188e-06)))) * _5534;
                    break;
                } while(false);
                reflected += (radiance * _5529);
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
        float3 _3019 = fogOffset / float3(precise::max(length(fogOffset), 9.9999999747524270787835121154785e-07));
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
                    int _3034 = 2 * radius;
                    int _3035 = 4 + _3034;
                    if (draw.environment.data[_3035].w != 0.0)
                    {
                        break;
                    }
                    if (length(draw.environment.data[22].xyz) > 0.0)
                    {
                        sun = draw.environment.data[22].xyz;
                    }
                    else
                    {
                        sun = draw.environment.data[_3035].xyz;
                    }
                    float _3073 = draw.environment.data[3].z * draw.environment.data[3].z;
                    sun = draw.environment.data[1].xyz + (((draw.environment.data[5 + _3034].xyz * draw.environment.data[3].y) * (1.0 - _3073)) / float3(powr(precise::max((1.0 + _3073) - ((2.0 * draw.environment.data[3].z) * dot(_3019, fast::normalize(sun))), 9.9999997473787516355514526367188e-05), 1.5)));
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

