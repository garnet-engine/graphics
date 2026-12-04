cbuffer BloomThresholdParams_std140 : register(b4, space0)
{
    float bloomThreshold_threshold : packoffset(c0);
    float bloomThreshold_knee : packoffset(c0.y);
    float bloomThreshold_downsample : packoffset(c0.z);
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

Texture2D<float4> image : register(t0, space0);
SamplerState _image_sampler : register(s0, space0);
Texture2D<float4> maskImage : register(t1, space0);
SamplerState _maskImage_sampler : register(s1, space0);

static float2 input_texcoord;
static float2 input_maskcoord;
static float4 input_lightColor;
static float3 input_darkColor;
static float4 entryPointParam_bloomThresholdFragment;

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
    float4 entryPointParam_bloomThresholdFragment : SV_Target0;
};

uint2 spvTextureSize(Texture2D<float4> Tex, uint Level, out uint Param)
{
    uint2 ret;
    Tex.GetDimensions(Level, ret.x, ret.y, Param);
    return ret;
}

void frag_main()
{
    do
    {
        if (bloomThreshold_downsample > 0.5f)
        {
            uint _626_dummy_parameter;
            int2 _53 = int2(uint2(spvTextureSize(image, uint(0), _626_dummy_parameter)));
            float2 position = (input_texcoord * float2(_53)) - 0.5f.xx;
            float2 _61 = floor(position);
            float2 f = position - _61;
            int2 _64 = int2(_61);
            int2 _632 = clamp(_64, int2(0, 0), _53 - int2(1, 1));
            if (draw_sources.x != 0.0f)
            {
                int2 _646 = _632;
                _646.y = (_53.y - 1) - _646.y;
                _632 = _646;
            }
            float4 _665 = image.Load(int3(int3(_632, 0).xy, 0));
            if (!(draw_flags.y != 0.0f))
            {
                float4 _670 = _665;
                float3 _674 = _670.xyz * _670.w;
                float4 _1684 = _670;
                _1684.x = _674.x;
                _1684.y = _674.y;
                _1684.z = _674.z;
                _665 = _1684;
            }
            float3 _683;
            if (_665.w > 0.0f)
            {
                _683 = max(_665.xyz / _665.w.xxx, 0.0f.xxx);
            }
            else
            {
                _683 = 0.0f.xxx;
            }
            float _698 = dot(_683, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
            float _703 = _698 - bloomThreshold_threshold;
            float _706 = clamp(_703 + bloomThreshold_knee, 0.0f, 2.0f * bloomThreshold_knee);
            float _684;
            if (bloomThreshold_knee > 0.0f)
            {
                _684 = (_706 * _706) / ((4.0f * bloomThreshold_knee) + 9.9999997473787516355514526367188e-06f);
            }
            else
            {
                _684 = 0.0f;
            }
            float _685;
            if (_698 > 9.9999997473787516355514526367188e-06f)
            {
                _685 = max(_684, _703) / _698;
            }
            else
            {
                _685 = 0.0f;
            }
            int2 _727 = clamp(_64 + int2(1, 0), int2(0, 0), _53 - int2(1, 1));
            if (draw_sources.x != 0.0f)
            {
                int2 _741 = _727;
                _741.y = (_53.y - 1) - _741.y;
                _727 = _741;
            }
            float4 _760 = image.Load(int3(int3(_727, 0).xy, 0));
            if (!(draw_flags.y != 0.0f))
            {
                float4 _765 = _760;
                float3 _769 = _765.xyz * _765.w;
                float4 _1692 = _765;
                _1692.x = _769.x;
                _1692.y = _769.y;
                _1692.z = _769.z;
                _760 = _1692;
            }
            float3 _778;
            if (_760.w > 0.0f)
            {
                _778 = max(_760.xyz / _760.w.xxx, 0.0f.xxx);
            }
            else
            {
                _778 = 0.0f.xxx;
            }
            float _793 = dot(_778, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
            float _798 = _793 - bloomThreshold_threshold;
            float _801 = clamp(_798 + bloomThreshold_knee, 0.0f, 2.0f * bloomThreshold_knee);
            float _779;
            if (bloomThreshold_knee > 0.0f)
            {
                _779 = (_801 * _801) / ((4.0f * bloomThreshold_knee) + 9.9999997473787516355514526367188e-06f);
            }
            else
            {
                _779 = 0.0f;
            }
            float _780;
            if (_793 > 9.9999997473787516355514526367188e-06f)
            {
                _780 = max(_779, _798) / _793;
            }
            else
            {
                _780 = 0.0f;
            }
            float4 _228 = f.x.xxxx;
            int2 _822 = clamp(_64 + int2(0, 1), int2(0, 0), _53 - int2(1, 1));
            if (draw_sources.x != 0.0f)
            {
                int2 _836 = _822;
                _836.y = (_53.y - 1) - _836.y;
                _822 = _836;
            }
            float4 _855 = image.Load(int3(int3(_822, 0).xy, 0));
            if (!(draw_flags.y != 0.0f))
            {
                float4 _860 = _855;
                float3 _864 = _860.xyz * _860.w;
                float4 _1700 = _860;
                _1700.x = _864.x;
                _1700.y = _864.y;
                _1700.z = _864.z;
                _855 = _1700;
            }
            float3 _873;
            if (_855.w > 0.0f)
            {
                _873 = max(_855.xyz / _855.w.xxx, 0.0f.xxx);
            }
            else
            {
                _873 = 0.0f.xxx;
            }
            float _888 = dot(_873, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
            float _893 = _888 - bloomThreshold_threshold;
            float _896 = clamp(_893 + bloomThreshold_knee, 0.0f, 2.0f * bloomThreshold_knee);
            float _874;
            if (bloomThreshold_knee > 0.0f)
            {
                _874 = (_896 * _896) / ((4.0f * bloomThreshold_knee) + 9.9999997473787516355514526367188e-06f);
            }
            else
            {
                _874 = 0.0f;
            }
            float _875;
            if (_888 > 9.9999997473787516355514526367188e-06f)
            {
                _875 = max(_874, _893) / _888;
            }
            else
            {
                _875 = 0.0f;
            }
            int2 _917 = clamp(_64 + int2(1, 1), int2(0, 0), _53 - int2(1, 1));
            if (draw_sources.x != 0.0f)
            {
                int2 _931 = _917;
                _931.y = (_53.y - 1) - _931.y;
                _917 = _931;
            }
            float4 _950 = image.Load(int3(int3(_917, 0).xy, 0));
            if (!(draw_flags.y != 0.0f))
            {
                float4 _955 = _950;
                float3 _959 = _955.xyz * _955.w;
                float4 _1708 = _955;
                _1708.x = _959.x;
                _1708.y = _959.y;
                _1708.z = _959.z;
                _950 = _1708;
            }
            float3 _968;
            if (_950.w > 0.0f)
            {
                _968 = max(_950.xyz / _950.w.xxx, 0.0f.xxx);
            }
            else
            {
                _968 = 0.0f.xxx;
            }
            float _983 = dot(_968, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
            float _988 = _983 - bloomThreshold_threshold;
            float _991 = clamp(_988 + bloomThreshold_knee, 0.0f, 2.0f * bloomThreshold_knee);
            float _969;
            if (bloomThreshold_knee > 0.0f)
            {
                _969 = (_991 * _991) / ((4.0f * bloomThreshold_knee) + 9.9999997473787516355514526367188e-06f);
            }
            else
            {
                _969 = 0.0f;
            }
            float _970;
            if (_983 > 9.9999997473787516355514526367188e-06f)
            {
                _970 = max(_969, _988) / _983;
            }
            else
            {
                _970 = 0.0f;
            }
            float2 _1665 = input_maskcoord;
            float4 _1666 = input_lightColor;
            float3 _1667 = input_darkColor;
            float4 _1012 = lerp(lerp(float4((_683 * _685) * _665.w, _665.w), float4((_778 * _780) * _760.w, _760.w), _228), lerp(float4((_873 * _875) * _855.w, _855.w), float4((_968 * _970) * _950.w, _950.w), _228), f.y.xxxx);
            float _1013;
            if (draw_flags.z != 0.0f)
            {
                float2 _1162;
                if (draw_sources.y != 0.0f)
                {
                    _1162 = float2(_1665.x, 1.0f - _1665.y);
                }
                else
                {
                    _1162 = _1665;
                }
                float4 _1183 = maskImage.Sample(_maskImage_sampler, _1162);
                if (!(draw_flags.w != 0.0f))
                {
                    float4 _1188 = _1183;
                    float3 _1192 = _1188.xyz * _1188.w;
                    float4 _1714 = _1188;
                    _1714.x = _1192.x;
                    _1714.y = _1192.y;
                    _1714.z = _1192.z;
                    _1183 = _1714;
                }
                bool _1096;
                if (draw_flags.z == 2.0f)
                {
                    _1096 = true;
                }
                else
                {
                    _1096 = draw_flags.z == 4.0f;
                }
                float _1097;
                if (_1096)
                {
                    _1097 = dot(_1183.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
                }
                else
                {
                    _1097 = _1183.w;
                }
                if (draw_flags.z == 5.0f)
                {
                    _1096 = true;
                }
                else
                {
                    _1096 = draw_flags.z == 6.0f;
                }
                if (_1096)
                {
                    float3 _1098;
                    if (_1183.w > 0.0f)
                    {
                        _1098 = clamp(_1183.xyz / _1183.w.xxx, 0.0f.xxx, 1.0f.xxx);
                    }
                    else
                    {
                        _1098 = 0.0f.xxx;
                    }
                    float _1210;
                    if (_1098.x <= 0.003130800090730190277099609375f)
                    {
                        _1210 = 12.9200000762939453125f * _1098.x;
                    }
                    else
                    {
                        _1210 = (1.05499994754791259765625f * pow(_1098.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                    }
                    float _1222;
                    if (_1098.y <= 0.003130800090730190277099609375f)
                    {
                        _1222 = 12.9200000762939453125f * _1098.y;
                    }
                    else
                    {
                        _1222 = (1.05499994754791259765625f * pow(_1098.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                    }
                    float _1234;
                    if (_1098.z <= 0.003130800090730190277099609375f)
                    {
                        _1234 = 12.9200000762939453125f * _1098.z;
                    }
                    else
                    {
                        _1234 = (1.05499994754791259765625f * pow(_1098.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                    }
                    _1097 = dot(float3(_1210, _1222, _1234), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _1183.w;
                }
                if (draw_flags.z == 3.0f)
                {
                    _1096 = true;
                }
                else
                {
                    _1096 = draw_flags.z == 4.0f;
                }
                if (_1096)
                {
                    _1096 = true;
                }
                else
                {
                    _1096 = draw_flags.z == 6.0f;
                }
                if (_1096)
                {
                    _1097 = 1.0f - _1097;
                }
                _1013 = _1097;
            }
            else
            {
                _1013 = 1.0f;
            }
            float4 _1028 = _1012;
            float3 _1043 = (_1028.xyz * _1666.xyz) + ((_1028.w.xxx - _1028.xyz) * _1667);
            float4 _1720 = _1028;
            _1720.x = _1043.x;
            _1720.y = _1043.y;
            _1720.z = _1043.z;
            float4 _1052 = _1720 * _1666.w;
            _1012 = _1052;
            float4 _1014 = (_1052 * _1013) * float4(draw_tint.xyz * draw_tint.w, draw_tint.w);
            bool _1015;
            if (draw_sources.w != 0.0f)
            {
                _1015 = _1014.w > 0.0f;
            }
            else
            {
                _1015 = false;
            }
            if (_1015)
            {
                float3 _1083 = clamp(_1014.xyz / _1014.w.xxx, 0.0f.xxx, 1.0f.xxx);
                float _1248 = _1083.x;
                float _1255;
                if (_1248 <= 0.003130800090730190277099609375f)
                {
                    _1255 = 12.9200000762939453125f * _1248;
                }
                else
                {
                    _1255 = (1.05499994754791259765625f * pow(_1248, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _1250 = _1083.y;
                float _1267;
                if (_1250 <= 0.003130800090730190277099609375f)
                {
                    _1267 = 12.9200000762939453125f * _1250;
                }
                else
                {
                    _1267 = (1.05499994754791259765625f * pow(_1250, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _1252 = _1083.z;
                float _1279;
                if (_1252 <= 0.003130800090730190277099609375f)
                {
                    _1279 = 12.9200000762939453125f * _1252;
                }
                else
                {
                    _1279 = (1.05499994754791259765625f * pow(_1252, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float4 _1085 = _1014;
                float3 _1087 = float3(_1255, _1267, _1279) * _1085.w;
                float4 _1726 = _1085;
                _1726.x = _1087.x;
                _1726.y = _1087.y;
                _1726.z = _1087.z;
                _1014 = _1726;
            }
            entryPointParam_bloomThresholdFragment = _1014;
            break;
        }
        float2 _1298;
        if (draw_sources.x != 0.0f)
        {
            _1298 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
        }
        else
        {
            _1298 = input_texcoord;
        }
        float4 _1322 = image.Sample(_image_sampler, _1298);
        if (!(draw_flags.y != 0.0f))
        {
            float4 _1327 = _1322;
            float3 _1331 = _1327.xyz * _1327.w;
            float4 _1732 = _1327;
            _1732.x = _1331.x;
            _1732.y = _1331.y;
            _1732.z = _1331.z;
            _1322 = _1732;
        }
        float3 _1340;
        if (_1322.w > 0.0f)
        {
            _1340 = max(_1322.xyz / _1322.w.xxx, 0.0f.xxx);
        }
        else
        {
            _1340 = 0.0f.xxx;
        }
        float _1355 = dot(_1340, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
        float _1360 = _1355 - bloomThreshold_threshold;
        float _1363 = clamp(_1360 + bloomThreshold_knee, 0.0f, 2.0f * bloomThreshold_knee);
        float _1341;
        if (bloomThreshold_knee > 0.0f)
        {
            _1341 = (_1363 * _1363) / ((4.0f * bloomThreshold_knee) + 9.9999997473787516355514526367188e-06f);
        }
        else
        {
            _1341 = 0.0f;
        }
        float _1342;
        if (_1355 > 9.9999997473787516355514526367188e-06f)
        {
            _1342 = max(_1341, _1360) / _1355;
        }
        else
        {
            _1342 = 0.0f;
        }
        float2 _1674 = input_maskcoord;
        float4 _1675 = input_lightColor;
        float3 _1676 = input_darkColor;
        float4 _1384 = float4((_1340 * _1342) * _1322.w, _1322.w);
        float _1385;
        if (draw_flags.z != 0.0f)
        {
            float2 _1534;
            if (draw_sources.y != 0.0f)
            {
                _1534 = float2(_1674.x, 1.0f - _1674.y);
            }
            else
            {
                _1534 = _1674;
            }
            float4 _1555 = maskImage.Sample(_maskImage_sampler, _1534);
            if (!(draw_flags.w != 0.0f))
            {
                float4 _1560 = _1555;
                float3 _1564 = _1560.xyz * _1560.w;
                float4 _1738 = _1560;
                _1738.x = _1564.x;
                _1738.y = _1564.y;
                _1738.z = _1564.z;
                _1555 = _1738;
            }
            bool _1468;
            if (draw_flags.z == 2.0f)
            {
                _1468 = true;
            }
            else
            {
                _1468 = draw_flags.z == 4.0f;
            }
            float _1469;
            if (_1468)
            {
                _1469 = dot(_1555.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
            }
            else
            {
                _1469 = _1555.w;
            }
            if (draw_flags.z == 5.0f)
            {
                _1468 = true;
            }
            else
            {
                _1468 = draw_flags.z == 6.0f;
            }
            if (_1468)
            {
                float3 _1470;
                if (_1555.w > 0.0f)
                {
                    _1470 = clamp(_1555.xyz / _1555.w.xxx, 0.0f.xxx, 1.0f.xxx);
                }
                else
                {
                    _1470 = 0.0f.xxx;
                }
                float _1582;
                if (_1470.x <= 0.003130800090730190277099609375f)
                {
                    _1582 = 12.9200000762939453125f * _1470.x;
                }
                else
                {
                    _1582 = (1.05499994754791259765625f * pow(_1470.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _1594;
                if (_1470.y <= 0.003130800090730190277099609375f)
                {
                    _1594 = 12.9200000762939453125f * _1470.y;
                }
                else
                {
                    _1594 = (1.05499994754791259765625f * pow(_1470.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _1606;
                if (_1470.z <= 0.003130800090730190277099609375f)
                {
                    _1606 = 12.9200000762939453125f * _1470.z;
                }
                else
                {
                    _1606 = (1.05499994754791259765625f * pow(_1470.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                _1469 = dot(float3(_1582, _1594, _1606), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _1555.w;
            }
            if (draw_flags.z == 3.0f)
            {
                _1468 = true;
            }
            else
            {
                _1468 = draw_flags.z == 4.0f;
            }
            if (_1468)
            {
                _1468 = true;
            }
            else
            {
                _1468 = draw_flags.z == 6.0f;
            }
            if (_1468)
            {
                _1469 = 1.0f - _1469;
            }
            _1385 = _1469;
        }
        else
        {
            _1385 = 1.0f;
        }
        float4 _1400 = _1384;
        float3 _1415 = (_1400.xyz * _1675.xyz) + ((_1400.w.xxx - _1400.xyz) * _1676);
        float4 _1744 = _1400;
        _1744.x = _1415.x;
        _1744.y = _1415.y;
        _1744.z = _1415.z;
        float4 _1424 = _1744 * _1675.w;
        _1384 = _1424;
        float4 _1386 = (_1424 * _1385) * float4(draw_tint.xyz * draw_tint.w, draw_tint.w);
        bool _1387;
        if (draw_sources.w != 0.0f)
        {
            _1387 = _1386.w > 0.0f;
        }
        else
        {
            _1387 = false;
        }
        if (_1387)
        {
            float3 _1455 = clamp(_1386.xyz / _1386.w.xxx, 0.0f.xxx, 1.0f.xxx);
            float _1620 = _1455.x;
            float _1627;
            if (_1620 <= 0.003130800090730190277099609375f)
            {
                _1627 = 12.9200000762939453125f * _1620;
            }
            else
            {
                _1627 = (1.05499994754791259765625f * pow(_1620, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _1622 = _1455.y;
            float _1639;
            if (_1622 <= 0.003130800090730190277099609375f)
            {
                _1639 = 12.9200000762939453125f * _1622;
            }
            else
            {
                _1639 = (1.05499994754791259765625f * pow(_1622, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _1624 = _1455.z;
            float _1651;
            if (_1624 <= 0.003130800090730190277099609375f)
            {
                _1651 = 12.9200000762939453125f * _1624;
            }
            else
            {
                _1651 = (1.05499994754791259765625f * pow(_1624, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float4 _1457 = _1386;
            float3 _1459 = float3(_1627, _1639, _1651) * _1457.w;
            float4 _1750 = _1457;
            _1750.x = _1459.x;
            _1750.y = _1459.y;
            _1750.z = _1459.z;
            _1386 = _1750;
        }
        entryPointParam_bloomThresholdFragment = _1386;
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
    stage_output.entryPointParam_bloomThresholdFragment = entryPointParam_bloomThresholdFragment;
    return stage_output;
}
