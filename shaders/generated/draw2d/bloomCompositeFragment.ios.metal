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
    float2 _471;
    if (draw.sources.x != 0.0)
    {
        _471 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
    }
    else
    {
        _471 = in.input_texcoord;
    }
    float4 _495 = image.sample(imageSmplr, _471);
    if (!(draw.flags.y != 0.0))
    {
        float4 _500 = _495;
        float3 _504 = _500.xyz * _500.w;
        float4 _849 = _500;
        _849.x = _504.x;
        _849.y = _504.y;
        _849.z = _504.z;
        _495 = _849;
    }
    float2 _519;
    if (draw.sources.y != 0.0)
    {
        _519 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
    }
    else
    {
        _519 = in.input_texcoord;
    }
    float4 _540 = maskImage.sample(maskImageSmplr, _519);
    if (!(draw.flags.w != 0.0))
    {
        float4 _545 = _540;
        float3 _549 = _545.xyz * _545.w;
        float4 _855 = _545;
        _855.x = _549.x;
        _855.y = _549.y;
        _855.z = _549.z;
        _540 = _855;
    }
    float3 added = precise::max(_540.xyz, float3(0.0)) * bloomComposite.intensity;
    float2 _842 = in.input_maskcoord;
    float4 _843 = in.input_lightColor;
    float3 _844 = in.input_darkColor;
    float4 _558 = float4(_495.xyz + added, precise::max(_495.w, fast::clamp(precise::max(added.x, precise::max(added.y, added.z)), 0.0, 1.0)));
    float _559;
    if (draw.flags.z != 0.0)
    {
        float2 _708;
        if (draw.sources.y != 0.0)
        {
            _708 = float2(_842.x, 1.0 - _842.y);
        }
        else
        {
            _708 = _842;
        }
        float4 _729 = maskImage.sample(maskImageSmplr, _708);
        if (!(draw.flags.w != 0.0))
        {
            float4 _734 = _729;
            float3 _738 = _734.xyz * _734.w;
            float4 _861 = _734;
            _861.x = _738.x;
            _861.y = _738.y;
            _861.z = _738.z;
            _729 = _861;
        }
        bool _642;
        if (draw.flags.z == 2.0)
        {
            _642 = true;
        }
        else
        {
            _642 = draw.flags.z == 4.0;
        }
        float _643;
        if (_642)
        {
            _643 = dot(_729.xyz, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
        }
        else
        {
            _643 = _729.w;
        }
        if (draw.flags.z == 5.0)
        {
            _642 = true;
        }
        else
        {
            _642 = draw.flags.z == 6.0;
        }
        if (_642)
        {
            float3 _644;
            if (_729.w > 0.0)
            {
                _644 = fast::clamp(_729.xyz / float3(_729.w), float3(0.0), float3(1.0));
            }
            else
            {
                _644 = float3(0.0);
            }
            float _756;
            if (_644.x <= 0.003130800090730190277099609375)
            {
                _756 = 12.9200000762939453125 * _644.x;
            }
            else
            {
                _756 = (1.05499994754791259765625 * powr(_644.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _768;
            if (_644.y <= 0.003130800090730190277099609375)
            {
                _768 = 12.9200000762939453125 * _644.y;
            }
            else
            {
                _768 = (1.05499994754791259765625 * powr(_644.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _780;
            if (_644.z <= 0.003130800090730190277099609375)
            {
                _780 = 12.9200000762939453125 * _644.z;
            }
            else
            {
                _780 = (1.05499994754791259765625 * powr(_644.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            _643 = dot(float3(_756, _768, _780), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _729.w;
        }
        if (draw.flags.z == 3.0)
        {
            _642 = true;
        }
        else
        {
            _642 = draw.flags.z == 4.0;
        }
        if (_642)
        {
            _642 = true;
        }
        else
        {
            _642 = draw.flags.z == 6.0;
        }
        if (_642)
        {
            _643 = 1.0 - _643;
        }
        _559 = _643;
    }
    else
    {
        _559 = 1.0;
    }
    float4 _574 = _558;
    float3 _589 = (_574.xyz * _843.xyz) + ((float3(_574.w) - _574.xyz) * _844);
    float4 _867 = _574;
    _867.x = _589.x;
    _867.y = _589.y;
    _867.z = _589.z;
    float4 _598 = _867 * _843.w;
    _558 = _598;
    float4 _560 = (_598 * _559) * float4(draw.tint.xyz * draw.tint.w, draw.tint.w);
    bool _561;
    if (draw.sources.w != 0.0)
    {
        _561 = _560.w > 0.0;
    }
    else
    {
        _561 = false;
    }
    if (_561)
    {
        float3 _629 = fast::clamp(_560.xyz / float3(_560.w), float3(0.0), float3(1.0));
        float _794 = _629.x;
        float _801;
        if (_794 <= 0.003130800090730190277099609375)
        {
            _801 = 12.9200000762939453125 * _794;
        }
        else
        {
            _801 = (1.05499994754791259765625 * powr(_794, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _796 = _629.y;
        float _813;
        if (_796 <= 0.003130800090730190277099609375)
        {
            _813 = 12.9200000762939453125 * _796;
        }
        else
        {
            _813 = (1.05499994754791259765625 * powr(_796, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _798 = _629.z;
        float _825;
        if (_798 <= 0.003130800090730190277099609375)
        {
            _825 = 12.9200000762939453125 * _798;
        }
        else
        {
            _825 = (1.05499994754791259765625 * powr(_798, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float4 _631 = _560;
        float3 _633 = float3(_801, _813, _825) * _631.w;
        float4 _873 = _631;
        _873.x = _633.x;
        _873.y = _633.y;
        _873.z = _633.z;
        _560 = _873;
    }
    out.entryPointParam_bloomCompositeFragment = _560;
    return out;
}

