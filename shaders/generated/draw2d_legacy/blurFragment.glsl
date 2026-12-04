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
layout(location = 0) out vec4 entryPointParam_blurFragment;

void main()
{
    vec2 _607;
    if (draw.sources.x != 0.0)
    {
        _607 = vec2(garnet_varying0.x, 1.0 - garnet_varying0.y);
    }
    else
    {
        _607 = garnet_varying0;
    }
    vec4 _631 = texture(garnet_sampler0, _607);
    if (!(draw.flags.y != 0.0))
    {
        vec4 _636 = _631;
        vec3 _640 = _636.xyz * _636.w;
        vec4 _1001 = _636;
        _1001.x = _640.x;
        _1001.y = _640.y;
        _1001.z = _640.z;
        _631 = _1001;
    }
    vec4 result;
    if (draw.g.data[29].y > 0.0)
    {
        int radius = int(ceil(3.0 * draw.g.data[29].y));
        vec2 _203 = vec2(uvec2(uvec2(textureSize(garnet_sampler0, 0))));
        vec2 _15;
        if (draw.g.data[29].z == 1.0)
        {
            _15 = vec2(1.0 / _203.x, 0.0);
        }
        else
        {
            _15 = vec2(0.0, 1.0 / _203.y);
        }
        int i = -radius;
        float total = 0.0;
        result = vec4(0.0);
        bool _23;
        bool _24;
        bool _25;
        vec2 _668;
        for (;;)
        {
            float total_1;
            bool _33_ladder_break = false;
            do
            {
                if (!(i <= radius))
                {
                    _33_ladder_break = true;
                    break;
                }
                float _226 = float(i);
                float _232 = exp(((-0.5) * (_226 / draw.g.data[29].y)) * (_226 / draw.g.data[29].y));
                vec2 at = garnet_varying0 + (_15 * _226);
                total_1 = total + _232;
                float _238 = at.x;
                if (_238 < 0.0)
                {
                    _23 = true;
                }
                else
                {
                    _23 = at.y < 0.0;
                }
                if (_23)
                {
                    _24 = true;
                }
                else
                {
                    _24 = _238 > 1.0;
                }
                if (_24)
                {
                    _25 = true;
                }
                else
                {
                    _25 = at.y > 1.0;
                }
                if (_25)
                {
                    break;
                }
                if (draw.sources.x != 0.0)
                {
                    _668 = vec2(at.x, 1.0 - at.y);
                }
                else
                {
                    _668 = at;
                }
                vec4 _692 = texture(garnet_sampler0, _668);
                if (!(draw.flags.y != 0.0))
                {
                    vec4 _697 = _692;
                    vec3 _701 = _697.xyz * _697.w;
                    vec4 _1007 = _697;
                    _1007.x = _701.x;
                    _1007.y = _701.y;
                    _1007.z = _701.z;
                    _692 = _1007;
                }
                result += (_692 * _232);
                break;
            } while(false);
            if (_33_ladder_break)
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
        result = _631;
    }
    vec2 _994 = garnet_varying1;
    vec4 _995 = garnet_varying3;
    vec3 _996 = garnet_varying4;
    vec4 _710 = result;
    float _711;
    if (draw.flags.z != 0.0)
    {
        vec2 _860;
        if (draw.sources.y != 0.0)
        {
            _860 = vec2(_994.x, 1.0 - _994.y);
        }
        else
        {
            _860 = _994;
        }
        vec4 _881 = texture(garnet_sampler1, _860);
        if (!(draw.flags.w != 0.0))
        {
            vec4 _886 = _881;
            vec3 _890 = _886.xyz * _886.w;
            vec4 _1013 = _886;
            _1013.x = _890.x;
            _1013.y = _890.y;
            _1013.z = _890.z;
            _881 = _1013;
        }
        bool _794;
        if (draw.flags.z == 2.0)
        {
            _794 = true;
        }
        else
        {
            _794 = draw.flags.z == 4.0;
        }
        float _795;
        if (_794)
        {
            _795 = dot(_881.xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
        }
        else
        {
            _795 = _881.w;
        }
        if (draw.flags.z == 5.0)
        {
            _794 = true;
        }
        else
        {
            _794 = draw.flags.z == 6.0;
        }
        if (_794)
        {
            vec3 _796;
            if (_881.w > 0.0)
            {
                _796 = clamp(_881.xyz / vec3(_881.w), vec3(0.0), vec3(1.0));
            }
            else
            {
                _796 = vec3(0.0);
            }
            float _908;
            if (_796.x <= 0.003130800090730190277099609375)
            {
                _908 = 12.9200000762939453125 * _796.x;
            }
            else
            {
                _908 = (1.05499994754791259765625 * pow(_796.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _920;
            if (_796.y <= 0.003130800090730190277099609375)
            {
                _920 = 12.9200000762939453125 * _796.y;
            }
            else
            {
                _920 = (1.05499994754791259765625 * pow(_796.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _932;
            if (_796.z <= 0.003130800090730190277099609375)
            {
                _932 = 12.9200000762939453125 * _796.z;
            }
            else
            {
                _932 = (1.05499994754791259765625 * pow(_796.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            _795 = dot(vec3(_908, _920, _932), vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _881.w;
        }
        if (draw.flags.z == 3.0)
        {
            _794 = true;
        }
        else
        {
            _794 = draw.flags.z == 4.0;
        }
        if (_794)
        {
            _794 = true;
        }
        else
        {
            _794 = draw.flags.z == 6.0;
        }
        if (_794)
        {
            _795 = 1.0 - _795;
        }
        _711 = _795;
    }
    else
    {
        _711 = 1.0;
    }
    vec4 _726 = _710;
    vec3 _741 = (_726.xyz * _995.xyz) + ((vec3(_726.w) - _726.xyz) * _996);
    vec4 _1019 = _726;
    _1019.x = _741.x;
    _1019.y = _741.y;
    _1019.z = _741.z;
    vec4 _750 = _1019 * _995.w;
    _710 = _750;
    vec4 _712 = (_750 * _711) * vec4(draw.tint.xyz * draw.tint.w, draw.tint.w);
    bool _713;
    if (draw.sources.w != 0.0)
    {
        _713 = _712.w > 0.0;
    }
    else
    {
        _713 = false;
    }
    if (_713)
    {
        vec3 _781 = clamp(_712.xyz / vec3(_712.w), vec3(0.0), vec3(1.0));
        float _946 = _781.x;
        float _953;
        if (_946 <= 0.003130800090730190277099609375)
        {
            _953 = 12.9200000762939453125 * _946;
        }
        else
        {
            _953 = (1.05499994754791259765625 * pow(_946, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _948 = _781.y;
        float _965;
        if (_948 <= 0.003130800090730190277099609375)
        {
            _965 = 12.9200000762939453125 * _948;
        }
        else
        {
            _965 = (1.05499994754791259765625 * pow(_948, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _950 = _781.z;
        float _977;
        if (_950 <= 0.003130800090730190277099609375)
        {
            _977 = 12.9200000762939453125 * _950;
        }
        else
        {
            _977 = (1.05499994754791259765625 * pow(_950, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        vec4 _783 = _712;
        vec3 _785 = vec3(_953, _965, _977) * _783.w;
        vec4 _1025 = _783;
        _1025.x = _785.x;
        _1025.y = _785.y;
        _1025.z = _785.z;
        _712 = _1025;
    }
    entryPointParam_blurFragment = _712;
}

