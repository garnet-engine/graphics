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

struct BloomThresholdParams_std140
{
    float threshold;
    float knee;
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
    float2 _508;
    if (draw.sources.x != 0.0)
    {
        _508 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
    }
    else
    {
        _508 = in.input_texcoord;
    }
    float4 _532 = image.sample(imageSmplr, _508);
    if (!(draw.flags.y != 0.0))
    {
        float4 _537 = _532;
        float3 _541 = _537.xyz * _537.w;
        float4 _841 = _537;
        _841.x = _541.x;
        _841.y = _541.y;
        _841.z = _541.z;
        _532 = _841;
    }
    float3 straight;
    if (_532.w > 0.0)
    {
        straight = precise::max(_532.xyz / float3(_532.w), float3(0.0));
    }
    else
    {
        straight = float3(0.0);
    }
    float _150 = dot(straight, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
    float _163 = _150 - bloomThreshold.threshold;
    float _167 = fast::clamp(_163 + bloomThreshold.knee, 0.0, 2.0 * bloomThreshold.knee);
    float soft;
    if (bloomThreshold.knee > 0.0)
    {
        soft = (_167 * _167) / ((4.0 * bloomThreshold.knee) + 9.9999997473787516355514526367188e-06);
    }
    else
    {
        soft = 0.0;
    }
    float scale;
    if (_150 > 9.9999997473787516355514526367188e-06)
    {
        scale = precise::max(soft, _163) / _150;
    }
    else
    {
        scale = 0.0;
    }
    float2 _834 = in.input_maskcoord;
    float4 _835 = in.input_lightColor;
    float3 _836 = in.input_darkColor;
    float4 _550 = float4((straight * scale) * _532.w, _532.w);
    float _551;
    if (draw.flags.z != 0.0)
    {
        float2 _700;
        if (draw.sources.y != 0.0)
        {
            _700 = float2(_834.x, 1.0 - _834.y);
        }
        else
        {
            _700 = _834;
        }
        float4 _721 = maskImage.sample(maskImageSmplr, _700);
        if (!(draw.flags.w != 0.0))
        {
            float4 _726 = _721;
            float3 _730 = _726.xyz * _726.w;
            float4 _847 = _726;
            _847.x = _730.x;
            _847.y = _730.y;
            _847.z = _730.z;
            _721 = _847;
        }
        bool _634;
        if (draw.flags.z == 2.0)
        {
            _634 = true;
        }
        else
        {
            _634 = draw.flags.z == 4.0;
        }
        float _635;
        if (_634)
        {
            _635 = dot(_721.xyz, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
        }
        else
        {
            _635 = _721.w;
        }
        if (draw.flags.z == 5.0)
        {
            _634 = true;
        }
        else
        {
            _634 = draw.flags.z == 6.0;
        }
        if (_634)
        {
            float3 _636;
            if (_721.w > 0.0)
            {
                _636 = fast::clamp(_721.xyz / float3(_721.w), float3(0.0), float3(1.0));
            }
            else
            {
                _636 = float3(0.0);
            }
            float _748;
            if (_636.x <= 0.003130800090730190277099609375)
            {
                _748 = 12.9200000762939453125 * _636.x;
            }
            else
            {
                _748 = (1.05499994754791259765625 * powr(_636.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _760;
            if (_636.y <= 0.003130800090730190277099609375)
            {
                _760 = 12.9200000762939453125 * _636.y;
            }
            else
            {
                _760 = (1.05499994754791259765625 * powr(_636.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _772;
            if (_636.z <= 0.003130800090730190277099609375)
            {
                _772 = 12.9200000762939453125 * _636.z;
            }
            else
            {
                _772 = (1.05499994754791259765625 * powr(_636.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            _635 = dot(float3(_748, _760, _772), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _721.w;
        }
        if (draw.flags.z == 3.0)
        {
            _634 = true;
        }
        else
        {
            _634 = draw.flags.z == 4.0;
        }
        if (_634)
        {
            _634 = true;
        }
        else
        {
            _634 = draw.flags.z == 6.0;
        }
        if (_634)
        {
            _635 = 1.0 - _635;
        }
        _551 = _635;
    }
    else
    {
        _551 = 1.0;
    }
    float4 _566 = _550;
    float3 _581 = (_566.xyz * _835.xyz) + ((float3(_566.w) - _566.xyz) * _836);
    float4 _853 = _566;
    _853.x = _581.x;
    _853.y = _581.y;
    _853.z = _581.z;
    float4 _590 = _853 * _835.w;
    _550 = _590;
    float4 _552 = (_590 * _551) * float4(draw.tint.xyz * draw.tint.w, draw.tint.w);
    bool _553;
    if (draw.sources.w != 0.0)
    {
        _553 = _552.w > 0.0;
    }
    else
    {
        _553 = false;
    }
    if (_553)
    {
        float3 _621 = fast::clamp(_552.xyz / float3(_552.w), float3(0.0), float3(1.0));
        float _786 = _621.x;
        float _793;
        if (_786 <= 0.003130800090730190277099609375)
        {
            _793 = 12.9200000762939453125 * _786;
        }
        else
        {
            _793 = (1.05499994754791259765625 * powr(_786, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _788 = _621.y;
        float _805;
        if (_788 <= 0.003130800090730190277099609375)
        {
            _805 = 12.9200000762939453125 * _788;
        }
        else
        {
            _805 = (1.05499994754791259765625 * powr(_788, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _790 = _621.z;
        float _817;
        if (_790 <= 0.003130800090730190277099609375)
        {
            _817 = 12.9200000762939453125 * _790;
        }
        else
        {
            _817 = (1.05499994754791259765625 * powr(_790, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float4 _623 = _552;
        float3 _625 = float3(_793, _805, _817) * _623.w;
        float4 _859 = _623;
        _859.x = _625.x;
        _859.y = _625.y;
        _859.z = _625.z;
        _552 = _859;
    }
    out.entryPointParam_bloomThresholdFragment = _552;
    return out;
}

