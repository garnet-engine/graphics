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
layout(location = 0) out vec4 entryPointParam_lighting2dFragment;

void main()
{
    vec2 _669;
    if (draw.sources.x != 0.0)
    {
        _669 = vec2(garnet_varying0.x, 1.0 - garnet_varying0.y);
    }
    else
    {
        _669 = garnet_varying0;
    }
    vec4 _693 = texture(garnet_sampler0, _669);
    if (!(draw.flags.y != 0.0))
    {
        vec4 _698 = _693;
        vec3 _702 = _698.xyz * _698.w;
        vec4 _1210 = _698;
        _1210.x = _702.x;
        _1210.y = _702.y;
        _1210.z = _702.z;
        _693 = _1210;
    }
    vec4 _712;
    do
    {
        if (_693.w <= 0.0)
        {
            _712 = _693;
            break;
        }
        int _730 = clamp(int(draw.g.data[29].y + 0.5), 0, 8);
        vec2 _738 = vec2(garnet_varying0.x * draw.g.data[29].z, garnet_varying0.y * draw.g.data[30].w);
        vec3 _713;
        if (draw.g.data[29].w > 0.5)
        {
            vec2 _886;
            if (draw.sources.y != 0.0)
            {
                _886 = vec2(garnet_varying0.x, 1.0 - garnet_varying0.y);
            }
            else
            {
                _886 = garnet_varying0;
            }
            vec3 _746 = (texture(garnet_sampler1, _886).xyz * 2.0) - vec3(1.0);
            _713 = normalize(vec3(_746.xy, max(_746.z, 0.0500000007450580596923828125)));
        }
        else
        {
            _713 = vec3(0.0, 0.0, 1.0);
        }
        int _715 = 0;
        vec3 _714 = draw.g.data[30].xyz;
        vec3 _716;
        bool _717;
        float _718;
        for (;;)
        {
            bool _758_ladder_break = false;
            do
            {
                if (!(_715 < 8))
                {
                    _758_ladder_break = true;
                    break;
                }
                if (_715 >= _730)
                {
                    _758_ladder_break = true;
                    break;
                }
                int _768 = _715 * 3;
                int _769 = 1 + _768;
                int _771 = _768 + 2;
                int _773 = _768 + 3;
                if (draw.g.data[_773].w < (-1.5))
                {
                    _716 = _714 + (draw.g.data[_771].xyz * (draw.g.data[_771].w * max(dot(_713, normalize(vec3(-draw.g.data[_773].x, -draw.g.data[_773].y, max(draw.g.data[_769].w, 0.00999999977648258209228515625)))), 0.0)));
                }
                else
                {
                    vec2 _797 = draw.g.data[_769].xy - _738;
                    float _798 = length(_797);
                    if (_798 >= draw.g.data[_769].z)
                    {
                        break;
                    }
                    float _805 = 1.0 - (_798 / max(draw.g.data[_769].z, 9.9999997473787516355514526367188e-05));
                    float _806 = _805 * _805;
                    if (draw.g.data[_773].w <= 1.5)
                    {
                        _717 = _798 > 9.9999997473787516355514526367188e-05;
                    }
                    else
                    {
                        _717 = false;
                    }
                    if (_717)
                    {
                        float _825 = clamp((dot((_738 - draw.g.data[_769].xy) / vec2(_798), normalize(draw.g.data[_773].xy)) - draw.g.data[_773].w) / max(draw.g.data[_773].z - draw.g.data[_773].w, 9.9999997473787516355514526367188e-05), 0.0, 1.0);
                        _718 = _806 * ((_825 * _825) * (3.0 - (2.0 * _825)));
                    }
                    else
                    {
                        _718 = _806;
                    }
                    _716 = _714 + (draw.g.data[_771].xyz * ((draw.g.data[_771].w * _718) * max(dot(_713, normalize(vec3(_797, max(draw.g.data[_769].w, 0.00999999977648258209228515625)))), 0.0)));
                }
                _714 = _716;
                break;
            } while(false);
            if (_758_ladder_break)
            {
                break;
            }
            _715++;
            continue;
        }
        _712 = vec4(((_693.xyz / vec3(_693.w)) * _714) * _693.w, _693.w);
        break;
    } while(false);
    vec2 _1203 = garnet_varying1;
    vec4 _1204 = garnet_varying3;
    vec3 _1205 = garnet_varying4;
    vec4 _919 = _712;
    float _920;
    if (draw.flags.z != 0.0)
    {
        vec2 _1069;
        if (draw.sources.y != 0.0)
        {
            _1069 = vec2(_1203.x, 1.0 - _1203.y);
        }
        else
        {
            _1069 = _1203;
        }
        vec4 _1090 = texture(garnet_sampler1, _1069);
        if (!(draw.flags.w != 0.0))
        {
            vec4 _1095 = _1090;
            vec3 _1099 = _1095.xyz * _1095.w;
            vec4 _1216 = _1095;
            _1216.x = _1099.x;
            _1216.y = _1099.y;
            _1216.z = _1099.z;
            _1090 = _1216;
        }
        bool _1003;
        if (draw.flags.z == 2.0)
        {
            _1003 = true;
        }
        else
        {
            _1003 = draw.flags.z == 4.0;
        }
        float _1004;
        if (_1003)
        {
            _1004 = dot(_1090.xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
        }
        else
        {
            _1004 = _1090.w;
        }
        if (draw.flags.z == 5.0)
        {
            _1003 = true;
        }
        else
        {
            _1003 = draw.flags.z == 6.0;
        }
        if (_1003)
        {
            vec3 _1005;
            if (_1090.w > 0.0)
            {
                _1005 = clamp(_1090.xyz / vec3(_1090.w), vec3(0.0), vec3(1.0));
            }
            else
            {
                _1005 = vec3(0.0);
            }
            float _1117;
            if (_1005.x <= 0.003130800090730190277099609375)
            {
                _1117 = 12.9200000762939453125 * _1005.x;
            }
            else
            {
                _1117 = (1.05499994754791259765625 * pow(_1005.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _1129;
            if (_1005.y <= 0.003130800090730190277099609375)
            {
                _1129 = 12.9200000762939453125 * _1005.y;
            }
            else
            {
                _1129 = (1.05499994754791259765625 * pow(_1005.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _1141;
            if (_1005.z <= 0.003130800090730190277099609375)
            {
                _1141 = 12.9200000762939453125 * _1005.z;
            }
            else
            {
                _1141 = (1.05499994754791259765625 * pow(_1005.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            _1004 = dot(vec3(_1117, _1129, _1141), vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _1090.w;
        }
        if (draw.flags.z == 3.0)
        {
            _1003 = true;
        }
        else
        {
            _1003 = draw.flags.z == 4.0;
        }
        if (_1003)
        {
            _1003 = true;
        }
        else
        {
            _1003 = draw.flags.z == 6.0;
        }
        if (_1003)
        {
            _1004 = 1.0 - _1004;
        }
        _920 = _1004;
    }
    else
    {
        _920 = 1.0;
    }
    vec4 _935 = _919;
    vec3 _950 = (_935.xyz * _1204.xyz) + ((vec3(_935.w) - _935.xyz) * _1205);
    vec4 _1222 = _935;
    _1222.x = _950.x;
    _1222.y = _950.y;
    _1222.z = _950.z;
    vec4 _959 = _1222 * _1204.w;
    _919 = _959;
    vec4 _921 = (_959 * _920) * vec4(draw.tint.xyz * draw.tint.w, draw.tint.w);
    bool _922;
    if (draw.sources.w != 0.0)
    {
        _922 = _921.w > 0.0;
    }
    else
    {
        _922 = false;
    }
    if (_922)
    {
        vec3 _990 = clamp(_921.xyz / vec3(_921.w), vec3(0.0), vec3(1.0));
        float _1155 = _990.x;
        float _1162;
        if (_1155 <= 0.003130800090730190277099609375)
        {
            _1162 = 12.9200000762939453125 * _1155;
        }
        else
        {
            _1162 = (1.05499994754791259765625 * pow(_1155, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _1157 = _990.y;
        float _1174;
        if (_1157 <= 0.003130800090730190277099609375)
        {
            _1174 = 12.9200000762939453125 * _1157;
        }
        else
        {
            _1174 = (1.05499994754791259765625 * pow(_1157, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _1159 = _990.z;
        float _1186;
        if (_1159 <= 0.003130800090730190277099609375)
        {
            _1186 = 12.9200000762939453125 * _1159;
        }
        else
        {
            _1186 = (1.05499994754791259765625 * pow(_1159, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        vec4 _992 = _921;
        vec3 _994 = vec3(_1162, _1174, _1186) * _992.w;
        vec4 _1228 = _992;
        _1228.x = _994.x;
        _1228.y = _994.y;
        _1228.z = _994.z;
        _921 = _1228;
    }
    entryPointParam_lighting2dFragment = _921;
}

