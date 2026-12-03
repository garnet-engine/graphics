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

float _5690;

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
    vec4 uvSets;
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
    bool _3595 = false;
    do
    {
        if ((dot(draw.clipPlane.xyz, garnet_varying0) + draw.clipPlane.w) < 0.0)
        {
            discard;
        }
        vec2 _5569 = garnet_varying2;
        vec2 _5570 = garnet_varying5;
        vec2 _5571 = garnet_varying6;
        vec2 _5572 = garnet_varying7;
        vec2 _3178;
        do
        {
            if (draw.material.w > 2.5)
            {
                _3178 = _5572;
                break;
            }
            if (draw.material.w > 1.5)
            {
                _3178 = _5571;
                break;
            }
            if (draw.material.w > 0.5)
            {
                _3178 = _5570;
                break;
            }
            _3178 = _5569;
            break;
        } while(false);
        vec3 _3204 = vec3(_3178, 1.0);
        float _3208 = dot(draw.uvU.xyz, _3204);
        float _3212 = dot(draw.uvV.xyz, _3204);
        vec2 _3201;
        if (draw.options.y > 0.0)
        {
            _3201 = vec2(_3208, 1.0 - _3212);
        }
        else
        {
            _3201 = vec2(_3208, _3212);
        }
        vec4 _sampled = texture(garnet_sampler0, _3201);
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
            vec3 _5620 = _433;
            _5620.x = _439.x;
            _5620.y = _439.y;
            entryPointParam_mesh3dFragment = vec4(_5620, 1.0);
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
            uvec2 _3230 = uvec2(textureSize(garnet_sampler8, 0));
            vec4 _sampled_1 = texelFetch(garnet_sampler8, ivec3(clamp(ivec2(floor(gl_FragCoord.xy)), ivec2(0), ivec2(vec2(float(_3230.x), float(_3230.y))) - ivec2(1)), 0).xy, 0);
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
            vec4 _5626 = texel;
            _5626.x = normal.x;
            _5626.y = normal.y;
            _5626.z = normal.z;
            texel = _5626;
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
            vec2 _5577 = garnet_varying2;
            vec2 _5578 = garnet_varying5;
            vec2 _5579 = garnet_varying6;
            vec2 _5580 = garnet_varying7;
            vec2 _3254;
            do
            {
                if (draw.uvSets.x > 2.5)
                {
                    _3254 = _5580;
                    break;
                }
                if (draw.uvSets.x > 1.5)
                {
                    _3254 = _5579;
                    break;
                }
                if (draw.uvSets.x > 0.5)
                {
                    _3254 = _5578;
                    break;
                }
                _3254 = _5577;
                break;
            } while(false);
            vec2 _3277;
            if (draw.mapFlags.x < 0.0)
            {
                _3277 = vec2(_3254.x, 1.0 - _3254.y);
            }
            else
            {
                _3277 = _3254;
            }
            vec4 _sampled_2 = texture(garnet_sampler3, _3277);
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
            vec2 _5585 = garnet_varying2;
            vec2 _5586 = garnet_varying5;
            vec2 _5587 = garnet_varying6;
            vec2 _5588 = garnet_varying7;
            vec2 _3290;
            do
            {
                if (draw.uvSets.y > 2.5)
                {
                    _3290 = _5588;
                    break;
                }
                if (draw.uvSets.y > 1.5)
                {
                    _3290 = _5587;
                    break;
                }
                if (draw.uvSets.y > 0.5)
                {
                    _3290 = _5586;
                    break;
                }
                _3290 = _5585;
                break;
            } while(false);
            vec2 _3313;
            if (draw.mapFlags.y < 0.0)
            {
                _3313 = vec2(_3290.x, 1.0 - _3290.y);
            }
            else
            {
                _3313 = _3290;
            }
            vec4 _sampled_3 = texture(garnet_sampler4, _3313);
            vec3 _3327 = dFdx(garnet_varying0);
            vec3 _3333 = dFdy(garnet_varying0);
            vec2 _3336 = dFdx(_3290);
            vec2 _3342 = dFdy(_3290);
            vec3 _3344;
            do
            {
                float _3350 = _3336.x;
                float _3351 = _3342.y;
                float _3353 = _3336.y;
                float _3354 = _3342.x;
                float _3356 = (_3350 * _3351) - (_3353 * _3354);
                if (abs(_3356) < 9.999999717180685365747194737196e-10)
                {
                    _3344 = normal;
                    break;
                }
                float _3409;
                if (_3356 > 0.0)
                {
                    _3409 = 1.0;
                }
                else
                {
                    if (_3356 < 0.0)
                    {
                        _3409 = -1.0;
                    }
                    else
                    {
                        _3409 = 0.0;
                    }
                }
                vec3 _3365 = ((_3327 * _3351) - (_3333 * _3353)) * _3409;
                vec3 _3368 = _3365 - (normal * dot(normal, _3365));
                float _3369 = dot(_3368, _3368);
                if (_3369 < 9.9999999600419720025001879548654e-13)
                {
                    _3344 = normal;
                    break;
                }
                vec3 _3374 = _3368 * inversesqrt(_3369);
                vec3 _3375 = cross(normal, _3374);
                float _3345;
                if (dot(_3375, ((_3333 * _3350) - (_3327 * _3354)) * _3409) < 0.0)
                {
                    _3345 = -1.0;
                }
                else
                {
                    _3345 = 1.0;
                }
                vec3 _3389 = (_sampled_3.xyz * 2.0) - vec3(1.0);
                vec3 _3399 = ((_3374 * (_3389.x * draw.physical.w)) + ((_3375 * _3345) * (_3389.y * draw.physical.w))) + (normal * _3389.z);
                vec3 _3346;
                if (dot(_3399, _3399) > 9.9999999600419720025001879548654e-13)
                {
                    _3346 = normalize(_3399);
                }
                else
                {
                    _3346 = normal;
                }
                _3344 = _3346;
                break;
            } while(false);
            normal = _3344;
        }
        float ambientOcclusion;
        if (draw.mapFlags.z != 0.0)
        {
            vec2 _5593 = garnet_varying2;
            vec2 _5594 = garnet_varying5;
            vec2 _5595 = garnet_varying6;
            vec2 _5596 = garnet_varying7;
            vec2 _3422;
            do
            {
                if (draw.uvSets.z > 2.5)
                {
                    _3422 = _5596;
                    break;
                }
                if (draw.uvSets.z > 1.5)
                {
                    _3422 = _5595;
                    break;
                }
                if (draw.uvSets.z > 0.5)
                {
                    _3422 = _5594;
                    break;
                }
                _3422 = _5593;
                break;
            } while(false);
            vec2 _3445;
            if (draw.mapFlags.z < 0.0)
            {
                _3445 = vec2(_3422.x, 1.0 - _3422.y);
            }
            else
            {
                _3445 = _3422;
            }
            ambientOcclusion = mix(1.0, texture(garnet_sampler5, _3445).x, draw.emission.w);
        }
        else
        {
            ambientOcclusion = 1.0;
        }
        vec3 mappedEmission;
        if (draw.mapFlags.w != 0.0)
        {
            vec2 _5601 = garnet_varying2;
            vec2 _5602 = garnet_varying5;
            vec2 _5603 = garnet_varying6;
            vec2 _5604 = garnet_varying7;
            vec2 _3458;
            do
            {
                if (draw.uvSets.w > 2.5)
                {
                    _3458 = _5604;
                    break;
                }
                if (draw.uvSets.w > 1.5)
                {
                    _3458 = _5603;
                    break;
                }
                if (draw.uvSets.w > 0.5)
                {
                    _3458 = _5602;
                    break;
                }
                _3458 = _5601;
                break;
            } while(false);
            vec2 _3481;
            if (draw.mapFlags.w < 0.0)
            {
                _3481 = vec2(_3458.x, 1.0 - _3458.y);
            }
            else
            {
                _3481 = _3458;
            }
            mappedEmission = draw.emission.xyz * texture(garnet_sampler6, _3481).xyz;
        }
        else
        {
            mappedEmission = draw.emission.xyz;
        }
        vec3 albedo = (texel.xyz * draw.tint.xyz) * garnet_varying3.xyz;
        int debugView = int(draw.options.w + 0.5);
        if (debugView != 0)
        {
            vec4 _3494;
            do
            {
                if (debugView == 1)
                {
                    _3494 = vec4(0.819999992847442626953125, 0.89999997615814208984375, 1.0, 1.0);
                    break;
                }
                if (debugView == 2)
                {
                    _3494 = vec4(albedo * alpha, alpha);
                    break;
                }
                if (debugView == 3)
                {
                    _3494 = vec4((normal * 0.5) + vec3(0.5), 1.0);
                    break;
                }
                if (debugView == 4)
                {
                    float _3525 = exp(length(garnet_varying0 - draw.environment.data[2].xyz) * (-0.039999999105930328369140625));
                    _3494 = vec4(_3525, _3525, _3525, 1.0);
                    break;
                }
                if (debugView == 5)
                {
                    _3494 = vec4(0.10999999940395355224609375, 0.04500000178813934326171875, 0.017999999225139617919921875, 0.10999999940395355224609375);
                    break;
                }
                mat4 _3586 = transpose(mat4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                mat4 _3590 = transpose(mat4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                mat4 _3594 = transpose(mat4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                _3595 = false;
                int _3596;
                do
                {
                    int _3607 = int(draw.cascadeShadow.data[13].x);
                    if (_3607 < 2)
                    {
                        _3595 = true;
                        _3596 = -1;
                        break;
                    }
                    int _3597 = 0;
                    mat4 _3598;
                    bool _3599;
                    bool _3600;
                    bool _3601;
                    bool _3602;
                    for (;;)
                    {
                        if (!(_3597 < 3))
                        {
                            break;
                        }
                        if (_3597 >= _3607)
                        {
                            break;
                        }
                        if (_3597 == 0)
                        {
                            _3598 = _3586;
                        }
                        else
                        {
                            if (_3597 == 1)
                            {
                                _3598 = _3590;
                            }
                            else
                            {
                                _3598 = _3594;
                            }
                        }
                        vec4 _3635 = vec4(garnet_varying0, 1.0) * _3598;
                        float _3637 = _3635.w;
                        vec3 _3639 = _3635.xyz / vec3(_3637);
                        if (_3637 > 0.0)
                        {
                            _3599 = abs(_3639.x) <= 1.0;
                        }
                        else
                        {
                            _3599 = false;
                        }
                        if (_3599)
                        {
                            _3600 = abs(_3639.y) <= 1.0;
                        }
                        else
                        {
                            _3600 = false;
                        }
                        if (_3600)
                        {
                            _3601 = _3639.z >= 0.0;
                        }
                        else
                        {
                            _3601 = false;
                        }
                        if (_3601)
                        {
                            _3602 = _3639.z <= 1.0;
                        }
                        else
                        {
                            _3602 = false;
                        }
                        if (_3602)
                        {
                            _3595 = true;
                            _3596 = _3597;
                            break;
                        }
                        _3597++;
                        continue;
                    }
                    if (_3595)
                    {
                        break;
                    }
                    _3595 = true;
                    _3596 = -1;
                    break;
                } while(false);
                vec3 _3495;
                if (_3596 == 0)
                {
                    _3495 = vec3(1.0, 0.25, 0.20000000298023223876953125);
                }
                else
                {
                    if (_3596 == 1)
                    {
                        _3495 = vec3(0.25, 1.0, 0.300000011920928955078125);
                    }
                    else
                    {
                        if (_3596 == 2)
                        {
                            _3495 = vec3(0.300000011920928955078125, 0.449999988079071044921875, 1.0);
                        }
                        else
                        {
                            _3495 = vec3(0.5);
                        }
                    }
                }
                _3494 = vec4(_3495 * ((dot(albedo, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)) * 0.5) + 0.5), 1.0);
                break;
            } while(false);
            entryPointParam_mesh3dFragment = _3494;
            break;
        }
        vec3 toEye = draw.environment.data[2].xyz - garnet_varying0;
        vec3 eye = toEye * inversesqrt(max(dot(toEye, toEye), 9.9999999747524270787835121154785e-07));
        vec3 _3683 = normal * normal;
        vec3 _3680;
        if (normal.x >= 0.0)
        {
            _3680 = draw.diffuseProbe.data[0].xyz;
        }
        else
        {
            _3680 = draw.diffuseProbe.data[1].xyz;
        }
        vec3 _3690 = _3680;
        if (normal.y >= 0.0)
        {
            _3680 = draw.diffuseProbe.data[2].xyz;
        }
        else
        {
            _3680 = draw.diffuseProbe.data[3].xyz;
        }
        vec3 _3698 = _3680;
        if (normal.z >= 0.0)
        {
            _3680 = draw.diffuseProbe.data[4].xyz;
        }
        else
        {
            _3680 = draw.diffuseProbe.data[5].xyz;
        }
        vec3 reflected_1 = (((draw.environment.data[0].xyz + (((_3690 * _3683.x) + (_3698 * _3683.y)) + (_3680 * _3683.z))) * albedo) * (1.0 - metallic)) * ambientOcclusion;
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
            vec3 _3710;
            if (dot(eye, eye) > 0.0)
            {
                _3710 = normalize(reflect(-eye, normal));
            }
            else
            {
                _3710 = normal;
            }
            vec3 _3711;
            if (abs(_3710.y) < 0.89999997615814208984375)
            {
                _3711 = vec3(0.0, 1.0, 0.0);
            }
            else
            {
                _3711 = vec3(1.0, 0.0, 0.0);
            }
            vec3 _3732 = normalize(cross(_3711, _3710));
            float _3735 = roughness * roughness;
            float _3807 = acos(clamp(_3710.y, -1.0, 1.0)) * 0.3183098733425140380859375;
            vec3 _3742 = _3732 * _3735;
            vec3 _3745 = normalize(_3710 + _3742);
            float _3821 = acos(clamp(_3745.y, -1.0, 1.0)) * 0.3183098733425140380859375;
            vec3 _3753 = normalize(_3710 - _3742);
            float _3835 = acos(clamp(_3753.y, -1.0, 1.0)) * 0.3183098733425140380859375;
            vec3 _3760 = cross(_3710, _3732) * _3735;
            vec3 _3763 = normalize(_3710 + _3760);
            float _3849 = acos(clamp(_3763.y, -1.0, 1.0)) * 0.3183098733425140380859375;
            vec3 _3772 = normalize(_3710 - _3760);
            float _3863 = acos(clamp(_3772.y, -1.0, 1.0)) * 0.3183098733425140380859375;
            vec3 _3780 = mix(vec3(0.039999999105930328369140625), albedo, vec3(metallic));
            vec3 _3795 = mix(texture(garnet_sampler7, vec2(fract(atan(_3710.z, _3710.x) * 0.15915493667125701904296875), mix(_3807, 1.0 - _3807, draw.environment.data[21].w))).xyz, (((texture(garnet_sampler7, vec2(fract(atan(_3745.z, _3745.x) * 0.15915493667125701904296875), mix(_3821, 1.0 - _3821, draw.environment.data[21].w))).xyz + texture(garnet_sampler7, vec2(fract(atan(_3753.z, _3753.x) * 0.15915493667125701904296875), mix(_3835, 1.0 - _3835, draw.environment.data[21].w))).xyz) + texture(garnet_sampler7, vec2(fract(atan(_3763.z, _3763.x) * 0.15915493667125701904296875), mix(_3849, 1.0 - _3849, draw.environment.data[21].w))).xyz) + texture(garnet_sampler7, vec2(fract(atan(_3772.z, _3772.x) * 0.15915493667125701904296875), mix(_3863, 1.0 - _3863, draw.environment.data[21].w))).xyz) * 0.25, vec3(_3735 * 0.800000011920928955078125)) * (_3780 + ((max(vec3(1.0 - roughness), _3780) - _3780) * pow(1.0 - max(dot(normal, eye), 0.0), 5.0)));
            reflected = reflected_1 + ((_3795 * draw.environment.data[21].z) * ambientOcclusion);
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
            vec3 _1552 = garnet_varying0 - vec4(spvWorkaroundRowMajor(draw.shadowView)[0].w, spvWorkaroundRowMajor(draw.shadowView)[1].w, spvWorkaroundRowMajor(draw.shadowView)[2].w, _5690).xyz;
            uvec2 _4443 = uvec2(textureSize(garnet_sampler1, 0));
            vec3 _4452;
            do
            {
                vec3 _4460 = abs(_1552);
                float _4461 = _4460.x;
                float _4462 = _4460.y;
                bool _4453;
                if (_4461 >= _4462)
                {
                    _4453 = _4461 >= _4460.z;
                }
                else
                {
                    _4453 = false;
                }
                int _4454;
                float _4455;
                vec3 _4456;
                if (_4453)
                {
                    bool _4507 = _1552.x >= 0.0;
                    if (_4507)
                    {
                        _4454 = 0;
                    }
                    else
                    {
                        _4454 = 1;
                    }
                    if (_4507)
                    {
                        _4455 = _1552.z;
                    }
                    else
                    {
                        _4455 = -_1552.z;
                    }
                    _4456 = vec3(_4455, _1552.y, _4461);
                }
                else
                {
                    float _4471 = _4460.z;
                    if (_4462 >= _4471)
                    {
                        bool _4490 = _1552.y >= 0.0;
                        if (_4490)
                        {
                            _4454 = 2;
                        }
                        else
                        {
                            _4454 = 3;
                        }
                        if (_4490)
                        {
                            _4455 = -_1552.z;
                        }
                        else
                        {
                            _4455 = _1552.z;
                        }
                        _4456 = vec3(-_1552.x, _4455, _4462);
                    }
                    else
                    {
                        bool _4475 = _1552.z >= 0.0;
                        if (_4475)
                        {
                            _4454 = 4;
                        }
                        else
                        {
                            _4454 = 5;
                        }
                        if (_4475)
                        {
                            _4455 = -_1552.x;
                        }
                        else
                        {
                            _4455 = _1552.x;
                        }
                        _4456 = vec3(_4455, _1552.y, _4471);
                    }
                }
                vec4 _4581 = vec4(_5690, _5690, _5690, spvWorkaroundRowMajor(draw.shadowView)[3].x);
                float _4522 = _4581.w;
                vec4 _4600 = vec4(_5690, _5690, _5690, spvWorkaroundRowMajor(draw.shadowView)[3].y);
                float _4524 = _4600.w;
                if (_4456.z < _4522)
                {
                    _4453 = true;
                }
                else
                {
                    _4453 = _4456.z > _4524;
                }
                if (_4453)
                {
                    _4452 = vec3(0.0, 0.0, -1.0);
                    break;
                }
                vec2 _4535 = vec2(1.5, 1.0) / vec2(float(_4443.x), float(_4443.y));
                _4452 = vec3((clamp(((_4456.xy * vec2(0.5, -0.5)) / vec2(_4456.z)) + vec2(0.5), _4535, vec2(1.0) - _4535) + vec2(float(_4454 - 3 * (_4454 / 3)), float(_4454 / 3))) * vec2(0.3333333432674407958984375, 0.5), (_4524 / (_4524 - _4522)) * (1.0 - (_4522 / _4456.z)));
                break;
            } while(false);
            vec2 _38;
            if (draw.options.z > 0.0)
            {
                _38 = vec2(_4452.x, 1.0 - _4452.y);
            }
            else
            {
                _38 = _4452.xy;
            }
            if ((_4452.z - draw.shadow.x) > dot(textureLod(garnet_sampler1, _38, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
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
                mat4 _3947 = transpose(mat4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                mat4 _3951 = transpose(mat4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                mat4 _3955 = transpose(mat4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                uvec2 _3962 = uvec2(textureSize(garnet_sampler1, 0));
                vec2 _3969 = vec2(float(_3962.x), float(_3962.y));
                float _3971;
                do
                {
                    int _3985 = int(draw.cascadeShadow.data[13].x);
                    if (_3985 < 2)
                    {
                        _3971 = 1.0;
                        break;
                    }
                    int _3972 = 0;
                    int _3973;
                    mat4 _3974;
                    bool _3975;
                    float _3976;
                    bool _3977;
                    bool _3978;
                    bool _3979;
                    for (;;)
                    {
                        if (!(_3972 < 3))
                        {
                            _3973 = -1;
                            _3976 = 0.0;
                            break;
                        }
                        if (_3972 >= _3985)
                        {
                            _3973 = -1;
                            _3976 = 0.0;
                            break;
                        }
                        if (_3972 == 0)
                        {
                            _3974 = _3947;
                        }
                        else
                        {
                            if (_3972 == 1)
                            {
                                _3974 = _3951;
                            }
                            else
                            {
                                _3974 = _3955;
                            }
                        }
                        vec4 _4013 = vec4(garnet_varying0, 1.0) * _3974;
                        float _4015 = _4013.w;
                        vec3 _4017 = _4013.xyz / vec3(_4015);
                        if (_4015 > 0.0)
                        {
                            _3975 = abs(_4017.x) <= 1.0;
                        }
                        else
                        {
                            _3975 = false;
                        }
                        if (_3975)
                        {
                            _3977 = abs(_4017.y) <= 1.0;
                        }
                        else
                        {
                            _3977 = false;
                        }
                        if (_3977)
                        {
                            _3978 = _4017.z >= 0.0;
                        }
                        else
                        {
                            _3978 = false;
                        }
                        if (_3978)
                        {
                            _3979 = _4017.z <= 1.0;
                        }
                        else
                        {
                            _3979 = false;
                        }
                        if (_3979)
                        {
                            _3973 = _3972;
                            _3976 = max(abs(_4017.x), abs(_4017.y));
                            break;
                        }
                        _3972++;
                        continue;
                    }
                    if (_3973 < 0)
                    {
                        _3971 = 1.0;
                        break;
                    }
                    float _4065 = draw.cascadeShadow.data[14].z / float(_3985);
                    bool _4067 = draw.cascadeShadow.data[13].w > 0.5;
                    if (_3973 == 0)
                    {
                        _3974 = _3947;
                    }
                    else
                    {
                        if (_3973 == 1)
                        {
                            _3974 = _3951;
                        }
                        else
                        {
                            _3974 = _3955;
                        }
                    }
                    vec4 _4085 = vec4(draw.cascadeShadow.data[14].x + (float(_3973) * _4065), draw.cascadeShadow.data[14].y, _4065, draw.cascadeShadow.data[14].w);
                    float _4123;
                    do
                    {
                        vec4 _4136 = vec4(garnet_varying0, 1.0) * _3974;
                        float _4138 = _4136.w;
                        vec3 _4124 = _4136.xyz / vec3(_4138);
                        bool _4125;
                        if (_4138 <= 0.0)
                        {
                            _4125 = true;
                        }
                        else
                        {
                            _4125 = abs(_4124.x) > 1.0;
                        }
                        if (_4125)
                        {
                            _4125 = true;
                        }
                        else
                        {
                            _4125 = abs(_4124.y) > 1.0;
                        }
                        if (_4125)
                        {
                            _4125 = true;
                        }
                        else
                        {
                            _4125 = _4124.z < 0.0;
                        }
                        if (_4125)
                        {
                            _4125 = true;
                        }
                        else
                        {
                            _4125 = _4124.z > 1.0;
                        }
                        if (_4125)
                        {
                            _4123 = 1.0;
                            break;
                        }
                        vec3 _4174 = _4124;
                        vec2 _4178 = (_4174.xy * vec2(0.5, -0.5)) + vec2(0.5);
                        vec3 _5633 = _4174;
                        _5633.x = _4178.x;
                        _5633.y = _4178.y;
                        _4124 = _5633;
                        vec2 _4184 = _4085.zw * _3969;
                        int _4126;
                        if (_4067)
                        {
                            _4126 = 1;
                        }
                        else
                        {
                            _4126 = 0;
                        }
                        int _4189 = -_4126;
                        int _4127 = _4189;
                        float _4128 = 0.0;
                        float _4131;
                        for (;;)
                        {
                            if (!(_4127 <= _4126))
                            {
                                break;
                            }
                            int _4129 = _4189;
                            for (;;)
                            {
                                if (!(_4129 <= _4126))
                                {
                                    break;
                                }
                                vec2 _4222 = _4085.xy + (clamp((_4124.xy * _4184) + vec2(float(_4129), float(_4127)), vec2(0.5), _4184 - vec2(0.5)) / _3969);
                                float _4224 = _4222.y;
                                _4222.y = mix(_4224, 1.0 - _4224, draw.options.z);
                                if ((_4124.z - draw.cascadeShadow.data[13].y) > dot(textureLod(garnet_sampler1, _4222, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    _4131 = 1.0;
                                }
                                else
                                {
                                    _4131 = 0.0;
                                }
                                _4129++;
                                _4128 += _4131;
                                continue;
                            }
                            _4127++;
                            continue;
                        }
                        float _4255 = _4128;
                        if (_4126 == 1)
                        {
                            _4128 = 9.0;
                        }
                        else
                        {
                            _4128 = 1.0;
                        }
                        _4123 = 1.0 - ((draw.cascadeShadow.data[13].z * _4255) / _4128);
                        break;
                    } while(false);
                    if (draw.cascadeShadow.data[12].w > 0.0)
                    {
                        _3975 = (_3973 + 1) < _3985;
                    }
                    else
                    {
                        _3975 = false;
                    }
                    if (_3975)
                    {
                        float _4102 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _3976);
                        if (_4102 > 0.0)
                        {
                            int _4106 = _3973 + 1;
                            mat4 _3980;
                            if (_4106 == 1)
                            {
                                _3980 = _3951;
                            }
                            else
                            {
                                _3980 = _3955;
                            }
                            vec4 _4114 = vec4(draw.cascadeShadow.data[14].x + (float(_4106) * _4065), draw.cascadeShadow.data[14].y, _4065, draw.cascadeShadow.data[14].w);
                            float _4271;
                            do
                            {
                                vec4 _4284 = vec4(garnet_varying0, 1.0) * _3980;
                                float _4286 = _4284.w;
                                vec3 _4272 = _4284.xyz / vec3(_4286);
                                bool _4273;
                                if (_4286 <= 0.0)
                                {
                                    _4273 = true;
                                }
                                else
                                {
                                    _4273 = abs(_4272.x) > 1.0;
                                }
                                if (_4273)
                                {
                                    _4273 = true;
                                }
                                else
                                {
                                    _4273 = abs(_4272.y) > 1.0;
                                }
                                if (_4273)
                                {
                                    _4273 = true;
                                }
                                else
                                {
                                    _4273 = _4272.z < 0.0;
                                }
                                if (_4273)
                                {
                                    _4273 = true;
                                }
                                else
                                {
                                    _4273 = _4272.z > 1.0;
                                }
                                if (_4273)
                                {
                                    _4271 = 1.0;
                                    break;
                                }
                                vec3 _4322 = _4272;
                                vec2 _4326 = (_4322.xy * vec2(0.5, -0.5)) + vec2(0.5);
                                vec3 _5639 = _4322;
                                _5639.x = _4326.x;
                                _5639.y = _4326.y;
                                _4272 = _5639;
                                vec2 _4332 = _4114.zw * _3969;
                                int _4274;
                                if (_4067)
                                {
                                    _4274 = 1;
                                }
                                else
                                {
                                    _4274 = 0;
                                }
                                int _4337 = -_4274;
                                int _4275 = _4337;
                                float _4276 = 0.0;
                                float _4279;
                                for (;;)
                                {
                                    if (!(_4275 <= _4274))
                                    {
                                        break;
                                    }
                                    int _4277 = _4337;
                                    for (;;)
                                    {
                                        if (!(_4277 <= _4274))
                                        {
                                            break;
                                        }
                                        vec2 _4370 = _4114.xy + (clamp((_4272.xy * _4332) + vec2(float(_4277), float(_4275)), vec2(0.5), _4332 - vec2(0.5)) / _3969);
                                        float _4372 = _4370.y;
                                        _4370.y = mix(_4372, 1.0 - _4372, draw.options.z);
                                        if ((_4272.z - draw.cascadeShadow.data[13].y) > dot(textureLod(garnet_sampler1, _4370, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                        {
                                            _4279 = 1.0;
                                        }
                                        else
                                        {
                                            _4279 = 0.0;
                                        }
                                        _4277++;
                                        _4276 += _4279;
                                        continue;
                                    }
                                    _4275++;
                                    continue;
                                }
                                float _4403 = _4276;
                                if (_4274 == 1)
                                {
                                    _4276 = 9.0;
                                }
                                else
                                {
                                    _4276 = 1.0;
                                }
                                _4271 = 1.0 - ((draw.cascadeShadow.data[13].z * _4403) / _4276);
                                break;
                            } while(false);
                            _3971 = mix(_4123, _4271, _4102);
                            break;
                        }
                    }
                    _3971 = _4123;
                    break;
                } while(false);
                blocked = _3971;
            }
            else
            {
                if (directionalShadow)
                {
                    vec4 _2291 = vec4(garnet_varying0, 1.0) * spvWorkaroundRowMajor(draw.shadowView);
                    float _2293 = _2291.w;
                    vec3 q = _2291.xyz / vec3(_2293);
                    if (_2293 > 0.0)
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
                        vec2 _3872 = (q.xy * vec2(0.5, -0.5)) + vec2(0.5);
                        vec2 _3867;
                        if (draw.options.z > 0.0)
                        {
                            _3867 = vec2(_3872.x, 1.0 - _3872.y);
                        }
                        else
                        {
                            _3867 = _3872;
                        }
                        uvec2 _3891 = uvec2(textureSize(garnet_sampler1, 0));
                        vec2 _2356 = vec2(1.0) / vec2(float(_3891.x), float(_3891.y));
                        if (draw.shadow.w == 3.0)
                        {
                            radius = 1;
                        }
                        else
                        {
                            radius = 0;
                        }
                        int _2366 = -radius;
                        int y = _2366;
                        blocked = 0.0;
                        for (;;)
                        {
                            if (!(y <= radius))
                            {
                                break;
                            }
                            int x = _2366;
                            for (;;)
                            {
                                if (!(x <= radius))
                                {
                                    break;
                                }
                                if ((q.z - draw.shadow.x) > dot(textureLod(garnet_sampler1, _3867 + (vec2(float(x), float(y)) * _2356), 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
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
        float _4604;
        float _4654;
        vec3 _4655;
        bool _4656;
        int _4657;
        float _4662;
        vec3 _4834;
        bool _4835;
        int _4836;
        float _4837;
        vec3 _4838;
        float _5055;
        int _5057;
        mat4 _5058;
        bool _5059;
        float _5060;
        bool _5061;
        bool _5062;
        bool _5063;
        mat4 _5064;
        float _5207;
        bool _5209;
        int _5210;
        float _5215;
        float _5355;
        bool _5357;
        int _5358;
        float _5363;
        vec3 _5503;
        for (;;)
        {
            if (!(radius < int(draw.environment.data[0].w)))
            {
                break;
            }
            int _2450 = 2 * radius;
            int _2451 = 4 + _2450;
            bool _2455 = draw.environment.data[_2451].w > 0.0;
            if (_2455)
            {
                rgb = draw.environment.data[_2451].xyz - garnet_varying0;
            }
            else
            {
                rgb = draw.environment.data[_2451].xyz;
            }
            float _2466 = max(length(rgb), 9.9999999747524270787835121154785e-07);
            if (_2455)
            {
                gain = max(1.0 - (_2466 / draw.environment.data[_2451].w), 0.0);
            }
            else
            {
                gain = 1.0;
            }
            int _2484 = 5 + _2450;
            if (dot(draw.spotCones.data[radius].xyz, draw.spotCones.data[radius].xyz) > 0.0)
            {
                _4604 = smoothstep(draw.spotCones.data[radius].w, draw.environment.data[_2484].w, dot(-(rgb / vec3(_2466)), draw.spotCones.data[radius].xyz));
            }
            else
            {
                _4604 = 1.0;
            }
            float gain_1 = gain * _4604;
            if (directionalShadow)
            {
                _33 = draw.environment.data[_2451].w == 0.0;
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
                    caster = _2455;
                }
                else
                {
                    caster = false;
                }
                if (caster)
                {
                    _45 = length(draw.environment.data[_2451].xyz - vec4(spvWorkaroundRowMajor(draw.shadowView)[0].w, spvWorkaroundRowMajor(draw.shadowView)[1].w, spvWorkaroundRowMajor(draw.shadowView)[2].w, _5690).xyz) < 9.9999997473787516355514526367188e-05;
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
            int _2571 = slot + 5;
            if (draw.boundShadow.data[_2571].z == 4.0)
            {
                _45 = true;
            }
            else
            {
                _45 = draw.boundShadow.data[_2571].z == 5.0;
            }
            if (_45)
            {
                mat4 _5031 = transpose(mat4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                mat4 _5035 = transpose(mat4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                mat4 _5039 = transpose(mat4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                uvec2 _5046 = uvec2(textureSize(garnet_sampler1, 0));
                vec2 _5053 = vec2(float(_5046.x), float(_5046.y));
                do
                {
                    int _5069 = int(draw.cascadeShadow.data[13].x);
                    if (_5069 < 2)
                    {
                        _5055 = 1.0;
                        break;
                    }
                    int _5056 = 0;
                    for (;;)
                    {
                        if (!(_5056 < 3))
                        {
                            _5057 = -1;
                            _5060 = 0.0;
                            break;
                        }
                        if (_5056 >= _5069)
                        {
                            _5057 = -1;
                            _5060 = 0.0;
                            break;
                        }
                        if (_5056 == 0)
                        {
                            _5058 = _5031;
                        }
                        else
                        {
                            if (_5056 == 1)
                            {
                                _5058 = _5035;
                            }
                            else
                            {
                                _5058 = _5039;
                            }
                        }
                        vec4 _5097 = vec4(garnet_varying0, 1.0) * _5058;
                        float _5099 = _5097.w;
                        vec3 _5101 = _5097.xyz / vec3(_5099);
                        if (_5099 > 0.0)
                        {
                            _5059 = abs(_5101.x) <= 1.0;
                        }
                        else
                        {
                            _5059 = false;
                        }
                        if (_5059)
                        {
                            _5061 = abs(_5101.y) <= 1.0;
                        }
                        else
                        {
                            _5061 = false;
                        }
                        if (_5061)
                        {
                            _5062 = _5101.z >= 0.0;
                        }
                        else
                        {
                            _5062 = false;
                        }
                        if (_5062)
                        {
                            _5063 = _5101.z <= 1.0;
                        }
                        else
                        {
                            _5063 = false;
                        }
                        if (_5063)
                        {
                            _5057 = _5056;
                            _5060 = max(abs(_5101.x), abs(_5101.y));
                            break;
                        }
                        _5056++;
                        continue;
                    }
                    if (_5057 < 0)
                    {
                        _5055 = 1.0;
                        break;
                    }
                    float _5149 = draw.cascadeShadow.data[14].z / float(_5069);
                    bool _5151 = draw.cascadeShadow.data[13].w > 0.5;
                    if (_5057 == 0)
                    {
                        _5058 = _5031;
                    }
                    else
                    {
                        if (_5057 == 1)
                        {
                            _5058 = _5035;
                        }
                        else
                        {
                            _5058 = _5039;
                        }
                    }
                    vec4 _5169 = vec4(draw.cascadeShadow.data[14].x + (float(_5057) * _5149), draw.cascadeShadow.data[14].y, _5149, draw.cascadeShadow.data[14].w);
                    do
                    {
                        vec4 _5220 = vec4(garnet_varying0, 1.0) * _5058;
                        float _5222 = _5220.w;
                        vec3 _5208 = _5220.xyz / vec3(_5222);
                        if (_5222 <= 0.0)
                        {
                            _5209 = true;
                        }
                        else
                        {
                            _5209 = abs(_5208.x) > 1.0;
                        }
                        if (_5209)
                        {
                            _5209 = true;
                        }
                        else
                        {
                            _5209 = abs(_5208.y) > 1.0;
                        }
                        if (_5209)
                        {
                            _5209 = true;
                        }
                        else
                        {
                            _5209 = _5208.z < 0.0;
                        }
                        if (_5209)
                        {
                            _5209 = true;
                        }
                        else
                        {
                            _5209 = _5208.z > 1.0;
                        }
                        if (_5209)
                        {
                            _5207 = 1.0;
                            break;
                        }
                        vec3 _5258 = _5208;
                        vec2 _5262 = (_5258.xy * vec2(0.5, -0.5)) + vec2(0.5);
                        vec3 _5679 = _5258;
                        _5679.x = _5262.x;
                        _5679.y = _5262.y;
                        _5208 = _5679;
                        vec2 _5268 = _5169.zw * _5053;
                        if (_5151)
                        {
                            _5210 = 1;
                        }
                        else
                        {
                            _5210 = 0;
                        }
                        int _5273 = -_5210;
                        int _5211 = _5273;
                        float _5212 = 0.0;
                        for (;;)
                        {
                            if (!(_5211 <= _5210))
                            {
                                break;
                            }
                            int _5213 = _5273;
                            for (;;)
                            {
                                if (!(_5213 <= _5210))
                                {
                                    break;
                                }
                                vec2 _5306 = _5169.xy + (clamp((_5208.xy * _5268) + vec2(float(_5213), float(_5211)), vec2(0.5), _5268 - vec2(0.5)) / _5053);
                                float _5308 = _5306.y;
                                _5306.y = mix(_5308, 1.0 - _5308, draw.options.z);
                                if ((_5208.z - draw.cascadeShadow.data[13].y) > dot(textureLod(garnet_sampler1, _5306, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    _5215 = 1.0;
                                }
                                else
                                {
                                    _5215 = 0.0;
                                }
                                _5213++;
                                _5212 += _5215;
                                continue;
                            }
                            _5211++;
                            continue;
                        }
                        float _5339 = _5212;
                        if (_5210 == 1)
                        {
                            _5212 = 9.0;
                        }
                        else
                        {
                            _5212 = 1.0;
                        }
                        _5207 = 1.0 - ((draw.cascadeShadow.data[13].z * _5339) / _5212);
                        break;
                    } while(false);
                    if (draw.cascadeShadow.data[12].w > 0.0)
                    {
                        _5059 = (_5057 + 1) < _5069;
                    }
                    else
                    {
                        _5059 = false;
                    }
                    if (_5059)
                    {
                        float _5186 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _5060);
                        if (_5186 > 0.0)
                        {
                            int _5190 = _5057 + 1;
                            if (_5190 == 1)
                            {
                                _5064 = _5035;
                            }
                            else
                            {
                                _5064 = _5039;
                            }
                            vec4 _5198 = vec4(draw.cascadeShadow.data[14].x + (float(_5190) * _5149), draw.cascadeShadow.data[14].y, _5149, draw.cascadeShadow.data[14].w);
                            do
                            {
                                vec4 _5368 = vec4(garnet_varying0, 1.0) * _5064;
                                float _5370 = _5368.w;
                                vec3 _5356 = _5368.xyz / vec3(_5370);
                                if (_5370 <= 0.0)
                                {
                                    _5357 = true;
                                }
                                else
                                {
                                    _5357 = abs(_5356.x) > 1.0;
                                }
                                if (_5357)
                                {
                                    _5357 = true;
                                }
                                else
                                {
                                    _5357 = abs(_5356.y) > 1.0;
                                }
                                if (_5357)
                                {
                                    _5357 = true;
                                }
                                else
                                {
                                    _5357 = _5356.z < 0.0;
                                }
                                if (_5357)
                                {
                                    _5357 = true;
                                }
                                else
                                {
                                    _5357 = _5356.z > 1.0;
                                }
                                if (_5357)
                                {
                                    _5355 = 1.0;
                                    break;
                                }
                                vec3 _5406 = _5356;
                                vec2 _5410 = (_5406.xy * vec2(0.5, -0.5)) + vec2(0.5);
                                vec3 _5685 = _5406;
                                _5685.x = _5410.x;
                                _5685.y = _5410.y;
                                _5356 = _5685;
                                vec2 _5416 = _5198.zw * _5053;
                                if (_5151)
                                {
                                    _5358 = 1;
                                }
                                else
                                {
                                    _5358 = 0;
                                }
                                int _5421 = -_5358;
                                int _5359 = _5421;
                                float _5360 = 0.0;
                                for (;;)
                                {
                                    if (!(_5359 <= _5358))
                                    {
                                        break;
                                    }
                                    int _5361 = _5421;
                                    for (;;)
                                    {
                                        if (!(_5361 <= _5358))
                                        {
                                            break;
                                        }
                                        vec2 _5454 = _5198.xy + (clamp((_5356.xy * _5416) + vec2(float(_5361), float(_5359)), vec2(0.5), _5416 - vec2(0.5)) / _5053);
                                        float _5456 = _5454.y;
                                        _5454.y = mix(_5456, 1.0 - _5456, draw.options.z);
                                        if ((_5356.z - draw.cascadeShadow.data[13].y) > dot(textureLod(garnet_sampler1, _5454, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                        {
                                            _5363 = 1.0;
                                        }
                                        else
                                        {
                                            _5363 = 0.0;
                                        }
                                        _5361++;
                                        _5360 += _5363;
                                        continue;
                                    }
                                    _5359++;
                                    continue;
                                }
                                float _5487 = _5360;
                                if (_5358 == 1)
                                {
                                    _5360 = 9.0;
                                }
                                else
                                {
                                    _5360 = 1.0;
                                }
                                _5355 = 1.0 - ((draw.cascadeShadow.data[13].z * _5487) / _5360);
                                break;
                            } while(false);
                            _5055 = mix(_5207, _5355, _5186);
                            break;
                        }
                    }
                    _5055 = _5207;
                    break;
                } while(false);
                occlusion_1 = occlusion * _5055;
            }
            else
            {
                if (draw.boundShadow.data[_2571].z > 0.0)
                {
                    mat4 _4638 = transpose(mat4(draw.boundShadow.data[slot], draw.boundShadow.data[slot + 1], draw.boundShadow.data[slot + 2], draw.boundShadow.data[slot + 3]));
                    int _2605 = slot + 4;
                    uvec2 _4645 = uvec2(textureSize(garnet_sampler1, 0));
                    vec2 _4652 = vec2(float(_4645.x), float(_4645.y));
                    do
                    {
                        vec2 _4667 = draw.boundShadow.data[_2605].zw * _4652;
                        if (draw.boundShadow.data[_2571].z == 2.0)
                        {
                            vec3 _4722 = garnet_varying0 - vec4(_4638[0].w, _4638[1].w, _4638[2].w, _5690).xyz;
                            do
                            {
                                vec3 _4842 = abs(_4722);
                                float _4843 = _4842.x;
                                float _4844 = _4842.y;
                                if (_4843 >= _4844)
                                {
                                    _4835 = _4843 >= _4842.z;
                                }
                                else
                                {
                                    _4835 = false;
                                }
                                if (_4835)
                                {
                                    bool _4889 = _4722.x >= 0.0;
                                    if (_4889)
                                    {
                                        _4836 = 0;
                                    }
                                    else
                                    {
                                        _4836 = 1;
                                    }
                                    if (_4889)
                                    {
                                        _4837 = _4722.z;
                                    }
                                    else
                                    {
                                        _4837 = -_4722.z;
                                    }
                                    _4838 = vec3(_4837, _4722.y, _4843);
                                }
                                else
                                {
                                    float _4853 = _4842.z;
                                    if (_4844 >= _4853)
                                    {
                                        bool _4872 = _4722.y >= 0.0;
                                        if (_4872)
                                        {
                                            _4836 = 2;
                                        }
                                        else
                                        {
                                            _4836 = 3;
                                        }
                                        if (_4872)
                                        {
                                            _4837 = -_4722.z;
                                        }
                                        else
                                        {
                                            _4837 = _4722.z;
                                        }
                                        _4838 = vec3(-_4722.x, _4837, _4844);
                                    }
                                    else
                                    {
                                        bool _4857 = _4722.z >= 0.0;
                                        if (_4857)
                                        {
                                            _4836 = 4;
                                        }
                                        else
                                        {
                                            _4836 = 5;
                                        }
                                        if (_4857)
                                        {
                                            _4837 = -_4722.x;
                                        }
                                        else
                                        {
                                            _4837 = _4722.x;
                                        }
                                        _4838 = vec3(_4837, _4722.y, _4853);
                                    }
                                }
                                vec4 _4963 = vec4(_5690, _5690, _5690, _4638[3].x);
                                float _4904 = _4963.w;
                                vec4 _4982 = vec4(_5690, _5690, _5690, _4638[3].y);
                                float _4906 = _4982.w;
                                if (_4838.z < _4904)
                                {
                                    _4835 = true;
                                }
                                else
                                {
                                    _4835 = _4838.z > _4906;
                                }
                                if (_4835)
                                {
                                    _4834 = vec3(0.0, 0.0, -1.0);
                                    break;
                                }
                                vec2 _4917 = vec2(1.5, 1.0) / _4667;
                                _4834 = vec3((clamp(((_4838.xy * vec2(0.5, -0.5)) / vec2(_4838.z)) + vec2(0.5), _4917, vec2(1.0) - _4917) + vec2(float(_4836 - 3 * (_4836 / 3)), float(_4836 / 3))) * vec2(0.3333333432674407958984375, 0.5), (_4906 / (_4906 - _4904)) * (1.0 - (_4904 / _4838.z)));
                                break;
                            } while(false);
                            _4655 = _4834;
                            if (_4834.z < 0.0)
                            {
                                _4654 = 1.0;
                                break;
                            }
                        }
                        else
                        {
                            vec4 _4672 = vec4(garnet_varying0, 1.0) * _4638;
                            float _4674 = _4672.w;
                            _4655 = _4672.xyz / vec3(_4674);
                            if (_4674 <= 0.0)
                            {
                                _4656 = true;
                            }
                            else
                            {
                                _4656 = abs(_4655.x) > 1.0;
                            }
                            if (_4656)
                            {
                                _4656 = true;
                            }
                            else
                            {
                                _4656 = abs(_4655.y) > 1.0;
                            }
                            if (_4656)
                            {
                                _4656 = true;
                            }
                            else
                            {
                                _4656 = _4655.z < 0.0;
                            }
                            if (_4656)
                            {
                                _4656 = true;
                            }
                            else
                            {
                                _4656 = _4655.z > 1.0;
                            }
                            if (_4656)
                            {
                                _4654 = 1.0;
                                break;
                            }
                            vec3 _4710 = _4655;
                            vec2 _4714 = (_4710.xy * vec2(0.5, -0.5)) + vec2(0.5);
                            vec3 _5661 = _4710;
                            _5661.x = _4714.x;
                            _5661.y = _4714.y;
                            _4655 = _5661;
                        }
                        if (draw.boundShadow.data[_2571].z == 3.0)
                        {
                            _4657 = 1;
                        }
                        else
                        {
                            _4657 = 0;
                        }
                        int _4734 = -_4657;
                        int _4658 = _4734;
                        float _4659 = 0.0;
                        for (;;)
                        {
                            if (!(_4658 <= _4657))
                            {
                                break;
                            }
                            int _4660 = _4734;
                            for (;;)
                            {
                                if (!(_4660 <= _4657))
                                {
                                    break;
                                }
                                vec2 _4767 = draw.boundShadow.data[_2605].xy + (clamp((_4655.xy * _4667) + vec2(float(_4660), float(_4658)), vec2(0.5), _4667 - vec2(0.5)) / _4652);
                                float _4769 = _4767.y;
                                _4767.y = mix(_4769, 1.0 - _4769, draw.options.z);
                                if ((_4655.z - draw.boundShadow.data[_2571].x) > dot(textureLod(garnet_sampler1, _4767, 0.0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    _4662 = 1.0;
                                }
                                else
                                {
                                    _4662 = 0.0;
                                }
                                _4660++;
                                _4659 += _4662;
                                continue;
                            }
                            _4658++;
                            continue;
                        }
                        float _4802 = _4659;
                        if (_4657 == 1)
                        {
                            _4659 = 9.0;
                        }
                        else
                        {
                            _4659 = 1.0;
                        }
                        _4654 = 1.0 - ((draw.boundShadow.data[_2571].y * _4802) / _4659);
                        break;
                    } while(false);
                    occlusion_1 = occlusion * _4654;
                }
                else
                {
                    occlusion_1 = occlusion;
                }
            }
            vec3 radiance = ((draw.environment.data[_2484].xyz * gain_1) * gain_1) * occlusion_1;
            vec3 direction = rgb / vec3(_2466);
            if (draw.physical.x > 0.0)
            {
                do
                {
                    float _5508 = max(dot(normal, direction), 0.0);
                    if (_5508 <= 0.0)
                    {
                        _5503 = vec3(0.0);
                        break;
                    }
                    float _5513 = max(dot(normal, eye), 0.001000000047497451305389404296875);
                    vec3 _5514 = eye + direction;
                    vec3 _5518 = _5514 * inversesqrt(max(dot(_5514, _5514), 9.9999999747524270787835121154785e-07));
                    float _5520 = max(dot(normal, _5518), 0.0);
                    float _5523 = max(roughness, 0.0900000035762786865234375);
                    float _5526 = ((_5523 * _5523) * _5523) * _5523;
                    float _5530 = ((_5520 * _5520) * (_5526 - 1.0)) + 1.0;
                    float _5535 = 1.0 - _5526;
                    vec3 _5549 = mix(vec3(0.039999999105930328369140625), albedo, vec3(metallic));
                    vec3 _5554 = _5549 + ((vec3(1.0) - _5549) * pow(1.0 - clamp(dot(eye, _5518), 0.0, 1.0), 5.0));
                    _5503 = (((((vec3(1.0) - _5554) * albedo) * (1.0 - metallic)) * vec3(0.3183098733425140380859375)) + ((_5554 * (_5526 / ((3.1415927410125732421875 * _5530) * _5530))) * (0.5 / max((_5508 * sqrt(((_5513 * _5513) * _5535) + _5526)) + (_5513 * sqrt(((_5508 * _5508) * _5535) + _5526)), 9.9999997473787516355514526367188e-06)))) * _5508;
                    break;
                } while(false);
                reflected += (radiance * _5503);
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
        vec3 _3012 = fogOffset / vec3(max(length(fogOffset), 9.9999999747524270787835121154785e-07));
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
                    int _3027 = 2 * radius;
                    int _3028 = 4 + _3027;
                    if (draw.environment.data[_3028].w != 0.0)
                    {
                        break;
                    }
                    if (length(draw.environment.data[22].xyz) > 0.0)
                    {
                        sun = draw.environment.data[22].xyz;
                    }
                    else
                    {
                        sun = draw.environment.data[_3028].xyz;
                    }
                    float _3066 = draw.environment.data[3].z * draw.environment.data[3].z;
                    sun = draw.environment.data[1].xyz + (((draw.environment.data[5 + _3027].xyz * draw.environment.data[3].y) * (1.0 - _3066)) / vec3(pow(max((1.0 + _3066) - ((2.0 * draw.environment.data[3].z) * dot(_3012, normalize(sun))), 9.9999997473787516355514526367188e-05), 1.5)));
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

