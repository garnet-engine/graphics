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
layout(location = 0) out vec4 entryPointParam_bloomCompositeFragment;

void main()
{
    vec2 _480;
    if (draw.sources.x != 0.0)
    {
        _480 = vec2(garnet_varying0.x, 1.0 - garnet_varying0.y);
    }
    else
    {
        _480 = garnet_varying0;
    }
    vec4 _504 = texture(garnet_sampler0, _480);
    if (!(draw.flags.y != 0.0))
    {
        vec4 _509 = _504;
        vec3 _513 = _509.xyz * _509.w;
        vec4 _864 = _509;
        _864.x = _513.x;
        _864.y = _513.y;
        _864.z = _513.z;
        _504 = _864;
    }
    vec2 _528;
    if (draw.sources.y != 0.0)
    {
        _528 = vec2(garnet_varying0.x, 1.0 - garnet_varying0.y);
    }
    else
    {
        _528 = garnet_varying0;
    }
    vec4 _549 = texture(garnet_sampler1, _528);
    if (!(draw.flags.w != 0.0))
    {
        vec4 _554 = _549;
        vec3 _558 = _554.xyz * _554.w;
        vec4 _870 = _554;
        _870.x = _558.x;
        _870.y = _558.y;
        _870.z = _558.z;
        _549 = _870;
    }
    vec3 added = max(_549.xyz, vec3(0.0)) * draw.g.data[29].y;
    vec2 _857 = garnet_varying1;
    vec4 _858 = garnet_varying3;
    vec3 _859 = garnet_varying4;
    vec4 _573 = vec4(_504.xyz + added, max(_504.w, clamp(max(added.x, max(added.y, added.z)), 0.0, 1.0)));
    float _574;
    if (draw.flags.z != 0.0)
    {
        vec2 _723;
        if (draw.sources.y != 0.0)
        {
            _723 = vec2(_857.x, 1.0 - _857.y);
        }
        else
        {
            _723 = _857;
        }
        vec4 _744 = texture(garnet_sampler1, _723);
        if (!(draw.flags.w != 0.0))
        {
            vec4 _749 = _744;
            vec3 _753 = _749.xyz * _749.w;
            vec4 _876 = _749;
            _876.x = _753.x;
            _876.y = _753.y;
            _876.z = _753.z;
            _744 = _876;
        }
        bool _657;
        if (draw.flags.z == 2.0)
        {
            _657 = true;
        }
        else
        {
            _657 = draw.flags.z == 4.0;
        }
        float _658;
        if (_657)
        {
            _658 = dot(_744.xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
        }
        else
        {
            _658 = _744.w;
        }
        if (draw.flags.z == 5.0)
        {
            _657 = true;
        }
        else
        {
            _657 = draw.flags.z == 6.0;
        }
        if (_657)
        {
            vec3 _659;
            if (_744.w > 0.0)
            {
                _659 = clamp(_744.xyz / vec3(_744.w), vec3(0.0), vec3(1.0));
            }
            else
            {
                _659 = vec3(0.0);
            }
            float _771;
            if (_659.x <= 0.003130800090730190277099609375)
            {
                _771 = 12.9200000762939453125 * _659.x;
            }
            else
            {
                _771 = (1.05499994754791259765625 * pow(_659.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _783;
            if (_659.y <= 0.003130800090730190277099609375)
            {
                _783 = 12.9200000762939453125 * _659.y;
            }
            else
            {
                _783 = (1.05499994754791259765625 * pow(_659.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _795;
            if (_659.z <= 0.003130800090730190277099609375)
            {
                _795 = 12.9200000762939453125 * _659.z;
            }
            else
            {
                _795 = (1.05499994754791259765625 * pow(_659.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            _658 = dot(vec3(_771, _783, _795), vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _744.w;
        }
        if (draw.flags.z == 3.0)
        {
            _657 = true;
        }
        else
        {
            _657 = draw.flags.z == 4.0;
        }
        if (_657)
        {
            _657 = true;
        }
        else
        {
            _657 = draw.flags.z == 6.0;
        }
        if (_657)
        {
            _658 = 1.0 - _658;
        }
        _574 = _658;
    }
    else
    {
        _574 = 1.0;
    }
    vec4 _589 = _573;
    vec3 _604 = (_589.xyz * _858.xyz) + ((vec3(_589.w) - _589.xyz) * _859);
    vec4 _882 = _589;
    _882.x = _604.x;
    _882.y = _604.y;
    _882.z = _604.z;
    vec4 _613 = _882 * _858.w;
    _573 = _613;
    vec4 _575 = (_613 * _574) * vec4(draw.tint.xyz * draw.tint.w, draw.tint.w);
    bool _576;
    if (draw.sources.w != 0.0)
    {
        _576 = _575.w > 0.0;
    }
    else
    {
        _576 = false;
    }
    if (_576)
    {
        vec3 _644 = clamp(_575.xyz / vec3(_575.w), vec3(0.0), vec3(1.0));
        float _809 = _644.x;
        float _816;
        if (_809 <= 0.003130800090730190277099609375)
        {
            _816 = 12.9200000762939453125 * _809;
        }
        else
        {
            _816 = (1.05499994754791259765625 * pow(_809, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _811 = _644.y;
        float _828;
        if (_811 <= 0.003130800090730190277099609375)
        {
            _828 = 12.9200000762939453125 * _811;
        }
        else
        {
            _828 = (1.05499994754791259765625 * pow(_811, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _813 = _644.z;
        float _840;
        if (_813 <= 0.003130800090730190277099609375)
        {
            _840 = 12.9200000762939453125 * _813;
        }
        else
        {
            _840 = (1.05499994754791259765625 * pow(_813, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        vec4 _646 = _575;
        vec3 _648 = vec3(_816, _828, _840) * _646.w;
        vec4 _888 = _646;
        _888.x = _648.x;
        _888.y = _648.y;
        _888.z = _648.z;
        _575 = _888;
    }
    entryPointParam_bloomCompositeFragment = _575;
}

