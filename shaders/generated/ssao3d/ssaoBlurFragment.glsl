#version 330

layout(std140) uniform garnet_block1
{
    layout(row_major) mat4 inverseViewProjection;
    vec4 eye;
    vec4 settings;
    vec4 pixel;
} ssao;

uniform sampler2D garnet_sampler0;
uniform sampler2D garnet_sampler2;

layout(location = 0) out vec4 entryPointParam_ssaoBlurFragment;

mat4 spvWorkaroundRowMajor(mat4 wrap) { return wrap; }

void main()
{
    vec2 _47 = floor(gl_FragCoord.xy);
    uvec2 _295 = uvec2(textureSize(garnet_sampler0, 0));
    vec4 _311 = texelFetch(garnet_sampler0, ivec3(clamp(ivec2(_47), ivec2(0), ivec2(int(_295.x), int(_295.y)) - ivec2(1)), 0).xy, 0);
    float _313 = _311.x;
    if (_313 >= 1.0)
    {
        discard;
    }
    vec2 _333 = (((_47 + vec2(0.5)) * ssao.pixel.xy) * 2.0) - vec2(1.0);
    _333.y = _333.y * ssao.pixel.z;
    vec4 _339 = vec4(_333, _313, 1.0) * spvWorkaroundRowMajor(ssao.inverseViewProjection);
    float _159 = length((_339.xyz / vec3(_339.w)) - ssao.eye.xyz);
    float _166 = max(ssao.settings.x * 0.3499999940395355224609375, 0.0500000007450580596923828125);
    int dy = -2;
    float sum = 0.0;
    float total = 0.0;
    for (;;)
    {
        if (!(dy <= 2))
        {
            break;
        }
        int dx = -2;
        float sum_1 = sum;
        float total_1 = total;
        for (;;)
        {
            bool _24_ladder_break = false;
            do
            {
                if (!(dx <= 2))
                {
                    _24_ladder_break = true;
                    break;
                }
                vec2 nq = _47 + vec2(float(dx), float(dy));
                uvec2 _353 = uvec2(textureSize(garnet_sampler0, 0));
                vec4 _369 = texelFetch(garnet_sampler0, ivec3(clamp(ivec2(nq), ivec2(0), ivec2(int(_353.x), int(_353.y)) - ivec2(1)), 0).xy, 0);
                float _371 = _369.x;
                if (_371 >= 1.0)
                {
                    break;
                }
                vec2 _390 = (((nq + vec2(0.5)) * ssao.pixel.xy) * 2.0) - vec2(1.0);
                _390.y = _390.y * ssao.pixel.z;
                vec4 _396 = vec4(_390, _371, 1.0) * spvWorkaroundRowMajor(ssao.inverseViewProjection);
                float dd = abs(length((_396.xyz / vec3(_396.w)) - ssao.eye.xyz) - _159) / _166;
                float _214 = exp(((-0.125) * float((dx * dx) + (dy * dy))) - (dd * dd));
                uvec2 _407 = uvec2(textureSize(garnet_sampler2, 0));
                sum_1 += (texelFetch(garnet_sampler2, ivec3(clamp(ivec2(nq), ivec2(0), ivec2(int(_407.x), int(_407.y)) - ivec2(1)), 0).xy, 0).x * _214);
                total_1 += _214;
                break;
            } while(false);
            if (_24_ladder_break)
            {
                break;
            }
            dx++;
            continue;
        }
        dy++;
        sum = sum_1;
        total = total_1;
        continue;
    }
    float _276 = clamp(sum / max(total, 9.9999997473787516355514526367188e-06), 0.0, 1.0);
    if (_276 <= 0.001000000047497451305389404296875)
    {
        discard;
    }
    entryPointParam_ssaoBlurFragment = vec4(0.0, 0.0, 0.0, _276);
}

