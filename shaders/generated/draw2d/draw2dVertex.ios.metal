#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

struct Draw2D_std140
{
    float4x4 transform;
    float4 region;
    float4 tint;
    float4 flags;
    float4 sources;
    float4 target;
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
    float4 _230 = float4(1.0);
    float3 _231 = float3(0.0);
    if (draw.sources.z != 0.0)
    {
        int2 _71 = int2(uint2(uint2(vertexTint.get_width(), vertexTint.get_height())));
        int _75 = max((_71.y / 2), 1);
        int _83 = _71.x;
        int2 at = int2(int(gl_VertexIndex) - _83 * (int(gl_VertexIndex) / _83), (int(gl_VertexIndex) / _83) - _75 * ((int(gl_VertexIndex) / _83) / _75));
        _230 = vertexTint.read(uint2(int3(at, 0).xy), 0);
        _231 = vertexTint.read(uint2(int3(at + int2(0, _75), 0).xy), 0).xyz;
    }
    float2 _228 = in.input_uv;
    float2 _229 = in.input_position;
    float2 local;
    if (draw.flags.x != 0.0)
    {
        local = float2(1.0 - in.input_uv.y, in.input_uv.x);
    }
    else
    {
        local = in.input_uv;
    }
    float2 _227 = draw.region.xy + (local * draw.region.zw);
    float4 _156 = draw.transform * float4(in.input_position, 0.0, 1.0);
    _156.y = _156.y * draw.target.x;
    float4 position = _156;
    if (draw.target.y != 0.0)
    {
        float4 _171 = position;
        _171.z = (_171.z + _171.w) * 0.5;
        position = _171;
    }
    out.gl_Position = position;
    out.entryPointParam_draw2dVertex_texcoord = _227;
    out.entryPointParam_draw2dVertex_maskcoord = _228;
    out.entryPointParam_draw2dVertex_paintcoord = _229;
    out.entryPointParam_draw2dVertex_lightColor = _230;
    out.entryPointParam_draw2dVertex_darkColor = _231;
    return out;
}

