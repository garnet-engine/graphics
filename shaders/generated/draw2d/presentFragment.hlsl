Texture2D<float4> image : register(t0, space0);
SamplerState _image_sampler : register(s0, space0);

static float2 input_uv;
static float4 entryPointParam_presentFragment;

struct SPIRV_Cross_Input
{
    float2 input_uv : TEXCOORD0;
    float4 garnet_link_position : SV_Position;
};

struct SPIRV_Cross_Output
{
    float4 entryPointParam_presentFragment : SV_Target0;
};

void frag_main()
{
    entryPointParam_presentFragment = image.Sample(_image_sampler, input_uv);
}

SPIRV_Cross_Output main(SPIRV_Cross_Input stage_input)
{
    input_uv = stage_input.input_uv;
    frag_main();
    SPIRV_Cross_Output stage_output;
    stage_output.entryPointParam_presentFragment = entryPointParam_presentFragment;
    return stage_output;
}
