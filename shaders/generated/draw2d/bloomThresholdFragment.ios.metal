#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

struct BloomThresholdParams_std140
{
    float threshold;
    float knee;
    float downsample;
};

struct Draw2D_std140
{
    float4x4 transform;
    float4 region;
    float4 tint;
    float4 flags;
    float4 sources;
    float4 target;
};

struct bloomThresholdFragment_out
{
    float4 entryPointParam_bloomThresholdFragment [[color(0)]];
};

struct bloomThresholdFragment_in
{
    float2 input_texcoord [[user(locn0)]];
    float2 input_maskcoord [[user(locn1)]];
    float4 input_lightColor [[user(locn3)]];
    float3 input_darkColor [[user(locn4)]];
};

fragment bloomThresholdFragment_out bloomThresholdFragment(bloomThresholdFragment_in in [[stage_in]], constant Draw2D_std140& draw [[buffer(2)]], constant BloomThresholdParams_std140& bloomThreshold [[buffer(4)]], texture2d<float> image [[texture(0)]], texture2d<float> maskImage [[texture(1)]], sampler imageSmplr [[sampler(0)]], sampler maskImageSmplr [[sampler(1)]])
{
    bloomThresholdFragment_out out = {};
    do
    {
        if (bloomThreshold.downsample > 0.5)
        {
            int2 _53 = int2(uint2(uint2(image.get_width(), image.get_height())));
            float2 position = (in.input_texcoord * float2(_53)) - float2(0.5);
            float2 _61 = floor(position);
            float2 f = position - _61;
            int2 _64 = int2(_61);
            int2 _632 = clamp(_64, int2(0), _53 - int2(1));
            if (draw.sources.x != 0.0)
            {
                int2 _646 = _632;
                _646.y = (_53.y - 1) - _646.y;
                _632 = _646;
            }
            float4 _665 = image.read(uint2(int3(_632, 0).xy), 0);
            if (!(draw.flags.y != 0.0))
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
            if (_665.w > 0.0)
            {
                _683 = precise::max(_665.xyz / float3(_665.w), float3(0.0));
            }
            else
            {
                _683 = float3(0.0);
            }
            float _698 = dot(_683, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
            float _703 = _698 - bloomThreshold.threshold;
            float _706 = fast::clamp(_703 + bloomThreshold.knee, 0.0, 2.0 * bloomThreshold.knee);
            float _684;
            if (bloomThreshold.knee > 0.0)
            {
                _684 = (_706 * _706) / ((4.0 * bloomThreshold.knee) + 9.9999997473787516355514526367188e-06);
            }
            else
            {
                _684 = 0.0;
            }
            float _685;
            if (_698 > 9.9999997473787516355514526367188e-06)
            {
                _685 = precise::max(_684, _703) / _698;
            }
            else
            {
                _685 = 0.0;
            }
            int2 _727 = clamp(_64 + int2(1, 0), int2(0), _53 - int2(1));
            if (draw.sources.x != 0.0)
            {
                int2 _741 = _727;
                _741.y = (_53.y - 1) - _741.y;
                _727 = _741;
            }
            float4 _760 = image.read(uint2(int3(_727, 0).xy), 0);
            if (!(draw.flags.y != 0.0))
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
            if (_760.w > 0.0)
            {
                _778 = precise::max(_760.xyz / float3(_760.w), float3(0.0));
            }
            else
            {
                _778 = float3(0.0);
            }
            float _793 = dot(_778, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
            float _798 = _793 - bloomThreshold.threshold;
            float _801 = fast::clamp(_798 + bloomThreshold.knee, 0.0, 2.0 * bloomThreshold.knee);
            float _779;
            if (bloomThreshold.knee > 0.0)
            {
                _779 = (_801 * _801) / ((4.0 * bloomThreshold.knee) + 9.9999997473787516355514526367188e-06);
            }
            else
            {
                _779 = 0.0;
            }
            float _780;
            if (_793 > 9.9999997473787516355514526367188e-06)
            {
                _780 = precise::max(_779, _798) / _793;
            }
            else
            {
                _780 = 0.0;
            }
            float4 _228 = float4(f.x);
            int2 _822 = clamp(_64 + int2(0, 1), int2(0), _53 - int2(1));
            if (draw.sources.x != 0.0)
            {
                int2 _836 = _822;
                _836.y = (_53.y - 1) - _836.y;
                _822 = _836;
            }
            float4 _855 = image.read(uint2(int3(_822, 0).xy), 0);
            if (!(draw.flags.y != 0.0))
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
            if (_855.w > 0.0)
            {
                _873 = precise::max(_855.xyz / float3(_855.w), float3(0.0));
            }
            else
            {
                _873 = float3(0.0);
            }
            float _888 = dot(_873, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
            float _893 = _888 - bloomThreshold.threshold;
            float _896 = fast::clamp(_893 + bloomThreshold.knee, 0.0, 2.0 * bloomThreshold.knee);
            float _874;
            if (bloomThreshold.knee > 0.0)
            {
                _874 = (_896 * _896) / ((4.0 * bloomThreshold.knee) + 9.9999997473787516355514526367188e-06);
            }
            else
            {
                _874 = 0.0;
            }
            float _875;
            if (_888 > 9.9999997473787516355514526367188e-06)
            {
                _875 = precise::max(_874, _893) / _888;
            }
            else
            {
                _875 = 0.0;
            }
            int2 _917 = clamp(_64 + int2(1), int2(0), _53 - int2(1));
            if (draw.sources.x != 0.0)
            {
                int2 _931 = _917;
                _931.y = (_53.y - 1) - _931.y;
                _917 = _931;
            }
            float4 _950 = image.read(uint2(int3(_917, 0).xy), 0);
            if (!(draw.flags.y != 0.0))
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
            if (_950.w > 0.0)
            {
                _968 = precise::max(_950.xyz / float3(_950.w), float3(0.0));
            }
            else
            {
                _968 = float3(0.0);
            }
            float _983 = dot(_968, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
            float _988 = _983 - bloomThreshold.threshold;
            float _991 = fast::clamp(_988 + bloomThreshold.knee, 0.0, 2.0 * bloomThreshold.knee);
            float _969;
            if (bloomThreshold.knee > 0.0)
            {
                _969 = (_991 * _991) / ((4.0 * bloomThreshold.knee) + 9.9999997473787516355514526367188e-06);
            }
            else
            {
                _969 = 0.0;
            }
            float _970;
            if (_983 > 9.9999997473787516355514526367188e-06)
            {
                _970 = precise::max(_969, _988) / _983;
            }
            else
            {
                _970 = 0.0;
            }
            float2 _1665 = in.input_maskcoord;
            float4 _1666 = in.input_lightColor;
            float3 _1667 = in.input_darkColor;
            float4 _1012 = mix(mix(float4((_683 * _685) * _665.w, _665.w), float4((_778 * _780) * _760.w, _760.w), _228), mix(float4((_873 * _875) * _855.w, _855.w), float4((_968 * _970) * _950.w, _950.w), _228), float4(f.y));
            float _1013;
            if (draw.flags.z != 0.0)
            {
                float2 _1162;
                if (draw.sources.y != 0.0)
                {
                    _1162 = float2(_1665.x, 1.0 - _1665.y);
                }
                else
                {
                    _1162 = _1665;
                }
                float4 _1183 = maskImage.sample(maskImageSmplr, _1162);
                if (!(draw.flags.w != 0.0))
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
                if (draw.flags.z == 2.0)
                {
                    _1096 = true;
                }
                else
                {
                    _1096 = draw.flags.z == 4.0;
                }
                float _1097;
                if (_1096)
                {
                    _1097 = dot(_1183.xyz, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
                }
                else
                {
                    _1097 = _1183.w;
                }
                if (draw.flags.z == 5.0)
                {
                    _1096 = true;
                }
                else
                {
                    _1096 = draw.flags.z == 6.0;
                }
                if (_1096)
                {
                    float3 _1098;
                    if (_1183.w > 0.0)
                    {
                        _1098 = fast::clamp(_1183.xyz / float3(_1183.w), float3(0.0), float3(1.0));
                    }
                    else
                    {
                        _1098 = float3(0.0);
                    }
                    float _1210;
                    if (_1098.x <= 0.003130800090730190277099609375)
                    {
                        _1210 = 12.9200000762939453125 * _1098.x;
                    }
                    else
                    {
                        _1210 = (1.05499994754791259765625 * powr(_1098.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                    }
                    float _1222;
                    if (_1098.y <= 0.003130800090730190277099609375)
                    {
                        _1222 = 12.9200000762939453125 * _1098.y;
                    }
                    else
                    {
                        _1222 = (1.05499994754791259765625 * powr(_1098.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                    }
                    float _1234;
                    if (_1098.z <= 0.003130800090730190277099609375)
                    {
                        _1234 = 12.9200000762939453125 * _1098.z;
                    }
                    else
                    {
                        _1234 = (1.05499994754791259765625 * powr(_1098.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                    }
                    _1097 = dot(float3(_1210, _1222, _1234), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _1183.w;
                }
                if (draw.flags.z == 3.0)
                {
                    _1096 = true;
                }
                else
                {
                    _1096 = draw.flags.z == 4.0;
                }
                if (_1096)
                {
                    _1096 = true;
                }
                else
                {
                    _1096 = draw.flags.z == 6.0;
                }
                if (_1096)
                {
                    _1097 = 1.0 - _1097;
                }
                _1013 = _1097;
            }
            else
            {
                _1013 = 1.0;
            }
            float4 _1028 = _1012;
            float3 _1043 = (_1028.xyz * _1666.xyz) + ((float3(_1028.w) - _1028.xyz) * _1667);
            float4 _1720 = _1028;
            _1720.x = _1043.x;
            _1720.y = _1043.y;
            _1720.z = _1043.z;
            float4 _1052 = _1720 * _1666.w;
            _1012 = _1052;
            float4 _1014 = (_1052 * _1013) * float4(draw.tint.xyz * draw.tint.w, draw.tint.w);
            bool _1015;
            if (draw.sources.w != 0.0)
            {
                _1015 = _1014.w > 0.0;
            }
            else
            {
                _1015 = false;
            }
            if (_1015)
            {
                float3 _1083 = fast::clamp(_1014.xyz / float3(_1014.w), float3(0.0), float3(1.0));
                float _1248 = _1083.x;
                float _1255;
                if (_1248 <= 0.003130800090730190277099609375)
                {
                    _1255 = 12.9200000762939453125 * _1248;
                }
                else
                {
                    _1255 = (1.05499994754791259765625 * powr(_1248, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _1250 = _1083.y;
                float _1267;
                if (_1250 <= 0.003130800090730190277099609375)
                {
                    _1267 = 12.9200000762939453125 * _1250;
                }
                else
                {
                    _1267 = (1.05499994754791259765625 * powr(_1250, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _1252 = _1083.z;
                float _1279;
                if (_1252 <= 0.003130800090730190277099609375)
                {
                    _1279 = 12.9200000762939453125 * _1252;
                }
                else
                {
                    _1279 = (1.05499994754791259765625 * powr(_1252, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float4 _1085 = _1014;
                float3 _1087 = float3(_1255, _1267, _1279) * _1085.w;
                float4 _1726 = _1085;
                _1726.x = _1087.x;
                _1726.y = _1087.y;
                _1726.z = _1087.z;
                _1014 = _1726;
            }
            out.entryPointParam_bloomThresholdFragment = _1014;
            break;
        }
        float2 _1298;
        if (draw.sources.x != 0.0)
        {
            _1298 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
        }
        else
        {
            _1298 = in.input_texcoord;
        }
        float4 _1322 = image.sample(imageSmplr, _1298);
        if (!(draw.flags.y != 0.0))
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
        if (_1322.w > 0.0)
        {
            _1340 = precise::max(_1322.xyz / float3(_1322.w), float3(0.0));
        }
        else
        {
            _1340 = float3(0.0);
        }
        float _1355 = dot(_1340, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
        float _1360 = _1355 - bloomThreshold.threshold;
        float _1363 = fast::clamp(_1360 + bloomThreshold.knee, 0.0, 2.0 * bloomThreshold.knee);
        float _1341;
        if (bloomThreshold.knee > 0.0)
        {
            _1341 = (_1363 * _1363) / ((4.0 * bloomThreshold.knee) + 9.9999997473787516355514526367188e-06);
        }
        else
        {
            _1341 = 0.0;
        }
        float _1342;
        if (_1355 > 9.9999997473787516355514526367188e-06)
        {
            _1342 = precise::max(_1341, _1360) / _1355;
        }
        else
        {
            _1342 = 0.0;
        }
        float2 _1674 = in.input_maskcoord;
        float4 _1675 = in.input_lightColor;
        float3 _1676 = in.input_darkColor;
        float4 _1384 = float4((_1340 * _1342) * _1322.w, _1322.w);
        float _1385;
        if (draw.flags.z != 0.0)
        {
            float2 _1534;
            if (draw.sources.y != 0.0)
            {
                _1534 = float2(_1674.x, 1.0 - _1674.y);
            }
            else
            {
                _1534 = _1674;
            }
            float4 _1555 = maskImage.sample(maskImageSmplr, _1534);
            if (!(draw.flags.w != 0.0))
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
            if (draw.flags.z == 2.0)
            {
                _1468 = true;
            }
            else
            {
                _1468 = draw.flags.z == 4.0;
            }
            float _1469;
            if (_1468)
            {
                _1469 = dot(_1555.xyz, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
            }
            else
            {
                _1469 = _1555.w;
            }
            if (draw.flags.z == 5.0)
            {
                _1468 = true;
            }
            else
            {
                _1468 = draw.flags.z == 6.0;
            }
            if (_1468)
            {
                float3 _1470;
                if (_1555.w > 0.0)
                {
                    _1470 = fast::clamp(_1555.xyz / float3(_1555.w), float3(0.0), float3(1.0));
                }
                else
                {
                    _1470 = float3(0.0);
                }
                float _1582;
                if (_1470.x <= 0.003130800090730190277099609375)
                {
                    _1582 = 12.9200000762939453125 * _1470.x;
                }
                else
                {
                    _1582 = (1.05499994754791259765625 * powr(_1470.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _1594;
                if (_1470.y <= 0.003130800090730190277099609375)
                {
                    _1594 = 12.9200000762939453125 * _1470.y;
                }
                else
                {
                    _1594 = (1.05499994754791259765625 * powr(_1470.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _1606;
                if (_1470.z <= 0.003130800090730190277099609375)
                {
                    _1606 = 12.9200000762939453125 * _1470.z;
                }
                else
                {
                    _1606 = (1.05499994754791259765625 * powr(_1470.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                _1469 = dot(float3(_1582, _1594, _1606), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _1555.w;
            }
            if (draw.flags.z == 3.0)
            {
                _1468 = true;
            }
            else
            {
                _1468 = draw.flags.z == 4.0;
            }
            if (_1468)
            {
                _1468 = true;
            }
            else
            {
                _1468 = draw.flags.z == 6.0;
            }
            if (_1468)
            {
                _1469 = 1.0 - _1469;
            }
            _1385 = _1469;
        }
        else
        {
            _1385 = 1.0;
        }
        float4 _1400 = _1384;
        float3 _1415 = (_1400.xyz * _1675.xyz) + ((float3(_1400.w) - _1400.xyz) * _1676);
        float4 _1744 = _1400;
        _1744.x = _1415.x;
        _1744.y = _1415.y;
        _1744.z = _1415.z;
        float4 _1424 = _1744 * _1675.w;
        _1384 = _1424;
        float4 _1386 = (_1424 * _1385) * float4(draw.tint.xyz * draw.tint.w, draw.tint.w);
        bool _1387;
        if (draw.sources.w != 0.0)
        {
            _1387 = _1386.w > 0.0;
        }
        else
        {
            _1387 = false;
        }
        if (_1387)
        {
            float3 _1455 = fast::clamp(_1386.xyz / float3(_1386.w), float3(0.0), float3(1.0));
            float _1620 = _1455.x;
            float _1627;
            if (_1620 <= 0.003130800090730190277099609375)
            {
                _1627 = 12.9200000762939453125 * _1620;
            }
            else
            {
                _1627 = (1.05499994754791259765625 * powr(_1620, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _1622 = _1455.y;
            float _1639;
            if (_1622 <= 0.003130800090730190277099609375)
            {
                _1639 = 12.9200000762939453125 * _1622;
            }
            else
            {
                _1639 = (1.05499994754791259765625 * powr(_1622, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _1624 = _1455.z;
            float _1651;
            if (_1624 <= 0.003130800090730190277099609375)
            {
                _1651 = 12.9200000762939453125 * _1624;
            }
            else
            {
                _1651 = (1.05499994754791259765625 * powr(_1624, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float4 _1457 = _1386;
            float3 _1459 = float3(_1627, _1639, _1651) * _1457.w;
            float4 _1750 = _1457;
            _1750.x = _1459.x;
            _1750.y = _1459.y;
            _1750.z = _1459.z;
            _1386 = _1750;
        }
        out.entryPointParam_bloomThresholdFragment = _1386;
        break;
    } while(false);
    return out;
}

