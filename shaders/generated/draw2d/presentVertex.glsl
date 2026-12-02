#version 330

out vec2 garnet_varying0;

void main()
{
    float _21 = float((uint(gl_VertexID) << uint(1)) & 2u);
    float _25 = float(uint(gl_VertexID) & 2u);
    gl_Position = vec4((_21 * 2.0) - 1.0, 1.0 - (_25 * 2.0), 0.0, 1.0);
    garnet_varying0 = vec2(_21, _25);
    gl_Position.z = 2.0 * gl_Position.z - gl_Position.w;
}

