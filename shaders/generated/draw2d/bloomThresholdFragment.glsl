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
    vec2 _511;
    if (draw.sources.x != 0.0)
    {
        _511 = vec2(garnet_varying0.x, 1.0 - garnet_varying0.y);
    }
    else
    {
        _511 = garnet_varying0;
    }
    vec4 _535 = texture(garnet_sampler0, _511);
    if (!(draw.flags.y != 0.0))
    {
        vec4 _540 = _535;
        vec3 _544 = _540.xyz * _540.w;
        vec4 _844 = _540;
        _844.x = _544.x;
        _844.y = _544.y;
        _844.z = _544.z;
        _535 = _844;
    }
    vec3 straight;
    if (_535.w > 0.0)
    {
        straight = max(_535.xyz / vec3(_535.w), vec3(0.0));
    }
    else
    {
        straight = vec3(0.0);
    }
    float _153 = dot(straight, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
    float _166 = _153 - bloomThreshold.threshold;
    float _170 = clamp(_166 + bloomThreshold.knee, 0.0, 2.0 * bloomThreshold.knee);
    float soft;
    if (bloomThreshold.knee > 0.0)
    {
        soft = (_170 * _170) / ((4.0 * bloomThreshold.knee) + 9.9999997473787516355514526367188e-06);
    }
    else
    {
        soft = 0.0;
    }
    float scale;
    if (_153 > 9.9999997473787516355514526367188e-06)
    {
        scale = max(soft, _166) / _153;
    }
    else
    {
        scale = 0.0;
    }
    vec2 _837 = garnet_varying1;
    vec4 _838 = garnet_varying3;
    vec3 _839 = garnet_varying4;
    vec4 _553 = vec4((straight * scale) * _535.w, _535.w);
    float _554;
    if (draw.flags.z != 0.0)
    {
        vec2 _703;
        if (draw.sources.y != 0.0)
        {
            _703 = vec2(_837.x, 1.0 - _837.y);
        }
        else
        {
            _703 = _837;
        }
        vec4 _724 = texture(garnet_sampler1, _703);
        if (!(draw.flags.w != 0.0))
        {
            vec4 _729 = _724;
            vec3 _733 = _729.xyz * _729.w;
            vec4 _850 = _729;
            _850.x = _733.x;
            _850.y = _733.y;
            _850.z = _733.z;
            _724 = _850;
        }
        bool _637;
        if (draw.flags.z == 2.0)
        {
            _637 = true;
        }
        else
        {
            _637 = draw.flags.z == 4.0;
        }
        float _638;
        if (_637)
        {
            _638 = dot(_724.xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
        }
        else
        {
            _638 = _724.w;
        }
        if (draw.flags.z == 5.0)
        {
            _637 = true;
        }
        else
        {
            _637 = draw.flags.z == 6.0;
        }
        if (_637)
        {
            vec3 _639;
            if (_724.w > 0.0)
            {
                _639 = clamp(_724.xyz / vec3(_724.w), vec3(0.0), vec3(1.0));
            }
            else
            {
                _639 = vec3(0.0);
            }
            float _751;
            if (_639.x <= 0.003130800090730190277099609375)
            {
                _751 = 12.9200000762939453125 * _639.x;
            }
            else
            {
                _751 = (1.05499994754791259765625 * pow(_639.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _763;
            if (_639.y <= 0.003130800090730190277099609375)
            {
                _763 = 12.9200000762939453125 * _639.y;
            }
            else
            {
                _763 = (1.05499994754791259765625 * pow(_639.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _775;
            if (_639.z <= 0.003130800090730190277099609375)
            {
                _775 = 12.9200000762939453125 * _639.z;
            }
            else
            {
                _775 = (1.05499994754791259765625 * pow(_639.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            _638 = dot(vec3(_751, _763, _775), vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _724.w;
        }
        if (draw.flags.z == 3.0)
        {
            _637 = true;
        }
        else
        {
            _637 = draw.flags.z == 4.0;
        }
        if (_637)
        {
            _637 = true;
        }
        else
        {
            _637 = draw.flags.z == 6.0;
        }
        if (_637)
        {
            _638 = 1.0 - _638;
        }
        _554 = _638;
    }
    else
    {
        _554 = 1.0;
    }
    vec4 _569 = _553;
    vec3 _584 = (_569.xyz * _838.xyz) + ((vec3(_569.w) - _569.xyz) * _839);
    vec4 _856 = _569;
    _856.x = _584.x;
    _856.y = _584.y;
    _856.z = _584.z;
    vec4 _593 = _856 * _838.w;
    _553 = _593;
    vec4 _555 = (_593 * _554) * vec4(draw.tint.xyz * draw.tint.w, draw.tint.w);
    bool _556;
    if (draw.sources.w != 0.0)
    {
        _556 = _555.w > 0.0;
    }
    else
    {
        _556 = false;
    }
    if (_556)
    {
        vec3 _624 = clamp(_555.xyz / vec3(_555.w), vec3(0.0), vec3(1.0));
        float _789 = _624.x;
        float _796;
        if (_789 <= 0.003130800090730190277099609375)
        {
            _796 = 12.9200000762939453125 * _789;
        }
        else
        {
            _796 = (1.05499994754791259765625 * pow(_789, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _791 = _624.y;
        float _808;
        if (_791 <= 0.003130800090730190277099609375)
        {
            _808 = 12.9200000762939453125 * _791;
        }
        else
        {
            _808 = (1.05499994754791259765625 * pow(_791, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _793 = _624.z;
        float _820;
        if (_793 <= 0.003130800090730190277099609375)
        {
            _820 = 12.9200000762939453125 * _793;
        }
        else
        {
            _820 = (1.05499994754791259765625 * pow(_793, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        vec4 _626 = _555;
        vec3 _628 = vec3(_796, _808, _820) * _626.w;
        vec4 _862 = _626;
        _862.x = _628.x;
        _862.y = _628.y;
        _862.z = _628.z;
        _555 = _862;
    }
    entryPointParam_bloomThresholdFragment = _555;
}

