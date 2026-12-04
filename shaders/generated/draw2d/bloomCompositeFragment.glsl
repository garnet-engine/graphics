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
    vec2 _471;
    if (draw.sources.x != 0.0)
    {
        _471 = vec2(garnet_varying0.x, 1.0 - garnet_varying0.y);
    }
    else
    {
        _471 = garnet_varying0;
    }
    vec4 _495 = texture(garnet_sampler0, _471);
    if (!(draw.flags.y != 0.0))
    {
        vec4 _500 = _495;
        vec3 _504 = _500.xyz * _500.w;
        vec4 _849 = _500;
        _849.x = _504.x;
        _849.y = _504.y;
        _849.z = _504.z;
        _495 = _849;
    }
    vec2 _519;
    if (draw.sources.y != 0.0)
    {
        _519 = vec2(garnet_varying0.x, 1.0 - garnet_varying0.y);
    }
    else
    {
        _519 = garnet_varying0;
    }
    vec4 _540 = texture(garnet_sampler1, _519);
    if (!(draw.flags.w != 0.0))
    {
        vec4 _545 = _540;
        vec3 _549 = _545.xyz * _545.w;
        vec4 _855 = _545;
        _855.x = _549.x;
        _855.y = _549.y;
        _855.z = _549.z;
        _540 = _855;
    }
    vec3 added = max(_540.xyz, vec3(0.0)) * bloomComposite.intensity;
    vec2 _842 = garnet_varying1;
    vec4 _843 = garnet_varying3;
    vec3 _844 = garnet_varying4;
    vec4 _558 = vec4(_495.xyz + added, max(_495.w, clamp(max(added.x, max(added.y, added.z)), 0.0, 1.0)));
    float _559;
    if (draw.flags.z != 0.0)
    {
        vec2 _708;
        if (draw.sources.y != 0.0)
        {
            _708 = vec2(_842.x, 1.0 - _842.y);
        }
        else
        {
            _708 = _842;
        }
        vec4 _729 = texture(garnet_sampler1, _708);
        if (!(draw.flags.w != 0.0))
        {
            vec4 _734 = _729;
            vec3 _738 = _734.xyz * _734.w;
            vec4 _861 = _734;
            _861.x = _738.x;
            _861.y = _738.y;
            _861.z = _738.z;
            _729 = _861;
        }
        bool _642;
        if (draw.flags.z == 2.0)
        {
            _642 = true;
        }
        else
        {
            _642 = draw.flags.z == 4.0;
        }
        float _643;
        if (_642)
        {
            _643 = dot(_729.xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
        }
        else
        {
            _643 = _729.w;
        }
        if (draw.flags.z == 5.0)
        {
            _642 = true;
        }
        else
        {
            _642 = draw.flags.z == 6.0;
        }
        if (_642)
        {
            vec3 _644;
            if (_729.w > 0.0)
            {
                _644 = clamp(_729.xyz / vec3(_729.w), vec3(0.0), vec3(1.0));
            }
            else
            {
                _644 = vec3(0.0);
            }
            float _756;
            if (_644.x <= 0.003130800090730190277099609375)
            {
                _756 = 12.9200000762939453125 * _644.x;
            }
            else
            {
                _756 = (1.05499994754791259765625 * pow(_644.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _768;
            if (_644.y <= 0.003130800090730190277099609375)
            {
                _768 = 12.9200000762939453125 * _644.y;
            }
            else
            {
                _768 = (1.05499994754791259765625 * pow(_644.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _780;
            if (_644.z <= 0.003130800090730190277099609375)
            {
                _780 = 12.9200000762939453125 * _644.z;
            }
            else
            {
                _780 = (1.05499994754791259765625 * pow(_644.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            _643 = dot(vec3(_756, _768, _780), vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _729.w;
        }
        if (draw.flags.z == 3.0)
        {
            _642 = true;
        }
        else
        {
            _642 = draw.flags.z == 4.0;
        }
        if (_642)
        {
            _642 = true;
        }
        else
        {
            _642 = draw.flags.z == 6.0;
        }
        if (_642)
        {
            _643 = 1.0 - _643;
        }
        _559 = _643;
    }
    else
    {
        _559 = 1.0;
    }
    vec4 _574 = _558;
    vec3 _589 = (_574.xyz * _843.xyz) + ((vec3(_574.w) - _574.xyz) * _844);
    vec4 _867 = _574;
    _867.x = _589.x;
    _867.y = _589.y;
    _867.z = _589.z;
    vec4 _598 = _867 * _843.w;
    _558 = _598;
    vec4 _560 = (_598 * _559) * vec4(draw.tint.xyz * draw.tint.w, draw.tint.w);
    bool _561;
    if (draw.sources.w != 0.0)
    {
        _561 = _560.w > 0.0;
    }
    else
    {
        _561 = false;
    }
    if (_561)
    {
        vec3 _629 = clamp(_560.xyz / vec3(_560.w), vec3(0.0), vec3(1.0));
        float _794 = _629.x;
        float _801;
        if (_794 <= 0.003130800090730190277099609375)
        {
            _801 = 12.9200000762939453125 * _794;
        }
        else
        {
            _801 = (1.05499994754791259765625 * pow(_794, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _796 = _629.y;
        float _813;
        if (_796 <= 0.003130800090730190277099609375)
        {
            _813 = 12.9200000762939453125 * _796;
        }
        else
        {
            _813 = (1.05499994754791259765625 * pow(_796, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _798 = _629.z;
        float _825;
        if (_798 <= 0.003130800090730190277099609375)
        {
            _825 = 12.9200000762939453125 * _798;
        }
        else
        {
            _825 = (1.05499994754791259765625 * pow(_798, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        vec4 _631 = _560;
        vec3 _633 = vec3(_801, _813, _825) * _631.w;
        vec4 _873 = _631;
        _873.x = _633.x;
        _873.y = _633.y;
        _873.z = _633.z;
        _560 = _873;
    }
    entryPointParam_bloomCompositeFragment = _560;
}

