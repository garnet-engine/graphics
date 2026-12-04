#version 330

struct _Array_std140_vector_float_4_5
{
    vec4 data[5];
};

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
    _Array_std140_vector_float_4_5 coefficients;
} colorMatrix;

uniform sampler2D garnet_sampler0;
uniform sampler2D garnet_sampler1;

in vec2 garnet_varying0;
in vec2 garnet_varying1;
in vec4 garnet_varying3;
in vec3 garnet_varying4;
layout(location = 0) out vec4 entryPointParam_colorMatrixFragment;

void main()
{
    vec2 _558;
    if (draw.sources.x != 0.0)
    {
        _558 = vec2(garnet_varying0.x, 1.0 - garnet_varying0.y);
    }
    else
    {
        _558 = garnet_varying0;
    }
    vec4 _582 = texture(garnet_sampler0, _558);
    if (!(draw.flags.y != 0.0))
    {
        vec4 _587 = _582;
        vec3 _591 = _587.xyz * _587.w;
        vec4 _891 = _587;
        _891.x = _591.x;
        _891.y = _591.y;
        _891.z = _591.z;
        _582 = _891;
    }
    vec3 _13;
    if (_582.w > 0.0)
    {
        _13 = _582.xyz / vec3(_582.w);
    }
    else
    {
        _13 = vec3(0.0);
    }
    vec4 _15 = vec4(_13, _582.w);
    vec4 result = vec4(0.0);
    int row = 0;
    float _22;
    for (;;)
    {
        if (!(row < 4))
        {
            break;
        }
        int column = 0;
        for (;;)
        {
            if (!(column < 5))
            {
                break;
            }
            int index = (row * 5) + column;
            if (column == 4)
            {
                _22 = 1.0;
            }
            else
            {
                _22 = _15[column];
            }
            result[row] += (colorMatrix.coefficients.data[index / 4][index - 4 * (index / 4)] * _22);
            column++;
            continue;
        }
        row++;
        continue;
    }
    vec4 _231 = result;
    vec4 _232 = clamp(_231, vec4(0.0), vec4(1.0));
    result = _232;
    float _237 = _232.w;
    vec2 _884 = garnet_varying1;
    vec4 _885 = garnet_varying3;
    vec3 _886 = garnet_varying4;
    vec4 _600 = vec4(_232.xyz * _237, _237);
    float _601;
    if (draw.flags.z != 0.0)
    {
        vec2 _750;
        if (draw.sources.y != 0.0)
        {
            _750 = vec2(_884.x, 1.0 - _884.y);
        }
        else
        {
            _750 = _884;
        }
        vec4 _771 = texture(garnet_sampler1, _750);
        if (!(draw.flags.w != 0.0))
        {
            vec4 _776 = _771;
            vec3 _780 = _776.xyz * _776.w;
            vec4 _897 = _776;
            _897.x = _780.x;
            _897.y = _780.y;
            _897.z = _780.z;
            _771 = _897;
        }
        bool _684;
        if (draw.flags.z == 2.0)
        {
            _684 = true;
        }
        else
        {
            _684 = draw.flags.z == 4.0;
        }
        float _685;
        if (_684)
        {
            _685 = dot(_771.xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
        }
        else
        {
            _685 = _771.w;
        }
        if (draw.flags.z == 5.0)
        {
            _684 = true;
        }
        else
        {
            _684 = draw.flags.z == 6.0;
        }
        if (_684)
        {
            vec3 _686;
            if (_771.w > 0.0)
            {
                _686 = clamp(_771.xyz / vec3(_771.w), vec3(0.0), vec3(1.0));
            }
            else
            {
                _686 = vec3(0.0);
            }
            float _798;
            if (_686.x <= 0.003130800090730190277099609375)
            {
                _798 = 12.9200000762939453125 * _686.x;
            }
            else
            {
                _798 = (1.05499994754791259765625 * pow(_686.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _810;
            if (_686.y <= 0.003130800090730190277099609375)
            {
                _810 = 12.9200000762939453125 * _686.y;
            }
            else
            {
                _810 = (1.05499994754791259765625 * pow(_686.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _822;
            if (_686.z <= 0.003130800090730190277099609375)
            {
                _822 = 12.9200000762939453125 * _686.z;
            }
            else
            {
                _822 = (1.05499994754791259765625 * pow(_686.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            _685 = dot(vec3(_798, _810, _822), vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _771.w;
        }
        if (draw.flags.z == 3.0)
        {
            _684 = true;
        }
        else
        {
            _684 = draw.flags.z == 4.0;
        }
        if (_684)
        {
            _684 = true;
        }
        else
        {
            _684 = draw.flags.z == 6.0;
        }
        if (_684)
        {
            _685 = 1.0 - _685;
        }
        _601 = _685;
    }
    else
    {
        _601 = 1.0;
    }
    vec4 _616 = _600;
    vec3 _631 = (_616.xyz * _885.xyz) + ((vec3(_616.w) - _616.xyz) * _886);
    vec4 _903 = _616;
    _903.x = _631.x;
    _903.y = _631.y;
    _903.z = _631.z;
    vec4 _640 = _903 * _885.w;
    _600 = _640;
    vec4 _602 = (_640 * _601) * vec4(draw.tint.xyz * draw.tint.w, draw.tint.w);
    bool _603;
    if (draw.sources.w != 0.0)
    {
        _603 = _602.w > 0.0;
    }
    else
    {
        _603 = false;
    }
    if (_603)
    {
        vec3 _671 = clamp(_602.xyz / vec3(_602.w), vec3(0.0), vec3(1.0));
        float _836 = _671.x;
        float _843;
        if (_836 <= 0.003130800090730190277099609375)
        {
            _843 = 12.9200000762939453125 * _836;
        }
        else
        {
            _843 = (1.05499994754791259765625 * pow(_836, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _838 = _671.y;
        float _855;
        if (_838 <= 0.003130800090730190277099609375)
        {
            _855 = 12.9200000762939453125 * _838;
        }
        else
        {
            _855 = (1.05499994754791259765625 * pow(_838, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _840 = _671.z;
        float _867;
        if (_840 <= 0.003130800090730190277099609375)
        {
            _867 = 12.9200000762939453125 * _840;
        }
        else
        {
            _867 = (1.05499994754791259765625 * pow(_840, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        vec4 _673 = _602;
        vec3 _675 = vec3(_843, _855, _867) * _673.w;
        vec4 _909 = _673;
        _909.x = _675.x;
        _909.y = _675.y;
        _909.z = _675.z;
        _602 = _909;
    }
    entryPointParam_colorMatrixFragment = _602;
}

