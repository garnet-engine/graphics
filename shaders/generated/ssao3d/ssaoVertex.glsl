#version 330

void main()
{
    uint _10 = uint(gl_VertexID);
    gl_Position = vec4((vec2(float((_10 << uint(1)) & 2u), float(_10 & 2u)) * 2.0) - vec2(1.0), 0.0, 1.0);
    gl_Position.z = 2.0 * gl_Position.z - gl_Position.w;
}

