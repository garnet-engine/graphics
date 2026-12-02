#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

struct presentFragment_out
{
    float4 entryPointParam_presentFragment [[color(0)]];
};

struct presentFragment_in
{
    float2 input_uv [[user(locn0)]];
};

fragment presentFragment_out presentFragment(presentFragment_in in [[stage_in]], texture2d<float> image [[texture(0)]], sampler imageSmplr [[sampler(0)]])
{
    presentFragment_out out = {};
    out.entryPointParam_presentFragment = image.sample(imageSmplr, in.input_uv);
    return out;
}

