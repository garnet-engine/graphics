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

constant float _5413 = {};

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
};

fragment mesh3dFragment_out mesh3dFragment(mesh3dFragment_in in [[stage_in]], constant Draw3D_std140& draw [[buffer(2)]], texture2d<float> base [[texture(0)]], texture2d<float> shadowImage [[texture(1)]], texture2d<float> metallicRoughnessMap [[texture(3)]], texture2d<float> normalMap [[texture(4)]], texture2d<float> occlusionMap [[texture(5)]], texture2d<float> emissiveMap [[texture(6)]], texture2d<float> specularImage [[texture(7)]], texture2d<float> sceneDepthImage [[texture(8)]], sampler baseSmplr [[sampler(0)]], sampler shadowImageSmplr [[sampler(1)]], sampler metallicRoughnessMapSmplr [[sampler(3)]], sampler normalMapSmplr [[sampler(4)]], sampler occlusionMapSmplr [[sampler(5)]], sampler emissiveMapSmplr [[sampler(6)]], sampler specularImageSmplr [[sampler(7)]], sampler sceneDepthImageSmplr [[sampler(8)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    bool _3360 = false;
    mesh3dFragment_out out = {};
    do
    {
        if ((dot(draw.clipPlane.xyz, in.input_worldPosition) + draw.clipPlane.w) < 0.0)
        {
            discard_fragment();
        }
        float3 _3062 = float3(in.input_texcoord, 1.0);
        float _3066 = dot(draw.uvU.xyz, _3062);
        float _3070 = dot(draw.uvV.xyz, _3062);
        float2 _3059;
        if (draw.options.y > 0.0)
        {
            _3059 = float2(_3066, 1.0 - _3070);
        }
        else
        {
            _3059 = float2(_3066, _3070);
        }
        float4 _sampled = base.sample(baseSmplr, _3059);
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
            float3 _376 = fract(float3(1.0, 255.0, 65025.0) * fast::clamp(gl_FragCoord.z, 0.0, 0.999999940395355224609375));
            float2 _382 = _376.xy - (_376.yz * float2(0.0039215688593685626983642578125));
            float3 _5343 = _376;
            _5343.x = _382.x;
            _5343.y = _382.y;
            out.entryPointParam_mesh3dFragment = float4(_5343, 1.0);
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
            uint2 _3088 = uint2(sceneDepthImage.get_width(), sceneDepthImage.get_height());
            float4 _sampled_1 = sceneDepthImage.read(uint2(int3(clamp(int2(floor(gl_FragCoord.xy)), int2(0), int2(float2(float(_3088.x), float(_3088.y))) - int2(1)), 0).xy), 0);
            float sceneD = _sampled_1.x;
            if (sceneD < 1.0)
            {
                float2 _464 = ((gl_FragCoord.xy * draw.sceneDepthParams.xy) * 2.0) - float2(1.0);
                _464.y = _464.y * draw.sceneDepthParams.w;
                float4 _478 = draw.inverseViewProjection * float4(_464, sceneD, 1.0);
                alpha *= smoothstep(0.0, draw.sceneDepthParams.z, length((_478.xyz / float3(_478.w)) - in.input_worldPosition));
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
            float4 _5349 = texel;
            _5349.x = normal.x;
            _5349.y = normal.y;
            _5349.z = normal.z;
            texel = _5349;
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
            float2 _3112;
            if (draw.mapFlags.x < 0.0)
            {
                _3112 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
            }
            else
            {
                _3112 = in.input_texcoord;
            }
            float4 _sampled_2 = metallicRoughnessMap.sample(metallicRoughnessMapSmplr, _3112);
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
            float2 _3124;
            if (draw.mapFlags.y < 0.0)
            {
                _3124 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
            }
            else
            {
                _3124 = in.input_texcoord;
            }
            float4 _sampled_3 = normalMap.sample(normalMapSmplr, _3124);
            float3 _3138 = dfdx(in.input_worldPosition);
            float3 _3145 = dfdy(in.input_worldPosition);
            float3 _3142 = -_3145;
            float2 _3148 = dfdx(in.input_texcoord);
            float2 _3155 = dfdy(in.input_texcoord);
            float2 _3152 = -_3155;
            float3 _3157;
            do
            {
                float _3163 = _3148.x;
                float _3164 = _3152.y;
                float _3166 = _3148.y;
                float _3167 = _3152.x;
                float _3169 = (_3163 * _3164) - (_3166 * _3167);
                if (abs(_3169) < 9.999999717180685365747194737196e-10)
                {
                    _3157 = normal;
                    break;
                }
                float _3222;
                if (_3169 > 0.0)
                {
                    _3222 = 1.0;
                }
                else
                {
                    if (_3169 < 0.0)
                    {
                        _3222 = -1.0;
                    }
                    else
                    {
                        _3222 = 0.0;
                    }
                }
                float3 _3178 = ((_3138 * _3164) - (_3142 * _3166)) * _3222;
                float3 _3181 = _3178 - (normal * dot(normal, _3178));
                float _3182 = dot(_3181, _3181);
                if (_3182 < 9.9999999600419720025001879548654e-13)
                {
                    _3157 = normal;
                    break;
                }
                float3 _3187 = _3181 * rsqrt(_3182);
                float3 _3188 = cross(normal, _3187);
                float _3158;
                if (dot(_3188, ((_3142 * _3163) - (_3138 * _3167)) * _3222) < 0.0)
                {
                    _3158 = -1.0;
                }
                else
                {
                    _3158 = 1.0;
                }
                float3 _3202 = (_sampled_3.xyz * 2.0) - float3(1.0);
                float3 _3212 = ((_3187 * (_3202.x * draw.physical.w)) + ((_3188 * _3158) * (_3202.y * draw.physical.w))) + (normal * _3202.z);
                float3 _3159;
                if (dot(_3212, _3212) > 9.9999999600419720025001879548654e-13)
                {
                    _3159 = fast::normalize(_3212);
                }
                else
                {
                    _3159 = normal;
                }
                _3157 = _3159;
                break;
            } while(false);
            normal = _3157;
        }
        float ambientOcclusion;
        if (draw.mapFlags.z != 0.0)
        {
            float2 _3234;
            if (draw.mapFlags.z < 0.0)
            {
                _3234 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
            }
            else
            {
                _3234 = in.input_texcoord;
            }
            ambientOcclusion = mix(1.0, occlusionMap.sample(occlusionMapSmplr, _3234).x, draw.emission.w);
        }
        else
        {
            ambientOcclusion = 1.0;
        }
        float3 mappedEmission;
        if (draw.mapFlags.w != 0.0)
        {
            float2 _3246;
            if (draw.mapFlags.w < 0.0)
            {
                _3246 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
            }
            else
            {
                _3246 = in.input_texcoord;
            }
            mappedEmission = draw.emission.xyz * emissiveMap.sample(emissiveMapSmplr, _3246).xyz;
        }
        else
        {
            mappedEmission = draw.emission.xyz;
        }
        float3 albedo = (texel.xyz * draw.tint.xyz) * in.input_vertexColor.xyz;
        int debugView = int(draw.options.w + 0.5);
        if (debugView != 0)
        {
            float4 _3259;
            do
            {
                if (debugView == 1)
                {
                    _3259 = float4(0.819999992847442626953125, 0.89999997615814208984375, 1.0, 1.0);
                    break;
                }
                if (debugView == 2)
                {
                    _3259 = float4(albedo * alpha, alpha);
                    break;
                }
                if (debugView == 3)
                {
                    _3259 = float4((normal * 0.5) + float3(0.5), 1.0);
                    break;
                }
                if (debugView == 4)
                {
                    float _3290 = exp(length(in.input_worldPosition - draw.environment.data[2].xyz) * (-0.039999999105930328369140625));
                    _3259 = float4(_3290, _3290, _3290, 1.0);
                    break;
                }
                if (debugView == 5)
                {
                    _3259 = float4(0.10999999940395355224609375, 0.04500000178813934326171875, 0.017999999225139617919921875, 0.10999999940395355224609375);
                    break;
                }
                float4x4 _3351 = transpose(float4x4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                float4x4 _3355 = transpose(float4x4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                float4x4 _3359 = transpose(float4x4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                _3360 = false;
                int _3361;
                do
                {
                    int _3372 = int(draw.cascadeShadow.data[13].x);
                    if (_3372 < 2)
                    {
                        _3360 = true;
                        _3361 = -1;
                        break;
                    }
                    int _3362 = 0;
                    float4x4 _3363;
                    bool _3364;
                    bool _3365;
                    bool _3366;
                    bool _3367;
                    for (;;)
                    {
                        if (!(_3362 < 3))
                        {
                            break;
                        }
                        if (_3362 >= _3372)
                        {
                            break;
                        }
                        if (_3362 == 0)
                        {
                            _3363 = _3351;
                        }
                        else
                        {
                            if (_3362 == 1)
                            {
                                _3363 = _3355;
                            }
                            else
                            {
                                _3363 = _3359;
                            }
                        }
                        float4 _3400 = float4(in.input_worldPosition, 1.0) * _3363;
                        float _3402 = _3400.w;
                        float3 _3404 = _3400.xyz / float3(_3402);
                        if (_3402 > 0.0)
                        {
                            _3364 = abs(_3404.x) <= 1.0;
                        }
                        else
                        {
                            _3364 = false;
                        }
                        if (_3364)
                        {
                            _3365 = abs(_3404.y) <= 1.0;
                        }
                        else
                        {
                            _3365 = false;
                        }
                        if (_3365)
                        {
                            _3366 = _3404.z >= 0.0;
                        }
                        else
                        {
                            _3366 = false;
                        }
                        if (_3366)
                        {
                            _3367 = _3404.z <= 1.0;
                        }
                        else
                        {
                            _3367 = false;
                        }
                        if (_3367)
                        {
                            _3360 = true;
                            _3361 = _3362;
                            break;
                        }
                        _3362++;
                        continue;
                    }
                    if (_3360)
                    {
                        break;
                    }
                    _3360 = true;
                    _3361 = -1;
                    break;
                } while(false);
                float3 _3260;
                if (_3361 == 0)
                {
                    _3260 = float3(1.0, 0.25, 0.20000000298023223876953125);
                }
                else
                {
                    if (_3361 == 1)
                    {
                        _3260 = float3(0.25, 1.0, 0.300000011920928955078125);
                    }
                    else
                    {
                        if (_3361 == 2)
                        {
                            _3260 = float3(0.300000011920928955078125, 0.449999988079071044921875, 1.0);
                        }
                        else
                        {
                            _3260 = float3(0.5);
                        }
                    }
                }
                _3259 = float4(_3260 * ((dot(albedo, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)) * 0.5) + 0.5), 1.0);
                break;
            } while(false);
            out.entryPointParam_mesh3dFragment = _3259;
            break;
        }
        float3 toEye = draw.environment.data[2].xyz - in.input_worldPosition;
        float3 eye = toEye * rsqrt(precise::max(dot(toEye, toEye), 9.9999999747524270787835121154785e-07));
        float3 _3448 = normal * normal;
        float3 _3445;
        if (normal.x >= 0.0)
        {
            _3445 = draw.diffuseProbe.data[0].xyz;
        }
        else
        {
            _3445 = draw.diffuseProbe.data[1].xyz;
        }
        float3 _3455 = _3445;
        if (normal.y >= 0.0)
        {
            _3445 = draw.diffuseProbe.data[2].xyz;
        }
        else
        {
            _3445 = draw.diffuseProbe.data[3].xyz;
        }
        float3 _3463 = _3445;
        if (normal.z >= 0.0)
        {
            _3445 = draw.diffuseProbe.data[4].xyz;
        }
        else
        {
            _3445 = draw.diffuseProbe.data[5].xyz;
        }
        float3 reflected_1 = (((draw.environment.data[0].xyz + (((_3455 * _3448.x) + (_3463 * _3448.y)) + (_3445 * _3448.z))) * albedo) * (1.0 - metallic)) * ambientOcclusion;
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
            float3 _3475;
            if (dot(eye, eye) > 0.0)
            {
                _3475 = fast::normalize(reflect(-eye, normal));
            }
            else
            {
                _3475 = normal;
            }
            float3 _3476;
            if (abs(_3475.y) < 0.89999997615814208984375)
            {
                _3476 = float3(0.0, 1.0, 0.0);
            }
            else
            {
                _3476 = float3(1.0, 0.0, 0.0);
            }
            float3 _3497 = fast::normalize(cross(_3476, _3475));
            float _3500 = roughness * roughness;
            float _3572 = acos(fast::clamp(_3475.y, -1.0, 1.0)) * 0.3183098733425140380859375;
            float3 _3507 = _3497 * _3500;
            float3 _3510 = fast::normalize(_3475 + _3507);
            float _3586 = acos(fast::clamp(_3510.y, -1.0, 1.0)) * 0.3183098733425140380859375;
            float3 _3518 = fast::normalize(_3475 - _3507);
            float _3600 = acos(fast::clamp(_3518.y, -1.0, 1.0)) * 0.3183098733425140380859375;
            float3 _3525 = cross(_3475, _3497) * _3500;
            float3 _3528 = fast::normalize(_3475 + _3525);
            float _3614 = acos(fast::clamp(_3528.y, -1.0, 1.0)) * 0.3183098733425140380859375;
            float3 _3537 = fast::normalize(_3475 - _3525);
            float _3628 = acos(fast::clamp(_3537.y, -1.0, 1.0)) * 0.3183098733425140380859375;
            float3 _3545 = mix(float3(0.039999999105930328369140625), albedo, float3(metallic));
            float3 _3560 = mix(specularImage.sample(specularImageSmplr, float2(fract(precise::atan2(_3475.z, _3475.x) * 0.15915493667125701904296875), mix(_3572, 1.0 - _3572, draw.environment.data[21].w))).xyz, (((specularImage.sample(specularImageSmplr, float2(fract(precise::atan2(_3510.z, _3510.x) * 0.15915493667125701904296875), mix(_3586, 1.0 - _3586, draw.environment.data[21].w))).xyz + specularImage.sample(specularImageSmplr, float2(fract(precise::atan2(_3518.z, _3518.x) * 0.15915493667125701904296875), mix(_3600, 1.0 - _3600, draw.environment.data[21].w))).xyz) + specularImage.sample(specularImageSmplr, float2(fract(precise::atan2(_3528.z, _3528.x) * 0.15915493667125701904296875), mix(_3614, 1.0 - _3614, draw.environment.data[21].w))).xyz) + specularImage.sample(specularImageSmplr, float2(fract(precise::atan2(_3537.z, _3537.x) * 0.15915493667125701904296875), mix(_3628, 1.0 - _3628, draw.environment.data[21].w))).xyz) * 0.25, float3(_3500 * 0.800000011920928955078125)) * (_3545 + ((precise::max(float3(1.0 - roughness), _3545) - _3545) * powr(1.0 - precise::max(dot(normal, eye), 0.0), 5.0)));
            reflected = reflected_1 + ((_3560 * draw.environment.data[21].z) * ambientOcclusion);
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
        bool _26;
        float blocked;
        int radius;
        if (draw.shadow.w == 2.0)
        {
            float3 _1438 = in.input_worldPosition - float4(draw.shadowView[3][0], draw.shadowView[3][1], draw.shadowView[3][2], _5413).xyz;
            uint2 _4208 = uint2(shadowImage.get_width(), shadowImage.get_height());
            float3 _4217;
            do
            {
                float3 _4225 = abs(_1438);
                float _4226 = _4225.x;
                float _4227 = _4225.y;
                bool _4218;
                if (_4226 >= _4227)
                {
                    _4218 = _4226 >= _4225.z;
                }
                else
                {
                    _4218 = false;
                }
                int _4219;
                float _4220;
                float3 _4221;
                if (_4218)
                {
                    bool _4272 = _1438.x >= 0.0;
                    if (_4272)
                    {
                        _4219 = 0;
                    }
                    else
                    {
                        _4219 = 1;
                    }
                    if (_4272)
                    {
                        _4220 = _1438.z;
                    }
                    else
                    {
                        _4220 = -_1438.z;
                    }
                    _4221 = float3(_4220, _1438.y, _4226);
                }
                else
                {
                    float _4236 = _4225.z;
                    if (_4227 >= _4236)
                    {
                        bool _4255 = _1438.y >= 0.0;
                        if (_4255)
                        {
                            _4219 = 2;
                        }
                        else
                        {
                            _4219 = 3;
                        }
                        if (_4255)
                        {
                            _4220 = -_1438.z;
                        }
                        else
                        {
                            _4220 = _1438.z;
                        }
                        _4221 = float3(-_1438.x, _4220, _4227);
                    }
                    else
                    {
                        bool _4240 = _1438.z >= 0.0;
                        if (_4240)
                        {
                            _4219 = 4;
                        }
                        else
                        {
                            _4219 = 5;
                        }
                        if (_4240)
                        {
                            _4220 = -_1438.x;
                        }
                        else
                        {
                            _4220 = _1438.x;
                        }
                        _4221 = float3(_4220, _1438.y, _4236);
                    }
                }
                float4 _4346 = float4(_5413, _5413, _5413, draw.shadowView[0][3]);
                float _4287 = _4346.w;
                float4 _4365 = float4(_5413, _5413, _5413, draw.shadowView[1][3]);
                float _4289 = _4365.w;
                if (_4221.z < _4287)
                {
                    _4218 = true;
                }
                else
                {
                    _4218 = _4221.z > _4289;
                }
                if (_4218)
                {
                    _4217 = float3(0.0, 0.0, -1.0);
                    break;
                }
                float2 _4300 = float2(1.5, 1.0) / float2(float(_4208.x), float(_4208.y));
                _4217 = float3((fast::clamp(((_4221.xy * float2(0.5, -0.5)) / float2(_4221.z)) + float2(0.5), _4300, float2(1.0) - _4300) + float2(float(_4219 - 3 * (_4219 / 3)), float(_4219 / 3))) * float2(0.3333333432674407958984375, 0.5), (_4289 / (_4289 - _4287)) * (1.0 - (_4287 / _4221.z)));
                break;
            } while(false);
            float2 _31;
            if (draw.options.z > 0.0)
            {
                _31 = float2(_4217.x, 1.0 - _4217.y);
            }
            else
            {
                _31 = _4217.xy;
            }
            if ((_4217.z - draw.shadow.x) > dot(shadowImage.sample(shadowImageSmplr, _31, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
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
                _26 = true;
            }
            else
            {
                _26 = draw.shadow.w == 5.0;
            }
            if (_26)
            {
                float4x4 _3712 = transpose(float4x4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                float4x4 _3716 = transpose(float4x4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                float4x4 _3720 = transpose(float4x4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                uint2 _3727 = uint2(shadowImage.get_width(), shadowImage.get_height());
                float2 _3734 = float2(float(_3727.x), float(_3727.y));
                float _3736;
                do
                {
                    int _3750 = int(draw.cascadeShadow.data[13].x);
                    if (_3750 < 2)
                    {
                        _3736 = 1.0;
                        break;
                    }
                    int _3737 = 0;
                    int _3738;
                    float4x4 _3739;
                    bool _3740;
                    float _3741;
                    bool _3742;
                    bool _3743;
                    bool _3744;
                    for (;;)
                    {
                        if (!(_3737 < 3))
                        {
                            _3738 = -1;
                            _3741 = 0.0;
                            break;
                        }
                        if (_3737 >= _3750)
                        {
                            _3738 = -1;
                            _3741 = 0.0;
                            break;
                        }
                        if (_3737 == 0)
                        {
                            _3739 = _3712;
                        }
                        else
                        {
                            if (_3737 == 1)
                            {
                                _3739 = _3716;
                            }
                            else
                            {
                                _3739 = _3720;
                            }
                        }
                        float4 _3778 = float4(in.input_worldPosition, 1.0) * _3739;
                        float _3780 = _3778.w;
                        float3 _3782 = _3778.xyz / float3(_3780);
                        if (_3780 > 0.0)
                        {
                            _3740 = abs(_3782.x) <= 1.0;
                        }
                        else
                        {
                            _3740 = false;
                        }
                        if (_3740)
                        {
                            _3742 = abs(_3782.y) <= 1.0;
                        }
                        else
                        {
                            _3742 = false;
                        }
                        if (_3742)
                        {
                            _3743 = _3782.z >= 0.0;
                        }
                        else
                        {
                            _3743 = false;
                        }
                        if (_3743)
                        {
                            _3744 = _3782.z <= 1.0;
                        }
                        else
                        {
                            _3744 = false;
                        }
                        if (_3744)
                        {
                            _3738 = _3737;
                            _3741 = precise::max(abs(_3782.x), abs(_3782.y));
                            break;
                        }
                        _3737++;
                        continue;
                    }
                    if (_3738 < 0)
                    {
                        _3736 = 1.0;
                        break;
                    }
                    float _3830 = draw.cascadeShadow.data[14].z / float(_3750);
                    bool _3832 = draw.cascadeShadow.data[13].w > 0.5;
                    if (_3738 == 0)
                    {
                        _3739 = _3712;
                    }
                    else
                    {
                        if (_3738 == 1)
                        {
                            _3739 = _3716;
                        }
                        else
                        {
                            _3739 = _3720;
                        }
                    }
                    float4 _3850 = float4(draw.cascadeShadow.data[14].x + (float(_3738) * _3830), draw.cascadeShadow.data[14].y, _3830, draw.cascadeShadow.data[14].w);
                    float _3888;
                    do
                    {
                        float4 _3901 = float4(in.input_worldPosition, 1.0) * _3739;
                        float _3903 = _3901.w;
                        float3 _3889 = _3901.xyz / float3(_3903);
                        bool _3890;
                        if (_3903 <= 0.0)
                        {
                            _3890 = true;
                        }
                        else
                        {
                            _3890 = abs(_3889.x) > 1.0;
                        }
                        if (_3890)
                        {
                            _3890 = true;
                        }
                        else
                        {
                            _3890 = abs(_3889.y) > 1.0;
                        }
                        if (_3890)
                        {
                            _3890 = true;
                        }
                        else
                        {
                            _3890 = _3889.z < 0.0;
                        }
                        if (_3890)
                        {
                            _3890 = true;
                        }
                        else
                        {
                            _3890 = _3889.z > 1.0;
                        }
                        if (_3890)
                        {
                            _3888 = 1.0;
                            break;
                        }
                        float3 _3939 = _3889;
                        float2 _3943 = (_3939.xy * float2(0.5, -0.5)) + float2(0.5);
                        float3 _5356 = _3939;
                        _5356.x = _3943.x;
                        _5356.y = _3943.y;
                        _3889 = _5356;
                        float2 _3949 = _3850.zw * _3734;
                        int _3891;
                        if (_3832)
                        {
                            _3891 = 1;
                        }
                        else
                        {
                            _3891 = 0;
                        }
                        int _3954 = -_3891;
                        int _3892 = _3954;
                        float _3893 = 0.0;
                        float _3896;
                        for (;;)
                        {
                            if (!(_3892 <= _3891))
                            {
                                break;
                            }
                            int _3894 = _3954;
                            for (;;)
                            {
                                if (!(_3894 <= _3891))
                                {
                                    break;
                                }
                                float2 _3987 = _3850.xy + (fast::clamp((_3889.xy * _3949) + float2(float(_3894), float(_3892)), float2(0.5), _3949 - float2(0.5)) / _3734);
                                float _3989 = _3987.y;
                                _3987.y = mix(_3989, 1.0 - _3989, draw.options.z);
                                if ((_3889.z - draw.cascadeShadow.data[13].y) > dot(shadowImage.sample(shadowImageSmplr, _3987, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    _3896 = 1.0;
                                }
                                else
                                {
                                    _3896 = 0.0;
                                }
                                _3894++;
                                _3893 += _3896;
                                continue;
                            }
                            _3892++;
                            continue;
                        }
                        float _4020 = _3893;
                        if (_3891 == 1)
                        {
                            _3893 = 9.0;
                        }
                        else
                        {
                            _3893 = 1.0;
                        }
                        _3888 = 1.0 - ((draw.cascadeShadow.data[13].z * _4020) / _3893);
                        break;
                    } while(false);
                    if (draw.cascadeShadow.data[12].w > 0.0)
                    {
                        _3740 = (_3738 + 1) < _3750;
                    }
                    else
                    {
                        _3740 = false;
                    }
                    if (_3740)
                    {
                        float _3867 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _3741);
                        if (_3867 > 0.0)
                        {
                            int _3871 = _3738 + 1;
                            float4x4 _3745;
                            if (_3871 == 1)
                            {
                                _3745 = _3716;
                            }
                            else
                            {
                                _3745 = _3720;
                            }
                            float4 _3879 = float4(draw.cascadeShadow.data[14].x + (float(_3871) * _3830), draw.cascadeShadow.data[14].y, _3830, draw.cascadeShadow.data[14].w);
                            float _4036;
                            do
                            {
                                float4 _4049 = float4(in.input_worldPosition, 1.0) * _3745;
                                float _4051 = _4049.w;
                                float3 _4037 = _4049.xyz / float3(_4051);
                                bool _4038;
                                if (_4051 <= 0.0)
                                {
                                    _4038 = true;
                                }
                                else
                                {
                                    _4038 = abs(_4037.x) > 1.0;
                                }
                                if (_4038)
                                {
                                    _4038 = true;
                                }
                                else
                                {
                                    _4038 = abs(_4037.y) > 1.0;
                                }
                                if (_4038)
                                {
                                    _4038 = true;
                                }
                                else
                                {
                                    _4038 = _4037.z < 0.0;
                                }
                                if (_4038)
                                {
                                    _4038 = true;
                                }
                                else
                                {
                                    _4038 = _4037.z > 1.0;
                                }
                                if (_4038)
                                {
                                    _4036 = 1.0;
                                    break;
                                }
                                float3 _4087 = _4037;
                                float2 _4091 = (_4087.xy * float2(0.5, -0.5)) + float2(0.5);
                                float3 _5362 = _4087;
                                _5362.x = _4091.x;
                                _5362.y = _4091.y;
                                _4037 = _5362;
                                float2 _4097 = _3879.zw * _3734;
                                int _4039;
                                if (_3832)
                                {
                                    _4039 = 1;
                                }
                                else
                                {
                                    _4039 = 0;
                                }
                                int _4102 = -_4039;
                                int _4040 = _4102;
                                float _4041 = 0.0;
                                float _4044;
                                for (;;)
                                {
                                    if (!(_4040 <= _4039))
                                    {
                                        break;
                                    }
                                    int _4042 = _4102;
                                    for (;;)
                                    {
                                        if (!(_4042 <= _4039))
                                        {
                                            break;
                                        }
                                        float2 _4135 = _3879.xy + (fast::clamp((_4037.xy * _4097) + float2(float(_4042), float(_4040)), float2(0.5), _4097 - float2(0.5)) / _3734);
                                        float _4137 = _4135.y;
                                        _4135.y = mix(_4137, 1.0 - _4137, draw.options.z);
                                        if ((_4037.z - draw.cascadeShadow.data[13].y) > dot(shadowImage.sample(shadowImageSmplr, _4135, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                        {
                                            _4044 = 1.0;
                                        }
                                        else
                                        {
                                            _4044 = 0.0;
                                        }
                                        _4042++;
                                        _4041 += _4044;
                                        continue;
                                    }
                                    _4040++;
                                    continue;
                                }
                                float _4168 = _4041;
                                if (_4039 == 1)
                                {
                                    _4041 = 9.0;
                                }
                                else
                                {
                                    _4041 = 1.0;
                                }
                                _4036 = 1.0 - ((draw.cascadeShadow.data[13].z * _4168) / _4041);
                                break;
                            } while(false);
                            _3736 = mix(_3888, _4036, _3867);
                            break;
                        }
                    }
                    _3736 = _3888;
                    break;
                } while(false);
                blocked = _3736;
            }
            else
            {
                if (directionalShadow)
                {
                    float4 _2178 = draw.shadowView * float4(in.input_worldPosition, 1.0);
                    float _2180 = _2178.w;
                    float3 q = _2178.xyz / float3(_2180);
                    if (_2180 > 0.0)
                    {
                        _26 = all(abs(q.xy) <= float2(1.0));
                    }
                    else
                    {
                        _26 = false;
                    }
                    if (_26)
                    {
                        _26 = q.z >= 0.0;
                    }
                    else
                    {
                        _26 = false;
                    }
                    if (_26)
                    {
                        _26 = q.z <= 1.0;
                    }
                    else
                    {
                        _26 = false;
                    }
                    if (_26)
                    {
                        float2 _3637 = (q.xy * float2(0.5, -0.5)) + float2(0.5);
                        float2 _3632;
                        if (draw.options.z > 0.0)
                        {
                            _3632 = float2(_3637.x, 1.0 - _3637.y);
                        }
                        else
                        {
                            _3632 = _3637;
                        }
                        uint2 _3656 = uint2(shadowImage.get_width(), shadowImage.get_height());
                        float2 _2243 = float2(1.0) / float2(float(_3656.x), float(_3656.y));
                        if (draw.shadow.w == 3.0)
                        {
                            radius = 1;
                        }
                        else
                        {
                            radius = 0;
                        }
                        int _2253 = -radius;
                        int y = _2253;
                        blocked = 0.0;
                        for (;;)
                        {
                            if (!(y <= radius))
                            {
                                break;
                            }
                            int x = _2253;
                            for (;;)
                            {
                                if (!(x <= radius))
                                {
                                    break;
                                }
                                if ((q.z - draw.shadow.x) > dot(shadowImage.sample(shadowImageSmplr, (_3632 + (float2(float(x), float(y)) * _2243)), level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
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
        bool _38;
        float occlusion;
        float occlusion_1;
        float _4369;
        float _4419;
        float3 _4420;
        bool _4421;
        int _4422;
        float _4427;
        float3 _4599;
        bool _4600;
        int _4601;
        float _4602;
        float3 _4603;
        float _4820;
        int _4822;
        float4x4 _4823;
        bool _4824;
        float _4825;
        bool _4826;
        bool _4827;
        bool _4828;
        float4x4 _4829;
        float _4972;
        bool _4974;
        int _4975;
        float _4980;
        float _5120;
        bool _5122;
        int _5123;
        float _5128;
        float3 _5268;
        for (;;)
        {
            if (!(radius < int(draw.environment.data[0].w)))
            {
                break;
            }
            int _2337 = 2 * radius;
            int _2338 = 4 + _2337;
            bool _2342 = draw.environment.data[_2338].w > 0.0;
            if (_2342)
            {
                rgb = draw.environment.data[_2338].xyz - in.input_worldPosition;
            }
            else
            {
                rgb = draw.environment.data[_2338].xyz;
            }
            float _2353 = precise::max(length(rgb), 9.9999999747524270787835121154785e-07);
            if (_2342)
            {
                gain = precise::max(1.0 - (_2353 / draw.environment.data[_2338].w), 0.0);
            }
            else
            {
                gain = 1.0;
            }
            int _2371 = 5 + _2337;
            if (dot(draw.spotCones.data[radius].xyz, draw.spotCones.data[radius].xyz) > 0.0)
            {
                _4369 = smoothstep(draw.spotCones.data[radius].w, draw.environment.data[_2371].w, dot(-(rgb / float3(_2353)), draw.spotCones.data[radius].xyz));
            }
            else
            {
                _4369 = 1.0;
            }
            float gain_1 = gain * _4369;
            if (directionalShadow)
            {
                _26 = draw.environment.data[_2338].w == 0.0;
            }
            else
            {
                _26 = false;
            }
            if (_26)
            {
                caster = true;
            }
            else
            {
                if (draw.shadow.w == 2.0)
                {
                    caster = _2342;
                }
                else
                {
                    caster = false;
                }
                if (caster)
                {
                    _38 = length(draw.environment.data[_2338].xyz - float4(draw.shadowView[3][0], draw.shadowView[3][1], draw.shadowView[3][2], _5413).xyz) < 9.9999997473787516355514526367188e-05;
                }
                else
                {
                    _38 = false;
                }
                caster = _38;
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
            int _2458 = slot + 5;
            if (draw.boundShadow.data[_2458].z == 4.0)
            {
                _38 = true;
            }
            else
            {
                _38 = draw.boundShadow.data[_2458].z == 5.0;
            }
            if (_38)
            {
                float4x4 _4796 = transpose(float4x4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                float4x4 _4800 = transpose(float4x4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                float4x4 _4804 = transpose(float4x4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                uint2 _4811 = uint2(shadowImage.get_width(), shadowImage.get_height());
                float2 _4818 = float2(float(_4811.x), float(_4811.y));
                do
                {
                    int _4834 = int(draw.cascadeShadow.data[13].x);
                    if (_4834 < 2)
                    {
                        _4820 = 1.0;
                        break;
                    }
                    int _4821 = 0;
                    for (;;)
                    {
                        if (!(_4821 < 3))
                        {
                            _4822 = -1;
                            _4825 = 0.0;
                            break;
                        }
                        if (_4821 >= _4834)
                        {
                            _4822 = -1;
                            _4825 = 0.0;
                            break;
                        }
                        if (_4821 == 0)
                        {
                            _4823 = _4796;
                        }
                        else
                        {
                            if (_4821 == 1)
                            {
                                _4823 = _4800;
                            }
                            else
                            {
                                _4823 = _4804;
                            }
                        }
                        float4 _4862 = float4(in.input_worldPosition, 1.0) * _4823;
                        float _4864 = _4862.w;
                        float3 _4866 = _4862.xyz / float3(_4864);
                        if (_4864 > 0.0)
                        {
                            _4824 = abs(_4866.x) <= 1.0;
                        }
                        else
                        {
                            _4824 = false;
                        }
                        if (_4824)
                        {
                            _4826 = abs(_4866.y) <= 1.0;
                        }
                        else
                        {
                            _4826 = false;
                        }
                        if (_4826)
                        {
                            _4827 = _4866.z >= 0.0;
                        }
                        else
                        {
                            _4827 = false;
                        }
                        if (_4827)
                        {
                            _4828 = _4866.z <= 1.0;
                        }
                        else
                        {
                            _4828 = false;
                        }
                        if (_4828)
                        {
                            _4822 = _4821;
                            _4825 = precise::max(abs(_4866.x), abs(_4866.y));
                            break;
                        }
                        _4821++;
                        continue;
                    }
                    if (_4822 < 0)
                    {
                        _4820 = 1.0;
                        break;
                    }
                    float _4914 = draw.cascadeShadow.data[14].z / float(_4834);
                    bool _4916 = draw.cascadeShadow.data[13].w > 0.5;
                    if (_4822 == 0)
                    {
                        _4823 = _4796;
                    }
                    else
                    {
                        if (_4822 == 1)
                        {
                            _4823 = _4800;
                        }
                        else
                        {
                            _4823 = _4804;
                        }
                    }
                    float4 _4934 = float4(draw.cascadeShadow.data[14].x + (float(_4822) * _4914), draw.cascadeShadow.data[14].y, _4914, draw.cascadeShadow.data[14].w);
                    do
                    {
                        float4 _4985 = float4(in.input_worldPosition, 1.0) * _4823;
                        float _4987 = _4985.w;
                        float3 _4973 = _4985.xyz / float3(_4987);
                        if (_4987 <= 0.0)
                        {
                            _4974 = true;
                        }
                        else
                        {
                            _4974 = abs(_4973.x) > 1.0;
                        }
                        if (_4974)
                        {
                            _4974 = true;
                        }
                        else
                        {
                            _4974 = abs(_4973.y) > 1.0;
                        }
                        if (_4974)
                        {
                            _4974 = true;
                        }
                        else
                        {
                            _4974 = _4973.z < 0.0;
                        }
                        if (_4974)
                        {
                            _4974 = true;
                        }
                        else
                        {
                            _4974 = _4973.z > 1.0;
                        }
                        if (_4974)
                        {
                            _4972 = 1.0;
                            break;
                        }
                        float3 _5023 = _4973;
                        float2 _5027 = (_5023.xy * float2(0.5, -0.5)) + float2(0.5);
                        float3 _5402 = _5023;
                        _5402.x = _5027.x;
                        _5402.y = _5027.y;
                        _4973 = _5402;
                        float2 _5033 = _4934.zw * _4818;
                        if (_4916)
                        {
                            _4975 = 1;
                        }
                        else
                        {
                            _4975 = 0;
                        }
                        int _5038 = -_4975;
                        int _4976 = _5038;
                        float _4977 = 0.0;
                        for (;;)
                        {
                            if (!(_4976 <= _4975))
                            {
                                break;
                            }
                            int _4978 = _5038;
                            for (;;)
                            {
                                if (!(_4978 <= _4975))
                                {
                                    break;
                                }
                                float2 _5071 = _4934.xy + (fast::clamp((_4973.xy * _5033) + float2(float(_4978), float(_4976)), float2(0.5), _5033 - float2(0.5)) / _4818);
                                float _5073 = _5071.y;
                                _5071.y = mix(_5073, 1.0 - _5073, draw.options.z);
                                if ((_4973.z - draw.cascadeShadow.data[13].y) > dot(shadowImage.sample(shadowImageSmplr, _5071, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    _4980 = 1.0;
                                }
                                else
                                {
                                    _4980 = 0.0;
                                }
                                _4978++;
                                _4977 += _4980;
                                continue;
                            }
                            _4976++;
                            continue;
                        }
                        float _5104 = _4977;
                        if (_4975 == 1)
                        {
                            _4977 = 9.0;
                        }
                        else
                        {
                            _4977 = 1.0;
                        }
                        _4972 = 1.0 - ((draw.cascadeShadow.data[13].z * _5104) / _4977);
                        break;
                    } while(false);
                    if (draw.cascadeShadow.data[12].w > 0.0)
                    {
                        _4824 = (_4822 + 1) < _4834;
                    }
                    else
                    {
                        _4824 = false;
                    }
                    if (_4824)
                    {
                        float _4951 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _4825);
                        if (_4951 > 0.0)
                        {
                            int _4955 = _4822 + 1;
                            if (_4955 == 1)
                            {
                                _4829 = _4800;
                            }
                            else
                            {
                                _4829 = _4804;
                            }
                            float4 _4963 = float4(draw.cascadeShadow.data[14].x + (float(_4955) * _4914), draw.cascadeShadow.data[14].y, _4914, draw.cascadeShadow.data[14].w);
                            do
                            {
                                float4 _5133 = float4(in.input_worldPosition, 1.0) * _4829;
                                float _5135 = _5133.w;
                                float3 _5121 = _5133.xyz / float3(_5135);
                                if (_5135 <= 0.0)
                                {
                                    _5122 = true;
                                }
                                else
                                {
                                    _5122 = abs(_5121.x) > 1.0;
                                }
                                if (_5122)
                                {
                                    _5122 = true;
                                }
                                else
                                {
                                    _5122 = abs(_5121.y) > 1.0;
                                }
                                if (_5122)
                                {
                                    _5122 = true;
                                }
                                else
                                {
                                    _5122 = _5121.z < 0.0;
                                }
                                if (_5122)
                                {
                                    _5122 = true;
                                }
                                else
                                {
                                    _5122 = _5121.z > 1.0;
                                }
                                if (_5122)
                                {
                                    _5120 = 1.0;
                                    break;
                                }
                                float3 _5171 = _5121;
                                float2 _5175 = (_5171.xy * float2(0.5, -0.5)) + float2(0.5);
                                float3 _5408 = _5171;
                                _5408.x = _5175.x;
                                _5408.y = _5175.y;
                                _5121 = _5408;
                                float2 _5181 = _4963.zw * _4818;
                                if (_4916)
                                {
                                    _5123 = 1;
                                }
                                else
                                {
                                    _5123 = 0;
                                }
                                int _5186 = -_5123;
                                int _5124 = _5186;
                                float _5125 = 0.0;
                                for (;;)
                                {
                                    if (!(_5124 <= _5123))
                                    {
                                        break;
                                    }
                                    int _5126 = _5186;
                                    for (;;)
                                    {
                                        if (!(_5126 <= _5123))
                                        {
                                            break;
                                        }
                                        float2 _5219 = _4963.xy + (fast::clamp((_5121.xy * _5181) + float2(float(_5126), float(_5124)), float2(0.5), _5181 - float2(0.5)) / _4818);
                                        float _5221 = _5219.y;
                                        _5219.y = mix(_5221, 1.0 - _5221, draw.options.z);
                                        if ((_5121.z - draw.cascadeShadow.data[13].y) > dot(shadowImage.sample(shadowImageSmplr, _5219, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                        {
                                            _5128 = 1.0;
                                        }
                                        else
                                        {
                                            _5128 = 0.0;
                                        }
                                        _5126++;
                                        _5125 += _5128;
                                        continue;
                                    }
                                    _5124++;
                                    continue;
                                }
                                float _5252 = _5125;
                                if (_5123 == 1)
                                {
                                    _5125 = 9.0;
                                }
                                else
                                {
                                    _5125 = 1.0;
                                }
                                _5120 = 1.0 - ((draw.cascadeShadow.data[13].z * _5252) / _5125);
                                break;
                            } while(false);
                            _4820 = mix(_4972, _5120, _4951);
                            break;
                        }
                    }
                    _4820 = _4972;
                    break;
                } while(false);
                occlusion_1 = occlusion * _4820;
            }
            else
            {
                if (draw.boundShadow.data[_2458].z > 0.0)
                {
                    float4x4 _4403 = transpose(float4x4(draw.boundShadow.data[slot], draw.boundShadow.data[slot + 1], draw.boundShadow.data[slot + 2], draw.boundShadow.data[slot + 3]));
                    int _2492 = slot + 4;
                    uint2 _4410 = uint2(shadowImage.get_width(), shadowImage.get_height());
                    float2 _4417 = float2(float(_4410.x), float(_4410.y));
                    do
                    {
                        float2 _4432 = draw.boundShadow.data[_2492].zw * _4417;
                        if (draw.boundShadow.data[_2458].z == 2.0)
                        {
                            float3 _4487 = in.input_worldPosition - float4(_4403[0].w, _4403[1].w, _4403[2].w, _5413).xyz;
                            do
                            {
                                float3 _4607 = abs(_4487);
                                float _4608 = _4607.x;
                                float _4609 = _4607.y;
                                if (_4608 >= _4609)
                                {
                                    _4600 = _4608 >= _4607.z;
                                }
                                else
                                {
                                    _4600 = false;
                                }
                                if (_4600)
                                {
                                    bool _4654 = _4487.x >= 0.0;
                                    if (_4654)
                                    {
                                        _4601 = 0;
                                    }
                                    else
                                    {
                                        _4601 = 1;
                                    }
                                    if (_4654)
                                    {
                                        _4602 = _4487.z;
                                    }
                                    else
                                    {
                                        _4602 = -_4487.z;
                                    }
                                    _4603 = float3(_4602, _4487.y, _4608);
                                }
                                else
                                {
                                    float _4618 = _4607.z;
                                    if (_4609 >= _4618)
                                    {
                                        bool _4637 = _4487.y >= 0.0;
                                        if (_4637)
                                        {
                                            _4601 = 2;
                                        }
                                        else
                                        {
                                            _4601 = 3;
                                        }
                                        if (_4637)
                                        {
                                            _4602 = -_4487.z;
                                        }
                                        else
                                        {
                                            _4602 = _4487.z;
                                        }
                                        _4603 = float3(-_4487.x, _4602, _4609);
                                    }
                                    else
                                    {
                                        bool _4622 = _4487.z >= 0.0;
                                        if (_4622)
                                        {
                                            _4601 = 4;
                                        }
                                        else
                                        {
                                            _4601 = 5;
                                        }
                                        if (_4622)
                                        {
                                            _4602 = -_4487.x;
                                        }
                                        else
                                        {
                                            _4602 = _4487.x;
                                        }
                                        _4603 = float3(_4602, _4487.y, _4618);
                                    }
                                }
                                float4 _4728 = float4(_5413, _5413, _5413, _4403[3].x);
                                float _4669 = _4728.w;
                                float4 _4747 = float4(_5413, _5413, _5413, _4403[3].y);
                                float _4671 = _4747.w;
                                if (_4603.z < _4669)
                                {
                                    _4600 = true;
                                }
                                else
                                {
                                    _4600 = _4603.z > _4671;
                                }
                                if (_4600)
                                {
                                    _4599 = float3(0.0, 0.0, -1.0);
                                    break;
                                }
                                float2 _4682 = float2(1.5, 1.0) / _4432;
                                _4599 = float3((fast::clamp(((_4603.xy * float2(0.5, -0.5)) / float2(_4603.z)) + float2(0.5), _4682, float2(1.0) - _4682) + float2(float(_4601 - 3 * (_4601 / 3)), float(_4601 / 3))) * float2(0.3333333432674407958984375, 0.5), (_4671 / (_4671 - _4669)) * (1.0 - (_4669 / _4603.z)));
                                break;
                            } while(false);
                            _4420 = _4599;
                            if (_4599.z < 0.0)
                            {
                                _4419 = 1.0;
                                break;
                            }
                        }
                        else
                        {
                            float4 _4437 = float4(in.input_worldPosition, 1.0) * _4403;
                            float _4439 = _4437.w;
                            _4420 = _4437.xyz / float3(_4439);
                            if (_4439 <= 0.0)
                            {
                                _4421 = true;
                            }
                            else
                            {
                                _4421 = abs(_4420.x) > 1.0;
                            }
                            if (_4421)
                            {
                                _4421 = true;
                            }
                            else
                            {
                                _4421 = abs(_4420.y) > 1.0;
                            }
                            if (_4421)
                            {
                                _4421 = true;
                            }
                            else
                            {
                                _4421 = _4420.z < 0.0;
                            }
                            if (_4421)
                            {
                                _4421 = true;
                            }
                            else
                            {
                                _4421 = _4420.z > 1.0;
                            }
                            if (_4421)
                            {
                                _4419 = 1.0;
                                break;
                            }
                            float3 _4475 = _4420;
                            float2 _4479 = (_4475.xy * float2(0.5, -0.5)) + float2(0.5);
                            float3 _5384 = _4475;
                            _5384.x = _4479.x;
                            _5384.y = _4479.y;
                            _4420 = _5384;
                        }
                        if (draw.boundShadow.data[_2458].z == 3.0)
                        {
                            _4422 = 1;
                        }
                        else
                        {
                            _4422 = 0;
                        }
                        int _4499 = -_4422;
                        int _4423 = _4499;
                        float _4424 = 0.0;
                        for (;;)
                        {
                            if (!(_4423 <= _4422))
                            {
                                break;
                            }
                            int _4425 = _4499;
                            for (;;)
                            {
                                if (!(_4425 <= _4422))
                                {
                                    break;
                                }
                                float2 _4532 = draw.boundShadow.data[_2492].xy + (fast::clamp((_4420.xy * _4432) + float2(float(_4425), float(_4423)), float2(0.5), _4432 - float2(0.5)) / _4417);
                                float _4534 = _4532.y;
                                _4532.y = mix(_4534, 1.0 - _4534, draw.options.z);
                                if ((_4420.z - draw.boundShadow.data[_2458].x) > dot(shadowImage.sample(shadowImageSmplr, _4532, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    _4427 = 1.0;
                                }
                                else
                                {
                                    _4427 = 0.0;
                                }
                                _4425++;
                                _4424 += _4427;
                                continue;
                            }
                            _4423++;
                            continue;
                        }
                        float _4567 = _4424;
                        if (_4422 == 1)
                        {
                            _4424 = 9.0;
                        }
                        else
                        {
                            _4424 = 1.0;
                        }
                        _4419 = 1.0 - ((draw.boundShadow.data[_2458].y * _4567) / _4424);
                        break;
                    } while(false);
                    occlusion_1 = occlusion * _4419;
                }
                else
                {
                    occlusion_1 = occlusion;
                }
            }
            float3 radiance = ((draw.environment.data[_2371].xyz * gain_1) * gain_1) * occlusion_1;
            float3 direction = rgb / float3(_2353);
            if (draw.physical.x > 0.0)
            {
                do
                {
                    float _5273 = precise::max(dot(normal, direction), 0.0);
                    if (_5273 <= 0.0)
                    {
                        _5268 = float3(0.0);
                        break;
                    }
                    float _5278 = precise::max(dot(normal, eye), 0.001000000047497451305389404296875);
                    float3 _5279 = eye + direction;
                    float3 _5283 = _5279 * rsqrt(precise::max(dot(_5279, _5279), 9.9999999747524270787835121154785e-07));
                    float _5285 = precise::max(dot(normal, _5283), 0.0);
                    float _5288 = precise::max(roughness, 0.0900000035762786865234375);
                    float _5291 = ((_5288 * _5288) * _5288) * _5288;
                    float _5295 = ((_5285 * _5285) * (_5291 - 1.0)) + 1.0;
                    float _5300 = 1.0 - _5291;
                    float3 _5314 = mix(float3(0.039999999105930328369140625), albedo, float3(metallic));
                    float3 _5319 = _5314 + ((float3(1.0) - _5314) * powr(1.0 - fast::clamp(dot(eye, _5283), 0.0, 1.0), 5.0));
                    _5268 = (((((float3(1.0) - _5319) * albedo) * (1.0 - metallic)) * float3(0.3183098733425140380859375)) + ((_5319 * (_5291 / ((3.1415927410125732421875 * _5295) * _5295))) * (0.5 / precise::max((_5273 * sqrt(((_5278 * _5278) * _5300) + _5291)) + (_5278 * sqrt(((_5273 * _5273) * _5300) + _5291)), 9.9999997473787516355514526367188e-06)))) * _5273;
                    break;
                } while(false);
                reflected += (radiance * _5268);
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
        float3 _2899 = fogOffset / float3(precise::max(length(fogOffset), 9.9999999747524270787835121154785e-07));
        float3 sun;
        if (draw.environment.data[3].y > 0.0)
        {
            radius = 0;
            for (;;)
            {
                bool _215_ladder_break = false;
                do
                {
                    if (!(radius < int(draw.environment.data[0].w)))
                    {
                        sun = draw.environment.data[1].xyz;
                        _215_ladder_break = true;
                        break;
                    }
                    int _2914 = 2 * radius;
                    int _2915 = 4 + _2914;
                    if (draw.environment.data[_2915].w != 0.0)
                    {
                        break;
                    }
                    if (length(draw.environment.data[22].xyz) > 0.0)
                    {
                        sun = draw.environment.data[22].xyz;
                    }
                    else
                    {
                        sun = draw.environment.data[_2915].xyz;
                    }
                    float _2953 = draw.environment.data[3].z * draw.environment.data[3].z;
                    sun = draw.environment.data[1].xyz + (((draw.environment.data[5 + _2914].xyz * draw.environment.data[3].y) * (1.0 - _2953)) / float3(powr(precise::max((1.0 + _2953) - ((2.0 * draw.environment.data[3].z) * dot(_2899, fast::normalize(sun))), 9.9999997473787516355514526367188e-05), 1.5)));
                    _215_ladder_break = true;
                    break;
                } while(false);
                if (_215_ladder_break)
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

