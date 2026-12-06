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
    float4x4 previousViewProjection;
    float4x4 previousModel;
    float4 probeBoundsMin;
    float4 probeBoundsMax;
    float4 probeGrid;
    float4 clusterParams;
    float4 reflectionBoundsMin;
    float4 reflectionBoundsMax;
    float4 reflectionOrigin;
    _Array_std140_vector_float_4_2 morphWeights;
    float4 morphParams;
    float4 clusterGridParams;
    float4 clusterDepthParams;
    float4 clusterViewZ;
    float4 instanceParams;
};

struct FireParticleParameters_std140
{
    int kind;
    float age;
    float seed;
    float intensity;
};

struct fireParticleFragment_out
{
    float4 entryPointParam_fireParticleFragment [[color(0)]];
};

struct fireParticleFragment_in
{
    float3 input_worldPosition [[user(locn0)]];
    float2 input_texcoord [[user(locn2)]];
};

fragment fireParticleFragment_out fireParticleFragment(fireParticleFragment_in in [[stage_in]], constant Draw3D_std140& draw [[buffer(2)]], constant FireParticleParameters_std140& parameters [[buffer(9)]], texture2d<float> sceneDepthImage [[texture(8)]], sampler sceneDepthImageSmplr [[sampler(8)]], float4 gl_FragCoord [[position]])
{
    fireParticleFragment_out out = {};
    if ((dot(draw.clipPlane.xyz, in.input_worldPosition) + draw.clipPlane.w) < 0.0)
    {
        discard_fragment();
    }
    float _104 = fast::clamp(parameters.age, 0.0, 1.0);
    float _112 = precise::max(parameters.intensity, 0.100000001490116119384765625);
    float _552;
    do
    {
        if (draw.sceneDepthParams.z <= 0.0)
        {
            _552 = 1.0;
            break;
        }
        float _564;
        do
        {
            uint2 _620 = uint2(sceneDepthImage.get_width(), sceneDepthImage.get_height());
            float4 _611 = sceneDepthImage.read(uint2(int3(clamp(int2(floor(gl_FragCoord.xy)), int2(0), int2(float2(float(_620.x), float(_620.y))) - int2(1)), 0).xy), 0);
            float _613 = _611.x;
            if (_613 >= 1.0)
            {
                _564 = 1000000.0;
                break;
            }
            float2 _579 = ((gl_FragCoord.xy * draw.sceneDepthParams.xy) * 2.0) - float2(1.0);
            _579.y = _579.y * draw.sceneDepthParams.w;
            float4 _589 = draw.inverseViewProjection * float4(_579, _613, 1.0);
            _564 = length((_589.xyz / float3(_589.w)) - in.input_worldPosition);
            break;
        } while(false);
        _552 = smoothstep(0.0, draw.sceneDepthParams.z, _564);
        break;
    } while(false);
    float2 q = (in.input_texcoord * 2.0) - float2(1.0);
    float alpha;
    float3 col;
    if (parameters.kind < 1)
    {
        float _233 = q.y;
        float2 _261 = float2((in.input_texcoord.x * 3.5) + parameters.seed, (in.input_texcoord.y * 4.5) - (draw.sceneEnv.data[0].x * 4.19999980926513671875));
        float2 _808 = floor(_261);
        float2 _809 = fract(_261);
        float2 _814 = (_809 * _809) * (float2(3.0) - (_809 * 2.0));
        float2 _830 = fract(_808 * float2(123.339996337890625, 456.209991455078125));
        float2 _835 = _830 + float2(dot(_830, _830 + float2(45.31999969482421875)));
        float2 _843 = fract((_808 + float2(1.0, 0.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _848 = _843 + float2(dot(_843, _843 + float2(45.31999969482421875)));
        float2 _856 = fract((_808 + float2(0.0, 1.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _861 = _856 + float2(dot(_856, _856 + float2(45.31999969482421875)));
        float2 _869 = fract((_808 + float2(1.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _874 = _869 + float2(dot(_869, _869 + float2(45.31999969482421875)));
        float _822 = _814.x;
        float _315 = smoothstep(1.0, 0.119999997317790985107421875, length(float2((q.x + ((sin(((draw.sceneEnv.data[0].x * 9.5) + (_233 * 4.5)) + (parameters.seed * 11.0)) * 0.180000007152557373046875) * (1.0 - in.input_texcoord.y))) * mix(1.5, 0.85000002384185791015625, in.input_texcoord.y), _233)) + ((mix(mix(fract(_835.x * _835.y), fract(_848.x * _848.y), _822), mix(fract(_861.x * _861.y), fract(_874.x * _874.y), _822), _814.y) - 0.5) * 0.449999988079071044921875));
        alpha = (_315 * (sin(_104 * 3.141590118408203125) * (1.0 - (_104 * 0.3499999940395355224609375)))) * _552;
        col = (mix(float3(1.39999997615814208984375, 0.2800000011920928955078125, 0.039999999105930328369140625), float3(2.7999999523162841796875, 1.75, 0.64999997615814208984375), float3(fast::clamp(_315 * (1.14999997615814208984375 - (_104 * 0.550000011920928955078125)), 0.0, 1.0))) * draw.tint.xyz) * _112;
    }
    else
    {
        if (parameters.kind < 2)
        {
            alpha = ((smoothstep(1.0, 0.0500000007450580596923828125, length(q)) * (1.0 - _104)) * (0.60000002384185791015625 + (0.4000000059604644775390625 * sin((draw.sceneEnv.data[0].x * 22.0) + (parameters.seed * 37.0))))) * _552;
            col = (float3(3.2000000476837158203125, 1.85000002384185791015625, 0.550000011920928955078125) * draw.tint.xyz) * _112;
        }
        else
        {
            if (parameters.kind < 3)
            {
                float2 _701 = (in.input_texcoord * 3.2000000476837158203125) + float2(parameters.seed * 4.0, draw.sceneEnv.data[0].x * (-0.60000002384185791015625));
                int _702 = 0;
                float _703 = 0.5;
                float _704 = 0.0;
                for (;;)
                {
                    if (!(_702 < 3))
                    {
                        break;
                    }
                    float2 _715 = _701;
                    float2 _735 = floor(_715);
                    float2 _736 = fract(_715);
                    float2 _741 = (_736 * _736) * (float2(3.0) - (_736 * 2.0));
                    float2 _757 = fract(_735 * float2(123.339996337890625, 456.209991455078125));
                    float2 _762 = _757 + float2(dot(_757, _757 + float2(45.31999969482421875)));
                    float2 _770 = fract((_735 + float2(1.0, 0.0)) * float2(123.339996337890625, 456.209991455078125));
                    float2 _775 = _770 + float2(dot(_770, _770 + float2(45.31999969482421875)));
                    float2 _783 = fract((_735 + float2(0.0, 1.0)) * float2(123.339996337890625, 456.209991455078125));
                    float2 _788 = _783 + float2(dot(_783, _783 + float2(45.31999969482421875)));
                    float2 _796 = fract((_735 + float2(1.0)) * float2(123.339996337890625, 456.209991455078125));
                    float2 _801 = _796 + float2(dot(_796, _796 + float2(45.31999969482421875)));
                    float _749 = _741.x;
                    float _717 = _703;
                    _701 = (_715 * 2.0299999713897705078125) + float2(17.1000003814697265625, 31.700000762939453125);
                    _702++;
                    _703 = _717 * 0.5;
                    _704 += (_717 * mix(mix(fract(_762.x * _762.y), fract(_775.x * _775.y), _749), mix(fract(_788.x * _788.y), fract(_801.x * _801.y), _749), _741.y));
                    continue;
                }
                alpha = ((smoothstep(1.0, 0.1500000059604644775390625, length(q) + ((_704 - 0.5) * 0.4000000059604644775390625)) * sin(_104 * 3.141590118408203125)) * 0.4199999868869781494140625) * _552;
                col = (mix(float3(0.2800000011920928955078125, 0.180000007152557373046875, 0.14000000059604644775390625), float3(0.2199999988079071044921875, 0.23999999463558197021484375, 0.2800000011920928955078125), float3(_104)) * draw.tint.xyz) * _112;
            }
            else
            {
                float2 _482 = (in.input_texcoord * 6.0) + float2(parameters.seed, draw.sceneEnv.data[0].x * 0.25);
                float2 _630 = floor(_482);
                float2 _631 = fract(_482);
                float2 _636 = (_631 * _631) * (float2(3.0) - (_631 * 2.0));
                float2 _652 = fract(_630 * float2(123.339996337890625, 456.209991455078125));
                float2 _657 = _652 + float2(dot(_652, _652 + float2(45.31999969482421875)));
                float2 _665 = fract((_630 + float2(1.0, 0.0)) * float2(123.339996337890625, 456.209991455078125));
                float2 _670 = _665 + float2(dot(_665, _665 + float2(45.31999969482421875)));
                float2 _678 = fract((_630 + float2(0.0, 1.0)) * float2(123.339996337890625, 456.209991455078125));
                float2 _683 = _678 + float2(dot(_678, _678 + float2(45.31999969482421875)));
                float2 _691 = fract((_630 + float2(1.0)) * float2(123.339996337890625, 456.209991455078125));
                float2 _696 = _691 + float2(dot(_691, _691 + float2(45.31999969482421875)));
                float _644 = _636.x;
                alpha = smoothstep(1.0, 0.20000000298023223876953125, length(q)) * _552;
                col = (mix(float3(0.60000002384185791015625, 0.07999999821186065673828125, 0.0199999995529651641845703125), float3(2.400000095367431640625, 0.85000002384185791015625, 0.180000007152557373046875), float3(mix(mix(fract(_657.x * _657.y), fract(_670.x * _670.y), _644), mix(fract(_683.x * _683.y), fract(_696.x * _696.y), _644), _636.y) * (0.7799999713897705078125 + (0.2199999988079071044921875 * sin((draw.sceneEnv.data[0].x * 3.2000000476837158203125) + (parameters.seed * 7.0)))))) * draw.tint.xyz) * _112;
            }
        }
    }
    if (alpha <= 0.00200000009499490261077880859375)
    {
        discard_fragment();
    }
    out.entryPointParam_fireParticleFragment = float4(col * alpha, alpha);
    return out;
}

