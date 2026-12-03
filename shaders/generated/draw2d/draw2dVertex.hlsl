struct _Array_std140_vector_float_4_35
{
    float4 data[35];
};

cbuffer Draw2D_std140 : register(b2, space0)
{
    column_major float4x4 draw_transform : packoffset(c0);
    float4 draw_region : packoffset(c4);
    float4 draw_tint : packoffset(c5);
    float4 draw_flags : packoffset(c6);
    float4 draw_sources : packoffset(c7);
    float4 draw_target : packoffset(c8);
    _Array_std140_vector_float_4_35 draw_g : packoffset(c9);
};

Texture2D<float4> vertexTint : register(t3, space0);
SamplerState _vertexTint_sampler : register(s3, space0);

static float4 gl_Position;
static int gl_VertexIndex;
static float2 input_uv;
static float2 input_position;
static float2 entryPointParam_draw2dVertex_texcoord;
static float2 entryPointParam_draw2dVertex_maskcoord;
static float2 entryPointParam_draw2dVertex_paintcoord;
static float4 entryPointParam_draw2dVertex_lightColor;
static float3 entryPointParam_draw2dVertex_darkColor;

struct SPIRV_Cross_Input
{
    float2 input_position : TEXCOORD0;
    float2 input_uv : TEXCOORD1;
    uint gl_VertexIndex : SV_VertexID;
};

struct SPIRV_Cross_Output
{
    float2 entryPointParam_draw2dVertex_texcoord : TEXCOORD0;
    float2 entryPointParam_draw2dVertex_maskcoord : TEXCOORD1;
    float2 entryPointParam_draw2dVertex_paintcoord : TEXCOORD2;
    float4 entryPointParam_draw2dVertex_lightColor : TEXCOORD3;
    float3 entryPointParam_draw2dVertex_darkColor : TEXCOORD4;
    float4 gl_Position : SV_Position;
};

uint2 spvTextureSize(Texture2D<float4> Tex, uint Level, out uint Param)
{
    uint2 ret;
    Tex.GetDimensions(Level, ret.x, ret.y, Param);
    return ret;
}

void vert_main()
{
    float4 _233 = 1.0f.xxxx;
    float3 _234 = 0.0f.xxx;
    if (draw_sources.z != 0.0f)
    {
        uint _216_dummy_parameter;
        int2 _74 = int2(uint2(spvTextureSize(vertexTint, uint(0), _216_dummy_parameter)));
        int _78 = max((_74.y / 2), 1);
        int _86 = _74.x;
        int2 at = int2(gl_VertexIndex - _86 * (gl_VertexIndex / _86), (gl_VertexIndex / _86) - _78 * ((gl_VertexIndex / _86) / _78));
        _233 = vertexTint.Load(int3(int3(at, 0).xy, 0));
        _234 = vertexTint.Load(int3(int3(at + int2(0, _78), 0).xy, 0)).xyz;
    }
    float2 _231 = input_uv;
    float2 _232 = input_position;
    float2 local;
    if (draw_flags.x != 0.0f)
    {
        local = float2(1.0f - input_uv.y, input_uv.x);
    }
    else
    {
        local = input_uv;
    }
    float2 _230 = draw_region.xy + (local * draw_region.zw);
    float4 _159 = mul(draw_transform, float4(input_position, 0.0f, 1.0f));
    _159.y = _159.y * draw_target.x;
    float4 position = _159;
    if (draw_target.y != 0.0f)
    {
        float4 _174 = position;
        _174.z = (_174.z + _174.w) * 0.5f;
        position = _174;
    }
    gl_Position = position;
    entryPointParam_draw2dVertex_texcoord = _230;
    entryPointParam_draw2dVertex_maskcoord = _231;
    entryPointParam_draw2dVertex_paintcoord = _232;
    entryPointParam_draw2dVertex_lightColor = _233;
    entryPointParam_draw2dVertex_darkColor = _234;
}

SPIRV_Cross_Output main(SPIRV_Cross_Input stage_input)
{
    gl_VertexIndex = int(stage_input.gl_VertexIndex);
    input_uv = stage_input.input_uv;
    input_position = stage_input.input_position;
    vert_main();
    SPIRV_Cross_Output stage_output;
    stage_output.gl_Position = gl_Position;
    stage_output.entryPointParam_draw2dVertex_texcoord = entryPointParam_draw2dVertex_texcoord;
    stage_output.entryPointParam_draw2dVertex_maskcoord = entryPointParam_draw2dVertex_maskcoord;
    stage_output.entryPointParam_draw2dVertex_paintcoord = entryPointParam_draw2dVertex_paintcoord;
    stage_output.entryPointParam_draw2dVertex_lightColor = entryPointParam_draw2dVertex_lightColor;
    stage_output.entryPointParam_draw2dVertex_darkColor = entryPointParam_draw2dVertex_darkColor;
    return stage_output;
}
