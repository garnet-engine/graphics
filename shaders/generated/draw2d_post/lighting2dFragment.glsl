#version 330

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
    vec2 _674;
    if (draw.sources.x != 0.0)
    {
        _674 = vec2(garnet_varying0.x, 1.0 - garnet_varying0.y);
    }
    else
    {
        _674 = garnet_varying0;
    }
    vec4 _698 = texture(garnet_sampler0, _674);
    if (!(draw.flags.y != 0.0))
    {
        vec4 _703 = _698;
        vec3 _707 = _703.xyz * _703.w;
        vec4 _1196 = _703;
        _1196.x = _707.x;
        _1196.y = _707.y;
        _1196.z = _707.z;
        _698 = _1196;
    }
    vec4 _717;
    do
    {
        if (_698.w <= 0.0)
        {
            _717 = _698;
            break;
        }
        int _735 = clamp(int(lighting2d.lightCount + 0.5), 0, 8);
        vec2 _745 = vec2(garnet_varying0.x * lighting2d.viewport.x, garnet_varying0.y * lighting2d.viewport.y);
        vec3 _718;
        if (lighting2d.normalMap > 0.5)
        {
            vec2 _890;
            if (draw.sources.y != 0.0)
            {
                _890 = vec2(garnet_varying0.x, 1.0 - garnet_varying0.y);
            }
            else
            {
                _890 = garnet_varying0;
            }
            vec3 _754 = (texture(garnet_sampler1, _890).xyz * 2.0) - vec3(1.0);
            _718 = normalize(vec3(_754.xy, max(_754.z, 0.0500000007450580596923828125)));
        }
        else
        {
            _718 = vec3(0.0, 0.0, 1.0);
        }
        int _720 = 0;
        vec3 _719 = lighting2d.ambient;
        vec3 _721;
        bool _722;
        float _723;
        for (;;)
        {
            bool _767_ladder_break = false;
            do
            {
                if (!(_720 < 8))
                {
                    _767_ladder_break = true;
                    break;
                }
                if (_720 >= _735)
                {
                    _767_ladder_break = true;
                    break;
                }
                if (lighting2d.lightShape.data[_720].w < (-1.5))
                {
                    _721 = _719 + (lighting2d.lightColor.data[_720].xyz * (lighting2d.lightColor.data[_720].w * max(dot(_718, normalize(vec3(-lighting2d.lightShape.data[_720].x, -lighting2d.lightShape.data[_720].y, max(lighting2d.lightPlacement.data[_720].w, 0.00999999977648258209228515625)))), 0.0)));
                }
                else
                {
                    vec2 _813 = lighting2d.lightPlacement.data[_720].xy - _745;
                    float _814 = length(_813);
                    if (_814 >= lighting2d.lightPlacement.data[_720].z)
                    {
                        break;
                    }
                    float _821 = 1.0 - (_814 / max(lighting2d.lightPlacement.data[_720].z, 9.9999997473787516355514526367188e-05));
                    float _822 = _821 * _821;
                    if (lighting2d.lightShape.data[_720].w <= 1.5)
                    {
                        _722 = _814 > 9.9999997473787516355514526367188e-05;
                    }
                    else
                    {
                        _722 = false;
                    }
                    if (_722)
                    {
                        float _841 = clamp((dot((_745 - lighting2d.lightPlacement.data[_720].xy) / vec2(_814), normalize(lighting2d.lightShape.data[_720].xy)) - lighting2d.lightShape.data[_720].w) / max(lighting2d.lightShape.data[_720].z - lighting2d.lightShape.data[_720].w, 9.9999997473787516355514526367188e-05), 0.0, 1.0);
                        _723 = _822 * ((_841 * _841) * (3.0 - (2.0 * _841)));
                    }
                    else
                    {
                        _723 = _822;
                    }
                    _721 = _719 + (lighting2d.lightColor.data[_720].xyz * ((lighting2d.lightColor.data[_720].w * _723) * max(dot(_718, normalize(vec3(_813, max(lighting2d.lightPlacement.data[_720].w, 0.00999999977648258209228515625)))), 0.0)));
                }
                _719 = _721;
                break;
            } while(false);
            if (_767_ladder_break)
            {
                break;
            }
            _720++;
            continue;
        }
        _717 = vec4(((_698.xyz / vec3(_698.w)) * _719) * _698.w, _698.w);
        break;
    } while(false);
    vec2 _1189 = garnet_varying1;
    vec4 _1190 = garnet_varying3;
    vec3 _1191 = garnet_varying4;
    vec4 _905 = _717;
    float _906;
    if (draw.flags.z != 0.0)
    {
        vec2 _1055;
        if (draw.sources.y != 0.0)
        {
            _1055 = vec2(_1189.x, 1.0 - _1189.y);
        }
        else
        {
            _1055 = _1189;
        }
        vec4 _1076 = texture(garnet_sampler1, _1055);
        if (!(draw.flags.w != 0.0))
        {
            vec4 _1081 = _1076;
            vec3 _1085 = _1081.xyz * _1081.w;
            vec4 _1202 = _1081;
            _1202.x = _1085.x;
            _1202.y = _1085.y;
            _1202.z = _1085.z;
            _1076 = _1202;
        }
        bool _989;
        if (draw.flags.z == 2.0)
        {
            _989 = true;
        }
        else
        {
            _989 = draw.flags.z == 4.0;
        }
        float _990;
        if (_989)
        {
            _990 = dot(_1076.xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
        }
        else
        {
            _990 = _1076.w;
        }
        if (draw.flags.z == 5.0)
        {
            _989 = true;
        }
        else
        {
            _989 = draw.flags.z == 6.0;
        }
        if (_989)
        {
            vec3 _991;
            if (_1076.w > 0.0)
            {
                _991 = clamp(_1076.xyz / vec3(_1076.w), vec3(0.0), vec3(1.0));
            }
            else
            {
                _991 = vec3(0.0);
            }
            float _1103;
            if (_991.x <= 0.003130800090730190277099609375)
            {
                _1103 = 12.9200000762939453125 * _991.x;
            }
            else
            {
                _1103 = (1.05499994754791259765625 * pow(_991.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _1115;
            if (_991.y <= 0.003130800090730190277099609375)
            {
                _1115 = 12.9200000762939453125 * _991.y;
            }
            else
            {
                _1115 = (1.05499994754791259765625 * pow(_991.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _1127;
            if (_991.z <= 0.003130800090730190277099609375)
            {
                _1127 = 12.9200000762939453125 * _991.z;
            }
            else
            {
                _1127 = (1.05499994754791259765625 * pow(_991.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            _990 = dot(vec3(_1103, _1115, _1127), vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _1076.w;
        }
        if (draw.flags.z == 3.0)
        {
            _989 = true;
        }
        else
        {
            _989 = draw.flags.z == 4.0;
        }
        if (_989)
        {
            _989 = true;
        }
        else
        {
            _989 = draw.flags.z == 6.0;
        }
        if (_989)
        {
            _990 = 1.0 - _990;
        }
        _906 = _990;
    }
    else
    {
        _906 = 1.0;
    }
    vec4 _921 = _905;
    vec3 _936 = (_921.xyz * _1190.xyz) + ((vec3(_921.w) - _921.xyz) * _1191);
    vec4 _1208 = _921;
    _1208.x = _936.x;
    _1208.y = _936.y;
    _1208.z = _936.z;
    vec4 _945 = _1208 * _1190.w;
    _905 = _945;
    vec4 _907 = (_945 * _906) * vec4(draw.tint.xyz * draw.tint.w, draw.tint.w);
    bool _908;
    if (draw.sources.w != 0.0)
    {
        _908 = _907.w > 0.0;
    }
    else
    {
        _908 = false;
    }
    if (_908)
    {
        vec3 _976 = clamp(_907.xyz / vec3(_907.w), vec3(0.0), vec3(1.0));
        float _1141 = _976.x;
        float _1148;
        if (_1141 <= 0.003130800090730190277099609375)
        {
            _1148 = 12.9200000762939453125 * _1141;
        }
        else
        {
            _1148 = (1.05499994754791259765625 * pow(_1141, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _1143 = _976.y;
        float _1160;
        if (_1143 <= 0.003130800090730190277099609375)
        {
            _1160 = 12.9200000762939453125 * _1143;
        }
        else
        {
            _1160 = (1.05499994754791259765625 * pow(_1143, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _1145 = _976.z;
        float _1172;
        if (_1145 <= 0.003130800090730190277099609375)
        {
            _1172 = 12.9200000762939453125 * _1145;
        }
        else
        {
            _1172 = (1.05499994754791259765625 * pow(_1145, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        vec4 _978 = _907;
        vec3 _980 = vec3(_1148, _1160, _1172) * _978.w;
        vec4 _1214 = _978;
        _1214.x = _980.x;
        _1214.y = _980.y;
        _1214.z = _980.z;
        _907 = _1214;
    }
    entryPointParam_lighting2dFragment = _907;
}

