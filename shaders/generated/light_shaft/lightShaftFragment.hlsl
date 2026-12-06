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
    float4 draw_lightmap : packoffset(c767);
    float4 draw_lightmapRect : packoffset(c768);
    column_major float4x4 draw_previousViewProjection : packoffset(c769);
    column_major float4x4 draw_previousModel : packoffset(c773);
    float4 draw_probeBoundsMin : packoffset(c777);
    float4 draw_probeBoundsMax : packoffset(c778);
    float4 draw_probeGrid : packoffset(c779);
    float4 draw_clusterParams : packoffset(c780);
    float4 draw_reflectionBoundsMin : packoffset(c781);
    float4 draw_reflectionBoundsMax : packoffset(c782);
    float4 draw_reflectionOrigin : packoffset(c783);
    _Array_std140_vector_float_4_2 draw_morphWeights : packoffset(c784);
    float4 draw_morphParams : packoffset(c786);
    float4 draw_clusterGridParams : packoffset(c787);
    float4 draw_clusterDepthParams : packoffset(c788);
    float4 draw_clusterViewZ : packoffset(c789);
    float4 draw_instanceParams : packoffset(c790);
};

cbuffer LightShaftParameters_std140 : register(b9, space0)
{
    float parameters_intensity : packoffset(c0);
    float parameters_seed : packoffset(c0.y);
    float parameters_dustStrength : packoffset(c0.z);
};

Texture2D<float4> sceneDepthImage : register(t8, space0);
SamplerState _sceneDepthImage_sampler : register(s8, space0);

static float4 gl_FragCoord;
static float3 input_worldPosition;
static float2 input_texcoord;
static float3 input_worldNormal;
static float4 entryPointParam_lightShaftFragment;

struct SPIRV_Cross_Input
{
    float3 input_worldPosition : TEXCOORD0;
    float3 input_worldNormal : TEXCOORD1;
    float2 input_texcoord : TEXCOORD2;
    float4 garnet_link3 : TEXCOORD3;
    float3 garnet_link4 : TEXCOORD4;
    float2 garnet_link5 : TEXCOORD5;
    float2 garnet_link6 : TEXCOORD6;
    float2 garnet_link7 : TEXCOORD7;
    float4 garnet_link8 : TEXCOORD8;
    float4 garnet_link9 : TEXCOORD9;
    float4 garnet_link10 : TEXCOORD10;
    float4 gl_FragCoord : SV_Position;
};

struct SPIRV_Cross_Output
{
    float4 entryPointParam_lightShaftFragment : SV_Target0;
};

uint2 spvTextureSize(Texture2D<float4> Tex, uint Level, out uint Param)
{
    uint2 ret;
    Tex.GetDimensions(Level, ret.x, ret.y, Param);
    return ret;
}

void frag_main()
{
    if ((dot(draw_clipPlane.xyz, input_worldPosition) + draw_clipPlane.w) < 0.0f)
    {
        discard;
    }
    float _100 = input_texcoord.x - 0.5f;
    float2 _135 = float2((input_texcoord.x * 4.0f) + parameters_seed, (input_texcoord.y * 5.0f) - (draw_sceneEnv.data[0].x * 0.2800000011920928955078125f));
    float2 _383 = floor(_135);
    float2 _384 = frac(_135);
    float2 _389 = (_384 * _384) * (3.0f.xx - (_384 * 2.0f));
    float2 _405 = frac(_383 * float2(123.339996337890625f, 456.209991455078125f));
    float2 _410 = _405 + dot(_405, _405 + 45.31999969482421875f.xx).xx;
    float2 _418 = frac((_383 + float2(1.0f, 0.0f)) * float2(123.339996337890625f, 456.209991455078125f));
    float2 _423 = _418 + dot(_418, _418 + 45.31999969482421875f.xx).xx;
    float2 _431 = frac((_383 + float2(0.0f, 1.0f)) * float2(123.339996337890625f, 456.209991455078125f));
    float2 _436 = _431 + dot(_431, _431 + 45.31999969482421875f.xx).xx;
    float2 _444 = frac((_383 + 1.0f.xx) * float2(123.339996337890625f, 456.209991455078125f));
    float2 _449 = _444 + dot(_444, _444 + 45.31999969482421875f.xx).xx;
    float _397 = _389.x;
    float3 N;
    if (length(input_worldNormal) > 9.9999997473787516355514526367188e-05f)
    {
        N = normalize(input_worldNormal);
    }
    else
    {
        N = float3(0.0f, 0.0f, 1.0f);
    }
    float _462;
    do
    {
        if (draw_sceneDepthParams.z <= 0.0f)
        {
            _462 = 1.0f;
            break;
        }
        float _474;
        do
        {
            uint _530_dummy_parameter;
            uint2 _530 = spvTextureSize(sceneDepthImage, uint(0), _530_dummy_parameter);
            float4 _521 = sceneDepthImage.Load(int3(int3(clamp(int2(floor(gl_FragCoord.xy)), int2(0, 0), int2(float2(float(_530.x), float(_530.y))) - int2(1, 1)), 0).xy, 0));
            float _523 = _521.x;
            if (_523 >= 1.0f)
            {
                _474 = 1000000.0f;
                break;
            }
            float2 _489 = ((gl_FragCoord.xy * draw_sceneDepthParams.xy) * 2.0f) - 1.0f.xx;
            _489.y = _489.y * draw_sceneDepthParams.w;
            float4 _499 = mul(draw_inverseViewProjection, float4(_489, _523, 1.0f));
            _474 = length((_499.xyz / _499.w.xxx) - input_worldPosition);
            break;
        } while(false);
        _462 = smoothstep(0.0f, draw_sceneDepthParams.z, _474);
        break;
    } while(false);
    float _335 = ((((exp((_100 * _100) * (-14.3999996185302734375f)) * (smoothstep(0.0f, 0.2199999988079071044921875f, input_texcoord.y) * smoothstep(1.0f, 0.1500000059604644775390625f, input_texcoord.y))) * (0.7799999713897705078125f + (0.2199999988079071044921875f * sin(((input_texcoord.x * 8.5f) + (draw_sceneEnv.data[0].x * 0.550000011920928955078125f)) + (parameters_seed * 5.0f))))) * (1.0f + (parameters_dustStrength * lerp(lerp(frac(_410.x * _410.y), frac(_423.x * _423.y), _397), lerp(frac(_436.x * _436.y), frac(_449.x * _449.y), _397), _389.y)))) * smoothstep(0.0500000007450580596923828125f, 0.449999988079071044921875f, abs(dot(N, normalize(draw_environment.data[2].xyz - input_worldPosition))))) * _462;
    float alpha = _335 * max(parameters_intensity, 0.0f);
    if (alpha <= 0.001000000047497451305389404296875f)
    {
        discard;
    }
    entryPointParam_lightShaftFragment = float4(draw_tint.xyz * alpha, alpha);
}

SPIRV_Cross_Output main(SPIRV_Cross_Input stage_input)
{
    gl_FragCoord = stage_input.gl_FragCoord;
    gl_FragCoord.w = 1.0 / gl_FragCoord.w;
    input_worldPosition = stage_input.input_worldPosition;
    input_texcoord = stage_input.input_texcoord;
    input_worldNormal = stage_input.input_worldNormal;
    frag_main();
    SPIRV_Cross_Output stage_output;
    stage_output.entryPointParam_lightShaftFragment = entryPointParam_lightShaftFragment;
    return stage_output;
}
