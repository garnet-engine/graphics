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
    vec2 _476;
    if (draw.sources.x != 0.0)
    {
        _476 = vec2(garnet_varying0.x, 1.0 - garnet_varying0.y);
    }
    else
    {
        _476 = garnet_varying0;
    }
    vec4 _500 = texture(garnet_sampler0, _476);
    if (!(draw.flags.y != 0.0))
    {
        vec4 _505 = _500;
        vec3 _509 = _505.xyz * _505.w;
        vec4 _873 = _505;
        _873.x = _509.x;
        _873.y = _509.y;
        _873.z = _509.z;
        _500 = _873;
    }
    vec2 _543;
    if (draw.sources.y != 0.0)
    {
        _543 = vec2(garnet_varying0.x, 1.0 - garnet_varying0.y);
    }
    else
    {
        _543 = garnet_varying0;
    }
    vec4 _564 = texture(garnet_sampler1, _543);
    if (!(draw.flags.w != 0.0))
    {
        vec4 _569 = _564;
        vec3 _573 = _569.xyz * _569.w;
        vec4 _879 = _569;
        _879.x = _573.x;
        _879.y = _573.y;
        _879.z = _573.z;
        _564 = _879;
    }
    vec3 _525 = max(_564.xyz, vec3(0.0)) * bloomComposite.intensity;
    vec2 _866 = garnet_varying1;
    vec4 _867 = garnet_varying3;
    vec3 _868 = garnet_varying4;
    vec4 _582 = vec4(_500.xyz + _525, max(_500.w, clamp(max(_525.x, max(_525.y, _525.z)), 0.0, 1.0)));
    float _583;
    if (draw.flags.z != 0.0)
    {
        vec2 _732;
        if (draw.sources.y != 0.0)
        {
            _732 = vec2(_866.x, 1.0 - _866.y);
        }
        else
        {
            _732 = _866;
        }
        vec4 _753 = texture(garnet_sampler1, _732);
        if (!(draw.flags.w != 0.0))
        {
            vec4 _758 = _753;
            vec3 _762 = _758.xyz * _758.w;
            vec4 _885 = _758;
            _885.x = _762.x;
            _885.y = _762.y;
            _885.z = _762.z;
            _753 = _885;
        }
        bool _666;
        if (draw.flags.z == 2.0)
        {
            _666 = true;
        }
        else
        {
            _666 = draw.flags.z == 4.0;
        }
        float _667;
        if (_666)
        {
            _667 = dot(_753.xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
        }
        else
        {
            _667 = _753.w;
        }
        if (draw.flags.z == 5.0)
        {
            _666 = true;
        }
        else
        {
            _666 = draw.flags.z == 6.0;
        }
        if (_666)
        {
            vec3 _668;
            if (_753.w > 0.0)
            {
                _668 = clamp(_753.xyz / vec3(_753.w), vec3(0.0), vec3(1.0));
            }
            else
            {
                _668 = vec3(0.0);
            }
            float _780;
            if (_668.x <= 0.003130800090730190277099609375)
            {
                _780 = 12.9200000762939453125 * _668.x;
            }
            else
            {
                _780 = (1.05499994754791259765625 * pow(_668.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _792;
            if (_668.y <= 0.003130800090730190277099609375)
            {
                _792 = 12.9200000762939453125 * _668.y;
            }
            else
            {
                _792 = (1.05499994754791259765625 * pow(_668.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _804;
            if (_668.z <= 0.003130800090730190277099609375)
            {
                _804 = 12.9200000762939453125 * _668.z;
            }
            else
            {
                _804 = (1.05499994754791259765625 * pow(_668.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            _667 = dot(vec3(_780, _792, _804), vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _753.w;
        }
        if (draw.flags.z == 3.0)
        {
            _666 = true;
        }
        else
        {
            _666 = draw.flags.z == 4.0;
        }
        if (_666)
        {
            _666 = true;
        }
        else
        {
            _666 = draw.flags.z == 6.0;
        }
        if (_666)
        {
            _667 = 1.0 - _667;
        }
        _583 = _667;
    }
    else
    {
        _583 = 1.0;
    }
    vec4 _598 = _582;
    vec3 _613 = (_598.xyz * _867.xyz) + ((vec3(_598.w) - _598.xyz) * _868);
    vec4 _891 = _598;
    _891.x = _613.x;
    _891.y = _613.y;
    _891.z = _613.z;
    vec4 _622 = _891 * _867.w;
    _582 = _622;
    vec4 _584 = (_622 * _583) * vec4(draw.tint.xyz * draw.tint.w, draw.tint.w);
    bool _585;
    if (draw.sources.w != 0.0)
    {
        _585 = _584.w > 0.0;
    }
    else
    {
        _585 = false;
    }
    if (_585)
    {
        vec3 _653 = clamp(_584.xyz / vec3(_584.w), vec3(0.0), vec3(1.0));
        float _818 = _653.x;
        float _825;
        if (_818 <= 0.003130800090730190277099609375)
        {
            _825 = 12.9200000762939453125 * _818;
        }
        else
        {
            _825 = (1.05499994754791259765625 * pow(_818, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _820 = _653.y;
        float _837;
        if (_820 <= 0.003130800090730190277099609375)
        {
            _837 = 12.9200000762939453125 * _820;
        }
        else
        {
            _837 = (1.05499994754791259765625 * pow(_820, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _822 = _653.z;
        float _849;
        if (_822 <= 0.003130800090730190277099609375)
        {
            _849 = 12.9200000762939453125 * _822;
        }
        else
        {
            _849 = (1.05499994754791259765625 * pow(_822, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        vec4 _655 = _584;
        vec3 _657 = vec3(_825, _837, _849) * _655.w;
        vec4 _897 = _655;
        _897.x = _657.x;
        _897.y = _657.y;
        _897.z = _657.z;
        _584 = _897;
    }
    entryPointParam_bloomCompositeFragment = _584;
}

