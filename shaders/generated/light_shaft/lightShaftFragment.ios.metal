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

struct LightShaftParameters_std140
{
    float intensity;
    float seed;
    float dustStrength;
};

struct lightShaftFragment_out
{
    float4 entryPointParam_lightShaftFragment [[color(0)]];
};

struct lightShaftFragment_in
{
    float3 input_worldPosition [[user(locn0)]];
    float3 input_worldNormal [[user(locn1)]];
    float2 input_texcoord [[user(locn2)]];
};

fragment lightShaftFragment_out lightShaftFragment(lightShaftFragment_in in [[stage_in]], constant Draw3D_std140& draw [[buffer(2)]], constant LightShaftParameters_std140& parameters [[buffer(9)]], texture2d<float> sceneDepthImage [[texture(8)]], sampler sceneDepthImageSmplr [[sampler(8)]], float4 gl_FragCoord [[position]])
{
    lightShaftFragment_out out = {};
    if ((dot(draw.clipPlane.xyz, in.input_worldPosition) + draw.clipPlane.w) < 0.0)
    {
        discard_fragment();
    }
    float _100 = in.input_texcoord.x - 0.5;
    float2 _135 = float2((in.input_texcoord.x * 4.0) + parameters.seed, (in.input_texcoord.y * 5.0) - (draw.sceneEnv.data[0].x * 0.2800000011920928955078125));
    float2 _383 = floor(_135);
    float2 _384 = fract(_135);
    float2 _389 = (_384 * _384) * (float2(3.0) - (_384 * 2.0));
    float2 _405 = fract(_383 * float2(123.339996337890625, 456.209991455078125));
    float2 _410 = _405 + float2(dot(_405, _405 + float2(45.31999969482421875)));
    float2 _418 = fract((_383 + float2(1.0, 0.0)) * float2(123.339996337890625, 456.209991455078125));
    float2 _423 = _418 + float2(dot(_418, _418 + float2(45.31999969482421875)));
    float2 _431 = fract((_383 + float2(0.0, 1.0)) * float2(123.339996337890625, 456.209991455078125));
    float2 _436 = _431 + float2(dot(_431, _431 + float2(45.31999969482421875)));
    float2 _444 = fract((_383 + float2(1.0)) * float2(123.339996337890625, 456.209991455078125));
    float2 _449 = _444 + float2(dot(_444, _444 + float2(45.31999969482421875)));
    float _397 = _389.x;
    float3 N;
    if (length(in.input_worldNormal) > 9.9999997473787516355514526367188e-05)
    {
        N = fast::normalize(in.input_worldNormal);
    }
    else
    {
        N = float3(0.0, 0.0, 1.0);
    }
    float _462;
    do
    {
        if (draw.sceneDepthParams.z <= 0.0)
        {
            _462 = 1.0;
            break;
        }
        float _474;
        do
        {
            uint2 _530 = uint2(sceneDepthImage.get_width(), sceneDepthImage.get_height());
            float4 _521 = sceneDepthImage.read(uint2(int3(clamp(int2(floor(gl_FragCoord.xy)), int2(0), int2(float2(float(_530.x), float(_530.y))) - int2(1)), 0).xy), 0);
            float _523 = _521.x;
            if (_523 >= 1.0)
            {
                _474 = 1000000.0;
                break;
            }
            float2 _489 = ((gl_FragCoord.xy * draw.sceneDepthParams.xy) * 2.0) - float2(1.0);
            _489.y = _489.y * draw.sceneDepthParams.w;
            float4 _499 = draw.inverseViewProjection * float4(_489, _523, 1.0);
            _474 = length((_499.xyz / float3(_499.w)) - in.input_worldPosition);
            break;
        } while(false);
        _462 = smoothstep(0.0, draw.sceneDepthParams.z, _474);
        break;
    } while(false);
    float _335 = ((((exp((_100 * _100) * (-14.3999996185302734375)) * (smoothstep(0.0, 0.2199999988079071044921875, in.input_texcoord.y) * smoothstep(1.0, 0.1500000059604644775390625, in.input_texcoord.y))) * (0.7799999713897705078125 + (0.2199999988079071044921875 * sin(((in.input_texcoord.x * 8.5) + (draw.sceneEnv.data[0].x * 0.550000011920928955078125)) + (parameters.seed * 5.0))))) * (1.0 + (parameters.dustStrength * mix(mix(fract(_410.x * _410.y), fract(_423.x * _423.y), _397), mix(fract(_436.x * _436.y), fract(_449.x * _449.y), _397), _389.y)))) * smoothstep(0.0500000007450580596923828125, 0.449999988079071044921875, abs(dot(N, fast::normalize(draw.environment.data[2].xyz - in.input_worldPosition))))) * _462;
    float alpha = _335 * precise::max(parameters.intensity, 0.0);
    if (alpha <= 0.001000000047497451305389404296875)
    {
        discard_fragment();
    }
    out.entryPointParam_lightShaftFragment = float4(draw.tint.xyz * alpha, alpha);
    return out;
}

