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

static float _5413;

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
static float4 entryPointParam_mesh3dFragment;

struct SPIRV_Cross_Input
{
    float3 input_worldPosition : TEXCOORD0;
    float3 input_worldNormal : TEXCOORD1;
    float2 input_texcoord : TEXCOORD2;
    float4 input_vertexColor : TEXCOORD3;
    float3 garnet_link4 : TEXCOORD4;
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
    bool _3360 = false;
    do
    {
        if ((dot(draw_clipPlane.xyz, input_worldPosition) + draw_clipPlane.w) < 0.0f)
        {
            discard;
        }
        float3 _3062 = float3(input_texcoord, 1.0f);
        float _3066 = dot(draw_uvU.xyz, _3062);
        float _3070 = dot(draw_uvV.xyz, _3062);
        float2 _3059;
        if (draw_options.y > 0.0f)
        {
            _3059 = float2(_3066, 1.0f - _3070);
        }
        else
        {
            _3059 = float2(_3066, _3070);
        }
        float4 _sampled = base.Sample(_base_sampler, _3059);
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
            float3 _376 = frac(float3(1.0f, 255.0f, 65025.0f) * clamp(gl_FragCoord.z, 0.0f, 0.999999940395355224609375f));
            float2 _382 = _376.xy - (_376.yz * 0.0039215688593685626983642578125f.xx);
            float3 _5343 = _376;
            _5343.x = _382.x;
            _5343.y = _382.y;
            entryPointParam_mesh3dFragment = float4(_5343, 1.0f);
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
            uint _3088_dummy_parameter;
            uint2 _3088 = spvTextureSize(sceneDepthImage, uint(0), _3088_dummy_parameter);
            float4 _sampled_1 = sceneDepthImage.Load(int3(int3(clamp(int2(floor(gl_FragCoord.xy)), int2(0, 0), int2(float2(float(_3088.x), float(_3088.y))) - int2(1, 1)), 0).xy, 0));
            float sceneD = _sampled_1.x;
            if (sceneD < 1.0f)
            {
                float2 _464 = ((gl_FragCoord.xy * draw_sceneDepthParams.xy) * 2.0f) - 1.0f.xx;
                _464.y = _464.y * draw_sceneDepthParams.w;
                float4 _478 = mul(draw_inverseViewProjection, float4(_464, sceneD, 1.0f));
                alpha *= smoothstep(0.0f, draw_sceneDepthParams.z, length((_478.xyz / _478.w.xxx) - input_worldPosition));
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
            float4 _5349 = texel;
            _5349.x = normal.x;
            _5349.y = normal.y;
            _5349.z = normal.z;
            texel = _5349;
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
            float2 _3112;
            if (draw_mapFlags.x < 0.0f)
            {
                _3112 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
            }
            else
            {
                _3112 = input_texcoord;
            }
            float4 _sampled_2 = metallicRoughnessMap.Sample(_metallicRoughnessMap_sampler, _3112);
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
            float2 _3124;
            if (draw_mapFlags.y < 0.0f)
            {
                _3124 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
            }
            else
            {
                _3124 = input_texcoord;
            }
            float4 _sampled_3 = normalMap.Sample(_normalMap_sampler, _3124);
            float3 _3138 = ddx(input_worldPosition);
            float3 _3145 = ddy(input_worldPosition);
            float3 _3142 = -_3145;
            float2 _3148 = ddx(input_texcoord);
            float2 _3155 = ddy(input_texcoord);
            float2 _3152 = -_3155;
            float3 _3157;
            do
            {
                float _3163 = _3148.x;
                float _3164 = _3152.y;
                float _3166 = _3148.y;
                float _3167 = _3152.x;
                float _3169 = (_3163 * _3164) - (_3166 * _3167);
                if (abs(_3169) < 9.999999717180685365747194737196e-10f)
                {
                    _3157 = normal;
                    break;
                }
                float _3222;
                if (_3169 > 0.0f)
                {
                    _3222 = 1.0f;
                }
                else
                {
                    if (_3169 < 0.0f)
                    {
                        _3222 = -1.0f;
                    }
                    else
                    {
                        _3222 = 0.0f;
                    }
                }
                float3 _3178 = ((_3138 * _3164) - (_3142 * _3166)) * _3222;
                float3 _3181 = _3178 - (normal * dot(normal, _3178));
                float _3182 = dot(_3181, _3181);
                if (_3182 < 9.9999999600419720025001879548654e-13f)
                {
                    _3157 = normal;
                    break;
                }
                float3 _3187 = _3181 * rsqrt(_3182);
                float3 _3188 = cross(normal, _3187);
                float _3158;
                if (dot(_3188, ((_3142 * _3163) - (_3138 * _3167)) * _3222) < 0.0f)
                {
                    _3158 = -1.0f;
                }
                else
                {
                    _3158 = 1.0f;
                }
                float3 _3202 = (_sampled_3.xyz * 2.0f) - 1.0f.xxx;
                float3 _3212 = ((_3187 * (_3202.x * draw_physical.w)) + ((_3188 * _3158) * (_3202.y * draw_physical.w))) + (normal * _3202.z);
                float3 _3159;
                if (dot(_3212, _3212) > 9.9999999600419720025001879548654e-13f)
                {
                    _3159 = normalize(_3212);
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
        if (draw_mapFlags.z != 0.0f)
        {
            float2 _3234;
            if (draw_mapFlags.z < 0.0f)
            {
                _3234 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
            }
            else
            {
                _3234 = input_texcoord;
            }
            ambientOcclusion = lerp(1.0f, occlusionMap.Sample(_occlusionMap_sampler, _3234).x, draw_emission.w);
        }
        else
        {
            ambientOcclusion = 1.0f;
        }
        float3 mappedEmission;
        if (draw_mapFlags.w != 0.0f)
        {
            float2 _3246;
            if (draw_mapFlags.w < 0.0f)
            {
                _3246 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
            }
            else
            {
                _3246 = input_texcoord;
            }
            mappedEmission = draw_emission.xyz * emissiveMap.Sample(_emissiveMap_sampler, _3246).xyz;
        }
        else
        {
            mappedEmission = draw_emission.xyz;
        }
        float3 albedo = (texel.xyz * draw_tint.xyz) * input_vertexColor.xyz;
        int debugView = int(draw_options.w + 0.5f);
        if (debugView != 0)
        {
            float4 _3259;
            do
            {
                if (debugView == 1)
                {
                    _3259 = float4(0.819999992847442626953125f, 0.89999997615814208984375f, 1.0f, 1.0f);
                    break;
                }
                if (debugView == 2)
                {
                    _3259 = float4(albedo * alpha, alpha);
                    break;
                }
                if (debugView == 3)
                {
                    _3259 = float4((normal * 0.5f) + 0.5f.xxx, 1.0f);
                    break;
                }
                if (debugView == 4)
                {
                    float _3290 = exp(length(input_worldPosition - draw_environment.data[2].xyz) * (-0.039999999105930328369140625f));
                    _3259 = float4(_3290, _3290, _3290, 1.0f);
                    break;
                }
                if (debugView == 5)
                {
                    _3259 = float4(0.10999999940395355224609375f, 0.04500000178813934326171875f, 0.017999999225139617919921875f, 0.10999999940395355224609375f);
                    break;
                }
                float4x4 _3351 = transpose(float4x4(draw_cascadeShadow.data[0], draw_cascadeShadow.data[1], draw_cascadeShadow.data[2], draw_cascadeShadow.data[3]));
                float4x4 _3355 = transpose(float4x4(draw_cascadeShadow.data[4], draw_cascadeShadow.data[5], draw_cascadeShadow.data[6], draw_cascadeShadow.data[7]));
                float4x4 _3359 = transpose(float4x4(draw_cascadeShadow.data[8], draw_cascadeShadow.data[9], draw_cascadeShadow.data[10], draw_cascadeShadow.data[11]));
                _3360 = false;
                int _3361;
                do
                {
                    int _3372 = int(draw_cascadeShadow.data[13].x);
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
                        float4 _3400 = mul(_3363, float4(input_worldPosition, 1.0f));
                        float _3402 = _3400.w;
                        float3 _3404 = _3400.xyz / _3402.xxx;
                        if (_3402 > 0.0f)
                        {
                            _3364 = abs(_3404.x) <= 1.0f;
                        }
                        else
                        {
                            _3364 = false;
                        }
                        if (_3364)
                        {
                            _3365 = abs(_3404.y) <= 1.0f;
                        }
                        else
                        {
                            _3365 = false;
                        }
                        if (_3365)
                        {
                            _3366 = _3404.z >= 0.0f;
                        }
                        else
                        {
                            _3366 = false;
                        }
                        if (_3366)
                        {
                            _3367 = _3404.z <= 1.0f;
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
                    _3260 = float3(1.0f, 0.25f, 0.20000000298023223876953125f);
                }
                else
                {
                    if (_3361 == 1)
                    {
                        _3260 = float3(0.25f, 1.0f, 0.300000011920928955078125f);
                    }
                    else
                    {
                        if (_3361 == 2)
                        {
                            _3260 = float3(0.300000011920928955078125f, 0.449999988079071044921875f, 1.0f);
                        }
                        else
                        {
                            _3260 = 0.5f.xxx;
                        }
                    }
                }
                _3259 = float4(_3260 * ((dot(albedo, float3(0.2989999949932098388671875f, 0.58700001239776611328125f, 0.114000000059604644775390625f)) * 0.5f) + 0.5f), 1.0f);
                break;
            } while(false);
            entryPointParam_mesh3dFragment = _3259;
            break;
        }
        float3 toEye = draw_environment.data[2].xyz - input_worldPosition;
        float3 eye = toEye * rsqrt(max(dot(toEye, toEye), 9.9999999747524270787835121154785e-07f));
        float3 _3448 = normal * normal;
        float3 _3445;
        if (normal.x >= 0.0f)
        {
            _3445 = draw_diffuseProbe.data[0].xyz;
        }
        else
        {
            _3445 = draw_diffuseProbe.data[1].xyz;
        }
        float3 _3455 = _3445;
        if (normal.y >= 0.0f)
        {
            _3445 = draw_diffuseProbe.data[2].xyz;
        }
        else
        {
            _3445 = draw_diffuseProbe.data[3].xyz;
        }
        float3 _3463 = _3445;
        if (normal.z >= 0.0f)
        {
            _3445 = draw_diffuseProbe.data[4].xyz;
        }
        else
        {
            _3445 = draw_diffuseProbe.data[5].xyz;
        }
        float3 reflected_1 = (((draw_environment.data[0].xyz + (((_3455 * _3448.x) + (_3463 * _3448.y)) + (_3445 * _3448.z))) * albedo) * (1.0f - metallic)) * ambientOcclusion;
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
            float3 _3475;
            if (dot(eye, eye) > 0.0f)
            {
                _3475 = normalize(reflect(-eye, normal));
            }
            else
            {
                _3475 = normal;
            }
            float3 _3476;
            if (abs(_3475.y) < 0.89999997615814208984375f)
            {
                _3476 = float3(0.0f, 1.0f, 0.0f);
            }
            else
            {
                _3476 = float3(1.0f, 0.0f, 0.0f);
            }
            float3 _3497 = normalize(cross(_3476, _3475));
            float _3500 = roughness * roughness;
            float _3572 = acos(clamp(_3475.y, -1.0f, 1.0f)) * 0.3183098733425140380859375f;
            float3 _3507 = _3497 * _3500;
            float3 _3510 = normalize(_3475 + _3507);
            float _3586 = acos(clamp(_3510.y, -1.0f, 1.0f)) * 0.3183098733425140380859375f;
            float3 _3518 = normalize(_3475 - _3507);
            float _3600 = acos(clamp(_3518.y, -1.0f, 1.0f)) * 0.3183098733425140380859375f;
            float3 _3525 = cross(_3475, _3497) * _3500;
            float3 _3528 = normalize(_3475 + _3525);
            float _3614 = acos(clamp(_3528.y, -1.0f, 1.0f)) * 0.3183098733425140380859375f;
            float3 _3537 = normalize(_3475 - _3525);
            float _3628 = acos(clamp(_3537.y, -1.0f, 1.0f)) * 0.3183098733425140380859375f;
            float3 _3545 = lerp(0.039999999105930328369140625f.xxx, albedo, metallic.xxx);
            float3 _3560 = lerp(specularImage.Sample(_specularImage_sampler, float2(frac(atan2(_3475.z, _3475.x) * 0.15915493667125701904296875f), lerp(_3572, 1.0f - _3572, draw_environment.data[21].w))).xyz, (((specularImage.Sample(_specularImage_sampler, float2(frac(atan2(_3510.z, _3510.x) * 0.15915493667125701904296875f), lerp(_3586, 1.0f - _3586, draw_environment.data[21].w))).xyz + specularImage.Sample(_specularImage_sampler, float2(frac(atan2(_3518.z, _3518.x) * 0.15915493667125701904296875f), lerp(_3600, 1.0f - _3600, draw_environment.data[21].w))).xyz) + specularImage.Sample(_specularImage_sampler, float2(frac(atan2(_3528.z, _3528.x) * 0.15915493667125701904296875f), lerp(_3614, 1.0f - _3614, draw_environment.data[21].w))).xyz) + specularImage.Sample(_specularImage_sampler, float2(frac(atan2(_3537.z, _3537.x) * 0.15915493667125701904296875f), lerp(_3628, 1.0f - _3628, draw_environment.data[21].w))).xyz) * 0.25f, (_3500 * 0.800000011920928955078125f).xxx) * (_3545 + ((max((1.0f - roughness).xxx, _3545) - _3545) * pow(1.0f - max(dot(normal, eye), 0.0f), 5.0f)));
            reflected = reflected_1 + ((_3560 * draw_environment.data[21].z) * ambientOcclusion);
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
        bool _26;
        float blocked;
        int radius;
        if (draw_shadow.w == 2.0f)
        {
            float3 _1438 = input_worldPosition - float4(draw_shadowView[0].w, draw_shadowView[1].w, draw_shadowView[2].w, _5413).xyz;
            uint _4208_dummy_parameter;
            uint2 _4208 = spvTextureSize(shadowImage, uint(0), _4208_dummy_parameter);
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
                    bool _4272 = _1438.x >= 0.0f;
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
                        bool _4255 = _1438.y >= 0.0f;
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
                        bool _4240 = _1438.z >= 0.0f;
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
                float4 _4346 = float4(_5413, _5413, _5413, draw_shadowView[3].x);
                float _4287 = _4346.w;
                float4 _4365 = float4(_5413, _5413, _5413, draw_shadowView[3].y);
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
                    _4217 = float3(0.0f, 0.0f, -1.0f);
                    break;
                }
                float2 _4300 = float2(1.5f, 1.0f) / float2(float(_4208.x), float(_4208.y));
                _4217 = float3((clamp(((_4221.xy * float2(0.5f, -0.5f)) / _4221.z.xx) + 0.5f.xx, _4300, 1.0f.xx - _4300) + float2(float(_4219 - 3 * (_4219 / 3)), float(_4219 / 3))) * float2(0.3333333432674407958984375f, 0.5f), (_4289 / (_4289 - _4287)) * (1.0f - (_4287 / _4221.z)));
                break;
            } while(false);
            float2 _31;
            if (draw_options.z > 0.0f)
            {
                _31 = float2(_4217.x, 1.0f - _4217.y);
            }
            else
            {
                _31 = _4217.xy;
            }
            if ((_4217.z - draw_shadow.x) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _31, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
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
                _26 = true;
            }
            else
            {
                _26 = draw_shadow.w == 5.0f;
            }
            if (_26)
            {
                float4x4 _3712 = transpose(float4x4(draw_cascadeShadow.data[0], draw_cascadeShadow.data[1], draw_cascadeShadow.data[2], draw_cascadeShadow.data[3]));
                float4x4 _3716 = transpose(float4x4(draw_cascadeShadow.data[4], draw_cascadeShadow.data[5], draw_cascadeShadow.data[6], draw_cascadeShadow.data[7]));
                float4x4 _3720 = transpose(float4x4(draw_cascadeShadow.data[8], draw_cascadeShadow.data[9], draw_cascadeShadow.data[10], draw_cascadeShadow.data[11]));
                uint _3727_dummy_parameter;
                uint2 _3727 = spvTextureSize(shadowImage, uint(0), _3727_dummy_parameter);
                float2 _3734 = float2(float(_3727.x), float(_3727.y));
                float _3736;
                do
                {
                    int _3750 = int(draw_cascadeShadow.data[13].x);
                    if (_3750 < 2)
                    {
                        _3736 = 1.0f;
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
                            _3741 = 0.0f;
                            break;
                        }
                        if (_3737 >= _3750)
                        {
                            _3738 = -1;
                            _3741 = 0.0f;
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
                        float4 _3778 = mul(_3739, float4(input_worldPosition, 1.0f));
                        float _3780 = _3778.w;
                        float3 _3782 = _3778.xyz / _3780.xxx;
                        if (_3780 > 0.0f)
                        {
                            _3740 = abs(_3782.x) <= 1.0f;
                        }
                        else
                        {
                            _3740 = false;
                        }
                        if (_3740)
                        {
                            _3742 = abs(_3782.y) <= 1.0f;
                        }
                        else
                        {
                            _3742 = false;
                        }
                        if (_3742)
                        {
                            _3743 = _3782.z >= 0.0f;
                        }
                        else
                        {
                            _3743 = false;
                        }
                        if (_3743)
                        {
                            _3744 = _3782.z <= 1.0f;
                        }
                        else
                        {
                            _3744 = false;
                        }
                        if (_3744)
                        {
                            _3738 = _3737;
                            _3741 = max(abs(_3782.x), abs(_3782.y));
                            break;
                        }
                        _3737++;
                        continue;
                    }
                    if (_3738 < 0)
                    {
                        _3736 = 1.0f;
                        break;
                    }
                    float _3830 = draw_cascadeShadow.data[14].z / float(_3750);
                    bool _3832 = draw_cascadeShadow.data[13].w > 0.5f;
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
                    float4 _3850 = float4(draw_cascadeShadow.data[14].x + (float(_3738) * _3830), draw_cascadeShadow.data[14].y, _3830, draw_cascadeShadow.data[14].w);
                    float _3888;
                    do
                    {
                        float4 _3901 = mul(_3739, float4(input_worldPosition, 1.0f));
                        float _3903 = _3901.w;
                        float3 _3889 = _3901.xyz / _3903.xxx;
                        bool _3890;
                        if (_3903 <= 0.0f)
                        {
                            _3890 = true;
                        }
                        else
                        {
                            _3890 = abs(_3889.x) > 1.0f;
                        }
                        if (_3890)
                        {
                            _3890 = true;
                        }
                        else
                        {
                            _3890 = abs(_3889.y) > 1.0f;
                        }
                        if (_3890)
                        {
                            _3890 = true;
                        }
                        else
                        {
                            _3890 = _3889.z < 0.0f;
                        }
                        if (_3890)
                        {
                            _3890 = true;
                        }
                        else
                        {
                            _3890 = _3889.z > 1.0f;
                        }
                        if (_3890)
                        {
                            _3888 = 1.0f;
                            break;
                        }
                        float3 _3939 = _3889;
                        float2 _3943 = (_3939.xy * float2(0.5f, -0.5f)) + 0.5f.xx;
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
                        float _3893 = 0.0f;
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
                                float2 _3987 = _3850.xy + (clamp((_3889.xy * _3949) + float2(float(_3894), float(_3892)), 0.5f.xx, _3949 - 0.5f.xx) / _3734);
                                float _3989 = _3987.y;
                                _3987.y = lerp(_3989, 1.0f - _3989, draw_options.z);
                                if ((_3889.z - draw_cascadeShadow.data[13].y) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _3987, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                                {
                                    _3896 = 1.0f;
                                }
                                else
                                {
                                    _3896 = 0.0f;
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
                            _3893 = 9.0f;
                        }
                        else
                        {
                            _3893 = 1.0f;
                        }
                        _3888 = 1.0f - ((draw_cascadeShadow.data[13].z * _4020) / _3893);
                        break;
                    } while(false);
                    if (draw_cascadeShadow.data[12].w > 0.0f)
                    {
                        _3740 = (_3738 + 1) < _3750;
                    }
                    else
                    {
                        _3740 = false;
                    }
                    if (_3740)
                    {
                        float _3867 = smoothstep(1.0f - draw_cascadeShadow.data[12].w, 1.0f, _3741);
                        if (_3867 > 0.0f)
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
                            float4 _3879 = float4(draw_cascadeShadow.data[14].x + (float(_3871) * _3830), draw_cascadeShadow.data[14].y, _3830, draw_cascadeShadow.data[14].w);
                            float _4036;
                            do
                            {
                                float4 _4049 = mul(_3745, float4(input_worldPosition, 1.0f));
                                float _4051 = _4049.w;
                                float3 _4037 = _4049.xyz / _4051.xxx;
                                bool _4038;
                                if (_4051 <= 0.0f)
                                {
                                    _4038 = true;
                                }
                                else
                                {
                                    _4038 = abs(_4037.x) > 1.0f;
                                }
                                if (_4038)
                                {
                                    _4038 = true;
                                }
                                else
                                {
                                    _4038 = abs(_4037.y) > 1.0f;
                                }
                                if (_4038)
                                {
                                    _4038 = true;
                                }
                                else
                                {
                                    _4038 = _4037.z < 0.0f;
                                }
                                if (_4038)
                                {
                                    _4038 = true;
                                }
                                else
                                {
                                    _4038 = _4037.z > 1.0f;
                                }
                                if (_4038)
                                {
                                    _4036 = 1.0f;
                                    break;
                                }
                                float3 _4087 = _4037;
                                float2 _4091 = (_4087.xy * float2(0.5f, -0.5f)) + 0.5f.xx;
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
                                float _4041 = 0.0f;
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
                                        float2 _4135 = _3879.xy + (clamp((_4037.xy * _4097) + float2(float(_4042), float(_4040)), 0.5f.xx, _4097 - 0.5f.xx) / _3734);
                                        float _4137 = _4135.y;
                                        _4135.y = lerp(_4137, 1.0f - _4137, draw_options.z);
                                        if ((_4037.z - draw_cascadeShadow.data[13].y) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _4135, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                                        {
                                            _4044 = 1.0f;
                                        }
                                        else
                                        {
                                            _4044 = 0.0f;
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
                                    _4041 = 9.0f;
                                }
                                else
                                {
                                    _4041 = 1.0f;
                                }
                                _4036 = 1.0f - ((draw_cascadeShadow.data[13].z * _4168) / _4041);
                                break;
                            } while(false);
                            _3736 = lerp(_3888, _4036, _3867);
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
                    float4 _2178 = mul(draw_shadowView, float4(input_worldPosition, 1.0f));
                    float _2180 = _2178.w;
                    float3 q = _2178.xyz / _2180.xxx;
                    if (_2180 > 0.0f)
                    {
                        float2 _2186 = abs(q.xy);
                        _26 = all(bool2(_2186.x <= 1.0f.xx.x, _2186.y <= 1.0f.xx.y));
                    }
                    else
                    {
                        _26 = false;
                    }
                    if (_26)
                    {
                        _26 = q.z >= 0.0f;
                    }
                    else
                    {
                        _26 = false;
                    }
                    if (_26)
                    {
                        _26 = q.z <= 1.0f;
                    }
                    else
                    {
                        _26 = false;
                    }
                    if (_26)
                    {
                        float2 _3637 = (q.xy * float2(0.5f, -0.5f)) + 0.5f.xx;
                        float2 _3632;
                        if (draw_options.z > 0.0f)
                        {
                            _3632 = float2(_3637.x, 1.0f - _3637.y);
                        }
                        else
                        {
                            _3632 = _3637;
                        }
                        uint _3656_dummy_parameter;
                        uint2 _3656 = spvTextureSize(shadowImage, uint(0), _3656_dummy_parameter);
                        float2 _2243 = 1.0f.xx / float2(float(_3656.x), float(_3656.y));
                        if (draw_shadow.w == 3.0f)
                        {
                            radius = 1;
                        }
                        else
                        {
                            radius = 0;
                        }
                        int _2253 = -radius;
                        int y = _2253;
                        blocked = 0.0f;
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
                                if ((q.z - draw_shadow.x) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _3632 + (float2(float(x), float(y)) * _2243), 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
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
            if (!(radius < int(draw_environment.data[0].w)))
            {
                break;
            }
            int _2337 = 2 * radius;
            int _2338 = 4 + _2337;
            bool _2342 = draw_environment.data[_2338].w > 0.0f;
            if (_2342)
            {
                rgb = draw_environment.data[_2338].xyz - input_worldPosition;
            }
            else
            {
                rgb = draw_environment.data[_2338].xyz;
            }
            float _2353 = max(length(rgb), 9.9999999747524270787835121154785e-07f);
            if (_2342)
            {
                gain = max(1.0f - (_2353 / draw_environment.data[_2338].w), 0.0f);
            }
            else
            {
                gain = 1.0f;
            }
            int _2371 = 5 + _2337;
            if (dot(draw_spotCones.data[radius].xyz, draw_spotCones.data[radius].xyz) > 0.0f)
            {
                _4369 = smoothstep(draw_spotCones.data[radius].w, draw_environment.data[_2371].w, dot(-(rgb / _2353.xxx), draw_spotCones.data[radius].xyz));
            }
            else
            {
                _4369 = 1.0f;
            }
            float gain_1 = gain * _4369;
            if (directionalShadow)
            {
                _26 = draw_environment.data[_2338].w == 0.0f;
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
                if (draw_shadow.w == 2.0f)
                {
                    caster = _2342;
                }
                else
                {
                    caster = false;
                }
                if (caster)
                {
                    _38 = length(draw_environment.data[_2338].xyz - float4(draw_shadowView[0].w, draw_shadowView[1].w, draw_shadowView[2].w, _5413).xyz) < 9.9999997473787516355514526367188e-05f;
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
                occlusion = 1.0f;
            }
            if (caster)
            {
                blocked = 1.0f;
            }
            int slot = radius * 6;
            int _2458 = slot + 5;
            if (draw_boundShadow.data[_2458].z == 4.0f)
            {
                _38 = true;
            }
            else
            {
                _38 = draw_boundShadow.data[_2458].z == 5.0f;
            }
            if (_38)
            {
                float4x4 _4796 = transpose(float4x4(draw_cascadeShadow.data[0], draw_cascadeShadow.data[1], draw_cascadeShadow.data[2], draw_cascadeShadow.data[3]));
                float4x4 _4800 = transpose(float4x4(draw_cascadeShadow.data[4], draw_cascadeShadow.data[5], draw_cascadeShadow.data[6], draw_cascadeShadow.data[7]));
                float4x4 _4804 = transpose(float4x4(draw_cascadeShadow.data[8], draw_cascadeShadow.data[9], draw_cascadeShadow.data[10], draw_cascadeShadow.data[11]));
                uint _4811_dummy_parameter;
                uint2 _4811 = spvTextureSize(shadowImage, uint(0), _4811_dummy_parameter);
                float2 _4818 = float2(float(_4811.x), float(_4811.y));
                do
                {
                    int _4834 = int(draw_cascadeShadow.data[13].x);
                    if (_4834 < 2)
                    {
                        _4820 = 1.0f;
                        break;
                    }
                    int _4821 = 0;
                    for (;;)
                    {
                        if (!(_4821 < 3))
                        {
                            _4822 = -1;
                            _4825 = 0.0f;
                            break;
                        }
                        if (_4821 >= _4834)
                        {
                            _4822 = -1;
                            _4825 = 0.0f;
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
                        float4 _4862 = mul(_4823, float4(input_worldPosition, 1.0f));
                        float _4864 = _4862.w;
                        float3 _4866 = _4862.xyz / _4864.xxx;
                        if (_4864 > 0.0f)
                        {
                            _4824 = abs(_4866.x) <= 1.0f;
                        }
                        else
                        {
                            _4824 = false;
                        }
                        if (_4824)
                        {
                            _4826 = abs(_4866.y) <= 1.0f;
                        }
                        else
                        {
                            _4826 = false;
                        }
                        if (_4826)
                        {
                            _4827 = _4866.z >= 0.0f;
                        }
                        else
                        {
                            _4827 = false;
                        }
                        if (_4827)
                        {
                            _4828 = _4866.z <= 1.0f;
                        }
                        else
                        {
                            _4828 = false;
                        }
                        if (_4828)
                        {
                            _4822 = _4821;
                            _4825 = max(abs(_4866.x), abs(_4866.y));
                            break;
                        }
                        _4821++;
                        continue;
                    }
                    if (_4822 < 0)
                    {
                        _4820 = 1.0f;
                        break;
                    }
                    float _4914 = draw_cascadeShadow.data[14].z / float(_4834);
                    bool _4916 = draw_cascadeShadow.data[13].w > 0.5f;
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
                    float4 _4934 = float4(draw_cascadeShadow.data[14].x + (float(_4822) * _4914), draw_cascadeShadow.data[14].y, _4914, draw_cascadeShadow.data[14].w);
                    do
                    {
                        float4 _4985 = mul(_4823, float4(input_worldPosition, 1.0f));
                        float _4987 = _4985.w;
                        float3 _4973 = _4985.xyz / _4987.xxx;
                        if (_4987 <= 0.0f)
                        {
                            _4974 = true;
                        }
                        else
                        {
                            _4974 = abs(_4973.x) > 1.0f;
                        }
                        if (_4974)
                        {
                            _4974 = true;
                        }
                        else
                        {
                            _4974 = abs(_4973.y) > 1.0f;
                        }
                        if (_4974)
                        {
                            _4974 = true;
                        }
                        else
                        {
                            _4974 = _4973.z < 0.0f;
                        }
                        if (_4974)
                        {
                            _4974 = true;
                        }
                        else
                        {
                            _4974 = _4973.z > 1.0f;
                        }
                        if (_4974)
                        {
                            _4972 = 1.0f;
                            break;
                        }
                        float3 _5023 = _4973;
                        float2 _5027 = (_5023.xy * float2(0.5f, -0.5f)) + 0.5f.xx;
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
                        float _4977 = 0.0f;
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
                                float2 _5071 = _4934.xy + (clamp((_4973.xy * _5033) + float2(float(_4978), float(_4976)), 0.5f.xx, _5033 - 0.5f.xx) / _4818);
                                float _5073 = _5071.y;
                                _5071.y = lerp(_5073, 1.0f - _5073, draw_options.z);
                                if ((_4973.z - draw_cascadeShadow.data[13].y) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _5071, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                                {
                                    _4980 = 1.0f;
                                }
                                else
                                {
                                    _4980 = 0.0f;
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
                            _4977 = 9.0f;
                        }
                        else
                        {
                            _4977 = 1.0f;
                        }
                        _4972 = 1.0f - ((draw_cascadeShadow.data[13].z * _5104) / _4977);
                        break;
                    } while(false);
                    if (draw_cascadeShadow.data[12].w > 0.0f)
                    {
                        _4824 = (_4822 + 1) < _4834;
                    }
                    else
                    {
                        _4824 = false;
                    }
                    if (_4824)
                    {
                        float _4951 = smoothstep(1.0f - draw_cascadeShadow.data[12].w, 1.0f, _4825);
                        if (_4951 > 0.0f)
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
                            float4 _4963 = float4(draw_cascadeShadow.data[14].x + (float(_4955) * _4914), draw_cascadeShadow.data[14].y, _4914, draw_cascadeShadow.data[14].w);
                            do
                            {
                                float4 _5133 = mul(_4829, float4(input_worldPosition, 1.0f));
                                float _5135 = _5133.w;
                                float3 _5121 = _5133.xyz / _5135.xxx;
                                if (_5135 <= 0.0f)
                                {
                                    _5122 = true;
                                }
                                else
                                {
                                    _5122 = abs(_5121.x) > 1.0f;
                                }
                                if (_5122)
                                {
                                    _5122 = true;
                                }
                                else
                                {
                                    _5122 = abs(_5121.y) > 1.0f;
                                }
                                if (_5122)
                                {
                                    _5122 = true;
                                }
                                else
                                {
                                    _5122 = _5121.z < 0.0f;
                                }
                                if (_5122)
                                {
                                    _5122 = true;
                                }
                                else
                                {
                                    _5122 = _5121.z > 1.0f;
                                }
                                if (_5122)
                                {
                                    _5120 = 1.0f;
                                    break;
                                }
                                float3 _5171 = _5121;
                                float2 _5175 = (_5171.xy * float2(0.5f, -0.5f)) + 0.5f.xx;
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
                                float _5125 = 0.0f;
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
                                        float2 _5219 = _4963.xy + (clamp((_5121.xy * _5181) + float2(float(_5126), float(_5124)), 0.5f.xx, _5181 - 0.5f.xx) / _4818);
                                        float _5221 = _5219.y;
                                        _5219.y = lerp(_5221, 1.0f - _5221, draw_options.z);
                                        if ((_5121.z - draw_cascadeShadow.data[13].y) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _5219, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                                        {
                                            _5128 = 1.0f;
                                        }
                                        else
                                        {
                                            _5128 = 0.0f;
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
                                    _5125 = 9.0f;
                                }
                                else
                                {
                                    _5125 = 1.0f;
                                }
                                _5120 = 1.0f - ((draw_cascadeShadow.data[13].z * _5252) / _5125);
                                break;
                            } while(false);
                            _4820 = lerp(_4972, _5120, _4951);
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
                if (draw_boundShadow.data[_2458].z > 0.0f)
                {
                    float4x4 _4403 = transpose(float4x4(draw_boundShadow.data[slot], draw_boundShadow.data[slot + 1], draw_boundShadow.data[slot + 2], draw_boundShadow.data[slot + 3]));
                    int _2492 = slot + 4;
                    uint _4410_dummy_parameter;
                    uint2 _4410 = spvTextureSize(shadowImage, uint(0), _4410_dummy_parameter);
                    float2 _4417 = float2(float(_4410.x), float(_4410.y));
                    do
                    {
                        float2 _4432 = draw_boundShadow.data[_2492].zw * _4417;
                        if (draw_boundShadow.data[_2458].z == 2.0f)
                        {
                            float3 _4487 = input_worldPosition - float4(_4403[0].w, _4403[1].w, _4403[2].w, _5413).xyz;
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
                                    bool _4654 = _4487.x >= 0.0f;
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
                                        bool _4637 = _4487.y >= 0.0f;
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
                                        bool _4622 = _4487.z >= 0.0f;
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
                                    _4599 = float3(0.0f, 0.0f, -1.0f);
                                    break;
                                }
                                float2 _4682 = float2(1.5f, 1.0f) / _4432;
                                _4599 = float3((clamp(((_4603.xy * float2(0.5f, -0.5f)) / _4603.z.xx) + 0.5f.xx, _4682, 1.0f.xx - _4682) + float2(float(_4601 - 3 * (_4601 / 3)), float(_4601 / 3))) * float2(0.3333333432674407958984375f, 0.5f), (_4671 / (_4671 - _4669)) * (1.0f - (_4669 / _4603.z)));
                                break;
                            } while(false);
                            _4420 = _4599;
                            if (_4599.z < 0.0f)
                            {
                                _4419 = 1.0f;
                                break;
                            }
                        }
                        else
                        {
                            float4 _4437 = mul(_4403, float4(input_worldPosition, 1.0f));
                            float _4439 = _4437.w;
                            _4420 = _4437.xyz / _4439.xxx;
                            if (_4439 <= 0.0f)
                            {
                                _4421 = true;
                            }
                            else
                            {
                                _4421 = abs(_4420.x) > 1.0f;
                            }
                            if (_4421)
                            {
                                _4421 = true;
                            }
                            else
                            {
                                _4421 = abs(_4420.y) > 1.0f;
                            }
                            if (_4421)
                            {
                                _4421 = true;
                            }
                            else
                            {
                                _4421 = _4420.z < 0.0f;
                            }
                            if (_4421)
                            {
                                _4421 = true;
                            }
                            else
                            {
                                _4421 = _4420.z > 1.0f;
                            }
                            if (_4421)
                            {
                                _4419 = 1.0f;
                                break;
                            }
                            float3 _4475 = _4420;
                            float2 _4479 = (_4475.xy * float2(0.5f, -0.5f)) + 0.5f.xx;
                            float3 _5384 = _4475;
                            _5384.x = _4479.x;
                            _5384.y = _4479.y;
                            _4420 = _5384;
                        }
                        if (draw_boundShadow.data[_2458].z == 3.0f)
                        {
                            _4422 = 1;
                        }
                        else
                        {
                            _4422 = 0;
                        }
                        int _4499 = -_4422;
                        int _4423 = _4499;
                        float _4424 = 0.0f;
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
                                float2 _4532 = draw_boundShadow.data[_2492].xy + (clamp((_4420.xy * _4432) + float2(float(_4425), float(_4423)), 0.5f.xx, _4432 - 0.5f.xx) / _4417);
                                float _4534 = _4532.y;
                                _4532.y = lerp(_4534, 1.0f - _4534, draw_options.z);
                                if ((_4420.z - draw_boundShadow.data[_2458].x) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _4532, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                                {
                                    _4427 = 1.0f;
                                }
                                else
                                {
                                    _4427 = 0.0f;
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
                            _4424 = 9.0f;
                        }
                        else
                        {
                            _4424 = 1.0f;
                        }
                        _4419 = 1.0f - ((draw_boundShadow.data[_2458].y * _4567) / _4424);
                        break;
                    } while(false);
                    occlusion_1 = occlusion * _4419;
                }
                else
                {
                    occlusion_1 = occlusion;
                }
            }
            float3 radiance = ((draw_environment.data[_2371].xyz * gain_1) * gain_1) * occlusion_1;
            float3 direction = rgb / _2353.xxx;
            if (draw_physical.x > 0.0f)
            {
                do
                {
                    float _5273 = max(dot(normal, direction), 0.0f);
                    if (_5273 <= 0.0f)
                    {
                        _5268 = 0.0f.xxx;
                        break;
                    }
                    float _5278 = max(dot(normal, eye), 0.001000000047497451305389404296875f);
                    float3 _5279 = eye + direction;
                    float3 _5283 = _5279 * rsqrt(max(dot(_5279, _5279), 9.9999999747524270787835121154785e-07f));
                    float _5285 = max(dot(normal, _5283), 0.0f);
                    float _5288 = max(roughness, 0.0900000035762786865234375f);
                    float _5291 = ((_5288 * _5288) * _5288) * _5288;
                    float _5295 = ((_5285 * _5285) * (_5291 - 1.0f)) + 1.0f;
                    float _5300 = 1.0f - _5291;
                    float3 _5314 = lerp(0.039999999105930328369140625f.xxx, albedo, metallic.xxx);
                    float3 _5319 = _5314 + ((1.0f.xxx - _5314) * pow(1.0f - clamp(dot(eye, _5283), 0.0f, 1.0f), 5.0f));
                    _5268 = (((((1.0f.xxx - _5319) * albedo) * (1.0f - metallic)) * 0.3183098733425140380859375f.xxx) + ((_5319 * (_5291 / ((3.1415927410125732421875f * _5295) * _5295))) * (0.5f / max((_5273 * sqrt(((_5278 * _5278) * _5300) + _5291)) + (_5278 * sqrt(((_5273 * _5273) * _5300) + _5291)), 9.9999997473787516355514526367188e-06f)))) * _5273;
                    break;
                } while(false);
                reflected += (radiance * _5268);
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
        float3 _2899 = fogOffset / max(length(fogOffset), 9.9999999747524270787835121154785e-07f).xxx;
        float3 sun;
        if (draw_environment.data[3].y > 0.0f)
        {
            radius = 0;
            for (;;)
            {
                bool _215_ladder_break = false;
                do
                {
                    if (!(radius < int(draw_environment.data[0].w)))
                    {
                        sun = draw_environment.data[1].xyz;
                        _215_ladder_break = true;
                        break;
                    }
                    int _2914 = 2 * radius;
                    int _2915 = 4 + _2914;
                    if (draw_environment.data[_2915].w != 0.0f)
                    {
                        break;
                    }
                    if (length(draw_environment.data[22].xyz) > 0.0f)
                    {
                        sun = draw_environment.data[22].xyz;
                    }
                    else
                    {
                        sun = draw_environment.data[_2915].xyz;
                    }
                    float _2953 = draw_environment.data[3].z * draw_environment.data[3].z;
                    sun = draw_environment.data[1].xyz + (((draw_environment.data[5 + _2914].xyz * draw_environment.data[3].y) * (1.0f - _2953)) / pow(max((1.0f + _2953) - ((2.0f * draw_environment.data[3].z) * dot(_2899, normalize(sun))), 9.9999997473787516355514526367188e-05f), 1.5f).xxx);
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
    frag_main();
    SPIRV_Cross_Output stage_output;
    stage_output.entryPointParam_mesh3dFragment = entryPointParam_mesh3dFragment;
    return stage_output;
}
