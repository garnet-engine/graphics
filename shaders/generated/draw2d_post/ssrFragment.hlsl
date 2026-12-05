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
    float ssr_useAux : packoffset(c10.z);
};

Texture2D<float4> image : register(t0, space0);
SamplerState _image_sampler : register(s0, space0);
Texture2D<float4> maskImage : register(t1, space0);
SamplerState _maskImage_sampler : register(s1, space0);
Texture2D<float4> auxImage : register(t5, space0);
SamplerState _auxImage_sampler : register(s5, space0);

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
    float2 _1040;
    if (draw_sources.x != 0.0f)
    {
        _1040 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
    }
    else
    {
        _1040 = input_texcoord;
    }
    float4 _1064 = image.Sample(_image_sampler, _1040);
    if (!(draw_flags.y != 0.0f))
    {
        float4 _1069 = _1064;
        float3 _1073 = _1069.xyz * _1069.w;
        float4 _2099 = _1069;
        _2099.x = _1073.x;
        _2099.y = _1073.y;
        _2099.z = _1073.z;
        _1064 = _2099;
    }
    float4 _1083;
    do
    {
        bool _1084;
        if (ssr_intensity <= 0.0f)
        {
            _1084 = true;
        }
        else
        {
            _1084 = _1064.w <= 0.0f;
        }
        if (_1084)
        {
            _1083 = _1064;
            break;
        }
        uint _1345_dummy_parameter;
        int2 _1111 = int2(uint2(spvTextureSize(maskImage, uint(0), _1345_dummy_parameter)));
        float2 _1369;
        if (draw_sources.y != 0.0f)
        {
            _1369 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
        }
        else
        {
            _1369 = input_texcoord;
        }
        float _1368 = dot(maskImage.Load(int3(int3(clamp(int2(floor(_1369 * float2(_1111))), int2(0, 0), _1111 - int2(1, 1)), 0).xy, 0)).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
        if (_1368 >= 0.99989998340606689453125f)
        {
            _1083 = _1064;
            break;
        }
        float4x4 _1388 = transpose(float4x4(ssr_viewProjection.data[0], ssr_viewProjection.data[1], ssr_viewProjection.data[2], ssr_viewProjection.data[3]));
        float4x4 _1392 = transpose(float4x4(ssr_inverseViewProjection.data[0], ssr_inverseViewProjection.data[1], ssr_inverseViewProjection.data[2], ssr_inverseViewProjection.data[3]));
        float4 _1404 = mul(_1392, float4(float2((input_texcoord.x * 2.0f) - 1.0f, 1.0f - (input_texcoord.y * 2.0f)), _1368, 1.0f));
        float _1406 = _1404.w;
        float _1393;
        if (_1406 < 0.0f)
        {
            _1393 = -1.0f;
        }
        else
        {
            _1393 = 1.0f;
        }
        float3 _1416 = (_1404.xyz / max(abs(_1406), 9.9999999747524270787835121154785e-07f).xxx) * _1393;
        float3 _1418;
        do
        {
            float2 _1427 = 1.0f.xx / float2(_1111);
            float2 _1429 = float2(_1427.x, 0.0f);
            float2 _1430 = input_texcoord - _1429;
            float2 _1503;
            if (draw_sources.y != 0.0f)
            {
                _1503 = float2(_1430.x, 1.0f - _1430.y);
            }
            else
            {
                _1503 = _1430;
            }
            float _1502 = dot(maskImage.Load(int3(int3(clamp(int2(floor(_1503 * float2(_1111))), int2(0, 0), _1111 - int2(1, 1)), 0).xy, 0)).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
            float2 _1432 = input_texcoord + _1429;
            float2 _1536;
            if (draw_sources.y != 0.0f)
            {
                _1536 = float2(_1432.x, 1.0f - _1432.y);
            }
            else
            {
                _1536 = _1432;
            }
            float _1535 = dot(maskImage.Load(int3(int3(clamp(int2(floor(_1536 * float2(_1111))), int2(0, 0), _1111 - int2(1, 1)), 0).xy, 0)).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
            float2 _1435 = float2(0.0f, _1427.y);
            float2 _1436 = input_texcoord - _1435;
            float2 _1569;
            if (draw_sources.y != 0.0f)
            {
                _1569 = float2(_1436.x, 1.0f - _1436.y);
            }
            else
            {
                _1569 = _1436;
            }
            float _1568 = dot(maskImage.Load(int3(int3(clamp(int2(floor(_1569 * float2(_1111))), int2(0, 0), _1111 - int2(1, 1)), 0).xy, 0)).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
            float2 _1438 = input_texcoord + _1435;
            float2 _1602;
            if (draw_sources.y != 0.0f)
            {
                _1602 = float2(_1438.x, 1.0f - _1438.y);
            }
            else
            {
                _1602 = _1438;
            }
            float _1601 = dot(maskImage.Load(int3(int3(clamp(int2(floor(_1602 * float2(_1111))), int2(0, 0), _1111 - int2(1, 1)), 0).xy, 0)).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
            float4 _1628 = mul(_1392, float4(float2((_1430.x * 2.0f) - 1.0f, 1.0f - (_1430.y * 2.0f)), _1502, 1.0f));
            float _1630 = _1628.w;
            float _1617;
            if (_1630 < 0.0f)
            {
                _1617 = -1.0f;
            }
            else
            {
                _1617 = 1.0f;
            }
            float4 _1652 = mul(_1392, float4(float2((_1432.x * 2.0f) - 1.0f, 1.0f - (_1432.y * 2.0f)), _1535, 1.0f));
            float _1654 = _1652.w;
            float _1641;
            if (_1654 < 0.0f)
            {
                _1641 = -1.0f;
            }
            else
            {
                _1641 = 1.0f;
            }
            float4 _1676 = mul(_1392, float4(float2((_1436.x * 2.0f) - 1.0f, 1.0f - (_1436.y * 2.0f)), _1568, 1.0f));
            float _1678 = _1676.w;
            float _1665;
            if (_1678 < 0.0f)
            {
                _1665 = -1.0f;
            }
            else
            {
                _1665 = 1.0f;
            }
            float4 _1700 = mul(_1392, float4(float2((_1438.x * 2.0f) - 1.0f, 1.0f - (_1438.y * 2.0f)), _1601, 1.0f));
            float _1702 = _1700.w;
            float _1689;
            if (_1702 < 0.0f)
            {
                _1689 = -1.0f;
            }
            else
            {
                _1689 = 1.0f;
            }
            float3 _1419;
            if (abs(_1535 - _1368) < abs(_1502 - _1368))
            {
                _1419 = ((_1652.xyz / max(abs(_1654), 9.9999999747524270787835121154785e-07f).xxx) * _1641) - _1416;
            }
            else
            {
                _1419 = _1416 - ((_1628.xyz / max(abs(_1630), 9.9999999747524270787835121154785e-07f).xxx) * _1617);
            }
            float3 _1420;
            if (abs(_1601 - _1368) < abs(_1568 - _1368))
            {
                _1420 = ((_1700.xyz / max(abs(_1702), 9.9999999747524270787835121154785e-07f).xxx) * _1689) - _1416;
            }
            else
            {
                _1420 = _1416 - ((_1676.xyz / max(abs(_1678), 9.9999999747524270787835121154785e-07f).xxx) * _1665);
            }
            float3 _1466 = cross(_1420, _1419);
            float _1467 = dot(_1466, _1466);
            if (_1467 <= 9.9999999600419720025001879548654e-13f)
            {
                _1418 = normalize(ssr_eye - _1416);
                break;
            }
            float3 _1474 = _1466 * rsqrt(_1467);
            float3 _1421;
            if (dot(_1474, ssr_eye - _1416) < 0.0f)
            {
                _1421 = -_1474;
            }
            else
            {
                _1421 = _1474;
            }
            _1418 = _1421;
            break;
        } while(false);
        float3 _1085;
        float _1086;
        if (ssr_useAux > 0.5f)
        {
            float2 _1713;
            if (draw_target.z != 0.0f)
            {
                _1713 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
            }
            else
            {
                _1713 = input_texcoord;
            }
            float4 _1729 = auxImage.Sample(_auxImage_sampler, _1713);
            float _1148 = clamp(_1729.w, 0.0f, 1.0f);
            float _1151 = max(ssr_roughnessCutoff, 9.9999997473787516355514526367188e-05f);
            if (_1148 >= _1151)
            {
                _1083 = _1064;
                break;
            }
            float3 _1161 = (_1729.xyz * 2.0f) - 1.0f.xxx;
            if (dot(_1161, _1161) > 9.9999999747524270787835121154785e-07f)
            {
                _1085 = normalize(_1161);
            }
            else
            {
                _1085 = _1418;
            }
            _1086 = clamp(1.0f - (_1148 / _1151), 0.0f, 1.0f);
        }
        else
        {
            _1085 = _1418;
            _1086 = 1.0f;
        }
        float3 _1171 = normalize(_1416 - ssr_eye);
        float3 _1173 = reflect(_1171, _1085);
        int _1178 = clamp(int(ssr_maxSteps + 0.5f), 1, 64);
        float _1185 = min(ssr_stepSize, ssr_maxDistance / float(_1178));
        float3 _1195 = _1416 + (_1085 * max(_1185 * 0.25f, 0.0199999995529651641845703125f));
        int _1087 = 1;
        float _1088;
        float2 _1089;
        bool _1090;
        bool _1091;
        bool _1092;
        bool _1093;
        bool _1094;
        float2 _1749;
        for (;;)
        {
            bool _1198_ladder_break = false;
            do
            {
                if (!(_1087 <= 64))
                {
                    _1084 = false;
                    _1089 = 0.0f.xx;
                    _1088 = 0.0f;
                    _1198_ladder_break = true;
                    break;
                }
                if (_1087 > _1178)
                {
                    _1084 = false;
                    _1089 = 0.0f.xx;
                    _1088 = 0.0f;
                    _1198_ladder_break = true;
                    break;
                }
                float _1209 = float(_1087) * _1185;
                if (_1209 > ssr_maxDistance)
                {
                    _1084 = false;
                    _1089 = 0.0f.xx;
                    _1088 = 0.0f;
                    _1198_ladder_break = true;
                    break;
                }
                float4 _1216 = mul(_1388, float4(_1195 + (_1173 * _1209), 1.0f));
                float _1217 = _1216.w;
                if (_1217 <= 9.9999997473787516355514526367188e-06f)
                {
                    _1084 = false;
                    _1089 = 0.0f.xx;
                    _1088 = 0.0f;
                    _1198_ladder_break = true;
                    break;
                }
                float3 _1223 = _1216.xyz / _1217.xxx;
                float _1226 = (_1223.x * 0.5f) + 0.5f;
                float _1228 = _1223.y * 0.5f;
                float _1229 = 0.5f - _1228;
                float2 _1230 = float2(_1226, _1229);
                if (_1226 < 0.0f)
                {
                    _1084 = true;
                }
                else
                {
                    _1084 = _1226 > 1.0f;
                }
                if (_1084)
                {
                    _1090 = true;
                }
                else
                {
                    _1090 = _1229 < 0.0f;
                }
                if (_1090)
                {
                    _1091 = true;
                }
                else
                {
                    _1091 = _1229 > 1.0f;
                }
                if (_1091)
                {
                    _1092 = true;
                }
                else
                {
                    _1092 = _1223.z < 0.0f;
                }
                if (_1092)
                {
                    _1093 = true;
                }
                else
                {
                    _1093 = _1223.z > 1.0f;
                }
                if (_1093)
                {
                    _1084 = false;
                    _1089 = 0.0f.xx;
                    _1088 = 0.0f;
                    _1198_ladder_break = true;
                    break;
                }
                if (draw_sources.y != 0.0f)
                {
                    _1749 = float2(_1226, _1228 + 0.5f);
                }
                else
                {
                    _1749 = _1230;
                }
                float _1748 = dot(maskImage.Load(int3(int3(clamp(int2(floor(_1749 * float2(_1111))), int2(0, 0), _1111 - int2(1, 1)), 0).xy, 0)).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
                if (_1748 >= 0.99989998340606689453125f)
                {
                    break;
                }
                float _1266 = _1223.z - _1748;
                if (_1266 >= 0.0f)
                {
                    _1094 = _1266 <= ssr_thickness;
                }
                else
                {
                    _1094 = false;
                }
                if (_1094)
                {
                    _1084 = true;
                    _1089 = _1230;
                    _1088 = _1209;
                    _1198_ladder_break = true;
                    break;
                }
                break;
            } while(false);
            if (_1198_ladder_break)
            {
                break;
            }
            _1087++;
            continue;
        }
        if (!_1084)
        {
            _1083 = _1064;
            break;
        }
        float2 _1764;
        if (draw_sources.x != 0.0f)
        {
            _1764 = float2(_1089.x, 1.0f - _1089.y);
        }
        else
        {
            _1764 = _1089;
        }
        float4 _1788 = image.Sample(_image_sampler, _1764);
        if (!(draw_flags.y != 0.0f))
        {
            float4 _1793 = _1788;
            float3 _1797 = _1793.xyz * _1793.w;
            float4 _2105 = _1793;
            _2105.x = _1797.x;
            _2105.y = _1797.y;
            _2105.z = _1797.z;
            _1788 = _2105;
        }
        float3 _1095;
        if (_1788.w > 0.0f)
        {
            _1095 = _1788.xyz / _1788.w.xxx;
        }
        else
        {
            _1095 = 0.0f.xxx;
        }
        _1083 = float4(lerp(_1064.xyz / _1064.w.xxx, _1095, clamp((((clamp(min(min(_1089.x, 1.0f - _1089.x), min(_1089.y, 1.0f - _1089.y)) / max(ssr_edgeFade, 9.9999997473787516355514526367188e-05f), 0.0f, 1.0f) * clamp(1.0f - (_1088 / ssr_maxDistance), 0.0f, 1.0f)) * (0.039999999105930328369140625f + (0.959999978542327880859375f * pow(1.0f - clamp(dot(_1085, -_1171), 0.0f, 1.0f), 4.0f)))) * _1086) * ssr_intensity, 0.0f, 1.0f).xxx) * _1064.w, _1064.w);
        break;
    } while(false);
    float2 _2090 = input_maskcoord;
    float4 _2091 = input_lightColor;
    float3 _2092 = input_darkColor;
    float4 _1806 = _1083;
    float _1807;
    if (draw_flags.z != 0.0f)
    {
        float2 _1956;
        if (draw_sources.y != 0.0f)
        {
            _1956 = float2(_2090.x, 1.0f - _2090.y);
        }
        else
        {
            _1956 = _2090;
        }
        float4 _1977 = maskImage.Sample(_maskImage_sampler, _1956);
        if (!(draw_flags.w != 0.0f))
        {
            float4 _1982 = _1977;
            float3 _1986 = _1982.xyz * _1982.w;
            float4 _2111 = _1982;
            _2111.x = _1986.x;
            _2111.y = _1986.y;
            _2111.z = _1986.z;
            _1977 = _2111;
        }
        bool _1890;
        if (draw_flags.z == 2.0f)
        {
            _1890 = true;
        }
        else
        {
            _1890 = draw_flags.z == 4.0f;
        }
        float _1891;
        if (_1890)
        {
            _1891 = dot(_1977.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
        }
        else
        {
            _1891 = _1977.w;
        }
        if (draw_flags.z == 5.0f)
        {
            _1890 = true;
        }
        else
        {
            _1890 = draw_flags.z == 6.0f;
        }
        if (_1890)
        {
            float3 _1892;
            if (_1977.w > 0.0f)
            {
                _1892 = clamp(_1977.xyz / _1977.w.xxx, 0.0f.xxx, 1.0f.xxx);
            }
            else
            {
                _1892 = 0.0f.xxx;
            }
            float _2004;
            if (_1892.x <= 0.003130800090730190277099609375f)
            {
                _2004 = 12.9200000762939453125f * _1892.x;
            }
            else
            {
                _2004 = (1.05499994754791259765625f * pow(_1892.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _2016;
            if (_1892.y <= 0.003130800090730190277099609375f)
            {
                _2016 = 12.9200000762939453125f * _1892.y;
            }
            else
            {
                _2016 = (1.05499994754791259765625f * pow(_1892.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _2028;
            if (_1892.z <= 0.003130800090730190277099609375f)
            {
                _2028 = 12.9200000762939453125f * _1892.z;
            }
            else
            {
                _2028 = (1.05499994754791259765625f * pow(_1892.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            _1891 = dot(float3(_2004, _2016, _2028), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _1977.w;
        }
        if (draw_flags.z == 3.0f)
        {
            _1890 = true;
        }
        else
        {
            _1890 = draw_flags.z == 4.0f;
        }
        if (_1890)
        {
            _1890 = true;
        }
        else
        {
            _1890 = draw_flags.z == 6.0f;
        }
        if (_1890)
        {
            _1891 = 1.0f - _1891;
        }
        _1807 = _1891;
    }
    else
    {
        _1807 = 1.0f;
    }
    float4 _1822 = _1806;
    float3 _1837 = (_1822.xyz * _2091.xyz) + ((_1822.w.xxx - _1822.xyz) * _2092);
    float4 _2117 = _1822;
    _2117.x = _1837.x;
    _2117.y = _1837.y;
    _2117.z = _1837.z;
    float4 _1846 = _2117 * _2091.w;
    _1806 = _1846;
    float4 _1808 = (_1846 * _1807) * float4(draw_tint.xyz * draw_tint.w, draw_tint.w);
    bool _1809;
    if (draw_sources.w != 0.0f)
    {
        _1809 = _1808.w > 0.0f;
    }
    else
    {
        _1809 = false;
    }
    if (_1809)
    {
        float3 _1877 = clamp(_1808.xyz / _1808.w.xxx, 0.0f.xxx, 1.0f.xxx);
        float _2042 = _1877.x;
        float _2049;
        if (_2042 <= 0.003130800090730190277099609375f)
        {
            _2049 = 12.9200000762939453125f * _2042;
        }
        else
        {
            _2049 = (1.05499994754791259765625f * pow(_2042, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _2044 = _1877.y;
        float _2061;
        if (_2044 <= 0.003130800090730190277099609375f)
        {
            _2061 = 12.9200000762939453125f * _2044;
        }
        else
        {
            _2061 = (1.05499994754791259765625f * pow(_2044, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _2046 = _1877.z;
        float _2073;
        if (_2046 <= 0.003130800090730190277099609375f)
        {
            _2073 = 12.9200000762939453125f * _2046;
        }
        else
        {
            _2073 = (1.05499994754791259765625f * pow(_2046, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float4 _1879 = _1808;
        float3 _1881 = float3(_2049, _2061, _2073) * _1879.w;
        float4 _2123 = _1879;
        _2123.x = _1881.x;
        _2123.y = _1881.y;
        _2123.z = _1881.z;
        _1808 = _2123;
    }
    entryPointParam_ssrFragment = _1808;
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
