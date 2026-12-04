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

uniform sampler2D garnet_sampler0;
uniform sampler2D garnet_sampler1;

in vec2 garnet_varying0;
in vec2 garnet_varying1;
in vec4 garnet_varying3;
in vec3 garnet_varying4;
layout(location = 0) out vec4 entryPointParam_bloomThresholdFragment;

void main()
{
    vec2 _519;
    if (draw.sources.x != 0.0)
    {
        _519 = vec2(garnet_varying0.x, 1.0 - garnet_varying0.y);
    }
    else
    {
        _519 = garnet_varying0;
    }
    vec4 _543 = texture(garnet_sampler0, _519);
    if (!(draw.flags.y != 0.0))
    {
        vec4 _548 = _543;
        vec3 _552 = _548.xyz * _548.w;
        vec4 _858 = _548;
        _858.x = _552.x;
        _858.y = _552.y;
        _858.z = _552.z;
        _543 = _858;
    }
    vec3 straight;
    if (_543.w > 0.0)
    {
        straight = max(_543.xyz / vec3(_543.w), vec3(0.0));
    }
    else
    {
        straight = vec3(0.0);
    }
    float _153 = dot(straight, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
    float _174 = _153 - draw.g.data[29].y;
    float _178 = clamp(_174 + draw.g.data[29].z, 0.0, 2.0 * draw.g.data[29].z);
    float soft;
    if (draw.g.data[29].z > 0.0)
    {
        soft = (_178 * _178) / ((4.0 * draw.g.data[29].z) + 9.9999997473787516355514526367188e-06);
    }
    else
    {
        soft = 0.0;
    }
    float scale;
    if (_153 > 9.9999997473787516355514526367188e-06)
    {
        scale = max(soft, _174) / _153;
    }
    else
    {
        scale = 0.0;
    }
    vec2 _851 = garnet_varying1;
    vec4 _852 = garnet_varying3;
    vec3 _853 = garnet_varying4;
    vec4 _567 = vec4((straight * scale) * _543.w, _543.w);
    float _568;
    if (draw.flags.z != 0.0)
    {
        vec2 _717;
        if (draw.sources.y != 0.0)
        {
            _717 = vec2(_851.x, 1.0 - _851.y);
        }
        else
        {
            _717 = _851;
        }
        vec4 _738 = texture(garnet_sampler1, _717);
        if (!(draw.flags.w != 0.0))
        {
            vec4 _743 = _738;
            vec3 _747 = _743.xyz * _743.w;
            vec4 _864 = _743;
            _864.x = _747.x;
            _864.y = _747.y;
            _864.z = _747.z;
            _738 = _864;
        }
        bool _651;
        if (draw.flags.z == 2.0)
        {
            _651 = true;
        }
        else
        {
            _651 = draw.flags.z == 4.0;
        }
        float _652;
        if (_651)
        {
            _652 = dot(_738.xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
        }
        else
        {
            _652 = _738.w;
        }
        if (draw.flags.z == 5.0)
        {
            _651 = true;
        }
        else
        {
            _651 = draw.flags.z == 6.0;
        }
        if (_651)
        {
            vec3 _653;
            if (_738.w > 0.0)
            {
                _653 = clamp(_738.xyz / vec3(_738.w), vec3(0.0), vec3(1.0));
            }
            else
            {
                _653 = vec3(0.0);
            }
            float _765;
            if (_653.x <= 0.003130800090730190277099609375)
            {
                _765 = 12.9200000762939453125 * _653.x;
            }
            else
            {
                _765 = (1.05499994754791259765625 * pow(_653.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _777;
            if (_653.y <= 0.003130800090730190277099609375)
            {
                _777 = 12.9200000762939453125 * _653.y;
            }
            else
            {
                _777 = (1.05499994754791259765625 * pow(_653.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _789;
            if (_653.z <= 0.003130800090730190277099609375)
            {
                _789 = 12.9200000762939453125 * _653.z;
            }
            else
            {
                _789 = (1.05499994754791259765625 * pow(_653.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            _652 = dot(vec3(_765, _777, _789), vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _738.w;
        }
        if (draw.flags.z == 3.0)
        {
            _651 = true;
        }
        else
        {
            _651 = draw.flags.z == 4.0;
        }
        if (_651)
        {
            _651 = true;
        }
        else
        {
            _651 = draw.flags.z == 6.0;
        }
        if (_651)
        {
            _652 = 1.0 - _652;
        }
        _568 = _652;
    }
    else
    {
        _568 = 1.0;
    }
    vec4 _583 = _567;
    vec3 _598 = (_583.xyz * _852.xyz) + ((vec3(_583.w) - _583.xyz) * _853);
    vec4 _870 = _583;
    _870.x = _598.x;
    _870.y = _598.y;
    _870.z = _598.z;
    vec4 _607 = _870 * _852.w;
    _567 = _607;
    vec4 _569 = (_607 * _568) * vec4(draw.tint.xyz * draw.tint.w, draw.tint.w);
    bool _570;
    if (draw.sources.w != 0.0)
    {
        _570 = _569.w > 0.0;
    }
    else
    {
        _570 = false;
    }
    if (_570)
    {
        vec3 _638 = clamp(_569.xyz / vec3(_569.w), vec3(0.0), vec3(1.0));
        float _803 = _638.x;
        float _810;
        if (_803 <= 0.003130800090730190277099609375)
        {
            _810 = 12.9200000762939453125 * _803;
        }
        else
        {
            _810 = (1.05499994754791259765625 * pow(_803, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _805 = _638.y;
        float _822;
        if (_805 <= 0.003130800090730190277099609375)
        {
            _822 = 12.9200000762939453125 * _805;
        }
        else
        {
            _822 = (1.05499994754791259765625 * pow(_805, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _807 = _638.z;
        float _834;
        if (_807 <= 0.003130800090730190277099609375)
        {
            _834 = 12.9200000762939453125 * _807;
        }
        else
        {
            _834 = (1.05499994754791259765625 * pow(_807, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        vec4 _640 = _569;
        vec3 _642 = vec3(_810, _822, _834) * _640.w;
        vec4 _876 = _640;
        _876.x = _642.x;
        _876.y = _642.y;
        _876.z = _642.z;
        _569 = _876;
    }
    entryPointParam_bloomThresholdFragment = _569;
}

