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
        float2 _822;
        if (draw_sources.x != 0.0f)
        {
            _822 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
        }
        else
        {
            _822 = input_texcoord;
        }
        float4 _846 = image.Sample(_image_sampler, _822);
        if (!(draw_flags.y != 0.0f))
        {
            float4 _851 = _846;
            float3 _855 = _851.xyz * _851.w;
            float4 _1744 = _851;
            _1744.x = _855.x;
            _1744.y = _855.y;
            _1744.z = _855.z;
            _846 = _1744;
        }
        float4 c;
        if (colorGrade_bloomIntensity > 0.0f)
        {
            float2 _889;
            if (draw_sources.y != 0.0f)
            {
                _889 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
            }
            else
            {
                _889 = input_texcoord;
            }
            float4 _910 = maskImage.Sample(_maskImage_sampler, _889);
            if (!(draw_flags.w != 0.0f))
            {
                float4 _915 = _910;
                float3 _919 = _915.xyz * _915.w;
                float4 _1750 = _915;
                _1750.x = _919.x;
                _1750.y = _919.y;
                _1750.z = _919.z;
                _910 = _1750;
            }
            float3 _871 = max(_910.xyz, 0.0f.xxx) * colorGrade_bloomIntensity;
            c = float4(_846.xyz + _871, max(_846.w, clamp(max(_871.x, max(_871.y, _871.z)), 0.0f, 1.0f)));
        }
        else
        {
            c = _846;
        }
        bool toneMapped = colorGrade_toneMap > 0.5f;
        float4 _225 = c;
        if (_225.w <= 0.0f)
        {
            if (toneMapped)
            {
                c = 0.0f.xxxx;
            }
            float2 _1716 = input_maskcoord;
            float4 _1717 = input_lightColor;
            float3 _1718 = input_darkColor;
            float4 _928 = c;
            float _929;
            if (draw_flags.z != 0.0f)
            {
                float2 _1078;
                if (draw_sources.y != 0.0f)
                {
                    _1078 = float2(_1716.x, 1.0f - _1716.y);
                }
                else
                {
                    _1078 = _1716;
                }
                float4 _1099 = maskImage.Sample(_maskImage_sampler, _1078);
                if (!(draw_flags.w != 0.0f))
                {
                    float4 _1104 = _1099;
                    float3 _1108 = _1104.xyz * _1104.w;
                    float4 _1756 = _1104;
                    _1756.x = _1108.x;
                    _1756.y = _1108.y;
                    _1756.z = _1108.z;
                    _1099 = _1756;
                }
                bool _1012;
                if (draw_flags.z == 2.0f)
                {
                    _1012 = true;
                }
                else
                {
                    _1012 = draw_flags.z == 4.0f;
                }
                float _1013;
                if (_1012)
                {
                    _1013 = dot(_1099.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
                }
                else
                {
                    _1013 = _1099.w;
                }
                if (draw_flags.z == 5.0f)
                {
                    _1012 = true;
                }
                else
                {
                    _1012 = draw_flags.z == 6.0f;
                }
                if (_1012)
                {
                    float3 _1014;
                    if (_1099.w > 0.0f)
                    {
                        _1014 = clamp(_1099.xyz / _1099.w.xxx, 0.0f.xxx, 1.0f.xxx);
                    }
                    else
                    {
                        _1014 = 0.0f.xxx;
                    }
                    float _1126;
                    if (_1014.x <= 0.003130800090730190277099609375f)
                    {
                        _1126 = 12.9200000762939453125f * _1014.x;
                    }
                    else
                    {
                        _1126 = (1.05499994754791259765625f * pow(_1014.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                    }
                    float _1138;
                    if (_1014.y <= 0.003130800090730190277099609375f)
                    {
                        _1138 = 12.9200000762939453125f * _1014.y;
                    }
                    else
                    {
                        _1138 = (1.05499994754791259765625f * pow(_1014.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                    }
                    float _1150;
                    if (_1014.z <= 0.003130800090730190277099609375f)
                    {
                        _1150 = 12.9200000762939453125f * _1014.z;
                    }
                    else
                    {
                        _1150 = (1.05499994754791259765625f * pow(_1014.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                    }
                    _1013 = dot(float3(_1126, _1138, _1150), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _1099.w;
                }
                if (draw_flags.z == 3.0f)
                {
                    _1012 = true;
                }
                else
                {
                    _1012 = draw_flags.z == 4.0f;
                }
                if (_1012)
                {
                    _1012 = true;
                }
                else
                {
                    _1012 = draw_flags.z == 6.0f;
                }
                if (_1012)
                {
                    _1013 = 1.0f - _1013;
                }
                _929 = _1013;
            }
            else
            {
                _929 = 1.0f;
            }
            float4 _944 = _928;
            float3 _959 = (_944.xyz * _1717.xyz) + ((_944.w.xxx - _944.xyz) * _1718);
            float4 _1762 = _944;
            _1762.x = _959.x;
            _1762.y = _959.y;
            _1762.z = _959.z;
            float4 _968 = _1762 * _1717.w;
            _928 = _968;
            float4 _930 = (_968 * _929) * float4(draw_tint.xyz * draw_tint.w, draw_tint.w);
            bool _931;
            if (draw_sources.w != 0.0f)
            {
                _931 = _930.w > 0.0f;
            }
            else
            {
                _931 = false;
            }
            if (_931)
            {
                float3 _999 = clamp(_930.xyz / _930.w.xxx, 0.0f.xxx, 1.0f.xxx);
                float _1164 = _999.x;
                float _1171;
                if (_1164 <= 0.003130800090730190277099609375f)
                {
                    _1171 = 12.9200000762939453125f * _1164;
                }
                else
                {
                    _1171 = (1.05499994754791259765625f * pow(_1164, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _1166 = _999.y;
                float _1183;
                if (_1166 <= 0.003130800090730190277099609375f)
                {
                    _1183 = 12.9200000762939453125f * _1166;
                }
                else
                {
                    _1183 = (1.05499994754791259765625f * pow(_1166, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _1168 = _999.z;
                float _1195;
                if (_1168 <= 0.003130800090730190277099609375f)
                {
                    _1195 = 12.9200000762939453125f * _1168;
                }
                else
                {
                    _1195 = (1.05499994754791259765625f * pow(_1168, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float4 _1001 = _930;
                float3 _1003 = float3(_1171, _1183, _1195) * _1001.w;
                float4 _1768 = _1001;
                _1768.x = _1003.x;
                _1768.y = _1003.y;
                _1768.z = _1003.z;
                _930 = _1768;
            }
            entryPointParam_colorGradeFragment = _930;
            break;
        }
        float3 straight_1 = c.xyz / _225.w.xxx;
        float3 straight;
        if (toneMapped)
        {
            float3 _516 = max(straight_1, 0.0f.xxx) * colorGrade_exposure;
            float3 _1207;
            if (colorGrade_curve > 2.5f)
            {
                float3 _1260 = clamp(log2(max(float3(dot(_516, float3(0.842479050159454345703125f, 0.0784336030483245849609375f, 0.079223744571208953857421875f)), dot(_516, float3(0.0423282422125339508056640625f, 0.87846863269805908203125f, 0.07916612923145294189453125f)), dot(_516, float3(0.0423756539821624755859375f, 0.0784336030483245849609375f, 0.8791429996490478515625f))), 1.0000000133514319600180897396058e-10f.xxx)), (-12.47393035888671875f).xxx, 4.026069164276123046875f.xxx) + 12.47393035888671875f.xxx;
                float3 _1262 = _1260 * 0.060606062412261962890625f.xxx;
                float3 _1739 = _1260 * _1260;
                float3 _1263 = 0.0036730947904288768768310546875f.xxx * _1739;
                float3 _1264 = 1.3491625395545270293951034545898e-05f.xxx * (_1739 * _1739);
                float3 _1280 = (((((((_1264 * 15.5f) * _1263) - ((_1264 * 40.1399993896484375f) * _1262)) + (_1264 * 31.95999908447265625f)) - ((_1263 * 6.868000030517578125f) * _1262)) + (_1263 * 0.4298000037670135498046875f)) + (_1262 * 0.119099996984004974365234375f)) - 0.002319999970495700836181640625f.xxx;
                _1207 = pow(clamp(float3(dot(_1280, float3(1.19687902927398681640625f, -0.0980208814144134521484375f, -0.099029742181301116943359375f)), dot(_1280, float3(-0.0528968535363674163818359375f, 1.1519031524658203125f, -0.098961174488067626953125f)), dot(_1280, float3(-0.0529716350138187408447265625f, -0.098043449223041534423828125f, 1.1510736942291259765625f))), 0.0f.xxx, 1.0f.xxx), 2.2000000476837158203125f.xxx);
            }
            else
            {
                if (colorGrade_curve > 1.5f)
                {
                    _1207 = clamp((_516 * ((_516 * 2.5099999904632568359375f) + 0.02999999932944774627685546875f.xxx)) / ((_516 * ((_516 * 2.4300000667572021484375f) + 0.589999973773956298828125f.xxx)) + 0.14000000059604644775390625f.xxx), 0.0f.xxx, 1.0f.xxx);
                }
                else
                {
                    if (colorGrade_curve > 0.5f)
                    {
                        float _1231 = dot(_516, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
                        _1207 = clamp(_516 * ((_1231 / (1.0f + (_1231 * 0.550000011920928955078125f))) / max(_1231, 9.9999997473787516355514526367188e-06f)), 0.0f.xxx, 1.0f.xxx);
                    }
                    else
                    {
                        _1207 = 1.0f.xxx - (1.0f.xxx / (1.0f.xxx + _516));
                    }
                }
            }
            straight = _1207;
        }
        else
        {
            straight = straight_1;
        }
        if (colorGrade_lutIntensity > 0.0f)
        {
            float3 _684 = clamp(straight, 0.0f.xxx, 1.0f.xxx);
            float3 _1287;
            if (colorGrade_lutSrgbInput > 0.5f)
            {
                float _1330 = _684.x;
                float _1337;
                if (_1330 <= 0.003130800090730190277099609375f)
                {
                    _1337 = 12.9200000762939453125f * _1330;
                }
                else
                {
                    _1337 = (1.05499994754791259765625f * pow(_1330, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _1332 = _684.y;
                float _1349;
                if (_1332 <= 0.003130800090730190277099609375f)
                {
                    _1349 = 12.9200000762939453125f * _1332;
                }
                else
                {
                    _1349 = (1.05499994754791259765625f * pow(_1332, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _1334 = _684.z;
                float _1361;
                if (_1334 <= 0.003130800090730190277099609375f)
                {
                    _1361 = 12.9200000762939453125f * _1334;
                }
                else
                {
                    _1361 = (1.05499994754791259765625f * pow(_1334, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                _1287 = float3(_1337, _1349, _1361);
            }
            else
            {
                _1287 = _684;
            }
            float _1295 = colorGrade_lutSize - 1.0f;
            float _1298 = _1287.z * _1295;
            float _1299 = floor(_1298);
            float _1308 = (0.5f + (_1287.x * _1295)) / (colorGrade_lutSize * colorGrade_lutSize);
            float _1313 = (0.5f + (_1287.y * _1295)) / colorGrade_lutSize;
            float _1315 = (_1299 / colorGrade_lutSize) + _1308;
            float2 _1379;
            if (draw_sources.y != 0.0f)
            {
                _1379 = float2(_1315, 1.0f - _1313);
            }
            else
            {
                _1379 = float2(_1315, _1313);
            }
            float4 _1377 = maskImage.Sample(_maskImage_sampler, _1379);
            float _1320 = (min(_1299 + 1.0f, _1295) / colorGrade_lutSize) + _1308;
            float2 _1400;
            if (draw_sources.y != 0.0f)
            {
                _1400 = float2(_1320, 1.0f - _1313);
            }
            else
            {
                _1400 = float2(_1320, _1313);
            }
            straight = lerp(_684, lerp(_1377.xyz, maskImage.Sample(_maskImage_sampler, _1400).xyz, (_1298 - _1299).xxx), colorGrade_lutIntensity.xxx);
        }
        if (colorGrade_vignetteIntensity > 0.0f)
        {
            float2 _1420 = (input_texcoord - 0.5f.xx) * 2.0f;
            _1420.x = _1420.x * colorGrade_vignetteRoundness;
            straight = lerp(straight, colorGrade_vignetteColor, clamp(smoothstep(1.0f - colorGrade_vignetteSmoothness, 1.4500000476837158203125f, length(_1420)) * colorGrade_vignetteIntensity, 0.0f, 1.0f).xxx);
        }
        float2 _1722 = input_maskcoord;
        float4 _1723 = input_lightColor;
        float3 _1724 = input_darkColor;
        float4 _1432 = float4(straight * _225.w, _225.w);
        float _1433;
        if (draw_flags.z != 0.0f)
        {
            float2 _1582;
            if (draw_sources.y != 0.0f)
            {
                _1582 = float2(_1722.x, 1.0f - _1722.y);
            }
            else
            {
                _1582 = _1722;
            }
            float4 _1603 = maskImage.Sample(_maskImage_sampler, _1582);
            if (!(draw_flags.w != 0.0f))
            {
                float4 _1608 = _1603;
                float3 _1612 = _1608.xyz * _1608.w;
                float4 _1777 = _1608;
                _1777.x = _1612.x;
                _1777.y = _1612.y;
                _1777.z = _1612.z;
                _1603 = _1777;
            }
            bool _1516;
            if (draw_flags.z == 2.0f)
            {
                _1516 = true;
            }
            else
            {
                _1516 = draw_flags.z == 4.0f;
            }
            float _1517;
            if (_1516)
            {
                _1517 = dot(_1603.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
            }
            else
            {
                _1517 = _1603.w;
            }
            if (draw_flags.z == 5.0f)
            {
                _1516 = true;
            }
            else
            {
                _1516 = draw_flags.z == 6.0f;
            }
            if (_1516)
            {
                float3 _1518;
                if (_1603.w > 0.0f)
                {
                    _1518 = clamp(_1603.xyz / _1603.w.xxx, 0.0f.xxx, 1.0f.xxx);
                }
                else
                {
                    _1518 = 0.0f.xxx;
                }
                float _1630;
                if (_1518.x <= 0.003130800090730190277099609375f)
                {
                    _1630 = 12.9200000762939453125f * _1518.x;
                }
                else
                {
                    _1630 = (1.05499994754791259765625f * pow(_1518.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _1642;
                if (_1518.y <= 0.003130800090730190277099609375f)
                {
                    _1642 = 12.9200000762939453125f * _1518.y;
                }
                else
                {
                    _1642 = (1.05499994754791259765625f * pow(_1518.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _1654;
                if (_1518.z <= 0.003130800090730190277099609375f)
                {
                    _1654 = 12.9200000762939453125f * _1518.z;
                }
                else
                {
                    _1654 = (1.05499994754791259765625f * pow(_1518.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                _1517 = dot(float3(_1630, _1642, _1654), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _1603.w;
            }
            if (draw_flags.z == 3.0f)
            {
                _1516 = true;
            }
            else
            {
                _1516 = draw_flags.z == 4.0f;
            }
            if (_1516)
            {
                _1516 = true;
            }
            else
            {
                _1516 = draw_flags.z == 6.0f;
            }
            if (_1516)
            {
                _1517 = 1.0f - _1517;
            }
            _1433 = _1517;
        }
        else
        {
            _1433 = 1.0f;
        }
        float4 _1448 = _1432;
        float3 _1463 = (_1448.xyz * _1723.xyz) + ((_1448.w.xxx - _1448.xyz) * _1724);
        float4 _1783 = _1448;
        _1783.x = _1463.x;
        _1783.y = _1463.y;
        _1783.z = _1463.z;
        float4 _1472 = _1783 * _1723.w;
        _1432 = _1472;
        float4 _1434 = (_1472 * _1433) * float4(draw_tint.xyz * draw_tint.w, draw_tint.w);
        bool _1435;
        if (draw_sources.w != 0.0f)
        {
            _1435 = _1434.w > 0.0f;
        }
        else
        {
            _1435 = false;
        }
        if (_1435)
        {
            float3 _1503 = clamp(_1434.xyz / _1434.w.xxx, 0.0f.xxx, 1.0f.xxx);
            float _1668 = _1503.x;
            float _1675;
            if (_1668 <= 0.003130800090730190277099609375f)
            {
                _1675 = 12.9200000762939453125f * _1668;
            }
            else
            {
                _1675 = (1.05499994754791259765625f * pow(_1668, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _1670 = _1503.y;
            float _1687;
            if (_1670 <= 0.003130800090730190277099609375f)
            {
                _1687 = 12.9200000762939453125f * _1670;
            }
            else
            {
                _1687 = (1.05499994754791259765625f * pow(_1670, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _1672 = _1503.z;
            float _1699;
            if (_1672 <= 0.003130800090730190277099609375f)
            {
                _1699 = 12.9200000762939453125f * _1672;
            }
            else
            {
                _1699 = (1.05499994754791259765625f * pow(_1672, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float4 _1505 = _1434;
            float3 _1507 = float3(_1675, _1687, _1699) * _1505.w;
            float4 _1789 = _1505;
            _1789.x = _1507.x;
            _1789.y = _1507.y;
            _1789.z = _1507.z;
            _1434 = _1789;
        }
        entryPointParam_colorGradeFragment = _1434;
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
