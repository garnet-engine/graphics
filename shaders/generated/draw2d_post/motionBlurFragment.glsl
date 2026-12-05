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

layout(std140) uniform garnet_block4
{
    float intensity;
    float maxRadiusPx;
    float samples;
    float reserved;
} motionBlur;

uniform sampler2D garnet_sampler0;
uniform sampler2D garnet_sampler1;

in vec2 garnet_varying0;
in vec2 garnet_varying1;
in vec4 garnet_varying3;
in vec3 garnet_varying4;
layout(location = 0) out vec4 entryPointParam_motionBlurFragment;

void main()
{
    vec2 _601;
    if (draw.sources.x != 0.0)
    {
        _601 = vec2(garnet_varying0.x, 1.0 - garnet_varying0.y);
    }
    else
    {
        _601 = garnet_varying0;
    }
    vec4 _625 = texture(garnet_sampler0, _601);
    if (!(draw.flags.y != 0.0))
    {
        vec4 _630 = _625;
        vec3 _634 = _630.xyz * _630.w;
        vec4 _1087 = _630;
        _1087.x = _634.x;
        _1087.y = _634.y;
        _1087.z = _634.z;
        _625 = _1087;
    }
    vec4 _644;
    do
    {
        bool _645;
        if (motionBlur.intensity <= 0.0)
        {
            _645 = true;
        }
        else
        {
            _645 = _625.w <= 0.0;
        }
        if (_645)
        {
            _644 = _625;
            break;
        }
        vec2 _726;
        if (draw.sources.y != 0.0)
        {
            _726 = vec2(garnet_varying0.x, 1.0 - garnet_varying0.y);
        }
        else
        {
            _726 = garnet_varying0;
        }
        vec4 _724 = texture(garnet_sampler1, _726);
        vec2 _664 = _724.xy * motionBlur.intensity;
        float _668 = length(_664 * vec2(uvec2(uvec2(textureSize(garnet_sampler0, 0)))));
        if (_668 <= 0.25)
        {
            _644 = _625;
            break;
        }
        vec2 _676 = _664 * (min(_668, motionBlur.maxRadiusPx) / _668);
        int _681 = clamp(int(motionBlur.samples + 0.5), 2, 32);
        int _646 = 0;
        vec4 _647 = vec4(0.0);
        vec2 _754;
        for (;;)
        {
            if (!(_646 < 32))
            {
                break;
            }
            if (_646 >= _681)
            {
                break;
            }
            vec2 _702 = clamp(garnet_varying0 + (_676 * ((float(_646) / float(_681 - 1)) - 0.5)), vec2(0.0), vec2(1.0));
            if (draw.sources.x != 0.0)
            {
                _754 = vec2(_702.x, 1.0 - _702.y);
            }
            else
            {
                _754 = _702;
            }
            vec4 _778 = textureLod(garnet_sampler0, _754, 0.0);
            if (!(draw.flags.y != 0.0))
            {
                vec4 _783 = _778;
                vec3 _787 = _783.xyz * _783.w;
                vec4 _1093 = _783;
                _1093.x = _787.x;
                _1093.y = _787.y;
                _1093.z = _787.z;
                _778 = _1093;
            }
            _646++;
            _647 += _778;
            continue;
        }
        _644 = _647 / vec4(float(_681));
        break;
    } while(false);
    vec2 _1080 = garnet_varying1;
    vec4 _1081 = garnet_varying3;
    vec3 _1082 = garnet_varying4;
    vec4 _796 = _644;
    float _797;
    if (draw.flags.z != 0.0)
    {
        vec2 _946;
        if (draw.sources.y != 0.0)
        {
            _946 = vec2(_1080.x, 1.0 - _1080.y);
        }
        else
        {
            _946 = _1080;
        }
        vec4 _967 = texture(garnet_sampler1, _946);
        if (!(draw.flags.w != 0.0))
        {
            vec4 _972 = _967;
            vec3 _976 = _972.xyz * _972.w;
            vec4 _1099 = _972;
            _1099.x = _976.x;
            _1099.y = _976.y;
            _1099.z = _976.z;
            _967 = _1099;
        }
        bool _880;
        if (draw.flags.z == 2.0)
        {
            _880 = true;
        }
        else
        {
            _880 = draw.flags.z == 4.0;
        }
        float _881;
        if (_880)
        {
            _881 = dot(_967.xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
        }
        else
        {
            _881 = _967.w;
        }
        if (draw.flags.z == 5.0)
        {
            _880 = true;
        }
        else
        {
            _880 = draw.flags.z == 6.0;
        }
        if (_880)
        {
            vec3 _882;
            if (_967.w > 0.0)
            {
                _882 = clamp(_967.xyz / vec3(_967.w), vec3(0.0), vec3(1.0));
            }
            else
            {
                _882 = vec3(0.0);
            }
            float _994;
            if (_882.x <= 0.003130800090730190277099609375)
            {
                _994 = 12.9200000762939453125 * _882.x;
            }
            else
            {
                _994 = (1.05499994754791259765625 * pow(_882.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _1006;
            if (_882.y <= 0.003130800090730190277099609375)
            {
                _1006 = 12.9200000762939453125 * _882.y;
            }
            else
            {
                _1006 = (1.05499994754791259765625 * pow(_882.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _1018;
            if (_882.z <= 0.003130800090730190277099609375)
            {
                _1018 = 12.9200000762939453125 * _882.z;
            }
            else
            {
                _1018 = (1.05499994754791259765625 * pow(_882.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            _881 = dot(vec3(_994, _1006, _1018), vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _967.w;
        }
        if (draw.flags.z == 3.0)
        {
            _880 = true;
        }
        else
        {
            _880 = draw.flags.z == 4.0;
        }
        if (_880)
        {
            _880 = true;
        }
        else
        {
            _880 = draw.flags.z == 6.0;
        }
        if (_880)
        {
            _881 = 1.0 - _881;
        }
        _797 = _881;
    }
    else
    {
        _797 = 1.0;
    }
    vec4 _812 = _796;
    vec3 _827 = (_812.xyz * _1081.xyz) + ((vec3(_812.w) - _812.xyz) * _1082);
    vec4 _1105 = _812;
    _1105.x = _827.x;
    _1105.y = _827.y;
    _1105.z = _827.z;
    vec4 _836 = _1105 * _1081.w;
    _796 = _836;
    vec4 _798 = (_836 * _797) * vec4(draw.tint.xyz * draw.tint.w, draw.tint.w);
    bool _799;
    if (draw.sources.w != 0.0)
    {
        _799 = _798.w > 0.0;
    }
    else
    {
        _799 = false;
    }
    if (_799)
    {
        vec3 _867 = clamp(_798.xyz / vec3(_798.w), vec3(0.0), vec3(1.0));
        float _1032 = _867.x;
        float _1039;
        if (_1032 <= 0.003130800090730190277099609375)
        {
            _1039 = 12.9200000762939453125 * _1032;
        }
        else
        {
            _1039 = (1.05499994754791259765625 * pow(_1032, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _1034 = _867.y;
        float _1051;
        if (_1034 <= 0.003130800090730190277099609375)
        {
            _1051 = 12.9200000762939453125 * _1034;
        }
        else
        {
            _1051 = (1.05499994754791259765625 * pow(_1034, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _1036 = _867.z;
        float _1063;
        if (_1036 <= 0.003130800090730190277099609375)
        {
            _1063 = 12.9200000762939453125 * _1036;
        }
        else
        {
            _1063 = (1.05499994754791259765625 * pow(_1036, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        vec4 _869 = _798;
        vec3 _871 = vec3(_1039, _1051, _1063) * _869.w;
        vec4 _1111 = _869;
        _1111.x = _871.x;
        _1111.y = _871.y;
        _1111.z = _871.z;
        _798 = _1111;
    }
    entryPointParam_motionBlurFragment = _798;
}

