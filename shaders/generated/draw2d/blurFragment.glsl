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
    float sigma;
    float horizontal;
    float spacing;
} blur;

uniform sampler2D garnet_sampler0;
uniform sampler2D garnet_sampler1;

in vec2 garnet_varying0;
in vec2 garnet_varying1;
in vec4 garnet_varying3;
in vec3 garnet_varying4;
layout(location = 0) out vec4 entryPointParam_blurFragment;

void main()
{
    vec2 _644;
    if (draw.sources.x != 0.0)
    {
        _644 = vec2(garnet_varying0.x, 1.0 - garnet_varying0.y);
    }
    else
    {
        _644 = garnet_varying0;
    }
    vec4 _668 = texture(garnet_sampler0, _644);
    if (!(draw.flags.y != 0.0))
    {
        vec4 _673 = _668;
        vec3 _677 = _673.xyz * _673.w;
        vec4 _1032 = _673;
        _1032.x = _677.x;
        _1032.y = _677.y;
        _1032.z = _677.z;
        _668 = _1032;
    }
    vec4 result;
    if (blur.sigma > 0.0)
    {
        int radius = int(ceil(3.0 * blur.sigma));
        vec2 _199 = vec2(uvec2(uvec2(textureSize(garnet_sampler0, 0))));
        bool horizontal = blur.horizontal == 1.0;
        float _step;
        if (blur.spacing > 0.0)
        {
            _step = blur.spacing;
        }
        else
        {
            if (horizontal)
            {
                _step = 1.0 / _199.x;
            }
            else
            {
                _step = 1.0 / _199.y;
            }
        }
        vec2 _17;
        if (horizontal)
        {
            _17 = vec2(_step, 0.0);
        }
        else
        {
            _17 = vec2(0.0, _step);
        }
        int i = -radius;
        float total = 0.0;
        result = vec4(0.0);
        bool _24;
        bool _25;
        bool _26;
        vec2 _699;
        for (;;)
        {
            float total_1;
            bool _40_ladder_break = false;
            do
            {
                if (!(i <= radius))
                {
                    _40_ladder_break = true;
                    break;
                }
                float _238 = float(i);
                float _244 = exp(((-0.5) * (_238 / blur.sigma)) * (_238 / blur.sigma));
                vec2 at = garnet_varying0 + (_17 * _238);
                total_1 = total + _244;
                float _250 = at.x;
                if (_250 < 0.0)
                {
                    _24 = true;
                }
                else
                {
                    _24 = at.y < 0.0;
                }
                if (_24)
                {
                    _25 = true;
                }
                else
                {
                    _25 = _250 > 1.0;
                }
                if (_25)
                {
                    _26 = true;
                }
                else
                {
                    _26 = at.y > 1.0;
                }
                if (_26)
                {
                    break;
                }
                if (draw.sources.x != 0.0)
                {
                    _699 = vec2(at.x, 1.0 - at.y);
                }
                else
                {
                    _699 = at;
                }
                vec4 _723 = textureLod(garnet_sampler0, _699, 0.0);
                if (!(draw.flags.y != 0.0))
                {
                    vec4 _728 = _723;
                    vec3 _732 = _728.xyz * _728.w;
                    vec4 _1038 = _728;
                    _1038.x = _732.x;
                    _1038.y = _732.y;
                    _1038.z = _732.z;
                    _723 = _1038;
                }
                result += (_723 * _244);
                break;
            } while(false);
            if (_40_ladder_break)
            {
                break;
            }
            i++;
            total = total_1;
            continue;
        }
        result /= vec4(total);
    }
    else
    {
        result = _668;
    }
    vec2 _1025 = garnet_varying1;
    vec4 _1026 = garnet_varying3;
    vec3 _1027 = garnet_varying4;
    vec4 _741 = result;
    float _742;
    if (draw.flags.z != 0.0)
    {
        vec2 _891;
        if (draw.sources.y != 0.0)
        {
            _891 = vec2(_1025.x, 1.0 - _1025.y);
        }
        else
        {
            _891 = _1025;
        }
        vec4 _912 = texture(garnet_sampler1, _891);
        if (!(draw.flags.w != 0.0))
        {
            vec4 _917 = _912;
            vec3 _921 = _917.xyz * _917.w;
            vec4 _1044 = _917;
            _1044.x = _921.x;
            _1044.y = _921.y;
            _1044.z = _921.z;
            _912 = _1044;
        }
        bool _825;
        if (draw.flags.z == 2.0)
        {
            _825 = true;
        }
        else
        {
            _825 = draw.flags.z == 4.0;
        }
        float _826;
        if (_825)
        {
            _826 = dot(_912.xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
        }
        else
        {
            _826 = _912.w;
        }
        if (draw.flags.z == 5.0)
        {
            _825 = true;
        }
        else
        {
            _825 = draw.flags.z == 6.0;
        }
        if (_825)
        {
            vec3 _827;
            if (_912.w > 0.0)
            {
                _827 = clamp(_912.xyz / vec3(_912.w), vec3(0.0), vec3(1.0));
            }
            else
            {
                _827 = vec3(0.0);
            }
            float _939;
            if (_827.x <= 0.003130800090730190277099609375)
            {
                _939 = 12.9200000762939453125 * _827.x;
            }
            else
            {
                _939 = (1.05499994754791259765625 * pow(_827.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _951;
            if (_827.y <= 0.003130800090730190277099609375)
            {
                _951 = 12.9200000762939453125 * _827.y;
            }
            else
            {
                _951 = (1.05499994754791259765625 * pow(_827.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _963;
            if (_827.z <= 0.003130800090730190277099609375)
            {
                _963 = 12.9200000762939453125 * _827.z;
            }
            else
            {
                _963 = (1.05499994754791259765625 * pow(_827.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            _826 = dot(vec3(_939, _951, _963), vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _912.w;
        }
        if (draw.flags.z == 3.0)
        {
            _825 = true;
        }
        else
        {
            _825 = draw.flags.z == 4.0;
        }
        if (_825)
        {
            _825 = true;
        }
        else
        {
            _825 = draw.flags.z == 6.0;
        }
        if (_825)
        {
            _826 = 1.0 - _826;
        }
        _742 = _826;
    }
    else
    {
        _742 = 1.0;
    }
    vec4 _757 = _741;
    vec3 _772 = (_757.xyz * _1026.xyz) + ((vec3(_757.w) - _757.xyz) * _1027);
    vec4 _1050 = _757;
    _1050.x = _772.x;
    _1050.y = _772.y;
    _1050.z = _772.z;
    vec4 _781 = _1050 * _1026.w;
    _741 = _781;
    vec4 _743 = (_781 * _742) * vec4(draw.tint.xyz * draw.tint.w, draw.tint.w);
    bool _744;
    if (draw.sources.w != 0.0)
    {
        _744 = _743.w > 0.0;
    }
    else
    {
        _744 = false;
    }
    if (_744)
    {
        vec3 _812 = clamp(_743.xyz / vec3(_743.w), vec3(0.0), vec3(1.0));
        float _977 = _812.x;
        float _984;
        if (_977 <= 0.003130800090730190277099609375)
        {
            _984 = 12.9200000762939453125 * _977;
        }
        else
        {
            _984 = (1.05499994754791259765625 * pow(_977, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _979 = _812.y;
        float _996;
        if (_979 <= 0.003130800090730190277099609375)
        {
            _996 = 12.9200000762939453125 * _979;
        }
        else
        {
            _996 = (1.05499994754791259765625 * pow(_979, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _981 = _812.z;
        float _1008;
        if (_981 <= 0.003130800090730190277099609375)
        {
            _1008 = 12.9200000762939453125 * _981;
        }
        else
        {
            _1008 = (1.05499994754791259765625 * pow(_981, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        vec4 _814 = _743;
        vec3 _816 = vec3(_984, _996, _1008) * _814.w;
        vec4 _1056 = _814;
        _1056.x = _816.x;
        _1056.y = _816.y;
        _1056.z = _816.z;
        _743 = _1056;
    }
    entryPointParam_blurFragment = _743;
}

