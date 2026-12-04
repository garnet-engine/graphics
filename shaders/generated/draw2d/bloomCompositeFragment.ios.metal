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

struct BloomCompositeParams_std140
{
    float intensity;
};

struct bloomCompositeFragment_out
{
    float4 entryPointParam_bloomCompositeFragment [[color(0)]];
};

struct bloomCompositeFragment_in
{
    float2 input_texcoord [[user(locn0)]];
    float2 input_maskcoord [[user(locn1)]];
    float4 input_lightColor [[user(locn3)]];
    float3 input_darkColor [[user(locn4)]];
};

fragment bloomCompositeFragment_out bloomCompositeFragment(bloomCompositeFragment_in in [[stage_in]], constant Draw2D_std140& draw [[buffer(2)]], constant BloomCompositeParams_std140& bloomComposite [[buffer(4)]], texture2d<float> image [[texture(0)]], texture2d<float> maskImage [[texture(1)]], sampler imageSmplr [[sampler(0)]], sampler maskImageSmplr [[sampler(1)]])
{
    bloomCompositeFragment_out out = {};
    float2 _476;
    if (draw.sources.x != 0.0)
    {
        _476 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
    }
    else
    {
        _476 = in.input_texcoord;
    }
    float4 _500 = image.sample(imageSmplr, _476);
    if (!(draw.flags.y != 0.0))
    {
        float4 _505 = _500;
        float3 _509 = _505.xyz * _505.w;
        float4 _873 = _505;
        _873.x = _509.x;
        _873.y = _509.y;
        _873.z = _509.z;
        _500 = _873;
    }
    float2 _543;
    if (draw.sources.y != 0.0)
    {
        _543 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
    }
    else
    {
        _543 = in.input_texcoord;
    }
    float4 _564 = maskImage.sample(maskImageSmplr, _543);
    if (!(draw.flags.w != 0.0))
    {
        float4 _569 = _564;
        float3 _573 = _569.xyz * _569.w;
        float4 _879 = _569;
        _879.x = _573.x;
        _879.y = _573.y;
        _879.z = _573.z;
        _564 = _879;
    }
    float3 _525 = precise::max(_564.xyz, float3(0.0)) * bloomComposite.intensity;
    float2 _866 = in.input_maskcoord;
    float4 _867 = in.input_lightColor;
    float3 _868 = in.input_darkColor;
    float4 _582 = float4(_500.xyz + _525, precise::max(_500.w, fast::clamp(precise::max(_525.x, precise::max(_525.y, _525.z)), 0.0, 1.0)));
    float _583;
    if (draw.flags.z != 0.0)
    {
        float2 _732;
        if (draw.sources.y != 0.0)
        {
            _732 = float2(_866.x, 1.0 - _866.y);
        }
        else
        {
            _732 = _866;
        }
        float4 _753 = maskImage.sample(maskImageSmplr, _732);
        if (!(draw.flags.w != 0.0))
        {
            float4 _758 = _753;
            float3 _762 = _758.xyz * _758.w;
            float4 _885 = _758;
            _885.x = _762.x;
            _885.y = _762.y;
            _885.z = _762.z;
            _753 = _885;
        }
        bool _666;
        if (draw.flags.z == 2.0)
        {
            _666 = true;
        }
        else
        {
            _666 = draw.flags.z == 4.0;
        }
        float _667;
        if (_666)
        {
            _667 = dot(_753.xyz, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
        }
        else
        {
            _667 = _753.w;
        }
        if (draw.flags.z == 5.0)
        {
            _666 = true;
        }
        else
        {
            _666 = draw.flags.z == 6.0;
        }
        if (_666)
        {
            float3 _668;
            if (_753.w > 0.0)
            {
                _668 = fast::clamp(_753.xyz / float3(_753.w), float3(0.0), float3(1.0));
            }
            else
            {
                _668 = float3(0.0);
            }
            float _780;
            if (_668.x <= 0.003130800090730190277099609375)
            {
                _780 = 12.9200000762939453125 * _668.x;
            }
            else
            {
                _780 = (1.05499994754791259765625 * powr(_668.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _792;
            if (_668.y <= 0.003130800090730190277099609375)
            {
                _792 = 12.9200000762939453125 * _668.y;
            }
            else
            {
                _792 = (1.05499994754791259765625 * powr(_668.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _804;
            if (_668.z <= 0.003130800090730190277099609375)
            {
                _804 = 12.9200000762939453125 * _668.z;
            }
            else
            {
                _804 = (1.05499994754791259765625 * powr(_668.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            _667 = dot(float3(_780, _792, _804), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _753.w;
        }
        if (draw.flags.z == 3.0)
        {
            _666 = true;
        }
        else
        {
            _666 = draw.flags.z == 4.0;
        }
        if (_666)
        {
            _666 = true;
        }
        else
        {
            _666 = draw.flags.z == 6.0;
        }
        if (_666)
        {
            _667 = 1.0 - _667;
        }
        _583 = _667;
    }
    else
    {
        _583 = 1.0;
    }
    float4 _598 = _582;
    float3 _613 = (_598.xyz * _867.xyz) + ((float3(_598.w) - _598.xyz) * _868);
    float4 _891 = _598;
    _891.x = _613.x;
    _891.y = _613.y;
    _891.z = _613.z;
    float4 _622 = _891 * _867.w;
    _582 = _622;
    float4 _584 = (_622 * _583) * float4(draw.tint.xyz * draw.tint.w, draw.tint.w);
    bool _585;
    if (draw.sources.w != 0.0)
    {
        _585 = _584.w > 0.0;
    }
    else
    {
        _585 = false;
    }
    if (_585)
    {
        float3 _653 = fast::clamp(_584.xyz / float3(_584.w), float3(0.0), float3(1.0));
        float _818 = _653.x;
        float _825;
        if (_818 <= 0.003130800090730190277099609375)
        {
            _825 = 12.9200000762939453125 * _818;
        }
        else
        {
            _825 = (1.05499994754791259765625 * powr(_818, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _820 = _653.y;
        float _837;
        if (_820 <= 0.003130800090730190277099609375)
        {
            _837 = 12.9200000762939453125 * _820;
        }
        else
        {
            _837 = (1.05499994754791259765625 * powr(_820, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _822 = _653.z;
        float _849;
        if (_822 <= 0.003130800090730190277099609375)
        {
            _849 = 12.9200000762939453125 * _822;
        }
        else
        {
            _849 = (1.05499994754791259765625 * powr(_822, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float4 _655 = _584;
        float3 _657 = float3(_825, _837, _849) * _655.w;
        float4 _897 = _655;
        _897.x = _657.x;
        _897.y = _657.y;
        _897.z = _657.z;
        _584 = _897;
    }
    out.entryPointParam_bloomCompositeFragment = _584;
    return out;
}

