#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

struct _Array_std140_vector_float_4_35
{
    float4 data[35];
};

struct Draw2D_std140
{
    float4x4 transform;
    float4 region;
    float4 tint;
    float4 flags;
    float4 sources;
    float4 target;
    _Array_std140_vector_float_4_35 g;
};

struct toneMapFragment_out
{
    float4 entryPointParam_toneMapFragment [[color(0)]];
};

struct toneMapFragment_in
{
    float2 input_texcoord [[user(locn0)]];
    float2 input_maskcoord [[user(locn1)]];
    float4 input_lightColor [[user(locn3)]];
    float3 input_darkColor [[user(locn4)]];
};

fragment toneMapFragment_out toneMapFragment(toneMapFragment_in in [[stage_in]], constant Draw2D_std140& draw [[buffer(2)]], texture2d<float> image [[texture(0)]], texture2d<float> maskImage [[texture(1)]], sampler imageSmplr [[sampler(0)]], sampler maskImageSmplr [[sampler(1)]])
{
    toneMapFragment_out out = {};
    do
    {
        float2 _550;
        if (draw.sources.x != 0.0)
        {
            _550 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
        }
        else
        {
            _550 = in.input_texcoord;
        }
        float4 _574 = image.sample(imageSmplr, _550);
        if (!(draw.flags.y != 0.0))
        {
            float4 _579 = _574;
            float3 _583 = _579.xyz * _579.w;
            float4 _1177 = _579;
            _1177.x = _583.x;
            _1177.y = _583.y;
            _1177.z = _583.z;
            _574 = _1177;
        }
        if (_574.w <= 0.0)
        {
            float2 _1161 = in.input_maskcoord;
            float4 _1162 = in.input_lightColor;
            float3 _1163 = in.input_darkColor;
            float4 _592 = float4(0.0);
            float _593;
            if (draw.flags.z != 0.0)
            {
                float2 _742;
                if (draw.sources.y != 0.0)
                {
                    _742 = float2(_1161.x, 1.0 - _1161.y);
                }
                else
                {
                    _742 = _1161;
                }
                float4 _763 = maskImage.sample(maskImageSmplr, _742);
                if (!(draw.flags.w != 0.0))
                {
                    float4 _768 = _763;
                    float3 _772 = _768.xyz * _768.w;
                    float4 _1183 = _768;
                    _1183.x = _772.x;
                    _1183.y = _772.y;
                    _1183.z = _772.z;
                    _763 = _1183;
                }
                bool _676;
                if (draw.flags.z == 2.0)
                {
                    _676 = true;
                }
                else
                {
                    _676 = draw.flags.z == 4.0;
                }
                float _677;
                if (_676)
                {
                    _677 = dot(_763.xyz, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
                }
                else
                {
                    _677 = _763.w;
                }
                if (draw.flags.z == 5.0)
                {
                    _676 = true;
                }
                else
                {
                    _676 = draw.flags.z == 6.0;
                }
                if (_676)
                {
                    float3 _678;
                    if (_763.w > 0.0)
                    {
                        _678 = fast::clamp(_763.xyz / float3(_763.w), float3(0.0), float3(1.0));
                    }
                    else
                    {
                        _678 = float3(0.0);
                    }
                    float _790;
                    if (_678.x <= 0.003130800090730190277099609375)
                    {
                        _790 = 12.9200000762939453125 * _678.x;
                    }
                    else
                    {
                        _790 = (1.05499994754791259765625 * powr(_678.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                    }
                    float _802;
                    if (_678.y <= 0.003130800090730190277099609375)
                    {
                        _802 = 12.9200000762939453125 * _678.y;
                    }
                    else
                    {
                        _802 = (1.05499994754791259765625 * powr(_678.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                    }
                    float _814;
                    if (_678.z <= 0.003130800090730190277099609375)
                    {
                        _814 = 12.9200000762939453125 * _678.z;
                    }
                    else
                    {
                        _814 = (1.05499994754791259765625 * powr(_678.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                    }
                    _677 = dot(float3(_790, _802, _814), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _763.w;
                }
                if (draw.flags.z == 3.0)
                {
                    _676 = true;
                }
                else
                {
                    _676 = draw.flags.z == 4.0;
                }
                if (_676)
                {
                    _676 = true;
                }
                else
                {
                    _676 = draw.flags.z == 6.0;
                }
                if (_676)
                {
                    _677 = 1.0 - _677;
                }
                _593 = _677;
            }
            else
            {
                _593 = 1.0;
            }
            float4 _608 = _592;
            float3 _623 = (_608.xyz * _1162.xyz) + ((float3(_608.w) - _608.xyz) * _1163);
            float4 _1189 = _608;
            _1189.x = _623.x;
            _1189.y = _623.y;
            _1189.z = _623.z;
            float4 _632 = _1189 * _1162.w;
            _592 = _632;
            float4 _594 = (_632 * _593) * float4(draw.tint.xyz * draw.tint.w, draw.tint.w);
            bool _595;
            if (draw.sources.w != 0.0)
            {
                _595 = _594.w > 0.0;
            }
            else
            {
                _595 = false;
            }
            if (_595)
            {
                float3 _663 = fast::clamp(_594.xyz / float3(_594.w), float3(0.0), float3(1.0));
                float _828 = _663.x;
                float _835;
                if (_828 <= 0.003130800090730190277099609375)
                {
                    _835 = 12.9200000762939453125 * _828;
                }
                else
                {
                    _835 = (1.05499994754791259765625 * powr(_828, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _830 = _663.y;
                float _847;
                if (_830 <= 0.003130800090730190277099609375)
                {
                    _847 = 12.9200000762939453125 * _830;
                }
                else
                {
                    _847 = (1.05499994754791259765625 * powr(_830, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _832 = _663.z;
                float _859;
                if (_832 <= 0.003130800090730190277099609375)
                {
                    _859 = 12.9200000762939453125 * _832;
                }
                else
                {
                    _859 = (1.05499994754791259765625 * powr(_832, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float4 _665 = _594;
                float3 _667 = float3(_835, _847, _859) * _665.w;
                float4 _1195 = _665;
                _1195.x = _667.x;
                _1195.y = _667.y;
                _1195.z = _667.z;
                _594 = _1195;
            }
            out.entryPointParam_toneMapFragment = _594;
            break;
        }
        float3 exposed = precise::max(_574.xyz / float3(_574.w), float3(0.0)) * draw.g.data[29].y;
        float3 mapped;
        if (draw.g.data[29].z > 1.5)
        {
            mapped = fast::clamp((exposed * ((exposed * 2.5099999904632568359375) + float3(0.02999999932944774627685546875))) / ((exposed * ((exposed * 2.4300000667572021484375) + float3(0.589999973773956298828125))) + float3(0.14000000059604644775390625)), float3(0.0), float3(1.0));
        }
        else
        {
            if (draw.g.data[29].z > 0.5)
            {
                float _501 = dot(exposed, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
                mapped = fast::clamp(exposed * ((_501 / (1.0 + (_501 * 0.550000011920928955078125))) / precise::max(_501, 9.9999997473787516355514526367188e-06)), float3(0.0), float3(1.0));
            }
            else
            {
                mapped = float3(1.0) - (float3(1.0) / (float3(1.0) + exposed));
            }
        }
        float2 _1167 = in.input_maskcoord;
        float4 _1168 = in.input_lightColor;
        float3 _1169 = in.input_darkColor;
        float4 _877 = float4(mapped * _574.w, _574.w);
        float _878;
        if (draw.flags.z != 0.0)
        {
            float2 _1027;
            if (draw.sources.y != 0.0)
            {
                _1027 = float2(_1167.x, 1.0 - _1167.y);
            }
            else
            {
                _1027 = _1167;
            }
            float4 _1048 = maskImage.sample(maskImageSmplr, _1027);
            if (!(draw.flags.w != 0.0))
            {
                float4 _1053 = _1048;
                float3 _1057 = _1053.xyz * _1053.w;
                float4 _1201 = _1053;
                _1201.x = _1057.x;
                _1201.y = _1057.y;
                _1201.z = _1057.z;
                _1048 = _1201;
            }
            bool _961;
            if (draw.flags.z == 2.0)
            {
                _961 = true;
            }
            else
            {
                _961 = draw.flags.z == 4.0;
            }
            float _962;
            if (_961)
            {
                _962 = dot(_1048.xyz, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
            }
            else
            {
                _962 = _1048.w;
            }
            if (draw.flags.z == 5.0)
            {
                _961 = true;
            }
            else
            {
                _961 = draw.flags.z == 6.0;
            }
            if (_961)
            {
                float3 _963;
                if (_1048.w > 0.0)
                {
                    _963 = fast::clamp(_1048.xyz / float3(_1048.w), float3(0.0), float3(1.0));
                }
                else
                {
                    _963 = float3(0.0);
                }
                float _1075;
                if (_963.x <= 0.003130800090730190277099609375)
                {
                    _1075 = 12.9200000762939453125 * _963.x;
                }
                else
                {
                    _1075 = (1.05499994754791259765625 * powr(_963.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _1087;
                if (_963.y <= 0.003130800090730190277099609375)
                {
                    _1087 = 12.9200000762939453125 * _963.y;
                }
                else
                {
                    _1087 = (1.05499994754791259765625 * powr(_963.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _1099;
                if (_963.z <= 0.003130800090730190277099609375)
                {
                    _1099 = 12.9200000762939453125 * _963.z;
                }
                else
                {
                    _1099 = (1.05499994754791259765625 * powr(_963.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                _962 = dot(float3(_1075, _1087, _1099), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _1048.w;
            }
            if (draw.flags.z == 3.0)
            {
                _961 = true;
            }
            else
            {
                _961 = draw.flags.z == 4.0;
            }
            if (_961)
            {
                _961 = true;
            }
            else
            {
                _961 = draw.flags.z == 6.0;
            }
            if (_961)
            {
                _962 = 1.0 - _962;
            }
            _878 = _962;
        }
        else
        {
            _878 = 1.0;
        }
        float4 _893 = _877;
        float3 _908 = (_893.xyz * _1168.xyz) + ((float3(_893.w) - _893.xyz) * _1169);
        float4 _1207 = _893;
        _1207.x = _908.x;
        _1207.y = _908.y;
        _1207.z = _908.z;
        float4 _917 = _1207 * _1168.w;
        _877 = _917;
        float4 _879 = (_917 * _878) * float4(draw.tint.xyz * draw.tint.w, draw.tint.w);
        bool _880;
        if (draw.sources.w != 0.0)
        {
            _880 = _879.w > 0.0;
        }
        else
        {
            _880 = false;
        }
        if (_880)
        {
            float3 _948 = fast::clamp(_879.xyz / float3(_879.w), float3(0.0), float3(1.0));
            float _1113 = _948.x;
            float _1120;
            if (_1113 <= 0.003130800090730190277099609375)
            {
                _1120 = 12.9200000762939453125 * _1113;
            }
            else
            {
                _1120 = (1.05499994754791259765625 * powr(_1113, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _1115 = _948.y;
            float _1132;
            if (_1115 <= 0.003130800090730190277099609375)
            {
                _1132 = 12.9200000762939453125 * _1115;
            }
            else
            {
                _1132 = (1.05499994754791259765625 * powr(_1115, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _1117 = _948.z;
            float _1144;
            if (_1117 <= 0.003130800090730190277099609375)
            {
                _1144 = 12.9200000762939453125 * _1117;
            }
            else
            {
                _1144 = (1.05499994754791259765625 * powr(_1117, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float4 _950 = _879;
            float3 _952 = float3(_1120, _1132, _1144) * _950.w;
            float4 _1213 = _950;
            _1213.x = _952.x;
            _1213.y = _952.y;
            _1213.z = _952.z;
            _879 = _1213;
        }
        out.entryPointParam_toneMapFragment = _879;
        break;
    } while(false);
    return out;
}

