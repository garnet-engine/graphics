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

fragment bloomThresholdFragment_out bloomThresholdFragment(bloomThresholdFragment_in in [[stage_in]], constant Draw2D_std140& draw [[buffer(2)]], texture2d<float> image [[texture(0)]], texture2d<float> maskImage [[texture(1)]], sampler imageSmplr [[sampler(0)]], sampler maskImageSmplr [[sampler(1)]])
{
    bloomThresholdFragment_out out = {};
    float2 _519;
    if (draw.sources.x != 0.0)
    {
        _519 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
    }
    else
    {
        _519 = in.input_texcoord;
    }
    float4 _543 = image.sample(imageSmplr, _519);
    if (!(draw.flags.y != 0.0))
    {
        float4 _548 = _543;
        float3 _552 = _548.xyz * _548.w;
        float4 _858 = _548;
        _858.x = _552.x;
        _858.y = _552.y;
        _858.z = _552.z;
        _543 = _858;
    }
    float3 straight;
    if (_543.w > 0.0)
    {
        straight = precise::max(_543.xyz / float3(_543.w), float3(0.0));
    }
    else
    {
        straight = float3(0.0);
    }
    float _153 = dot(straight, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
    float _174 = _153 - draw.g.data[29].y;
    float _178 = fast::clamp(_174 + draw.g.data[29].z, 0.0, 2.0 * draw.g.data[29].z);
    float soft;
    if (draw.g.data[29].z > 0.0)
    {
        soft = (_178 * _178) / ((4.0 * draw.g.data[29].z) + 9.9999997473787516355514526367188e-06);
    }
    else
    {
        soft = 0.0;
    }
    float scale;
    if (_153 > 9.9999997473787516355514526367188e-06)
    {
        scale = precise::max(soft, _174) / _153;
    }
    else
    {
        scale = 0.0;
    }
    float2 _851 = in.input_maskcoord;
    float4 _852 = in.input_lightColor;
    float3 _853 = in.input_darkColor;
    float4 _567 = float4((straight * scale) * _543.w, _543.w);
    float _568;
    if (draw.flags.z != 0.0)
    {
        float2 _717;
        if (draw.sources.y != 0.0)
        {
            _717 = float2(_851.x, 1.0 - _851.y);
        }
        else
        {
            _717 = _851;
        }
        float4 _738 = maskImage.sample(maskImageSmplr, _717);
        if (!(draw.flags.w != 0.0))
        {
            float4 _743 = _738;
            float3 _747 = _743.xyz * _743.w;
            float4 _864 = _743;
            _864.x = _747.x;
            _864.y = _747.y;
            _864.z = _747.z;
            _738 = _864;
        }
        bool _651;
        if (draw.flags.z == 2.0)
        {
            _651 = true;
        }
        else
        {
            _651 = draw.flags.z == 4.0;
        }
        float _652;
        if (_651)
        {
            _652 = dot(_738.xyz, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
        }
        else
        {
            _652 = _738.w;
        }
        if (draw.flags.z == 5.0)
        {
            _651 = true;
        }
        else
        {
            _651 = draw.flags.z == 6.0;
        }
        if (_651)
        {
            float3 _653;
            if (_738.w > 0.0)
            {
                _653 = fast::clamp(_738.xyz / float3(_738.w), float3(0.0), float3(1.0));
            }
            else
            {
                _653 = float3(0.0);
            }
            float _765;
            if (_653.x <= 0.003130800090730190277099609375)
            {
                _765 = 12.9200000762939453125 * _653.x;
            }
            else
            {
                _765 = (1.05499994754791259765625 * powr(_653.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _777;
            if (_653.y <= 0.003130800090730190277099609375)
            {
                _777 = 12.9200000762939453125 * _653.y;
            }
            else
            {
                _777 = (1.05499994754791259765625 * powr(_653.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _789;
            if (_653.z <= 0.003130800090730190277099609375)
            {
                _789 = 12.9200000762939453125 * _653.z;
            }
            else
            {
                _789 = (1.05499994754791259765625 * powr(_653.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            _652 = dot(float3(_765, _777, _789), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _738.w;
        }
        if (draw.flags.z == 3.0)
        {
            _651 = true;
        }
        else
        {
            _651 = draw.flags.z == 4.0;
        }
        if (_651)
        {
            _651 = true;
        }
        else
        {
            _651 = draw.flags.z == 6.0;
        }
        if (_651)
        {
            _652 = 1.0 - _652;
        }
        _568 = _652;
    }
    else
    {
        _568 = 1.0;
    }
    float4 _583 = _567;
    float3 _598 = (_583.xyz * _852.xyz) + ((float3(_583.w) - _583.xyz) * _853);
    float4 _870 = _583;
    _870.x = _598.x;
    _870.y = _598.y;
    _870.z = _598.z;
    float4 _607 = _870 * _852.w;
    _567 = _607;
    float4 _569 = (_607 * _568) * float4(draw.tint.xyz * draw.tint.w, draw.tint.w);
    bool _570;
    if (draw.sources.w != 0.0)
    {
        _570 = _569.w > 0.0;
    }
    else
    {
        _570 = false;
    }
    if (_570)
    {
        float3 _638 = fast::clamp(_569.xyz / float3(_569.w), float3(0.0), float3(1.0));
        float _803 = _638.x;
        float _810;
        if (_803 <= 0.003130800090730190277099609375)
        {
            _810 = 12.9200000762939453125 * _803;
        }
        else
        {
            _810 = (1.05499994754791259765625 * powr(_803, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _805 = _638.y;
        float _822;
        if (_805 <= 0.003130800090730190277099609375)
        {
            _822 = 12.9200000762939453125 * _805;
        }
        else
        {
            _822 = (1.05499994754791259765625 * powr(_805, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _807 = _638.z;
        float _834;
        if (_807 <= 0.003130800090730190277099609375)
        {
            _834 = 12.9200000762939453125 * _807;
        }
        else
        {
            _834 = (1.05499994754791259765625 * powr(_807, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float4 _640 = _569;
        float3 _642 = float3(_810, _822, _834) * _640.w;
        float4 _876 = _640;
        _876.x = _642.x;
        _876.y = _642.y;
        _876.z = _642.z;
        _569 = _876;
    }
    out.entryPointParam_bloomThresholdFragment = _569;
    return out;
}

