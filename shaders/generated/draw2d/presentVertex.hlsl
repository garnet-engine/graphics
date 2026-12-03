static float4 gl_Position;
static int gl_VertexIndex;
static float2 entryPointParam_presentVertex_uv;

struct SPIRV_Cross_Input
{
    uint gl_VertexIndex : SV_VertexID;
};

struct SPIRV_Cross_Output
{
    float2 entryPointParam_presentVertex_uv : TEXCOORD0;
    float4 gl_Position : SV_Position;
};

void vert_main()
{
    float _21 = float((uint(gl_VertexIndex) << uint(1)) & 2u);
    float _25 = float(uint(gl_VertexIndex) & 2u);
    gl_Position = float4((_21 * 2.0f) - 1.0f, 1.0f - (_25 * 2.0f), 0.0f, 1.0f);
    entryPointParam_presentVertex_uv = float2(_21, _25);
}

SPIRV_Cross_Output main(SPIRV_Cross_Input stage_input)
{
    gl_VertexIndex = int(stage_input.gl_VertexIndex);
    vert_main();
    SPIRV_Cross_Output stage_output;
    stage_output.gl_Position = gl_Position;
    stage_output.entryPointParam_presentVertex_uv = entryPointParam_presentVertex_uv;
    return stage_output;
}
