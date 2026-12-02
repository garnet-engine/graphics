#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

struct presentVertex_out
{
    float2 entryPointParam_presentVertex_uv [[user(locn0)]];
    float4 gl_Position [[position]];
};

vertex presentVertex_out presentVertex(uint gl_VertexIndex [[vertex_id]])
{
    presentVertex_out out = {};
    float _21 = float((uint(int(gl_VertexIndex)) << uint(1)) & 2u);
    float _25 = float(uint(int(gl_VertexIndex)) & 2u);
    out.gl_Position = float4((_21 * 2.0) - 1.0, 1.0 - (_25 * 2.0), 0.0, 1.0);
    out.entryPointParam_presentVertex_uv = float2(_21, _25);
    return out;
}

