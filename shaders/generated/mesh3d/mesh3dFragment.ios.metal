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

constant float _4942 = {};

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
    mesh3dFragment_out out = {};
    do
    {
        if ((dot(draw.clipPlane.xyz, in.input_worldPosition) + draw.clipPlane.w) < 0.0)
        {
            discard_fragment();
        }
        float3 _2779 = float3(in.input_texcoord, 1.0);
        float _2783 = dot(draw.uvU.xyz, _2779);
        float _2787 = dot(draw.uvV.xyz, _2779);
        float2 _2776;
        if (draw.options.y > 0.0)
        {
            _2776 = float2(_2783, 1.0 - _2787);
        }
        else
        {
            _2776 = float2(_2783, _2787);
        }
        float4 _sampled = base.sample(baseSmplr, _2776);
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
            float3 _374 = fract(float3(1.0, 255.0, 65025.0) * fast::clamp(gl_FragCoord.z, 0.0, 0.999999940395355224609375));
            float2 _380 = _374.xy - (_374.yz * float2(0.0039215688593685626983642578125));
            float3 _4872 = _374;
            _4872.x = _380.x;
            _4872.y = _380.y;
            out.entryPointParam_mesh3dFragment = float4(_4872, 1.0);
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
            uint2 _2805 = uint2(sceneDepthImage.get_width(), sceneDepthImage.get_height());
            float4 _sampled_1 = sceneDepthImage.read(uint2(int3(clamp(int2(floor(gl_FragCoord.xy)), int2(0), int2(float2(float(_2805.x), float(_2805.y))) - int2(1)), 0).xy), 0);
            float sceneD = _sampled_1.x;
            if (sceneD < 1.0)
            {
                float2 _462 = ((gl_FragCoord.xy * draw.sceneDepthParams.xy) * 2.0) - float2(1.0);
                _462.y = _462.y * draw.sceneDepthParams.w;
                float4 _476 = draw.inverseViewProjection * float4(_462, sceneD, 1.0);
                alpha *= smoothstep(0.0, draw.sceneDepthParams.z, length((_476.xyz / float3(_476.w)) - in.input_worldPosition));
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
            float4 _4878 = texel;
            _4878.x = normal.x;
            _4878.y = normal.y;
            _4878.z = normal.z;
            texel = _4878;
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
            float2 _2829;
            if (draw.mapFlags.x < 0.0)
            {
                _2829 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
            }
            else
            {
                _2829 = in.input_texcoord;
            }
            float4 _sampled_2 = metallicRoughnessMap.sample(metallicRoughnessMapSmplr, _2829);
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
            float2 _2841;
            if (draw.mapFlags.y < 0.0)
            {
                _2841 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
            }
            else
            {
                _2841 = in.input_texcoord;
            }
            float4 _sampled_3 = normalMap.sample(normalMapSmplr, _2841);
            float3 _2855 = dfdx(in.input_worldPosition);
            float3 _2862 = dfdy(in.input_worldPosition);
            float3 _2859 = -_2862;
            float2 _2865 = dfdx(in.input_texcoord);
            float2 _2872 = dfdy(in.input_texcoord);
            float2 _2869 = -_2872;
            float3 _2874;
            do
            {
                float _2880 = _2865.x;
                float _2881 = _2869.y;
                float _2883 = _2865.y;
                float _2884 = _2869.x;
                float _2886 = (_2880 * _2881) - (_2883 * _2884);
                if (abs(_2886) < 9.999999717180685365747194737196e-10)
                {
                    _2874 = normal;
                    break;
                }
                float _2939;
                if (_2886 > 0.0)
                {
                    _2939 = 1.0;
                }
                else
                {
                    if (_2886 < 0.0)
                    {
                        _2939 = -1.0;
                    }
                    else
                    {
                        _2939 = 0.0;
                    }
                }
                float3 _2895 = ((_2855 * _2881) - (_2859 * _2883)) * _2939;
                float3 _2898 = _2895 - (normal * dot(normal, _2895));
                float _2899 = dot(_2898, _2898);
                if (_2899 < 9.9999999600419720025001879548654e-13)
                {
                    _2874 = normal;
                    break;
                }
                float3 _2904 = _2898 * rsqrt(_2899);
                float3 _2905 = cross(normal, _2904);
                float _2875;
                if (dot(_2905, ((_2859 * _2880) - (_2855 * _2884)) * _2939) < 0.0)
                {
                    _2875 = -1.0;
                }
                else
                {
                    _2875 = 1.0;
                }
                float3 _2919 = (_sampled_3.xyz * 2.0) - float3(1.0);
                float3 _2929 = ((_2904 * (_2919.x * draw.physical.w)) + ((_2905 * _2875) * (_2919.y * draw.physical.w))) + (normal * _2919.z);
                float3 _2876;
                if (dot(_2929, _2929) > 9.9999999600419720025001879548654e-13)
                {
                    _2876 = fast::normalize(_2929);
                }
                else
                {
                    _2876 = normal;
                }
                _2874 = _2876;
                break;
            } while(false);
            normal = _2874;
        }
        float ambientOcclusion;
        if (draw.mapFlags.z != 0.0)
        {
            float2 _2951;
            if (draw.mapFlags.z < 0.0)
            {
                _2951 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
            }
            else
            {
                _2951 = in.input_texcoord;
            }
            ambientOcclusion = mix(1.0, occlusionMap.sample(occlusionMapSmplr, _2951).x, draw.emission.w);
        }
        else
        {
            ambientOcclusion = 1.0;
        }
        float3 mappedEmission;
        if (draw.mapFlags.w != 0.0)
        {
            float2 _2963;
            if (draw.mapFlags.w < 0.0)
            {
                _2963 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
            }
            else
            {
                _2963 = in.input_texcoord;
            }
            mappedEmission = draw.emission.xyz * emissiveMap.sample(emissiveMapSmplr, _2963).xyz;
        }
        else
        {
            mappedEmission = draw.emission.xyz;
        }
        float3 albedo = (texel.xyz * draw.tint.xyz) * in.input_vertexColor.xyz;
        float3 toEye = draw.environment.data[2].xyz - in.input_worldPosition;
        float3 eye = toEye * rsqrt(precise::max(dot(toEye, toEye), 9.9999999747524270787835121154785e-07));
        float3 _2978 = normal * normal;
        float3 _2975;
        if (normal.x >= 0.0)
        {
            _2975 = draw.diffuseProbe.data[0].xyz;
        }
        else
        {
            _2975 = draw.diffuseProbe.data[1].xyz;
        }
        float3 _2985 = _2975;
        if (normal.y >= 0.0)
        {
            _2975 = draw.diffuseProbe.data[2].xyz;
        }
        else
        {
            _2975 = draw.diffuseProbe.data[3].xyz;
        }
        float3 _2993 = _2975;
        if (normal.z >= 0.0)
        {
            _2975 = draw.diffuseProbe.data[4].xyz;
        }
        else
        {
            _2975 = draw.diffuseProbe.data[5].xyz;
        }
        float3 reflected_1 = (((draw.environment.data[0].xyz + (((_2985 * _2978.x) + (_2993 * _2978.y)) + (_2975 * _2978.z))) * albedo) * (1.0 - metallic)) * ambientOcclusion;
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
            float3 _3005;
            if (dot(eye, eye) > 0.0)
            {
                _3005 = fast::normalize(reflect(-eye, normal));
            }
            else
            {
                _3005 = normal;
            }
            float3 _3006;
            if (abs(_3005.y) < 0.89999997615814208984375)
            {
                _3006 = float3(0.0, 1.0, 0.0);
            }
            else
            {
                _3006 = float3(1.0, 0.0, 0.0);
            }
            float3 _3027 = fast::normalize(cross(_3006, _3005));
            float _3030 = roughness * roughness;
            float _3102 = acos(fast::clamp(_3005.y, -1.0, 1.0)) * 0.3183098733425140380859375;
            float3 _3037 = _3027 * _3030;
            float3 _3040 = fast::normalize(_3005 + _3037);
            float _3116 = acos(fast::clamp(_3040.y, -1.0, 1.0)) * 0.3183098733425140380859375;
            float3 _3048 = fast::normalize(_3005 - _3037);
            float _3130 = acos(fast::clamp(_3048.y, -1.0, 1.0)) * 0.3183098733425140380859375;
            float3 _3055 = cross(_3005, _3027) * _3030;
            float3 _3058 = fast::normalize(_3005 + _3055);
            float _3144 = acos(fast::clamp(_3058.y, -1.0, 1.0)) * 0.3183098733425140380859375;
            float3 _3067 = fast::normalize(_3005 - _3055);
            float _3158 = acos(fast::clamp(_3067.y, -1.0, 1.0)) * 0.3183098733425140380859375;
            float3 _3075 = mix(float3(0.039999999105930328369140625), albedo, float3(metallic));
            float3 _3090 = mix(specularImage.sample(specularImageSmplr, float2(fract(precise::atan2(_3005.z, _3005.x) * 0.15915493667125701904296875), mix(_3102, 1.0 - _3102, draw.environment.data[21].w))).xyz, (((specularImage.sample(specularImageSmplr, float2(fract(precise::atan2(_3040.z, _3040.x) * 0.15915493667125701904296875), mix(_3116, 1.0 - _3116, draw.environment.data[21].w))).xyz + specularImage.sample(specularImageSmplr, float2(fract(precise::atan2(_3048.z, _3048.x) * 0.15915493667125701904296875), mix(_3130, 1.0 - _3130, draw.environment.data[21].w))).xyz) + specularImage.sample(specularImageSmplr, float2(fract(precise::atan2(_3058.z, _3058.x) * 0.15915493667125701904296875), mix(_3144, 1.0 - _3144, draw.environment.data[21].w))).xyz) + specularImage.sample(specularImageSmplr, float2(fract(precise::atan2(_3067.z, _3067.x) * 0.15915493667125701904296875), mix(_3158, 1.0 - _3158, draw.environment.data[21].w))).xyz) * 0.25, float3(_3030 * 0.800000011920928955078125)) * (_3075 + ((precise::max(float3(1.0 - roughness), _3075) - _3075) * powr(1.0 - precise::max(dot(normal, eye), 0.0), 5.0)));
            reflected = reflected_1 + ((_3090 * draw.environment.data[21].z) * ambientOcclusion);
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
            float3 _1148 = in.input_worldPosition - float4(draw.shadowView[3][0], draw.shadowView[3][1], draw.shadowView[3][2], _4942).xyz;
            uint2 _3738 = uint2(shadowImage.get_width(), shadowImage.get_height());
            float3 _3747;
            do
            {
                float3 _3755 = abs(_1148);
                float _3756 = _3755.x;
                float _3757 = _3755.y;
                bool _3748;
                if (_3756 >= _3757)
                {
                    _3748 = _3756 >= _3755.z;
                }
                else
                {
                    _3748 = false;
                }
                int _3749;
                float _3750;
                float3 _3751;
                if (_3748)
                {
                    bool _3802 = _1148.x >= 0.0;
                    if (_3802)
                    {
                        _3749 = 0;
                    }
                    else
                    {
                        _3749 = 1;
                    }
                    if (_3802)
                    {
                        _3750 = _1148.z;
                    }
                    else
                    {
                        _3750 = -_1148.z;
                    }
                    _3751 = float3(_3750, _1148.y, _3756);
                }
                else
                {
                    float _3766 = _3755.z;
                    if (_3757 >= _3766)
                    {
                        bool _3785 = _1148.y >= 0.0;
                        if (_3785)
                        {
                            _3749 = 2;
                        }
                        else
                        {
                            _3749 = 3;
                        }
                        if (_3785)
                        {
                            _3750 = -_1148.z;
                        }
                        else
                        {
                            _3750 = _1148.z;
                        }
                        _3751 = float3(-_1148.x, _3750, _3757);
                    }
                    else
                    {
                        bool _3770 = _1148.z >= 0.0;
                        if (_3770)
                        {
                            _3749 = 4;
                        }
                        else
                        {
                            _3749 = 5;
                        }
                        if (_3770)
                        {
                            _3750 = -_1148.x;
                        }
                        else
                        {
                            _3750 = _1148.x;
                        }
                        _3751 = float3(_3750, _1148.y, _3766);
                    }
                }
                float4 _3876 = float4(_4942, _4942, _4942, draw.shadowView[0][3]);
                float _3817 = _3876.w;
                float4 _3895 = float4(_4942, _4942, _4942, draw.shadowView[1][3]);
                float _3819 = _3895.w;
                if (_3751.z < _3817)
                {
                    _3748 = true;
                }
                else
                {
                    _3748 = _3751.z > _3819;
                }
                if (_3748)
                {
                    _3747 = float3(0.0, 0.0, -1.0);
                    break;
                }
                float2 _3830 = float2(1.5, 1.0) / float2(float(_3738.x), float(_3738.y));
                _3747 = float3((fast::clamp(((_3751.xy * float2(0.5, -0.5)) / float2(_3751.z)) + float2(0.5), _3830, float2(1.0) - _3830) + float2(float(_3749 - 3 * (_3749 / 3)), float(_3749 / 3))) * float2(0.3333333432674407958984375, 0.5), (_3819 / (_3819 - _3817)) * (1.0 - (_3817 / _3751.z)));
                break;
            } while(false);
            float2 _31;
            if (draw.options.z > 0.0)
            {
                _31 = float2(_3747.x, 1.0 - _3747.y);
            }
            else
            {
                _31 = _3747.xy;
            }
            if ((_3747.z - draw.shadow.x) > dot(shadowImage.sample(shadowImageSmplr, _31).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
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
                float4x4 _3242 = transpose(float4x4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                float4x4 _3246 = transpose(float4x4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                float4x4 _3250 = transpose(float4x4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                uint2 _3257 = uint2(shadowImage.get_width(), shadowImage.get_height());
                float2 _3264 = float2(float(_3257.x), float(_3257.y));
                float _3266;
                do
                {
                    int _3280 = int(draw.cascadeShadow.data[13].x);
                    if (_3280 < 2)
                    {
                        _3266 = 1.0;
                        break;
                    }
                    int _3267 = 0;
                    int _3268;
                    float4x4 _3269;
                    bool _3270;
                    float _3271;
                    bool _3272;
                    bool _3273;
                    bool _3274;
                    for (;;)
                    {
                        if (!(_3267 < 3))
                        {
                            _3268 = -1;
                            _3271 = 0.0;
                            break;
                        }
                        if (_3267 >= _3280)
                        {
                            _3268 = -1;
                            _3271 = 0.0;
                            break;
                        }
                        if (_3267 == 0)
                        {
                            _3269 = _3242;
                        }
                        else
                        {
                            if (_3267 == 1)
                            {
                                _3269 = _3246;
                            }
                            else
                            {
                                _3269 = _3250;
                            }
                        }
                        float4 _3308 = float4(in.input_worldPosition, 1.0) * _3269;
                        float _3310 = _3308.w;
                        float3 _3312 = _3308.xyz / float3(_3310);
                        if (_3310 > 0.0)
                        {
                            _3270 = abs(_3312.x) <= 1.0;
                        }
                        else
                        {
                            _3270 = false;
                        }
                        if (_3270)
                        {
                            _3272 = abs(_3312.y) <= 1.0;
                        }
                        else
                        {
                            _3272 = false;
                        }
                        if (_3272)
                        {
                            _3273 = _3312.z >= 0.0;
                        }
                        else
                        {
                            _3273 = false;
                        }
                        if (_3273)
                        {
                            _3274 = _3312.z <= 1.0;
                        }
                        else
                        {
                            _3274 = false;
                        }
                        if (_3274)
                        {
                            _3268 = _3267;
                            _3271 = precise::max(abs(_3312.x), abs(_3312.y));
                            break;
                        }
                        _3267++;
                        continue;
                    }
                    if (_3268 < 0)
                    {
                        _3266 = 1.0;
                        break;
                    }
                    float _3360 = draw.cascadeShadow.data[14].z / float(_3280);
                    bool _3362 = draw.cascadeShadow.data[13].w > 0.5;
                    if (_3268 == 0)
                    {
                        _3269 = _3242;
                    }
                    else
                    {
                        if (_3268 == 1)
                        {
                            _3269 = _3246;
                        }
                        else
                        {
                            _3269 = _3250;
                        }
                    }
                    float4 _3380 = float4(draw.cascadeShadow.data[14].x + (float(_3268) * _3360), draw.cascadeShadow.data[14].y, _3360, draw.cascadeShadow.data[14].w);
                    float _3418;
                    do
                    {
                        float4 _3431 = float4(in.input_worldPosition, 1.0) * _3269;
                        float _3433 = _3431.w;
                        float3 _3419 = _3431.xyz / float3(_3433);
                        bool _3420;
                        if (_3433 <= 0.0)
                        {
                            _3420 = true;
                        }
                        else
                        {
                            _3420 = abs(_3419.x) > 1.0;
                        }
                        if (_3420)
                        {
                            _3420 = true;
                        }
                        else
                        {
                            _3420 = abs(_3419.y) > 1.0;
                        }
                        if (_3420)
                        {
                            _3420 = true;
                        }
                        else
                        {
                            _3420 = _3419.z < 0.0;
                        }
                        if (_3420)
                        {
                            _3420 = true;
                        }
                        else
                        {
                            _3420 = _3419.z > 1.0;
                        }
                        if (_3420)
                        {
                            _3418 = 1.0;
                            break;
                        }
                        float3 _3469 = _3419;
                        float2 _3473 = (_3469.xy * float2(0.5, -0.5)) + float2(0.5);
                        float3 _4885 = _3469;
                        _4885.x = _3473.x;
                        _4885.y = _3473.y;
                        _3419 = _4885;
                        float2 _3479 = _3380.zw * _3264;
                        int _3421;
                        if (_3362)
                        {
                            _3421 = 1;
                        }
                        else
                        {
                            _3421 = 0;
                        }
                        int _3484 = -_3421;
                        int _3422 = _3484;
                        float _3423 = 0.0;
                        float _3426;
                        for (;;)
                        {
                            if (!(_3422 <= _3421))
                            {
                                break;
                            }
                            int _3424 = _3484;
                            for (;;)
                            {
                                if (!(_3424 <= _3421))
                                {
                                    break;
                                }
                                float2 _3517 = _3380.xy + (fast::clamp((_3419.xy * _3479) + float2(float(_3424), float(_3422)), float2(0.5), _3479 - float2(0.5)) / _3264);
                                float _3519 = _3517.y;
                                _3517.y = mix(_3519, 1.0 - _3519, draw.options.z);
                                if ((_3419.z - draw.cascadeShadow.data[13].y) > dot(shadowImage.sample(shadowImageSmplr, _3517).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    _3426 = 1.0;
                                }
                                else
                                {
                                    _3426 = 0.0;
                                }
                                _3424++;
                                _3423 += _3426;
                                continue;
                            }
                            _3422++;
                            continue;
                        }
                        float _3550 = _3423;
                        if (_3421 == 1)
                        {
                            _3423 = 9.0;
                        }
                        else
                        {
                            _3423 = 1.0;
                        }
                        _3418 = 1.0 - ((draw.cascadeShadow.data[13].z * _3550) / _3423);
                        break;
                    } while(false);
                    if (draw.cascadeShadow.data[12].w > 0.0)
                    {
                        _3270 = (_3268 + 1) < _3280;
                    }
                    else
                    {
                        _3270 = false;
                    }
                    if (_3270)
                    {
                        float _3397 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _3271);
                        if (_3397 > 0.0)
                        {
                            int _3401 = _3268 + 1;
                            float4x4 _3275;
                            if (_3401 == 1)
                            {
                                _3275 = _3246;
                            }
                            else
                            {
                                _3275 = _3250;
                            }
                            float4 _3409 = float4(draw.cascadeShadow.data[14].x + (float(_3401) * _3360), draw.cascadeShadow.data[14].y, _3360, draw.cascadeShadow.data[14].w);
                            float _3566;
                            do
                            {
                                float4 _3579 = float4(in.input_worldPosition, 1.0) * _3275;
                                float _3581 = _3579.w;
                                float3 _3567 = _3579.xyz / float3(_3581);
                                bool _3568;
                                if (_3581 <= 0.0)
                                {
                                    _3568 = true;
                                }
                                else
                                {
                                    _3568 = abs(_3567.x) > 1.0;
                                }
                                if (_3568)
                                {
                                    _3568 = true;
                                }
                                else
                                {
                                    _3568 = abs(_3567.y) > 1.0;
                                }
                                if (_3568)
                                {
                                    _3568 = true;
                                }
                                else
                                {
                                    _3568 = _3567.z < 0.0;
                                }
                                if (_3568)
                                {
                                    _3568 = true;
                                }
                                else
                                {
                                    _3568 = _3567.z > 1.0;
                                }
                                if (_3568)
                                {
                                    _3566 = 1.0;
                                    break;
                                }
                                float3 _3617 = _3567;
                                float2 _3621 = (_3617.xy * float2(0.5, -0.5)) + float2(0.5);
                                float3 _4891 = _3617;
                                _4891.x = _3621.x;
                                _4891.y = _3621.y;
                                _3567 = _4891;
                                float2 _3627 = _3409.zw * _3264;
                                int _3569;
                                if (_3362)
                                {
                                    _3569 = 1;
                                }
                                else
                                {
                                    _3569 = 0;
                                }
                                int _3632 = -_3569;
                                int _3570 = _3632;
                                float _3571 = 0.0;
                                float _3574;
                                for (;;)
                                {
                                    if (!(_3570 <= _3569))
                                    {
                                        break;
                                    }
                                    int _3572 = _3632;
                                    for (;;)
                                    {
                                        if (!(_3572 <= _3569))
                                        {
                                            break;
                                        }
                                        float2 _3665 = _3409.xy + (fast::clamp((_3567.xy * _3627) + float2(float(_3572), float(_3570)), float2(0.5), _3627 - float2(0.5)) / _3264);
                                        float _3667 = _3665.y;
                                        _3665.y = mix(_3667, 1.0 - _3667, draw.options.z);
                                        if ((_3567.z - draw.cascadeShadow.data[13].y) > dot(shadowImage.sample(shadowImageSmplr, _3665).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                        {
                                            _3574 = 1.0;
                                        }
                                        else
                                        {
                                            _3574 = 0.0;
                                        }
                                        _3572++;
                                        _3571 += _3574;
                                        continue;
                                    }
                                    _3570++;
                                    continue;
                                }
                                float _3698 = _3571;
                                if (_3569 == 1)
                                {
                                    _3571 = 9.0;
                                }
                                else
                                {
                                    _3571 = 1.0;
                                }
                                _3566 = 1.0 - ((draw.cascadeShadow.data[13].z * _3698) / _3571);
                                break;
                            } while(false);
                            _3266 = mix(_3418, _3566, _3397);
                            break;
                        }
                    }
                    _3266 = _3418;
                    break;
                } while(false);
                blocked = _3266;
            }
            else
            {
                if (directionalShadow)
                {
                    float4 _1906 = draw.shadowView * float4(in.input_worldPosition, 1.0);
                    float _1908 = _1906.w;
                    float3 q = _1906.xyz / float3(_1908);
                    if (_1908 > 0.0)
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
                        float2 _3167 = (q.xy * float2(0.5, -0.5)) + float2(0.5);
                        float2 _3162;
                        if (draw.options.z > 0.0)
                        {
                            _3162 = float2(_3167.x, 1.0 - _3167.y);
                        }
                        else
                        {
                            _3162 = _3167;
                        }
                        uint2 _3186 = uint2(shadowImage.get_width(), shadowImage.get_height());
                        float2 _1971 = float2(1.0) / float2(float(_3186.x), float(_3186.y));
                        if (draw.shadow.w == 3.0)
                        {
                            radius = 1;
                        }
                        else
                        {
                            radius = 0;
                        }
                        int _1981 = -radius;
                        int y = _1981;
                        blocked = 0.0;
                        for (;;)
                        {
                            if (!(y <= radius))
                            {
                                break;
                            }
                            int x = _1981;
                            for (;;)
                            {
                                if (!(x <= radius))
                                {
                                    break;
                                }
                                if ((q.z - draw.shadow.x) > dot(shadowImage.sample(shadowImageSmplr, (_3162 + (float2(float(x), float(y)) * _1971))).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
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
        float _3899;
        float _3949;
        float3 _3950;
        bool _3951;
        int _3952;
        float _3957;
        float3 _4129;
        bool _4130;
        int _4131;
        float _4132;
        float3 _4133;
        float _4350;
        int _4352;
        float4x4 _4353;
        bool _4354;
        float _4355;
        bool _4356;
        bool _4357;
        bool _4358;
        float4x4 _4359;
        float _4502;
        bool _4504;
        int _4505;
        float _4510;
        float _4650;
        bool _4652;
        int _4653;
        float _4658;
        float3 _4798;
        for (;;)
        {
            if (!(radius < int(draw.environment.data[0].w)))
            {
                break;
            }
            int _2065 = 2 * radius;
            int _2066 = 4 + _2065;
            bool _2070 = draw.environment.data[_2066].w > 0.0;
            if (_2070)
            {
                rgb = draw.environment.data[_2066].xyz - in.input_worldPosition;
            }
            else
            {
                rgb = draw.environment.data[_2066].xyz;
            }
            float _2081 = precise::max(length(rgb), 9.9999999747524270787835121154785e-07);
            if (_2070)
            {
                gain = precise::max(1.0 - (_2081 / draw.environment.data[_2066].w), 0.0);
            }
            else
            {
                gain = 1.0;
            }
            int _2099 = 5 + _2065;
            if (dot(draw.spotCones.data[radius].xyz, draw.spotCones.data[radius].xyz) > 0.0)
            {
                _3899 = smoothstep(draw.spotCones.data[radius].w, draw.environment.data[_2099].w, dot(-(rgb / float3(_2081)), draw.spotCones.data[radius].xyz));
            }
            else
            {
                _3899 = 1.0;
            }
            float gain_1 = gain * _3899;
            if (directionalShadow)
            {
                _26 = draw.environment.data[_2066].w == 0.0;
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
                    caster = _2070;
                }
                else
                {
                    caster = false;
                }
                if (caster)
                {
                    _38 = length(draw.environment.data[_2066].xyz - float4(draw.shadowView[3][0], draw.shadowView[3][1], draw.shadowView[3][2], _4942).xyz) < 9.9999997473787516355514526367188e-05;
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
            int _2186 = slot + 5;
            if (draw.boundShadow.data[_2186].z == 4.0)
            {
                _38 = true;
            }
            else
            {
                _38 = draw.boundShadow.data[_2186].z == 5.0;
            }
            if (_38)
            {
                float4x4 _4326 = transpose(float4x4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                float4x4 _4330 = transpose(float4x4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                float4x4 _4334 = transpose(float4x4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                uint2 _4341 = uint2(shadowImage.get_width(), shadowImage.get_height());
                float2 _4348 = float2(float(_4341.x), float(_4341.y));
                do
                {
                    int _4364 = int(draw.cascadeShadow.data[13].x);
                    if (_4364 < 2)
                    {
                        _4350 = 1.0;
                        break;
                    }
                    int _4351 = 0;
                    for (;;)
                    {
                        if (!(_4351 < 3))
                        {
                            _4352 = -1;
                            _4355 = 0.0;
                            break;
                        }
                        if (_4351 >= _4364)
                        {
                            _4352 = -1;
                            _4355 = 0.0;
                            break;
                        }
                        if (_4351 == 0)
                        {
                            _4353 = _4326;
                        }
                        else
                        {
                            if (_4351 == 1)
                            {
                                _4353 = _4330;
                            }
                            else
                            {
                                _4353 = _4334;
                            }
                        }
                        float4 _4392 = float4(in.input_worldPosition, 1.0) * _4353;
                        float _4394 = _4392.w;
                        float3 _4396 = _4392.xyz / float3(_4394);
                        if (_4394 > 0.0)
                        {
                            _4354 = abs(_4396.x) <= 1.0;
                        }
                        else
                        {
                            _4354 = false;
                        }
                        if (_4354)
                        {
                            _4356 = abs(_4396.y) <= 1.0;
                        }
                        else
                        {
                            _4356 = false;
                        }
                        if (_4356)
                        {
                            _4357 = _4396.z >= 0.0;
                        }
                        else
                        {
                            _4357 = false;
                        }
                        if (_4357)
                        {
                            _4358 = _4396.z <= 1.0;
                        }
                        else
                        {
                            _4358 = false;
                        }
                        if (_4358)
                        {
                            _4352 = _4351;
                            _4355 = precise::max(abs(_4396.x), abs(_4396.y));
                            break;
                        }
                        _4351++;
                        continue;
                    }
                    if (_4352 < 0)
                    {
                        _4350 = 1.0;
                        break;
                    }
                    float _4444 = draw.cascadeShadow.data[14].z / float(_4364);
                    bool _4446 = draw.cascadeShadow.data[13].w > 0.5;
                    if (_4352 == 0)
                    {
                        _4353 = _4326;
                    }
                    else
                    {
                        if (_4352 == 1)
                        {
                            _4353 = _4330;
                        }
                        else
                        {
                            _4353 = _4334;
                        }
                    }
                    float4 _4464 = float4(draw.cascadeShadow.data[14].x + (float(_4352) * _4444), draw.cascadeShadow.data[14].y, _4444, draw.cascadeShadow.data[14].w);
                    do
                    {
                        float4 _4515 = float4(in.input_worldPosition, 1.0) * _4353;
                        float _4517 = _4515.w;
                        float3 _4503 = _4515.xyz / float3(_4517);
                        if (_4517 <= 0.0)
                        {
                            _4504 = true;
                        }
                        else
                        {
                            _4504 = abs(_4503.x) > 1.0;
                        }
                        if (_4504)
                        {
                            _4504 = true;
                        }
                        else
                        {
                            _4504 = abs(_4503.y) > 1.0;
                        }
                        if (_4504)
                        {
                            _4504 = true;
                        }
                        else
                        {
                            _4504 = _4503.z < 0.0;
                        }
                        if (_4504)
                        {
                            _4504 = true;
                        }
                        else
                        {
                            _4504 = _4503.z > 1.0;
                        }
                        if (_4504)
                        {
                            _4502 = 1.0;
                            break;
                        }
                        float3 _4553 = _4503;
                        float2 _4557 = (_4553.xy * float2(0.5, -0.5)) + float2(0.5);
                        float3 _4931 = _4553;
                        _4931.x = _4557.x;
                        _4931.y = _4557.y;
                        _4503 = _4931;
                        float2 _4563 = _4464.zw * _4348;
                        if (_4446)
                        {
                            _4505 = 1;
                        }
                        else
                        {
                            _4505 = 0;
                        }
                        int _4568 = -_4505;
                        int _4506 = _4568;
                        float _4507 = 0.0;
                        for (;;)
                        {
                            if (!(_4506 <= _4505))
                            {
                                break;
                            }
                            int _4508 = _4568;
                            for (;;)
                            {
                                if (!(_4508 <= _4505))
                                {
                                    break;
                                }
                                float2 _4601 = _4464.xy + (fast::clamp((_4503.xy * _4563) + float2(float(_4508), float(_4506)), float2(0.5), _4563 - float2(0.5)) / _4348);
                                float _4603 = _4601.y;
                                _4601.y = mix(_4603, 1.0 - _4603, draw.options.z);
                                if ((_4503.z - draw.cascadeShadow.data[13].y) > dot(shadowImage.sample(shadowImageSmplr, _4601).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    _4510 = 1.0;
                                }
                                else
                                {
                                    _4510 = 0.0;
                                }
                                _4508++;
                                _4507 += _4510;
                                continue;
                            }
                            _4506++;
                            continue;
                        }
                        float _4634 = _4507;
                        if (_4505 == 1)
                        {
                            _4507 = 9.0;
                        }
                        else
                        {
                            _4507 = 1.0;
                        }
                        _4502 = 1.0 - ((draw.cascadeShadow.data[13].z * _4634) / _4507);
                        break;
                    } while(false);
                    if (draw.cascadeShadow.data[12].w > 0.0)
                    {
                        _4354 = (_4352 + 1) < _4364;
                    }
                    else
                    {
                        _4354 = false;
                    }
                    if (_4354)
                    {
                        float _4481 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _4355);
                        if (_4481 > 0.0)
                        {
                            int _4485 = _4352 + 1;
                            if (_4485 == 1)
                            {
                                _4359 = _4330;
                            }
                            else
                            {
                                _4359 = _4334;
                            }
                            float4 _4493 = float4(draw.cascadeShadow.data[14].x + (float(_4485) * _4444), draw.cascadeShadow.data[14].y, _4444, draw.cascadeShadow.data[14].w);
                            do
                            {
                                float4 _4663 = float4(in.input_worldPosition, 1.0) * _4359;
                                float _4665 = _4663.w;
                                float3 _4651 = _4663.xyz / float3(_4665);
                                if (_4665 <= 0.0)
                                {
                                    _4652 = true;
                                }
                                else
                                {
                                    _4652 = abs(_4651.x) > 1.0;
                                }
                                if (_4652)
                                {
                                    _4652 = true;
                                }
                                else
                                {
                                    _4652 = abs(_4651.y) > 1.0;
                                }
                                if (_4652)
                                {
                                    _4652 = true;
                                }
                                else
                                {
                                    _4652 = _4651.z < 0.0;
                                }
                                if (_4652)
                                {
                                    _4652 = true;
                                }
                                else
                                {
                                    _4652 = _4651.z > 1.0;
                                }
                                if (_4652)
                                {
                                    _4650 = 1.0;
                                    break;
                                }
                                float3 _4701 = _4651;
                                float2 _4705 = (_4701.xy * float2(0.5, -0.5)) + float2(0.5);
                                float3 _4937 = _4701;
                                _4937.x = _4705.x;
                                _4937.y = _4705.y;
                                _4651 = _4937;
                                float2 _4711 = _4493.zw * _4348;
                                if (_4446)
                                {
                                    _4653 = 1;
                                }
                                else
                                {
                                    _4653 = 0;
                                }
                                int _4716 = -_4653;
                                int _4654 = _4716;
                                float _4655 = 0.0;
                                for (;;)
                                {
                                    if (!(_4654 <= _4653))
                                    {
                                        break;
                                    }
                                    int _4656 = _4716;
                                    for (;;)
                                    {
                                        if (!(_4656 <= _4653))
                                        {
                                            break;
                                        }
                                        float2 _4749 = _4493.xy + (fast::clamp((_4651.xy * _4711) + float2(float(_4656), float(_4654)), float2(0.5), _4711 - float2(0.5)) / _4348);
                                        float _4751 = _4749.y;
                                        _4749.y = mix(_4751, 1.0 - _4751, draw.options.z);
                                        if ((_4651.z - draw.cascadeShadow.data[13].y) > dot(shadowImage.sample(shadowImageSmplr, _4749).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                        {
                                            _4658 = 1.0;
                                        }
                                        else
                                        {
                                            _4658 = 0.0;
                                        }
                                        _4656++;
                                        _4655 += _4658;
                                        continue;
                                    }
                                    _4654++;
                                    continue;
                                }
                                float _4782 = _4655;
                                if (_4653 == 1)
                                {
                                    _4655 = 9.0;
                                }
                                else
                                {
                                    _4655 = 1.0;
                                }
                                _4650 = 1.0 - ((draw.cascadeShadow.data[13].z * _4782) / _4655);
                                break;
                            } while(false);
                            _4350 = mix(_4502, _4650, _4481);
                            break;
                        }
                    }
                    _4350 = _4502;
                    break;
                } while(false);
                occlusion_1 = occlusion * _4350;
            }
            else
            {
                if (draw.boundShadow.data[_2186].z > 0.0)
                {
                    float4x4 _3933 = transpose(float4x4(draw.boundShadow.data[slot], draw.boundShadow.data[slot + 1], draw.boundShadow.data[slot + 2], draw.boundShadow.data[slot + 3]));
                    int _2220 = slot + 4;
                    uint2 _3940 = uint2(shadowImage.get_width(), shadowImage.get_height());
                    float2 _3947 = float2(float(_3940.x), float(_3940.y));
                    do
                    {
                        float2 _3962 = draw.boundShadow.data[_2220].zw * _3947;
                        if (draw.boundShadow.data[_2186].z == 2.0)
                        {
                            float3 _4017 = in.input_worldPosition - float4(_3933[0].w, _3933[1].w, _3933[2].w, _4942).xyz;
                            do
                            {
                                float3 _4137 = abs(_4017);
                                float _4138 = _4137.x;
                                float _4139 = _4137.y;
                                if (_4138 >= _4139)
                                {
                                    _4130 = _4138 >= _4137.z;
                                }
                                else
                                {
                                    _4130 = false;
                                }
                                if (_4130)
                                {
                                    bool _4184 = _4017.x >= 0.0;
                                    if (_4184)
                                    {
                                        _4131 = 0;
                                    }
                                    else
                                    {
                                        _4131 = 1;
                                    }
                                    if (_4184)
                                    {
                                        _4132 = _4017.z;
                                    }
                                    else
                                    {
                                        _4132 = -_4017.z;
                                    }
                                    _4133 = float3(_4132, _4017.y, _4138);
                                }
                                else
                                {
                                    float _4148 = _4137.z;
                                    if (_4139 >= _4148)
                                    {
                                        bool _4167 = _4017.y >= 0.0;
                                        if (_4167)
                                        {
                                            _4131 = 2;
                                        }
                                        else
                                        {
                                            _4131 = 3;
                                        }
                                        if (_4167)
                                        {
                                            _4132 = -_4017.z;
                                        }
                                        else
                                        {
                                            _4132 = _4017.z;
                                        }
                                        _4133 = float3(-_4017.x, _4132, _4139);
                                    }
                                    else
                                    {
                                        bool _4152 = _4017.z >= 0.0;
                                        if (_4152)
                                        {
                                            _4131 = 4;
                                        }
                                        else
                                        {
                                            _4131 = 5;
                                        }
                                        if (_4152)
                                        {
                                            _4132 = -_4017.x;
                                        }
                                        else
                                        {
                                            _4132 = _4017.x;
                                        }
                                        _4133 = float3(_4132, _4017.y, _4148);
                                    }
                                }
                                float4 _4258 = float4(_4942, _4942, _4942, _3933[3].x);
                                float _4199 = _4258.w;
                                float4 _4277 = float4(_4942, _4942, _4942, _3933[3].y);
                                float _4201 = _4277.w;
                                if (_4133.z < _4199)
                                {
                                    _4130 = true;
                                }
                                else
                                {
                                    _4130 = _4133.z > _4201;
                                }
                                if (_4130)
                                {
                                    _4129 = float3(0.0, 0.0, -1.0);
                                    break;
                                }
                                float2 _4212 = float2(1.5, 1.0) / _3962;
                                _4129 = float3((fast::clamp(((_4133.xy * float2(0.5, -0.5)) / float2(_4133.z)) + float2(0.5), _4212, float2(1.0) - _4212) + float2(float(_4131 - 3 * (_4131 / 3)), float(_4131 / 3))) * float2(0.3333333432674407958984375, 0.5), (_4201 / (_4201 - _4199)) * (1.0 - (_4199 / _4133.z)));
                                break;
                            } while(false);
                            _3950 = _4129;
                            if (_4129.z < 0.0)
                            {
                                _3949 = 1.0;
                                break;
                            }
                        }
                        else
                        {
                            float4 _3967 = float4(in.input_worldPosition, 1.0) * _3933;
                            float _3969 = _3967.w;
                            _3950 = _3967.xyz / float3(_3969);
                            if (_3969 <= 0.0)
                            {
                                _3951 = true;
                            }
                            else
                            {
                                _3951 = abs(_3950.x) > 1.0;
                            }
                            if (_3951)
                            {
                                _3951 = true;
                            }
                            else
                            {
                                _3951 = abs(_3950.y) > 1.0;
                            }
                            if (_3951)
                            {
                                _3951 = true;
                            }
                            else
                            {
                                _3951 = _3950.z < 0.0;
                            }
                            if (_3951)
                            {
                                _3951 = true;
                            }
                            else
                            {
                                _3951 = _3950.z > 1.0;
                            }
                            if (_3951)
                            {
                                _3949 = 1.0;
                                break;
                            }
                            float3 _4005 = _3950;
                            float2 _4009 = (_4005.xy * float2(0.5, -0.5)) + float2(0.5);
                            float3 _4913 = _4005;
                            _4913.x = _4009.x;
                            _4913.y = _4009.y;
                            _3950 = _4913;
                        }
                        if (draw.boundShadow.data[_2186].z == 3.0)
                        {
                            _3952 = 1;
                        }
                        else
                        {
                            _3952 = 0;
                        }
                        int _4029 = -_3952;
                        int _3953 = _4029;
                        float _3954 = 0.0;
                        for (;;)
                        {
                            if (!(_3953 <= _3952))
                            {
                                break;
                            }
                            int _3955 = _4029;
                            for (;;)
                            {
                                if (!(_3955 <= _3952))
                                {
                                    break;
                                }
                                float2 _4062 = draw.boundShadow.data[_2220].xy + (fast::clamp((_3950.xy * _3962) + float2(float(_3955), float(_3953)), float2(0.5), _3962 - float2(0.5)) / _3947);
                                float _4064 = _4062.y;
                                _4062.y = mix(_4064, 1.0 - _4064, draw.options.z);
                                if ((_3950.z - draw.boundShadow.data[_2186].x) > dot(shadowImage.sample(shadowImageSmplr, _4062).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                {
                                    _3957 = 1.0;
                                }
                                else
                                {
                                    _3957 = 0.0;
                                }
                                _3955++;
                                _3954 += _3957;
                                continue;
                            }
                            _3953++;
                            continue;
                        }
                        float _4097 = _3954;
                        if (_3952 == 1)
                        {
                            _3954 = 9.0;
                        }
                        else
                        {
                            _3954 = 1.0;
                        }
                        _3949 = 1.0 - ((draw.boundShadow.data[_2186].y * _4097) / _3954);
                        break;
                    } while(false);
                    occlusion_1 = occlusion * _3949;
                }
                else
                {
                    occlusion_1 = occlusion;
                }
            }
            float3 radiance = ((draw.environment.data[_2099].xyz * gain_1) * gain_1) * occlusion_1;
            float3 direction = rgb / float3(_2081);
            if (draw.physical.x > 0.0)
            {
                do
                {
                    float _4803 = precise::max(dot(normal, direction), 0.0);
                    if (_4803 <= 0.0)
                    {
                        _4798 = float3(0.0);
                        break;
                    }
                    float _4808 = precise::max(dot(normal, eye), 0.001000000047497451305389404296875);
                    float3 _4809 = eye + direction;
                    float3 _4813 = _4809 * rsqrt(precise::max(dot(_4809, _4809), 9.9999999747524270787835121154785e-07));
                    float _4815 = precise::max(dot(normal, _4813), 0.0);
                    float _4818 = precise::max(roughness, 0.0900000035762786865234375);
                    float _4821 = ((_4818 * _4818) * _4818) * _4818;
                    float _4825 = ((_4815 * _4815) * (_4821 - 1.0)) + 1.0;
                    float _4830 = 1.0 - _4821;
                    float3 _4844 = mix(float3(0.039999999105930328369140625), albedo, float3(metallic));
                    float3 _4849 = _4844 + ((float3(1.0) - _4844) * powr(1.0 - fast::clamp(dot(eye, _4813), 0.0, 1.0), 5.0));
                    _4798 = (((((float3(1.0) - _4849) * albedo) * (1.0 - metallic)) * float3(0.3183098733425140380859375)) + ((_4849 * (_4821 / ((3.1415927410125732421875 * _4825) * _4825))) * (0.5 / precise::max((_4803 * sqrt(((_4808 * _4808) * _4830) + _4821)) + (_4808 * sqrt(((_4803 * _4803) * _4830) + _4821)), 9.9999997473787516355514526367188e-06)))) * _4803;
                    break;
                } while(false);
                reflected += (radiance * _4798);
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
        float3 _2628 = fogOffset / float3(precise::max(length(fogOffset), 9.9999999747524270787835121154785e-07));
        float3 sun;
        if (draw.environment.data[3].y > 0.0)
        {
            radius = 0;
            for (;;)
            {
                bool _213_ladder_break = false;
                do
                {
                    if (!(radius < int(draw.environment.data[0].w)))
                    {
                        sun = draw.environment.data[1].xyz;
                        _213_ladder_break = true;
                        break;
                    }
                    int _2643 = 2 * radius;
                    int _2644 = 4 + _2643;
                    if (draw.environment.data[_2644].w != 0.0)
                    {
                        break;
                    }
                    if (length(draw.environment.data[22].xyz) > 0.0)
                    {
                        sun = draw.environment.data[22].xyz;
                    }
                    else
                    {
                        sun = draw.environment.data[_2644].xyz;
                    }
                    float _2682 = draw.environment.data[3].z * draw.environment.data[3].z;
                    sun = draw.environment.data[1].xyz + (((draw.environment.data[5 + _2643].xyz * draw.environment.data[3].y) * (1.0 - _2682)) / float3(powr(precise::max((1.0 + _2682) - ((2.0 * draw.environment.data[3].z) * dot(_2628, fast::normalize(sun))), 9.9999997473787516355514526367188e-05), 1.5)));
                    _213_ladder_break = true;
                    break;
                } while(false);
                if (_213_ladder_break)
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

