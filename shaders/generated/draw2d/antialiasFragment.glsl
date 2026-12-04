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

uniform sampler2D garnet_sampler0;
uniform sampler2D garnet_sampler1;

in vec2 garnet_varying0;
in vec2 garnet_varying1;
in vec4 garnet_varying3;
in vec3 garnet_varying4;
layout(location = 0) out vec4 entryPointParam_antialiasFragment;

void main()
{
    vec2 _574;
    if (draw.sources.x != 0.0)
    {
        _574 = vec2(garnet_varying0.x, 1.0 - garnet_varying0.y);
    }
    else
    {
        _574 = garnet_varying0;
    }
    vec4 _598 = texture(garnet_sampler0, _574);
    if (!(draw.flags.y != 0.0))
    {
        vec4 _603 = _598;
        vec3 _607 = _603.xyz * _603.w;
        vec4 _1065 = _603;
        _1065.x = _607.x;
        _1065.y = _607.y;
        _1065.z = _607.z;
        _598 = _1065;
    }
    vec2 _151 = vec2(uvec2(uvec2(textureSize(garnet_sampler0, 0))));
    vec2 px = vec2(1.0) / _151;
    vec2 _157 = garnet_varying0 + (vec2(-1.0) / _151);
    vec2 _629;
    if (draw.sources.x != 0.0)
    {
        _629 = vec2(_157.x, 1.0 - _157.y);
    }
    else
    {
        _629 = _157;
    }
    vec4 _645 = texture(garnet_sampler0, _629);
    float _160 = dot(_645.xyz, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625));
    vec2 _167 = garnet_varying0 + (vec2(1.0, -1.0) / _151);
    vec2 _647;
    if (draw.sources.x != 0.0)
    {
        _647 = vec2(_167.x, 1.0 - _167.y);
    }
    else
    {
        _647 = _167;
    }
    vec4 _663 = texture(garnet_sampler0, _647);
    float _170 = dot(_663.xyz, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625));
    vec2 _173 = garnet_varying0 + (vec2(-1.0, 1.0) / _151);
    vec2 _665;
    if (draw.sources.x != 0.0)
    {
        _665 = vec2(_173.x, 1.0 - _173.y);
    }
    else
    {
        _665 = _173;
    }
    vec4 _681 = texture(garnet_sampler0, _665);
    float _176 = dot(_681.xyz, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625));
    vec2 _177 = garnet_varying0 + px;
    vec2 _683;
    if (draw.sources.x != 0.0)
    {
        _683 = vec2(_177.x, 1.0 - _177.y);
    }
    else
    {
        _683 = _177;
    }
    vec4 _699 = texture(garnet_sampler0, _683);
    float _180 = dot(_699.xyz, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625));
    float _182 = dot(_598.xyz, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625));
    float _192 = _160 + _170;
    float _195 = -(_192 - (_176 + _180));
    float _198 = (_160 + _176) - (_170 + _180);
    vec2 dir = clamp(vec2(_195, _198) * (1.0 / (min(abs(_195), abs(_198)) + max(((_192 + _176) + _180) * 0.03125, 0.0078125))), vec2(-8.0), vec2(8.0)) * px;
    vec2 _220 = garnet_varying0 + (dir * (-0.1666666567325592041015625));
    vec2 _701;
    if (draw.sources.x != 0.0)
    {
        _701 = vec2(_220.x, 1.0 - _220.y);
    }
    else
    {
        _701 = _220;
    }
    vec4 _717 = texture(garnet_sampler0, _701);
    vec2 _224 = garnet_varying0 + (dir * 0.166666686534881591796875);
    vec2 _719;
    if (draw.sources.x != 0.0)
    {
        _719 = vec2(_224.x, 1.0 - _224.y);
    }
    else
    {
        _719 = _224;
    }
    vec4 _735 = texture(garnet_sampler0, _719);
    vec4 a = (_717 + _735) * 0.5;
    vec2 _230 = dir * 0.5;
    vec2 _231 = garnet_varying0 - _230;
    vec2 _737;
    if (draw.sources.x != 0.0)
    {
        _737 = vec2(_231.x, 1.0 - _231.y);
    }
    else
    {
        _737 = _231;
    }
    vec4 _753 = texture(garnet_sampler0, _737);
    vec2 _233 = garnet_varying0 + _230;
    vec2 _755;
    if (draw.sources.x != 0.0)
    {
        _755 = vec2(_233.x, 1.0 - _233.y);
    }
    else
    {
        _755 = _233;
    }
    vec4 _771 = texture(garnet_sampler0, _755);
    vec4 b = (a * 0.5) + ((_753 + _771) * 0.25);
    float _240 = dot(b.xyz, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625));
    bool _14;
    if (_240 < min(_182, min(min(_160, _170), min(_176, _180))))
    {
        _14 = true;
    }
    else
    {
        _14 = _240 > max(_182, max(max(_160, _170), max(_176, _180)));
    }
    vec4 _16;
    if (_14)
    {
        _16 = a;
    }
    else
    {
        _16 = b;
    }
    vec2 _1057 = garnet_varying1;
    vec4 _1058 = garnet_varying3;
    vec3 _1059 = garnet_varying4;
    vec4 _773 = _16;
    float _774;
    if (draw.flags.z != 0.0)
    {
        vec2 _923;
        if (draw.sources.y != 0.0)
        {
            _923 = vec2(_1057.x, 1.0 - _1057.y);
        }
        else
        {
            _923 = _1057;
        }
        vec4 _944 = texture(garnet_sampler1, _923);
        if (!(draw.flags.w != 0.0))
        {
            vec4 _949 = _944;
            vec3 _953 = _949.xyz * _949.w;
            vec4 _1071 = _949;
            _1071.x = _953.x;
            _1071.y = _953.y;
            _1071.z = _953.z;
            _944 = _1071;
        }
        bool _857;
        if (draw.flags.z == 2.0)
        {
            _857 = true;
        }
        else
        {
            _857 = draw.flags.z == 4.0;
        }
        float _858;
        if (_857)
        {
            _858 = dot(_944.xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
        }
        else
        {
            _858 = _944.w;
        }
        if (draw.flags.z == 5.0)
        {
            _857 = true;
        }
        else
        {
            _857 = draw.flags.z == 6.0;
        }
        if (_857)
        {
            vec3 _859;
            if (_944.w > 0.0)
            {
                _859 = clamp(_944.xyz / vec3(_944.w), vec3(0.0), vec3(1.0));
            }
            else
            {
                _859 = vec3(0.0);
            }
            float _971;
            if (_859.x <= 0.003130800090730190277099609375)
            {
                _971 = 12.9200000762939453125 * _859.x;
            }
            else
            {
                _971 = (1.05499994754791259765625 * pow(_859.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _983;
            if (_859.y <= 0.003130800090730190277099609375)
            {
                _983 = 12.9200000762939453125 * _859.y;
            }
            else
            {
                _983 = (1.05499994754791259765625 * pow(_859.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _995;
            if (_859.z <= 0.003130800090730190277099609375)
            {
                _995 = 12.9200000762939453125 * _859.z;
            }
            else
            {
                _995 = (1.05499994754791259765625 * pow(_859.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            _858 = dot(vec3(_971, _983, _995), vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _944.w;
        }
        if (draw.flags.z == 3.0)
        {
            _857 = true;
        }
        else
        {
            _857 = draw.flags.z == 4.0;
        }
        if (_857)
        {
            _857 = true;
        }
        else
        {
            _857 = draw.flags.z == 6.0;
        }
        if (_857)
        {
            _858 = 1.0 - _858;
        }
        _774 = _858;
    }
    else
    {
        _774 = 1.0;
    }
    vec4 _789 = _773;
    vec3 _804 = (_789.xyz * _1058.xyz) + ((vec3(_789.w) - _789.xyz) * _1059);
    vec4 _1077 = _789;
    _1077.x = _804.x;
    _1077.y = _804.y;
    _1077.z = _804.z;
    vec4 _813 = _1077 * _1058.w;
    _773 = _813;
    vec4 _775 = (_813 * _774) * vec4(draw.tint.xyz * draw.tint.w, draw.tint.w);
    bool _776;
    if (draw.sources.w != 0.0)
    {
        _776 = _775.w > 0.0;
    }
    else
    {
        _776 = false;
    }
    if (_776)
    {
        vec3 _844 = clamp(_775.xyz / vec3(_775.w), vec3(0.0), vec3(1.0));
        float _1009 = _844.x;
        float _1016;
        if (_1009 <= 0.003130800090730190277099609375)
        {
            _1016 = 12.9200000762939453125 * _1009;
        }
        else
        {
            _1016 = (1.05499994754791259765625 * pow(_1009, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _1011 = _844.y;
        float _1028;
        if (_1011 <= 0.003130800090730190277099609375)
        {
            _1028 = 12.9200000762939453125 * _1011;
        }
        else
        {
            _1028 = (1.05499994754791259765625 * pow(_1011, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _1013 = _844.z;
        float _1040;
        if (_1013 <= 0.003130800090730190277099609375)
        {
            _1040 = 12.9200000762939453125 * _1013;
        }
        else
        {
            _1040 = (1.05499994754791259765625 * pow(_1013, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        vec4 _846 = _775;
        vec3 _848 = vec3(_1016, _1028, _1040) * _846.w;
        vec4 _1083 = _846;
        _1083.x = _848.x;
        _1083.y = _848.y;
        _1083.z = _848.z;
        _775 = _1083;
    }
    entryPointParam_antialiasFragment = _775;
}

