#version 330

uniform sampler2D garnet_sampler0;

in vec2 garnet_varying0;
layout(location = 0) out vec4 entryPointParam_presentFragment;

void main()
{
    entryPointParam_presentFragment = texture(garnet_sampler0, garnet_varying0);
}

