#version 330

struct _Array_std140_matrix_float_4_4_32
{
    mat4 data[32];
};

struct _Array_std140_vector_float_4_23
{
    vec4 data[23];
};

struct _Array_std140_matrix_float_4_4_128
{
    mat4 data[128];
};

struct _Array_std140_vector_float_4_6
{
    vec4 data[6];
};

struct _Array_std140_vector_float_4_8
{
    vec4 data[8];
};

struct _Array_std140_vector_float_4_48
{
    vec4 data[48];
};

struct _Array_std140_vector_float_4_15
{
    vec4 data[15];
};

struct _Array_std140_vector_float_4_2
{
    vec4 data[2];
};

float _5711;

layout(std140) uniform garnet_block2
{
    layout(row_major) mat4 viewProjection;
    layout(row_major) _Array_std140_matrix_float_4_4_32 models;
    vec4 tint;
    vec4 material;
    vec4 attributes;
    vec4 uvU;
    vec4 uvV;
    _Array_std140_vector_float_4_23 environment;
    vec4 options;
    layout(row_major) mat4 shadowView;
    vec4 shadow;
    layout(row_major) _Array_std140_matrix_float_4_4_128 joints;
    vec4 physical;
    vec4 emission;
    vec4 mapFlags;
    _Array_std140_vector_float_4_6 diffuseProbe;
    _Array_std140_vector_float_4_8 spotCones;
    _Array_std140_vector_float_4_48 boundShadow;
    vec4 outline;
    vec4 clipPlane;
    layout(row_major) mat4 inverseViewProjection;
    vec4 sceneDepthParams;
    _Array_std140_vector_float_4_15 cascadeShadow;
    _Array_std140_vector_float_4_2 sceneEnv;
} draw;

uniform sampler2D garnet_sampler0;
uniform sampler2D garnet_sampler8;
uniform sampler2D garnet_sampler3;
uniform sampler2D garnet_sampler4;
uniform sampler2D garnet_sampler5;
uniform sampler2D garnet_sampler6;
uniform sampler2D garnet_sampler7;
uniform sampler2D garnet_sampler1;

in vec3 garnet_varying0;
in vec3 garnet_varying1;
in vec2 garnet_varying2;
in vec4 garnet_varying3;
in vec2 garnet_varying5;
in vec2 garnet_varying6;
in vec2 garnet_varying7;
layout(location = 0) out vec4 entryPointParam_mesh3dFragment;

mat4 spvWorkaroundRowMajor(mat4 wrap) { return wrap; }

void main()
{
    bool _3616 = false;
    do
    {
        if ((dot(draw.clipPlane.xyz, garnet_varying0) + draw.clipPlane.w) < 0.0)
        {
            discard;
        }
        vec2 _5590 = garnet_varying2;
        vec2 _5591 = garnet_varying5;
        vec2 _5592 = garnet_varying6;
        vec2 _5593 = garnet_varying7;
        vec2 _3183;
        do
        {
            if (draw.material.w > 2.5)
            {
                _3183 = _5593;
                break;
            }
            if (draw.material.w > 1.5)
            {
                _3183 = _5592;
                break;
            }
            if (draw.material.w > 0.5)
            {
                _3183 = _5591;
                break;
            }
            _3183 = _5590;
            break;
        } while(false);
        vec3 _3209 = vec3(_3183, 1.0);
        float _3213 = dot(draw.uvU.xyz, _3209);
        float _3217 = dot(draw.uvV.xyz, _3209);
        vec2 _3206;
        if (draw.options.y > 0.0)
        {
            _3206 = vec2(_3213, 1.0 - _3217);
        }
        else
        {
            _3206 = vec2(_3213, _3217);
        }
        vec4 _sampled = texture(garnet_sampler0, _3206);
        vec4 texel = _sampled;
        float alpha_1 = (draw.tint.w * _sampled.w) * garnet_varying3.w;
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
            discard;
        }
        if (draw.shadow.z == 2.0)
        {
            entryPointParam_mesh3dFragment = vec4(draw.tint.xyz, 1.0);
            break;
        }
        if (draw.shadow.z == 1.0)
        {
            vec3 _433 = fract(vec3(1.0, 255.0, 65025.0) * clamp(gl_FragCoord.z, 0.0, 0.999999940395355224609375));
            vec2 _439 = _433.xy - (_433.yz * vec2(0.0039215688593685626983642578125));
            vec3 _5641 = _433;
            _5641.x = _439.x;
            _5641.y = _439.y;
            entryPointParam_mesh3dFragment = vec4(_5641, 1.0);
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
            uvec2 _3235 = uvec2(textureSize(garnet_sampler8, 0));
            vec4 _sampled_1 = texelFetch(garnet_sampler8, ivec3(clamp(ivec2(floor(gl_FragCoord.xy)), ivec2(0), ivec2(vec2(float(_3235.x), float(_3235.y))) - ivec2(1)), 0).xy, 0);
            float sceneD = _sampled_1.x;
            if (sceneD < 1.0)
            {
                vec2 _521 = ((gl_FragCoord.xy * draw.sceneDepthParams.xy) * 2.0) - vec2(1.0);
                _521.y = _521.y * draw.sceneDepthParams.w;
                vec4 _535 = vec4(_521, sceneD, 1.0) * spvWorkaroundRowMajor(draw.inverseViewProjection);
                alpha *= smoothstep(0.0, draw.sceneDepthParams.z, length((_535.xyz / vec3(_535.w)) - garnet_varying0));
            }
        }
        vec3 normal;
        if (draw.attributes.z > 0.0)
        {
            if (texel.w > 0.0)
            {
                normal = texel.xyz / vec3(texel.w);
            }
            else
            {
                normal = vec3(0.0);
            }
            vec4 _5647 = texel;
            _5647.x = normal.x;
            _5647.y = normal.y;
            _5647.z = normal.z;
            texel = _5647;
        }
        float metallic;
        if (dot(garnet_varying1, garnet_varying1) > 0.0)
        {
            if (gl_FrontFacing)
            {
                metallic = 1.0;
            }
            else
            {
                metallic = -1.0;
            }
            normal = normalize(garnet_varying1) * metallic;
        }
        else
        {
            normal = normalize(cross(dFdx(garnet_varying0), dFdy(garnet_varying0)));
        }
        float roughness;
        if (draw.mapFlags.x != 0.0)
        {
            float _3261 = abs(draw.mapFlags.x) - 1.0;
            vec2 _5598 = garnet_varying2;
            vec2 _5599 = garnet_varying5;
            vec2 _5600 = garnet_varying6;
            vec2 _5601 = garnet_varying7;
            vec2 _3263;
            do
            {
                if (_3261 > 2.5)
                {
                    _3263 = _5601;
                    break;
                }
                if (_3261 > 1.5)
                {
                    _3263 = _5600;
                    break;
                }
                if (_3261 > 0.5)
                {
                    _3263 = _5599;
                    break;
                }
                _3263 = _5598;
                break;
            } while(false);
            vec2 _3286;
            if (draw.mapFlags.x < 0.0)
            {
                _3286 = vec2(_3263.x, 1.0 - _3263.y);
            }
            else
            {
                _3286 = _3263;
            }
            vec4 _sampled_2 = texture(garnet_sampler3, _3286);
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
            float _3301 = abs(draw.mapFlags.y) - 1.0;
            vec2 _5606 = garnet_varying2;
            vec2 _5607 = garnet_varying5;
            vec2 _5608 = garnet_varying6;
            vec2 _5609 = garnet_varying7;
            vec2 _3303;
            do
            {
                if (_3301 > 2.5)
                {
                    _3303 = _5609;
                    break;
                }
                if (_3301 > 1.5)
                {
                    _3303 = _5608;
                    break;
                }
                if (_3301 > 0.5)
                {
                    _3303 = _5607;
                    break;
                }
                _3303 = _5606;
                break;
            } while(false);
            vec2 _3326;
            if (draw.mapFlags.y < 0.0)
            {
                _3326 = vec2(_3303.x, 1.0 - _3303.y);
            }
            else
            {
                _3326 = _3303;
            }
            vec4 _sampled_3 = texture(garnet_sampler4, _3326);
            vec3 _3340 = dFdx(garnet_varying0);
            vec3 _3346 = dFdy(garnet_varying0);
            vec2 _3349 = dFdx(_3303);
            vec2 _3355 = dFdy(_3303);
            vec3 _3357;
            do
            {
                float _3363 = _3349.x;
                float _3364 = _3355.y;
                float _3366 = _3349.y;
                float _3367 = _3355.x;
                float _3369 = (_3363 * _3364) - (_3366 * _3367);
                if (abs(_3369) < 9.999999717180685365747194737196e-10)
                {
                    _3357 = normal;
                    break;
                }
                float _3422;
                if (_3369 > 0.0)
                {
                    _3422 = 1.0;
                }
                else
                {
                    if (_3369 < 0.0)
                    {
                        _3422 = -1.0;
                    }
                    else
                    {
                        _3422 = 0.0;
                    }
                }
                vec3 _3378 = ((_3340 * _3364) - (_3346 * _3366)) * _3422;
                vec3 _3381 = _3378 - (normal * dot(normal, _3378));
                float _3382 = dot(_3381, _3381);
                if (_3382 < 9.9999999600419720025001879548654e-13)
                {
                    _3357 = normal;
                    break;
                }
                vec3 _3387 = _3381 * inversesqrt(_3382);
                vec3 _3388 = cross(normal, _3387);
                float _3358;
                if (dot(_3388, ((_3346 * _3363) - (_3340 * _3367)) * _3422) < 0.0)
                {
                    _3358 = -1.0;
                }
                else
                {
                    _3358 = 1.0;
                }
                vec3 _3402 = (_sampled_3.xyz * 2.0) - vec3(1.0);
                vec3 _3412 = ((_3387 * (_3402.x * draw.physical.w)) + ((_3388 * _3358) * (_3402.y * draw.physical.w))) + (normal * _3402.z);
                vec3 _3359;
                if (dot(_3412, _3412) > 9.9999999600419720025001879548654e-13)
                {
                    _3359 = normalize(_3412);
                }
                else
                {
                    _3359 = normal;
                }
                _3357 = _3359;
                break;
            } while(false);
            normal = _3357;
        }
        float ambientOcclusion;
        if (draw.mapFlags.z != 0.0)
        {
            float _3437 = abs(draw.mapFlags.z) - 1.0;
            vec2 _5614 = garnet_varying2;
            vec2 _5615 = garnet_varying5;
            vec2 _5616 = garnet_varying6;
            vec2 _5617 = garnet_varying7;
            vec2 _3439;
            do
            {
                if (_3437 > 2.5)
                {
                    _3439 = _5617;
                    break;
                }
                if (_3437 > 1.5)
                {
                    _3439 = _5616;
                    break;
                }
                if (_3437 > 0.5)
                {
                    _3439 = _5615;
                    break;
                }
                _3439 = _5614;
                break;
            } while(false);
            vec2 _3462;
            if (draw.mapFlags.z < 0.0)
            {
                _3462 = vec2(_3439.x, 1.0 - _3439.y);
            }
            else
            {
                _3462 = _3439;
            }
            ambientOcclusion = mix(1.0, texture(garnet_sampler5, _3462).x, draw.emission.w);
        }
        else
        {
            ambientOcclusion = 1.0;
        }
        vec3 mappedEmission;
        if (draw.mapFlags.w != 0.0)
        {
            float _3477 = abs(draw.mapFlags.w) - 1.0;
            vec2 _5622 = garnet_varying2;
            vec2 _5623 = garnet_varying5;
            vec2 _5624 = garnet_varying6;
            vec2 _5625 = garnet_varying7;
            vec2 _3479;
            do
            {
                if (_3477 > 2.5)
                {
                    _3479 = _5625;
                    break;
                }
                if (_3477 > 1.5)
                {
                    _3479 = _5624;
                    break;
                }
                if (_3477 > 0.5)
                {
                    _3479 = _5623;
                    break;
                }
                _3479 = _5622;
                break;
            } while(false);
            vec2 _3502;
            if (draw.mapFlags.w < 0.0)
            {
                _3502 = vec2(_3479.x, 1.0 - _3479.y);
            }
            else
            {
                _3502 = _3479;
            }
            mappedEmission = draw.emission.xyz * texture(garnet_sampler6, _3502).xyz;
        }
        else
        {
            mappedEmission = draw.emission.xyz;
        }
        vec3 albedo = (texel.xyz * draw.tint.xyz) * garnet_varying3.xyz;
        int debugView = int(draw.options.w + 0.5);
        if (debugView != 0)
        {
            vec4 _3515;
            do
            {
                if (debugView == 1)
                {
                    _3515 = vec4(0.819999992847442626953125, 0.89999997615814208984375, 1.0, 1.0);
                    break;
                }
                if (debugView == 2)
                {
                    _3515 = vec4(albedo * alpha, alpha);
                    break;
                }
                if (debugView == 3)
                {
                    _3515 = vec4((normal * 0.5) + vec3(0.5), 1.0);
                    break;
                }
                if (debugView == 4)
                {
                    float _3546 = exp(length(garnet_varying0 - draw.environment.data[2].xyz) * (-0.039999999105930328369140625));
                    _3515 = vec4(_3546, _3546, _3546, 1.0);
                    break;
                }
                if (debugView == 5)
                {
                    _3515 = vec4(0.10999999940395355224609375, 0.04500000178813934326171875, 0.017999999225139617919921875, 0.10999999940395355224609375);
                    break;
                }
                mat4 _3607 = transpose(mat4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                mat4 _3611 = transpose(mat4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                mat4 _3615 = transpose(mat4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                _3616 = false;
                int _3617;
                do
                {
                    int _3628 = int(draw.cascadeShadow.data[13].x);
                    if (_3628 < 2)
                    {
                        _3616 = true;
                        _3617 = -1;
                        break;
                    }
                    int _3618 = 0;
                    mat4 _3619;
                    bool _3620;
                    bool _3621;
                    bool _3622;
                    bool _3623;
                    for (;;)
                    {
                        if (!(_3618 < 3))
                        {
                            break;
                        }
                        if (_3618 >= _3628)
                        {
                            break;
                        }
                        if (_3618 == 0)
                        {
                            _3619 = _3607;
                        }
                        else
                        {
                            if (_3618 == 1)
                            {
                                _3619 = _3611;
                            }
                            else
                            {
                                _3619 = _3615;
                            }
                        }
                        vec4 _3656 = vec4(garnet_varying0, 1.0) * _3619;
                        float _3658 = _3656.w;
                        vec3 _3660 = _3656.xyz / vec3(_3658);
                        if (_3658 > 0.0)
                        {
                            _3620 = abs(_3660.x) <= 1.0;
                        }
                        else
                        {
                            _3620 = false;
                        }
                        if (_3620)
                        {
                            _3621 = abs(_3660.y) <= 1.0;
                        }
                        else
                        {
                            _3621 = false;
                        }
                        if (_3621)
                        {
                            _3622 = _3660.z >= 0.0;
                        }
                        else
                        {
                            _3622 = false;
                        }
                        if (_3622)
                        {
                            _3623 = _3660.z <= 1.0;
                        }
                        else
                        {
                            _3623 = false;
                        }
                        if (_3623)
                        {
                            _3616 = true;
                            _3617 = _3618;
                            break;
                        }
                        _3618++;
                        continue;
                    }
                    if (_3616)
                    {
                        break;
                    }
                    _3616 = true;
                    _3617 = -1;
                    break;
                } while(false);
                vec3 _3516;
                if (_3617 == 0)
                {
                    _3516 = vec3(1.0, 0.25, 0.20000000298023223876953125);
                }
                else
                {
                    if (_3617 == 1)
                    {
                        _3516 = vec3(0.25, 1.0, 0.300000011920928955078125);
                    }
                    else
                    {
                        if (_3617 == 2)
                        {
                            _3516 = vec3(0.300000011920928955078125, 0.449999988079071044921875, 1.0);
                        }
                        else
                        {
                            _3516 = vec3(0.5);
                        }
                    }
                }
                _3515 = vec4(_3516 * ((dot(albedo, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)) * 0.5) + 0.5), 1.0);
                break;
            } while(false);
            entryPointParam_mesh3dFragment = _3515;
            break;
        }
        vec3 toEye = draw.environment.data[2].xyz - garnet_varying0;
        vec3 eye = toEye * inversesqrt(max(dot(toEye, toEye), 9.9999999747524270787835121154785e-07));
        vec3 _3704 = normal * normal;
        vec3 _3701;
        if (normal.x >= 0.0)
        {
            _3701 = draw.diffuseProbe.data[0].xyz;
        }
        else
        {
            _3701 = draw.diffuseProbe.data[1].xyz;
        }
        vec3 _3711 = _3701;
        if (normal.y >= 0.0)
        {
            _3701 = draw.diffuseProbe.data[2].xyz;
        }
        else
        {
            _3701 = draw.diffuseProbe.data[3].xyz;
        }
        vec3 _3719 = _3701;
        if (normal.z >= 0.0)
        {
            _3701 = draw.diffuseProbe.data[4].xyz;
        }
        else
        {
            _3701 = draw.diffuseProbe.data[5].xyz;
        }
        vec3 reflected_1 = (((draw.environment.data[0].xyz + (((_3711 * _3704.x) + (_3719 * _3704.y)) + (_3701 * _3704.z))) * albedo) * (1.0 - metallic)) * ambientOcclusion;
        if (draw.physical.x > 0.0)
        {
            directionalShadow = draw.environment.data[21].z > 0.0;
        }
        else
        {
            directionalShadow = false;
        }
        vec3 reflected;
        if (directionalShadow)
        {
            vec3 _3731;
            if (dot(eye, eye) > 0.0)
            {
                _3731 = normalize(reflect(-eye, normal));
            }
            else
            {
                _3731 = normal;
            }
            vec3 _3732;
            if (abs(_3731.y) < 0.89999997615814208984375)
            {
                _3732 = vec3(0.0, 1.0, 0.0);
            }
            else
            {
                _3732 = vec3(1.0, 0.0, 0.0);
            }
            vec3 _3753 = normalize(cross(_3732, _3731));
            float _3756 = roughness * roughness;
            float _3828 = acos(clamp(_3731.y, -1.0, 1.0)) * 0.3183098733425140380859375;
            vec3 _3763 = _3753 * _3756;
            vec3 _3766 = normalize(_3731 + _3763);
            float _3842 = acos(clamp(_3766.y, -1.0, 1.0)) * 0.3183098733425140380859375;
            vec3 _3774 = normalize(_3731 - _3763);
            float _3856 = acos(clamp(_3774.y, -1.0, 1.0)) * 0.3183098733425140380859375;
            vec3 _3781 = cross(_3731, _3753) * _3756;
            vec3 _3784 = normalize(_3731 + _3781);
            float _3870 = acos(clamp(_3784.y, -1.0, 1.0)) * 0.3183098733425140380859375;
            vec3 _3793 = normalize(_3731 - _3781);
            float _3884 = acos(clamp(_3793.y, -1.0, 1.0)) * 0.3183098733425140380859375;
            vec3 _3801 = mix(vec3(0.039999999105930328369140625), albedo, vec3(metallic));
            vec3 _3816 = mix(texture(garnet_sampler7, vec2(fract(atan(_3731.z, _3731.x) * 0.15915493667125701904296875), mix(_3828, 1.0 - _3828, draw.environment.data[21].w))).xyz, (((texture(garnet_sampler7, vec2(fract(atan(_3766.z, _3766.x) * 0.15915493667125701904296875), mix(_3842, 1.0 - _3842, draw.environment.data[21].w))).xyz + texture(garnet_sampler7, vec2(fract(atan(_3774.z, _3774.x) * 0.15915493667125701904296875), mix(_3856, 1.0 - _3856, draw.environment.data[21].w))).xyz) + texture(garnet_sampler7, vec2(fract(atan(_3784.z, _3784.x) * 0.15915493667125701904296875), mix(_3870, 1.0 - _3870, draw.environment.data[21].w))).xyz) + texture(garnet_sampler7, vec2(fract(atan(_3793.z, _3793.x) * 0.15915493667125701904296875), mix(_3884, 1.0 - _3884, draw.environment.data[21].w))).xyz) * 0.25, vec3(_3756 * 0.800000011920928955078125)) * (_3801 + ((max(vec3(1.0 - roughness), _3801) - _3801) * pow(1.0 - max(dot(normal, eye), 0.0), 5.0)));
            reflected = reflected_1 + ((_3816 * draw.environment.data[21].z) * ambientOcclusion);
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
            vec3 _1557 = garnet_varying0 - vec4(spvWorkaroundRowMajor(draw.shadowView)[0].w, spvWorkaroundRowMajor(draw.shadowView)[1].w, spvWorkaroundRowMajor(draw.shadowView)[2].w, _5711).xyz;
            uvec2 _4464 = uvec2(textureSize(garnet_sampler1, 0));
            vec3 _4473;
            do
            {
                vec3 _4481 = abs(_1557);
                float _4482 = _4481.x;
                float _4483 = _4481.y;
                bool _4474;
                if (_4482 >= _4483)
                {
                    _4474 = _4482 >= _4481.z;
                }
                else
                {
                    _4474 = false;
                }
                int _4475;
                float _4476;
                vec3 _4477;
                if (_4474)
                {
                    bool _4528 = _1557.x >= 0.0;
                    if (_4528)
                    {
                        _4475 = 0;
                    }
                    else
                    {
                        _4475 = 1;
                    }
                    if (_4528)
                    {
                        _4476 = _1557.z;
                    }
                    else
                    {
                        _4476 = -_1557.z;
                    }
                    _4477 = vec3(_4476, _1557.y, _4482);
                }
                else
                {
                    float _4492 = _4481.z;
                    if (_4483 >= _4492)
                    {
                        bool _4511 = _1557.y >= 0.0;
                        if (_4511)
                        {
                            _4475 = 2;
                        }
                        else
                        {
                            _4475 = 3;
                        }
                        if (_4511)
                        {
                            _4476 = -_1557.z;
                        }
                        else
                        {
                            _4476 = _1557.z;
                        }
                        _4477 = vec3(-_1557.x, _4476, _4483);
                    }
                    else
                    {
                        bool _4496 = _1557.z >= 0.0;
                        if (_4496)
                        {
                            _4475 = 4;
                        }
                        else
                        {
                            _4475 = 5;
                        }
                        if (_4496)
                        {
                            _4476 = -_1557.x;
                        }
                        else
                        {
                            _4476 = _1557.x;
                        }
                        _4477 = vec3(_4476, _1557.y, _4492);
                    }
                }
                vec4 _4602 = vec4(_5711, _5711, _5711, spvWorkaroundRowMajor(draw.shadowView)[3].x);
                float _4543 = _4602.w;
                vec4 _4621 = vec4(_5711, _5711, _5711, spvWorkaroundRowMajor(draw.shadowView)[3].y);
                float _4545 = _4621.w;
                if (_4477.z < _4543)
                {
                    _4474 = true;
                }
                else
                {
                    _4474 = _4477.z > _4545;
                }
                if (_4474)
                {
                    _4473 = vec3(0.0, 0.0, -1.0);
                    break;
                }
                vec2 _4556 = vec2(1.5, 1.0) / vec2(float(_4464.x), float(_4464.y));
                _4473 = vec3((clamp(((_4477.xy * vec2(0.5, -0.5)) / vec2(_4477.z)) + vec2(0.5), _4556, vec2(1.0) - _4556) + vec2(float(_4475 - 3 * (_4475 / 3)), float(_4475 / 3))) * vec2(0.3333333432674407958984375, 0.5), (_4545 / (_4545 - _4543)) * (1.0 - (_4543 / _4477.z)));
                break;
            } while(false);
            vec2 _38;
            if (draw.options.z > 0.0)
            {
                _38 = vec2(_4473.x, 1.0 - _4473.y);
            }
            else
            {
                _38 = _4473.xy;
            }
            if ((_4473.z - draw.shadow.x) > dot(textureLod(garnet_sampler1, _38, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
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
                mat4 _3968 = transpose(mat4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                mat4 _3972 = transpose(mat4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                mat4 _3976 = transpose(mat4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                uvec2 _3983 = uvec2(textureSize(garnet_sampler1, 0));
                vec2 _3990 = vec2(float(_3983.x), float(_3983.y));
                float _3992;
                do
                {
                    int _4006 = int(draw.cascadeShadow.data[13].x);
                    if (_4006 < 2)
                    {
                        _3992 = 1.0;
                        break;
                    }
                    int _3993 = 0;
                    int _3994;
                    mat4 _3995;
                    bool _3996;
                    float _3997;
                    bool _3998;
                    bool _3999;
                    bool _4000;
                    for (;;)
                    {
                        if (!(_3993 < 3))
                        {
                            _3994 = -1;
                            _3997 = 0.0;
                            break;
                        }
                        if (_3993 >= _4006)
                        {
                            _3994 = -1;
                            _3997 = 0.0;
                            break;
                        }
                        if (_3993 == 0)
                        {
                            _3995 = _3968;
                        }
                        else
                        {
                            if (_3993 == 1)
                            {
                                _3995 = _3972;
                            }
                            else
                            {
                                _3995 = _3976;
                            }
                        }
                        vec4 _4034 = vec4(garnet_varying0, 1.0) * _3995;
                        float _4036 = _4034.w;
                        vec3 _4038 = _4034.xyz / vec3(_4036);
                        if (_4036 > 0.0)
                        {
                            _3996 = abs(_4038.x) <= 1.0;
                        }
                        else
                        {
                            _3996 = false;
                        }
                        if (_3996)
                        {
                            _3998 = abs(_4038.y) <= 1.0;
                        }
                        else
                        {
                            _3998 = false;
                        }
                        if (_3998)
                        {
                            _3999 = _4038.z >= 0.0;
                        }
                        else
                        {
                            _3999 = false;
                        }
                        if (_3999)
                        {
                            _4000 = _4038.z <= 1.0;
                        }
                        else
                        {
                            _4000 = false;
                        }
                        if (_4000)
                        {
                            _3994 = _3993;
                            _3997 = max(abs(_4038.x), abs(_4038.y));
                            break;
                        }
                        _3993++;
                        continue;
                    }
                    if (_3994 < 0)
                    {
                        _3992 = 1.0;
                        break;
                    }
                    float _4086 = draw.cascadeShadow.data[14].z / float(_4006);
                    bool _4088 = draw.cascadeShadow.data[13].w > 0.5;
                    if (_3994 == 0)
                    {
                        _3995 = _3968;
                    }
                    else
                    {
                        if (_3994 == 1)
                        {
                            _3995 = _3972;
                        }
                        else
                        {
                            _3995 = _3976;
                        }
                    }
                    vec4 _4106 = vec4(draw.cascadeShadow.data[14].x + (float(_3994) * _4086), draw.cascadeShadow.data[14].y, _4086, draw.cascadeShadow.data[14].w);
                    float _4144;
                    do
                    {
                        vec4 _4157 = vec4(garnet_varying0, 1.0) * _3995;
                        float _4159 = _4157.w;
                        vec3 _4145 = _4157.xyz / vec3(_4159);
                        bool _4146;
                        if (_4159 <= 0.0)
                        {
                            _4146 = true;
                        }
                        else
                        {
                            _4146 = abs(_4145.x) > 1.0;
                        }
                        if (_4146)
                        {
                            _4146 = true;
                        }
                        else
                        {
                            _4146 = abs(_4145.y) > 1.0;
                        }
                        if (_4146)
                        {
                            _4146 = true;
                        }
                        else
                        {
                            _4146 = _4145.z < 0.0;
                        }
                        if (_4146)
                        {
                            _4146 = true;
                        }
                        else
                        {
                            _4146 = _4145.z > 1.0;
                        }
                        if (_4146)
                        {
                            _4144 = 1.0;
                            break;
                        }
                        vec3 _4195 = _4145;
                        vec2 _4199 = (_4195.xy * vec2(0.5, -0.5)) + vec2(0.5);
                        vec3 _5654 = _4195;
                        _5654.x = _4199.x;
                        _5654.y = _4199.y;
                        _4145 = _5654;
                        vec2 _4205 = _4106.zw * _3990;
                        int _4147;
                        if (_4088)
                        {
                            _4147 = 1;
                        }
                        else
                        {
                            _4147 = 0;
                        }
                        int _4210 = -_4147;
                        int _4148 = _4210;
                        float _4149 = 0.0;
                        float _4152;
                        for (;;)
                        {
                            if (!(_4148 <= _4147))
                            {
                                break;
                            }
                            int _4150 = _4210;
                            for (;;)
                            {
                                if (!(_4150 <= _4147))
                                {
                                    break;
                                }
                                vec2 _4243 = _4106.xy + (clamp((_4145.xy * _4205) + vec2(float(_4150), float(_4148)), vec2(0.5), _4205 - vec2(0.5)) / _3990);
                                float _4245 = _4243.y;
                                _4243.y = mix(_4245, 1.0 - _4245, draw.options.z);
                                if ((_4145.z - draw.cascadeShadow.data[13].y) > dot(textureLod(garnet_sampler1, _4243, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    _4152 = 1.0;
                                }
                                else
                                {
                                    _4152 = 0.0;
                                }
                                _4150++;
                                _4149 += _4152;
                                continue;
                            }
                            _4148++;
                            continue;
                        }
                        float _4276 = _4149;
                        if (_4147 == 1)
                        {
                            _4149 = 9.0;
                        }
                        else
                        {
                            _4149 = 1.0;
                        }
                        _4144 = 1.0 - ((draw.cascadeShadow.data[13].z * _4276) / _4149);
                        break;
                    } while(false);
                    if (draw.cascadeShadow.data[12].w > 0.0)
                    {
                        _3996 = (_3994 + 1) < _4006;
                    }
                    else
                    {
                        _3996 = false;
                    }
                    if (_3996)
                    {
                        float _4123 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _3997);
                        if (_4123 > 0.0)
                        {
                            int _4127 = _3994 + 1;
                            mat4 _4001;
                            if (_4127 == 1)
                            {
                                _4001 = _3972;
                            }
                            else
                            {
                                _4001 = _3976;
                            }
                            vec4 _4135 = vec4(draw.cascadeShadow.data[14].x + (float(_4127) * _4086), draw.cascadeShadow.data[14].y, _4086, draw.cascadeShadow.data[14].w);
                            float _4292;
                            do
                            {
                                vec4 _4305 = vec4(garnet_varying0, 1.0) * _4001;
                                float _4307 = _4305.w;
                                vec3 _4293 = _4305.xyz / vec3(_4307);
                                bool _4294;
                                if (_4307 <= 0.0)
                                {
                                    _4294 = true;
                                }
                                else
                                {
                                    _4294 = abs(_4293.x) > 1.0;
                                }
                                if (_4294)
                                {
                                    _4294 = true;
                                }
                                else
                                {
                                    _4294 = abs(_4293.y) > 1.0;
                                }
                                if (_4294)
                                {
                                    _4294 = true;
                                }
                                else
                                {
                                    _4294 = _4293.z < 0.0;
                                }
                                if (_4294)
                                {
                                    _4294 = true;
                                }
                                else
                                {
                                    _4294 = _4293.z > 1.0;
                                }
                                if (_4294)
                                {
                                    _4292 = 1.0;
                                    break;
                                }
                                vec3 _4343 = _4293;
                                vec2 _4347 = (_4343.xy * vec2(0.5, -0.5)) + vec2(0.5);
                                vec3 _5660 = _4343;
                                _5660.x = _4347.x;
                                _5660.y = _4347.y;
                                _4293 = _5660;
                                vec2 _4353 = _4135.zw * _3990;
                                int _4295;
                                if (_4088)
                                {
                                    _4295 = 1;
                                }
                                else
                                {
                                    _4295 = 0;
                                }
                                int _4358 = -_4295;
                                int _4296 = _4358;
                                float _4297 = 0.0;
                                float _4300;
                                for (;;)
                                {
                                    if (!(_4296 <= _4295))
                                    {
                                        break;
                                    }
                                    int _4298 = _4358;
                                    for (;;)
                                    {
                                        if (!(_4298 <= _4295))
                                        {
                                            break;
                                        }
                                        vec2 _4391 = _4135.xy + (clamp((_4293.xy * _4353) + vec2(float(_4298), float(_4296)), vec2(0.5), _4353 - vec2(0.5)) / _3990);
                                        float _4393 = _4391.y;
                                        _4391.y = mix(_4393, 1.0 - _4393, draw.options.z);
                                        if ((_4293.z - draw.cascadeShadow.data[13].y) > dot(textureLod(garnet_sampler1, _4391, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                        {
                                            _4300 = 1.0;
                                        }
                                        else
                                        {
                                            _4300 = 0.0;
                                        }
                                        _4298++;
                                        _4297 += _4300;
                                        continue;
                                    }
                                    _4296++;
                                    continue;
                                }
                                float _4424 = _4297;
                                if (_4295 == 1)
                                {
                                    _4297 = 9.0;
                                }
                                else
                                {
                                    _4297 = 1.0;
                                }
                                _4292 = 1.0 - ((draw.cascadeShadow.data[13].z * _4424) / _4297);
                                break;
                            } while(false);
                            _3992 = mix(_4144, _4292, _4123);
                            break;
                        }
                    }
                    _3992 = _4144;
                    break;
                } while(false);
                blocked = _3992;
            }
            else
            {
                if (directionalShadow)
                {
                    vec4 _2296 = vec4(garnet_varying0, 1.0) * spvWorkaroundRowMajor(draw.shadowView);
                    float _2298 = _2296.w;
                    vec3 q = _2296.xyz / vec3(_2298);
                    if (_2298 > 0.0)
                    {
                        _33 = all(lessThanEqual(abs(q.xy), vec2(1.0)));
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
                        vec2 _3893 = (q.xy * vec2(0.5, -0.5)) + vec2(0.5);
                        vec2 _3888;
                        if (draw.options.z > 0.0)
                        {
                            _3888 = vec2(_3893.x, 1.0 - _3893.y);
                        }
                        else
                        {
                            _3888 = _3893;
                        }
                        uvec2 _3912 = uvec2(textureSize(garnet_sampler1, 0));
                        vec2 _2361 = vec2(1.0) / vec2(float(_3912.x), float(_3912.y));
                        if (draw.shadow.w == 3.0)
                        {
                            radius = 1;
                        }
                        else
                        {
                            radius = 0;
                        }
                        int _2371 = -radius;
                        int y = _2371;
                        blocked = 0.0;
                        for (;;)
                        {
                            if (!(y <= radius))
                            {
                                break;
                            }
                            int x = _2371;
                            for (;;)
                            {
                                if (!(x <= radius))
                                {
                                    break;
                                }
                                if ((q.z - draw.shadow.x) > dot(textureLod(garnet_sampler1, _3888 + (vec2(float(x), float(y)) * _2361), 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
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
        vec3 light = draw.environment.data[0].xyz;
        vec3 rgb;
        float gain;
        bool caster;
        bool _45;
        float occlusion;
        float occlusion_1;
        float _4625;
        float _4675;
        vec3 _4676;
        bool _4677;
        int _4678;
        float _4683;
        vec3 _4855;
        bool _4856;
        int _4857;
        float _4858;
        vec3 _4859;
        float _5076;
        int _5078;
        mat4 _5079;
        bool _5080;
        float _5081;
        bool _5082;
        bool _5083;
        bool _5084;
        mat4 _5085;
        float _5228;
        bool _5230;
        int _5231;
        float _5236;
        float _5376;
        bool _5378;
        int _5379;
        float _5384;
        vec3 _5524;
        for (;;)
        {
            if (!(radius < int(draw.environment.data[0].w)))
            {
                break;
            }
            int _2455 = 2 * radius;
            int _2456 = 4 + _2455;
            bool _2460 = draw.environment.data[_2456].w > 0.0;
            if (_2460)
            {
                rgb = draw.environment.data[_2456].xyz - garnet_varying0;
            }
            else
            {
                rgb = draw.environment.data[_2456].xyz;
            }
            float _2471 = max(length(rgb), 9.9999999747524270787835121154785e-07);
            if (_2460)
            {
                gain = max(1.0 - (_2471 / draw.environment.data[_2456].w), 0.0);
            }
            else
            {
                gain = 1.0;
            }
            int _2489 = 5 + _2455;
            if (dot(draw.spotCones.data[radius].xyz, draw.spotCones.data[radius].xyz) > 0.0)
            {
                _4625 = smoothstep(draw.spotCones.data[radius].w, draw.environment.data[_2489].w, dot(-(rgb / vec3(_2471)), draw.spotCones.data[radius].xyz));
            }
            else
            {
                _4625 = 1.0;
            }
            float gain_1 = gain * _4625;
            if (directionalShadow)
            {
                _33 = draw.environment.data[_2456].w == 0.0;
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
                    caster = _2460;
                }
                else
                {
                    caster = false;
                }
                if (caster)
                {
                    _45 = length(draw.environment.data[_2456].xyz - vec4(spvWorkaroundRowMajor(draw.shadowView)[0].w, spvWorkaroundRowMajor(draw.shadowView)[1].w, spvWorkaroundRowMajor(draw.shadowView)[2].w, _5711).xyz) < 9.9999997473787516355514526367188e-05;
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
            int _2576 = slot + 5;
            if (draw.boundShadow.data[_2576].z == 4.0)
            {
                _45 = true;
            }
            else
            {
                _45 = draw.boundShadow.data[_2576].z == 5.0;
            }
            if (_45)
            {
                mat4 _5052 = transpose(mat4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                mat4 _5056 = transpose(mat4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                mat4 _5060 = transpose(mat4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                uvec2 _5067 = uvec2(textureSize(garnet_sampler1, 0));
                vec2 _5074 = vec2(float(_5067.x), float(_5067.y));
                do
                {
                    int _5090 = int(draw.cascadeShadow.data[13].x);
                    if (_5090 < 2)
                    {
                        _5076 = 1.0;
                        break;
                    }
                    int _5077 = 0;
                    for (;;)
                    {
                        if (!(_5077 < 3))
                        {
                            _5078 = -1;
                            _5081 = 0.0;
                            break;
                        }
                        if (_5077 >= _5090)
                        {
                            _5078 = -1;
                            _5081 = 0.0;
                            break;
                        }
                        if (_5077 == 0)
                        {
                            _5079 = _5052;
                        }
                        else
                        {
                            if (_5077 == 1)
                            {
                                _5079 = _5056;
                            }
                            else
                            {
                                _5079 = _5060;
                            }
                        }
                        vec4 _5118 = vec4(garnet_varying0, 1.0) * _5079;
                        float _5120 = _5118.w;
                        vec3 _5122 = _5118.xyz / vec3(_5120);
                        if (_5120 > 0.0)
                        {
                            _5080 = abs(_5122.x) <= 1.0;
                        }
                        else
                        {
                            _5080 = false;
                        }
                        if (_5080)
                        {
                            _5082 = abs(_5122.y) <= 1.0;
                        }
                        else
                        {
                            _5082 = false;
                        }
                        if (_5082)
                        {
                            _5083 = _5122.z >= 0.0;
                        }
                        else
                        {
                            _5083 = false;
                        }
                        if (_5083)
                        {
                            _5084 = _5122.z <= 1.0;
                        }
                        else
                        {
                            _5084 = false;
                        }
                        if (_5084)
                        {
                            _5078 = _5077;
                            _5081 = max(abs(_5122.x), abs(_5122.y));
                            break;
                        }
                        _5077++;
                        continue;
                    }
                    if (_5078 < 0)
                    {
                        _5076 = 1.0;
                        break;
                    }
                    float _5170 = draw.cascadeShadow.data[14].z / float(_5090);
                    bool _5172 = draw.cascadeShadow.data[13].w > 0.5;
                    if (_5078 == 0)
                    {
                        _5079 = _5052;
                    }
                    else
                    {
                        if (_5078 == 1)
                        {
                            _5079 = _5056;
                        }
                        else
                        {
                            _5079 = _5060;
                        }
                    }
                    vec4 _5190 = vec4(draw.cascadeShadow.data[14].x + (float(_5078) * _5170), draw.cascadeShadow.data[14].y, _5170, draw.cascadeShadow.data[14].w);
                    do
                    {
                        vec4 _5241 = vec4(garnet_varying0, 1.0) * _5079;
                        float _5243 = _5241.w;
                        vec3 _5229 = _5241.xyz / vec3(_5243);
                        if (_5243 <= 0.0)
                        {
                            _5230 = true;
                        }
                        else
                        {
                            _5230 = abs(_5229.x) > 1.0;
                        }
                        if (_5230)
                        {
                            _5230 = true;
                        }
                        else
                        {
                            _5230 = abs(_5229.y) > 1.0;
                        }
                        if (_5230)
                        {
                            _5230 = true;
                        }
                        else
                        {
                            _5230 = _5229.z < 0.0;
                        }
                        if (_5230)
                        {
                            _5230 = true;
                        }
                        else
                        {
                            _5230 = _5229.z > 1.0;
                        }
                        if (_5230)
                        {
                            _5228 = 1.0;
                            break;
                        }
                        vec3 _5279 = _5229;
                        vec2 _5283 = (_5279.xy * vec2(0.5, -0.5)) + vec2(0.5);
                        vec3 _5700 = _5279;
                        _5700.x = _5283.x;
                        _5700.y = _5283.y;
                        _5229 = _5700;
                        vec2 _5289 = _5190.zw * _5074;
                        if (_5172)
                        {
                            _5231 = 1;
                        }
                        else
                        {
                            _5231 = 0;
                        }
                        int _5294 = -_5231;
                        int _5232 = _5294;
                        float _5233 = 0.0;
                        for (;;)
                        {
                            if (!(_5232 <= _5231))
                            {
                                break;
                            }
                            int _5234 = _5294;
                            for (;;)
                            {
                                if (!(_5234 <= _5231))
                                {
                                    break;
                                }
                                vec2 _5327 = _5190.xy + (clamp((_5229.xy * _5289) + vec2(float(_5234), float(_5232)), vec2(0.5), _5289 - vec2(0.5)) / _5074);
                                float _5329 = _5327.y;
                                _5327.y = mix(_5329, 1.0 - _5329, draw.options.z);
                                if ((_5229.z - draw.cascadeShadow.data[13].y) > dot(textureLod(garnet_sampler1, _5327, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    _5236 = 1.0;
                                }
                                else
                                {
                                    _5236 = 0.0;
                                }
                                _5234++;
                                _5233 += _5236;
                                continue;
                            }
                            _5232++;
                            continue;
                        }
                        float _5360 = _5233;
                        if (_5231 == 1)
                        {
                            _5233 = 9.0;
                        }
                        else
                        {
                            _5233 = 1.0;
                        }
                        _5228 = 1.0 - ((draw.cascadeShadow.data[13].z * _5360) / _5233);
                        break;
                    } while(false);
                    if (draw.cascadeShadow.data[12].w > 0.0)
                    {
                        _5080 = (_5078 + 1) < _5090;
                    }
                    else
                    {
                        _5080 = false;
                    }
                    if (_5080)
                    {
                        float _5207 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _5081);
                        if (_5207 > 0.0)
                        {
                            int _5211 = _5078 + 1;
                            if (_5211 == 1)
                            {
                                _5085 = _5056;
                            }
                            else
                            {
                                _5085 = _5060;
                            }
                            vec4 _5219 = vec4(draw.cascadeShadow.data[14].x + (float(_5211) * _5170), draw.cascadeShadow.data[14].y, _5170, draw.cascadeShadow.data[14].w);
                            do
                            {
                                vec4 _5389 = vec4(garnet_varying0, 1.0) * _5085;
                                float _5391 = _5389.w;
                                vec3 _5377 = _5389.xyz / vec3(_5391);
                                if (_5391 <= 0.0)
                                {
                                    _5378 = true;
                                }
                                else
                                {
                                    _5378 = abs(_5377.x) > 1.0;
                                }
                                if (_5378)
                                {
                                    _5378 = true;
                                }
                                else
                                {
                                    _5378 = abs(_5377.y) > 1.0;
                                }
                                if (_5378)
                                {
                                    _5378 = true;
                                }
                                else
                                {
                                    _5378 = _5377.z < 0.0;
                                }
                                if (_5378)
                                {
                                    _5378 = true;
                                }
                                else
                                {
                                    _5378 = _5377.z > 1.0;
                                }
                                if (_5378)
                                {
                                    _5376 = 1.0;
                                    break;
                                }
                                vec3 _5427 = _5377;
                                vec2 _5431 = (_5427.xy * vec2(0.5, -0.5)) + vec2(0.5);
                                vec3 _5706 = _5427;
                                _5706.x = _5431.x;
                                _5706.y = _5431.y;
                                _5377 = _5706;
                                vec2 _5437 = _5219.zw * _5074;
                                if (_5172)
                                {
                                    _5379 = 1;
                                }
                                else
                                {
                                    _5379 = 0;
                                }
                                int _5442 = -_5379;
                                int _5380 = _5442;
                                float _5381 = 0.0;
                                for (;;)
                                {
                                    if (!(_5380 <= _5379))
                                    {
                                        break;
                                    }
                                    int _5382 = _5442;
                                    for (;;)
                                    {
                                        if (!(_5382 <= _5379))
                                        {
                                            break;
                                        }
                                        vec2 _5475 = _5219.xy + (clamp((_5377.xy * _5437) + vec2(float(_5382), float(_5380)), vec2(0.5), _5437 - vec2(0.5)) / _5074);
                                        float _5477 = _5475.y;
                                        _5475.y = mix(_5477, 1.0 - _5477, draw.options.z);
                                        if ((_5377.z - draw.cascadeShadow.data[13].y) > dot(textureLod(garnet_sampler1, _5475, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                        {
                                            _5384 = 1.0;
                                        }
                                        else
                                        {
                                            _5384 = 0.0;
                                        }
                                        _5382++;
                                        _5381 += _5384;
                                        continue;
                                    }
                                    _5380++;
                                    continue;
                                }
                                float _5508 = _5381;
                                if (_5379 == 1)
                                {
                                    _5381 = 9.0;
                                }
                                else
                                {
                                    _5381 = 1.0;
                                }
                                _5376 = 1.0 - ((draw.cascadeShadow.data[13].z * _5508) / _5381);
                                break;
                            } while(false);
                            _5076 = mix(_5228, _5376, _5207);
                            break;
                        }
                    }
                    _5076 = _5228;
                    break;
                } while(false);
                occlusion_1 = occlusion * _5076;
            }
            else
            {
                if (draw.boundShadow.data[_2576].z > 0.0)
                {
                    mat4 _4659 = transpose(mat4(draw.boundShadow.data[slot], draw.boundShadow.data[slot + 1], draw.boundShadow.data[slot + 2], draw.boundShadow.data[slot + 3]));
                    int _2610 = slot + 4;
                    uvec2 _4666 = uvec2(textureSize(garnet_sampler1, 0));
                    vec2 _4673 = vec2(float(_4666.x), float(_4666.y));
                    do
                    {
                        vec2 _4688 = draw.boundShadow.data[_2610].zw * _4673;
                        if (draw.boundShadow.data[_2576].z == 2.0)
                        {
                            vec3 _4743 = garnet_varying0 - vec4(_4659[0].w, _4659[1].w, _4659[2].w, _5711).xyz;
                            do
                            {
                                vec3 _4863 = abs(_4743);
                                float _4864 = _4863.x;
                                float _4865 = _4863.y;
                                if (_4864 >= _4865)
                                {
                                    _4856 = _4864 >= _4863.z;
                                }
                                else
                                {
                                    _4856 = false;
                                }
                                if (_4856)
                                {
                                    bool _4910 = _4743.x >= 0.0;
                                    if (_4910)
                                    {
                                        _4857 = 0;
                                    }
                                    else
                                    {
                                        _4857 = 1;
                                    }
                                    if (_4910)
                                    {
                                        _4858 = _4743.z;
                                    }
                                    else
                                    {
                                        _4858 = -_4743.z;
                                    }
                                    _4859 = vec3(_4858, _4743.y, _4864);
                                }
                                else
                                {
                                    float _4874 = _4863.z;
                                    if (_4865 >= _4874)
                                    {
                                        bool _4893 = _4743.y >= 0.0;
                                        if (_4893)
                                        {
                                            _4857 = 2;
                                        }
                                        else
                                        {
                                            _4857 = 3;
                                        }
                                        if (_4893)
                                        {
                                            _4858 = -_4743.z;
                                        }
                                        else
                                        {
                                            _4858 = _4743.z;
                                        }
                                        _4859 = vec3(-_4743.x, _4858, _4865);
                                    }
                                    else
                                    {
                                        bool _4878 = _4743.z >= 0.0;
                                        if (_4878)
                                        {
                                            _4857 = 4;
                                        }
                                        else
                                        {
                                            _4857 = 5;
                                        }
                                        if (_4878)
                                        {
                                            _4858 = -_4743.x;
                                        }
                                        else
                                        {
                                            _4858 = _4743.x;
                                        }
                                        _4859 = vec3(_4858, _4743.y, _4874);
                                    }
                                }
                                vec4 _4984 = vec4(_5711, _5711, _5711, _4659[3].x);
                                float _4925 = _4984.w;
                                vec4 _5003 = vec4(_5711, _5711, _5711, _4659[3].y);
                                float _4927 = _5003.w;
                                if (_4859.z < _4925)
                                {
                                    _4856 = true;
                                }
                                else
                                {
                                    _4856 = _4859.z > _4927;
                                }
                                if (_4856)
                                {
                                    _4855 = vec3(0.0, 0.0, -1.0);
                                    break;
                                }
                                vec2 _4938 = vec2(1.5, 1.0) / _4688;
                                _4855 = vec3((clamp(((_4859.xy * vec2(0.5, -0.5)) / vec2(_4859.z)) + vec2(0.5), _4938, vec2(1.0) - _4938) + vec2(float(_4857 - 3 * (_4857 / 3)), float(_4857 / 3))) * vec2(0.3333333432674407958984375, 0.5), (_4927 / (_4927 - _4925)) * (1.0 - (_4925 / _4859.z)));
                                break;
                            } while(false);
                            _4676 = _4855;
                            if (_4855.z < 0.0)
                            {
                                _4675 = 1.0;
                                break;
                            }
                        }
                        else
                        {
                            vec4 _4693 = vec4(garnet_varying0, 1.0) * _4659;
                            float _4695 = _4693.w;
                            _4676 = _4693.xyz / vec3(_4695);
                            if (_4695 <= 0.0)
                            {
                                _4677 = true;
                            }
                            else
                            {
                                _4677 = abs(_4676.x) > 1.0;
                            }
                            if (_4677)
                            {
                                _4677 = true;
                            }
                            else
                            {
                                _4677 = abs(_4676.y) > 1.0;
                            }
                            if (_4677)
                            {
                                _4677 = true;
                            }
                            else
                            {
                                _4677 = _4676.z < 0.0;
                            }
                            if (_4677)
                            {
                                _4677 = true;
                            }
                            else
                            {
                                _4677 = _4676.z > 1.0;
                            }
                            if (_4677)
                            {
                                _4675 = 1.0;
                                break;
                            }
                            vec3 _4731 = _4676;
                            vec2 _4735 = (_4731.xy * vec2(0.5, -0.5)) + vec2(0.5);
                            vec3 _5682 = _4731;
                            _5682.x = _4735.x;
                            _5682.y = _4735.y;
                            _4676 = _5682;
                        }
                        if (draw.boundShadow.data[_2576].z == 3.0)
                        {
                            _4678 = 1;
                        }
                        else
                        {
                            _4678 = 0;
                        }
                        int _4755 = -_4678;
                        int _4679 = _4755;
                        float _4680 = 0.0;
                        for (;;)
                        {
                            if (!(_4679 <= _4678))
                            {
                                break;
                            }
                            int _4681 = _4755;
                            for (;;)
                            {
                                if (!(_4681 <= _4678))
                                {
                                    break;
                                }
                                vec2 _4788 = draw.boundShadow.data[_2610].xy + (clamp((_4676.xy * _4688) + vec2(float(_4681), float(_4679)), vec2(0.5), _4688 - vec2(0.5)) / _4673);
                                float _4790 = _4788.y;
                                _4788.y = mix(_4790, 1.0 - _4790, draw.options.z);
                                if ((_4676.z - draw.boundShadow.data[_2576].x) > dot(textureLod(garnet_sampler1, _4788, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    _4683 = 1.0;
                                }
                                else
                                {
                                    _4683 = 0.0;
                                }
                                _4681++;
                                _4680 += _4683;
                                continue;
                            }
                            _4679++;
                            continue;
                        }
                        float _4823 = _4680;
                        if (_4678 == 1)
                        {
                            _4680 = 9.0;
                        }
                        else
                        {
                            _4680 = 1.0;
                        }
                        _4675 = 1.0 - ((draw.boundShadow.data[_2576].y * _4823) / _4680);
                        break;
                    } while(false);
                    occlusion_1 = occlusion * _4675;
                }
                else
                {
                    occlusion_1 = occlusion;
                }
            }
            vec3 radiance = ((draw.environment.data[_2489].xyz * gain_1) * gain_1) * occlusion_1;
            vec3 direction = rgb / vec3(_2471);
            if (draw.physical.x > 0.0)
            {
                do
                {
                    float _5529 = max(dot(normal, direction), 0.0);
                    if (_5529 <= 0.0)
                    {
                        _5524 = vec3(0.0);
                        break;
                    }
                    float _5534 = max(dot(normal, eye), 0.001000000047497451305389404296875);
                    vec3 _5535 = eye + direction;
                    vec3 _5539 = _5535 * inversesqrt(max(dot(_5535, _5535), 9.9999999747524270787835121154785e-07));
                    float _5541 = max(dot(normal, _5539), 0.0);
                    float _5544 = max(roughness, 0.0900000035762786865234375);
                    float _5547 = ((_5544 * _5544) * _5544) * _5544;
                    float _5551 = ((_5541 * _5541) * (_5547 - 1.0)) + 1.0;
                    float _5556 = 1.0 - _5547;
                    vec3 _5570 = mix(vec3(0.039999999105930328369140625), albedo, vec3(metallic));
                    vec3 _5575 = _5570 + ((vec3(1.0) - _5570) * pow(1.0 - clamp(dot(eye, _5539), 0.0, 1.0), 5.0));
                    _5524 = (((((vec3(1.0) - _5575) * albedo) * (1.0 - metallic)) * vec3(0.3183098733425140380859375)) + ((_5575 * (_5547 / ((3.1415927410125732421875 * _5551) * _5551))) * (0.5 / max((_5529 * sqrt(((_5534 * _5534) * _5556) + _5547)) + (_5534 * sqrt(((_5529 * _5529) * _5556) + _5547)), 9.9999997473787516355514526367188e-06)))) * _5529;
                    break;
                } while(false);
                reflected += (radiance * _5524);
            }
            else
            {
                light += (radiance * max(dot(normal, direction), 0.0));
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
        float fog = (draw.environment.data[1].w * length(garnet_varying0 - draw.environment.data[2].xyz)) * exp(clamp((-(garnet_varying0.y - draw.environment.data[3].x)) * draw.environment.data[2].w, -20.0, 20.0));
        vec3 fogOffset = garnet_varying0 - draw.environment.data[2].xyz;
        vec3 _3017 = fogOffset / vec3(max(length(fogOffset), 9.9999999747524270787835121154785e-07));
        vec3 sun;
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
                    int _3032 = 2 * radius;
                    int _3033 = 4 + _3032;
                    if (draw.environment.data[_3033].w != 0.0)
                    {
                        break;
                    }
                    if (length(draw.environment.data[22].xyz) > 0.0)
                    {
                        sun = draw.environment.data[22].xyz;
                    }
                    else
                    {
                        sun = draw.environment.data[_3033].xyz;
                    }
                    float _3071 = draw.environment.data[3].z * draw.environment.data[3].z;
                    sun = draw.environment.data[1].xyz + (((draw.environment.data[5 + _3032].xyz * draw.environment.data[3].y) * (1.0 - _3071)) / vec3(pow(max((1.0 + _3071) - ((2.0 * draw.environment.data[3].z) * dot(_3017, normalize(sun))), 9.9999997473787516355514526367188e-05), 1.5)));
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
        float localFog = (draw.environment.data[20].w * length(garnet_varying0 - draw.environment.data[2].xyz)) * exp(clamp((-(garnet_varying0.y - draw.environment.data[21].x)) * draw.environment.data[21].y, -20.0, 20.0));
        entryPointParam_mesh3dFragment = vec4(mix(mix(rgb, sun, vec3(1.0 - exp((-fog) * fog))), draw.environment.data[20].xyz, vec3(1.0 - exp((-localFog) * localFog))) * alpha, alpha);
        break;
    } while(false);
}

