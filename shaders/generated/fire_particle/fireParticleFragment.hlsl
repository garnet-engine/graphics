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

cbuffer FireParticleParameters_std140 : register(b9, space0)
{
    int parameters_kind : packoffset(c0);
    float parameters_age : packoffset(c0.y);
    float parameters_seed : packoffset(c0.z);
    float parameters_intensity : packoffset(c0.w);
};

Texture2D<float4> sceneDepthImage : register(t8, space0);
SamplerState _sceneDepthImage_sampler : register(s8, space0);

static float4 gl_FragCoord;
static float3 input_worldPosition;
static float2 input_texcoord;
static float4 entryPointParam_fireParticleFragment;

struct SPIRV_Cross_Input
{
    float3 input_worldPosition : TEXCOORD0;
    float3 garnet_link1 : TEXCOORD1;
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
    float4 entryPointParam_fireParticleFragment : SV_Target0;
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
    float _104 = clamp(parameters_age, 0.0f, 1.0f);
    float _112 = max(parameters_intensity, 0.100000001490116119384765625f);
    float _552;
    do
    {
        if (draw_sceneDepthParams.z <= 0.0f)
        {
            _552 = 1.0f;
            break;
        }
        float _564;
        do
        {
            uint _620_dummy_parameter;
            uint2 _620 = spvTextureSize(sceneDepthImage, uint(0), _620_dummy_parameter);
            float4 _611 = sceneDepthImage.Load(int3(int3(clamp(int2(floor(gl_FragCoord.xy)), int2(0, 0), int2(float2(float(_620.x), float(_620.y))) - int2(1, 1)), 0).xy, 0));
            float _613 = _611.x;
            if (_613 >= 1.0f)
            {
                _564 = 1000000.0f;
                break;
            }
            float2 _579 = ((gl_FragCoord.xy * draw_sceneDepthParams.xy) * 2.0f) - 1.0f.xx;
            _579.y = _579.y * draw_sceneDepthParams.w;
            float4 _589 = mul(draw_inverseViewProjection, float4(_579, _613, 1.0f));
            _564 = length((_589.xyz / _589.w.xxx) - input_worldPosition);
            break;
        } while(false);
        _552 = smoothstep(0.0f, draw_sceneDepthParams.z, _564);
        break;
    } while(false);
    float2 q = (input_texcoord * 2.0f) - 1.0f.xx;
    float alpha;
    float3 col;
    if (parameters_kind < 1)
    {
        float _233 = q.y;
        float2 _261 = float2((input_texcoord.x * 3.5f) + parameters_seed, (input_texcoord.y * 4.5f) - (draw_sceneEnv.data[0].x * 4.19999980926513671875f));
        float2 _808 = floor(_261);
        float2 _809 = frac(_261);
        float2 _814 = (_809 * _809) * (3.0f.xx - (_809 * 2.0f));
        float2 _830 = frac(_808 * float2(123.339996337890625f, 456.209991455078125f));
        float2 _835 = _830 + dot(_830, _830 + 45.31999969482421875f.xx).xx;
        float2 _843 = frac((_808 + float2(1.0f, 0.0f)) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _848 = _843 + dot(_843, _843 + 45.31999969482421875f.xx).xx;
        float2 _856 = frac((_808 + float2(0.0f, 1.0f)) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _861 = _856 + dot(_856, _856 + 45.31999969482421875f.xx).xx;
        float2 _869 = frac((_808 + 1.0f.xx) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _874 = _869 + dot(_869, _869 + 45.31999969482421875f.xx).xx;
        float _822 = _814.x;
        float _315 = smoothstep(1.0f, 0.119999997317790985107421875f, length(float2((q.x + ((sin(((draw_sceneEnv.data[0].x * 9.5f) + (_233 * 4.5f)) + (parameters_seed * 11.0f)) * 0.180000007152557373046875f) * (1.0f - input_texcoord.y))) * lerp(1.5f, 0.85000002384185791015625f, input_texcoord.y), _233)) + ((lerp(lerp(frac(_835.x * _835.y), frac(_848.x * _848.y), _822), lerp(frac(_861.x * _861.y), frac(_874.x * _874.y), _822), _814.y) - 0.5f) * 0.449999988079071044921875f));
        alpha = (_315 * (sin(_104 * 3.141590118408203125f) * (1.0f - (_104 * 0.3499999940395355224609375f)))) * _552;
        col = (lerp(float3(1.39999997615814208984375f, 0.2800000011920928955078125f, 0.039999999105930328369140625f), float3(2.7999999523162841796875f, 1.75f, 0.64999997615814208984375f), clamp(_315 * (1.14999997615814208984375f - (_104 * 0.550000011920928955078125f)), 0.0f, 1.0f).xxx) * draw_tint.xyz) * _112;
    }
    else
    {
        if (parameters_kind < 2)
        {
            alpha = ((smoothstep(1.0f, 0.0500000007450580596923828125f, length(q)) * (1.0f - _104)) * (0.60000002384185791015625f + (0.4000000059604644775390625f * sin((draw_sceneEnv.data[0].x * 22.0f) + (parameters_seed * 37.0f))))) * _552;
            col = (float3(3.2000000476837158203125f, 1.85000002384185791015625f, 0.550000011920928955078125f) * draw_tint.xyz) * _112;
        }
        else
        {
            if (parameters_kind < 3)
            {
                float2 _701 = (input_texcoord * 3.2000000476837158203125f) + float2(parameters_seed * 4.0f, draw_sceneEnv.data[0].x * (-0.60000002384185791015625f));
                int _702 = 0;
                float _703 = 0.5f;
                float _704 = 0.0f;
                for (;;)
                {
                    if (!(_702 < 3))
                    {
                        break;
                    }
                    float2 _715 = _701;
                    float2 _735 = floor(_715);
                    float2 _736 = frac(_715);
                    float2 _741 = (_736 * _736) * (3.0f.xx - (_736 * 2.0f));
                    float2 _757 = frac(_735 * float2(123.339996337890625f, 456.209991455078125f));
                    float2 _762 = _757 + dot(_757, _757 + 45.31999969482421875f.xx).xx;
                    float2 _770 = frac((_735 + float2(1.0f, 0.0f)) * float2(123.339996337890625f, 456.209991455078125f));
                    float2 _775 = _770 + dot(_770, _770 + 45.31999969482421875f.xx).xx;
                    float2 _783 = frac((_735 + float2(0.0f, 1.0f)) * float2(123.339996337890625f, 456.209991455078125f));
                    float2 _788 = _783 + dot(_783, _783 + 45.31999969482421875f.xx).xx;
                    float2 _796 = frac((_735 + 1.0f.xx) * float2(123.339996337890625f, 456.209991455078125f));
                    float2 _801 = _796 + dot(_796, _796 + 45.31999969482421875f.xx).xx;
                    float _749 = _741.x;
                    float _717 = _703;
                    _701 = (_715 * 2.0299999713897705078125f) + float2(17.1000003814697265625f, 31.700000762939453125f);
                    _702++;
                    _703 = _717 * 0.5f;
                    _704 += (_717 * lerp(lerp(frac(_762.x * _762.y), frac(_775.x * _775.y), _749), lerp(frac(_788.x * _788.y), frac(_801.x * _801.y), _749), _741.y));
                    continue;
                }
                alpha = ((smoothstep(1.0f, 0.1500000059604644775390625f, length(q) + ((_704 - 0.5f) * 0.4000000059604644775390625f)) * sin(_104 * 3.141590118408203125f)) * 0.4199999868869781494140625f) * _552;
                col = (lerp(float3(0.2800000011920928955078125f, 0.180000007152557373046875f, 0.14000000059604644775390625f), float3(0.2199999988079071044921875f, 0.23999999463558197021484375f, 0.2800000011920928955078125f), _104.xxx) * draw_tint.xyz) * _112;
            }
            else
            {
                float2 _482 = (input_texcoord * 6.0f) + float2(parameters_seed, draw_sceneEnv.data[0].x * 0.25f);
                float2 _630 = floor(_482);
                float2 _631 = frac(_482);
                float2 _636 = (_631 * _631) * (3.0f.xx - (_631 * 2.0f));
                float2 _652 = frac(_630 * float2(123.339996337890625f, 456.209991455078125f));
                float2 _657 = _652 + dot(_652, _652 + 45.31999969482421875f.xx).xx;
                float2 _665 = frac((_630 + float2(1.0f, 0.0f)) * float2(123.339996337890625f, 456.209991455078125f));
                float2 _670 = _665 + dot(_665, _665 + 45.31999969482421875f.xx).xx;
                float2 _678 = frac((_630 + float2(0.0f, 1.0f)) * float2(123.339996337890625f, 456.209991455078125f));
                float2 _683 = _678 + dot(_678, _678 + 45.31999969482421875f.xx).xx;
                float2 _691 = frac((_630 + 1.0f.xx) * float2(123.339996337890625f, 456.209991455078125f));
                float2 _696 = _691 + dot(_691, _691 + 45.31999969482421875f.xx).xx;
                float _644 = _636.x;
                alpha = smoothstep(1.0f, 0.20000000298023223876953125f, length(q)) * _552;
                col = (lerp(float3(0.60000002384185791015625f, 0.07999999821186065673828125f, 0.0199999995529651641845703125f), float3(2.400000095367431640625f, 0.85000002384185791015625f, 0.180000007152557373046875f), (lerp(lerp(frac(_657.x * _657.y), frac(_670.x * _670.y), _644), lerp(frac(_683.x * _683.y), frac(_696.x * _696.y), _644), _636.y) * (0.7799999713897705078125f + (0.2199999988079071044921875f * sin((draw_sceneEnv.data[0].x * 3.2000000476837158203125f) + (parameters_seed * 7.0f))))).xxx) * draw_tint.xyz) * _112;
            }
        }
    }
    if (alpha <= 0.00200000009499490261077880859375f)
    {
        discard;
    }
    entryPointParam_fireParticleFragment = float4(col * alpha, alpha);
}

SPIRV_Cross_Output main(SPIRV_Cross_Input stage_input)
{
    gl_FragCoord = stage_input.gl_FragCoord;
    gl_FragCoord.w = 1.0 / gl_FragCoord.w;
    input_worldPosition = stage_input.input_worldPosition;
    input_texcoord = stage_input.input_texcoord;
    frag_main();
    SPIRV_Cross_Output stage_output;
    stage_output.entryPointParam_fireParticleFragment = entryPointParam_fireParticleFragment;
    return stage_output;
}
