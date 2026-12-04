#version 330

struct _Array_std140_vector_float_4_35
{
    vec4 data[35];
};

struct _Array_std140_vector_float_4_4
{
    vec4 data[4];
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
    _Array_std140_vector_float_4_4 viewProjection;
    _Array_std140_vector_float_4_4 inverseViewProjection;
    vec3 eye;
    float maxSteps;
    float stepSize;
    float maxDistance;
    float thickness;
    float roughnessCutoff;
    float intensity;
    float edgeFade;
} ssr;

uniform sampler2D garnet_sampler0;
uniform sampler2D garnet_sampler1;

in vec2 garnet_varying0;
in vec2 garnet_varying1;
in vec4 garnet_varying3;
in vec3 garnet_varying4;
layout(location = 0) out vec4 entryPointParam_ssrFragment;

void main()
{
    vec2 _967;
    if (draw.sources.x != 0.0)
    {
        _967 = vec2(garnet_varying0.x, 1.0 - garnet_varying0.y);
    }
    else
    {
        _967 = garnet_varying0;
    }
    vec4 _991 = texture(garnet_sampler0, _967);
    if (!(draw.flags.y != 0.0))
    {
        vec4 _996 = _991;
        vec3 _1000 = _996.xyz * _996.w;
        vec4 _1973 = _996;
        _1973.x = _1000.x;
        _1973.y = _1000.y;
        _1973.z = _1000.z;
        _991 = _1973;
    }
    vec4 _1010;
    do
    {
        bool _1011;
        if (ssr.intensity <= 0.0)
        {
            _1011 = true;
        }
        else
        {
            _1011 = _991.w <= 0.0;
        }
        if (_1011)
        {
            _1010 = _991;
            break;
        }
        ivec2 _1036 = ivec2(uvec2(uvec2(textureSize(garnet_sampler1, 0))));
        vec2 _1261;
        if (draw.sources.y != 0.0)
        {
            _1261 = vec2(garnet_varying0.x, 1.0 - garnet_varying0.y);
        }
        else
        {
            _1261 = garnet_varying0;
        }
        float _1260 = dot(texelFetch(garnet_sampler1, ivec3(clamp(ivec2(floor(_1261 * vec2(_1036))), ivec2(0), _1036 - ivec2(1)), 0).xy, 0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
        if (_1260 >= 0.99989998340606689453125)
        {
            _1010 = _991;
            break;
        }
        mat4 _1280 = transpose(mat4(ssr.viewProjection.data[0], ssr.viewProjection.data[1], ssr.viewProjection.data[2], ssr.viewProjection.data[3]));
        mat4 _1284 = transpose(mat4(ssr.inverseViewProjection.data[0], ssr.inverseViewProjection.data[1], ssr.inverseViewProjection.data[2], ssr.inverseViewProjection.data[3]));
        vec4 _1296 = vec4(vec2((garnet_varying0.x * 2.0) - 1.0, 1.0 - (garnet_varying0.y * 2.0)), _1260, 1.0) * _1284;
        float _1298 = _1296.w;
        float _1285;
        if (_1298 < 0.0)
        {
            _1285 = -1.0;
        }
        else
        {
            _1285 = 1.0;
        }
        vec3 _1308 = (_1296.xyz / vec3(max(abs(_1298), 9.9999999747524270787835121154785e-07))) * _1285;
        vec3 _1310;
        do
        {
            vec2 _1319 = vec2(1.0) / vec2(_1036);
            vec2 _1321 = vec2(_1319.x, 0.0);
            vec2 _1322 = garnet_varying0 - _1321;
            vec2 _1395;
            if (draw.sources.y != 0.0)
            {
                _1395 = vec2(_1322.x, 1.0 - _1322.y);
            }
            else
            {
                _1395 = _1322;
            }
            float _1394 = dot(texelFetch(garnet_sampler1, ivec3(clamp(ivec2(floor(_1395 * vec2(_1036))), ivec2(0), _1036 - ivec2(1)), 0).xy, 0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
            vec2 _1324 = garnet_varying0 + _1321;
            vec2 _1428;
            if (draw.sources.y != 0.0)
            {
                _1428 = vec2(_1324.x, 1.0 - _1324.y);
            }
            else
            {
                _1428 = _1324;
            }
            float _1427 = dot(texelFetch(garnet_sampler1, ivec3(clamp(ivec2(floor(_1428 * vec2(_1036))), ivec2(0), _1036 - ivec2(1)), 0).xy, 0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
            vec2 _1327 = vec2(0.0, _1319.y);
            vec2 _1328 = garnet_varying0 - _1327;
            vec2 _1461;
            if (draw.sources.y != 0.0)
            {
                _1461 = vec2(_1328.x, 1.0 - _1328.y);
            }
            else
            {
                _1461 = _1328;
            }
            float _1460 = dot(texelFetch(garnet_sampler1, ivec3(clamp(ivec2(floor(_1461 * vec2(_1036))), ivec2(0), _1036 - ivec2(1)), 0).xy, 0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
            vec2 _1330 = garnet_varying0 + _1327;
            vec2 _1494;
            if (draw.sources.y != 0.0)
            {
                _1494 = vec2(_1330.x, 1.0 - _1330.y);
            }
            else
            {
                _1494 = _1330;
            }
            float _1493 = dot(texelFetch(garnet_sampler1, ivec3(clamp(ivec2(floor(_1494 * vec2(_1036))), ivec2(0), _1036 - ivec2(1)), 0).xy, 0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
            vec4 _1520 = vec4(vec2((_1322.x * 2.0) - 1.0, 1.0 - (_1322.y * 2.0)), _1394, 1.0) * _1284;
            float _1522 = _1520.w;
            float _1509;
            if (_1522 < 0.0)
            {
                _1509 = -1.0;
            }
            else
            {
                _1509 = 1.0;
            }
            vec4 _1544 = vec4(vec2((_1324.x * 2.0) - 1.0, 1.0 - (_1324.y * 2.0)), _1427, 1.0) * _1284;
            float _1546 = _1544.w;
            float _1533;
            if (_1546 < 0.0)
            {
                _1533 = -1.0;
            }
            else
            {
                _1533 = 1.0;
            }
            vec4 _1568 = vec4(vec2((_1328.x * 2.0) - 1.0, 1.0 - (_1328.y * 2.0)), _1460, 1.0) * _1284;
            float _1570 = _1568.w;
            float _1557;
            if (_1570 < 0.0)
            {
                _1557 = -1.0;
            }
            else
            {
                _1557 = 1.0;
            }
            vec4 _1592 = vec4(vec2((_1330.x * 2.0) - 1.0, 1.0 - (_1330.y * 2.0)), _1493, 1.0) * _1284;
            float _1594 = _1592.w;
            float _1581;
            if (_1594 < 0.0)
            {
                _1581 = -1.0;
            }
            else
            {
                _1581 = 1.0;
            }
            vec3 _1311;
            if (abs(_1427 - _1260) < abs(_1394 - _1260))
            {
                _1311 = ((_1544.xyz / vec3(max(abs(_1546), 9.9999999747524270787835121154785e-07))) * _1533) - _1308;
            }
            else
            {
                _1311 = _1308 - ((_1520.xyz / vec3(max(abs(_1522), 9.9999999747524270787835121154785e-07))) * _1509);
            }
            vec3 _1312;
            if (abs(_1493 - _1260) < abs(_1460 - _1260))
            {
                _1312 = ((_1592.xyz / vec3(max(abs(_1594), 9.9999999747524270787835121154785e-07))) * _1581) - _1308;
            }
            else
            {
                _1312 = _1308 - ((_1568.xyz / vec3(max(abs(_1570), 9.9999999747524270787835121154785e-07))) * _1557);
            }
            vec3 _1358 = cross(_1312, _1311);
            float _1359 = dot(_1358, _1358);
            if (_1359 <= 9.9999999600419720025001879548654e-13)
            {
                _1310 = normalize(ssr.eye - _1308);
                break;
            }
            vec3 _1366 = _1358 * inversesqrt(_1359);
            vec3 _1313;
            if (dot(_1366, ssr.eye - _1308) < 0.0)
            {
                _1313 = -_1366;
            }
            else
            {
                _1313 = _1366;
            }
            _1310 = _1313;
            break;
        } while(false);
        vec3 _1068 = normalize(_1308 - ssr.eye);
        vec3 _1069 = reflect(_1068, _1310);
        int _1074 = clamp(int(ssr.maxSteps + 0.5), 1, 64);
        float _1081 = min(ssr.stepSize, ssr.maxDistance / float(_1074));
        vec3 _1090 = _1308 + (_1310 * max(_1081 * 0.25, 0.0199999995529651641845703125));
        int _1012 = 1;
        vec2 _1013;
        float _1014;
        bool _1015;
        bool _1016;
        bool _1017;
        bool _1018;
        bool _1019;
        vec2 _1623;
        for (;;)
        {
            bool _1093_ladder_break = false;
            do
            {
                if (!(_1012 <= 64))
                {
                    _1011 = false;
                    _1013 = vec2(0.0);
                    _1014 = 0.0;
                    _1093_ladder_break = true;
                    break;
                }
                if (_1012 > _1074)
                {
                    _1011 = false;
                    _1013 = vec2(0.0);
                    _1014 = 0.0;
                    _1093_ladder_break = true;
                    break;
                }
                float _1104 = float(_1012) * _1081;
                if (_1104 > ssr.maxDistance)
                {
                    _1011 = false;
                    _1013 = vec2(0.0);
                    _1014 = 0.0;
                    _1093_ladder_break = true;
                    break;
                }
                vec4 _1111 = vec4(_1090 + (_1069 * _1104), 1.0) * _1280;
                float _1112 = _1111.w;
                if (_1112 <= 9.9999997473787516355514526367188e-06)
                {
                    _1011 = false;
                    _1013 = vec2(0.0);
                    _1014 = 0.0;
                    _1093_ladder_break = true;
                    break;
                }
                vec3 _1118 = _1111.xyz / vec3(_1112);
                float _1121 = (_1118.x * 0.5) + 0.5;
                float _1123 = _1118.y * 0.5;
                float _1124 = 0.5 - _1123;
                vec2 _1125 = vec2(_1121, _1124);
                if (_1121 < 0.0)
                {
                    _1011 = true;
                }
                else
                {
                    _1011 = _1121 > 1.0;
                }
                if (_1011)
                {
                    _1015 = true;
                }
                else
                {
                    _1015 = _1124 < 0.0;
                }
                if (_1015)
                {
                    _1016 = true;
                }
                else
                {
                    _1016 = _1124 > 1.0;
                }
                if (_1016)
                {
                    _1017 = true;
                }
                else
                {
                    _1017 = _1118.z < 0.0;
                }
                if (_1017)
                {
                    _1018 = true;
                }
                else
                {
                    _1018 = _1118.z > 1.0;
                }
                if (_1018)
                {
                    _1011 = false;
                    _1013 = vec2(0.0);
                    _1014 = 0.0;
                    _1093_ladder_break = true;
                    break;
                }
                if (draw.sources.y != 0.0)
                {
                    _1623 = vec2(_1121, _1123 + 0.5);
                }
                else
                {
                    _1623 = _1125;
                }
                float _1622 = dot(texelFetch(garnet_sampler1, ivec3(clamp(ivec2(floor(_1623 * vec2(_1036))), ivec2(0), _1036 - ivec2(1)), 0).xy, 0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                if (_1622 >= 0.99989998340606689453125)
                {
                    break;
                }
                float _1161 = _1118.z - _1622;
                if (_1161 >= 0.0)
                {
                    _1019 = _1161 <= ssr.thickness;
                }
                else
                {
                    _1019 = false;
                }
                if (_1019)
                {
                    _1011 = true;
                    _1013 = _1125;
                    _1014 = _1104;
                    _1093_ladder_break = true;
                    break;
                }
                break;
            } while(false);
            if (_1093_ladder_break)
            {
                break;
            }
            _1012++;
            continue;
        }
        if (!_1011)
        {
            _1010 = _991;
            break;
        }
        vec2 _1638;
        if (draw.sources.x != 0.0)
        {
            _1638 = vec2(_1013.x, 1.0 - _1013.y);
        }
        else
        {
            _1638 = _1013;
        }
        vec4 _1662 = texture(garnet_sampler0, _1638);
        if (!(draw.flags.y != 0.0))
        {
            vec4 _1667 = _1662;
            vec3 _1671 = _1667.xyz * _1667.w;
            vec4 _1979 = _1667;
            _1979.x = _1671.x;
            _1979.y = _1671.y;
            _1979.z = _1671.z;
            _1662 = _1979;
        }
        vec3 _1020;
        if (_1662.w > 0.0)
        {
            _1020 = _1662.xyz / vec3(_1662.w);
        }
        else
        {
            _1020 = vec3(0.0);
        }
        _1010 = vec4(mix(_991.xyz / vec3(_991.w), _1020, vec3(clamp(((clamp(min(min(_1013.x, 1.0 - _1013.x), min(_1013.y, 1.0 - _1013.y)) / max(ssr.edgeFade, 9.9999997473787516355514526367188e-05), 0.0, 1.0) * clamp(1.0 - (_1014 / ssr.maxDistance), 0.0, 1.0)) * (0.039999999105930328369140625 + (0.959999978542327880859375 * pow(1.0 - clamp(dot(_1310, -_1068), 0.0, 1.0), 4.0)))) * ssr.intensity, 0.0, 1.0))) * _991.w, _991.w);
        break;
    } while(false);
    vec2 _1964 = garnet_varying1;
    vec4 _1965 = garnet_varying3;
    vec3 _1966 = garnet_varying4;
    vec4 _1680 = _1010;
    float _1681;
    if (draw.flags.z != 0.0)
    {
        vec2 _1830;
        if (draw.sources.y != 0.0)
        {
            _1830 = vec2(_1964.x, 1.0 - _1964.y);
        }
        else
        {
            _1830 = _1964;
        }
        vec4 _1851 = texture(garnet_sampler1, _1830);
        if (!(draw.flags.w != 0.0))
        {
            vec4 _1856 = _1851;
            vec3 _1860 = _1856.xyz * _1856.w;
            vec4 _1985 = _1856;
            _1985.x = _1860.x;
            _1985.y = _1860.y;
            _1985.z = _1860.z;
            _1851 = _1985;
        }
        bool _1764;
        if (draw.flags.z == 2.0)
        {
            _1764 = true;
        }
        else
        {
            _1764 = draw.flags.z == 4.0;
        }
        float _1765;
        if (_1764)
        {
            _1765 = dot(_1851.xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
        }
        else
        {
            _1765 = _1851.w;
        }
        if (draw.flags.z == 5.0)
        {
            _1764 = true;
        }
        else
        {
            _1764 = draw.flags.z == 6.0;
        }
        if (_1764)
        {
            vec3 _1766;
            if (_1851.w > 0.0)
            {
                _1766 = clamp(_1851.xyz / vec3(_1851.w), vec3(0.0), vec3(1.0));
            }
            else
            {
                _1766 = vec3(0.0);
            }
            float _1878;
            if (_1766.x <= 0.003130800090730190277099609375)
            {
                _1878 = 12.9200000762939453125 * _1766.x;
            }
            else
            {
                _1878 = (1.05499994754791259765625 * pow(_1766.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _1890;
            if (_1766.y <= 0.003130800090730190277099609375)
            {
                _1890 = 12.9200000762939453125 * _1766.y;
            }
            else
            {
                _1890 = (1.05499994754791259765625 * pow(_1766.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _1902;
            if (_1766.z <= 0.003130800090730190277099609375)
            {
                _1902 = 12.9200000762939453125 * _1766.z;
            }
            else
            {
                _1902 = (1.05499994754791259765625 * pow(_1766.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            _1765 = dot(vec3(_1878, _1890, _1902), vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _1851.w;
        }
        if (draw.flags.z == 3.0)
        {
            _1764 = true;
        }
        else
        {
            _1764 = draw.flags.z == 4.0;
        }
        if (_1764)
        {
            _1764 = true;
        }
        else
        {
            _1764 = draw.flags.z == 6.0;
        }
        if (_1764)
        {
            _1765 = 1.0 - _1765;
        }
        _1681 = _1765;
    }
    else
    {
        _1681 = 1.0;
    }
    vec4 _1696 = _1680;
    vec3 _1711 = (_1696.xyz * _1965.xyz) + ((vec3(_1696.w) - _1696.xyz) * _1966);
    vec4 _1991 = _1696;
    _1991.x = _1711.x;
    _1991.y = _1711.y;
    _1991.z = _1711.z;
    vec4 _1720 = _1991 * _1965.w;
    _1680 = _1720;
    vec4 _1682 = (_1720 * _1681) * vec4(draw.tint.xyz * draw.tint.w, draw.tint.w);
    bool _1683;
    if (draw.sources.w != 0.0)
    {
        _1683 = _1682.w > 0.0;
    }
    else
    {
        _1683 = false;
    }
    if (_1683)
    {
        vec3 _1751 = clamp(_1682.xyz / vec3(_1682.w), vec3(0.0), vec3(1.0));
        float _1916 = _1751.x;
        float _1923;
        if (_1916 <= 0.003130800090730190277099609375)
        {
            _1923 = 12.9200000762939453125 * _1916;
        }
        else
        {
            _1923 = (1.05499994754791259765625 * pow(_1916, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _1918 = _1751.y;
        float _1935;
        if (_1918 <= 0.003130800090730190277099609375)
        {
            _1935 = 12.9200000762939453125 * _1918;
        }
        else
        {
            _1935 = (1.05499994754791259765625 * pow(_1918, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _1920 = _1751.z;
        float _1947;
        if (_1920 <= 0.003130800090730190277099609375)
        {
            _1947 = 12.9200000762939453125 * _1920;
        }
        else
        {
            _1947 = (1.05499994754791259765625 * pow(_1920, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        vec4 _1753 = _1682;
        vec3 _1755 = vec3(_1923, _1935, _1947) * _1753.w;
        vec4 _1997 = _1753;
        _1997.x = _1755.x;
        _1997.y = _1755.y;
        _1997.z = _1755.z;
        _1682 = _1997;
    }
    entryPointParam_ssrFragment = _1682;
}

