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

struct antialiasFragment_out
{
    float4 entryPointParam_antialiasFragment [[color(0)]];
};

struct antialiasFragment_in
{
    float2 input_texcoord [[user(locn0)]];
    float2 input_maskcoord [[user(locn1)]];
    float4 input_lightColor [[user(locn3)]];
    float3 input_darkColor [[user(locn4)]];
};

fragment antialiasFragment_out antialiasFragment(antialiasFragment_in in [[stage_in]], constant Draw2D_std140& draw [[buffer(2)]], texture2d<float> image [[texture(0)]], texture2d<float> maskImage [[texture(1)]], sampler imageSmplr [[sampler(0)]], sampler maskImageSmplr [[sampler(1)]])
{
    antialiasFragment_out out = {};
    float2 _574;
    if (draw.sources.x != 0.0)
    {
        _574 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
    }
    else
    {
        _574 = in.input_texcoord;
    }
    float4 _598 = image.sample(imageSmplr, _574);
    if (!(draw.flags.y != 0.0))
    {
        float4 _603 = _598;
        float3 _607 = _603.xyz * _603.w;
        float4 _1065 = _603;
        _1065.x = _607.x;
        _1065.y = _607.y;
        _1065.z = _607.z;
        _598 = _1065;
    }
    float2 _151 = float2(uint2(uint2(image.get_width(), image.get_height())));
    float2 px = float2(1.0) / _151;
    float2 _157 = in.input_texcoord + (float2(-1.0) / _151);
    float2 _629;
    if (draw.sources.x != 0.0)
    {
        _629 = float2(_157.x, 1.0 - _157.y);
    }
    else
    {
        _629 = _157;
    }
    float4 _645 = image.sample(imageSmplr, _629);
    float _160 = dot(_645.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625));
    float2 _167 = in.input_texcoord + (float2(1.0, -1.0) / _151);
    float2 _647;
    if (draw.sources.x != 0.0)
    {
        _647 = float2(_167.x, 1.0 - _167.y);
    }
    else
    {
        _647 = _167;
    }
    float4 _663 = image.sample(imageSmplr, _647);
    float _170 = dot(_663.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625));
    float2 _173 = in.input_texcoord + (float2(-1.0, 1.0) / _151);
    float2 _665;
    if (draw.sources.x != 0.0)
    {
        _665 = float2(_173.x, 1.0 - _173.y);
    }
    else
    {
        _665 = _173;
    }
    float4 _681 = image.sample(imageSmplr, _665);
    float _176 = dot(_681.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625));
    float2 _177 = in.input_texcoord + px;
    float2 _683;
    if (draw.sources.x != 0.0)
    {
        _683 = float2(_177.x, 1.0 - _177.y);
    }
    else
    {
        _683 = _177;
    }
    float4 _699 = image.sample(imageSmplr, _683);
    float _180 = dot(_699.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625));
    float _182 = dot(_598.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625));
    float _192 = _160 + _170;
    float _195 = -(_192 - (_176 + _180));
    float _198 = (_160 + _176) - (_170 + _180);
    float2 dir = fast::clamp(float2(_195, _198) * (1.0 / (precise::min(abs(_195), abs(_198)) + precise::max(((_192 + _176) + _180) * 0.03125, 0.0078125))), float2(-8.0), float2(8.0)) * px;
    float2 _220 = in.input_texcoord + (dir * (-0.1666666567325592041015625));
    float2 _701;
    if (draw.sources.x != 0.0)
    {
        _701 = float2(_220.x, 1.0 - _220.y);
    }
    else
    {
        _701 = _220;
    }
    float4 _717 = image.sample(imageSmplr, _701);
    float2 _224 = in.input_texcoord + (dir * 0.166666686534881591796875);
    float2 _719;
    if (draw.sources.x != 0.0)
    {
        _719 = float2(_224.x, 1.0 - _224.y);
    }
    else
    {
        _719 = _224;
    }
    float4 _735 = image.sample(imageSmplr, _719);
    float4 a = (_717 + _735) * 0.5;
    float2 _230 = dir * 0.5;
    float2 _231 = in.input_texcoord - _230;
    float2 _737;
    if (draw.sources.x != 0.0)
    {
        _737 = float2(_231.x, 1.0 - _231.y);
    }
    else
    {
        _737 = _231;
    }
    float4 _753 = image.sample(imageSmplr, _737);
    float2 _233 = in.input_texcoord + _230;
    float2 _755;
    if (draw.sources.x != 0.0)
    {
        _755 = float2(_233.x, 1.0 - _233.y);
    }
    else
    {
        _755 = _233;
    }
    float4 _771 = image.sample(imageSmplr, _755);
    float4 b = (a * 0.5) + ((_753 + _771) * 0.25);
    float _240 = dot(b.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625));
    bool _14;
    if (_240 < precise::min(_182, precise::min(precise::min(_160, _170), precise::min(_176, _180))))
    {
        _14 = true;
    }
    else
    {
        _14 = _240 > precise::max(_182, precise::max(precise::max(_160, _170), precise::max(_176, _180)));
    }
    float4 _16;
    if (_14)
    {
        _16 = a;
    }
    else
    {
        _16 = b;
    }
    float2 _1057 = in.input_maskcoord;
    float4 _1058 = in.input_lightColor;
    float3 _1059 = in.input_darkColor;
    float4 _773 = _16;
    float _774;
    if (draw.flags.z != 0.0)
    {
        float2 _923;
        if (draw.sources.y != 0.0)
        {
            _923 = float2(_1057.x, 1.0 - _1057.y);
        }
        else
        {
            _923 = _1057;
        }
        float4 _944 = maskImage.sample(maskImageSmplr, _923);
        if (!(draw.flags.w != 0.0))
        {
            float4 _949 = _944;
            float3 _953 = _949.xyz * _949.w;
            float4 _1071 = _949;
            _1071.x = _953.x;
            _1071.y = _953.y;
            _1071.z = _953.z;
            _944 = _1071;
        }
        bool _857;
        if (draw.flags.z == 2.0)
        {
            _857 = true;
        }
        else
        {
            _857 = draw.flags.z == 4.0;
        }
        float _858;
        if (_857)
        {
            _858 = dot(_944.xyz, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
        }
        else
        {
            _858 = _944.w;
        }
        if (draw.flags.z == 5.0)
        {
            _857 = true;
        }
        else
        {
            _857 = draw.flags.z == 6.0;
        }
        if (_857)
        {
            float3 _859;
            if (_944.w > 0.0)
            {
                _859 = fast::clamp(_944.xyz / float3(_944.w), float3(0.0), float3(1.0));
            }
            else
            {
                _859 = float3(0.0);
            }
            float _971;
            if (_859.x <= 0.003130800090730190277099609375)
            {
                _971 = 12.9200000762939453125 * _859.x;
            }
            else
            {
                _971 = (1.05499994754791259765625 * powr(_859.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _983;
            if (_859.y <= 0.003130800090730190277099609375)
            {
                _983 = 12.9200000762939453125 * _859.y;
            }
            else
            {
                _983 = (1.05499994754791259765625 * powr(_859.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _995;
            if (_859.z <= 0.003130800090730190277099609375)
            {
                _995 = 12.9200000762939453125 * _859.z;
            }
            else
            {
                _995 = (1.05499994754791259765625 * powr(_859.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            _858 = dot(float3(_971, _983, _995), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _944.w;
        }
        if (draw.flags.z == 3.0)
        {
            _857 = true;
        }
        else
        {
            _857 = draw.flags.z == 4.0;
        }
        if (_857)
        {
            _857 = true;
        }
        else
        {
            _857 = draw.flags.z == 6.0;
        }
        if (_857)
        {
            _858 = 1.0 - _858;
        }
        _774 = _858;
    }
    else
    {
        _774 = 1.0;
    }
    float4 _789 = _773;
    float3 _804 = (_789.xyz * _1058.xyz) + ((float3(_789.w) - _789.xyz) * _1059);
    float4 _1077 = _789;
    _1077.x = _804.x;
    _1077.y = _804.y;
    _1077.z = _804.z;
    float4 _813 = _1077 * _1058.w;
    _773 = _813;
    float4 _775 = (_813 * _774) * float4(draw.tint.xyz * draw.tint.w, draw.tint.w);
    bool _776;
    if (draw.sources.w != 0.0)
    {
        _776 = _775.w > 0.0;
    }
    else
    {
        _776 = false;
    }
    if (_776)
    {
        float3 _844 = fast::clamp(_775.xyz / float3(_775.w), float3(0.0), float3(1.0));
        float _1009 = _844.x;
        float _1016;
        if (_1009 <= 0.003130800090730190277099609375)
        {
            _1016 = 12.9200000762939453125 * _1009;
        }
        else
        {
            _1016 = (1.05499994754791259765625 * powr(_1009, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _1011 = _844.y;
        float _1028;
        if (_1011 <= 0.003130800090730190277099609375)
        {
            _1028 = 12.9200000762939453125 * _1011;
        }
        else
        {
            _1028 = (1.05499994754791259765625 * powr(_1011, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _1013 = _844.z;
        float _1040;
        if (_1013 <= 0.003130800090730190277099609375)
        {
            _1040 = 12.9200000762939453125 * _1013;
        }
        else
        {
            _1040 = (1.05499994754791259765625 * powr(_1013, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float4 _846 = _775;
        float3 _848 = float3(_1016, _1028, _1040) * _846.w;
        float4 _1083 = _846;
        _1083.x = _848.x;
        _1083.y = _848.y;
        _1083.z = _848.z;
        _775 = _1083;
    }
    out.entryPointParam_antialiasFragment = _775;
    return out;
}

