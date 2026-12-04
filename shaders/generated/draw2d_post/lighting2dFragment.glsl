#version 330

struct _Array_std140_vector_float_4_35
{
    vec4 data[35];
};

struct _Array_std140_vector_float_4_8
{
    vec4 data[8];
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
    float lightCount;
    vec2 viewport;
    float normalMap;
    vec3 ambient;
    _Array_std140_vector_float_4_8 lightPlacement;
    _Array_std140_vector_float_4_8 lightColor;
    _Array_std140_vector_float_4_8 lightShape;
} lighting2d;

uniform sampler2D garnet_sampler0;
uniform sampler2D garnet_sampler1;

in vec2 garnet_varying0;
in vec2 garnet_varying1;
in vec4 garnet_varying3;
in vec3 garnet_varying4;
layout(location = 0) out vec4 entryPointParam_lighting2dFragment;

void main()
{
    vec2 _677;
    if (draw.sources.x != 0.0)
    {
        _677 = vec2(garnet_varying0.x, 1.0 - garnet_varying0.y);
    }
    else
    {
        _677 = garnet_varying0;
    }
    vec4 _701 = texture(garnet_sampler0, _677);
    if (!(draw.flags.y != 0.0))
    {
        vec4 _706 = _701;
        vec3 _710 = _706.xyz * _706.w;
        vec4 _1199 = _706;
        _1199.x = _710.x;
        _1199.y = _710.y;
        _1199.z = _710.z;
        _701 = _1199;
    }
    vec4 _720;
    do
    {
        if (_701.w <= 0.0)
        {
            _720 = _701;
            break;
        }
        int _738 = clamp(int(lighting2d.lightCount + 0.5), 0, 8);
        vec2 _748 = vec2(garnet_varying0.x * lighting2d.viewport.x, garnet_varying0.y * lighting2d.viewport.y);
        vec3 _721;
        if (lighting2d.normalMap > 0.5)
        {
            vec2 _893;
            if (draw.sources.y != 0.0)
            {
                _893 = vec2(garnet_varying0.x, 1.0 - garnet_varying0.y);
            }
            else
            {
                _893 = garnet_varying0;
            }
            vec3 _757 = (texture(garnet_sampler1, _893).xyz * 2.0) - vec3(1.0);
            _721 = normalize(vec3(_757.xy, max(_757.z, 0.0500000007450580596923828125)));
        }
        else
        {
            _721 = vec3(0.0, 0.0, 1.0);
        }
        int _723 = 0;
        vec3 _722 = lighting2d.ambient;
        vec3 _724;
        bool _725;
        float _726;
        for (;;)
        {
            bool _770_ladder_break = false;
            do
            {
                if (!(_723 < 8))
                {
                    _770_ladder_break = true;
                    break;
                }
                if (_723 >= _738)
                {
                    _770_ladder_break = true;
                    break;
                }
                if (lighting2d.lightShape.data[_723].w < (-1.5))
                {
                    _724 = _722 + (lighting2d.lightColor.data[_723].xyz * (lighting2d.lightColor.data[_723].w * max(dot(_721, normalize(vec3(-lighting2d.lightShape.data[_723].x, -lighting2d.lightShape.data[_723].y, max(lighting2d.lightPlacement.data[_723].w, 0.00999999977648258209228515625)))), 0.0)));
                }
                else
                {
                    vec2 _816 = lighting2d.lightPlacement.data[_723].xy - _748;
                    float _817 = length(_816);
                    if (_817 >= lighting2d.lightPlacement.data[_723].z)
                    {
                        break;
                    }
                    float _824 = 1.0 - (_817 / max(lighting2d.lightPlacement.data[_723].z, 9.9999997473787516355514526367188e-05));
                    float _825 = _824 * _824;
                    if (lighting2d.lightShape.data[_723].w <= 1.5)
                    {
                        _725 = _817 > 9.9999997473787516355514526367188e-05;
                    }
                    else
                    {
                        _725 = false;
                    }
                    if (_725)
                    {
                        float _844 = clamp((dot((_748 - lighting2d.lightPlacement.data[_723].xy) / vec2(_817), normalize(lighting2d.lightShape.data[_723].xy)) - lighting2d.lightShape.data[_723].w) / max(lighting2d.lightShape.data[_723].z - lighting2d.lightShape.data[_723].w, 9.9999997473787516355514526367188e-05), 0.0, 1.0);
                        _726 = _825 * ((_844 * _844) * (3.0 - (2.0 * _844)));
                    }
                    else
                    {
                        _726 = _825;
                    }
                    _724 = _722 + (lighting2d.lightColor.data[_723].xyz * ((lighting2d.lightColor.data[_723].w * _726) * max(dot(_721, normalize(vec3(_816, max(lighting2d.lightPlacement.data[_723].w, 0.00999999977648258209228515625)))), 0.0)));
                }
                _722 = _724;
                break;
            } while(false);
            if (_770_ladder_break)
            {
                break;
            }
            _723++;
            continue;
        }
        _720 = vec4(((_701.xyz / vec3(_701.w)) * _722) * _701.w, _701.w);
        break;
    } while(false);
    vec2 _1192 = garnet_varying1;
    vec4 _1193 = garnet_varying3;
    vec3 _1194 = garnet_varying4;
    vec4 _908 = _720;
    float _909;
    if (draw.flags.z != 0.0)
    {
        vec2 _1058;
        if (draw.sources.y != 0.0)
        {
            _1058 = vec2(_1192.x, 1.0 - _1192.y);
        }
        else
        {
            _1058 = _1192;
        }
        vec4 _1079 = texture(garnet_sampler1, _1058);
        if (!(draw.flags.w != 0.0))
        {
            vec4 _1084 = _1079;
            vec3 _1088 = _1084.xyz * _1084.w;
            vec4 _1205 = _1084;
            _1205.x = _1088.x;
            _1205.y = _1088.y;
            _1205.z = _1088.z;
            _1079 = _1205;
        }
        bool _992;
        if (draw.flags.z == 2.0)
        {
            _992 = true;
        }
        else
        {
            _992 = draw.flags.z == 4.0;
        }
        float _993;
        if (_992)
        {
            _993 = dot(_1079.xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
        }
        else
        {
            _993 = _1079.w;
        }
        if (draw.flags.z == 5.0)
        {
            _992 = true;
        }
        else
        {
            _992 = draw.flags.z == 6.0;
        }
        if (_992)
        {
            vec3 _994;
            if (_1079.w > 0.0)
            {
                _994 = clamp(_1079.xyz / vec3(_1079.w), vec3(0.0), vec3(1.0));
            }
            else
            {
                _994 = vec3(0.0);
            }
            float _1106;
            if (_994.x <= 0.003130800090730190277099609375)
            {
                _1106 = 12.9200000762939453125 * _994.x;
            }
            else
            {
                _1106 = (1.05499994754791259765625 * pow(_994.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _1118;
            if (_994.y <= 0.003130800090730190277099609375)
            {
                _1118 = 12.9200000762939453125 * _994.y;
            }
            else
            {
                _1118 = (1.05499994754791259765625 * pow(_994.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _1130;
            if (_994.z <= 0.003130800090730190277099609375)
            {
                _1130 = 12.9200000762939453125 * _994.z;
            }
            else
            {
                _1130 = (1.05499994754791259765625 * pow(_994.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            _993 = dot(vec3(_1106, _1118, _1130), vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _1079.w;
        }
        if (draw.flags.z == 3.0)
        {
            _992 = true;
        }
        else
        {
            _992 = draw.flags.z == 4.0;
        }
        if (_992)
        {
            _992 = true;
        }
        else
        {
            _992 = draw.flags.z == 6.0;
        }
        if (_992)
        {
            _993 = 1.0 - _993;
        }
        _909 = _993;
    }
    else
    {
        _909 = 1.0;
    }
    vec4 _924 = _908;
    vec3 _939 = (_924.xyz * _1193.xyz) + ((vec3(_924.w) - _924.xyz) * _1194);
    vec4 _1211 = _924;
    _1211.x = _939.x;
    _1211.y = _939.y;
    _1211.z = _939.z;
    vec4 _948 = _1211 * _1193.w;
    _908 = _948;
    vec4 _910 = (_948 * _909) * vec4(draw.tint.xyz * draw.tint.w, draw.tint.w);
    bool _911;
    if (draw.sources.w != 0.0)
    {
        _911 = _910.w > 0.0;
    }
    else
    {
        _911 = false;
    }
    if (_911)
    {
        vec3 _979 = clamp(_910.xyz / vec3(_910.w), vec3(0.0), vec3(1.0));
        float _1144 = _979.x;
        float _1151;
        if (_1144 <= 0.003130800090730190277099609375)
        {
            _1151 = 12.9200000762939453125 * _1144;
        }
        else
        {
            _1151 = (1.05499994754791259765625 * pow(_1144, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _1146 = _979.y;
        float _1163;
        if (_1146 <= 0.003130800090730190277099609375)
        {
            _1163 = 12.9200000762939453125 * _1146;
        }
        else
        {
            _1163 = (1.05499994754791259765625 * pow(_1146, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _1148 = _979.z;
        float _1175;
        if (_1148 <= 0.003130800090730190277099609375)
        {
            _1175 = 12.9200000762939453125 * _1148;
        }
        else
        {
            _1175 = (1.05499994754791259765625 * pow(_1148, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        vec4 _981 = _910;
        vec3 _983 = vec3(_1151, _1163, _1175) * _981.w;
        vec4 _1217 = _981;
        _1217.x = _983.x;
        _1217.y = _983.y;
        _1217.z = _983.z;
        _910 = _1217;
    }
    entryPointParam_lighting2dFragment = _910;
}

