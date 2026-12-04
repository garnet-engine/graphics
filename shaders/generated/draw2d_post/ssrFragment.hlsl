struct _Array_std140_vector_float_4_35
{
    float4 data[35];
};

struct _Array_std140_vector_float_4_4
{
    float4 data[4];
};

cbuffer Draw2D_std140 : register(b2, space0)
{
    column_major float4x4 draw_transform : packoffset(c0);
    float4 draw_region : packoffset(c4);
    float4 draw_tint : packoffset(c5);
    float4 draw_flags : packoffset(c6);
    float4 draw_sources : packoffset(c7);
    float4 draw_target : packoffset(c8);
    _Array_std140_vector_float_4_35 draw_g : packoffset(c9);
};

cbuffer SSRParams_std140 : register(b4, space0)
{
    _Array_std140_vector_float_4_4 ssr_viewProjection : packoffset(c0);
    _Array_std140_vector_float_4_4 ssr_inverseViewProjection : packoffset(c4);
    float3 ssr_eye : packoffset(c8);
    float ssr_maxSteps : packoffset(c8.w);
    float ssr_stepSize : packoffset(c9);
    float ssr_maxDistance : packoffset(c9.y);
    float ssr_thickness : packoffset(c9.z);
    float ssr_roughnessCutoff : packoffset(c9.w);
    float ssr_intensity : packoffset(c10);
    float ssr_edgeFade : packoffset(c10.y);
};

Texture2D<float4> image : register(t0, space0);
SamplerState _image_sampler : register(s0, space0);
Texture2D<float4> maskImage : register(t1, space0);
SamplerState _maskImage_sampler : register(s1, space0);

static float2 input_texcoord;
static float2 input_maskcoord;
static float4 input_lightColor;
static float3 input_darkColor;
static float4 entryPointParam_ssrFragment;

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
    float4 entryPointParam_ssrFragment : SV_Target0;
};

uint2 spvTextureSize(Texture2D<float4> Tex, uint Level, out uint Param)
{
    uint2 ret;
    Tex.GetDimensions(Level, ret.x, ret.y, Param);
    return ret;
}

void frag_main()
{
    float2 _967;
    if (draw_sources.x != 0.0f)
    {
        _967 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
    }
    else
    {
        _967 = input_texcoord;
    }
    float4 _991 = image.Sample(_image_sampler, _967);
    if (!(draw_flags.y != 0.0f))
    {
        float4 _996 = _991;
        float3 _1000 = _996.xyz * _996.w;
        float4 _1973 = _996;
        _1973.x = _1000.x;
        _1973.y = _1000.y;
        _1973.z = _1000.z;
        _991 = _1973;
    }
    float4 _1010;
    do
    {
        bool _1011;
        if (ssr_intensity <= 0.0f)
        {
            _1011 = true;
        }
        else
        {
            _1011 = _991.w <= 0.0f;
        }
        if (_1011)
        {
            _1010 = _991;
            break;
        }
        uint _1237_dummy_parameter;
        int2 _1036 = int2(uint2(spvTextureSize(maskImage, uint(0), _1237_dummy_parameter)));
        float2 _1261;
        if (draw_sources.y != 0.0f)
        {
            _1261 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
        }
        else
        {
            _1261 = input_texcoord;
        }
        float _1260 = dot(maskImage.Load(int3(int3(clamp(int2(floor(_1261 * float2(_1036))), int2(0, 0), _1036 - int2(1, 1)), 0).xy, 0)).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
        if (_1260 >= 0.99989998340606689453125f)
        {
            _1010 = _991;
            break;
        }
        float4x4 _1280 = transpose(float4x4(ssr_viewProjection.data[0], ssr_viewProjection.data[1], ssr_viewProjection.data[2], ssr_viewProjection.data[3]));
        float4x4 _1284 = transpose(float4x4(ssr_inverseViewProjection.data[0], ssr_inverseViewProjection.data[1], ssr_inverseViewProjection.data[2], ssr_inverseViewProjection.data[3]));
        float4 _1296 = mul(_1284, float4(float2((input_texcoord.x * 2.0f) - 1.0f, 1.0f - (input_texcoord.y * 2.0f)), _1260, 1.0f));
        float _1298 = _1296.w;
        float _1285;
        if (_1298 < 0.0f)
        {
            _1285 = -1.0f;
        }
        else
        {
            _1285 = 1.0f;
        }
        float3 _1308 = (_1296.xyz / max(abs(_1298), 9.9999999747524270787835121154785e-07f).xxx) * _1285;
        float3 _1310;
        do
        {
            float2 _1319 = 1.0f.xx / float2(_1036);
            float2 _1321 = float2(_1319.x, 0.0f);
            float2 _1322 = input_texcoord - _1321;
            float2 _1395;
            if (draw_sources.y != 0.0f)
            {
                _1395 = float2(_1322.x, 1.0f - _1322.y);
            }
            else
            {
                _1395 = _1322;
            }
            float _1394 = dot(maskImage.Load(int3(int3(clamp(int2(floor(_1395 * float2(_1036))), int2(0, 0), _1036 - int2(1, 1)), 0).xy, 0)).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
            float2 _1324 = input_texcoord + _1321;
            float2 _1428;
            if (draw_sources.y != 0.0f)
            {
                _1428 = float2(_1324.x, 1.0f - _1324.y);
            }
            else
            {
                _1428 = _1324;
            }
            float _1427 = dot(maskImage.Load(int3(int3(clamp(int2(floor(_1428 * float2(_1036))), int2(0, 0), _1036 - int2(1, 1)), 0).xy, 0)).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
            float2 _1327 = float2(0.0f, _1319.y);
            float2 _1328 = input_texcoord - _1327;
            float2 _1461;
            if (draw_sources.y != 0.0f)
            {
                _1461 = float2(_1328.x, 1.0f - _1328.y);
            }
            else
            {
                _1461 = _1328;
            }
            float _1460 = dot(maskImage.Load(int3(int3(clamp(int2(floor(_1461 * float2(_1036))), int2(0, 0), _1036 - int2(1, 1)), 0).xy, 0)).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
            float2 _1330 = input_texcoord + _1327;
            float2 _1494;
            if (draw_sources.y != 0.0f)
            {
                _1494 = float2(_1330.x, 1.0f - _1330.y);
            }
            else
            {
                _1494 = _1330;
            }
            float _1493 = dot(maskImage.Load(int3(int3(clamp(int2(floor(_1494 * float2(_1036))), int2(0, 0), _1036 - int2(1, 1)), 0).xy, 0)).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
            float4 _1520 = mul(_1284, float4(float2((_1322.x * 2.0f) - 1.0f, 1.0f - (_1322.y * 2.0f)), _1394, 1.0f));
            float _1522 = _1520.w;
            float _1509;
            if (_1522 < 0.0f)
            {
                _1509 = -1.0f;
            }
            else
            {
                _1509 = 1.0f;
            }
            float4 _1544 = mul(_1284, float4(float2((_1324.x * 2.0f) - 1.0f, 1.0f - (_1324.y * 2.0f)), _1427, 1.0f));
            float _1546 = _1544.w;
            float _1533;
            if (_1546 < 0.0f)
            {
                _1533 = -1.0f;
            }
            else
            {
                _1533 = 1.0f;
            }
            float4 _1568 = mul(_1284, float4(float2((_1328.x * 2.0f) - 1.0f, 1.0f - (_1328.y * 2.0f)), _1460, 1.0f));
            float _1570 = _1568.w;
            float _1557;
            if (_1570 < 0.0f)
            {
                _1557 = -1.0f;
            }
            else
            {
                _1557 = 1.0f;
            }
            float4 _1592 = mul(_1284, float4(float2((_1330.x * 2.0f) - 1.0f, 1.0f - (_1330.y * 2.0f)), _1493, 1.0f));
            float _1594 = _1592.w;
            float _1581;
            if (_1594 < 0.0f)
            {
                _1581 = -1.0f;
            }
            else
            {
                _1581 = 1.0f;
            }
            float3 _1311;
            if (abs(_1427 - _1260) < abs(_1394 - _1260))
            {
                _1311 = ((_1544.xyz / max(abs(_1546), 9.9999999747524270787835121154785e-07f).xxx) * _1533) - _1308;
            }
            else
            {
                _1311 = _1308 - ((_1520.xyz / max(abs(_1522), 9.9999999747524270787835121154785e-07f).xxx) * _1509);
            }
            float3 _1312;
            if (abs(_1493 - _1260) < abs(_1460 - _1260))
            {
                _1312 = ((_1592.xyz / max(abs(_1594), 9.9999999747524270787835121154785e-07f).xxx) * _1581) - _1308;
            }
            else
            {
                _1312 = _1308 - ((_1568.xyz / max(abs(_1570), 9.9999999747524270787835121154785e-07f).xxx) * _1557);
            }
            float3 _1358 = cross(_1312, _1311);
            float _1359 = dot(_1358, _1358);
            if (_1359 <= 9.9999999600419720025001879548654e-13f)
            {
                _1310 = normalize(ssr_eye - _1308);
                break;
            }
            float3 _1366 = _1358 * rsqrt(_1359);
            float3 _1313;
            if (dot(_1366, ssr_eye - _1308) < 0.0f)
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
        float3 _1068 = normalize(_1308 - ssr_eye);
        float3 _1069 = reflect(_1068, _1310);
        int _1074 = clamp(int(ssr_maxSteps + 0.5f), 1, 64);
        float _1081 = min(ssr_stepSize, ssr_maxDistance / float(_1074));
        float3 _1090 = _1308 + (_1310 * max(_1081 * 0.25f, 0.0199999995529651641845703125f));
        int _1012 = 1;
        float2 _1013;
        float _1014;
        bool _1015;
        bool _1016;
        bool _1017;
        bool _1018;
        bool _1019;
        float2 _1623;
        for (;;)
        {
            bool _1093_ladder_break = false;
            do
            {
                if (!(_1012 <= 64))
                {
                    _1011 = false;
                    _1013 = 0.0f.xx;
                    _1014 = 0.0f;
                    _1093_ladder_break = true;
                    break;
                }
                if (_1012 > _1074)
                {
                    _1011 = false;
                    _1013 = 0.0f.xx;
                    _1014 = 0.0f;
                    _1093_ladder_break = true;
                    break;
                }
                float _1104 = float(_1012) * _1081;
                if (_1104 > ssr_maxDistance)
                {
                    _1011 = false;
                    _1013 = 0.0f.xx;
                    _1014 = 0.0f;
                    _1093_ladder_break = true;
                    break;
                }
                float4 _1111 = mul(_1280, float4(_1090 + (_1069 * _1104), 1.0f));
                float _1112 = _1111.w;
                if (_1112 <= 9.9999997473787516355514526367188e-06f)
                {
                    _1011 = false;
                    _1013 = 0.0f.xx;
                    _1014 = 0.0f;
                    _1093_ladder_break = true;
                    break;
                }
                float3 _1118 = _1111.xyz / _1112.xxx;
                float _1121 = (_1118.x * 0.5f) + 0.5f;
                float _1123 = _1118.y * 0.5f;
                float _1124 = 0.5f - _1123;
                float2 _1125 = float2(_1121, _1124);
                if (_1121 < 0.0f)
                {
                    _1011 = true;
                }
                else
                {
                    _1011 = _1121 > 1.0f;
                }
                if (_1011)
                {
                    _1015 = true;
                }
                else
                {
                    _1015 = _1124 < 0.0f;
                }
                if (_1015)
                {
                    _1016 = true;
                }
                else
                {
                    _1016 = _1124 > 1.0f;
                }
                if (_1016)
                {
                    _1017 = true;
                }
                else
                {
                    _1017 = _1118.z < 0.0f;
                }
                if (_1017)
                {
                    _1018 = true;
                }
                else
                {
                    _1018 = _1118.z > 1.0f;
                }
                if (_1018)
                {
                    _1011 = false;
                    _1013 = 0.0f.xx;
                    _1014 = 0.0f;
                    _1093_ladder_break = true;
                    break;
                }
                if (draw_sources.y != 0.0f)
                {
                    _1623 = float2(_1121, _1123 + 0.5f);
                }
                else
                {
                    _1623 = _1125;
                }
                float _1622 = dot(maskImage.Load(int3(int3(clamp(int2(floor(_1623 * float2(_1036))), int2(0, 0), _1036 - int2(1, 1)), 0).xy, 0)).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
                if (_1622 >= 0.99989998340606689453125f)
                {
                    break;
                }
                float _1161 = _1118.z - _1622;
                if (_1161 >= 0.0f)
                {
                    _1019 = _1161 <= ssr_thickness;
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
        float2 _1638;
        if (draw_sources.x != 0.0f)
        {
            _1638 = float2(_1013.x, 1.0f - _1013.y);
        }
        else
        {
            _1638 = _1013;
        }
        float4 _1662 = image.Sample(_image_sampler, _1638);
        if (!(draw_flags.y != 0.0f))
        {
            float4 _1667 = _1662;
            float3 _1671 = _1667.xyz * _1667.w;
            float4 _1979 = _1667;
            _1979.x = _1671.x;
            _1979.y = _1671.y;
            _1979.z = _1671.z;
            _1662 = _1979;
        }
        float3 _1020;
        if (_1662.w > 0.0f)
        {
            _1020 = _1662.xyz / _1662.w.xxx;
        }
        else
        {
            _1020 = 0.0f.xxx;
        }
        _1010 = float4(lerp(_991.xyz / _991.w.xxx, _1020, clamp(((clamp(min(min(_1013.x, 1.0f - _1013.x), min(_1013.y, 1.0f - _1013.y)) / max(ssr_edgeFade, 9.9999997473787516355514526367188e-05f), 0.0f, 1.0f) * clamp(1.0f - (_1014 / ssr_maxDistance), 0.0f, 1.0f)) * (0.039999999105930328369140625f + (0.959999978542327880859375f * pow(1.0f - clamp(dot(_1310, -_1068), 0.0f, 1.0f), 4.0f)))) * ssr_intensity, 0.0f, 1.0f).xxx) * _991.w, _991.w);
        break;
    } while(false);
    float2 _1964 = input_maskcoord;
    float4 _1965 = input_lightColor;
    float3 _1966 = input_darkColor;
    float4 _1680 = _1010;
    float _1681;
    if (draw_flags.z != 0.0f)
    {
        float2 _1830;
        if (draw_sources.y != 0.0f)
        {
            _1830 = float2(_1964.x, 1.0f - _1964.y);
        }
        else
        {
            _1830 = _1964;
        }
        float4 _1851 = maskImage.Sample(_maskImage_sampler, _1830);
        if (!(draw_flags.w != 0.0f))
        {
            float4 _1856 = _1851;
            float3 _1860 = _1856.xyz * _1856.w;
            float4 _1985 = _1856;
            _1985.x = _1860.x;
            _1985.y = _1860.y;
            _1985.z = _1860.z;
            _1851 = _1985;
        }
        bool _1764;
        if (draw_flags.z == 2.0f)
        {
            _1764 = true;
        }
        else
        {
            _1764 = draw_flags.z == 4.0f;
        }
        float _1765;
        if (_1764)
        {
            _1765 = dot(_1851.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
        }
        else
        {
            _1765 = _1851.w;
        }
        if (draw_flags.z == 5.0f)
        {
            _1764 = true;
        }
        else
        {
            _1764 = draw_flags.z == 6.0f;
        }
        if (_1764)
        {
            float3 _1766;
            if (_1851.w > 0.0f)
            {
                _1766 = clamp(_1851.xyz / _1851.w.xxx, 0.0f.xxx, 1.0f.xxx);
            }
            else
            {
                _1766 = 0.0f.xxx;
            }
            float _1878;
            if (_1766.x <= 0.003130800090730190277099609375f)
            {
                _1878 = 12.9200000762939453125f * _1766.x;
            }
            else
            {
                _1878 = (1.05499994754791259765625f * pow(_1766.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _1890;
            if (_1766.y <= 0.003130800090730190277099609375f)
            {
                _1890 = 12.9200000762939453125f * _1766.y;
            }
            else
            {
                _1890 = (1.05499994754791259765625f * pow(_1766.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _1902;
            if (_1766.z <= 0.003130800090730190277099609375f)
            {
                _1902 = 12.9200000762939453125f * _1766.z;
            }
            else
            {
                _1902 = (1.05499994754791259765625f * pow(_1766.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            _1765 = dot(float3(_1878, _1890, _1902), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _1851.w;
        }
        if (draw_flags.z == 3.0f)
        {
            _1764 = true;
        }
        else
        {
            _1764 = draw_flags.z == 4.0f;
        }
        if (_1764)
        {
            _1764 = true;
        }
        else
        {
            _1764 = draw_flags.z == 6.0f;
        }
        if (_1764)
        {
            _1765 = 1.0f - _1765;
        }
        _1681 = _1765;
    }
    else
    {
        _1681 = 1.0f;
    }
    float4 _1696 = _1680;
    float3 _1711 = (_1696.xyz * _1965.xyz) + ((_1696.w.xxx - _1696.xyz) * _1966);
    float4 _1991 = _1696;
    _1991.x = _1711.x;
    _1991.y = _1711.y;
    _1991.z = _1711.z;
    float4 _1720 = _1991 * _1965.w;
    _1680 = _1720;
    float4 _1682 = (_1720 * _1681) * float4(draw_tint.xyz * draw_tint.w, draw_tint.w);
    bool _1683;
    if (draw_sources.w != 0.0f)
    {
        _1683 = _1682.w > 0.0f;
    }
    else
    {
        _1683 = false;
    }
    if (_1683)
    {
        float3 _1751 = clamp(_1682.xyz / _1682.w.xxx, 0.0f.xxx, 1.0f.xxx);
        float _1916 = _1751.x;
        float _1923;
        if (_1916 <= 0.003130800090730190277099609375f)
        {
            _1923 = 12.9200000762939453125f * _1916;
        }
        else
        {
            _1923 = (1.05499994754791259765625f * pow(_1916, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _1918 = _1751.y;
        float _1935;
        if (_1918 <= 0.003130800090730190277099609375f)
        {
            _1935 = 12.9200000762939453125f * _1918;
        }
        else
        {
            _1935 = (1.05499994754791259765625f * pow(_1918, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _1920 = _1751.z;
        float _1947;
        if (_1920 <= 0.003130800090730190277099609375f)
        {
            _1947 = 12.9200000762939453125f * _1920;
        }
        else
        {
            _1947 = (1.05499994754791259765625f * pow(_1920, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float4 _1753 = _1682;
        float3 _1755 = float3(_1923, _1935, _1947) * _1753.w;
        float4 _1997 = _1753;
        _1997.x = _1755.x;
        _1997.y = _1755.y;
        _1997.z = _1755.z;
        _1682 = _1997;
    }
    entryPointParam_ssrFragment = _1682;
}

SPIRV_Cross_Output main(SPIRV_Cross_Input stage_input)
{
    input_texcoord = stage_input.input_texcoord;
    input_maskcoord = stage_input.input_maskcoord;
    input_lightColor = stage_input.input_lightColor;
    input_darkColor = stage_input.input_darkColor;
    frag_main();
    SPIRV_Cross_Output stage_output;
    stage_output.entryPointParam_ssrFragment = entryPointParam_ssrFragment;
    return stage_output;
}
