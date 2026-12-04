cbuffer Draw2D_std140 : register(b2, space0)
{
    column_major float4x4 draw_transform : packoffset(c0);
    float4 draw_region : packoffset(c4);
    float4 draw_tint : packoffset(c5);
    float4 draw_flags : packoffset(c6);
    float4 draw_sources : packoffset(c7);
    float4 draw_target : packoffset(c8);
};

cbuffer ColorGradeParams_std140 : register(b4, space0)
{
    float colorGrade_toneMap : packoffset(c0);
    float colorGrade_exposure : packoffset(c0.y);
    float colorGrade_curve : packoffset(c0.z);
    float colorGrade_lutIntensity : packoffset(c0.w);
    float colorGrade_lutSize : packoffset(c1);
    float colorGrade_lutSrgbInput : packoffset(c1.y);
    float colorGrade_vignetteIntensity : packoffset(c1.z);
    float colorGrade_vignetteSmoothness : packoffset(c1.w);
    float3 colorGrade_vignetteColor : packoffset(c2);
    float colorGrade_vignetteRoundness : packoffset(c2.w);
    float colorGrade_bloomIntensity : packoffset(c3);
};

Texture2D<float4> image : register(t0, space0);
SamplerState _image_sampler : register(s0, space0);
Texture2D<float4> maskImage : register(t1, space0);
SamplerState _maskImage_sampler : register(s1, space0);

static float2 input_texcoord;
static float2 input_maskcoord;
static float4 input_lightColor;
static float3 input_darkColor;
static float4 entryPointParam_colorGradeFragment;

struct SPIRV_Cross_Input
{
    float2 input_texcoord : TEXCOORD0;
    float2 input_maskcoord : TEXCOORD1;
    float2 garnet_link2 : TEXCOORD2;
    float4 input_lightColor : TEXCOORD3;
    float3 input_darkColor : TEXCOORD4;
    float4 garnet_link_position : SV_Position;
};

struct SPIRV_Cross_Output
{
    float4 entryPointParam_colorGradeFragment : SV_Target0;
};

void frag_main()
{
    do
    {
        float2 _731;
        if (draw_sources.x != 0.0f)
        {
            _731 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
        }
        else
        {
            _731 = input_texcoord;
        }
        float4 _755 = image.Sample(_image_sampler, _731);
        if (!(draw_flags.y != 0.0f))
        {
            float4 _760 = _755;
            float3 _764 = _760.xyz * _760.w;
            float4 _1600 = _760;
            _1600.x = _764.x;
            _1600.y = _764.y;
            _1600.z = _764.z;
            _755 = _1600;
        }
        float4 c;
        if (colorGrade_bloomIntensity > 0.0f)
        {
            float2 _798;
            if (draw_sources.y != 0.0f)
            {
                _798 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
            }
            else
            {
                _798 = input_texcoord;
            }
            float4 _819 = maskImage.Sample(_maskImage_sampler, _798);
            if (!(draw_flags.w != 0.0f))
            {
                float4 _824 = _819;
                float3 _828 = _824.xyz * _824.w;
                float4 _1606 = _824;
                _1606.x = _828.x;
                _1606.y = _828.y;
                _1606.z = _828.z;
                _819 = _1606;
            }
            float3 _780 = max(_819.xyz, 0.0f.xxx) * colorGrade_bloomIntensity;
            c = float4(_755.xyz + _780, max(_755.w, clamp(max(_780.x, max(_780.y, _780.z)), 0.0f, 1.0f)));
        }
        else
        {
            c = _755;
        }
        bool toneMapped = colorGrade_toneMap > 0.5f;
        float4 _225 = c;
        if (_225.w <= 0.0f)
        {
            if (toneMapped)
            {
                c = 0.0f.xxxx;
            }
            float2 _1583 = input_maskcoord;
            float4 _1584 = input_lightColor;
            float3 _1585 = input_darkColor;
            float4 _837 = c;
            float _838;
            if (draw_flags.z != 0.0f)
            {
                float2 _987;
                if (draw_sources.y != 0.0f)
                {
                    _987 = float2(_1583.x, 1.0f - _1583.y);
                }
                else
                {
                    _987 = _1583;
                }
                float4 _1008 = maskImage.Sample(_maskImage_sampler, _987);
                if (!(draw_flags.w != 0.0f))
                {
                    float4 _1013 = _1008;
                    float3 _1017 = _1013.xyz * _1013.w;
                    float4 _1612 = _1013;
                    _1612.x = _1017.x;
                    _1612.y = _1017.y;
                    _1612.z = _1017.z;
                    _1008 = _1612;
                }
                bool _921;
                if (draw_flags.z == 2.0f)
                {
                    _921 = true;
                }
                else
                {
                    _921 = draw_flags.z == 4.0f;
                }
                float _922;
                if (_921)
                {
                    _922 = dot(_1008.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
                }
                else
                {
                    _922 = _1008.w;
                }
                if (draw_flags.z == 5.0f)
                {
                    _921 = true;
                }
                else
                {
                    _921 = draw_flags.z == 6.0f;
                }
                if (_921)
                {
                    float3 _923;
                    if (_1008.w > 0.0f)
                    {
                        _923 = clamp(_1008.xyz / _1008.w.xxx, 0.0f.xxx, 1.0f.xxx);
                    }
                    else
                    {
                        _923 = 0.0f.xxx;
                    }
                    float _1035;
                    if (_923.x <= 0.003130800090730190277099609375f)
                    {
                        _1035 = 12.9200000762939453125f * _923.x;
                    }
                    else
                    {
                        _1035 = (1.05499994754791259765625f * pow(_923.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                    }
                    float _1047;
                    if (_923.y <= 0.003130800090730190277099609375f)
                    {
                        _1047 = 12.9200000762939453125f * _923.y;
                    }
                    else
                    {
                        _1047 = (1.05499994754791259765625f * pow(_923.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                    }
                    float _1059;
                    if (_923.z <= 0.003130800090730190277099609375f)
                    {
                        _1059 = 12.9200000762939453125f * _923.z;
                    }
                    else
                    {
                        _1059 = (1.05499994754791259765625f * pow(_923.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                    }
                    _922 = dot(float3(_1035, _1047, _1059), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _1008.w;
                }
                if (draw_flags.z == 3.0f)
                {
                    _921 = true;
                }
                else
                {
                    _921 = draw_flags.z == 4.0f;
                }
                if (_921)
                {
                    _921 = true;
                }
                else
                {
                    _921 = draw_flags.z == 6.0f;
                }
                if (_921)
                {
                    _922 = 1.0f - _922;
                }
                _838 = _922;
            }
            else
            {
                _838 = 1.0f;
            }
            float4 _853 = _837;
            float3 _868 = (_853.xyz * _1584.xyz) + ((_853.w.xxx - _853.xyz) * _1585);
            float4 _1618 = _853;
            _1618.x = _868.x;
            _1618.y = _868.y;
            _1618.z = _868.z;
            float4 _877 = _1618 * _1584.w;
            _837 = _877;
            float4 _839 = (_877 * _838) * float4(draw_tint.xyz * draw_tint.w, draw_tint.w);
            bool _840;
            if (draw_sources.w != 0.0f)
            {
                _840 = _839.w > 0.0f;
            }
            else
            {
                _840 = false;
            }
            if (_840)
            {
                float3 _908 = clamp(_839.xyz / _839.w.xxx, 0.0f.xxx, 1.0f.xxx);
                float _1073 = _908.x;
                float _1080;
                if (_1073 <= 0.003130800090730190277099609375f)
                {
                    _1080 = 12.9200000762939453125f * _1073;
                }
                else
                {
                    _1080 = (1.05499994754791259765625f * pow(_1073, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _1075 = _908.y;
                float _1092;
                if (_1075 <= 0.003130800090730190277099609375f)
                {
                    _1092 = 12.9200000762939453125f * _1075;
                }
                else
                {
                    _1092 = (1.05499994754791259765625f * pow(_1075, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _1077 = _908.z;
                float _1104;
                if (_1077 <= 0.003130800090730190277099609375f)
                {
                    _1104 = 12.9200000762939453125f * _1077;
                }
                else
                {
                    _1104 = (1.05499994754791259765625f * pow(_1077, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float4 _910 = _839;
                float3 _912 = float3(_1080, _1092, _1104) * _910.w;
                float4 _1624 = _910;
                _1624.x = _912.x;
                _1624.y = _912.y;
                _1624.z = _912.z;
                _839 = _1624;
            }
            entryPointParam_colorGradeFragment = _839;
            break;
        }
        float3 straight_1 = c.xyz / _225.w.xxx;
        float3 straight;
        if (toneMapped)
        {
            float3 _516 = max(straight_1, 0.0f.xxx) * colorGrade_exposure;
            float3 _1116;
            if (colorGrade_curve > 1.5f)
            {
                _1116 = clamp((_516 * ((_516 * 2.5099999904632568359375f) + 0.02999999932944774627685546875f.xxx)) / ((_516 * ((_516 * 2.4300000667572021484375f) + 0.589999973773956298828125f.xxx)) + 0.14000000059604644775390625f.xxx), 0.0f.xxx, 1.0f.xxx);
            }
            else
            {
                if (colorGrade_curve > 0.5f)
                {
                    float _1136 = dot(_516, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
                    _1116 = clamp(_516 * ((_1136 / (1.0f + (_1136 * 0.550000011920928955078125f))) / max(_1136, 9.9999997473787516355514526367188e-06f)), 0.0f.xxx, 1.0f.xxx);
                }
                else
                {
                    _1116 = 1.0f.xxx - (1.0f.xxx / (1.0f.xxx + _516));
                }
            }
            straight = _1116;
        }
        else
        {
            straight = straight_1;
        }
        if (colorGrade_lutIntensity > 0.0f)
        {
            float3 _593 = clamp(straight, 0.0f.xxx, 1.0f.xxx);
            float3 _1154;
            if (colorGrade_lutSrgbInput > 0.5f)
            {
                float _1197 = _593.x;
                float _1204;
                if (_1197 <= 0.003130800090730190277099609375f)
                {
                    _1204 = 12.9200000762939453125f * _1197;
                }
                else
                {
                    _1204 = (1.05499994754791259765625f * pow(_1197, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _1199 = _593.y;
                float _1216;
                if (_1199 <= 0.003130800090730190277099609375f)
                {
                    _1216 = 12.9200000762939453125f * _1199;
                }
                else
                {
                    _1216 = (1.05499994754791259765625f * pow(_1199, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _1201 = _593.z;
                float _1228;
                if (_1201 <= 0.003130800090730190277099609375f)
                {
                    _1228 = 12.9200000762939453125f * _1201;
                }
                else
                {
                    _1228 = (1.05499994754791259765625f * pow(_1201, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                _1154 = float3(_1204, _1216, _1228);
            }
            else
            {
                _1154 = _593;
            }
            float _1162 = colorGrade_lutSize - 1.0f;
            float _1165 = _1154.z * _1162;
            float _1166 = floor(_1165);
            float _1175 = (0.5f + (_1154.x * _1162)) / (colorGrade_lutSize * colorGrade_lutSize);
            float _1180 = (0.5f + (_1154.y * _1162)) / colorGrade_lutSize;
            float _1182 = (_1166 / colorGrade_lutSize) + _1175;
            float2 _1246;
            if (draw_sources.y != 0.0f)
            {
                _1246 = float2(_1182, 1.0f - _1180);
            }
            else
            {
                _1246 = float2(_1182, _1180);
            }
            float4 _1244 = maskImage.Sample(_maskImage_sampler, _1246);
            float _1187 = (min(_1166 + 1.0f, _1162) / colorGrade_lutSize) + _1175;
            float2 _1267;
            if (draw_sources.y != 0.0f)
            {
                _1267 = float2(_1187, 1.0f - _1180);
            }
            else
            {
                _1267 = float2(_1187, _1180);
            }
            straight = lerp(_593, lerp(_1244.xyz, maskImage.Sample(_maskImage_sampler, _1267).xyz, (_1165 - _1166).xxx), colorGrade_lutIntensity.xxx);
        }
        if (colorGrade_vignetteIntensity > 0.0f)
        {
            float2 _1287 = (input_texcoord - 0.5f.xx) * 2.0f;
            _1287.x = _1287.x * colorGrade_vignetteRoundness;
            straight = lerp(straight, colorGrade_vignetteColor, clamp(smoothstep(1.0f - colorGrade_vignetteSmoothness, 1.4500000476837158203125f, length(_1287)) * colorGrade_vignetteIntensity, 0.0f, 1.0f).xxx);
        }
        float2 _1589 = input_maskcoord;
        float4 _1590 = input_lightColor;
        float3 _1591 = input_darkColor;
        float4 _1299 = float4(straight * _225.w, _225.w);
        float _1300;
        if (draw_flags.z != 0.0f)
        {
            float2 _1449;
            if (draw_sources.y != 0.0f)
            {
                _1449 = float2(_1589.x, 1.0f - _1589.y);
            }
            else
            {
                _1449 = _1589;
            }
            float4 _1470 = maskImage.Sample(_maskImage_sampler, _1449);
            if (!(draw_flags.w != 0.0f))
            {
                float4 _1475 = _1470;
                float3 _1479 = _1475.xyz * _1475.w;
                float4 _1633 = _1475;
                _1633.x = _1479.x;
                _1633.y = _1479.y;
                _1633.z = _1479.z;
                _1470 = _1633;
            }
            bool _1383;
            if (draw_flags.z == 2.0f)
            {
                _1383 = true;
            }
            else
            {
                _1383 = draw_flags.z == 4.0f;
            }
            float _1384;
            if (_1383)
            {
                _1384 = dot(_1470.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
            }
            else
            {
                _1384 = _1470.w;
            }
            if (draw_flags.z == 5.0f)
            {
                _1383 = true;
            }
            else
            {
                _1383 = draw_flags.z == 6.0f;
            }
            if (_1383)
            {
                float3 _1385;
                if (_1470.w > 0.0f)
                {
                    _1385 = clamp(_1470.xyz / _1470.w.xxx, 0.0f.xxx, 1.0f.xxx);
                }
                else
                {
                    _1385 = 0.0f.xxx;
                }
                float _1497;
                if (_1385.x <= 0.003130800090730190277099609375f)
                {
                    _1497 = 12.9200000762939453125f * _1385.x;
                }
                else
                {
                    _1497 = (1.05499994754791259765625f * pow(_1385.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _1509;
                if (_1385.y <= 0.003130800090730190277099609375f)
                {
                    _1509 = 12.9200000762939453125f * _1385.y;
                }
                else
                {
                    _1509 = (1.05499994754791259765625f * pow(_1385.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _1521;
                if (_1385.z <= 0.003130800090730190277099609375f)
                {
                    _1521 = 12.9200000762939453125f * _1385.z;
                }
                else
                {
                    _1521 = (1.05499994754791259765625f * pow(_1385.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                _1384 = dot(float3(_1497, _1509, _1521), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _1470.w;
            }
            if (draw_flags.z == 3.0f)
            {
                _1383 = true;
            }
            else
            {
                _1383 = draw_flags.z == 4.0f;
            }
            if (_1383)
            {
                _1383 = true;
            }
            else
            {
                _1383 = draw_flags.z == 6.0f;
            }
            if (_1383)
            {
                _1384 = 1.0f - _1384;
            }
            _1300 = _1384;
        }
        else
        {
            _1300 = 1.0f;
        }
        float4 _1315 = _1299;
        float3 _1330 = (_1315.xyz * _1590.xyz) + ((_1315.w.xxx - _1315.xyz) * _1591);
        float4 _1639 = _1315;
        _1639.x = _1330.x;
        _1639.y = _1330.y;
        _1639.z = _1330.z;
        float4 _1339 = _1639 * _1590.w;
        _1299 = _1339;
        float4 _1301 = (_1339 * _1300) * float4(draw_tint.xyz * draw_tint.w, draw_tint.w);
        bool _1302;
        if (draw_sources.w != 0.0f)
        {
            _1302 = _1301.w > 0.0f;
        }
        else
        {
            _1302 = false;
        }
        if (_1302)
        {
            float3 _1370 = clamp(_1301.xyz / _1301.w.xxx, 0.0f.xxx, 1.0f.xxx);
            float _1535 = _1370.x;
            float _1542;
            if (_1535 <= 0.003130800090730190277099609375f)
            {
                _1542 = 12.9200000762939453125f * _1535;
            }
            else
            {
                _1542 = (1.05499994754791259765625f * pow(_1535, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _1537 = _1370.y;
            float _1554;
            if (_1537 <= 0.003130800090730190277099609375f)
            {
                _1554 = 12.9200000762939453125f * _1537;
            }
            else
            {
                _1554 = (1.05499994754791259765625f * pow(_1537, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _1539 = _1370.z;
            float _1566;
            if (_1539 <= 0.003130800090730190277099609375f)
            {
                _1566 = 12.9200000762939453125f * _1539;
            }
            else
            {
                _1566 = (1.05499994754791259765625f * pow(_1539, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float4 _1372 = _1301;
            float3 _1374 = float3(_1542, _1554, _1566) * _1372.w;
            float4 _1645 = _1372;
            _1645.x = _1374.x;
            _1645.y = _1374.y;
            _1645.z = _1374.z;
            _1301 = _1645;
        }
        entryPointParam_colorGradeFragment = _1301;
        break;
    } while(false);
}

SPIRV_Cross_Output main(SPIRV_Cross_Input stage_input)
{
    input_texcoord = stage_input.input_texcoord;
    input_maskcoord = stage_input.input_maskcoord;
    input_lightColor = stage_input.input_lightColor;
    input_darkColor = stage_input.input_darkColor;
    frag_main();
    SPIRV_Cross_Output stage_output;
    stage_output.entryPointParam_colorGradeFragment = entryPointParam_colorGradeFragment;
    return stage_output;
}
