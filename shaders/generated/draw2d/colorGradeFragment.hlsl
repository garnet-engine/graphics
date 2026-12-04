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
        float2 _692;
        if (draw_sources.x != 0.0f)
        {
            _692 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
        }
        else
        {
            _692 = input_texcoord;
        }
        float4 _716 = image.Sample(_image_sampler, _692);
        if (!(draw_flags.y != 0.0f))
        {
            float4 _721 = _716;
            float3 _725 = _721.xyz * _721.w;
            float4 _1497 = _721;
            _1497.x = _725.x;
            _1497.y = _725.y;
            _1497.z = _725.z;
            _716 = _1497;
        }
        bool toneMapped = colorGrade_toneMap > 0.5f;
        if (_716.w <= 0.0f)
        {
            float4 _13;
            if (toneMapped)
            {
                _13 = 0.0f.xxxx;
            }
            else
            {
                _13 = _716;
            }
            float2 _1480 = input_maskcoord;
            float4 _1481 = input_lightColor;
            float3 _1482 = input_darkColor;
            float4 _734 = _13;
            float _735;
            if (draw_flags.z != 0.0f)
            {
                float2 _884;
                if (draw_sources.y != 0.0f)
                {
                    _884 = float2(_1480.x, 1.0f - _1480.y);
                }
                else
                {
                    _884 = _1480;
                }
                float4 _905 = maskImage.Sample(_maskImage_sampler, _884);
                if (!(draw_flags.w != 0.0f))
                {
                    float4 _910 = _905;
                    float3 _914 = _910.xyz * _910.w;
                    float4 _1503 = _910;
                    _1503.x = _914.x;
                    _1503.y = _914.y;
                    _1503.z = _914.z;
                    _905 = _1503;
                }
                bool _818;
                if (draw_flags.z == 2.0f)
                {
                    _818 = true;
                }
                else
                {
                    _818 = draw_flags.z == 4.0f;
                }
                float _819;
                if (_818)
                {
                    _819 = dot(_905.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
                }
                else
                {
                    _819 = _905.w;
                }
                if (draw_flags.z == 5.0f)
                {
                    _818 = true;
                }
                else
                {
                    _818 = draw_flags.z == 6.0f;
                }
                if (_818)
                {
                    float3 _820;
                    if (_905.w > 0.0f)
                    {
                        _820 = clamp(_905.xyz / _905.w.xxx, 0.0f.xxx, 1.0f.xxx);
                    }
                    else
                    {
                        _820 = 0.0f.xxx;
                    }
                    float _932;
                    if (_820.x <= 0.003130800090730190277099609375f)
                    {
                        _932 = 12.9200000762939453125f * _820.x;
                    }
                    else
                    {
                        _932 = (1.05499994754791259765625f * pow(_820.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                    }
                    float _944;
                    if (_820.y <= 0.003130800090730190277099609375f)
                    {
                        _944 = 12.9200000762939453125f * _820.y;
                    }
                    else
                    {
                        _944 = (1.05499994754791259765625f * pow(_820.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                    }
                    float _956;
                    if (_820.z <= 0.003130800090730190277099609375f)
                    {
                        _956 = 12.9200000762939453125f * _820.z;
                    }
                    else
                    {
                        _956 = (1.05499994754791259765625f * pow(_820.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                    }
                    _819 = dot(float3(_932, _944, _956), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _905.w;
                }
                if (draw_flags.z == 3.0f)
                {
                    _818 = true;
                }
                else
                {
                    _818 = draw_flags.z == 4.0f;
                }
                if (_818)
                {
                    _818 = true;
                }
                else
                {
                    _818 = draw_flags.z == 6.0f;
                }
                if (_818)
                {
                    _819 = 1.0f - _819;
                }
                _735 = _819;
            }
            else
            {
                _735 = 1.0f;
            }
            float4 _750 = _734;
            float3 _765 = (_750.xyz * _1481.xyz) + ((_750.w.xxx - _750.xyz) * _1482);
            float4 _1509 = _750;
            _1509.x = _765.x;
            _1509.y = _765.y;
            _1509.z = _765.z;
            float4 _774 = _1509 * _1481.w;
            _734 = _774;
            float4 _736 = (_774 * _735) * float4(draw_tint.xyz * draw_tint.w, draw_tint.w);
            bool _737;
            if (draw_sources.w != 0.0f)
            {
                _737 = _736.w > 0.0f;
            }
            else
            {
                _737 = false;
            }
            if (_737)
            {
                float3 _805 = clamp(_736.xyz / _736.w.xxx, 0.0f.xxx, 1.0f.xxx);
                float _970 = _805.x;
                float _977;
                if (_970 <= 0.003130800090730190277099609375f)
                {
                    _977 = 12.9200000762939453125f * _970;
                }
                else
                {
                    _977 = (1.05499994754791259765625f * pow(_970, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _972 = _805.y;
                float _989;
                if (_972 <= 0.003130800090730190277099609375f)
                {
                    _989 = 12.9200000762939453125f * _972;
                }
                else
                {
                    _989 = (1.05499994754791259765625f * pow(_972, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _974 = _805.z;
                float _1001;
                if (_974 <= 0.003130800090730190277099609375f)
                {
                    _1001 = 12.9200000762939453125f * _974;
                }
                else
                {
                    _1001 = (1.05499994754791259765625f * pow(_974, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float4 _807 = _736;
                float3 _809 = float3(_977, _989, _1001) * _807.w;
                float4 _1515 = _807;
                _1515.x = _809.x;
                _1515.y = _809.y;
                _1515.z = _809.z;
                _736 = _1515;
            }
            entryPointParam_colorGradeFragment = _736;
            break;
        }
        float3 straight_1 = _716.xyz / _716.w.xxx;
        float3 straight;
        if (toneMapped)
        {
            float3 _477 = max(straight_1, 0.0f.xxx) * colorGrade_exposure;
            float3 _1013;
            if (colorGrade_curve > 1.5f)
            {
                _1013 = clamp((_477 * ((_477 * 2.5099999904632568359375f) + 0.02999999932944774627685546875f.xxx)) / ((_477 * ((_477 * 2.4300000667572021484375f) + 0.589999973773956298828125f.xxx)) + 0.14000000059604644775390625f.xxx), 0.0f.xxx, 1.0f.xxx);
            }
            else
            {
                if (colorGrade_curve > 0.5f)
                {
                    float _1033 = dot(_477, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
                    _1013 = clamp(_477 * ((_1033 / (1.0f + (_1033 * 0.550000011920928955078125f))) / max(_1033, 9.9999997473787516355514526367188e-06f)), 0.0f.xxx, 1.0f.xxx);
                }
                else
                {
                    _1013 = 1.0f.xxx - (1.0f.xxx / (1.0f.xxx + _477));
                }
            }
            straight = _1013;
        }
        else
        {
            straight = straight_1;
        }
        if (colorGrade_lutIntensity > 0.0f)
        {
            float3 _554 = clamp(straight, 0.0f.xxx, 1.0f.xxx);
            float3 _1051;
            if (colorGrade_lutSrgbInput > 0.5f)
            {
                float _1094 = _554.x;
                float _1101;
                if (_1094 <= 0.003130800090730190277099609375f)
                {
                    _1101 = 12.9200000762939453125f * _1094;
                }
                else
                {
                    _1101 = (1.05499994754791259765625f * pow(_1094, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _1096 = _554.y;
                float _1113;
                if (_1096 <= 0.003130800090730190277099609375f)
                {
                    _1113 = 12.9200000762939453125f * _1096;
                }
                else
                {
                    _1113 = (1.05499994754791259765625f * pow(_1096, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _1098 = _554.z;
                float _1125;
                if (_1098 <= 0.003130800090730190277099609375f)
                {
                    _1125 = 12.9200000762939453125f * _1098;
                }
                else
                {
                    _1125 = (1.05499994754791259765625f * pow(_1098, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                _1051 = float3(_1101, _1113, _1125);
            }
            else
            {
                _1051 = _554;
            }
            float _1059 = colorGrade_lutSize - 1.0f;
            float _1062 = _1051.z * _1059;
            float _1063 = floor(_1062);
            float _1072 = (0.5f + (_1051.x * _1059)) / (colorGrade_lutSize * colorGrade_lutSize);
            float _1077 = (0.5f + (_1051.y * _1059)) / colorGrade_lutSize;
            float _1079 = (_1063 / colorGrade_lutSize) + _1072;
            float2 _1143;
            if (draw_sources.y != 0.0f)
            {
                _1143 = float2(_1079, 1.0f - _1077);
            }
            else
            {
                _1143 = float2(_1079, _1077);
            }
            float4 _1141 = maskImage.Sample(_maskImage_sampler, _1143);
            float _1084 = (min(_1063 + 1.0f, _1059) / colorGrade_lutSize) + _1072;
            float2 _1164;
            if (draw_sources.y != 0.0f)
            {
                _1164 = float2(_1084, 1.0f - _1077);
            }
            else
            {
                _1164 = float2(_1084, _1077);
            }
            straight = lerp(_554, lerp(_1141.xyz, maskImage.Sample(_maskImage_sampler, _1164).xyz, (_1062 - _1063).xxx), colorGrade_lutIntensity.xxx);
        }
        if (colorGrade_vignetteIntensity > 0.0f)
        {
            float2 _1184 = (input_texcoord - 0.5f.xx) * 2.0f;
            _1184.x = _1184.x * colorGrade_vignetteRoundness;
            straight = lerp(straight, colorGrade_vignetteColor, clamp(smoothstep(1.0f - colorGrade_vignetteSmoothness, 1.4500000476837158203125f, length(_1184)) * colorGrade_vignetteIntensity, 0.0f, 1.0f).xxx);
        }
        float2 _1486 = input_maskcoord;
        float4 _1487 = input_lightColor;
        float3 _1488 = input_darkColor;
        float4 _1196 = float4(straight * _716.w, _716.w);
        float _1197;
        if (draw_flags.z != 0.0f)
        {
            float2 _1346;
            if (draw_sources.y != 0.0f)
            {
                _1346 = float2(_1486.x, 1.0f - _1486.y);
            }
            else
            {
                _1346 = _1486;
            }
            float4 _1367 = maskImage.Sample(_maskImage_sampler, _1346);
            if (!(draw_flags.w != 0.0f))
            {
                float4 _1372 = _1367;
                float3 _1376 = _1372.xyz * _1372.w;
                float4 _1524 = _1372;
                _1524.x = _1376.x;
                _1524.y = _1376.y;
                _1524.z = _1376.z;
                _1367 = _1524;
            }
            bool _1280;
            if (draw_flags.z == 2.0f)
            {
                _1280 = true;
            }
            else
            {
                _1280 = draw_flags.z == 4.0f;
            }
            float _1281;
            if (_1280)
            {
                _1281 = dot(_1367.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
            }
            else
            {
                _1281 = _1367.w;
            }
            if (draw_flags.z == 5.0f)
            {
                _1280 = true;
            }
            else
            {
                _1280 = draw_flags.z == 6.0f;
            }
            if (_1280)
            {
                float3 _1282;
                if (_1367.w > 0.0f)
                {
                    _1282 = clamp(_1367.xyz / _1367.w.xxx, 0.0f.xxx, 1.0f.xxx);
                }
                else
                {
                    _1282 = 0.0f.xxx;
                }
                float _1394;
                if (_1282.x <= 0.003130800090730190277099609375f)
                {
                    _1394 = 12.9200000762939453125f * _1282.x;
                }
                else
                {
                    _1394 = (1.05499994754791259765625f * pow(_1282.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _1406;
                if (_1282.y <= 0.003130800090730190277099609375f)
                {
                    _1406 = 12.9200000762939453125f * _1282.y;
                }
                else
                {
                    _1406 = (1.05499994754791259765625f * pow(_1282.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _1418;
                if (_1282.z <= 0.003130800090730190277099609375f)
                {
                    _1418 = 12.9200000762939453125f * _1282.z;
                }
                else
                {
                    _1418 = (1.05499994754791259765625f * pow(_1282.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                _1281 = dot(float3(_1394, _1406, _1418), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _1367.w;
            }
            if (draw_flags.z == 3.0f)
            {
                _1280 = true;
            }
            else
            {
                _1280 = draw_flags.z == 4.0f;
            }
            if (_1280)
            {
                _1280 = true;
            }
            else
            {
                _1280 = draw_flags.z == 6.0f;
            }
            if (_1280)
            {
                _1281 = 1.0f - _1281;
            }
            _1197 = _1281;
        }
        else
        {
            _1197 = 1.0f;
        }
        float4 _1212 = _1196;
        float3 _1227 = (_1212.xyz * _1487.xyz) + ((_1212.w.xxx - _1212.xyz) * _1488);
        float4 _1530 = _1212;
        _1530.x = _1227.x;
        _1530.y = _1227.y;
        _1530.z = _1227.z;
        float4 _1236 = _1530 * _1487.w;
        _1196 = _1236;
        float4 _1198 = (_1236 * _1197) * float4(draw_tint.xyz * draw_tint.w, draw_tint.w);
        bool _1199;
        if (draw_sources.w != 0.0f)
        {
            _1199 = _1198.w > 0.0f;
        }
        else
        {
            _1199 = false;
        }
        if (_1199)
        {
            float3 _1267 = clamp(_1198.xyz / _1198.w.xxx, 0.0f.xxx, 1.0f.xxx);
            float _1432 = _1267.x;
            float _1439;
            if (_1432 <= 0.003130800090730190277099609375f)
            {
                _1439 = 12.9200000762939453125f * _1432;
            }
            else
            {
                _1439 = (1.05499994754791259765625f * pow(_1432, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _1434 = _1267.y;
            float _1451;
            if (_1434 <= 0.003130800090730190277099609375f)
            {
                _1451 = 12.9200000762939453125f * _1434;
            }
            else
            {
                _1451 = (1.05499994754791259765625f * pow(_1434, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _1436 = _1267.z;
            float _1463;
            if (_1436 <= 0.003130800090730190277099609375f)
            {
                _1463 = 12.9200000762939453125f * _1436;
            }
            else
            {
                _1463 = (1.05499994754791259765625f * pow(_1436, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float4 _1269 = _1198;
            float3 _1271 = float3(_1439, _1451, _1463) * _1269.w;
            float4 _1536 = _1269;
            _1536.x = _1271.x;
            _1536.y = _1271.y;
            _1536.z = _1271.z;
            _1198 = _1536;
        }
        entryPointParam_colorGradeFragment = _1198;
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
