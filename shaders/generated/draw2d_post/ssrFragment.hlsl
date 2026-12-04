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
    float2 _964;
    if (draw_sources.x != 0.0f)
    {
        _964 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
    }
    else
    {
        _964 = input_texcoord;
    }
    float4 _988 = image.Sample(_image_sampler, _964);
    if (!(draw_flags.y != 0.0f))
    {
        float4 _993 = _988;
        float3 _997 = _993.xyz * _993.w;
        float4 _1970 = _993;
        _1970.x = _997.x;
        _1970.y = _997.y;
        _1970.z = _997.z;
        _988 = _1970;
    }
    float4 _1007;
    do
    {
        bool _1008;
        if (ssr_intensity <= 0.0f)
        {
            _1008 = true;
        }
        else
        {
            _1008 = _988.w <= 0.0f;
        }
        if (_1008)
        {
            _1007 = _988;
            break;
        }
        uint _1234_dummy_parameter;
        int2 _1033 = int2(uint2(spvTextureSize(maskImage, uint(0), _1234_dummy_parameter)));
        float2 _1258;
        if (draw_sources.y != 0.0f)
        {
            _1258 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
        }
        else
        {
            _1258 = input_texcoord;
        }
        float _1257 = dot(maskImage.Load(int3(int3(clamp(int2(floor(_1258 * float2(_1033))), int2(0, 0), _1033 - int2(1, 1)), 0).xy, 0)).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
        if (_1257 >= 0.99989998340606689453125f)
        {
            _1007 = _988;
            break;
        }
        float4x4 _1277 = transpose(float4x4(ssr_viewProjection.data[0], ssr_viewProjection.data[1], ssr_viewProjection.data[2], ssr_viewProjection.data[3]));
        float4x4 _1281 = transpose(float4x4(ssr_inverseViewProjection.data[0], ssr_inverseViewProjection.data[1], ssr_inverseViewProjection.data[2], ssr_inverseViewProjection.data[3]));
        float4 _1293 = mul(_1281, float4(float2((input_texcoord.x * 2.0f) - 1.0f, 1.0f - (input_texcoord.y * 2.0f)), _1257, 1.0f));
        float _1295 = _1293.w;
        float _1282;
        if (_1295 < 0.0f)
        {
            _1282 = -1.0f;
        }
        else
        {
            _1282 = 1.0f;
        }
        float3 _1305 = (_1293.xyz / max(abs(_1295), 9.9999999747524270787835121154785e-07f).xxx) * _1282;
        float3 _1307;
        do
        {
            float2 _1316 = 1.0f.xx / float2(_1033);
            float2 _1318 = float2(_1316.x, 0.0f);
            float2 _1319 = input_texcoord - _1318;
            float2 _1392;
            if (draw_sources.y != 0.0f)
            {
                _1392 = float2(_1319.x, 1.0f - _1319.y);
            }
            else
            {
                _1392 = _1319;
            }
            float _1391 = dot(maskImage.Load(int3(int3(clamp(int2(floor(_1392 * float2(_1033))), int2(0, 0), _1033 - int2(1, 1)), 0).xy, 0)).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
            float2 _1321 = input_texcoord + _1318;
            float2 _1425;
            if (draw_sources.y != 0.0f)
            {
                _1425 = float2(_1321.x, 1.0f - _1321.y);
            }
            else
            {
                _1425 = _1321;
            }
            float _1424 = dot(maskImage.Load(int3(int3(clamp(int2(floor(_1425 * float2(_1033))), int2(0, 0), _1033 - int2(1, 1)), 0).xy, 0)).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
            float2 _1324 = float2(0.0f, _1316.y);
            float2 _1325 = input_texcoord - _1324;
            float2 _1458;
            if (draw_sources.y != 0.0f)
            {
                _1458 = float2(_1325.x, 1.0f - _1325.y);
            }
            else
            {
                _1458 = _1325;
            }
            float _1457 = dot(maskImage.Load(int3(int3(clamp(int2(floor(_1458 * float2(_1033))), int2(0, 0), _1033 - int2(1, 1)), 0).xy, 0)).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
            float2 _1327 = input_texcoord + _1324;
            float2 _1491;
            if (draw_sources.y != 0.0f)
            {
                _1491 = float2(_1327.x, 1.0f - _1327.y);
            }
            else
            {
                _1491 = _1327;
            }
            float _1490 = dot(maskImage.Load(int3(int3(clamp(int2(floor(_1491 * float2(_1033))), int2(0, 0), _1033 - int2(1, 1)), 0).xy, 0)).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
            float4 _1517 = mul(_1281, float4(float2((_1319.x * 2.0f) - 1.0f, 1.0f - (_1319.y * 2.0f)), _1391, 1.0f));
            float _1519 = _1517.w;
            float _1506;
            if (_1519 < 0.0f)
            {
                _1506 = -1.0f;
            }
            else
            {
                _1506 = 1.0f;
            }
            float4 _1541 = mul(_1281, float4(float2((_1321.x * 2.0f) - 1.0f, 1.0f - (_1321.y * 2.0f)), _1424, 1.0f));
            float _1543 = _1541.w;
            float _1530;
            if (_1543 < 0.0f)
            {
                _1530 = -1.0f;
            }
            else
            {
                _1530 = 1.0f;
            }
            float4 _1565 = mul(_1281, float4(float2((_1325.x * 2.0f) - 1.0f, 1.0f - (_1325.y * 2.0f)), _1457, 1.0f));
            float _1567 = _1565.w;
            float _1554;
            if (_1567 < 0.0f)
            {
                _1554 = -1.0f;
            }
            else
            {
                _1554 = 1.0f;
            }
            float4 _1589 = mul(_1281, float4(float2((_1327.x * 2.0f) - 1.0f, 1.0f - (_1327.y * 2.0f)), _1490, 1.0f));
            float _1591 = _1589.w;
            float _1578;
            if (_1591 < 0.0f)
            {
                _1578 = -1.0f;
            }
            else
            {
                _1578 = 1.0f;
            }
            float3 _1308;
            if (abs(_1424 - _1257) < abs(_1391 - _1257))
            {
                _1308 = ((_1541.xyz / max(abs(_1543), 9.9999999747524270787835121154785e-07f).xxx) * _1530) - _1305;
            }
            else
            {
                _1308 = _1305 - ((_1517.xyz / max(abs(_1519), 9.9999999747524270787835121154785e-07f).xxx) * _1506);
            }
            float3 _1309;
            if (abs(_1490 - _1257) < abs(_1457 - _1257))
            {
                _1309 = ((_1589.xyz / max(abs(_1591), 9.9999999747524270787835121154785e-07f).xxx) * _1578) - _1305;
            }
            else
            {
                _1309 = _1305 - ((_1565.xyz / max(abs(_1567), 9.9999999747524270787835121154785e-07f).xxx) * _1554);
            }
            float3 _1355 = cross(_1309, _1308);
            float _1356 = dot(_1355, _1355);
            if (_1356 <= 9.9999999600419720025001879548654e-13f)
            {
                _1307 = normalize(ssr_eye - _1305);
                break;
            }
            float3 _1363 = _1355 * rsqrt(_1356);
            float3 _1310;
            if (dot(_1363, ssr_eye - _1305) < 0.0f)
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
        float3 _1065 = normalize(_1305 - ssr_eye);
        float3 _1066 = reflect(_1065, _1307);
        int _1071 = clamp(int(ssr_maxSteps + 0.5f), 1, 64);
        float _1078 = min(ssr_stepSize, ssr_maxDistance / float(_1071));
        float3 _1087 = _1305 + (_1307 * max(_1078 * 0.25f, 0.0199999995529651641845703125f));
        int _1009 = 1;
        float2 _1010;
        float _1011;
        bool _1012;
        bool _1013;
        bool _1014;
        bool _1015;
        bool _1016;
        float2 _1620;
        for (;;)
        {
            bool _1090_ladder_break = false;
            do
            {
                if (!(_1009 <= 64))
                {
                    _1008 = false;
                    _1010 = 0.0f.xx;
                    _1011 = 0.0f;
                    _1090_ladder_break = true;
                    break;
                }
                if (_1009 > _1071)
                {
                    _1008 = false;
                    _1010 = 0.0f.xx;
                    _1011 = 0.0f;
                    _1090_ladder_break = true;
                    break;
                }
                float _1101 = float(_1009) * _1078;
                if (_1101 > ssr_maxDistance)
                {
                    _1008 = false;
                    _1010 = 0.0f.xx;
                    _1011 = 0.0f;
                    _1090_ladder_break = true;
                    break;
                }
                float4 _1108 = mul(_1277, float4(_1087 + (_1066 * _1101), 1.0f));
                float _1109 = _1108.w;
                if (_1109 <= 9.9999997473787516355514526367188e-06f)
                {
                    _1008 = false;
                    _1010 = 0.0f.xx;
                    _1011 = 0.0f;
                    _1090_ladder_break = true;
                    break;
                }
                float3 _1115 = _1108.xyz / _1109.xxx;
                float _1118 = (_1115.x * 0.5f) + 0.5f;
                float _1120 = _1115.y * 0.5f;
                float _1121 = 0.5f - _1120;
                float2 _1122 = float2(_1118, _1121);
                if (_1118 < 0.0f)
                {
                    _1008 = true;
                }
                else
                {
                    _1008 = _1118 > 1.0f;
                }
                if (_1008)
                {
                    _1012 = true;
                }
                else
                {
                    _1012 = _1121 < 0.0f;
                }
                if (_1012)
                {
                    _1013 = true;
                }
                else
                {
                    _1013 = _1121 > 1.0f;
                }
                if (_1013)
                {
                    _1014 = true;
                }
                else
                {
                    _1014 = _1115.z < 0.0f;
                }
                if (_1014)
                {
                    _1015 = true;
                }
                else
                {
                    _1015 = _1115.z > 1.0f;
                }
                if (_1015)
                {
                    _1008 = false;
                    _1010 = 0.0f.xx;
                    _1011 = 0.0f;
                    _1090_ladder_break = true;
                    break;
                }
                if (draw_sources.y != 0.0f)
                {
                    _1620 = float2(_1118, _1120 + 0.5f);
                }
                else
                {
                    _1620 = _1122;
                }
                float _1619 = dot(maskImage.Load(int3(int3(clamp(int2(floor(_1620 * float2(_1033))), int2(0, 0), _1033 - int2(1, 1)), 0).xy, 0)).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
                if (_1619 >= 0.99989998340606689453125f)
                {
                    break;
                }
                float _1158 = _1115.z - _1619;
                if (_1158 >= 0.0f)
                {
                    _1016 = _1158 <= ssr_thickness;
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
        float2 _1635;
        if (draw_sources.x != 0.0f)
        {
            _1635 = float2(_1010.x, 1.0f - _1010.y);
        }
        else
        {
            _1635 = _1010;
        }
        float4 _1659 = image.Sample(_image_sampler, _1635);
        if (!(draw_flags.y != 0.0f))
        {
            float4 _1664 = _1659;
            float3 _1668 = _1664.xyz * _1664.w;
            float4 _1976 = _1664;
            _1976.x = _1668.x;
            _1976.y = _1668.y;
            _1976.z = _1668.z;
            _1659 = _1976;
        }
        float3 _1017;
        if (_1659.w > 0.0f)
        {
            _1017 = _1659.xyz / _1659.w.xxx;
        }
        else
        {
            _1017 = 0.0f.xxx;
        }
        _1007 = float4(lerp(_988.xyz / _988.w.xxx, _1017, clamp(((clamp(min(min(_1010.x, 1.0f - _1010.x), min(_1010.y, 1.0f - _1010.y)) / max(ssr_edgeFade, 9.9999997473787516355514526367188e-05f), 0.0f, 1.0f) * clamp(1.0f - (_1011 / ssr_maxDistance), 0.0f, 1.0f)) * (0.039999999105930328369140625f + (0.959999978542327880859375f * pow(1.0f - clamp(dot(_1307, -_1065), 0.0f, 1.0f), 4.0f)))) * ssr_intensity, 0.0f, 1.0f).xxx) * _988.w, _988.w);
        break;
    } while(false);
    float2 _1961 = input_maskcoord;
    float4 _1962 = input_lightColor;
    float3 _1963 = input_darkColor;
    float4 _1677 = _1007;
    float _1678;
    if (draw_flags.z != 0.0f)
    {
        float2 _1827;
        if (draw_sources.y != 0.0f)
        {
            _1827 = float2(_1961.x, 1.0f - _1961.y);
        }
        else
        {
            _1827 = _1961;
        }
        float4 _1848 = maskImage.Sample(_maskImage_sampler, _1827);
        if (!(draw_flags.w != 0.0f))
        {
            float4 _1853 = _1848;
            float3 _1857 = _1853.xyz * _1853.w;
            float4 _1982 = _1853;
            _1982.x = _1857.x;
            _1982.y = _1857.y;
            _1982.z = _1857.z;
            _1848 = _1982;
        }
        bool _1761;
        if (draw_flags.z == 2.0f)
        {
            _1761 = true;
        }
        else
        {
            _1761 = draw_flags.z == 4.0f;
        }
        float _1762;
        if (_1761)
        {
            _1762 = dot(_1848.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
        }
        else
        {
            _1762 = _1848.w;
        }
        if (draw_flags.z == 5.0f)
        {
            _1761 = true;
        }
        else
        {
            _1761 = draw_flags.z == 6.0f;
        }
        if (_1761)
        {
            float3 _1763;
            if (_1848.w > 0.0f)
            {
                _1763 = clamp(_1848.xyz / _1848.w.xxx, 0.0f.xxx, 1.0f.xxx);
            }
            else
            {
                _1763 = 0.0f.xxx;
            }
            float _1875;
            if (_1763.x <= 0.003130800090730190277099609375f)
            {
                _1875 = 12.9200000762939453125f * _1763.x;
            }
            else
            {
                _1875 = (1.05499994754791259765625f * pow(_1763.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _1887;
            if (_1763.y <= 0.003130800090730190277099609375f)
            {
                _1887 = 12.9200000762939453125f * _1763.y;
            }
            else
            {
                _1887 = (1.05499994754791259765625f * pow(_1763.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _1899;
            if (_1763.z <= 0.003130800090730190277099609375f)
            {
                _1899 = 12.9200000762939453125f * _1763.z;
            }
            else
            {
                _1899 = (1.05499994754791259765625f * pow(_1763.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            _1762 = dot(float3(_1875, _1887, _1899), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _1848.w;
        }
        if (draw_flags.z == 3.0f)
        {
            _1761 = true;
        }
        else
        {
            _1761 = draw_flags.z == 4.0f;
        }
        if (_1761)
        {
            _1761 = true;
        }
        else
        {
            _1761 = draw_flags.z == 6.0f;
        }
        if (_1761)
        {
            _1762 = 1.0f - _1762;
        }
        _1678 = _1762;
    }
    else
    {
        _1678 = 1.0f;
    }
    float4 _1693 = _1677;
    float3 _1708 = (_1693.xyz * _1962.xyz) + ((_1693.w.xxx - _1693.xyz) * _1963);
    float4 _1988 = _1693;
    _1988.x = _1708.x;
    _1988.y = _1708.y;
    _1988.z = _1708.z;
    float4 _1717 = _1988 * _1962.w;
    _1677 = _1717;
    float4 _1679 = (_1717 * _1678) * float4(draw_tint.xyz * draw_tint.w, draw_tint.w);
    bool _1680;
    if (draw_sources.w != 0.0f)
    {
        _1680 = _1679.w > 0.0f;
    }
    else
    {
        _1680 = false;
    }
    if (_1680)
    {
        float3 _1748 = clamp(_1679.xyz / _1679.w.xxx, 0.0f.xxx, 1.0f.xxx);
        float _1913 = _1748.x;
        float _1920;
        if (_1913 <= 0.003130800090730190277099609375f)
        {
            _1920 = 12.9200000762939453125f * _1913;
        }
        else
        {
            _1920 = (1.05499994754791259765625f * pow(_1913, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _1915 = _1748.y;
        float _1932;
        if (_1915 <= 0.003130800090730190277099609375f)
        {
            _1932 = 12.9200000762939453125f * _1915;
        }
        else
        {
            _1932 = (1.05499994754791259765625f * pow(_1915, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _1917 = _1748.z;
        float _1944;
        if (_1917 <= 0.003130800090730190277099609375f)
        {
            _1944 = 12.9200000762939453125f * _1917;
        }
        else
        {
            _1944 = (1.05499994754791259765625f * pow(_1917, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float4 _1750 = _1679;
        float3 _1752 = float3(_1920, _1932, _1944) * _1750.w;
        float4 _1994 = _1750;
        _1994.x = _1752.x;
        _1994.y = _1752.y;
        _1994.z = _1752.z;
        _1679 = _1994;
    }
    entryPointParam_ssrFragment = _1679;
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
