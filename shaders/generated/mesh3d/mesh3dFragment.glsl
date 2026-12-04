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

float _5854;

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
    vec4 lightmap;
    vec4 lightmapRect;
} draw;

uniform sampler2D garnet_sampler0;
uniform sampler2D garnet_sampler8;
uniform sampler2D garnet_sampler3;
uniform sampler2D garnet_sampler4;
uniform sampler2D garnet_sampler5;
uniform sampler2D garnet_sampler6;
uniform sampler2D garnet_sampler10;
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
    bool _3681 = false;
    do
    {
        if ((dot(draw.clipPlane.xyz, garnet_varying0) + draw.clipPlane.w) < 0.0)
        {
            discard;
        }
        vec2 _5725 = garnet_varying2;
        vec2 _5726 = garnet_varying5;
        vec2 _5727 = garnet_varying6;
        vec2 _5728 = garnet_varying7;
        vec2 _3248;
        do
        {
            if (draw.material.w > 2.5)
            {
                _3248 = _5728;
                break;
            }
            if (draw.material.w > 1.5)
            {
                _3248 = _5727;
                break;
            }
            if (draw.material.w > 0.5)
            {
                _3248 = _5726;
                break;
            }
            _3248 = _5725;
            break;
        } while(false);
        vec3 _3274 = vec3(_3248, 1.0);
        float _3278 = dot(draw.uvU.xyz, _3274);
        float _3282 = dot(draw.uvV.xyz, _3274);
        vec2 _3271;
        if (draw.options.y > 0.0)
        {
            _3271 = vec2(_3278, 1.0 - _3282);
        }
        else
        {
            _3271 = vec2(_3278, _3282);
        }
        vec4 _sampled = texture(garnet_sampler0, _3271);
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
            vec3 _438 = fract(vec3(1.0, 255.0, 65025.0) * clamp(gl_FragCoord.z, 0.0, 0.999999940395355224609375));
            vec2 _444 = _438.xy - (_438.yz * vec2(0.0039215688593685626983642578125));
            vec3 _5784 = _438;
            _5784.x = _444.x;
            _5784.y = _444.y;
            entryPointParam_mesh3dFragment = vec4(_5784, 1.0);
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
            uvec2 _3300 = uvec2(textureSize(garnet_sampler8, 0));
            vec4 _sampled_1 = texelFetch(garnet_sampler8, ivec3(clamp(ivec2(floor(gl_FragCoord.xy)), ivec2(0), ivec2(vec2(float(_3300.x), float(_3300.y))) - ivec2(1)), 0).xy, 0);
            float sceneD = _sampled_1.x;
            if (sceneD < 1.0)
            {
                vec2 _526 = ((gl_FragCoord.xy * draw.sceneDepthParams.xy) * 2.0) - vec2(1.0);
                _526.y = _526.y * draw.sceneDepthParams.w;
                vec4 _540 = vec4(_526, sceneD, 1.0) * spvWorkaroundRowMajor(draw.inverseViewProjection);
                alpha *= smoothstep(0.0, draw.sceneDepthParams.z, length((_540.xyz / vec3(_540.w)) - garnet_varying0));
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
            vec4 _5790 = texel;
            _5790.x = normal.x;
            _5790.y = normal.y;
            _5790.z = normal.z;
            texel = _5790;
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
            float _3326 = abs(draw.mapFlags.x) - 1.0;
            vec2 _5733 = garnet_varying2;
            vec2 _5734 = garnet_varying5;
            vec2 _5735 = garnet_varying6;
            vec2 _5736 = garnet_varying7;
            vec2 _3328;
            do
            {
                if (_3326 > 2.5)
                {
                    _3328 = _5736;
                    break;
                }
                if (_3326 > 1.5)
                {
                    _3328 = _5735;
                    break;
                }
                if (_3326 > 0.5)
                {
                    _3328 = _5734;
                    break;
                }
                _3328 = _5733;
                break;
            } while(false);
            vec2 _3351;
            if (draw.mapFlags.x < 0.0)
            {
                _3351 = vec2(_3328.x, 1.0 - _3328.y);
            }
            else
            {
                _3351 = _3328;
            }
            vec4 _sampled_2 = texture(garnet_sampler3, _3351);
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
            float _3366 = abs(draw.mapFlags.y) - 1.0;
            vec2 _5741 = garnet_varying2;
            vec2 _5742 = garnet_varying5;
            vec2 _5743 = garnet_varying6;
            vec2 _5744 = garnet_varying7;
            vec2 _3368;
            do
            {
                if (_3366 > 2.5)
                {
                    _3368 = _5744;
                    break;
                }
                if (_3366 > 1.5)
                {
                    _3368 = _5743;
                    break;
                }
                if (_3366 > 0.5)
                {
                    _3368 = _5742;
                    break;
                }
                _3368 = _5741;
                break;
            } while(false);
            vec2 _3391;
            if (draw.mapFlags.y < 0.0)
            {
                _3391 = vec2(_3368.x, 1.0 - _3368.y);
            }
            else
            {
                _3391 = _3368;
            }
            vec4 _sampled_3 = texture(garnet_sampler4, _3391);
            vec3 _3405 = dFdx(garnet_varying0);
            vec3 _3411 = dFdy(garnet_varying0);
            vec2 _3414 = dFdx(_3368);
            vec2 _3420 = dFdy(_3368);
            vec3 _3422;
            do
            {
                float _3428 = _3414.x;
                float _3429 = _3420.y;
                float _3431 = _3414.y;
                float _3432 = _3420.x;
                float _3434 = (_3428 * _3429) - (_3431 * _3432);
                if (abs(_3434) < 9.999999717180685365747194737196e-10)
                {
                    _3422 = normal;
                    break;
                }
                float _3487;
                if (_3434 > 0.0)
                {
                    _3487 = 1.0;
                }
                else
                {
                    if (_3434 < 0.0)
                    {
                        _3487 = -1.0;
                    }
                    else
                    {
                        _3487 = 0.0;
                    }
                }
                vec3 _3443 = ((_3405 * _3429) - (_3411 * _3431)) * _3487;
                vec3 _3446 = _3443 - (normal * dot(normal, _3443));
                float _3447 = dot(_3446, _3446);
                if (_3447 < 9.9999999600419720025001879548654e-13)
                {
                    _3422 = normal;
                    break;
                }
                vec3 _3452 = _3446 * inversesqrt(_3447);
                vec3 _3453 = cross(normal, _3452);
                float _3423;
                if (dot(_3453, ((_3411 * _3428) - (_3405 * _3432)) * _3487) < 0.0)
                {
                    _3423 = -1.0;
                }
                else
                {
                    _3423 = 1.0;
                }
                vec3 _3467 = (_sampled_3.xyz * 2.0) - vec3(1.0);
                vec3 _3477 = ((_3452 * (_3467.x * draw.physical.w)) + ((_3453 * _3423) * (_3467.y * draw.physical.w))) + (normal * _3467.z);
                vec3 _3424;
                if (dot(_3477, _3477) > 9.9999999600419720025001879548654e-13)
                {
                    _3424 = normalize(_3477);
                }
                else
                {
                    _3424 = normal;
                }
                _3422 = _3424;
                break;
            } while(false);
            normal = _3422;
        }
        float ambientOcclusion;
        if (draw.mapFlags.z != 0.0)
        {
            float _3502 = abs(draw.mapFlags.z) - 1.0;
            vec2 _5749 = garnet_varying2;
            vec2 _5750 = garnet_varying5;
            vec2 _5751 = garnet_varying6;
            vec2 _5752 = garnet_varying7;
            vec2 _3504;
            do
            {
                if (_3502 > 2.5)
                {
                    _3504 = _5752;
                    break;
                }
                if (_3502 > 1.5)
                {
                    _3504 = _5751;
                    break;
                }
                if (_3502 > 0.5)
                {
                    _3504 = _5750;
                    break;
                }
                _3504 = _5749;
                break;
            } while(false);
            vec2 _3527;
            if (draw.mapFlags.z < 0.0)
            {
                _3527 = vec2(_3504.x, 1.0 - _3504.y);
            }
            else
            {
                _3527 = _3504;
            }
            ambientOcclusion = mix(1.0, texture(garnet_sampler5, _3527).x, draw.emission.w);
        }
        else
        {
            ambientOcclusion = 1.0;
        }
        vec3 mappedEmission;
        if (draw.mapFlags.w != 0.0)
        {
            float _3542 = abs(draw.mapFlags.w) - 1.0;
            vec2 _5757 = garnet_varying2;
            vec2 _5758 = garnet_varying5;
            vec2 _5759 = garnet_varying6;
            vec2 _5760 = garnet_varying7;
            vec2 _3544;
            do
            {
                if (_3542 > 2.5)
                {
                    _3544 = _5760;
                    break;
                }
                if (_3542 > 1.5)
                {
                    _3544 = _5759;
                    break;
                }
                if (_3542 > 0.5)
                {
                    _3544 = _5758;
                    break;
                }
                _3544 = _5757;
                break;
            } while(false);
            vec2 _3567;
            if (draw.mapFlags.w < 0.0)
            {
                _3567 = vec2(_3544.x, 1.0 - _3544.y);
            }
            else
            {
                _3567 = _3544;
            }
            mappedEmission = draw.emission.xyz * texture(garnet_sampler6, _3567).xyz;
        }
        else
        {
            mappedEmission = draw.emission.xyz;
        }
        vec3 albedo = (texel.xyz * draw.tint.xyz) * garnet_varying3.xyz;
        int debugView = int(draw.options.w + 0.5);
        if (debugView != 0)
        {
            vec4 _3580;
            do
            {
                if (debugView == 1)
                {
                    _3580 = vec4(0.819999992847442626953125, 0.89999997615814208984375, 1.0, 1.0);
                    break;
                }
                if (debugView == 2)
                {
                    _3580 = vec4(albedo * alpha, alpha);
                    break;
                }
                if (debugView == 3)
                {
                    _3580 = vec4((normal * 0.5) + vec3(0.5), 1.0);
                    break;
                }
                if (debugView == 4)
                {
                    float _3611 = exp(length(garnet_varying0 - draw.environment.data[2].xyz) * (-0.039999999105930328369140625));
                    _3580 = vec4(_3611, _3611, _3611, 1.0);
                    break;
                }
                if (debugView == 5)
                {
                    _3580 = vec4(0.10999999940395355224609375, 0.04500000178813934326171875, 0.017999999225139617919921875, 0.10999999940395355224609375);
                    break;
                }
                mat4 _3672 = transpose(mat4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                mat4 _3676 = transpose(mat4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                mat4 _3680 = transpose(mat4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                _3681 = false;
                int _3682;
                do
                {
                    int _3693 = int(draw.cascadeShadow.data[13].x);
                    if (_3693 < 2)
                    {
                        _3681 = true;
                        _3682 = -1;
                        break;
                    }
                    int _3683 = 0;
                    mat4 _3684;
                    bool _3685;
                    bool _3686;
                    bool _3687;
                    bool _3688;
                    for (;;)
                    {
                        if (!(_3683 < 3))
                        {
                            break;
                        }
                        if (_3683 >= _3693)
                        {
                            break;
                        }
                        if (_3683 == 0)
                        {
                            _3684 = _3672;
                        }
                        else
                        {
                            if (_3683 == 1)
                            {
                                _3684 = _3676;
                            }
                            else
                            {
                                _3684 = _3680;
                            }
                        }
                        vec4 _3721 = vec4(garnet_varying0, 1.0) * _3684;
                        float _3723 = _3721.w;
                        vec3 _3725 = _3721.xyz / vec3(_3723);
                        if (_3723 > 0.0)
                        {
                            _3685 = abs(_3725.x) <= 1.0;
                        }
                        else
                        {
                            _3685 = false;
                        }
                        if (_3685)
                        {
                            _3686 = abs(_3725.y) <= 1.0;
                        }
                        else
                        {
                            _3686 = false;
                        }
                        if (_3686)
                        {
                            _3687 = _3725.z >= 0.0;
                        }
                        else
                        {
                            _3687 = false;
                        }
                        if (_3687)
                        {
                            _3688 = _3725.z <= 1.0;
                        }
                        else
                        {
                            _3688 = false;
                        }
                        if (_3688)
                        {
                            _3681 = true;
                            _3682 = _3683;
                            break;
                        }
                        _3683++;
                        continue;
                    }
                    if (_3681)
                    {
                        break;
                    }
                    _3681 = true;
                    _3682 = -1;
                    break;
                } while(false);
                vec3 _3581;
                if (_3682 == 0)
                {
                    _3581 = vec3(1.0, 0.25, 0.20000000298023223876953125);
                }
                else
                {
                    if (_3682 == 1)
                    {
                        _3581 = vec3(0.25, 1.0, 0.300000011920928955078125);
                    }
                    else
                    {
                        if (_3682 == 2)
                        {
                            _3581 = vec3(0.300000011920928955078125, 0.449999988079071044921875, 1.0);
                        }
                        else
                        {
                            _3581 = vec3(0.5);
                        }
                    }
                }
                _3580 = vec4(_3581 * ((dot(albedo, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)) * 0.5) + 0.5), 1.0);
                break;
            } while(false);
            entryPointParam_mesh3dFragment = _3580;
            break;
        }
        vec3 toEye = draw.environment.data[2].xyz - garnet_varying0;
        vec3 eye = toEye * inversesqrt(max(dot(toEye, toEye), 9.9999999747524270787835121154785e-07));
        vec3 _3769 = normal * normal;
        vec3 _3766;
        if (normal.x >= 0.0)
        {
            _3766 = draw.diffuseProbe.data[0].xyz;
        }
        else
        {
            _3766 = draw.diffuseProbe.data[1].xyz;
        }
        vec3 _3776 = _3766;
        if (normal.y >= 0.0)
        {
            _3766 = draw.diffuseProbe.data[2].xyz;
        }
        else
        {
            _3766 = draw.diffuseProbe.data[3].xyz;
        }
        vec3 _3784 = _3766;
        if (normal.z >= 0.0)
        {
            _3766 = draw.diffuseProbe.data[4].xyz;
        }
        else
        {
            _3766 = draw.diffuseProbe.data[5].xyz;
        }
        vec3 probe;
        vec3 light;
        if (draw.lightmap.x != 0.0)
        {
            vec2 _5765 = garnet_varying2;
            vec2 _5766 = garnet_varying5;
            vec2 _5767 = garnet_varying6;
            vec2 _5768 = garnet_varying7;
            float _3829 = abs(draw.lightmap.x) - 1.0;
            vec2 _3831;
            do
            {
                if (_3829 > 2.5)
                {
                    _3831 = _5768;
                    break;
                }
                if (_3829 > 1.5)
                {
                    _3831 = _5767;
                    break;
                }
                if (_3829 > 0.5)
                {
                    _3831 = _5766;
                    break;
                }
                _3831 = _5765;
                break;
            } while(false);
            vec2 _3815 = (_3831 * draw.lightmapRect.xy) + draw.lightmapRect.zw;
            vec2 _3854;
            if (draw.lightmap.x < 0.0)
            {
                _3854 = vec2(_3815.x, 1.0 - _3815.y);
            }
            else
            {
                _3854 = _3815;
            }
            probe = vec3(0.0);
            light = texture(garnet_sampler10, _3854).xyz * draw.lightmap.y;
        }
        else
        {
            probe = ((_3776 * _3769.x) + (_3784 * _3769.y)) + (_3766 * _3769.z);
            light = draw.environment.data[0].xyz;
        }
        vec3 reflected_1 = (((light + probe) * albedo) * (1.0 - metallic)) * ambientOcclusion;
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
            vec3 _3866;
            if (dot(eye, eye) > 0.0)
            {
                _3866 = normalize(reflect(-eye, normal));
            }
            else
            {
                _3866 = normal;
            }
            vec3 _3867;
            if (abs(_3866.y) < 0.89999997615814208984375)
            {
                _3867 = vec3(0.0, 1.0, 0.0);
            }
            else
            {
                _3867 = vec3(1.0, 0.0, 0.0);
            }
            vec3 _3888 = normalize(cross(_3867, _3866));
            float _3891 = roughness * roughness;
            float _3963 = acos(clamp(_3866.y, -1.0, 1.0)) * 0.3183098733425140380859375;
            vec3 _3898 = _3888 * _3891;
            vec3 _3901 = normalize(_3866 + _3898);
            float _3977 = acos(clamp(_3901.y, -1.0, 1.0)) * 0.3183098733425140380859375;
            vec3 _3909 = normalize(_3866 - _3898);
            float _3991 = acos(clamp(_3909.y, -1.0, 1.0)) * 0.3183098733425140380859375;
            vec3 _3916 = cross(_3866, _3888) * _3891;
            vec3 _3919 = normalize(_3866 + _3916);
            float _4005 = acos(clamp(_3919.y, -1.0, 1.0)) * 0.3183098733425140380859375;
            vec3 _3928 = normalize(_3866 - _3916);
            float _4019 = acos(clamp(_3928.y, -1.0, 1.0)) * 0.3183098733425140380859375;
            vec3 _3936 = mix(vec3(0.039999999105930328369140625), albedo, vec3(metallic));
            vec3 _3951 = mix(texture(garnet_sampler7, vec2(fract(atan(_3866.z, _3866.x) * 0.15915493667125701904296875), mix(_3963, 1.0 - _3963, draw.environment.data[21].w))).xyz, (((texture(garnet_sampler7, vec2(fract(atan(_3901.z, _3901.x) * 0.15915493667125701904296875), mix(_3977, 1.0 - _3977, draw.environment.data[21].w))).xyz + texture(garnet_sampler7, vec2(fract(atan(_3909.z, _3909.x) * 0.15915493667125701904296875), mix(_3991, 1.0 - _3991, draw.environment.data[21].w))).xyz) + texture(garnet_sampler7, vec2(fract(atan(_3919.z, _3919.x) * 0.15915493667125701904296875), mix(_4005, 1.0 - _4005, draw.environment.data[21].w))).xyz) + texture(garnet_sampler7, vec2(fract(atan(_3928.z, _3928.x) * 0.15915493667125701904296875), mix(_4019, 1.0 - _4019, draw.environment.data[21].w))).xyz) * 0.25, vec3(_3891 * 0.800000011920928955078125)) * (_3936 + ((max(vec3(1.0 - roughness), _3936) - _3936) * pow(1.0 - max(dot(normal, eye), 0.0), 5.0)));
            reflected = reflected_1 + ((_3951 * draw.environment.data[21].z) * ambientOcclusion);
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
            vec3 _1623 = garnet_varying0 - vec4(spvWorkaroundRowMajor(draw.shadowView)[0].w, spvWorkaroundRowMajor(draw.shadowView)[1].w, spvWorkaroundRowMajor(draw.shadowView)[2].w, _5854).xyz;
            uvec2 _4599 = uvec2(textureSize(garnet_sampler1, 0));
            vec3 _4608;
            do
            {
                vec3 _4616 = abs(_1623);
                float _4617 = _4616.x;
                float _4618 = _4616.y;
                bool _4609;
                if (_4617 >= _4618)
                {
                    _4609 = _4617 >= _4616.z;
                }
                else
                {
                    _4609 = false;
                }
                int _4610;
                float _4611;
                vec3 _4612;
                if (_4609)
                {
                    bool _4663 = _1623.x >= 0.0;
                    if (_4663)
                    {
                        _4610 = 0;
                    }
                    else
                    {
                        _4610 = 1;
                    }
                    if (_4663)
                    {
                        _4611 = _1623.z;
                    }
                    else
                    {
                        _4611 = -_1623.z;
                    }
                    _4612 = vec3(_4611, _1623.y, _4617);
                }
                else
                {
                    float _4627 = _4616.z;
                    if (_4618 >= _4627)
                    {
                        bool _4646 = _1623.y >= 0.0;
                        if (_4646)
                        {
                            _4610 = 2;
                        }
                        else
                        {
                            _4610 = 3;
                        }
                        if (_4646)
                        {
                            _4611 = -_1623.z;
                        }
                        else
                        {
                            _4611 = _1623.z;
                        }
                        _4612 = vec3(-_1623.x, _4611, _4618);
                    }
                    else
                    {
                        bool _4631 = _1623.z >= 0.0;
                        if (_4631)
                        {
                            _4610 = 4;
                        }
                        else
                        {
                            _4610 = 5;
                        }
                        if (_4631)
                        {
                            _4611 = -_1623.x;
                        }
                        else
                        {
                            _4611 = _1623.x;
                        }
                        _4612 = vec3(_4611, _1623.y, _4627);
                    }
                }
                vec4 _4737 = vec4(_5854, _5854, _5854, spvWorkaroundRowMajor(draw.shadowView)[3].x);
                float _4678 = _4737.w;
                vec4 _4756 = vec4(_5854, _5854, _5854, spvWorkaroundRowMajor(draw.shadowView)[3].y);
                float _4680 = _4756.w;
                if (_4612.z < _4678)
                {
                    _4609 = true;
                }
                else
                {
                    _4609 = _4612.z > _4680;
                }
                if (_4609)
                {
                    _4608 = vec3(0.0, 0.0, -1.0);
                    break;
                }
                vec2 _4691 = vec2(1.5, 1.0) / vec2(float(_4599.x), float(_4599.y));
                _4608 = vec3((clamp(((_4612.xy * vec2(0.5, -0.5)) / vec2(_4612.z)) + vec2(0.5), _4691, vec2(1.0) - _4691) + vec2(float(_4610 - 3 * (_4610 / 3)), float(_4610 / 3))) * vec2(0.3333333432674407958984375, 0.5), (_4680 / (_4680 - _4678)) * (1.0 - (_4678 / _4612.z)));
                break;
            } while(false);
            vec2 _41;
            if (draw.options.z > 0.0)
            {
                _41 = vec2(_4608.x, 1.0 - _4608.y);
            }
            else
            {
                _41 = _4608.xy;
            }
            if ((_4608.z - draw.shadow.x) > dot(textureLod(garnet_sampler1, _41, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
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
                mat4 _4103 = transpose(mat4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                mat4 _4107 = transpose(mat4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                mat4 _4111 = transpose(mat4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                uvec2 _4118 = uvec2(textureSize(garnet_sampler1, 0));
                vec2 _4125 = vec2(float(_4118.x), float(_4118.y));
                float _4127;
                do
                {
                    int _4141 = int(draw.cascadeShadow.data[13].x);
                    if (_4141 < 2)
                    {
                        _4127 = 1.0;
                        break;
                    }
                    int _4128 = 0;
                    int _4129;
                    mat4 _4130;
                    bool _4131;
                    float _4132;
                    bool _4133;
                    bool _4134;
                    bool _4135;
                    for (;;)
                    {
                        if (!(_4128 < 3))
                        {
                            _4129 = -1;
                            _4132 = 0.0;
                            break;
                        }
                        if (_4128 >= _4141)
                        {
                            _4129 = -1;
                            _4132 = 0.0;
                            break;
                        }
                        if (_4128 == 0)
                        {
                            _4130 = _4103;
                        }
                        else
                        {
                            if (_4128 == 1)
                            {
                                _4130 = _4107;
                            }
                            else
                            {
                                _4130 = _4111;
                            }
                        }
                        vec4 _4169 = vec4(garnet_varying0, 1.0) * _4130;
                        float _4171 = _4169.w;
                        vec3 _4173 = _4169.xyz / vec3(_4171);
                        if (_4171 > 0.0)
                        {
                            _4131 = abs(_4173.x) <= 1.0;
                        }
                        else
                        {
                            _4131 = false;
                        }
                        if (_4131)
                        {
                            _4133 = abs(_4173.y) <= 1.0;
                        }
                        else
                        {
                            _4133 = false;
                        }
                        if (_4133)
                        {
                            _4134 = _4173.z >= 0.0;
                        }
                        else
                        {
                            _4134 = false;
                        }
                        if (_4134)
                        {
                            _4135 = _4173.z <= 1.0;
                        }
                        else
                        {
                            _4135 = false;
                        }
                        if (_4135)
                        {
                            _4129 = _4128;
                            _4132 = max(abs(_4173.x), abs(_4173.y));
                            break;
                        }
                        _4128++;
                        continue;
                    }
                    if (_4129 < 0)
                    {
                        _4127 = 1.0;
                        break;
                    }
                    float _4221 = draw.cascadeShadow.data[14].z / float(_4141);
                    bool _4223 = draw.cascadeShadow.data[13].w > 0.5;
                    if (_4129 == 0)
                    {
                        _4130 = _4103;
                    }
                    else
                    {
                        if (_4129 == 1)
                        {
                            _4130 = _4107;
                        }
                        else
                        {
                            _4130 = _4111;
                        }
                    }
                    vec4 _4241 = vec4(draw.cascadeShadow.data[14].x + (float(_4129) * _4221), draw.cascadeShadow.data[14].y, _4221, draw.cascadeShadow.data[14].w);
                    float _4279;
                    do
                    {
                        vec4 _4292 = vec4(garnet_varying0, 1.0) * _4130;
                        float _4294 = _4292.w;
                        vec3 _4280 = _4292.xyz / vec3(_4294);
                        bool _4281;
                        if (_4294 <= 0.0)
                        {
                            _4281 = true;
                        }
                        else
                        {
                            _4281 = abs(_4280.x) > 1.0;
                        }
                        if (_4281)
                        {
                            _4281 = true;
                        }
                        else
                        {
                            _4281 = abs(_4280.y) > 1.0;
                        }
                        if (_4281)
                        {
                            _4281 = true;
                        }
                        else
                        {
                            _4281 = _4280.z < 0.0;
                        }
                        if (_4281)
                        {
                            _4281 = true;
                        }
                        else
                        {
                            _4281 = _4280.z > 1.0;
                        }
                        if (_4281)
                        {
                            _4279 = 1.0;
                            break;
                        }
                        vec3 _4330 = _4280;
                        vec2 _4334 = (_4330.xy * vec2(0.5, -0.5)) + vec2(0.5);
                        vec3 _5797 = _4330;
                        _5797.x = _4334.x;
                        _5797.y = _4334.y;
                        _4280 = _5797;
                        vec2 _4340 = _4241.zw * _4125;
                        int _4282;
                        if (_4223)
                        {
                            _4282 = 1;
                        }
                        else
                        {
                            _4282 = 0;
                        }
                        int _4345 = -_4282;
                        int _4283 = _4345;
                        float _4284 = 0.0;
                        float _4287;
                        for (;;)
                        {
                            if (!(_4283 <= _4282))
                            {
                                break;
                            }
                            int _4285 = _4345;
                            for (;;)
                            {
                                if (!(_4285 <= _4282))
                                {
                                    break;
                                }
                                vec2 _4378 = _4241.xy + (clamp((_4280.xy * _4340) + vec2(float(_4285), float(_4283)), vec2(0.5), _4340 - vec2(0.5)) / _4125);
                                float _4380 = _4378.y;
                                _4378.y = mix(_4380, 1.0 - _4380, draw.options.z);
                                if ((_4280.z - draw.cascadeShadow.data[13].y) > dot(textureLod(garnet_sampler1, _4378, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    _4287 = 1.0;
                                }
                                else
                                {
                                    _4287 = 0.0;
                                }
                                _4285++;
                                _4284 += _4287;
                                continue;
                            }
                            _4283++;
                            continue;
                        }
                        float _4411 = _4284;
                        if (_4282 == 1)
                        {
                            _4284 = 9.0;
                        }
                        else
                        {
                            _4284 = 1.0;
                        }
                        _4279 = 1.0 - ((draw.cascadeShadow.data[13].z * _4411) / _4284);
                        break;
                    } while(false);
                    if (draw.cascadeShadow.data[12].w > 0.0)
                    {
                        _4131 = (_4129 + 1) < _4141;
                    }
                    else
                    {
                        _4131 = false;
                    }
                    if (_4131)
                    {
                        float _4258 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _4132);
                        if (_4258 > 0.0)
                        {
                            int _4262 = _4129 + 1;
                            mat4 _4136;
                            if (_4262 == 1)
                            {
                                _4136 = _4107;
                            }
                            else
                            {
                                _4136 = _4111;
                            }
                            vec4 _4270 = vec4(draw.cascadeShadow.data[14].x + (float(_4262) * _4221), draw.cascadeShadow.data[14].y, _4221, draw.cascadeShadow.data[14].w);
                            float _4427;
                            do
                            {
                                vec4 _4440 = vec4(garnet_varying0, 1.0) * _4136;
                                float _4442 = _4440.w;
                                vec3 _4428 = _4440.xyz / vec3(_4442);
                                bool _4429;
                                if (_4442 <= 0.0)
                                {
                                    _4429 = true;
                                }
                                else
                                {
                                    _4429 = abs(_4428.x) > 1.0;
                                }
                                if (_4429)
                                {
                                    _4429 = true;
                                }
                                else
                                {
                                    _4429 = abs(_4428.y) > 1.0;
                                }
                                if (_4429)
                                {
                                    _4429 = true;
                                }
                                else
                                {
                                    _4429 = _4428.z < 0.0;
                                }
                                if (_4429)
                                {
                                    _4429 = true;
                                }
                                else
                                {
                                    _4429 = _4428.z > 1.0;
                                }
                                if (_4429)
                                {
                                    _4427 = 1.0;
                                    break;
                                }
                                vec3 _4478 = _4428;
                                vec2 _4482 = (_4478.xy * vec2(0.5, -0.5)) + vec2(0.5);
                                vec3 _5803 = _4478;
                                _5803.x = _4482.x;
                                _5803.y = _4482.y;
                                _4428 = _5803;
                                vec2 _4488 = _4270.zw * _4125;
                                int _4430;
                                if (_4223)
                                {
                                    _4430 = 1;
                                }
                                else
                                {
                                    _4430 = 0;
                                }
                                int _4493 = -_4430;
                                int _4431 = _4493;
                                float _4432 = 0.0;
                                float _4435;
                                for (;;)
                                {
                                    if (!(_4431 <= _4430))
                                    {
                                        break;
                                    }
                                    int _4433 = _4493;
                                    for (;;)
                                    {
                                        if (!(_4433 <= _4430))
                                        {
                                            break;
                                        }
                                        vec2 _4526 = _4270.xy + (clamp((_4428.xy * _4488) + vec2(float(_4433), float(_4431)), vec2(0.5), _4488 - vec2(0.5)) / _4125);
                                        float _4528 = _4526.y;
                                        _4526.y = mix(_4528, 1.0 - _4528, draw.options.z);
                                        if ((_4428.z - draw.cascadeShadow.data[13].y) > dot(textureLod(garnet_sampler1, _4526, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                        {
                                            _4435 = 1.0;
                                        }
                                        else
                                        {
                                            _4435 = 0.0;
                                        }
                                        _4433++;
                                        _4432 += _4435;
                                        continue;
                                    }
                                    _4431++;
                                    continue;
                                }
                                float _4559 = _4432;
                                if (_4430 == 1)
                                {
                                    _4432 = 9.0;
                                }
                                else
                                {
                                    _4432 = 1.0;
                                }
                                _4427 = 1.0 - ((draw.cascadeShadow.data[13].z * _4559) / _4432);
                                break;
                            } while(false);
                            _4127 = mix(_4279, _4427, _4258);
                            break;
                        }
                    }
                    _4127 = _4279;
                    break;
                } while(false);
                blocked = _4127;
            }
            else
            {
                if (directionalShadow)
                {
                    vec4 _2362 = vec4(garnet_varying0, 1.0) * spvWorkaroundRowMajor(draw.shadowView);
                    float _2364 = _2362.w;
                    vec3 q = _2362.xyz / vec3(_2364);
                    if (_2364 > 0.0)
                    {
                        _36 = all(lessThanEqual(abs(q.xy), vec2(1.0)));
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
                        vec2 _4028 = (q.xy * vec2(0.5, -0.5)) + vec2(0.5);
                        vec2 _4023;
                        if (draw.options.z > 0.0)
                        {
                            _4023 = vec2(_4028.x, 1.0 - _4028.y);
                        }
                        else
                        {
                            _4023 = _4028;
                        }
                        uvec2 _4047 = uvec2(textureSize(garnet_sampler1, 0));
                        vec2 _2427 = vec2(1.0) / vec2(float(_4047.x), float(_4047.y));
                        if (draw.shadow.w == 3.0)
                        {
                            radius = 1;
                        }
                        else
                        {
                            radius = 0;
                        }
                        int _2437 = -radius;
                        int y = _2437;
                        blocked = 0.0;
                        for (;;)
                        {
                            if (!(y <= radius))
                            {
                                break;
                            }
                            int x = _2437;
                            for (;;)
                            {
                                if (!(x <= radius))
                                {
                                    break;
                                }
                                if ((q.z - draw.shadow.x) > dot(textureLod(garnet_sampler1, _4023 + (vec2(float(x), float(y)) * _2427), 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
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
        vec3 rgb;
        float gain;
        bool caster;
        bool _47;
        float occlusion;
        float occlusion_1;
        float _4760;
        float _4810;
        vec3 _4811;
        bool _4812;
        int _4813;
        float _4818;
        vec3 _4990;
        bool _4991;
        int _4992;
        float _4993;
        vec3 _4994;
        float _5211;
        int _5213;
        mat4 _5214;
        bool _5215;
        float _5216;
        bool _5217;
        bool _5218;
        bool _5219;
        mat4 _5220;
        float _5363;
        bool _5365;
        int _5366;
        float _5371;
        float _5511;
        bool _5513;
        int _5514;
        float _5519;
        vec3 _5659;
        for (;;)
        {
            if (!(radius < int(draw.environment.data[0].w)))
            {
                break;
            }
            int _2520 = 2 * radius;
            int _2521 = 4 + _2520;
            bool _2525 = draw.environment.data[_2521].w > 0.0;
            if (_2525)
            {
                rgb = draw.environment.data[_2521].xyz - garnet_varying0;
            }
            else
            {
                rgb = draw.environment.data[_2521].xyz;
            }
            float _2536 = max(length(rgb), 9.9999999747524270787835121154785e-07);
            if (_2525)
            {
                gain = max(1.0 - (_2536 / draw.environment.data[_2521].w), 0.0);
            }
            else
            {
                gain = 1.0;
            }
            int _2554 = 5 + _2520;
            if (dot(draw.spotCones.data[radius].xyz, draw.spotCones.data[radius].xyz) > 0.0)
            {
                _4760 = smoothstep(draw.spotCones.data[radius].w, draw.environment.data[_2554].w, dot(-(rgb / vec3(_2536)), draw.spotCones.data[radius].xyz));
            }
            else
            {
                _4760 = 1.0;
            }
            float gain_1 = gain * _4760;
            if (directionalShadow)
            {
                _36 = draw.environment.data[_2521].w == 0.0;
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
                    caster = _2525;
                }
                else
                {
                    caster = false;
                }
                if (caster)
                {
                    _47 = length(draw.environment.data[_2521].xyz - vec4(spvWorkaroundRowMajor(draw.shadowView)[0].w, spvWorkaroundRowMajor(draw.shadowView)[1].w, spvWorkaroundRowMajor(draw.shadowView)[2].w, _5854).xyz) < 9.9999997473787516355514526367188e-05;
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
            int _2641 = slot + 5;
            if (draw.boundShadow.data[_2641].z == 4.0)
            {
                _47 = true;
            }
            else
            {
                _47 = draw.boundShadow.data[_2641].z == 5.0;
            }
            if (_47)
            {
                mat4 _5187 = transpose(mat4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                mat4 _5191 = transpose(mat4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                mat4 _5195 = transpose(mat4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                uvec2 _5202 = uvec2(textureSize(garnet_sampler1, 0));
                vec2 _5209 = vec2(float(_5202.x), float(_5202.y));
                do
                {
                    int _5225 = int(draw.cascadeShadow.data[13].x);
                    if (_5225 < 2)
                    {
                        _5211 = 1.0;
                        break;
                    }
                    int _5212 = 0;
                    for (;;)
                    {
                        if (!(_5212 < 3))
                        {
                            _5213 = -1;
                            _5216 = 0.0;
                            break;
                        }
                        if (_5212 >= _5225)
                        {
                            _5213 = -1;
                            _5216 = 0.0;
                            break;
                        }
                        if (_5212 == 0)
                        {
                            _5214 = _5187;
                        }
                        else
                        {
                            if (_5212 == 1)
                            {
                                _5214 = _5191;
                            }
                            else
                            {
                                _5214 = _5195;
                            }
                        }
                        vec4 _5253 = vec4(garnet_varying0, 1.0) * _5214;
                        float _5255 = _5253.w;
                        vec3 _5257 = _5253.xyz / vec3(_5255);
                        if (_5255 > 0.0)
                        {
                            _5215 = abs(_5257.x) <= 1.0;
                        }
                        else
                        {
                            _5215 = false;
                        }
                        if (_5215)
                        {
                            _5217 = abs(_5257.y) <= 1.0;
                        }
                        else
                        {
                            _5217 = false;
                        }
                        if (_5217)
                        {
                            _5218 = _5257.z >= 0.0;
                        }
                        else
                        {
                            _5218 = false;
                        }
                        if (_5218)
                        {
                            _5219 = _5257.z <= 1.0;
                        }
                        else
                        {
                            _5219 = false;
                        }
                        if (_5219)
                        {
                            _5213 = _5212;
                            _5216 = max(abs(_5257.x), abs(_5257.y));
                            break;
                        }
                        _5212++;
                        continue;
                    }
                    if (_5213 < 0)
                    {
                        _5211 = 1.0;
                        break;
                    }
                    float _5305 = draw.cascadeShadow.data[14].z / float(_5225);
                    bool _5307 = draw.cascadeShadow.data[13].w > 0.5;
                    if (_5213 == 0)
                    {
                        _5214 = _5187;
                    }
                    else
                    {
                        if (_5213 == 1)
                        {
                            _5214 = _5191;
                        }
                        else
                        {
                            _5214 = _5195;
                        }
                    }
                    vec4 _5325 = vec4(draw.cascadeShadow.data[14].x + (float(_5213) * _5305), draw.cascadeShadow.data[14].y, _5305, draw.cascadeShadow.data[14].w);
                    do
                    {
                        vec4 _5376 = vec4(garnet_varying0, 1.0) * _5214;
                        float _5378 = _5376.w;
                        vec3 _5364 = _5376.xyz / vec3(_5378);
                        if (_5378 <= 0.0)
                        {
                            _5365 = true;
                        }
                        else
                        {
                            _5365 = abs(_5364.x) > 1.0;
                        }
                        if (_5365)
                        {
                            _5365 = true;
                        }
                        else
                        {
                            _5365 = abs(_5364.y) > 1.0;
                        }
                        if (_5365)
                        {
                            _5365 = true;
                        }
                        else
                        {
                            _5365 = _5364.z < 0.0;
                        }
                        if (_5365)
                        {
                            _5365 = true;
                        }
                        else
                        {
                            _5365 = _5364.z > 1.0;
                        }
                        if (_5365)
                        {
                            _5363 = 1.0;
                            break;
                        }
                        vec3 _5414 = _5364;
                        vec2 _5418 = (_5414.xy * vec2(0.5, -0.5)) + vec2(0.5);
                        vec3 _5843 = _5414;
                        _5843.x = _5418.x;
                        _5843.y = _5418.y;
                        _5364 = _5843;
                        vec2 _5424 = _5325.zw * _5209;
                        if (_5307)
                        {
                            _5366 = 1;
                        }
                        else
                        {
                            _5366 = 0;
                        }
                        int _5429 = -_5366;
                        int _5367 = _5429;
                        float _5368 = 0.0;
                        for (;;)
                        {
                            if (!(_5367 <= _5366))
                            {
                                break;
                            }
                            int _5369 = _5429;
                            for (;;)
                            {
                                if (!(_5369 <= _5366))
                                {
                                    break;
                                }
                                vec2 _5462 = _5325.xy + (clamp((_5364.xy * _5424) + vec2(float(_5369), float(_5367)), vec2(0.5), _5424 - vec2(0.5)) / _5209);
                                float _5464 = _5462.y;
                                _5462.y = mix(_5464, 1.0 - _5464, draw.options.z);
                                if ((_5364.z - draw.cascadeShadow.data[13].y) > dot(textureLod(garnet_sampler1, _5462, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    _5371 = 1.0;
                                }
                                else
                                {
                                    _5371 = 0.0;
                                }
                                _5369++;
                                _5368 += _5371;
                                continue;
                            }
                            _5367++;
                            continue;
                        }
                        float _5495 = _5368;
                        if (_5366 == 1)
                        {
                            _5368 = 9.0;
                        }
                        else
                        {
                            _5368 = 1.0;
                        }
                        _5363 = 1.0 - ((draw.cascadeShadow.data[13].z * _5495) / _5368);
                        break;
                    } while(false);
                    if (draw.cascadeShadow.data[12].w > 0.0)
                    {
                        _5215 = (_5213 + 1) < _5225;
                    }
                    else
                    {
                        _5215 = false;
                    }
                    if (_5215)
                    {
                        float _5342 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _5216);
                        if (_5342 > 0.0)
                        {
                            int _5346 = _5213 + 1;
                            if (_5346 == 1)
                            {
                                _5220 = _5191;
                            }
                            else
                            {
                                _5220 = _5195;
                            }
                            vec4 _5354 = vec4(draw.cascadeShadow.data[14].x + (float(_5346) * _5305), draw.cascadeShadow.data[14].y, _5305, draw.cascadeShadow.data[14].w);
                            do
                            {
                                vec4 _5524 = vec4(garnet_varying0, 1.0) * _5220;
                                float _5526 = _5524.w;
                                vec3 _5512 = _5524.xyz / vec3(_5526);
                                if (_5526 <= 0.0)
                                {
                                    _5513 = true;
                                }
                                else
                                {
                                    _5513 = abs(_5512.x) > 1.0;
                                }
                                if (_5513)
                                {
                                    _5513 = true;
                                }
                                else
                                {
                                    _5513 = abs(_5512.y) > 1.0;
                                }
                                if (_5513)
                                {
                                    _5513 = true;
                                }
                                else
                                {
                                    _5513 = _5512.z < 0.0;
                                }
                                if (_5513)
                                {
                                    _5513 = true;
                                }
                                else
                                {
                                    _5513 = _5512.z > 1.0;
                                }
                                if (_5513)
                                {
                                    _5511 = 1.0;
                                    break;
                                }
                                vec3 _5562 = _5512;
                                vec2 _5566 = (_5562.xy * vec2(0.5, -0.5)) + vec2(0.5);
                                vec3 _5849 = _5562;
                                _5849.x = _5566.x;
                                _5849.y = _5566.y;
                                _5512 = _5849;
                                vec2 _5572 = _5354.zw * _5209;
                                if (_5307)
                                {
                                    _5514 = 1;
                                }
                                else
                                {
                                    _5514 = 0;
                                }
                                int _5577 = -_5514;
                                int _5515 = _5577;
                                float _5516 = 0.0;
                                for (;;)
                                {
                                    if (!(_5515 <= _5514))
                                    {
                                        break;
                                    }
                                    int _5517 = _5577;
                                    for (;;)
                                    {
                                        if (!(_5517 <= _5514))
                                        {
                                            break;
                                        }
                                        vec2 _5610 = _5354.xy + (clamp((_5512.xy * _5572) + vec2(float(_5517), float(_5515)), vec2(0.5), _5572 - vec2(0.5)) / _5209);
                                        float _5612 = _5610.y;
                                        _5610.y = mix(_5612, 1.0 - _5612, draw.options.z);
                                        if ((_5512.z - draw.cascadeShadow.data[13].y) > dot(textureLod(garnet_sampler1, _5610, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                        {
                                            _5519 = 1.0;
                                        }
                                        else
                                        {
                                            _5519 = 0.0;
                                        }
                                        _5517++;
                                        _5516 += _5519;
                                        continue;
                                    }
                                    _5515++;
                                    continue;
                                }
                                float _5643 = _5516;
                                if (_5514 == 1)
                                {
                                    _5516 = 9.0;
                                }
                                else
                                {
                                    _5516 = 1.0;
                                }
                                _5511 = 1.0 - ((draw.cascadeShadow.data[13].z * _5643) / _5516);
                                break;
                            } while(false);
                            _5211 = mix(_5363, _5511, _5342);
                            break;
                        }
                    }
                    _5211 = _5363;
                    break;
                } while(false);
                occlusion_1 = occlusion * _5211;
            }
            else
            {
                if (draw.boundShadow.data[_2641].z > 0.0)
                {
                    mat4 _4794 = transpose(mat4(draw.boundShadow.data[slot], draw.boundShadow.data[slot + 1], draw.boundShadow.data[slot + 2], draw.boundShadow.data[slot + 3]));
                    int _2675 = slot + 4;
                    uvec2 _4801 = uvec2(textureSize(garnet_sampler1, 0));
                    vec2 _4808 = vec2(float(_4801.x), float(_4801.y));
                    do
                    {
                        vec2 _4823 = draw.boundShadow.data[_2675].zw * _4808;
                        if (draw.boundShadow.data[_2641].z == 2.0)
                        {
                            vec3 _4878 = garnet_varying0 - vec4(_4794[0].w, _4794[1].w, _4794[2].w, _5854).xyz;
                            do
                            {
                                vec3 _4998 = abs(_4878);
                                float _4999 = _4998.x;
                                float _5000 = _4998.y;
                                if (_4999 >= _5000)
                                {
                                    _4991 = _4999 >= _4998.z;
                                }
                                else
                                {
                                    _4991 = false;
                                }
                                if (_4991)
                                {
                                    bool _5045 = _4878.x >= 0.0;
                                    if (_5045)
                                    {
                                        _4992 = 0;
                                    }
                                    else
                                    {
                                        _4992 = 1;
                                    }
                                    if (_5045)
                                    {
                                        _4993 = _4878.z;
                                    }
                                    else
                                    {
                                        _4993 = -_4878.z;
                                    }
                                    _4994 = vec3(_4993, _4878.y, _4999);
                                }
                                else
                                {
                                    float _5009 = _4998.z;
                                    if (_5000 >= _5009)
                                    {
                                        bool _5028 = _4878.y >= 0.0;
                                        if (_5028)
                                        {
                                            _4992 = 2;
                                        }
                                        else
                                        {
                                            _4992 = 3;
                                        }
                                        if (_5028)
                                        {
                                            _4993 = -_4878.z;
                                        }
                                        else
                                        {
                                            _4993 = _4878.z;
                                        }
                                        _4994 = vec3(-_4878.x, _4993, _5000);
                                    }
                                    else
                                    {
                                        bool _5013 = _4878.z >= 0.0;
                                        if (_5013)
                                        {
                                            _4992 = 4;
                                        }
                                        else
                                        {
                                            _4992 = 5;
                                        }
                                        if (_5013)
                                        {
                                            _4993 = -_4878.x;
                                        }
                                        else
                                        {
                                            _4993 = _4878.x;
                                        }
                                        _4994 = vec3(_4993, _4878.y, _5009);
                                    }
                                }
                                vec4 _5119 = vec4(_5854, _5854, _5854, _4794[3].x);
                                float _5060 = _5119.w;
                                vec4 _5138 = vec4(_5854, _5854, _5854, _4794[3].y);
                                float _5062 = _5138.w;
                                if (_4994.z < _5060)
                                {
                                    _4991 = true;
                                }
                                else
                                {
                                    _4991 = _4994.z > _5062;
                                }
                                if (_4991)
                                {
                                    _4990 = vec3(0.0, 0.0, -1.0);
                                    break;
                                }
                                vec2 _5073 = vec2(1.5, 1.0) / _4823;
                                _4990 = vec3((clamp(((_4994.xy * vec2(0.5, -0.5)) / vec2(_4994.z)) + vec2(0.5), _5073, vec2(1.0) - _5073) + vec2(float(_4992 - 3 * (_4992 / 3)), float(_4992 / 3))) * vec2(0.3333333432674407958984375, 0.5), (_5062 / (_5062 - _5060)) * (1.0 - (_5060 / _4994.z)));
                                break;
                            } while(false);
                            _4811 = _4990;
                            if (_4990.z < 0.0)
                            {
                                _4810 = 1.0;
                                break;
                            }
                        }
                        else
                        {
                            vec4 _4828 = vec4(garnet_varying0, 1.0) * _4794;
                            float _4830 = _4828.w;
                            _4811 = _4828.xyz / vec3(_4830);
                            if (_4830 <= 0.0)
                            {
                                _4812 = true;
                            }
                            else
                            {
                                _4812 = abs(_4811.x) > 1.0;
                            }
                            if (_4812)
                            {
                                _4812 = true;
                            }
                            else
                            {
                                _4812 = abs(_4811.y) > 1.0;
                            }
                            if (_4812)
                            {
                                _4812 = true;
                            }
                            else
                            {
                                _4812 = _4811.z < 0.0;
                            }
                            if (_4812)
                            {
                                _4812 = true;
                            }
                            else
                            {
                                _4812 = _4811.z > 1.0;
                            }
                            if (_4812)
                            {
                                _4810 = 1.0;
                                break;
                            }
                            vec3 _4866 = _4811;
                            vec2 _4870 = (_4866.xy * vec2(0.5, -0.5)) + vec2(0.5);
                            vec3 _5825 = _4866;
                            _5825.x = _4870.x;
                            _5825.y = _4870.y;
                            _4811 = _5825;
                        }
                        if (draw.boundShadow.data[_2641].z == 3.0)
                        {
                            _4813 = 1;
                        }
                        else
                        {
                            _4813 = 0;
                        }
                        int _4890 = -_4813;
                        int _4814 = _4890;
                        float _4815 = 0.0;
                        for (;;)
                        {
                            if (!(_4814 <= _4813))
                            {
                                break;
                            }
                            int _4816 = _4890;
                            for (;;)
                            {
                                if (!(_4816 <= _4813))
                                {
                                    break;
                                }
                                vec2 _4923 = draw.boundShadow.data[_2675].xy + (clamp((_4811.xy * _4823) + vec2(float(_4816), float(_4814)), vec2(0.5), _4823 - vec2(0.5)) / _4808);
                                float _4925 = _4923.y;
                                _4923.y = mix(_4925, 1.0 - _4925, draw.options.z);
                                if ((_4811.z - draw.boundShadow.data[_2641].x) > dot(textureLod(garnet_sampler1, _4923, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    _4818 = 1.0;
                                }
                                else
                                {
                                    _4818 = 0.0;
                                }
                                _4816++;
                                _4815 += _4818;
                                continue;
                            }
                            _4814++;
                            continue;
                        }
                        float _4958 = _4815;
                        if (_4813 == 1)
                        {
                            _4815 = 9.0;
                        }
                        else
                        {
                            _4815 = 1.0;
                        }
                        _4810 = 1.0 - ((draw.boundShadow.data[_2641].y * _4958) / _4815);
                        break;
                    } while(false);
                    occlusion_1 = occlusion * _4810;
                }
                else
                {
                    occlusion_1 = occlusion;
                }
            }
            vec3 radiance = ((draw.environment.data[_2554].xyz * gain_1) * gain_1) * occlusion_1;
            vec3 direction = rgb / vec3(_2536);
            if (draw.physical.x > 0.0)
            {
                do
                {
                    float _5664 = max(dot(normal, direction), 0.0);
                    if (_5664 <= 0.0)
                    {
                        _5659 = vec3(0.0);
                        break;
                    }
                    float _5669 = max(dot(normal, eye), 0.001000000047497451305389404296875);
                    vec3 _5670 = eye + direction;
                    vec3 _5674 = _5670 * inversesqrt(max(dot(_5670, _5670), 9.9999999747524270787835121154785e-07));
                    float _5676 = max(dot(normal, _5674), 0.0);
                    float _5679 = max(roughness, 0.0900000035762786865234375);
                    float _5682 = ((_5679 * _5679) * _5679) * _5679;
                    float _5686 = ((_5676 * _5676) * (_5682 - 1.0)) + 1.0;
                    float _5691 = 1.0 - _5682;
                    vec3 _5705 = mix(vec3(0.039999999105930328369140625), albedo, vec3(metallic));
                    vec3 _5710 = _5705 + ((vec3(1.0) - _5705) * pow(1.0 - clamp(dot(eye, _5674), 0.0, 1.0), 5.0));
                    _5659 = (((((vec3(1.0) - _5710) * albedo) * (1.0 - metallic)) * vec3(0.3183098733425140380859375)) + ((_5710 * (_5682 / ((3.1415927410125732421875 * _5686) * _5686))) * (0.5 / max((_5664 * sqrt(((_5669 * _5669) * _5691) + _5682)) + (_5669 * sqrt(((_5664 * _5664) * _5691) + _5682)), 9.9999997473787516355514526367188e-06)))) * _5664;
                    break;
                } while(false);
                reflected += (radiance * _5659);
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
        vec3 _3082 = fogOffset / vec3(max(length(fogOffset), 9.9999999747524270787835121154785e-07));
        vec3 sun;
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
                    int _3097 = 2 * radius;
                    int _3098 = 4 + _3097;
                    if (draw.environment.data[_3098].w != 0.0)
                    {
                        break;
                    }
                    if (length(draw.environment.data[22].xyz) > 0.0)
                    {
                        sun = draw.environment.data[22].xyz;
                    }
                    else
                    {
                        sun = draw.environment.data[_3098].xyz;
                    }
                    float _3136 = draw.environment.data[3].z * draw.environment.data[3].z;
                    sun = draw.environment.data[1].xyz + (((draw.environment.data[5 + _3097].xyz * draw.environment.data[3].y) * (1.0 - _3136)) / vec3(pow(max((1.0 + _3136) - ((2.0 * draw.environment.data[3].z) * dot(_3082, normalize(sun))), 9.9999997473787516355514526367188e-05), 1.5)));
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
        float localFog = (draw.environment.data[20].w * length(garnet_varying0 - draw.environment.data[2].xyz)) * exp(clamp((-(garnet_varying0.y - draw.environment.data[21].x)) * draw.environment.data[21].y, -20.0, 20.0));
        entryPointParam_mesh3dFragment = vec4(mix(mix(rgb, sun, vec3(1.0 - exp((-fog) * fog))), draw.environment.data[20].xyz, vec3(1.0 - exp((-localFog) * localFog))) * alpha, alpha);
        break;
    } while(false);
}

