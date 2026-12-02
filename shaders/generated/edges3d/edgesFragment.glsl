#version 330

layout(std140) uniform garnet_block1
{
    layout(row_major) mat4 inverseViewProjection;
    vec4 eye;
    vec4 settings;
    vec4 color;
    vec4 pixel;
} edges;

uniform sampler2D garnet_sampler0;

layout(location = 0) out vec4 entryPointParam_edgesFragment;

mat4 spvWorkaroundRowMajor(mat4 wrap) { return wrap; }

void main()
{
    vec2 _14 = floor(gl_FragCoord.xy);
    vec2 _28 = vec2(1.0, 0.0) * edges.settings.x;
    uvec2 _461 = uvec2(textureSize(garnet_sampler0, 0));
    uvec2 _489 = uvec2(textureSize(garnet_sampler0, 0));
    vec2 _82 = vec2(0.0, 1.0) * edges.settings.x;
    uvec2 _517 = uvec2(textureSize(garnet_sampler0, 0));
    uvec2 _545 = uvec2(textureSize(garnet_sampler0, 0));
    vec2 _89 = vec2(1.0, 0.0) * edges.settings.y;
    uvec2 _573 = uvec2(textureSize(garnet_sampler0, 0));
    uvec2 _601 = uvec2(textureSize(garnet_sampler0, 0));
    vec2 _94 = vec2(0.0, 1.0) * edges.settings.y;
    uvec2 _629 = uvec2(textureSize(garnet_sampler0, 0));
    uvec2 _657 = uvec2(textureSize(garnet_sampler0, 0));
    uvec2 _685 = uvec2(textureSize(garnet_sampler0, 0));
    vec4 _701 = texelFetch(garnet_sampler0, ivec3(clamp(ivec2(_14), ivec2(0), ivec2(int(_685.x), int(_685.y)) - ivec2(1)), 0).xy, 0);
    float _703 = _701.x;
    vec4 _704 = vec4(texelFetch(garnet_sampler0, ivec3(clamp(ivec2(_14 - _28), ivec2(0), ivec2(int(_461.x), int(_461.y)) - ivec2(1)), 0).xy, 0).x, texelFetch(garnet_sampler0, ivec3(clamp(ivec2(_14 + _28), ivec2(0), ivec2(int(_489.x), int(_489.y)) - ivec2(1)), 0).xy, 0).x, texelFetch(garnet_sampler0, ivec3(clamp(ivec2(_14 - _82), ivec2(0), ivec2(int(_517.x), int(_517.y)) - ivec2(1)), 0).xy, 0).x, texelFetch(garnet_sampler0, ivec3(clamp(ivec2(_14 + _82), ivec2(0), ivec2(int(_545.x), int(_545.y)) - ivec2(1)), 0).xy, 0).x);
    vec4 _705 = vec4(texelFetch(garnet_sampler0, ivec3(clamp(ivec2(_14 - _89), ivec2(0), ivec2(int(_573.x), int(_573.y)) - ivec2(1)), 0).xy, 0).x, texelFetch(garnet_sampler0, ivec3(clamp(ivec2(_14 + _89), ivec2(0), ivec2(int(_601.x), int(_601.y)) - ivec2(1)), 0).xy, 0).x, texelFetch(garnet_sampler0, ivec3(clamp(ivec2(_14 - _94), ivec2(0), ivec2(int(_629.x), int(_629.y)) - ivec2(1)), 0).xy, 0).x, texelFetch(garnet_sampler0, ivec3(clamp(ivec2(_14 + _94), ivec2(0), ivec2(int(_657.x), int(_657.y)) - ivec2(1)), 0).xy, 0).x);
    vec2 _902 = (((_14 + vec2(0.5)) * edges.pixel.xy) * 2.0) - vec2(1.0);
    _902.y = _902.y * edges.pixel.z;
    vec4 _908 = vec4(_902, _703, 1.0) * spvWorkaroundRowMajor(edges.inverseViewProjection);
    vec3 _912 = _908.xyz / vec3(_908.w);
    float _724 = distance(_912, edges.eye.xyz);
    float _706 = _724;
    float _707 = 0.0;
    int _708 = 0;
    float _709;
    bool _710;
    bool _711;
    vec2 _712;
    vec3 _713;
    float _714;
    for (;;)
    {
        bool _727_ladder_break = false;
        do
        {
            if (!(_708 < 4))
            {
                _727_ladder_break = true;
                break;
            }
            if (_708 == 0)
            {
                _712 = vec2(-1.0, 0.0);
            }
            else
            {
                if (_708 == 1)
                {
                    _712 = vec2(1.0, 0.0);
                }
                else
                {
                    if (_708 == 2)
                    {
                        _712 = vec2(0.0, -1.0);
                    }
                    else
                    {
                        _712 = vec2(0.0, 1.0);
                    }
                }
            }
            int _751 = _708 ^ 1;
            if (_705[_708] >= _703)
            {
                _709 = _706;
                break;
            }
            vec2 _760 = _712 * edges.settings.y;
            vec2 _931 = ((((_14 + _760) + vec2(0.5)) * edges.pixel.xy) * 2.0) - vec2(1.0);
            _931.y = _931.y * edges.pixel.z;
            vec4 _937 = vec4(_931, _705[_708], 1.0) * spvWorkaroundRowMajor(edges.inverseViewProjection);
            if (_705[_751] < 1.0)
            {
                _710 = _703 < 1.0;
            }
            else
            {
                _710 = false;
            }
            if (_710)
            {
                vec2 _960 = ((((_14 - _760) + vec2(0.5)) * edges.pixel.xy) * 2.0) - vec2(1.0);
                _960.y = _960.y * edges.pixel.z;
                vec4 _966 = vec4(_960, _705[_751], 1.0) * spvWorkaroundRowMajor(edges.inverseViewProjection);
                _713 = (_912 * 2.0) - (_966.xyz / vec3(_966.w));
            }
            else
            {
                _713 = _912;
            }
            float _776 = distance(_937.xyz / vec3(_937.w), edges.eye.xyz);
            if (_776 < (distance(_713, edges.eye.xyz) - (edges.eye.w * _724)))
            {
                _711 = _776 < (_724 * (1.0 - edges.eye.w));
            }
            else
            {
                _711 = false;
            }
            if (_711)
            {
                _709 = min(_706, _776);
                _714 = 1.0;
            }
            else
            {
                _709 = _706;
                _714 = _707;
            }
            _707 = _714;
            break;
        } while(false);
        if (_727_ladder_break)
        {
            break;
        }
        _706 = _709;
        _708++;
        continue;
    }
    if (_703 < 1.0)
    {
        int _715 = 0;
        for (;;)
        {
            bool _810_ladder_break = false;
            do
            {
                if (!(_715 < 2))
                {
                    _810_ladder_break = true;
                    break;
                }
                int _816 = 2 * _715;
                int _819 = _816 + 1;
                if (_704[_816] >= 1.0)
                {
                    _710 = true;
                }
                else
                {
                    _710 = _704[_819] >= 1.0;
                }
                if (_710)
                {
                    break;
                }
                if (_715 == 0)
                {
                    _712 = vec2(1.0, 0.0);
                }
                else
                {
                    _712 = vec2(0.0, 1.0);
                }
                vec2 _837 = _712 * edges.settings.x;
                vec2 _989 = ((((_14 - _837) + vec2(0.5)) * edges.pixel.xy) * 2.0) - vec2(1.0);
                _989.y = _989.y * edges.pixel.z;
                vec4 _995 = vec4(_989, _704[_816], 1.0) * spvWorkaroundRowMajor(edges.inverseViewProjection);
                vec3 _840 = _912 - (_995.xyz / vec3(_995.w));
                vec2 _1018 = ((((_14 + _837) + vec2(0.5)) * edges.pixel.xy) * 2.0) - vec2(1.0);
                _1018.y = _1018.y * edges.pixel.z;
                vec4 _1024 = vec4(_1018, _704[_819], 1.0) * spvWorkaroundRowMajor(edges.inverseViewProjection);
                vec3 _843 = (_1024.xyz / vec3(_1024.w)) - _912;
                float _844 = length(_840);
                float _845 = length(_843);
                if (max(_844, _845) < (6.0 * min(_844, _845)))
                {
                    _711 = dot(_840, _843) < ((edges.settings.z * _844) * _845);
                }
                else
                {
                    _711 = false;
                }
                if (_711)
                {
                    _709 = 1.0;
                }
                else
                {
                    _709 = _707;
                }
                _707 = _709;
                break;
            } while(false);
            if (_810_ladder_break)
            {
                break;
            }
            _715++;
            continue;
        }
    }
    if (edges.settings.w > 0.0)
    {
        _709 = 1.0 - smoothstep(0.60000002384185791015625 * edges.settings.w, edges.settings.w, _706);
    }
    else
    {
        _709 = 1.0;
    }
    float _883 = _707 * _709;
    if (_883 <= 0.0)
    {
        discard;
    }
    entryPointParam_edgesFragment = edges.color * _883;
}

