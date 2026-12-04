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
    float2 _511;
    if (draw.sources.x != 0.0)
    {
        _511 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
    }
    else
    {
        _511 = in.input_texcoord;
    }
    float4 _535 = image.sample(imageSmplr, _511);
    if (!(draw.flags.y != 0.0))
    {
        float4 _540 = _535;
        float3 _544 = _540.xyz * _540.w;
        float4 _844 = _540;
        _844.x = _544.x;
        _844.y = _544.y;
        _844.z = _544.z;
        _535 = _844;
    }
    float3 straight;
    if (_535.w > 0.0)
    {
        straight = precise::max(_535.xyz / float3(_535.w), float3(0.0));
    }
    else
    {
        straight = float3(0.0);
    }
    float _153 = dot(straight, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
    float _166 = _153 - bloomThreshold.threshold;
    float _170 = fast::clamp(_166 + bloomThreshold.knee, 0.0, 2.0 * bloomThreshold.knee);
    float soft;
    if (bloomThreshold.knee > 0.0)
    {
        soft = (_170 * _170) / ((4.0 * bloomThreshold.knee) + 9.9999997473787516355514526367188e-06);
    }
    else
    {
        soft = 0.0;
    }
    float scale;
    if (_153 > 9.9999997473787516355514526367188e-06)
    {
        scale = precise::max(soft, _166) / _153;
    }
    else
    {
        scale = 0.0;
    }
    float2 _837 = in.input_maskcoord;
    float4 _838 = in.input_lightColor;
    float3 _839 = in.input_darkColor;
    float4 _553 = float4((straight * scale) * _535.w, _535.w);
    float _554;
    if (draw.flags.z != 0.0)
    {
        float2 _703;
        if (draw.sources.y != 0.0)
        {
            _703 = float2(_837.x, 1.0 - _837.y);
        }
        else
        {
            _703 = _837;
        }
        float4 _724 = maskImage.sample(maskImageSmplr, _703);
        if (!(draw.flags.w != 0.0))
        {
            float4 _729 = _724;
            float3 _733 = _729.xyz * _729.w;
            float4 _850 = _729;
            _850.x = _733.x;
            _850.y = _733.y;
            _850.z = _733.z;
            _724 = _850;
        }
        bool _637;
        if (draw.flags.z == 2.0)
        {
            _637 = true;
        }
        else
        {
            _637 = draw.flags.z == 4.0;
        }
        float _638;
        if (_637)
        {
            _638 = dot(_724.xyz, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
        }
        else
        {
            _638 = _724.w;
        }
        if (draw.flags.z == 5.0)
        {
            _637 = true;
        }
        else
        {
            _637 = draw.flags.z == 6.0;
        }
        if (_637)
        {
            float3 _639;
            if (_724.w > 0.0)
            {
                _639 = fast::clamp(_724.xyz / float3(_724.w), float3(0.0), float3(1.0));
            }
            else
            {
                _639 = float3(0.0);
            }
            float _751;
            if (_639.x <= 0.003130800090730190277099609375)
            {
                _751 = 12.9200000762939453125 * _639.x;
            }
            else
            {
                _751 = (1.05499994754791259765625 * powr(_639.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _763;
            if (_639.y <= 0.003130800090730190277099609375)
            {
                _763 = 12.9200000762939453125 * _639.y;
            }
            else
            {
                _763 = (1.05499994754791259765625 * powr(_639.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _775;
            if (_639.z <= 0.003130800090730190277099609375)
            {
                _775 = 12.9200000762939453125 * _639.z;
            }
            else
            {
                _775 = (1.05499994754791259765625 * powr(_639.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            _638 = dot(float3(_751, _763, _775), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _724.w;
        }
        if (draw.flags.z == 3.0)
        {
            _637 = true;
        }
        else
        {
            _637 = draw.flags.z == 4.0;
        }
        if (_637)
        {
            _637 = true;
        }
        else
        {
            _637 = draw.flags.z == 6.0;
        }
        if (_637)
        {
            _638 = 1.0 - _638;
        }
        _554 = _638;
    }
    else
    {
        _554 = 1.0;
    }
    float4 _569 = _553;
    float3 _584 = (_569.xyz * _838.xyz) + ((float3(_569.w) - _569.xyz) * _839);
    float4 _856 = _569;
    _856.x = _584.x;
    _856.y = _584.y;
    _856.z = _584.z;
    float4 _593 = _856 * _838.w;
    _553 = _593;
    float4 _555 = (_593 * _554) * float4(draw.tint.xyz * draw.tint.w, draw.tint.w);
    bool _556;
    if (draw.sources.w != 0.0)
    {
        _556 = _555.w > 0.0;
    }
    else
    {
        _556 = false;
    }
    if (_556)
    {
        float3 _624 = fast::clamp(_555.xyz / float3(_555.w), float3(0.0), float3(1.0));
        float _789 = _624.x;
        float _796;
        if (_789 <= 0.003130800090730190277099609375)
        {
            _796 = 12.9200000762939453125 * _789;
        }
        else
        {
            _796 = (1.05499994754791259765625 * powr(_789, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _791 = _624.y;
        float _808;
        if (_791 <= 0.003130800090730190277099609375)
        {
            _808 = 12.9200000762939453125 * _791;
        }
        else
        {
            _808 = (1.05499994754791259765625 * powr(_791, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _793 = _624.z;
        float _820;
        if (_793 <= 0.003130800090730190277099609375)
        {
            _820 = 12.9200000762939453125 * _793;
        }
        else
        {
            _820 = (1.05499994754791259765625 * powr(_793, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float4 _626 = _555;
        float3 _628 = float3(_796, _808, _820) * _626.w;
        float4 _862 = _626;
        _862.x = _628.x;
        _862.y = _628.y;
        _862.z = _628.z;
        _555 = _862;
    }
    out.entryPointParam_bloomThresholdFragment = _555;
    return out;
}

