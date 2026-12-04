struct _Array_std140_vector_float_4_35
{
    float4 data[35];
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
    float2 _956;
    if (draw_sources.x != 0.0f)
    {
        _956 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
    }
    else
    {
        _956 = input_texcoord;
    }
    float4 _980 = image.Sample(_image_sampler, _956);
    if (!(draw_flags.y != 0.0f))
    {
        float4 _985 = _980;
        float3 _989 = _985.xyz * _985.w;
        float4 _2012 = _985;
        _2012.x = _989.x;
        _2012.y = _989.y;
        _2012.z = _989.z;
        _980 = _2012;
    }
    float4 _999;
    do
    {
        bool _1000;
        if (draw_g.data[30].z <= 0.0f)
        {
            _1000 = true;
        }
        else
        {
            _1000 = _980.w <= 0.0f;
        }
        if (_1000)
        {
            _999 = _980;
            break;
        }
        uint _1216_dummy_parameter;
        int2 _1025 = int2(uint2(spvTextureSize(maskImage, uint(0), _1216_dummy_parameter)));
        float2 _1240;
        if (draw_sources.y != 0.0f)
        {
            _1240 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
        }
        else
        {
            _1240 = input_texcoord;
        }
        float _1239 = dot(maskImage.Load(int3(int3(clamp(int2(floor(_1240 * float2(_1025))), int2(0, 0), _1025 - int2(1, 1)), 0).xy, 0)).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
        if (_1239 >= 0.99989998340606689453125f)
        {
            _999 = _980;
            break;
        }
        float4x4 _1283 = transpose(float4x4(draw_g.data[1], draw_g.data[2], draw_g.data[3], draw_g.data[4]));
        float4x4 _1311 = transpose(float4x4(draw_g.data[5], draw_g.data[6], draw_g.data[7], draw_g.data[8]));
        float4 _1329 = mul(_1311, float4(float2((input_texcoord.x * 2.0f) - 1.0f, 1.0f - (input_texcoord.y * 2.0f)), _1239, 1.0f));
        float _1331 = _1329.w;
        float _1318;
        if (_1331 < 0.0f)
        {
            _1318 = -1.0f;
        }
        else
        {
            _1318 = 1.0f;
        }
        float3 _1341 = (_1329.xyz / max(abs(_1331), 9.9999999747524270787835121154785e-07f).xxx) * _1318;
        float3 _1343;
        do
        {
            float2 _1352 = 1.0f.xx / float2(_1025);
            float2 _1354 = float2(_1352.x, 0.0f);
            float2 _1355 = input_texcoord - _1354;
            float2 _1428;
            if (draw_sources.y != 0.0f)
            {
                _1428 = float2(_1355.x, 1.0f - _1355.y);
            }
            else
            {
                _1428 = _1355;
            }
            float _1427 = dot(maskImage.Load(int3(int3(clamp(int2(floor(_1428 * float2(_1025))), int2(0, 0), _1025 - int2(1, 1)), 0).xy, 0)).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
            float2 _1357 = input_texcoord + _1354;
            float2 _1461;
            if (draw_sources.y != 0.0f)
            {
                _1461 = float2(_1357.x, 1.0f - _1357.y);
            }
            else
            {
                _1461 = _1357;
            }
            float _1460 = dot(maskImage.Load(int3(int3(clamp(int2(floor(_1461 * float2(_1025))), int2(0, 0), _1025 - int2(1, 1)), 0).xy, 0)).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
            float2 _1360 = float2(0.0f, _1352.y);
            float2 _1361 = input_texcoord - _1360;
            float2 _1494;
            if (draw_sources.y != 0.0f)
            {
                _1494 = float2(_1361.x, 1.0f - _1361.y);
            }
            else
            {
                _1494 = _1361;
            }
            float _1493 = dot(maskImage.Load(int3(int3(clamp(int2(floor(_1494 * float2(_1025))), int2(0, 0), _1025 - int2(1, 1)), 0).xy, 0)).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
            float2 _1363 = input_texcoord + _1360;
            float2 _1527;
            if (draw_sources.y != 0.0f)
            {
                _1527 = float2(_1363.x, 1.0f - _1363.y);
            }
            else
            {
                _1527 = _1363;
            }
            float _1526 = dot(maskImage.Load(int3(int3(clamp(int2(floor(_1527 * float2(_1025))), int2(0, 0), _1025 - int2(1, 1)), 0).xy, 0)).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
            float4 _1553 = mul(_1311, float4(float2((_1355.x * 2.0f) - 1.0f, 1.0f - (_1355.y * 2.0f)), _1427, 1.0f));
            float _1555 = _1553.w;
            float _1542;
            if (_1555 < 0.0f)
            {
                _1542 = -1.0f;
            }
            else
            {
                _1542 = 1.0f;
            }
            float4 _1577 = mul(_1311, float4(float2((_1357.x * 2.0f) - 1.0f, 1.0f - (_1357.y * 2.0f)), _1460, 1.0f));
            float _1579 = _1577.w;
            float _1566;
            if (_1579 < 0.0f)
            {
                _1566 = -1.0f;
            }
            else
            {
                _1566 = 1.0f;
            }
            float4 _1601 = mul(_1311, float4(float2((_1361.x * 2.0f) - 1.0f, 1.0f - (_1361.y * 2.0f)), _1493, 1.0f));
            float _1603 = _1601.w;
            float _1590;
            if (_1603 < 0.0f)
            {
                _1590 = -1.0f;
            }
            else
            {
                _1590 = 1.0f;
            }
            float4 _1625 = mul(_1311, float4(float2((_1363.x * 2.0f) - 1.0f, 1.0f - (_1363.y * 2.0f)), _1526, 1.0f));
            float _1627 = _1625.w;
            float _1614;
            if (_1627 < 0.0f)
            {
                _1614 = -1.0f;
            }
            else
            {
                _1614 = 1.0f;
            }
            float3 _1344;
            if (abs(_1460 - _1239) < abs(_1427 - _1239))
            {
                _1344 = ((_1577.xyz / max(abs(_1579), 9.9999999747524270787835121154785e-07f).xxx) * _1566) - _1341;
            }
            else
            {
                _1344 = _1341 - ((_1553.xyz / max(abs(_1555), 9.9999999747524270787835121154785e-07f).xxx) * _1542);
            }
            float3 _1345;
            if (abs(_1526 - _1239) < abs(_1493 - _1239))
            {
                _1345 = ((_1625.xyz / max(abs(_1627), 9.9999999747524270787835121154785e-07f).xxx) * _1614) - _1341;
            }
            else
            {
                _1345 = _1341 - ((_1601.xyz / max(abs(_1603), 9.9999999747524270787835121154785e-07f).xxx) * _1590);
            }
            float3 _1391 = cross(_1345, _1344);
            float _1392 = dot(_1391, _1391);
            if (_1392 <= 9.9999999600419720025001879548654e-13f)
            {
                _1343 = normalize(draw_g.data[9].xyz - _1341);
                break;
            }
            float3 _1399 = _1391 * rsqrt(_1392);
            float3 _1346;
            if (dot(_1399, draw_g.data[9].xyz - _1341) < 0.0f)
            {
                _1346 = -_1399;
            }
            else
            {
                _1346 = _1399;
            }
            _1343 = _1346;
            break;
        } while(false);
        float3 _1045 = normalize(_1341 - draw_g.data[9].xyz);
        float3 _1046 = reflect(_1045, _1343);
        int _1051 = clamp(int(draw_g.data[29].y + 0.5f), 1, 64);
        float _1056 = min(draw_g.data[29].z, draw_g.data[29].w / float(_1051));
        float3 _1063 = _1341 + (_1343 * max(_1056 * 0.25f, 0.0199999995529651641845703125f));
        int _1001 = 1;
        float2 _1002;
        float _1003;
        bool _1004;
        bool _1005;
        bool _1006;
        bool _1007;
        bool _1008;
        float2 _1662;
        for (;;)
        {
            bool _1066_ladder_break = false;
            do
            {
                if (!(_1001 <= 64))
                {
                    _1000 = false;
                    _1002 = 0.0f.xx;
                    _1003 = 0.0f;
                    _1066_ladder_break = true;
                    break;
                }
                if (_1001 > _1051)
                {
                    _1000 = false;
                    _1002 = 0.0f.xx;
                    _1003 = 0.0f;
                    _1066_ladder_break = true;
                    break;
                }
                float _1077 = float(_1001) * _1056;
                if (_1077 > draw_g.data[29].w)
                {
                    _1000 = false;
                    _1002 = 0.0f.xx;
                    _1003 = 0.0f;
                    _1066_ladder_break = true;
                    break;
                }
                float4 _1084 = mul(_1283, float4(_1063 + (_1046 * _1077), 1.0f));
                float _1085 = _1084.w;
                if (_1085 <= 9.9999997473787516355514526367188e-06f)
                {
                    _1000 = false;
                    _1002 = 0.0f.xx;
                    _1003 = 0.0f;
                    _1066_ladder_break = true;
                    break;
                }
                float3 _1091 = _1084.xyz / _1085.xxx;
                float _1094 = (_1091.x * 0.5f) + 0.5f;
                float _1096 = _1091.y * 0.5f;
                float _1097 = 0.5f - _1096;
                float2 _1098 = float2(_1094, _1097);
                if (_1094 < 0.0f)
                {
                    _1000 = true;
                }
                else
                {
                    _1000 = _1094 > 1.0f;
                }
                if (_1000)
                {
                    _1004 = true;
                }
                else
                {
                    _1004 = _1097 < 0.0f;
                }
                if (_1004)
                {
                    _1005 = true;
                }
                else
                {
                    _1005 = _1097 > 1.0f;
                }
                if (_1005)
                {
                    _1006 = true;
                }
                else
                {
                    _1006 = _1091.z < 0.0f;
                }
                if (_1006)
                {
                    _1007 = true;
                }
                else
                {
                    _1007 = _1091.z > 1.0f;
                }
                if (_1007)
                {
                    _1000 = false;
                    _1002 = 0.0f.xx;
                    _1003 = 0.0f;
                    _1066_ladder_break = true;
                    break;
                }
                if (draw_sources.y != 0.0f)
                {
                    _1662 = float2(_1094, _1096 + 0.5f);
                }
                else
                {
                    _1662 = _1098;
                }
                float _1661 = dot(maskImage.Load(int3(int3(clamp(int2(floor(_1662 * float2(_1025))), int2(0, 0), _1025 - int2(1, 1)), 0).xy, 0)).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
                if (_1661 >= 0.99989998340606689453125f)
                {
                    break;
                }
                float _1134 = _1091.z - _1661;
                if (_1134 >= 0.0f)
                {
                    _1008 = _1134 <= draw_g.data[30].x;
                }
                else
                {
                    _1008 = false;
                }
                if (_1008)
                {
                    _1000 = true;
                    _1002 = _1098;
                    _1003 = _1077;
                    _1066_ladder_break = true;
                    break;
                }
                break;
            } while(false);
            if (_1066_ladder_break)
            {
                break;
            }
            _1001++;
            continue;
        }
        if (!_1000)
        {
            _999 = _980;
            break;
        }
        float2 _1677;
        if (draw_sources.x != 0.0f)
        {
            _1677 = float2(_1002.x, 1.0f - _1002.y);
        }
        else
        {
            _1677 = _1002;
        }
        float4 _1701 = image.Sample(_image_sampler, _1677);
        if (!(draw_flags.y != 0.0f))
        {
            float4 _1706 = _1701;
            float3 _1710 = _1706.xyz * _1706.w;
            float4 _2018 = _1706;
            _2018.x = _1710.x;
            _2018.y = _1710.y;
            _2018.z = _1710.z;
            _1701 = _2018;
        }
        float3 _1009;
        if (_1701.w > 0.0f)
        {
            _1009 = _1701.xyz / _1701.w.xxx;
        }
        else
        {
            _1009 = 0.0f.xxx;
        }
        _999 = float4(lerp(_980.xyz / _980.w.xxx, _1009, clamp(((clamp(min(min(_1002.x, 1.0f - _1002.x), min(_1002.y, 1.0f - _1002.y)) / max(draw_g.data[30].w, 9.9999997473787516355514526367188e-05f), 0.0f, 1.0f) * clamp(1.0f - (_1003 / draw_g.data[29].w), 0.0f, 1.0f)) * (0.039999999105930328369140625f + (0.959999978542327880859375f * pow(1.0f - clamp(dot(_1343, -_1045), 0.0f, 1.0f), 4.0f)))) * draw_g.data[30].z, 0.0f, 1.0f).xxx) * _980.w, _980.w);
        break;
    } while(false);
    float2 _2003 = input_maskcoord;
    float4 _2004 = input_lightColor;
    float3 _2005 = input_darkColor;
    float4 _1719 = _999;
    float _1720;
    if (draw_flags.z != 0.0f)
    {
        float2 _1869;
        if (draw_sources.y != 0.0f)
        {
            _1869 = float2(_2003.x, 1.0f - _2003.y);
        }
        else
        {
            _1869 = _2003;
        }
        float4 _1890 = maskImage.Sample(_maskImage_sampler, _1869);
        if (!(draw_flags.w != 0.0f))
        {
            float4 _1895 = _1890;
            float3 _1899 = _1895.xyz * _1895.w;
            float4 _2024 = _1895;
            _2024.x = _1899.x;
            _2024.y = _1899.y;
            _2024.z = _1899.z;
            _1890 = _2024;
        }
        bool _1803;
        if (draw_flags.z == 2.0f)
        {
            _1803 = true;
        }
        else
        {
            _1803 = draw_flags.z == 4.0f;
        }
        float _1804;
        if (_1803)
        {
            _1804 = dot(_1890.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
        }
        else
        {
            _1804 = _1890.w;
        }
        if (draw_flags.z == 5.0f)
        {
            _1803 = true;
        }
        else
        {
            _1803 = draw_flags.z == 6.0f;
        }
        if (_1803)
        {
            float3 _1805;
            if (_1890.w > 0.0f)
            {
                _1805 = clamp(_1890.xyz / _1890.w.xxx, 0.0f.xxx, 1.0f.xxx);
            }
            else
            {
                _1805 = 0.0f.xxx;
            }
            float _1917;
            if (_1805.x <= 0.003130800090730190277099609375f)
            {
                _1917 = 12.9200000762939453125f * _1805.x;
            }
            else
            {
                _1917 = (1.05499994754791259765625f * pow(_1805.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _1929;
            if (_1805.y <= 0.003130800090730190277099609375f)
            {
                _1929 = 12.9200000762939453125f * _1805.y;
            }
            else
            {
                _1929 = (1.05499994754791259765625f * pow(_1805.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _1941;
            if (_1805.z <= 0.003130800090730190277099609375f)
            {
                _1941 = 12.9200000762939453125f * _1805.z;
            }
            else
            {
                _1941 = (1.05499994754791259765625f * pow(_1805.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            _1804 = dot(float3(_1917, _1929, _1941), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _1890.w;
        }
        if (draw_flags.z == 3.0f)
        {
            _1803 = true;
        }
        else
        {
            _1803 = draw_flags.z == 4.0f;
        }
        if (_1803)
        {
            _1803 = true;
        }
        else
        {
            _1803 = draw_flags.z == 6.0f;
        }
        if (_1803)
        {
            _1804 = 1.0f - _1804;
        }
        _1720 = _1804;
    }
    else
    {
        _1720 = 1.0f;
    }
    float4 _1735 = _1719;
    float3 _1750 = (_1735.xyz * _2004.xyz) + ((_1735.w.xxx - _1735.xyz) * _2005);
    float4 _2030 = _1735;
    _2030.x = _1750.x;
    _2030.y = _1750.y;
    _2030.z = _1750.z;
    float4 _1759 = _2030 * _2004.w;
    _1719 = _1759;
    float4 _1721 = (_1759 * _1720) * float4(draw_tint.xyz * draw_tint.w, draw_tint.w);
    bool _1722;
    if (draw_sources.w != 0.0f)
    {
        _1722 = _1721.w > 0.0f;
    }
    else
    {
        _1722 = false;
    }
    if (_1722)
    {
        float3 _1790 = clamp(_1721.xyz / _1721.w.xxx, 0.0f.xxx, 1.0f.xxx);
        float _1955 = _1790.x;
        float _1962;
        if (_1955 <= 0.003130800090730190277099609375f)
        {
            _1962 = 12.9200000762939453125f * _1955;
        }
        else
        {
            _1962 = (1.05499994754791259765625f * pow(_1955, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _1957 = _1790.y;
        float _1974;
        if (_1957 <= 0.003130800090730190277099609375f)
        {
            _1974 = 12.9200000762939453125f * _1957;
        }
        else
        {
            _1974 = (1.05499994754791259765625f * pow(_1957, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _1959 = _1790.z;
        float _1986;
        if (_1959 <= 0.003130800090730190277099609375f)
        {
            _1986 = 12.9200000762939453125f * _1959;
        }
        else
        {
            _1986 = (1.05499994754791259765625f * pow(_1959, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float4 _1792 = _1721;
        float3 _1794 = float3(_1962, _1974, _1986) * _1792.w;
        float4 _2036 = _1792;
        _2036.x = _1794.x;
        _2036.y = _1794.y;
        _2036.z = _1794.z;
        _1721 = _2036;
    }
    entryPointParam_ssrFragment = _1721;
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
