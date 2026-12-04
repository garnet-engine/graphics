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

struct ToneMapParams_std140
{
    float exposure;
    float curve;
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

fragment toneMapFragment_out toneMapFragment(toneMapFragment_in in [[stage_in]], constant Draw2D_std140& draw [[buffer(2)]], constant ToneMapParams_std140& toneMap [[buffer(4)]], texture2d<float> image [[texture(0)]], texture2d<float> maskImage [[texture(1)]], sampler imageSmplr [[sampler(0)]], sampler maskImageSmplr [[sampler(1)]])
{
    toneMapFragment_out out = {};
    do
    {
        float2 _548;
        if (draw.sources.x != 0.0)
        {
            _548 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
        }
        else
        {
            _548 = in.input_texcoord;
        }
        float4 _572 = image.sample(imageSmplr, _548);
        if (!(draw.flags.y != 0.0))
        {
            float4 _577 = _572;
            float3 _581 = _577.xyz * _577.w;
            float4 _1207 = _577;
            _1207.x = _581.x;
            _1207.y = _581.y;
            _1207.z = _581.z;
            _572 = _1207;
        }
        if (_572.w <= 0.0)
        {
            float2 _1191 = in.input_maskcoord;
            float4 _1192 = in.input_lightColor;
            float3 _1193 = in.input_darkColor;
            float4 _590 = float4(0.0);
            float _591;
            if (draw.flags.z != 0.0)
            {
                float2 _740;
                if (draw.sources.y != 0.0)
                {
                    _740 = float2(_1191.x, 1.0 - _1191.y);
                }
                else
                {
                    _740 = _1191;
                }
                float4 _761 = maskImage.sample(maskImageSmplr, _740);
                if (!(draw.flags.w != 0.0))
                {
                    float4 _766 = _761;
                    float3 _770 = _766.xyz * _766.w;
                    float4 _1213 = _766;
                    _1213.x = _770.x;
                    _1213.y = _770.y;
                    _1213.z = _770.z;
                    _761 = _1213;
                }
                bool _674;
                if (draw.flags.z == 2.0)
                {
                    _674 = true;
                }
                else
                {
                    _674 = draw.flags.z == 4.0;
                }
                float _675;
                if (_674)
                {
                    _675 = dot(_761.xyz, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
                }
                else
                {
                    _675 = _761.w;
                }
                if (draw.flags.z == 5.0)
                {
                    _674 = true;
                }
                else
                {
                    _674 = draw.flags.z == 6.0;
                }
                if (_674)
                {
                    float3 _676;
                    if (_761.w > 0.0)
                    {
                        _676 = fast::clamp(_761.xyz / float3(_761.w), float3(0.0), float3(1.0));
                    }
                    else
                    {
                        _676 = float3(0.0);
                    }
                    float _788;
                    if (_676.x <= 0.003130800090730190277099609375)
                    {
                        _788 = 12.9200000762939453125 * _676.x;
                    }
                    else
                    {
                        _788 = (1.05499994754791259765625 * powr(_676.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                    }
                    float _800;
                    if (_676.y <= 0.003130800090730190277099609375)
                    {
                        _800 = 12.9200000762939453125 * _676.y;
                    }
                    else
                    {
                        _800 = (1.05499994754791259765625 * powr(_676.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                    }
                    float _812;
                    if (_676.z <= 0.003130800090730190277099609375)
                    {
                        _812 = 12.9200000762939453125 * _676.z;
                    }
                    else
                    {
                        _812 = (1.05499994754791259765625 * powr(_676.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                    }
                    _675 = dot(float3(_788, _800, _812), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _761.w;
                }
                if (draw.flags.z == 3.0)
                {
                    _674 = true;
                }
                else
                {
                    _674 = draw.flags.z == 4.0;
                }
                if (_674)
                {
                    _674 = true;
                }
                else
                {
                    _674 = draw.flags.z == 6.0;
                }
                if (_674)
                {
                    _675 = 1.0 - _675;
                }
                _591 = _675;
            }
            else
            {
                _591 = 1.0;
            }
            float4 _606 = _590;
            float3 _621 = (_606.xyz * _1192.xyz) + ((float3(_606.w) - _606.xyz) * _1193);
            float4 _1219 = _606;
            _1219.x = _621.x;
            _1219.y = _621.y;
            _1219.z = _621.z;
            float4 _630 = _1219 * _1192.w;
            _590 = _630;
            float4 _592 = (_630 * _591) * float4(draw.tint.xyz * draw.tint.w, draw.tint.w);
            bool _593;
            if (draw.sources.w != 0.0)
            {
                _593 = _592.w > 0.0;
            }
            else
            {
                _593 = false;
            }
            if (_593)
            {
                float3 _661 = fast::clamp(_592.xyz / float3(_592.w), float3(0.0), float3(1.0));
                float _826 = _661.x;
                float _833;
                if (_826 <= 0.003130800090730190277099609375)
                {
                    _833 = 12.9200000762939453125 * _826;
                }
                else
                {
                    _833 = (1.05499994754791259765625 * powr(_826, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _828 = _661.y;
                float _845;
                if (_828 <= 0.003130800090730190277099609375)
                {
                    _845 = 12.9200000762939453125 * _828;
                }
                else
                {
                    _845 = (1.05499994754791259765625 * powr(_828, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _830 = _661.z;
                float _857;
                if (_830 <= 0.003130800090730190277099609375)
                {
                    _857 = 12.9200000762939453125 * _830;
                }
                else
                {
                    _857 = (1.05499994754791259765625 * powr(_830, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float4 _663 = _592;
                float3 _665 = float3(_833, _845, _857) * _663.w;
                float4 _1225 = _663;
                _1225.x = _665.x;
                _1225.y = _665.y;
                _1225.z = _665.z;
                _592 = _1225;
            }
            out.entryPointParam_toneMapFragment = _592;
            break;
        }
        float3 exposed = precise::max(_572.xyz / float3(_572.w), float3(0.0)) * toneMap.exposure;
        float3 _869;
        if (toneMap.curve > 1.5)
        {
            _869 = fast::clamp((exposed * ((exposed * 2.5099999904632568359375) + float3(0.02999999932944774627685546875))) / ((exposed * ((exposed * 2.4300000667572021484375) + float3(0.589999973773956298828125))) + float3(0.14000000059604644775390625)), float3(0.0), float3(1.0));
        }
        else
        {
            if (toneMap.curve > 0.5)
            {
                float _889 = dot(exposed, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
                _869 = fast::clamp(exposed * ((_889 / (1.0 + (_889 * 0.550000011920928955078125))) / precise::max(_889, 9.9999997473787516355514526367188e-06)), float3(0.0), float3(1.0));
            }
            else
            {
                _869 = float3(1.0) - (float3(1.0) / (float3(1.0) + exposed));
            }
        }
        float2 _1197 = in.input_maskcoord;
        float4 _1198 = in.input_lightColor;
        float3 _1199 = in.input_darkColor;
        float4 _907 = float4(_869 * _572.w, _572.w);
        float _908;
        if (draw.flags.z != 0.0)
        {
            float2 _1057;
            if (draw.sources.y != 0.0)
            {
                _1057 = float2(_1197.x, 1.0 - _1197.y);
            }
            else
            {
                _1057 = _1197;
            }
            float4 _1078 = maskImage.sample(maskImageSmplr, _1057);
            if (!(draw.flags.w != 0.0))
            {
                float4 _1083 = _1078;
                float3 _1087 = _1083.xyz * _1083.w;
                float4 _1231 = _1083;
                _1231.x = _1087.x;
                _1231.y = _1087.y;
                _1231.z = _1087.z;
                _1078 = _1231;
            }
            bool _991;
            if (draw.flags.z == 2.0)
            {
                _991 = true;
            }
            else
            {
                _991 = draw.flags.z == 4.0;
            }
            float _992;
            if (_991)
            {
                _992 = dot(_1078.xyz, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
            }
            else
            {
                _992 = _1078.w;
            }
            if (draw.flags.z == 5.0)
            {
                _991 = true;
            }
            else
            {
                _991 = draw.flags.z == 6.0;
            }
            if (_991)
            {
                float3 _993;
                if (_1078.w > 0.0)
                {
                    _993 = fast::clamp(_1078.xyz / float3(_1078.w), float3(0.0), float3(1.0));
                }
                else
                {
                    _993 = float3(0.0);
                }
                float _1105;
                if (_993.x <= 0.003130800090730190277099609375)
                {
                    _1105 = 12.9200000762939453125 * _993.x;
                }
                else
                {
                    _1105 = (1.05499994754791259765625 * powr(_993.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _1117;
                if (_993.y <= 0.003130800090730190277099609375)
                {
                    _1117 = 12.9200000762939453125 * _993.y;
                }
                else
                {
                    _1117 = (1.05499994754791259765625 * powr(_993.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _1129;
                if (_993.z <= 0.003130800090730190277099609375)
                {
                    _1129 = 12.9200000762939453125 * _993.z;
                }
                else
                {
                    _1129 = (1.05499994754791259765625 * powr(_993.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                _992 = dot(float3(_1105, _1117, _1129), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _1078.w;
            }
            if (draw.flags.z == 3.0)
            {
                _991 = true;
            }
            else
            {
                _991 = draw.flags.z == 4.0;
            }
            if (_991)
            {
                _991 = true;
            }
            else
            {
                _991 = draw.flags.z == 6.0;
            }
            if (_991)
            {
                _992 = 1.0 - _992;
            }
            _908 = _992;
        }
        else
        {
            _908 = 1.0;
        }
        float4 _923 = _907;
        float3 _938 = (_923.xyz * _1198.xyz) + ((float3(_923.w) - _923.xyz) * _1199);
        float4 _1237 = _923;
        _1237.x = _938.x;
        _1237.y = _938.y;
        _1237.z = _938.z;
        float4 _947 = _1237 * _1198.w;
        _907 = _947;
        float4 _909 = (_947 * _908) * float4(draw.tint.xyz * draw.tint.w, draw.tint.w);
        bool _910;
        if (draw.sources.w != 0.0)
        {
            _910 = _909.w > 0.0;
        }
        else
        {
            _910 = false;
        }
        if (_910)
        {
            float3 _978 = fast::clamp(_909.xyz / float3(_909.w), float3(0.0), float3(1.0));
            float _1143 = _978.x;
            float _1150;
            if (_1143 <= 0.003130800090730190277099609375)
            {
                _1150 = 12.9200000762939453125 * _1143;
            }
            else
            {
                _1150 = (1.05499994754791259765625 * powr(_1143, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _1145 = _978.y;
            float _1162;
            if (_1145 <= 0.003130800090730190277099609375)
            {
                _1162 = 12.9200000762939453125 * _1145;
            }
            else
            {
                _1162 = (1.05499994754791259765625 * powr(_1145, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _1147 = _978.z;
            float _1174;
            if (_1147 <= 0.003130800090730190277099609375)
            {
                _1174 = 12.9200000762939453125 * _1147;
            }
            else
            {
                _1174 = (1.05499994754791259765625 * powr(_1147, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float4 _980 = _909;
            float3 _982 = float3(_1150, _1162, _1174) * _980.w;
            float4 _1243 = _980;
            _1243.x = _982.x;
            _1243.y = _982.y;
            _1243.z = _982.z;
            _909 = _1243;
        }
        out.entryPointParam_toneMapFragment = _909;
        break;
    } while(false);
    return out;
}

