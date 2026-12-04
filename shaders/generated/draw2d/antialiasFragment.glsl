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
layout(location = 0) out vec4 entryPointParam_antialiasFragment;

void main()
{
    vec2 _577;
    if (draw.sources.x != 0.0)
    {
        _577 = vec2(garnet_varying0.x, 1.0 - garnet_varying0.y);
    }
    else
    {
        _577 = garnet_varying0;
    }
    vec4 _601 = texture(garnet_sampler0, _577);
    if (!(draw.flags.y != 0.0))
    {
        vec4 _606 = _601;
        vec3 _610 = _606.xyz * _606.w;
        vec4 _1068 = _606;
        _1068.x = _610.x;
        _1068.y = _610.y;
        _1068.z = _610.z;
        _601 = _1068;
    }
    vec2 _154 = vec2(uvec2(uvec2(textureSize(garnet_sampler0, 0))));
    vec2 px = vec2(1.0) / _154;
    vec2 _160 = garnet_varying0 + (vec2(-1.0) / _154);
    vec2 _632;
    if (draw.sources.x != 0.0)
    {
        _632 = vec2(_160.x, 1.0 - _160.y);
    }
    else
    {
        _632 = _160;
    }
    vec4 _648 = texture(garnet_sampler0, _632);
    float _163 = dot(_648.xyz, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625));
    vec2 _170 = garnet_varying0 + (vec2(1.0, -1.0) / _154);
    vec2 _650;
    if (draw.sources.x != 0.0)
    {
        _650 = vec2(_170.x, 1.0 - _170.y);
    }
    else
    {
        _650 = _170;
    }
    vec4 _666 = texture(garnet_sampler0, _650);
    float _173 = dot(_666.xyz, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625));
    vec2 _176 = garnet_varying0 + (vec2(-1.0, 1.0) / _154);
    vec2 _668;
    if (draw.sources.x != 0.0)
    {
        _668 = vec2(_176.x, 1.0 - _176.y);
    }
    else
    {
        _668 = _176;
    }
    vec4 _684 = texture(garnet_sampler0, _668);
    float _179 = dot(_684.xyz, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625));
    vec2 _180 = garnet_varying0 + px;
    vec2 _686;
    if (draw.sources.x != 0.0)
    {
        _686 = vec2(_180.x, 1.0 - _180.y);
    }
    else
    {
        _686 = _180;
    }
    vec4 _702 = texture(garnet_sampler0, _686);
    float _183 = dot(_702.xyz, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625));
    float _185 = dot(_601.xyz, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625));
    float _195 = _163 + _173;
    float _198 = -(_195 - (_179 + _183));
    float _201 = (_163 + _179) - (_173 + _183);
    vec2 dir = clamp(vec2(_198, _201) * (1.0 / (min(abs(_198), abs(_201)) + max(((_195 + _179) + _183) * 0.03125, 0.0078125))), vec2(-8.0), vec2(8.0)) * px;
    vec2 _223 = garnet_varying0 + (dir * (-0.1666666567325592041015625));
    vec2 _704;
    if (draw.sources.x != 0.0)
    {
        _704 = vec2(_223.x, 1.0 - _223.y);
    }
    else
    {
        _704 = _223;
    }
    vec4 _720 = texture(garnet_sampler0, _704);
    vec2 _227 = garnet_varying0 + (dir * 0.166666686534881591796875);
    vec2 _722;
    if (draw.sources.x != 0.0)
    {
        _722 = vec2(_227.x, 1.0 - _227.y);
    }
    else
    {
        _722 = _227;
    }
    vec4 _738 = texture(garnet_sampler0, _722);
    vec4 a = (_720 + _738) * 0.5;
    vec2 _233 = dir * 0.5;
    vec2 _234 = garnet_varying0 - _233;
    vec2 _740;
    if (draw.sources.x != 0.0)
    {
        _740 = vec2(_234.x, 1.0 - _234.y);
    }
    else
    {
        _740 = _234;
    }
    vec4 _756 = texture(garnet_sampler0, _740);
    vec2 _236 = garnet_varying0 + _233;
    vec2 _758;
    if (draw.sources.x != 0.0)
    {
        _758 = vec2(_236.x, 1.0 - _236.y);
    }
    else
    {
        _758 = _236;
    }
    vec4 _774 = texture(garnet_sampler0, _758);
    vec4 b = (a * 0.5) + ((_756 + _774) * 0.25);
    float _243 = dot(b.xyz, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625));
    bool _14;
    if (_243 < min(_185, min(min(_163, _173), min(_179, _183))))
    {
        _14 = true;
    }
    else
    {
        _14 = _243 > max(_185, max(max(_163, _173), max(_179, _183)));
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
    vec2 _1060 = garnet_varying1;
    vec4 _1061 = garnet_varying3;
    vec3 _1062 = garnet_varying4;
    vec4 _776 = _16;
    float _777;
    if (draw.flags.z != 0.0)
    {
        vec2 _926;
        if (draw.sources.y != 0.0)
        {
            _926 = vec2(_1060.x, 1.0 - _1060.y);
        }
        else
        {
            _926 = _1060;
        }
        vec4 _947 = texture(garnet_sampler1, _926);
        if (!(draw.flags.w != 0.0))
        {
            vec4 _952 = _947;
            vec3 _956 = _952.xyz * _952.w;
            vec4 _1074 = _952;
            _1074.x = _956.x;
            _1074.y = _956.y;
            _1074.z = _956.z;
            _947 = _1074;
        }
        bool _860;
        if (draw.flags.z == 2.0)
        {
            _860 = true;
        }
        else
        {
            _860 = draw.flags.z == 4.0;
        }
        float _861;
        if (_860)
        {
            _861 = dot(_947.xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
        }
        else
        {
            _861 = _947.w;
        }
        if (draw.flags.z == 5.0)
        {
            _860 = true;
        }
        else
        {
            _860 = draw.flags.z == 6.0;
        }
        if (_860)
        {
            vec3 _862;
            if (_947.w > 0.0)
            {
                _862 = clamp(_947.xyz / vec3(_947.w), vec3(0.0), vec3(1.0));
            }
            else
            {
                _862 = vec3(0.0);
            }
            float _974;
            if (_862.x <= 0.003130800090730190277099609375)
            {
                _974 = 12.9200000762939453125 * _862.x;
            }
            else
            {
                _974 = (1.05499994754791259765625 * pow(_862.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _986;
            if (_862.y <= 0.003130800090730190277099609375)
            {
                _986 = 12.9200000762939453125 * _862.y;
            }
            else
            {
                _986 = (1.05499994754791259765625 * pow(_862.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _998;
            if (_862.z <= 0.003130800090730190277099609375)
            {
                _998 = 12.9200000762939453125 * _862.z;
            }
            else
            {
                _998 = (1.05499994754791259765625 * pow(_862.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            _861 = dot(vec3(_974, _986, _998), vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _947.w;
        }
        if (draw.flags.z == 3.0)
        {
            _860 = true;
        }
        else
        {
            _860 = draw.flags.z == 4.0;
        }
        if (_860)
        {
            _860 = true;
        }
        else
        {
            _860 = draw.flags.z == 6.0;
        }
        if (_860)
        {
            _861 = 1.0 - _861;
        }
        _777 = _861;
    }
    else
    {
        _777 = 1.0;
    }
    vec4 _792 = _776;
    vec3 _807 = (_792.xyz * _1061.xyz) + ((vec3(_792.w) - _792.xyz) * _1062);
    vec4 _1080 = _792;
    _1080.x = _807.x;
    _1080.y = _807.y;
    _1080.z = _807.z;
    vec4 _816 = _1080 * _1061.w;
    _776 = _816;
    vec4 _778 = (_816 * _777) * vec4(draw.tint.xyz * draw.tint.w, draw.tint.w);
    bool _779;
    if (draw.sources.w != 0.0)
    {
        _779 = _778.w > 0.0;
    }
    else
    {
        _779 = false;
    }
    if (_779)
    {
        vec3 _847 = clamp(_778.xyz / vec3(_778.w), vec3(0.0), vec3(1.0));
        float _1012 = _847.x;
        float _1019;
        if (_1012 <= 0.003130800090730190277099609375)
        {
            _1019 = 12.9200000762939453125 * _1012;
        }
        else
        {
            _1019 = (1.05499994754791259765625 * pow(_1012, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _1014 = _847.y;
        float _1031;
        if (_1014 <= 0.003130800090730190277099609375)
        {
            _1031 = 12.9200000762939453125 * _1014;
        }
        else
        {
            _1031 = (1.05499994754791259765625 * pow(_1014, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _1016 = _847.z;
        float _1043;
        if (_1016 <= 0.003130800090730190277099609375)
        {
            _1043 = 12.9200000762939453125 * _1016;
        }
        else
        {
            _1043 = (1.05499994754791259765625 * pow(_1016, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        vec4 _849 = _778;
        vec3 _851 = vec3(_1019, _1031, _1043) * _849.w;
        vec4 _1086 = _849;
        _1086.x = _851.x;
        _1086.y = _851.y;
        _1086.z = _851.z;
        _778 = _1086;
    }
    entryPointParam_antialiasFragment = _778;
}

