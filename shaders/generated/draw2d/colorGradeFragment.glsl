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
    float toneMap;
    float exposure;
    float curve;
    float lutIntensity;
    float lutSize;
    float lutSrgbInput;
    float vignetteIntensity;
    float vignetteSmoothness;
    vec3 vignetteColor;
    float vignetteRoundness;
    float bloomIntensity;
} colorGrade;

uniform sampler2D garnet_sampler0;
uniform sampler2D garnet_sampler1;

in vec2 garnet_varying0;
in vec2 garnet_varying1;
in vec4 garnet_varying3;
in vec3 garnet_varying4;
layout(location = 0) out vec4 entryPointParam_colorGradeFragment;

void main()
{
    do
    {
        vec2 _731;
        if (draw.sources.x != 0.0)
        {
            _731 = vec2(garnet_varying0.x, 1.0 - garnet_varying0.y);
        }
        else
        {
            _731 = garnet_varying0;
        }
        vec4 _755 = texture(garnet_sampler0, _731);
        if (!(draw.flags.y != 0.0))
        {
            vec4 _760 = _755;
            vec3 _764 = _760.xyz * _760.w;
            vec4 _1600 = _760;
            _1600.x = _764.x;
            _1600.y = _764.y;
            _1600.z = _764.z;
            _755 = _1600;
        }
        vec4 c;
        if (colorGrade.bloomIntensity > 0.0)
        {
            vec2 _798;
            if (draw.sources.y != 0.0)
            {
                _798 = vec2(garnet_varying0.x, 1.0 - garnet_varying0.y);
            }
            else
            {
                _798 = garnet_varying0;
            }
            vec4 _819 = texture(garnet_sampler1, _798);
            if (!(draw.flags.w != 0.0))
            {
                vec4 _824 = _819;
                vec3 _828 = _824.xyz * _824.w;
                vec4 _1606 = _824;
                _1606.x = _828.x;
                _1606.y = _828.y;
                _1606.z = _828.z;
                _819 = _1606;
            }
            vec3 _780 = max(_819.xyz, vec3(0.0)) * colorGrade.bloomIntensity;
            c = vec4(_755.xyz + _780, max(_755.w, clamp(max(_780.x, max(_780.y, _780.z)), 0.0, 1.0)));
        }
        else
        {
            c = _755;
        }
        bool toneMapped = colorGrade.toneMap > 0.5;
        vec4 _225 = c;
        if (_225.w <= 0.0)
        {
            if (toneMapped)
            {
                c = vec4(0.0);
            }
            vec2 _1583 = garnet_varying1;
            vec4 _1584 = garnet_varying3;
            vec3 _1585 = garnet_varying4;
            vec4 _837 = c;
            float _838;
            if (draw.flags.z != 0.0)
            {
                vec2 _987;
                if (draw.sources.y != 0.0)
                {
                    _987 = vec2(_1583.x, 1.0 - _1583.y);
                }
                else
                {
                    _987 = _1583;
                }
                vec4 _1008 = texture(garnet_sampler1, _987);
                if (!(draw.flags.w != 0.0))
                {
                    vec4 _1013 = _1008;
                    vec3 _1017 = _1013.xyz * _1013.w;
                    vec4 _1612 = _1013;
                    _1612.x = _1017.x;
                    _1612.y = _1017.y;
                    _1612.z = _1017.z;
                    _1008 = _1612;
                }
                bool _921;
                if (draw.flags.z == 2.0)
                {
                    _921 = true;
                }
                else
                {
                    _921 = draw.flags.z == 4.0;
                }
                float _922;
                if (_921)
                {
                    _922 = dot(_1008.xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
                }
                else
                {
                    _922 = _1008.w;
                }
                if (draw.flags.z == 5.0)
                {
                    _921 = true;
                }
                else
                {
                    _921 = draw.flags.z == 6.0;
                }
                if (_921)
                {
                    vec3 _923;
                    if (_1008.w > 0.0)
                    {
                        _923 = clamp(_1008.xyz / vec3(_1008.w), vec3(0.0), vec3(1.0));
                    }
                    else
                    {
                        _923 = vec3(0.0);
                    }
                    float _1035;
                    if (_923.x <= 0.003130800090730190277099609375)
                    {
                        _1035 = 12.9200000762939453125 * _923.x;
                    }
                    else
                    {
                        _1035 = (1.05499994754791259765625 * pow(_923.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                    }
                    float _1047;
                    if (_923.y <= 0.003130800090730190277099609375)
                    {
                        _1047 = 12.9200000762939453125 * _923.y;
                    }
                    else
                    {
                        _1047 = (1.05499994754791259765625 * pow(_923.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                    }
                    float _1059;
                    if (_923.z <= 0.003130800090730190277099609375)
                    {
                        _1059 = 12.9200000762939453125 * _923.z;
                    }
                    else
                    {
                        _1059 = (1.05499994754791259765625 * pow(_923.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                    }
                    _922 = dot(vec3(_1035, _1047, _1059), vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _1008.w;
                }
                if (draw.flags.z == 3.0)
                {
                    _921 = true;
                }
                else
                {
                    _921 = draw.flags.z == 4.0;
                }
                if (_921)
                {
                    _921 = true;
                }
                else
                {
                    _921 = draw.flags.z == 6.0;
                }
                if (_921)
                {
                    _922 = 1.0 - _922;
                }
                _838 = _922;
            }
            else
            {
                _838 = 1.0;
            }
            vec4 _853 = _837;
            vec3 _868 = (_853.xyz * _1584.xyz) + ((vec3(_853.w) - _853.xyz) * _1585);
            vec4 _1618 = _853;
            _1618.x = _868.x;
            _1618.y = _868.y;
            _1618.z = _868.z;
            vec4 _877 = _1618 * _1584.w;
            _837 = _877;
            vec4 _839 = (_877 * _838) * vec4(draw.tint.xyz * draw.tint.w, draw.tint.w);
            bool _840;
            if (draw.sources.w != 0.0)
            {
                _840 = _839.w > 0.0;
            }
            else
            {
                _840 = false;
            }
            if (_840)
            {
                vec3 _908 = clamp(_839.xyz / vec3(_839.w), vec3(0.0), vec3(1.0));
                float _1073 = _908.x;
                float _1080;
                if (_1073 <= 0.003130800090730190277099609375)
                {
                    _1080 = 12.9200000762939453125 * _1073;
                }
                else
                {
                    _1080 = (1.05499994754791259765625 * pow(_1073, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _1075 = _908.y;
                float _1092;
                if (_1075 <= 0.003130800090730190277099609375)
                {
                    _1092 = 12.9200000762939453125 * _1075;
                }
                else
                {
                    _1092 = (1.05499994754791259765625 * pow(_1075, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _1077 = _908.z;
                float _1104;
                if (_1077 <= 0.003130800090730190277099609375)
                {
                    _1104 = 12.9200000762939453125 * _1077;
                }
                else
                {
                    _1104 = (1.05499994754791259765625 * pow(_1077, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                vec4 _910 = _839;
                vec3 _912 = vec3(_1080, _1092, _1104) * _910.w;
                vec4 _1624 = _910;
                _1624.x = _912.x;
                _1624.y = _912.y;
                _1624.z = _912.z;
                _839 = _1624;
            }
            entryPointParam_colorGradeFragment = _839;
            break;
        }
        vec3 straight_1 = c.xyz / vec3(_225.w);
        vec3 straight;
        if (toneMapped)
        {
            vec3 _516 = max(straight_1, vec3(0.0)) * colorGrade.exposure;
            vec3 _1116;
            if (colorGrade.curve > 1.5)
            {
                _1116 = clamp((_516 * ((_516 * 2.5099999904632568359375) + vec3(0.02999999932944774627685546875))) / ((_516 * ((_516 * 2.4300000667572021484375) + vec3(0.589999973773956298828125))) + vec3(0.14000000059604644775390625)), vec3(0.0), vec3(1.0));
            }
            else
            {
                if (colorGrade.curve > 0.5)
                {
                    float _1136 = dot(_516, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
                    _1116 = clamp(_516 * ((_1136 / (1.0 + (_1136 * 0.550000011920928955078125))) / max(_1136, 9.9999997473787516355514526367188e-06)), vec3(0.0), vec3(1.0));
                }
                else
                {
                    _1116 = vec3(1.0) - (vec3(1.0) / (vec3(1.0) + _516));
                }
            }
            straight = _1116;
        }
        else
        {
            straight = straight_1;
        }
        if (colorGrade.lutIntensity > 0.0)
        {
            vec3 _593 = clamp(straight, vec3(0.0), vec3(1.0));
            vec3 _1154;
            if (colorGrade.lutSrgbInput > 0.5)
            {
                float _1197 = _593.x;
                float _1204;
                if (_1197 <= 0.003130800090730190277099609375)
                {
                    _1204 = 12.9200000762939453125 * _1197;
                }
                else
                {
                    _1204 = (1.05499994754791259765625 * pow(_1197, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _1199 = _593.y;
                float _1216;
                if (_1199 <= 0.003130800090730190277099609375)
                {
                    _1216 = 12.9200000762939453125 * _1199;
                }
                else
                {
                    _1216 = (1.05499994754791259765625 * pow(_1199, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _1201 = _593.z;
                float _1228;
                if (_1201 <= 0.003130800090730190277099609375)
                {
                    _1228 = 12.9200000762939453125 * _1201;
                }
                else
                {
                    _1228 = (1.05499994754791259765625 * pow(_1201, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                _1154 = vec3(_1204, _1216, _1228);
            }
            else
            {
                _1154 = _593;
            }
            float _1162 = colorGrade.lutSize - 1.0;
            float _1165 = _1154.z * _1162;
            float _1166 = floor(_1165);
            float _1175 = (0.5 + (_1154.x * _1162)) / (colorGrade.lutSize * colorGrade.lutSize);
            float _1180 = (0.5 + (_1154.y * _1162)) / colorGrade.lutSize;
            float _1182 = (_1166 / colorGrade.lutSize) + _1175;
            vec2 _1246;
            if (draw.sources.y != 0.0)
            {
                _1246 = vec2(_1182, 1.0 - _1180);
            }
            else
            {
                _1246 = vec2(_1182, _1180);
            }
            vec4 _1244 = texture(garnet_sampler1, _1246);
            float _1187 = (min(_1166 + 1.0, _1162) / colorGrade.lutSize) + _1175;
            vec2 _1267;
            if (draw.sources.y != 0.0)
            {
                _1267 = vec2(_1187, 1.0 - _1180);
            }
            else
            {
                _1267 = vec2(_1187, _1180);
            }
            straight = mix(_593, mix(_1244.xyz, texture(garnet_sampler1, _1267).xyz, vec3(_1165 - _1166)), vec3(colorGrade.lutIntensity));
        }
        if (colorGrade.vignetteIntensity > 0.0)
        {
            vec2 _1287 = (garnet_varying0 - vec2(0.5)) * 2.0;
            _1287.x = _1287.x * colorGrade.vignetteRoundness;
            straight = mix(straight, colorGrade.vignetteColor, vec3(clamp(smoothstep(1.0 - colorGrade.vignetteSmoothness, 1.4500000476837158203125, length(_1287)) * colorGrade.vignetteIntensity, 0.0, 1.0)));
        }
        vec2 _1589 = garnet_varying1;
        vec4 _1590 = garnet_varying3;
        vec3 _1591 = garnet_varying4;
        vec4 _1299 = vec4(straight * _225.w, _225.w);
        float _1300;
        if (draw.flags.z != 0.0)
        {
            vec2 _1449;
            if (draw.sources.y != 0.0)
            {
                _1449 = vec2(_1589.x, 1.0 - _1589.y);
            }
            else
            {
                _1449 = _1589;
            }
            vec4 _1470 = texture(garnet_sampler1, _1449);
            if (!(draw.flags.w != 0.0))
            {
                vec4 _1475 = _1470;
                vec3 _1479 = _1475.xyz * _1475.w;
                vec4 _1633 = _1475;
                _1633.x = _1479.x;
                _1633.y = _1479.y;
                _1633.z = _1479.z;
                _1470 = _1633;
            }
            bool _1383;
            if (draw.flags.z == 2.0)
            {
                _1383 = true;
            }
            else
            {
                _1383 = draw.flags.z == 4.0;
            }
            float _1384;
            if (_1383)
            {
                _1384 = dot(_1470.xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
            }
            else
            {
                _1384 = _1470.w;
            }
            if (draw.flags.z == 5.0)
            {
                _1383 = true;
            }
            else
            {
                _1383 = draw.flags.z == 6.0;
            }
            if (_1383)
            {
                vec3 _1385;
                if (_1470.w > 0.0)
                {
                    _1385 = clamp(_1470.xyz / vec3(_1470.w), vec3(0.0), vec3(1.0));
                }
                else
                {
                    _1385 = vec3(0.0);
                }
                float _1497;
                if (_1385.x <= 0.003130800090730190277099609375)
                {
                    _1497 = 12.9200000762939453125 * _1385.x;
                }
                else
                {
                    _1497 = (1.05499994754791259765625 * pow(_1385.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _1509;
                if (_1385.y <= 0.003130800090730190277099609375)
                {
                    _1509 = 12.9200000762939453125 * _1385.y;
                }
                else
                {
                    _1509 = (1.05499994754791259765625 * pow(_1385.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _1521;
                if (_1385.z <= 0.003130800090730190277099609375)
                {
                    _1521 = 12.9200000762939453125 * _1385.z;
                }
                else
                {
                    _1521 = (1.05499994754791259765625 * pow(_1385.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                _1384 = dot(vec3(_1497, _1509, _1521), vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _1470.w;
            }
            if (draw.flags.z == 3.0)
            {
                _1383 = true;
            }
            else
            {
                _1383 = draw.flags.z == 4.0;
            }
            if (_1383)
            {
                _1383 = true;
            }
            else
            {
                _1383 = draw.flags.z == 6.0;
            }
            if (_1383)
            {
                _1384 = 1.0 - _1384;
            }
            _1300 = _1384;
        }
        else
        {
            _1300 = 1.0;
        }
        vec4 _1315 = _1299;
        vec3 _1330 = (_1315.xyz * _1590.xyz) + ((vec3(_1315.w) - _1315.xyz) * _1591);
        vec4 _1639 = _1315;
        _1639.x = _1330.x;
        _1639.y = _1330.y;
        _1639.z = _1330.z;
        vec4 _1339 = _1639 * _1590.w;
        _1299 = _1339;
        vec4 _1301 = (_1339 * _1300) * vec4(draw.tint.xyz * draw.tint.w, draw.tint.w);
        bool _1302;
        if (draw.sources.w != 0.0)
        {
            _1302 = _1301.w > 0.0;
        }
        else
        {
            _1302 = false;
        }
        if (_1302)
        {
            vec3 _1370 = clamp(_1301.xyz / vec3(_1301.w), vec3(0.0), vec3(1.0));
            float _1535 = _1370.x;
            float _1542;
            if (_1535 <= 0.003130800090730190277099609375)
            {
                _1542 = 12.9200000762939453125 * _1535;
            }
            else
            {
                _1542 = (1.05499994754791259765625 * pow(_1535, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _1537 = _1370.y;
            float _1554;
            if (_1537 <= 0.003130800090730190277099609375)
            {
                _1554 = 12.9200000762939453125 * _1537;
            }
            else
            {
                _1554 = (1.05499994754791259765625 * pow(_1537, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _1539 = _1370.z;
            float _1566;
            if (_1539 <= 0.003130800090730190277099609375)
            {
                _1566 = 12.9200000762939453125 * _1539;
            }
            else
            {
                _1566 = (1.05499994754791259765625 * pow(_1539, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            vec4 _1372 = _1301;
            vec3 _1374 = vec3(_1542, _1554, _1566) * _1372.w;
            vec4 _1645 = _1372;
            _1645.x = _1374.x;
            _1645.y = _1374.y;
            _1645.z = _1374.z;
            _1301 = _1645;
        }
        entryPointParam_colorGradeFragment = _1301;
        break;
    } while(false);
}

