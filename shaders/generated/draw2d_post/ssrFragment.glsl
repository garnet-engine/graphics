#version 330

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
    vec2 _964;
    if (draw.sources.x != 0.0)
    {
        _964 = vec2(garnet_varying0.x, 1.0 - garnet_varying0.y);
    }
    else
    {
        _964 = garnet_varying0;
    }
    vec4 _988 = texture(garnet_sampler0, _964);
    if (!(draw.flags.y != 0.0))
    {
        vec4 _993 = _988;
        vec3 _997 = _993.xyz * _993.w;
        vec4 _1970 = _993;
        _1970.x = _997.x;
        _1970.y = _997.y;
        _1970.z = _997.z;
        _988 = _1970;
    }
    vec4 _1007;
    do
    {
        bool _1008;
        if (ssr.intensity <= 0.0)
        {
            _1008 = true;
        }
        else
        {
            _1008 = _988.w <= 0.0;
        }
        if (_1008)
        {
            _1007 = _988;
            break;
        }
        ivec2 _1033 = ivec2(uvec2(uvec2(textureSize(garnet_sampler1, 0))));
        vec2 _1258;
        if (draw.sources.y != 0.0)
        {
            _1258 = vec2(garnet_varying0.x, 1.0 - garnet_varying0.y);
        }
        else
        {
            _1258 = garnet_varying0;
        }
        float _1257 = dot(texelFetch(garnet_sampler1, ivec3(clamp(ivec2(floor(_1258 * vec2(_1033))), ivec2(0), _1033 - ivec2(1)), 0).xy, 0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
        if (_1257 >= 0.99989998340606689453125)
        {
            _1007 = _988;
            break;
        }
        mat4 _1277 = transpose(mat4(ssr.viewProjection.data[0], ssr.viewProjection.data[1], ssr.viewProjection.data[2], ssr.viewProjection.data[3]));
        mat4 _1281 = transpose(mat4(ssr.inverseViewProjection.data[0], ssr.inverseViewProjection.data[1], ssr.inverseViewProjection.data[2], ssr.inverseViewProjection.data[3]));
        vec4 _1293 = vec4(vec2((garnet_varying0.x * 2.0) - 1.0, 1.0 - (garnet_varying0.y * 2.0)), _1257, 1.0) * _1281;
        float _1295 = _1293.w;
        float _1282;
        if (_1295 < 0.0)
        {
            _1282 = -1.0;
        }
        else
        {
            _1282 = 1.0;
        }
        vec3 _1305 = (_1293.xyz / vec3(max(abs(_1295), 9.9999999747524270787835121154785e-07))) * _1282;
        vec3 _1307;
        do
        {
            vec2 _1316 = vec2(1.0) / vec2(_1033);
            vec2 _1318 = vec2(_1316.x, 0.0);
            vec2 _1319 = garnet_varying0 - _1318;
            vec2 _1392;
            if (draw.sources.y != 0.0)
            {
                _1392 = vec2(_1319.x, 1.0 - _1319.y);
            }
            else
            {
                _1392 = _1319;
            }
            float _1391 = dot(texelFetch(garnet_sampler1, ivec3(clamp(ivec2(floor(_1392 * vec2(_1033))), ivec2(0), _1033 - ivec2(1)), 0).xy, 0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
            vec2 _1321 = garnet_varying0 + _1318;
            vec2 _1425;
            if (draw.sources.y != 0.0)
            {
                _1425 = vec2(_1321.x, 1.0 - _1321.y);
            }
            else
            {
                _1425 = _1321;
            }
            float _1424 = dot(texelFetch(garnet_sampler1, ivec3(clamp(ivec2(floor(_1425 * vec2(_1033))), ivec2(0), _1033 - ivec2(1)), 0).xy, 0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
            vec2 _1324 = vec2(0.0, _1316.y);
            vec2 _1325 = garnet_varying0 - _1324;
            vec2 _1458;
            if (draw.sources.y != 0.0)
            {
                _1458 = vec2(_1325.x, 1.0 - _1325.y);
            }
            else
            {
                _1458 = _1325;
            }
            float _1457 = dot(texelFetch(garnet_sampler1, ivec3(clamp(ivec2(floor(_1458 * vec2(_1033))), ivec2(0), _1033 - ivec2(1)), 0).xy, 0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
            vec2 _1327 = garnet_varying0 + _1324;
            vec2 _1491;
            if (draw.sources.y != 0.0)
            {
                _1491 = vec2(_1327.x, 1.0 - _1327.y);
            }
            else
            {
                _1491 = _1327;
            }
            float _1490 = dot(texelFetch(garnet_sampler1, ivec3(clamp(ivec2(floor(_1491 * vec2(_1033))), ivec2(0), _1033 - ivec2(1)), 0).xy, 0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
            vec4 _1517 = vec4(vec2((_1319.x * 2.0) - 1.0, 1.0 - (_1319.y * 2.0)), _1391, 1.0) * _1281;
            float _1519 = _1517.w;
            float _1506;
            if (_1519 < 0.0)
            {
                _1506 = -1.0;
            }
            else
            {
                _1506 = 1.0;
            }
            vec4 _1541 = vec4(vec2((_1321.x * 2.0) - 1.0, 1.0 - (_1321.y * 2.0)), _1424, 1.0) * _1281;
            float _1543 = _1541.w;
            float _1530;
            if (_1543 < 0.0)
            {
                _1530 = -1.0;
            }
            else
            {
                _1530 = 1.0;
            }
            vec4 _1565 = vec4(vec2((_1325.x * 2.0) - 1.0, 1.0 - (_1325.y * 2.0)), _1457, 1.0) * _1281;
            float _1567 = _1565.w;
            float _1554;
            if (_1567 < 0.0)
            {
                _1554 = -1.0;
            }
            else
            {
                _1554 = 1.0;
            }
            vec4 _1589 = vec4(vec2((_1327.x * 2.0) - 1.0, 1.0 - (_1327.y * 2.0)), _1490, 1.0) * _1281;
            float _1591 = _1589.w;
            float _1578;
            if (_1591 < 0.0)
            {
                _1578 = -1.0;
            }
            else
            {
                _1578 = 1.0;
            }
            vec3 _1308;
            if (abs(_1424 - _1257) < abs(_1391 - _1257))
            {
                _1308 = ((_1541.xyz / vec3(max(abs(_1543), 9.9999999747524270787835121154785e-07))) * _1530) - _1305;
            }
            else
            {
                _1308 = _1305 - ((_1517.xyz / vec3(max(abs(_1519), 9.9999999747524270787835121154785e-07))) * _1506);
            }
            vec3 _1309;
            if (abs(_1490 - _1257) < abs(_1457 - _1257))
            {
                _1309 = ((_1589.xyz / vec3(max(abs(_1591), 9.9999999747524270787835121154785e-07))) * _1578) - _1305;
            }
            else
            {
                _1309 = _1305 - ((_1565.xyz / vec3(max(abs(_1567), 9.9999999747524270787835121154785e-07))) * _1554);
            }
            vec3 _1355 = cross(_1309, _1308);
            float _1356 = dot(_1355, _1355);
            if (_1356 <= 9.9999999600419720025001879548654e-13)
            {
                _1307 = normalize(ssr.eye - _1305);
                break;
            }
            vec3 _1363 = _1355 * inversesqrt(_1356);
            vec3 _1310;
            if (dot(_1363, ssr.eye - _1305) < 0.0)
            {
                _1310 = -_1363;
            }
            else
            {
                _1310 = _1363;
            }
            _1307 = _1310;
            break;
        } while(false);
        vec3 _1065 = normalize(_1305 - ssr.eye);
        vec3 _1066 = reflect(_1065, _1307);
        int _1071 = clamp(int(ssr.maxSteps + 0.5), 1, 64);
        float _1078 = min(ssr.stepSize, ssr.maxDistance / float(_1071));
        vec3 _1087 = _1305 + (_1307 * max(_1078 * 0.25, 0.0199999995529651641845703125));
        int _1009 = 1;
        vec2 _1010;
        float _1011;
        bool _1012;
        bool _1013;
        bool _1014;
        bool _1015;
        bool _1016;
        vec2 _1620;
        for (;;)
        {
            bool _1090_ladder_break = false;
            do
            {
                if (!(_1009 <= 64))
                {
                    _1008 = false;
                    _1010 = vec2(0.0);
                    _1011 = 0.0;
                    _1090_ladder_break = true;
                    break;
                }
                if (_1009 > _1071)
                {
                    _1008 = false;
                    _1010 = vec2(0.0);
                    _1011 = 0.0;
                    _1090_ladder_break = true;
                    break;
                }
                float _1101 = float(_1009) * _1078;
                if (_1101 > ssr.maxDistance)
                {
                    _1008 = false;
                    _1010 = vec2(0.0);
                    _1011 = 0.0;
                    _1090_ladder_break = true;
                    break;
                }
                vec4 _1108 = vec4(_1087 + (_1066 * _1101), 1.0) * _1277;
                float _1109 = _1108.w;
                if (_1109 <= 9.9999997473787516355514526367188e-06)
                {
                    _1008 = false;
                    _1010 = vec2(0.0);
                    _1011 = 0.0;
                    _1090_ladder_break = true;
                    break;
                }
                vec3 _1115 = _1108.xyz / vec3(_1109);
                float _1118 = (_1115.x * 0.5) + 0.5;
                float _1120 = _1115.y * 0.5;
                float _1121 = 0.5 - _1120;
                vec2 _1122 = vec2(_1118, _1121);
                if (_1118 < 0.0)
                {
                    _1008 = true;
                }
                else
                {
                    _1008 = _1118 > 1.0;
                }
                if (_1008)
                {
                    _1012 = true;
                }
                else
                {
                    _1012 = _1121 < 0.0;
                }
                if (_1012)
                {
                    _1013 = true;
                }
                else
                {
                    _1013 = _1121 > 1.0;
                }
                if (_1013)
                {
                    _1014 = true;
                }
                else
                {
                    _1014 = _1115.z < 0.0;
                }
                if (_1014)
                {
                    _1015 = true;
                }
                else
                {
                    _1015 = _1115.z > 1.0;
                }
                if (_1015)
                {
                    _1008 = false;
                    _1010 = vec2(0.0);
                    _1011 = 0.0;
                    _1090_ladder_break = true;
                    break;
                }
                if (draw.sources.y != 0.0)
                {
                    _1620 = vec2(_1118, _1120 + 0.5);
                }
                else
                {
                    _1620 = _1122;
                }
                float _1619 = dot(texelFetch(garnet_sampler1, ivec3(clamp(ivec2(floor(_1620 * vec2(_1033))), ivec2(0), _1033 - ivec2(1)), 0).xy, 0).xyz, vec3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                if (_1619 >= 0.99989998340606689453125)
                {
                    break;
                }
                float _1158 = _1115.z - _1619;
                if (_1158 >= 0.0)
                {
                    _1016 = _1158 <= ssr.thickness;
                }
                else
                {
                    _1016 = false;
                }
                if (_1016)
                {
                    _1008 = true;
                    _1010 = _1122;
                    _1011 = _1101;
                    _1090_ladder_break = true;
                    break;
                }
                break;
            } while(false);
            if (_1090_ladder_break)
            {
                break;
            }
            _1009++;
            continue;
        }
        if (!_1008)
        {
            _1007 = _988;
            break;
        }
        vec2 _1635;
        if (draw.sources.x != 0.0)
        {
            _1635 = vec2(_1010.x, 1.0 - _1010.y);
        }
        else
        {
            _1635 = _1010;
        }
        vec4 _1659 = texture(garnet_sampler0, _1635);
        if (!(draw.flags.y != 0.0))
        {
            vec4 _1664 = _1659;
            vec3 _1668 = _1664.xyz * _1664.w;
            vec4 _1976 = _1664;
            _1976.x = _1668.x;
            _1976.y = _1668.y;
            _1976.z = _1668.z;
            _1659 = _1976;
        }
        vec3 _1017;
        if (_1659.w > 0.0)
        {
            _1017 = _1659.xyz / vec3(_1659.w);
        }
        else
        {
            _1017 = vec3(0.0);
        }
        _1007 = vec4(mix(_988.xyz / vec3(_988.w), _1017, vec3(clamp(((clamp(min(min(_1010.x, 1.0 - _1010.x), min(_1010.y, 1.0 - _1010.y)) / max(ssr.edgeFade, 9.9999997473787516355514526367188e-05), 0.0, 1.0) * clamp(1.0 - (_1011 / ssr.maxDistance), 0.0, 1.0)) * (0.039999999105930328369140625 + (0.959999978542327880859375 * pow(1.0 - clamp(dot(_1307, -_1065), 0.0, 1.0), 4.0)))) * ssr.intensity, 0.0, 1.0))) * _988.w, _988.w);
        break;
    } while(false);
    vec2 _1961 = garnet_varying1;
    vec4 _1962 = garnet_varying3;
    vec3 _1963 = garnet_varying4;
    vec4 _1677 = _1007;
    float _1678;
    if (draw.flags.z != 0.0)
    {
        vec2 _1827;
        if (draw.sources.y != 0.0)
        {
            _1827 = vec2(_1961.x, 1.0 - _1961.y);
        }
        else
        {
            _1827 = _1961;
        }
        vec4 _1848 = texture(garnet_sampler1, _1827);
        if (!(draw.flags.w != 0.0))
        {
            vec4 _1853 = _1848;
            vec3 _1857 = _1853.xyz * _1853.w;
            vec4 _1982 = _1853;
            _1982.x = _1857.x;
            _1982.y = _1857.y;
            _1982.z = _1857.z;
            _1848 = _1982;
        }
        bool _1761;
        if (draw.flags.z == 2.0)
        {
            _1761 = true;
        }
        else
        {
            _1761 = draw.flags.z == 4.0;
        }
        float _1762;
        if (_1761)
        {
            _1762 = dot(_1848.xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
        }
        else
        {
            _1762 = _1848.w;
        }
        if (draw.flags.z == 5.0)
        {
            _1761 = true;
        }
        else
        {
            _1761 = draw.flags.z == 6.0;
        }
        if (_1761)
        {
            vec3 _1763;
            if (_1848.w > 0.0)
            {
                _1763 = clamp(_1848.xyz / vec3(_1848.w), vec3(0.0), vec3(1.0));
            }
            else
            {
                _1763 = vec3(0.0);
            }
            float _1875;
            if (_1763.x <= 0.003130800090730190277099609375)
            {
                _1875 = 12.9200000762939453125 * _1763.x;
            }
            else
            {
                _1875 = (1.05499994754791259765625 * pow(_1763.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _1887;
            if (_1763.y <= 0.003130800090730190277099609375)
            {
                _1887 = 12.9200000762939453125 * _1763.y;
            }
            else
            {
                _1887 = (1.05499994754791259765625 * pow(_1763.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _1899;
            if (_1763.z <= 0.003130800090730190277099609375)
            {
                _1899 = 12.9200000762939453125 * _1763.z;
            }
            else
            {
                _1899 = (1.05499994754791259765625 * pow(_1763.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            _1762 = dot(vec3(_1875, _1887, _1899), vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _1848.w;
        }
        if (draw.flags.z == 3.0)
        {
            _1761 = true;
        }
        else
        {
            _1761 = draw.flags.z == 4.0;
        }
        if (_1761)
        {
            _1761 = true;
        }
        else
        {
            _1761 = draw.flags.z == 6.0;
        }
        if (_1761)
        {
            _1762 = 1.0 - _1762;
        }
        _1678 = _1762;
    }
    else
    {
        _1678 = 1.0;
    }
    vec4 _1693 = _1677;
    vec3 _1708 = (_1693.xyz * _1962.xyz) + ((vec3(_1693.w) - _1693.xyz) * _1963);
    vec4 _1988 = _1693;
    _1988.x = _1708.x;
    _1988.y = _1708.y;
    _1988.z = _1708.z;
    vec4 _1717 = _1988 * _1962.w;
    _1677 = _1717;
    vec4 _1679 = (_1717 * _1678) * vec4(draw.tint.xyz * draw.tint.w, draw.tint.w);
    bool _1680;
    if (draw.sources.w != 0.0)
    {
        _1680 = _1679.w > 0.0;
    }
    else
    {
        _1680 = false;
    }
    if (_1680)
    {
        vec3 _1748 = clamp(_1679.xyz / vec3(_1679.w), vec3(0.0), vec3(1.0));
        float _1913 = _1748.x;
        float _1920;
        if (_1913 <= 0.003130800090730190277099609375)
        {
            _1920 = 12.9200000762939453125 * _1913;
        }
        else
        {
            _1920 = (1.05499994754791259765625 * pow(_1913, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _1915 = _1748.y;
        float _1932;
        if (_1915 <= 0.003130800090730190277099609375)
        {
            _1932 = 12.9200000762939453125 * _1915;
        }
        else
        {
            _1932 = (1.05499994754791259765625 * pow(_1915, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _1917 = _1748.z;
        float _1944;
        if (_1917 <= 0.003130800090730190277099609375)
        {
            _1944 = 12.9200000762939453125 * _1917;
        }
        else
        {
            _1944 = (1.05499994754791259765625 * pow(_1917, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        vec4 _1750 = _1679;
        vec3 _1752 = vec3(_1920, _1932, _1944) * _1750.w;
        vec4 _1994 = _1750;
        _1994.x = _1752.x;
        _1994.y = _1752.y;
        _1994.z = _1752.z;
        _1679 = _1994;
    }
    entryPointParam_ssrFragment = _1679;
}

