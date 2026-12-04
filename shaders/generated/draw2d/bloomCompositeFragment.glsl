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
} bloomComposite;

uniform sampler2D garnet_sampler0;
uniform sampler2D garnet_sampler1;

in vec2 garnet_varying0;
in vec2 garnet_varying1;
in vec4 garnet_varying3;
in vec3 garnet_varying4;
layout(location = 0) out vec4 entryPointParam_bloomCompositeFragment;

void main()
{
    vec2 _468;
    if (draw.sources.x != 0.0)
    {
        _468 = vec2(garnet_varying0.x, 1.0 - garnet_varying0.y);
    }
    else
    {
        _468 = garnet_varying0;
    }
    vec4 _492 = texture(garnet_sampler0, _468);
    if (!(draw.flags.y != 0.0))
    {
        vec4 _497 = _492;
        vec3 _501 = _497.xyz * _497.w;
        vec4 _846 = _497;
        _846.x = _501.x;
        _846.y = _501.y;
        _846.z = _501.z;
        _492 = _846;
    }
    vec2 _516;
    if (draw.sources.y != 0.0)
    {
        _516 = vec2(garnet_varying0.x, 1.0 - garnet_varying0.y);
    }
    else
    {
        _516 = garnet_varying0;
    }
    vec4 _537 = texture(garnet_sampler1, _516);
    if (!(draw.flags.w != 0.0))
    {
        vec4 _542 = _537;
        vec3 _546 = _542.xyz * _542.w;
        vec4 _852 = _542;
        _852.x = _546.x;
        _852.y = _546.y;
        _852.z = _546.z;
        _537 = _852;
    }
    vec3 added = max(_537.xyz, vec3(0.0)) * bloomComposite.intensity;
    vec2 _839 = garnet_varying1;
    vec4 _840 = garnet_varying3;
    vec3 _841 = garnet_varying4;
    vec4 _555 = vec4(_492.xyz + added, max(_492.w, clamp(max(added.x, max(added.y, added.z)), 0.0, 1.0)));
    float _556;
    if (draw.flags.z != 0.0)
    {
        vec2 _705;
        if (draw.sources.y != 0.0)
        {
            _705 = vec2(_839.x, 1.0 - _839.y);
        }
        else
        {
            _705 = _839;
        }
        vec4 _726 = texture(garnet_sampler1, _705);
        if (!(draw.flags.w != 0.0))
        {
            vec4 _731 = _726;
            vec3 _735 = _731.xyz * _731.w;
            vec4 _858 = _731;
            _858.x = _735.x;
            _858.y = _735.y;
            _858.z = _735.z;
            _726 = _858;
        }
        bool _639;
        if (draw.flags.z == 2.0)
        {
            _639 = true;
        }
        else
        {
            _639 = draw.flags.z == 4.0;
        }
        float _640;
        if (_639)
        {
            _640 = dot(_726.xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
        }
        else
        {
            _640 = _726.w;
        }
        if (draw.flags.z == 5.0)
        {
            _639 = true;
        }
        else
        {
            _639 = draw.flags.z == 6.0;
        }
        if (_639)
        {
            vec3 _641;
            if (_726.w > 0.0)
            {
                _641 = clamp(_726.xyz / vec3(_726.w), vec3(0.0), vec3(1.0));
            }
            else
            {
                _641 = vec3(0.0);
            }
            float _753;
            if (_641.x <= 0.003130800090730190277099609375)
            {
                _753 = 12.9200000762939453125 * _641.x;
            }
            else
            {
                _753 = (1.05499994754791259765625 * pow(_641.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _765;
            if (_641.y <= 0.003130800090730190277099609375)
            {
                _765 = 12.9200000762939453125 * _641.y;
            }
            else
            {
                _765 = (1.05499994754791259765625 * pow(_641.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _777;
            if (_641.z <= 0.003130800090730190277099609375)
            {
                _777 = 12.9200000762939453125 * _641.z;
            }
            else
            {
                _777 = (1.05499994754791259765625 * pow(_641.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            _640 = dot(vec3(_753, _765, _777), vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _726.w;
        }
        if (draw.flags.z == 3.0)
        {
            _639 = true;
        }
        else
        {
            _639 = draw.flags.z == 4.0;
        }
        if (_639)
        {
            _639 = true;
        }
        else
        {
            _639 = draw.flags.z == 6.0;
        }
        if (_639)
        {
            _640 = 1.0 - _640;
        }
        _556 = _640;
    }
    else
    {
        _556 = 1.0;
    }
    vec4 _571 = _555;
    vec3 _586 = (_571.xyz * _840.xyz) + ((vec3(_571.w) - _571.xyz) * _841);
    vec4 _864 = _571;
    _864.x = _586.x;
    _864.y = _586.y;
    _864.z = _586.z;
    vec4 _595 = _864 * _840.w;
    _555 = _595;
    vec4 _557 = (_595 * _556) * vec4(draw.tint.xyz * draw.tint.w, draw.tint.w);
    bool _558;
    if (draw.sources.w != 0.0)
    {
        _558 = _557.w > 0.0;
    }
    else
    {
        _558 = false;
    }
    if (_558)
    {
        vec3 _626 = clamp(_557.xyz / vec3(_557.w), vec3(0.0), vec3(1.0));
        float _791 = _626.x;
        float _798;
        if (_791 <= 0.003130800090730190277099609375)
        {
            _798 = 12.9200000762939453125 * _791;
        }
        else
        {
            _798 = (1.05499994754791259765625 * pow(_791, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _793 = _626.y;
        float _810;
        if (_793 <= 0.003130800090730190277099609375)
        {
            _810 = 12.9200000762939453125 * _793;
        }
        else
        {
            _810 = (1.05499994754791259765625 * pow(_793, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _795 = _626.z;
        float _822;
        if (_795 <= 0.003130800090730190277099609375)
        {
            _822 = 12.9200000762939453125 * _795;
        }
        else
        {
            _822 = (1.05499994754791259765625 * pow(_795, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        vec4 _628 = _557;
        vec3 _630 = vec3(_798, _810, _822) * _628.w;
        vec4 _870 = _628;
        _870.x = _630.x;
        _870.y = _630.y;
        _870.z = _630.z;
        _557 = _870;
    }
    entryPointParam_bloomCompositeFragment = _557;
}

