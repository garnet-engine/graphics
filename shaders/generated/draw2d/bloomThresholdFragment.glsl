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
    float threshold;
    float knee;
} bloomThreshold;

uniform sampler2D garnet_sampler0;
uniform sampler2D garnet_sampler1;

in vec2 garnet_varying0;
in vec2 garnet_varying1;
in vec4 garnet_varying3;
in vec3 garnet_varying4;
layout(location = 0) out vec4 entryPointParam_bloomThresholdFragment;

void main()
{
    vec2 _508;
    if (draw.sources.x != 0.0)
    {
        _508 = vec2(garnet_varying0.x, 1.0 - garnet_varying0.y);
    }
    else
    {
        _508 = garnet_varying0;
    }
    vec4 _532 = texture(garnet_sampler0, _508);
    if (!(draw.flags.y != 0.0))
    {
        vec4 _537 = _532;
        vec3 _541 = _537.xyz * _537.w;
        vec4 _841 = _537;
        _841.x = _541.x;
        _841.y = _541.y;
        _841.z = _541.z;
        _532 = _841;
    }
    vec3 straight;
    if (_532.w > 0.0)
    {
        straight = max(_532.xyz / vec3(_532.w), vec3(0.0));
    }
    else
    {
        straight = vec3(0.0);
    }
    float _150 = dot(straight, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
    float _163 = _150 - bloomThreshold.threshold;
    float _167 = clamp(_163 + bloomThreshold.knee, 0.0, 2.0 * bloomThreshold.knee);
    float soft;
    if (bloomThreshold.knee > 0.0)
    {
        soft = (_167 * _167) / ((4.0 * bloomThreshold.knee) + 9.9999997473787516355514526367188e-06);
    }
    else
    {
        soft = 0.0;
    }
    float scale;
    if (_150 > 9.9999997473787516355514526367188e-06)
    {
        scale = max(soft, _163) / _150;
    }
    else
    {
        scale = 0.0;
    }
    vec2 _834 = garnet_varying1;
    vec4 _835 = garnet_varying3;
    vec3 _836 = garnet_varying4;
    vec4 _550 = vec4((straight * scale) * _532.w, _532.w);
    float _551;
    if (draw.flags.z != 0.0)
    {
        vec2 _700;
        if (draw.sources.y != 0.0)
        {
            _700 = vec2(_834.x, 1.0 - _834.y);
        }
        else
        {
            _700 = _834;
        }
        vec4 _721 = texture(garnet_sampler1, _700);
        if (!(draw.flags.w != 0.0))
        {
            vec4 _726 = _721;
            vec3 _730 = _726.xyz * _726.w;
            vec4 _847 = _726;
            _847.x = _730.x;
            _847.y = _730.y;
            _847.z = _730.z;
            _721 = _847;
        }
        bool _634;
        if (draw.flags.z == 2.0)
        {
            _634 = true;
        }
        else
        {
            _634 = draw.flags.z == 4.0;
        }
        float _635;
        if (_634)
        {
            _635 = dot(_721.xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
        }
        else
        {
            _635 = _721.w;
        }
        if (draw.flags.z == 5.0)
        {
            _634 = true;
        }
        else
        {
            _634 = draw.flags.z == 6.0;
        }
        if (_634)
        {
            vec3 _636;
            if (_721.w > 0.0)
            {
                _636 = clamp(_721.xyz / vec3(_721.w), vec3(0.0), vec3(1.0));
            }
            else
            {
                _636 = vec3(0.0);
            }
            float _748;
            if (_636.x <= 0.003130800090730190277099609375)
            {
                _748 = 12.9200000762939453125 * _636.x;
            }
            else
            {
                _748 = (1.05499994754791259765625 * pow(_636.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _760;
            if (_636.y <= 0.003130800090730190277099609375)
            {
                _760 = 12.9200000762939453125 * _636.y;
            }
            else
            {
                _760 = (1.05499994754791259765625 * pow(_636.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _772;
            if (_636.z <= 0.003130800090730190277099609375)
            {
                _772 = 12.9200000762939453125 * _636.z;
            }
            else
            {
                _772 = (1.05499994754791259765625 * pow(_636.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            _635 = dot(vec3(_748, _760, _772), vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _721.w;
        }
        if (draw.flags.z == 3.0)
        {
            _634 = true;
        }
        else
        {
            _634 = draw.flags.z == 4.0;
        }
        if (_634)
        {
            _634 = true;
        }
        else
        {
            _634 = draw.flags.z == 6.0;
        }
        if (_634)
        {
            _635 = 1.0 - _635;
        }
        _551 = _635;
    }
    else
    {
        _551 = 1.0;
    }
    vec4 _566 = _550;
    vec3 _581 = (_566.xyz * _835.xyz) + ((vec3(_566.w) - _566.xyz) * _836);
    vec4 _853 = _566;
    _853.x = _581.x;
    _853.y = _581.y;
    _853.z = _581.z;
    vec4 _590 = _853 * _835.w;
    _550 = _590;
    vec4 _552 = (_590 * _551) * vec4(draw.tint.xyz * draw.tint.w, draw.tint.w);
    bool _553;
    if (draw.sources.w != 0.0)
    {
        _553 = _552.w > 0.0;
    }
    else
    {
        _553 = false;
    }
    if (_553)
    {
        vec3 _621 = clamp(_552.xyz / vec3(_552.w), vec3(0.0), vec3(1.0));
        float _786 = _621.x;
        float _793;
        if (_786 <= 0.003130800090730190277099609375)
        {
            _793 = 12.9200000762939453125 * _786;
        }
        else
        {
            _793 = (1.05499994754791259765625 * pow(_786, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _788 = _621.y;
        float _805;
        if (_788 <= 0.003130800090730190277099609375)
        {
            _805 = 12.9200000762939453125 * _788;
        }
        else
        {
            _805 = (1.05499994754791259765625 * pow(_788, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _790 = _621.z;
        float _817;
        if (_790 <= 0.003130800090730190277099609375)
        {
            _817 = 12.9200000762939453125 * _790;
        }
        else
        {
            _817 = (1.05499994754791259765625 * pow(_790, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        vec4 _623 = _552;
        vec3 _625 = vec3(_793, _805, _817) * _623.w;
        vec4 _859 = _623;
        _859.x = _625.x;
        _859.y = _625.y;
        _859.z = _625.z;
        _552 = _859;
    }
    entryPointParam_bloomThresholdFragment = _552;
}

