#version 330

layout(std140) uniform garnet_block2
{
    layout(row_major) mat4 transform;
    vec4 region;
    vec4 tint;
    vec4 flags;
    vec4 sources;
    vec4 target;
} draw;

uniform sampler2D garnet_sampler3;

layout(location = 1) in vec2 input_uv;
layout(location = 0) in vec2 input_position;
out vec2 garnet_varying0;
out vec2 garnet_varying1;
out vec2 garnet_varying2;
out vec4 garnet_varying3;
out vec3 garnet_varying4;

mat4 spvWorkaroundRowMajor(mat4 wrap) { return wrap; }

void main()
{
    vec4 _230 = vec4(1.0);
    vec3 _231 = vec3(0.0);
    if (draw.sources.z != 0.0)
    {
        ivec2 _71 = ivec2(uvec2(uvec2(textureSize(garnet_sampler3, 0))));
        int _75 = max((_71.y / 2), 1);
        int _83 = _71.x;
        ivec2 at = ivec2(gl_VertexID - _83 * (gl_VertexID / _83), (gl_VertexID / _83) - _75 * ((gl_VertexID / _83) / _75));
        _230 = texelFetch(garnet_sampler3, ivec3(at, 0).xy, 0);
        _231 = texelFetch(garnet_sampler3, ivec3(at + ivec2(0, _75), 0).xy, 0).xyz;
    }
    vec2 _228 = input_uv;
    vec2 _229 = input_position;
    vec2 local;
    if (draw.flags.x != 0.0)
    {
        local = vec2(1.0 - input_uv.y, input_uv.x);
    }
    else
    {
        local = input_uv;
    }
    vec2 _227 = draw.region.xy + (local * draw.region.zw);
    vec4 _156 = vec4(input_position, 0.0, 1.0) * spvWorkaroundRowMajor(draw.transform);
    _156.y = _156.y * draw.target.x;
    vec4 position = _156;
    if (draw.target.y != 0.0)
    {
        vec4 _171 = position;
        _171.z = (_171.z + _171.w) * 0.5;
        position = _171;
    }
    gl_Position = position;
    garnet_varying0 = _227;
    garnet_varying1 = _228;
    garnet_varying2 = _229;
    garnet_varying3 = _230;
    garnet_varying4 = _231;
    gl_Position.z = 2.0 * gl_Position.z - gl_Position.w;
}

