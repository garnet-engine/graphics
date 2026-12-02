#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

struct _Array_std140_vector_float_4_35
{
    float4 data[35];
};

struct Draw2D_std140
{
    float4x4 transform;
    float4 region;
    float4 tint;
    float4 flags;
    float4 sources;
    float4 target;
    _Array_std140_vector_float_4_35 g;
};

struct draw2dVertex_out
{
    float2 entryPointParam_draw2dVertex_texcoord [[user(locn0)]];
    float2 entryPointParam_draw2dVertex_maskcoord [[user(locn1)]];
    float2 entryPointParam_draw2dVertex_paintcoord [[user(locn2)]];
    float4 entryPointParam_draw2dVertex_lightColor [[user(locn3)]];
    float3 entryPointParam_draw2dVertex_darkColor [[user(locn4)]];
    float4 gl_Position [[position]];
};

struct draw2dVertex_in
{
    float2 input_position [[attribute(0)]];
    float2 input_uv [[attribute(1)]];
};

vertex draw2dVertex_out draw2dVertex(draw2dVertex_in in [[stage_in]], constant Draw2D_std140& draw [[buffer(2)]], texture2d<float> vertexTint [[texture(3)]], sampler vertexTintSmplr [[sampler(3)]], uint gl_VertexIndex [[vertex_id]])
{
    draw2dVertex_out out = {};
    float4 _233 = float4(1.0);
    float3 _234 = float3(0.0);
    if (draw.sources.z != 0.0)
    {
        int2 _74 = int2(uint2(uint2(vertexTint.get_width(), vertexTint.get_height())));
        int _78 = max((_74.y / 2), 1);
        int _86 = _74.x;
        int2 at = int2(int(gl_VertexIndex) - _86 * (int(gl_VertexIndex) / _86), (int(gl_VertexIndex) / _86) - _78 * ((int(gl_VertexIndex) / _86) / _78));
        _233 = vertexTint.read(uint2(int3(at, 0).xy), 0);
        _234 = vertexTint.read(uint2(int3(at + int2(0, _78), 0).xy), 0).xyz;
    }
    float2 _231 = in.input_uv;
    float2 _232 = in.input_position;
    float2 local;
    if (draw.flags.x != 0.0)
    {
        local = float2(1.0 - in.input_uv.y, in.input_uv.x);
    }
    else
    {
        local = in.input_uv;
    }
    float2 _230 = draw.region.xy + (local * draw.region.zw);
    float4 _159 = draw.transform * float4(in.input_position, 0.0, 1.0);
    _159.y = _159.y * draw.target.x;
    float4 position = _159;
    if (draw.target.y != 0.0)
    {
        float4 _174 = position;
        _174.z = (_174.z + _174.w) * 0.5;
        position = _174;
    }
    out.gl_Position = position;
    out.entryPointParam_draw2dVertex_texcoord = _230;
    out.entryPointParam_draw2dVertex_maskcoord = _231;
    out.entryPointParam_draw2dVertex_paintcoord = _232;
    out.entryPointParam_draw2dVertex_lightColor = _233;
    out.entryPointParam_draw2dVertex_darkColor = _234;
    return out;
}

