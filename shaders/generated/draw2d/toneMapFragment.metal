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
        float2 _543;
        if (draw.sources.x != 0.0)
        {
            _543 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
        }
        else
        {
            _543 = in.input_texcoord;
        }
        float4 _567 = image.sample(imageSmplr, _543);
        if (!(draw.flags.y != 0.0))
        {
            float4 _572 = _567;
            float3 _576 = _572.xyz * _572.w;
            float4 _1164 = _572;
            _1164.x = _576.x;
            _1164.y = _576.y;
            _1164.z = _576.z;
            _567 = _1164;
        }
        if (_567.w <= 0.0)
        {
            float2 _1148 = in.input_maskcoord;
            float4 _1149 = in.input_lightColor;
            float3 _1150 = in.input_darkColor;
            float4 _585 = float4(0.0);
            float _586;
            if (draw.flags.z != 0.0)
            {
                float2 _735;
                if (draw.sources.y != 0.0)
                {
                    _735 = float2(_1148.x, 1.0 - _1148.y);
                }
                else
                {
                    _735 = _1148;
                }
                float4 _756 = maskImage.sample(maskImageSmplr, _735);
                if (!(draw.flags.w != 0.0))
                {
                    float4 _761 = _756;
                    float3 _765 = _761.xyz * _761.w;
                    float4 _1170 = _761;
                    _1170.x = _765.x;
                    _1170.y = _765.y;
                    _1170.z = _765.z;
                    _756 = _1170;
                }
                bool _669;
                if (draw.flags.z == 2.0)
                {
                    _669 = true;
                }
                else
                {
                    _669 = draw.flags.z == 4.0;
                }
                float _670;
                if (_669)
                {
                    _670 = dot(_756.xyz, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
                }
                else
                {
                    _670 = _756.w;
                }
                if (draw.flags.z == 5.0)
                {
                    _669 = true;
                }
                else
                {
                    _669 = draw.flags.z == 6.0;
                }
                if (_669)
                {
                    float3 _671;
                    if (_756.w > 0.0)
                    {
                        _671 = fast::clamp(_756.xyz / float3(_756.w), float3(0.0), float3(1.0));
                    }
                    else
                    {
                        _671 = float3(0.0);
                    }
                    float _783;
                    if (_671.x <= 0.003130800090730190277099609375)
                    {
                        _783 = 12.9200000762939453125 * _671.x;
                    }
                    else
                    {
                        _783 = (1.05499994754791259765625 * powr(_671.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                    }
                    float _795;
                    if (_671.y <= 0.003130800090730190277099609375)
                    {
                        _795 = 12.9200000762939453125 * _671.y;
                    }
                    else
                    {
                        _795 = (1.05499994754791259765625 * powr(_671.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                    }
                    float _807;
                    if (_671.z <= 0.003130800090730190277099609375)
                    {
                        _807 = 12.9200000762939453125 * _671.z;
                    }
                    else
                    {
                        _807 = (1.05499994754791259765625 * powr(_671.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                    }
                    _670 = dot(float3(_783, _795, _807), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _756.w;
                }
                if (draw.flags.z == 3.0)
                {
                    _669 = true;
                }
                else
                {
                    _669 = draw.flags.z == 4.0;
                }
                if (_669)
                {
                    _669 = true;
                }
                else
                {
                    _669 = draw.flags.z == 6.0;
                }
                if (_669)
                {
                    _670 = 1.0 - _670;
                }
                _586 = _670;
            }
            else
            {
                _586 = 1.0;
            }
            float4 _601 = _585;
            float3 _616 = (_601.xyz * _1149.xyz) + ((float3(_601.w) - _601.xyz) * _1150);
            float4 _1176 = _601;
            _1176.x = _616.x;
            _1176.y = _616.y;
            _1176.z = _616.z;
            float4 _625 = _1176 * _1149.w;
            _585 = _625;
            float4 _587 = (_625 * _586) * float4(draw.tint.xyz * draw.tint.w, draw.tint.w);
            bool _588;
            if (draw.sources.w != 0.0)
            {
                _588 = _587.w > 0.0;
            }
            else
            {
                _588 = false;
            }
            if (_588)
            {
                float3 _656 = fast::clamp(_587.xyz / float3(_587.w), float3(0.0), float3(1.0));
                float _821 = _656.x;
                float _828;
                if (_821 <= 0.003130800090730190277099609375)
                {
                    _828 = 12.9200000762939453125 * _821;
                }
                else
                {
                    _828 = (1.05499994754791259765625 * powr(_821, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _823 = _656.y;
                float _840;
                if (_823 <= 0.003130800090730190277099609375)
                {
                    _840 = 12.9200000762939453125 * _823;
                }
                else
                {
                    _840 = (1.05499994754791259765625 * powr(_823, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _825 = _656.z;
                float _852;
                if (_825 <= 0.003130800090730190277099609375)
                {
                    _852 = 12.9200000762939453125 * _825;
                }
                else
                {
                    _852 = (1.05499994754791259765625 * powr(_825, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float4 _658 = _587;
                float3 _660 = float3(_828, _840, _852) * _658.w;
                float4 _1182 = _658;
                _1182.x = _660.x;
                _1182.y = _660.y;
                _1182.z = _660.z;
                _587 = _1182;
            }
            out.entryPointParam_toneMapFragment = _587;
            break;
        }
        float3 exposed = precise::max(_567.xyz / float3(_567.w), float3(0.0)) * toneMap.exposure;
        float3 mapped;
        if (toneMap.curve > 1.5)
        {
            mapped = fast::clamp((exposed * ((exposed * 2.5099999904632568359375) + float3(0.02999999932944774627685546875))) / ((exposed * ((exposed * 2.4300000667572021484375) + float3(0.589999973773956298828125))) + float3(0.14000000059604644775390625)), float3(0.0), float3(1.0));
        }
        else
        {
            if (toneMap.curve > 0.5)
            {
                float _494 = dot(exposed, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
                mapped = fast::clamp(exposed * ((_494 / (1.0 + (_494 * 0.550000011920928955078125))) / precise::max(_494, 9.9999997473787516355514526367188e-06)), float3(0.0), float3(1.0));
            }
            else
            {
                mapped = float3(1.0) - (float3(1.0) / (float3(1.0) + exposed));
            }
        }
        float2 _1154 = in.input_maskcoord;
        float4 _1155 = in.input_lightColor;
        float3 _1156 = in.input_darkColor;
        float4 _864 = float4(mapped * _567.w, _567.w);
        float _865;
        if (draw.flags.z != 0.0)
        {
            float2 _1014;
            if (draw.sources.y != 0.0)
            {
                _1014 = float2(_1154.x, 1.0 - _1154.y);
            }
            else
            {
                _1014 = _1154;
            }
            float4 _1035 = maskImage.sample(maskImageSmplr, _1014);
            if (!(draw.flags.w != 0.0))
            {
                float4 _1040 = _1035;
                float3 _1044 = _1040.xyz * _1040.w;
                float4 _1188 = _1040;
                _1188.x = _1044.x;
                _1188.y = _1044.y;
                _1188.z = _1044.z;
                _1035 = _1188;
            }
            bool _948;
            if (draw.flags.z == 2.0)
            {
                _948 = true;
            }
            else
            {
                _948 = draw.flags.z == 4.0;
            }
            float _949;
            if (_948)
            {
                _949 = dot(_1035.xyz, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
            }
            else
            {
                _949 = _1035.w;
            }
            if (draw.flags.z == 5.0)
            {
                _948 = true;
            }
            else
            {
                _948 = draw.flags.z == 6.0;
            }
            if (_948)
            {
                float3 _950;
                if (_1035.w > 0.0)
                {
                    _950 = fast::clamp(_1035.xyz / float3(_1035.w), float3(0.0), float3(1.0));
                }
                else
                {
                    _950 = float3(0.0);
                }
                float _1062;
                if (_950.x <= 0.003130800090730190277099609375)
                {
                    _1062 = 12.9200000762939453125 * _950.x;
                }
                else
                {
                    _1062 = (1.05499994754791259765625 * powr(_950.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _1074;
                if (_950.y <= 0.003130800090730190277099609375)
                {
                    _1074 = 12.9200000762939453125 * _950.y;
                }
                else
                {
                    _1074 = (1.05499994754791259765625 * powr(_950.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _1086;
                if (_950.z <= 0.003130800090730190277099609375)
                {
                    _1086 = 12.9200000762939453125 * _950.z;
                }
                else
                {
                    _1086 = (1.05499994754791259765625 * powr(_950.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                _949 = dot(float3(_1062, _1074, _1086), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _1035.w;
            }
            if (draw.flags.z == 3.0)
            {
                _948 = true;
            }
            else
            {
                _948 = draw.flags.z == 4.0;
            }
            if (_948)
            {
                _948 = true;
            }
            else
            {
                _948 = draw.flags.z == 6.0;
            }
            if (_948)
            {
                _949 = 1.0 - _949;
            }
            _865 = _949;
        }
        else
        {
            _865 = 1.0;
        }
        float4 _880 = _864;
        float3 _895 = (_880.xyz * _1155.xyz) + ((float3(_880.w) - _880.xyz) * _1156);
        float4 _1194 = _880;
        _1194.x = _895.x;
        _1194.y = _895.y;
        _1194.z = _895.z;
        float4 _904 = _1194 * _1155.w;
        _864 = _904;
        float4 _866 = (_904 * _865) * float4(draw.tint.xyz * draw.tint.w, draw.tint.w);
        bool _867;
        if (draw.sources.w != 0.0)
        {
            _867 = _866.w > 0.0;
        }
        else
        {
            _867 = false;
        }
        if (_867)
        {
            float3 _935 = fast::clamp(_866.xyz / float3(_866.w), float3(0.0), float3(1.0));
            float _1100 = _935.x;
            float _1107;
            if (_1100 <= 0.003130800090730190277099609375)
            {
                _1107 = 12.9200000762939453125 * _1100;
            }
            else
            {
                _1107 = (1.05499994754791259765625 * powr(_1100, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _1102 = _935.y;
            float _1119;
            if (_1102 <= 0.003130800090730190277099609375)
            {
                _1119 = 12.9200000762939453125 * _1102;
            }
            else
            {
                _1119 = (1.05499994754791259765625 * powr(_1102, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _1104 = _935.z;
            float _1131;
            if (_1104 <= 0.003130800090730190277099609375)
            {
                _1131 = 12.9200000762939453125 * _1104;
            }
            else
            {
                _1131 = (1.05499994754791259765625 * powr(_1104, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float4 _937 = _866;
            float3 _939 = float3(_1107, _1119, _1131) * _937.w;
            float4 _1200 = _937;
            _1200.x = _939.x;
            _1200.y = _939.y;
            _1200.z = _939.z;
            _866 = _1200;
        }
        out.entryPointParam_toneMapFragment = _866;
        break;
    } while(false);
    return out;
}

