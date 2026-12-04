#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

struct Draw2D_std140
{
    float4x4 transform;
    float4 region;
    float4 tint;
    float4 flags;
    float4 sources;
    float4 target;
};

struct ColorGradeParams_std140
{
    float toneMap;
    float exposure;
    float curve;
    float lutIntensity;
    float lutSize;
    float lutSrgbInput;
    float vignetteIntensity;
    float vignetteSmoothness;
    packed_float3 vignetteColor;
    float vignetteRoundness;
};

struct colorGradeFragment_out
{
    float4 entryPointParam_colorGradeFragment [[color(0)]];
};

struct colorGradeFragment_in
{
    float2 input_texcoord [[user(locn0)]];
    float2 input_maskcoord [[user(locn1)]];
    float4 input_lightColor [[user(locn3)]];
    float3 input_darkColor [[user(locn4)]];
};

fragment colorGradeFragment_out colorGradeFragment(colorGradeFragment_in in [[stage_in]], constant Draw2D_std140& draw [[buffer(2)]], constant ColorGradeParams_std140& colorGrade [[buffer(4)]], texture2d<float> image [[texture(0)]], texture2d<float> maskImage [[texture(1)]], sampler imageSmplr [[sampler(0)]], sampler maskImageSmplr [[sampler(1)]])
{
    colorGradeFragment_out out = {};
    do
    {
        float2 _692;
        if (draw.sources.x != 0.0)
        {
            _692 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
        }
        else
        {
            _692 = in.input_texcoord;
        }
        float4 _716 = image.sample(imageSmplr, _692);
        if (!(draw.flags.y != 0.0))
        {
            float4 _721 = _716;
            float3 _725 = _721.xyz * _721.w;
            float4 _1497 = _721;
            _1497.x = _725.x;
            _1497.y = _725.y;
            _1497.z = _725.z;
            _716 = _1497;
        }
        bool toneMapped = colorGrade.toneMap > 0.5;
        if (_716.w <= 0.0)
        {
            float4 _13;
            if (toneMapped)
            {
                _13 = float4(0.0);
            }
            else
            {
                _13 = _716;
            }
            float2 _1480 = in.input_maskcoord;
            float4 _1481 = in.input_lightColor;
            float3 _1482 = in.input_darkColor;
            float4 _734 = _13;
            float _735;
            if (draw.flags.z != 0.0)
            {
                float2 _884;
                if (draw.sources.y != 0.0)
                {
                    _884 = float2(_1480.x, 1.0 - _1480.y);
                }
                else
                {
                    _884 = _1480;
                }
                float4 _905 = maskImage.sample(maskImageSmplr, _884);
                if (!(draw.flags.w != 0.0))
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
                if (draw.flags.z == 2.0)
                {
                    _818 = true;
                }
                else
                {
                    _818 = draw.flags.z == 4.0;
                }
                float _819;
                if (_818)
                {
                    _819 = dot(_905.xyz, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
                }
                else
                {
                    _819 = _905.w;
                }
                if (draw.flags.z == 5.0)
                {
                    _818 = true;
                }
                else
                {
                    _818 = draw.flags.z == 6.0;
                }
                if (_818)
                {
                    float3 _820;
                    if (_905.w > 0.0)
                    {
                        _820 = fast::clamp(_905.xyz / float3(_905.w), float3(0.0), float3(1.0));
                    }
                    else
                    {
                        _820 = float3(0.0);
                    }
                    float _932;
                    if (_820.x <= 0.003130800090730190277099609375)
                    {
                        _932 = 12.9200000762939453125 * _820.x;
                    }
                    else
                    {
                        _932 = (1.05499994754791259765625 * powr(_820.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                    }
                    float _944;
                    if (_820.y <= 0.003130800090730190277099609375)
                    {
                        _944 = 12.9200000762939453125 * _820.y;
                    }
                    else
                    {
                        _944 = (1.05499994754791259765625 * powr(_820.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                    }
                    float _956;
                    if (_820.z <= 0.003130800090730190277099609375)
                    {
                        _956 = 12.9200000762939453125 * _820.z;
                    }
                    else
                    {
                        _956 = (1.05499994754791259765625 * powr(_820.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                    }
                    _819 = dot(float3(_932, _944, _956), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _905.w;
                }
                if (draw.flags.z == 3.0)
                {
                    _818 = true;
                }
                else
                {
                    _818 = draw.flags.z == 4.0;
                }
                if (_818)
                {
                    _818 = true;
                }
                else
                {
                    _818 = draw.flags.z == 6.0;
                }
                if (_818)
                {
                    _819 = 1.0 - _819;
                }
                _735 = _819;
            }
            else
            {
                _735 = 1.0;
            }
            float4 _750 = _734;
            float3 _765 = (_750.xyz * _1481.xyz) + ((float3(_750.w) - _750.xyz) * _1482);
            float4 _1509 = _750;
            _1509.x = _765.x;
            _1509.y = _765.y;
            _1509.z = _765.z;
            float4 _774 = _1509 * _1481.w;
            _734 = _774;
            float4 _736 = (_774 * _735) * float4(draw.tint.xyz * draw.tint.w, draw.tint.w);
            bool _737;
            if (draw.sources.w != 0.0)
            {
                _737 = _736.w > 0.0;
            }
            else
            {
                _737 = false;
            }
            if (_737)
            {
                float3 _805 = fast::clamp(_736.xyz / float3(_736.w), float3(0.0), float3(1.0));
                float _970 = _805.x;
                float _977;
                if (_970 <= 0.003130800090730190277099609375)
                {
                    _977 = 12.9200000762939453125 * _970;
                }
                else
                {
                    _977 = (1.05499994754791259765625 * powr(_970, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _972 = _805.y;
                float _989;
                if (_972 <= 0.003130800090730190277099609375)
                {
                    _989 = 12.9200000762939453125 * _972;
                }
                else
                {
                    _989 = (1.05499994754791259765625 * powr(_972, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _974 = _805.z;
                float _1001;
                if (_974 <= 0.003130800090730190277099609375)
                {
                    _1001 = 12.9200000762939453125 * _974;
                }
                else
                {
                    _1001 = (1.05499994754791259765625 * powr(_974, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float4 _807 = _736;
                float3 _809 = float3(_977, _989, _1001) * _807.w;
                float4 _1515 = _807;
                _1515.x = _809.x;
                _1515.y = _809.y;
                _1515.z = _809.z;
                _736 = _1515;
            }
            out.entryPointParam_colorGradeFragment = _736;
            break;
        }
        float3 straight_1 = _716.xyz / float3(_716.w);
        float3 straight;
        if (toneMapped)
        {
            float3 _477 = precise::max(straight_1, float3(0.0)) * colorGrade.exposure;
            float3 _1013;
            if (colorGrade.curve > 1.5)
            {
                _1013 = fast::clamp((_477 * ((_477 * 2.5099999904632568359375) + float3(0.02999999932944774627685546875))) / ((_477 * ((_477 * 2.4300000667572021484375) + float3(0.589999973773956298828125))) + float3(0.14000000059604644775390625)), float3(0.0), float3(1.0));
            }
            else
            {
                if (colorGrade.curve > 0.5)
                {
                    float _1033 = dot(_477, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
                    _1013 = fast::clamp(_477 * ((_1033 / (1.0 + (_1033 * 0.550000011920928955078125))) / precise::max(_1033, 9.9999997473787516355514526367188e-06)), float3(0.0), float3(1.0));
                }
                else
                {
                    _1013 = float3(1.0) - (float3(1.0) / (float3(1.0) + _477));
                }
            }
            straight = _1013;
        }
        else
        {
            straight = straight_1;
        }
        if (colorGrade.lutIntensity > 0.0)
        {
            float3 _554 = fast::clamp(straight, float3(0.0), float3(1.0));
            float3 _1051;
            if (colorGrade.lutSrgbInput > 0.5)
            {
                float _1094 = _554.x;
                float _1101;
                if (_1094 <= 0.003130800090730190277099609375)
                {
                    _1101 = 12.9200000762939453125 * _1094;
                }
                else
                {
                    _1101 = (1.05499994754791259765625 * powr(_1094, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _1096 = _554.y;
                float _1113;
                if (_1096 <= 0.003130800090730190277099609375)
                {
                    _1113 = 12.9200000762939453125 * _1096;
                }
                else
                {
                    _1113 = (1.05499994754791259765625 * powr(_1096, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _1098 = _554.z;
                float _1125;
                if (_1098 <= 0.003130800090730190277099609375)
                {
                    _1125 = 12.9200000762939453125 * _1098;
                }
                else
                {
                    _1125 = (1.05499994754791259765625 * powr(_1098, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                _1051 = float3(_1101, _1113, _1125);
            }
            else
            {
                _1051 = _554;
            }
            float _1059 = colorGrade.lutSize - 1.0;
            float _1062 = _1051.z * _1059;
            float _1063 = floor(_1062);
            float _1072 = (0.5 + (_1051.x * _1059)) / (colorGrade.lutSize * colorGrade.lutSize);
            float _1077 = (0.5 + (_1051.y * _1059)) / colorGrade.lutSize;
            float _1079 = (_1063 / colorGrade.lutSize) + _1072;
            float2 _1143;
            if (draw.sources.y != 0.0)
            {
                _1143 = float2(_1079, 1.0 - _1077);
            }
            else
            {
                _1143 = float2(_1079, _1077);
            }
            float4 _1141 = maskImage.sample(maskImageSmplr, _1143);
            float _1084 = (precise::min(_1063 + 1.0, _1059) / colorGrade.lutSize) + _1072;
            float2 _1164;
            if (draw.sources.y != 0.0)
            {
                _1164 = float2(_1084, 1.0 - _1077);
            }
            else
            {
                _1164 = float2(_1084, _1077);
            }
            straight = mix(_554, mix(_1141.xyz, maskImage.sample(maskImageSmplr, _1164).xyz, float3(_1062 - _1063)), float3(colorGrade.lutIntensity));
        }
        if (colorGrade.vignetteIntensity > 0.0)
        {
            float2 _1184 = (in.input_texcoord - float2(0.5)) * 2.0;
            _1184.x = _1184.x * colorGrade.vignetteRoundness;
            straight = mix(straight, float3(colorGrade.vignetteColor), float3(fast::clamp(smoothstep(1.0 - colorGrade.vignetteSmoothness, 1.4500000476837158203125, length(_1184)) * colorGrade.vignetteIntensity, 0.0, 1.0)));
        }
        float2 _1486 = in.input_maskcoord;
        float4 _1487 = in.input_lightColor;
        float3 _1488 = in.input_darkColor;
        float4 _1196 = float4(straight * _716.w, _716.w);
        float _1197;
        if (draw.flags.z != 0.0)
        {
            float2 _1346;
            if (draw.sources.y != 0.0)
            {
                _1346 = float2(_1486.x, 1.0 - _1486.y);
            }
            else
            {
                _1346 = _1486;
            }
            float4 _1367 = maskImage.sample(maskImageSmplr, _1346);
            if (!(draw.flags.w != 0.0))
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
            if (draw.flags.z == 2.0)
            {
                _1280 = true;
            }
            else
            {
                _1280 = draw.flags.z == 4.0;
            }
            float _1281;
            if (_1280)
            {
                _1281 = dot(_1367.xyz, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
            }
            else
            {
                _1281 = _1367.w;
            }
            if (draw.flags.z == 5.0)
            {
                _1280 = true;
            }
            else
            {
                _1280 = draw.flags.z == 6.0;
            }
            if (_1280)
            {
                float3 _1282;
                if (_1367.w > 0.0)
                {
                    _1282 = fast::clamp(_1367.xyz / float3(_1367.w), float3(0.0), float3(1.0));
                }
                else
                {
                    _1282 = float3(0.0);
                }
                float _1394;
                if (_1282.x <= 0.003130800090730190277099609375)
                {
                    _1394 = 12.9200000762939453125 * _1282.x;
                }
                else
                {
                    _1394 = (1.05499994754791259765625 * powr(_1282.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _1406;
                if (_1282.y <= 0.003130800090730190277099609375)
                {
                    _1406 = 12.9200000762939453125 * _1282.y;
                }
                else
                {
                    _1406 = (1.05499994754791259765625 * powr(_1282.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _1418;
                if (_1282.z <= 0.003130800090730190277099609375)
                {
                    _1418 = 12.9200000762939453125 * _1282.z;
                }
                else
                {
                    _1418 = (1.05499994754791259765625 * powr(_1282.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                _1281 = dot(float3(_1394, _1406, _1418), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _1367.w;
            }
            if (draw.flags.z == 3.0)
            {
                _1280 = true;
            }
            else
            {
                _1280 = draw.flags.z == 4.0;
            }
            if (_1280)
            {
                _1280 = true;
            }
            else
            {
                _1280 = draw.flags.z == 6.0;
            }
            if (_1280)
            {
                _1281 = 1.0 - _1281;
            }
            _1197 = _1281;
        }
        else
        {
            _1197 = 1.0;
        }
        float4 _1212 = _1196;
        float3 _1227 = (_1212.xyz * _1487.xyz) + ((float3(_1212.w) - _1212.xyz) * _1488);
        float4 _1530 = _1212;
        _1530.x = _1227.x;
        _1530.y = _1227.y;
        _1530.z = _1227.z;
        float4 _1236 = _1530 * _1487.w;
        _1196 = _1236;
        float4 _1198 = (_1236 * _1197) * float4(draw.tint.xyz * draw.tint.w, draw.tint.w);
        bool _1199;
        if (draw.sources.w != 0.0)
        {
            _1199 = _1198.w > 0.0;
        }
        else
        {
            _1199 = false;
        }
        if (_1199)
        {
            float3 _1267 = fast::clamp(_1198.xyz / float3(_1198.w), float3(0.0), float3(1.0));
            float _1432 = _1267.x;
            float _1439;
            if (_1432 <= 0.003130800090730190277099609375)
            {
                _1439 = 12.9200000762939453125 * _1432;
            }
            else
            {
                _1439 = (1.05499994754791259765625 * powr(_1432, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _1434 = _1267.y;
            float _1451;
            if (_1434 <= 0.003130800090730190277099609375)
            {
                _1451 = 12.9200000762939453125 * _1434;
            }
            else
            {
                _1451 = (1.05499994754791259765625 * powr(_1434, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _1436 = _1267.z;
            float _1463;
            if (_1436 <= 0.003130800090730190277099609375)
            {
                _1463 = 12.9200000762939453125 * _1436;
            }
            else
            {
                _1463 = (1.05499994754791259765625 * powr(_1436, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float4 _1269 = _1198;
            float3 _1271 = float3(_1439, _1451, _1463) * _1269.w;
            float4 _1536 = _1269;
            _1536.x = _1271.x;
            _1536.y = _1271.y;
            _1536.z = _1271.z;
            _1198 = _1536;
        }
        out.entryPointParam_colorGradeFragment = _1198;
        break;
    } while(false);
    return out;
}

