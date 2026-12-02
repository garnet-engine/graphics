#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

struct edgesVertex_out
{
    float4 gl_Position [[position]];
};

vertex edgesVertex_out edgesVertex(uint gl_VertexIndex [[vertex_id]])
{
    edgesVertex_out out = {};
    uint _10 = uint(int(gl_VertexIndex));
    out.gl_Position = float4((float2(float((_10 << uint(1)) & 2u), float(_10 & 2u)) * 2.0) - float2(1.0), 0.0, 1.0);
    return out;
}

