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

struct VignetteParams_std140
{
    packed_float3 color;
    float intensity;
    float smoothness;
    float roundness;
};

struct vignetteFragment_out
{
    float4 entryPointParam_vignetteFragment [[color(0)]];
};

struct vignetteFragment_in
{
    float2 input_texcoord [[user(locn0)]];
    float2 input_maskcoord [[user(locn1)]];
    float4 input_lightColor [[user(locn3)]];
    float3 input_darkColor [[user(locn4)]];
};

fragment vignetteFragment_out vignetteFragment(vignetteFragment_in in [[stage_in]], constant Draw2D_std140& draw [[buffer(2)]], constant VignetteParams_std140& vignette [[buffer(4)]], texture2d<float> image [[texture(0)]], texture2d<float> maskImage [[texture(1)]], sampler imageSmplr [[sampler(0)]], sampler maskImageSmplr [[sampler(1)]])
{
    vignetteFragment_out out = {};
    do
    {
        float2 _514;
        if (draw.sources.x != 0.0)
        {
            _514 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
        }
        else
        {
            _514 = in.input_texcoord;
        }
        float4 _538 = image.sample(imageSmplr, _514);
        if (!(draw.flags.y != 0.0))
        {
            float4 _543 = _538;
            float3 _547 = _543.xyz * _543.w;
            float4 _1150 = _543;
            _1150.x = _547.x;
            _1150.y = _547.y;
            _1150.z = _547.z;
            _538 = _1150;
        }
        if (_538.w <= 0.0)
        {
            float2 _1136 = in.input_maskcoord;
            float4 _1137 = in.input_lightColor;
            float3 _1138 = in.input_darkColor;
            float4 _556 = _538;
            float _557;
            if (draw.flags.z != 0.0)
            {
                float2 _706;
                if (draw.sources.y != 0.0)
                {
                    _706 = float2(_1136.x, 1.0 - _1136.y);
                }
                else
                {
                    _706 = _1136;
                }
                float4 _727 = maskImage.sample(maskImageSmplr, _706);
                if (!(draw.flags.w != 0.0))
                {
                    float4 _732 = _727;
                    float3 _736 = _732.xyz * _732.w;
                    float4 _1156 = _732;
                    _1156.x = _736.x;
                    _1156.y = _736.y;
                    _1156.z = _736.z;
                    _727 = _1156;
                }
                bool _640;
                if (draw.flags.z == 2.0)
                {
                    _640 = true;
                }
                else
                {
                    _640 = draw.flags.z == 4.0;
                }
                float _641;
                if (_640)
                {
                    _641 = dot(_727.xyz, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
                }
                else
                {
                    _641 = _727.w;
                }
                if (draw.flags.z == 5.0)
                {
                    _640 = true;
                }
                else
                {
                    _640 = draw.flags.z == 6.0;
                }
                if (_640)
                {
                    float3 _642;
                    if (_727.w > 0.0)
                    {
                        _642 = fast::clamp(_727.xyz / float3(_727.w), float3(0.0), float3(1.0));
                    }
                    else
                    {
                        _642 = float3(0.0);
                    }
                    float _754;
                    if (_642.x <= 0.003130800090730190277099609375)
                    {
                        _754 = 12.9200000762939453125 * _642.x;
                    }
                    else
                    {
                        _754 = (1.05499994754791259765625 * powr(_642.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                    }
                    float _766;
                    if (_642.y <= 0.003130800090730190277099609375)
                    {
                        _766 = 12.9200000762939453125 * _642.y;
                    }
                    else
                    {
                        _766 = (1.05499994754791259765625 * powr(_642.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                    }
                    float _778;
                    if (_642.z <= 0.003130800090730190277099609375)
                    {
                        _778 = 12.9200000762939453125 * _642.z;
                    }
                    else
                    {
                        _778 = (1.05499994754791259765625 * powr(_642.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                    }
                    _641 = dot(float3(_754, _766, _778), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _727.w;
                }
                if (draw.flags.z == 3.0)
                {
                    _640 = true;
                }
                else
                {
                    _640 = draw.flags.z == 4.0;
                }
                if (_640)
                {
                    _640 = true;
                }
                else
                {
                    _640 = draw.flags.z == 6.0;
                }
                if (_640)
                {
                    _641 = 1.0 - _641;
                }
                _557 = _641;
            }
            else
            {
                _557 = 1.0;
            }
            float4 _572 = _556;
            float3 _587 = (_572.xyz * _1137.xyz) + ((float3(_572.w) - _572.xyz) * _1138);
            float4 _1162 = _572;
            _1162.x = _587.x;
            _1162.y = _587.y;
            _1162.z = _587.z;
            float4 _596 = _1162 * _1137.w;
            _556 = _596;
            float4 _558 = (_596 * _557) * float4(draw.tint.xyz * draw.tint.w, draw.tint.w);
            bool _559;
            if (draw.sources.w != 0.0)
            {
                _559 = _558.w > 0.0;
            }
            else
            {
                _559 = false;
            }
            if (_559)
            {
                float3 _627 = fast::clamp(_558.xyz / float3(_558.w), float3(0.0), float3(1.0));
                float _792 = _627.x;
                float _799;
                if (_792 <= 0.003130800090730190277099609375)
                {
                    _799 = 12.9200000762939453125 * _792;
                }
                else
                {
                    _799 = (1.05499994754791259765625 * powr(_792, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _794 = _627.y;
                float _811;
                if (_794 <= 0.003130800090730190277099609375)
                {
                    _811 = 12.9200000762939453125 * _794;
                }
                else
                {
                    _811 = (1.05499994754791259765625 * powr(_794, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _796 = _627.z;
                float _823;
                if (_796 <= 0.003130800090730190277099609375)
                {
                    _823 = 12.9200000762939453125 * _796;
                }
                else
                {
                    _823 = (1.05499994754791259765625 * powr(_796, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float4 _629 = _558;
                float3 _631 = float3(_799, _811, _823) * _629.w;
                float4 _1168 = _629;
                _1168.x = _631.x;
                _1168.y = _631.y;
                _1168.z = _631.z;
                _558 = _1168;
            }
            out.entryPointParam_vignetteFragment = _558;
            break;
        }
        float2 _840 = (in.input_texcoord - float2(0.5)) * 2.0;
        _840.x = _840.x * vignette.roundness;
        float2 _1142 = in.input_maskcoord;
        float4 _1143 = in.input_lightColor;
        float3 _1144 = in.input_darkColor;
        float4 _852 = float4(mix(_538.xyz / float3(_538.w), float3(vignette.color), float3(fast::clamp(smoothstep(1.0 - vignette.smoothness, 1.4500000476837158203125, length(_840)) * vignette.intensity, 0.0, 1.0))) * _538.w, _538.w);
        float _853;
        if (draw.flags.z != 0.0)
        {
            float2 _1002;
            if (draw.sources.y != 0.0)
            {
                _1002 = float2(_1142.x, 1.0 - _1142.y);
            }
            else
            {
                _1002 = _1142;
            }
            float4 _1023 = maskImage.sample(maskImageSmplr, _1002);
            if (!(draw.flags.w != 0.0))
            {
                float4 _1028 = _1023;
                float3 _1032 = _1028.xyz * _1028.w;
                float4 _1177 = _1028;
                _1177.x = _1032.x;
                _1177.y = _1032.y;
                _1177.z = _1032.z;
                _1023 = _1177;
            }
            bool _936;
            if (draw.flags.z == 2.0)
            {
                _936 = true;
            }
            else
            {
                _936 = draw.flags.z == 4.0;
            }
            float _937;
            if (_936)
            {
                _937 = dot(_1023.xyz, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
            }
            else
            {
                _937 = _1023.w;
            }
            if (draw.flags.z == 5.0)
            {
                _936 = true;
            }
            else
            {
                _936 = draw.flags.z == 6.0;
            }
            if (_936)
            {
                float3 _938;
                if (_1023.w > 0.0)
                {
                    _938 = fast::clamp(_1023.xyz / float3(_1023.w), float3(0.0), float3(1.0));
                }
                else
                {
                    _938 = float3(0.0);
                }
                float _1050;
                if (_938.x <= 0.003130800090730190277099609375)
                {
                    _1050 = 12.9200000762939453125 * _938.x;
                }
                else
                {
                    _1050 = (1.05499994754791259765625 * powr(_938.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _1062;
                if (_938.y <= 0.003130800090730190277099609375)
                {
                    _1062 = 12.9200000762939453125 * _938.y;
                }
                else
                {
                    _1062 = (1.05499994754791259765625 * powr(_938.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _1074;
                if (_938.z <= 0.003130800090730190277099609375)
                {
                    _1074 = 12.9200000762939453125 * _938.z;
                }
                else
                {
                    _1074 = (1.05499994754791259765625 * powr(_938.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                _937 = dot(float3(_1050, _1062, _1074), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _1023.w;
            }
            if (draw.flags.z == 3.0)
            {
                _936 = true;
            }
            else
            {
                _936 = draw.flags.z == 4.0;
            }
            if (_936)
            {
                _936 = true;
            }
            else
            {
                _936 = draw.flags.z == 6.0;
            }
            if (_936)
            {
                _937 = 1.0 - _937;
            }
            _853 = _937;
        }
        else
        {
            _853 = 1.0;
        }
        float4 _868 = _852;
        float3 _883 = (_868.xyz * _1143.xyz) + ((float3(_868.w) - _868.xyz) * _1144);
        float4 _1183 = _868;
        _1183.x = _883.x;
        _1183.y = _883.y;
        _1183.z = _883.z;
        float4 _892 = _1183 * _1143.w;
        _852 = _892;
        float4 _854 = (_892 * _853) * float4(draw.tint.xyz * draw.tint.w, draw.tint.w);
        bool _855;
        if (draw.sources.w != 0.0)
        {
            _855 = _854.w > 0.0;
        }
        else
        {
            _855 = false;
        }
        if (_855)
        {
            float3 _923 = fast::clamp(_854.xyz / float3(_854.w), float3(0.0), float3(1.0));
            float _1088 = _923.x;
            float _1095;
            if (_1088 <= 0.003130800090730190277099609375)
            {
                _1095 = 12.9200000762939453125 * _1088;
            }
            else
            {
                _1095 = (1.05499994754791259765625 * powr(_1088, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _1090 = _923.y;
            float _1107;
            if (_1090 <= 0.003130800090730190277099609375)
            {
                _1107 = 12.9200000762939453125 * _1090;
            }
            else
            {
                _1107 = (1.05499994754791259765625 * powr(_1090, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _1092 = _923.z;
            float _1119;
            if (_1092 <= 0.003130800090730190277099609375)
            {
                _1119 = 12.9200000762939453125 * _1092;
            }
            else
            {
                _1119 = (1.05499994754791259765625 * powr(_1092, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float4 _925 = _854;
            float3 _927 = float3(_1095, _1107, _1119) * _925.w;
            float4 _1189 = _925;
            _1189.x = _927.x;
            _1189.y = _927.y;
            _1189.z = _927.z;
            _854 = _1189;
        }
        out.entryPointParam_vignetteFragment = _854;
        break;
    } while(false);
    return out;
}

