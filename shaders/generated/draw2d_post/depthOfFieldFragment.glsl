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
layout(location = 0) out vec4 entryPointParam_depthOfFieldFragment;

void main()
{
    vec2 _826;
    if (draw.sources.x != 0.0)
    {
        _826 = vec2(garnet_varying0.x, 1.0 - garnet_varying0.y);
    }
    else
    {
        _826 = garnet_varying0;
    }
    vec4 _850 = texture(garnet_sampler0, _826);
    if (!(draw.flags.y != 0.0))
    {
        vec4 _855 = _850;
        vec3 _859 = _855.xyz * _855.w;
        vec4 _1532 = _855;
        _1532.x = _859.x;
        _1532.y = _859.y;
        _1532.z = _859.z;
        _850 = _1532;
    }
    vec4 _869;
    do
    {
        bool _893 = draw.g.data[30].w > 0.5;
        vec2 _895 = vec2(uvec2(uvec2(textureSize(garnet_sampler0, 0))));
        ivec2 _897 = ivec2(uvec2(uvec2(textureSize(garnet_sampler1, 0))));
        vec2 _1094;
        if (draw.sources.y != 0.0)
        {
            _1094 = vec2(garnet_varying0.x, 1.0 - garnet_varying0.y);
        }
        else
        {
            _1094 = garnet_varying0;
        }
        float _1093 = dot(texelFetch(garnet_sampler1, ivec3(clamp(ivec2(floor(_1094 * vec2(_897))), ivec2(0), _897 - ivec2(1)), 0).xy, 0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
        float _1059;
        if (_893)
        {
            _1059 = draw.g.data[29].w + (_1093 * (draw.g.data[30].x - draw.g.data[29].w));
        }
        else
        {
            _1059 = (draw.g.data[29].w * draw.g.data[30].x) / max(draw.g.data[30].x - (_1093 * (draw.g.data[30].x - draw.g.data[29].w)), 9.9999999747524270787835121154785e-07);
        }
        float _1112 = _1059 - draw.g.data[29].y;
        float _1115 = clamp(abs(_1112) / draw.g.data[29].z, 0.0, 1.0);
        float _1119 = (_1115 * _1115) * (3.0 - (2.0 * _1115));
        float _1109;
        if (_1112 < 0.0)
        {
            _1109 = (-_1119) * draw.g.data[30].y;
        }
        else
        {
            _1109 = _1119 * draw.g.data[30].z;
        }
        float _900 = abs(_1109);
        float _901 = max(_900, draw.g.data[30].y);
        if (_901 < 0.25)
        {
            _869 = _850;
            break;
        }
        float _906 = max(0.00999999977648258209228515625 * _1059, 0.001000000047497451305389404296875);
        int _870 = 0;
        vec4 _871 = vec4(0.0);
        float _873 = 0.0;
        float _874 = 0.0;
        vec4 _872 = _850;
        float _875 = 1.0;
        vec4 _876;
        float _877;
        float _878;
        vec4 _879;
        float _880;
        float _1128;
        vec2 _1163;
        float _1178;
        vec2 _1197;
        for (;;)
        {
            if (!(_870 < 32))
            {
                break;
            }
            float _916 = float(_870);
            float _920 = sqrt((_916 + 0.5) * 0.03125) * _901;
            float _921 = _916 * 2.3999631404876708984375;
            vec2 _929 = clamp(garnet_varying0 + (vec2(cos(_921), sin(_921)) * (vec2(_920) / _895)), vec2(0.0), vec2(1.0));
            if (draw.sources.y != 0.0)
            {
                _1163 = vec2(_929.x, 1.0 - _929.y);
            }
            else
            {
                _1163 = _929;
            }
            float _1162 = dot(texelFetch(garnet_sampler1, ivec3(clamp(ivec2(floor(_1163 * vec2(_897))), ivec2(0), _897 - ivec2(1)), 0).xy, 0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
            if (_893)
            {
                _1128 = draw.g.data[29].w + (_1162 * (draw.g.data[30].x - draw.g.data[29].w));
            }
            else
            {
                _1128 = (draw.g.data[29].w * draw.g.data[30].x) / max(draw.g.data[30].x - (_1162 * (draw.g.data[30].x - draw.g.data[29].w)), 9.9999999747524270787835121154785e-07);
            }
            float _1181 = _1128 - draw.g.data[29].y;
            float _1184 = clamp(abs(_1181) / draw.g.data[29].z, 0.0, 1.0);
            float _1188 = (_1184 * _1184) * (3.0 - (2.0 * _1184));
            if (_1181 < 0.0)
            {
                _1178 = (-_1188) * draw.g.data[30].y;
            }
            else
            {
                _1178 = _1188 * draw.g.data[30].z;
            }
            float _932 = abs(_1178);
            if (draw.sources.x != 0.0)
            {
                _1197 = vec2(_929.x, 1.0 - _929.y);
            }
            else
            {
                _1197 = _929;
            }
            vec4 _1221 = textureLod(garnet_sampler0, _1197, 0.0);
            if (!(draw.flags.y != 0.0))
            {
                vec4 _1226 = _1221;
                vec3 _1230 = _1226.xyz * _1226.w;
                vec4 _1538 = _1226;
                _1538.x = _1230.x;
                _1538.y = _1230.y;
                _1538.z = _1230.z;
                _1221 = _1538;
            }
            if (_1128 < (_1059 - _906))
            {
                if (_1178 < 0.0)
                {
                    float _968 = smoothstep(_920 - 0.5, _920 + 0.5, _932);
                    if (_968 > 0.0)
                    {
                        _876 = _871 + (_1221 * _968);
                        _877 = _873 + _968;
                        _878 = _874 + ((_968 * ((_901 * _901) / max(_932 * _932, 1.0))) * 0.03125);
                    }
                    else
                    {
                        _876 = _871;
                        _877 = _873;
                        _878 = _874;
                    }
                    _879 = _872;
                    _880 = _875;
                }
                else
                {
                    float _956 = smoothstep(_920 - 0.5, _920 + 0.5, _932);
                    _876 = _871;
                    _877 = _873;
                    _878 = _874;
                    _879 = _872 + (_1221 * _956);
                    _880 = _875 + _956;
                }
                _872 = _879;
                _875 = _880;
            }
            else
            {
                float _942 = smoothstep(_920 - 0.5, _920 + 0.5, min(_932, _900));
                _876 = _871;
                _877 = _873;
                _878 = _874;
                _872 += (_1221 * _942);
                _875 += _942;
            }
            _870++;
            _871 = _876;
            _873 = _877;
            _874 = _878;
            continue;
        }
        vec4 _1007 = _872 / vec4(_875);
        if (_873 > 0.0)
        {
            _869 = mix(_1007, _871 / vec4(_873), vec4(clamp(_874, 0.0, 1.0)));
            break;
        }
        _869 = _1007;
        break;
    } while(false);
    vec2 _1523 = garnet_varying1;
    vec4 _1524 = garnet_varying3;
    vec3 _1525 = garnet_varying4;
    vec4 _1239 = _869;
    float _1240;
    if (draw.flags.z != 0.0)
    {
        vec2 _1389;
        if (draw.sources.y != 0.0)
        {
            _1389 = vec2(_1523.x, 1.0 - _1523.y);
        }
        else
        {
            _1389 = _1523;
        }
        vec4 _1410 = texture(garnet_sampler1, _1389);
        if (!(draw.flags.w != 0.0))
        {
            vec4 _1415 = _1410;
            vec3 _1419 = _1415.xyz * _1415.w;
            vec4 _1544 = _1415;
            _1544.x = _1419.x;
            _1544.y = _1419.y;
            _1544.z = _1419.z;
            _1410 = _1544;
        }
        bool _1323;
        if (draw.flags.z == 2.0)
        {
            _1323 = true;
        }
        else
        {
            _1323 = draw.flags.z == 4.0;
        }
        float _1324;
        if (_1323)
        {
            _1324 = dot(_1410.xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
        }
        else
        {
            _1324 = _1410.w;
        }
        if (draw.flags.z == 5.0)
        {
            _1323 = true;
        }
        else
        {
            _1323 = draw.flags.z == 6.0;
        }
        if (_1323)
        {
            vec3 _1325;
            if (_1410.w > 0.0)
            {
                _1325 = clamp(_1410.xyz / vec3(_1410.w), vec3(0.0), vec3(1.0));
            }
            else
            {
                _1325 = vec3(0.0);
            }
            float _1437;
            if (_1325.x <= 0.003130800090730190277099609375)
            {
                _1437 = 12.9200000762939453125 * _1325.x;
            }
            else
            {
                _1437 = (1.05499994754791259765625 * pow(_1325.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _1449;
            if (_1325.y <= 0.003130800090730190277099609375)
            {
                _1449 = 12.9200000762939453125 * _1325.y;
            }
            else
            {
                _1449 = (1.05499994754791259765625 * pow(_1325.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _1461;
            if (_1325.z <= 0.003130800090730190277099609375)
            {
                _1461 = 12.9200000762939453125 * _1325.z;
            }
            else
            {
                _1461 = (1.05499994754791259765625 * pow(_1325.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            _1324 = dot(vec3(_1437, _1449, _1461), vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _1410.w;
        }
        if (draw.flags.z == 3.0)
        {
            _1323 = true;
        }
        else
        {
            _1323 = draw.flags.z == 4.0;
        }
        if (_1323)
        {
            _1323 = true;
        }
        else
        {
            _1323 = draw.flags.z == 6.0;
        }
        if (_1323)
        {
            _1324 = 1.0 - _1324;
        }
        _1240 = _1324;
    }
    else
    {
        _1240 = 1.0;
    }
    vec4 _1255 = _1239;
    vec3 _1270 = (_1255.xyz * _1524.xyz) + ((vec3(_1255.w) - _1255.xyz) * _1525);
    vec4 _1550 = _1255;
    _1550.x = _1270.x;
    _1550.y = _1270.y;
    _1550.z = _1270.z;
    vec4 _1279 = _1550 * _1524.w;
    _1239 = _1279;
    vec4 _1241 = (_1279 * _1240) * vec4(draw.tint.xyz * draw.tint.w, draw.tint.w);
    bool _1242;
    if (draw.sources.w != 0.0)
    {
        _1242 = _1241.w > 0.0;
    }
    else
    {
        _1242 = false;
    }
    if (_1242)
    {
        vec3 _1310 = clamp(_1241.xyz / vec3(_1241.w), vec3(0.0), vec3(1.0));
        float _1475 = _1310.x;
        float _1482;
        if (_1475 <= 0.003130800090730190277099609375)
        {
            _1482 = 12.9200000762939453125 * _1475;
        }
        else
        {
            _1482 = (1.05499994754791259765625 * pow(_1475, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _1477 = _1310.y;
        float _1494;
        if (_1477 <= 0.003130800090730190277099609375)
        {
            _1494 = 12.9200000762939453125 * _1477;
        }
        else
        {
            _1494 = (1.05499994754791259765625 * pow(_1477, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _1479 = _1310.z;
        float _1506;
        if (_1479 <= 0.003130800090730190277099609375)
        {
            _1506 = 12.9200000762939453125 * _1479;
        }
        else
        {
            _1506 = (1.05499994754791259765625 * pow(_1479, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        vec4 _1312 = _1241;
        vec3 _1314 = vec3(_1482, _1494, _1506) * _1312.w;
        vec4 _1556 = _1312;
        _1556.x = _1314.x;
        _1556.y = _1314.y;
        _1556.z = _1314.z;
        _1241 = _1556;
    }
    entryPointParam_depthOfFieldFragment = _1241;
}

