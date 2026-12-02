#version 330

struct _Array_std140_vector_float_4_35
{
    vec4 data[35];
};

layout(std140) uniform garnet_block2
{
    layout(row_major) mat4 transform;
    vec4 region;
    vec4 tint;
    vec4 flags;
    vec4 sources;
    vec4 target;
    _Array_std140_vector_float_4_35 g;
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
    vec4 _233 = vec4(1.0);
    vec3 _234 = vec3(0.0);
    if (draw.sources.z != 0.0)
    {
        ivec2 _74 = ivec2(uvec2(uvec2(textureSize(garnet_sampler3, 0))));
        int _78 = max((_74.y / 2), 1);
        int _86 = _74.x;
        ivec2 at = ivec2(gl_VertexID - _86 * (gl_VertexID / _86), (gl_VertexID / _86) - _78 * ((gl_VertexID / _86) / _78));
        _233 = texelFetch(garnet_sampler3, ivec3(at, 0).xy, 0);
        _234 = texelFetch(garnet_sampler3, ivec3(at + ivec2(0, _78), 0).xy, 0).xyz;
    }
    vec2 _231 = input_uv;
    vec2 _232 = input_position;
    vec2 local;
    if (draw.flags.x != 0.0)
    {
        local = vec2(1.0 - input_uv.y, input_uv.x);
    }
    else
    {
        local = input_uv;
    }
    vec2 _230 = draw.region.xy + (local * draw.region.zw);
    vec4 _159 = vec4(input_position, 0.0, 1.0) * spvWorkaroundRowMajor(draw.transform);
    _159.y = _159.y * draw.target.x;
    vec4 position = _159;
    if (draw.target.y != 0.0)
    {
        vec4 _174 = position;
        _174.z = (_174.z + _174.w) * 0.5;
        position = _174;
    }
    gl_Position = position;
    garnet_varying0 = _230;
    garnet_varying1 = _231;
    garnet_varying2 = _232;
    garnet_varying3 = _233;
    garnet_varying4 = _234;
    gl_Position.z = 2.0 * gl_Position.z - gl_Position.w;
}

