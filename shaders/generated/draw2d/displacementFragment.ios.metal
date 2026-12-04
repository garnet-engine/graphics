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

struct DisplacementParams_std140
{
    float2 red;
    float2 green;
};

struct displacementFragment_out
{
    float4 entryPointParam_displacementFragment [[color(0)]];
};

struct displacementFragment_in
{
    float2 input_texcoord [[user(locn0)]];
    float2 input_maskcoord [[user(locn1)]];
    float4 input_lightColor [[user(locn3)]];
    float3 input_darkColor [[user(locn4)]];
};

fragment displacementFragment_out displacementFragment(displacementFragment_in in [[stage_in]], constant Draw2D_std140& draw [[buffer(2)]], constant DisplacementParams_std140& displacement [[buffer(4)]], texture2d<float> image [[texture(0)]], texture2d<float> maskImage [[texture(1)]], sampler imageSmplr [[sampler(0)]], sampler maskImageSmplr [[sampler(1)]])
{
    displacementFragment_out out = {};
    do
    {
        float2 _496;
        if (draw.sources.x != 0.0)
        {
            _496 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
        }
        else
        {
            _496 = in.input_texcoord;
        }
        float4 _520 = image.sample(imageSmplr, _496);
        if (!(draw.flags.y != 0.0))
        {
            float4 _525 = _520;
            float3 _529 = _525.xyz * _525.w;
            float4 _1199 = _525;
            _1199.x = _529.x;
            _1199.y = _529.y;
            _1199.z = _529.z;
            _520 = _1199;
        }
        float2 _544;
        if (draw.sources.y != 0.0)
        {
            _544 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
        }
        else
        {
            _544 = in.input_texcoord;
        }
        bool _564 = draw.flags.w != 0.0;
        float4 _565 = maskImage.sample(maskImageSmplr, _544);
        if (!_564)
        {
            float4 _570 = _565;
            float3 _574 = _570.xyz * _570.w;
            float4 _1205 = _570;
            _1205.x = _574.x;
            _1205.y = _574.y;
            _1205.z = _574.z;
            _565 = _1205;
        }
        if (_520.w <= 0.0)
        {
            float2 _1185 = in.input_maskcoord;
            float4 _1186 = in.input_lightColor;
            float3 _1187 = in.input_darkColor;
            float4 _583 = _565;
            float _584;
            if (draw.flags.z != 0.0)
            {
                float2 _733;
                if (draw.sources.y != 0.0)
                {
                    _733 = float2(_1185.x, 1.0 - _1185.y);
                }
                else
                {
                    _733 = _1185;
                }
                float4 _754 = maskImage.sample(maskImageSmplr, _733);
                if (!(draw.flags.w != 0.0))
                {
                    float4 _759 = _754;
                    float3 _763 = _759.xyz * _759.w;
                    float4 _1211 = _759;
                    _1211.x = _763.x;
                    _1211.y = _763.y;
                    _1211.z = _763.z;
                    _754 = _1211;
                }
                bool _667;
                if (draw.flags.z == 2.0)
                {
                    _667 = true;
                }
                else
                {
                    _667 = draw.flags.z == 4.0;
                }
                float _668;
                if (_667)
                {
                    _668 = dot(_754.xyz, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
                }
                else
                {
                    _668 = _754.w;
                }
                if (draw.flags.z == 5.0)
                {
                    _667 = true;
                }
                else
                {
                    _667 = draw.flags.z == 6.0;
                }
                if (_667)
                {
                    float3 _669;
                    if (_754.w > 0.0)
                    {
                        _669 = fast::clamp(_754.xyz / float3(_754.w), float3(0.0), float3(1.0));
                    }
                    else
                    {
                        _669 = float3(0.0);
                    }
                    float _781;
                    if (_669.x <= 0.003130800090730190277099609375)
                    {
                        _781 = 12.9200000762939453125 * _669.x;
                    }
                    else
                    {
                        _781 = (1.05499994754791259765625 * powr(_669.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                    }
                    float _793;
                    if (_669.y <= 0.003130800090730190277099609375)
                    {
                        _793 = 12.9200000762939453125 * _669.y;
                    }
                    else
                    {
                        _793 = (1.05499994754791259765625 * powr(_669.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                    }
                    float _805;
                    if (_669.z <= 0.003130800090730190277099609375)
                    {
                        _805 = 12.9200000762939453125 * _669.z;
                    }
                    else
                    {
                        _805 = (1.05499994754791259765625 * powr(_669.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                    }
                    _668 = dot(float3(_781, _793, _805), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _754.w;
                }
                if (draw.flags.z == 3.0)
                {
                    _667 = true;
                }
                else
                {
                    _667 = draw.flags.z == 4.0;
                }
                if (_667)
                {
                    _667 = true;
                }
                else
                {
                    _667 = draw.flags.z == 6.0;
                }
                if (_667)
                {
                    _668 = 1.0 - _668;
                }
                _584 = _668;
            }
            else
            {
                _584 = 1.0;
            }
            float4 _599 = _583;
            float3 _614 = (_599.xyz * _1186.xyz) + ((float3(_599.w) - _599.xyz) * _1187);
            float4 _1217 = _599;
            _1217.x = _614.x;
            _1217.y = _614.y;
            _1217.z = _614.z;
            float4 _623 = _1217 * _1186.w;
            _583 = _623;
            float4 _585 = (_623 * _584) * float4(draw.tint.xyz * draw.tint.w, draw.tint.w);
            bool _586;
            if (draw.sources.w != 0.0)
            {
                _586 = _585.w > 0.0;
            }
            else
            {
                _586 = false;
            }
            if (_586)
            {
                float3 _654 = fast::clamp(_585.xyz / float3(_585.w), float3(0.0), float3(1.0));
                float _819 = _654.x;
                float _826;
                if (_819 <= 0.003130800090730190277099609375)
                {
                    _826 = 12.9200000762939453125 * _819;
                }
                else
                {
                    _826 = (1.05499994754791259765625 * powr(_819, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _821 = _654.y;
                float _838;
                if (_821 <= 0.003130800090730190277099609375)
                {
                    _838 = 12.9200000762939453125 * _821;
                }
                else
                {
                    _838 = (1.05499994754791259765625 * powr(_821, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _823 = _654.z;
                float _850;
                if (_823 <= 0.003130800090730190277099609375)
                {
                    _850 = 12.9200000762939453125 * _823;
                }
                else
                {
                    _850 = (1.05499994754791259765625 * powr(_823, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float4 _656 = _585;
                float3 _658 = float3(_826, _838, _850) * _656.w;
                float4 _1223 = _656;
                _1223.x = _658.x;
                _1223.y = _658.y;
                _1223.z = _658.z;
                _585 = _1223;
            }
            out.entryPointParam_displacementFragment = _585;
            break;
        }
        float2 offset = ((_520.xy * 2.0) / float2(_520.w)) - float2(1.0);
        float2 at = (in.input_texcoord + (displacement.red * offset.x)) + (displacement.green * offset.y);
        float2 _868;
        if (draw.sources.y != 0.0)
        {
            _868 = float2(at.x, 1.0 - at.y);
        }
        else
        {
            _868 = at;
        }
        float4 _883 = maskImage.sample(maskImageSmplr, _868);
        if (!_564)
        {
            float4 _888 = _883;
            float3 _892 = _888.xyz * _888.w;
            float4 _1229 = _888;
            _1229.x = _892.x;
            _1229.y = _892.y;
            _1229.z = _892.z;
            _883 = _1229;
        }
        float2 _1191 = in.input_maskcoord;
        float4 _1192 = in.input_lightColor;
        float3 _1193 = in.input_darkColor;
        float4 _901 = mix(_565, _883, float4(_520.w));
        float _902;
        if (draw.flags.z != 0.0)
        {
            float2 _1051;
            if (draw.sources.y != 0.0)
            {
                _1051 = float2(_1191.x, 1.0 - _1191.y);
            }
            else
            {
                _1051 = _1191;
            }
            float4 _1072 = maskImage.sample(maskImageSmplr, _1051);
            if (!(draw.flags.w != 0.0))
            {
                float4 _1077 = _1072;
                float3 _1081 = _1077.xyz * _1077.w;
                float4 _1235 = _1077;
                _1235.x = _1081.x;
                _1235.y = _1081.y;
                _1235.z = _1081.z;
                _1072 = _1235;
            }
            bool _985;
            if (draw.flags.z == 2.0)
            {
                _985 = true;
            }
            else
            {
                _985 = draw.flags.z == 4.0;
            }
            float _986;
            if (_985)
            {
                _986 = dot(_1072.xyz, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
            }
            else
            {
                _986 = _1072.w;
            }
            if (draw.flags.z == 5.0)
            {
                _985 = true;
            }
            else
            {
                _985 = draw.flags.z == 6.0;
            }
            if (_985)
            {
                float3 _987;
                if (_1072.w > 0.0)
                {
                    _987 = fast::clamp(_1072.xyz / float3(_1072.w), float3(0.0), float3(1.0));
                }
                else
                {
                    _987 = float3(0.0);
                }
                float _1099;
                if (_987.x <= 0.003130800090730190277099609375)
                {
                    _1099 = 12.9200000762939453125 * _987.x;
                }
                else
                {
                    _1099 = (1.05499994754791259765625 * powr(_987.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _1111;
                if (_987.y <= 0.003130800090730190277099609375)
                {
                    _1111 = 12.9200000762939453125 * _987.y;
                }
                else
                {
                    _1111 = (1.05499994754791259765625 * powr(_987.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _1123;
                if (_987.z <= 0.003130800090730190277099609375)
                {
                    _1123 = 12.9200000762939453125 * _987.z;
                }
                else
                {
                    _1123 = (1.05499994754791259765625 * powr(_987.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                _986 = dot(float3(_1099, _1111, _1123), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _1072.w;
            }
            if (draw.flags.z == 3.0)
            {
                _985 = true;
            }
            else
            {
                _985 = draw.flags.z == 4.0;
            }
            if (_985)
            {
                _985 = true;
            }
            else
            {
                _985 = draw.flags.z == 6.0;
            }
            if (_985)
            {
                _986 = 1.0 - _986;
            }
            _902 = _986;
        }
        else
        {
            _902 = 1.0;
        }
        float4 _917 = _901;
        float3 _932 = (_917.xyz * _1192.xyz) + ((float3(_917.w) - _917.xyz) * _1193);
        float4 _1241 = _917;
        _1241.x = _932.x;
        _1241.y = _932.y;
        _1241.z = _932.z;
        float4 _941 = _1241 * _1192.w;
        _901 = _941;
        float4 _903 = (_941 * _902) * float4(draw.tint.xyz * draw.tint.w, draw.tint.w);
        bool _904;
        if (draw.sources.w != 0.0)
        {
            _904 = _903.w > 0.0;
        }
        else
        {
            _904 = false;
        }
        if (_904)
        {
            float3 _972 = fast::clamp(_903.xyz / float3(_903.w), float3(0.0), float3(1.0));
            float _1137 = _972.x;
            float _1144;
            if (_1137 <= 0.003130800090730190277099609375)
            {
                _1144 = 12.9200000762939453125 * _1137;
            }
            else
            {
                _1144 = (1.05499994754791259765625 * powr(_1137, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _1139 = _972.y;
            float _1156;
            if (_1139 <= 0.003130800090730190277099609375)
            {
                _1156 = 12.9200000762939453125 * _1139;
            }
            else
            {
                _1156 = (1.05499994754791259765625 * powr(_1139, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _1141 = _972.z;
            float _1168;
            if (_1141 <= 0.003130800090730190277099609375)
            {
                _1168 = 12.9200000762939453125 * _1141;
            }
            else
            {
                _1168 = (1.05499994754791259765625 * powr(_1141, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float4 _974 = _903;
            float3 _976 = float3(_1144, _1156, _1168) * _974.w;
            float4 _1247 = _974;
            _1247.x = _976.x;
            _1247.y = _976.y;
            _1247.z = _976.z;
            _903 = _1247;
        }
        out.entryPointParam_displacementFragment = _903;
        break;
    } while(false);
    return out;
}

