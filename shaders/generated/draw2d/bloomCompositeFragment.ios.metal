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
    float2 _468;
    if (draw.sources.x != 0.0)
    {
        _468 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
    }
    else
    {
        _468 = in.input_texcoord;
    }
    float4 _492 = image.sample(imageSmplr, _468);
    if (!(draw.flags.y != 0.0))
    {
        float4 _497 = _492;
        float3 _501 = _497.xyz * _497.w;
        float4 _846 = _497;
        _846.x = _501.x;
        _846.y = _501.y;
        _846.z = _501.z;
        _492 = _846;
    }
    float2 _516;
    if (draw.sources.y != 0.0)
    {
        _516 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
    }
    else
    {
        _516 = in.input_texcoord;
    }
    float4 _537 = maskImage.sample(maskImageSmplr, _516);
    if (!(draw.flags.w != 0.0))
    {
        float4 _542 = _537;
        float3 _546 = _542.xyz * _542.w;
        float4 _852 = _542;
        _852.x = _546.x;
        _852.y = _546.y;
        _852.z = _546.z;
        _537 = _852;
    }
    float3 added = precise::max(_537.xyz, float3(0.0)) * bloomComposite.intensity;
    float2 _839 = in.input_maskcoord;
    float4 _840 = in.input_lightColor;
    float3 _841 = in.input_darkColor;
    float4 _555 = float4(_492.xyz + added, precise::max(_492.w, fast::clamp(precise::max(added.x, precise::max(added.y, added.z)), 0.0, 1.0)));
    float _556;
    if (draw.flags.z != 0.0)
    {
        float2 _705;
        if (draw.sources.y != 0.0)
        {
            _705 = float2(_839.x, 1.0 - _839.y);
        }
        else
        {
            _705 = _839;
        }
        float4 _726 = maskImage.sample(maskImageSmplr, _705);
        if (!(draw.flags.w != 0.0))
        {
            float4 _731 = _726;
            float3 _735 = _731.xyz * _731.w;
            float4 _858 = _731;
            _858.x = _735.x;
            _858.y = _735.y;
            _858.z = _735.z;
            _726 = _858;
        }
        bool _639;
        if (draw.flags.z == 2.0)
        {
            _639 = true;
        }
        else
        {
            _639 = draw.flags.z == 4.0;
        }
        float _640;
        if (_639)
        {
            _640 = dot(_726.xyz, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
        }
        else
        {
            _640 = _726.w;
        }
        if (draw.flags.z == 5.0)
        {
            _639 = true;
        }
        else
        {
            _639 = draw.flags.z == 6.0;
        }
        if (_639)
        {
            float3 _641;
            if (_726.w > 0.0)
            {
                _641 = fast::clamp(_726.xyz / float3(_726.w), float3(0.0), float3(1.0));
            }
            else
            {
                _641 = float3(0.0);
            }
            float _753;
            if (_641.x <= 0.003130800090730190277099609375)
            {
                _753 = 12.9200000762939453125 * _641.x;
            }
            else
            {
                _753 = (1.05499994754791259765625 * powr(_641.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _765;
            if (_641.y <= 0.003130800090730190277099609375)
            {
                _765 = 12.9200000762939453125 * _641.y;
            }
            else
            {
                _765 = (1.05499994754791259765625 * powr(_641.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _777;
            if (_641.z <= 0.003130800090730190277099609375)
            {
                _777 = 12.9200000762939453125 * _641.z;
            }
            else
            {
                _777 = (1.05499994754791259765625 * powr(_641.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            _640 = dot(float3(_753, _765, _777), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _726.w;
        }
        if (draw.flags.z == 3.0)
        {
            _639 = true;
        }
        else
        {
            _639 = draw.flags.z == 4.0;
        }
        if (_639)
        {
            _639 = true;
        }
        else
        {
            _639 = draw.flags.z == 6.0;
        }
        if (_639)
        {
            _640 = 1.0 - _640;
        }
        _556 = _640;
    }
    else
    {
        _556 = 1.0;
    }
    float4 _571 = _555;
    float3 _586 = (_571.xyz * _840.xyz) + ((float3(_571.w) - _571.xyz) * _841);
    float4 _864 = _571;
    _864.x = _586.x;
    _864.y = _586.y;
    _864.z = _586.z;
    float4 _595 = _864 * _840.w;
    _555 = _595;
    float4 _557 = (_595 * _556) * float4(draw.tint.xyz * draw.tint.w, draw.tint.w);
    bool _558;
    if (draw.sources.w != 0.0)
    {
        _558 = _557.w > 0.0;
    }
    else
    {
        _558 = false;
    }
    if (_558)
    {
        float3 _626 = fast::clamp(_557.xyz / float3(_557.w), float3(0.0), float3(1.0));
        float _791 = _626.x;
        float _798;
        if (_791 <= 0.003130800090730190277099609375)
        {
            _798 = 12.9200000762939453125 * _791;
        }
        else
        {
            _798 = (1.05499994754791259765625 * powr(_791, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _793 = _626.y;
        float _810;
        if (_793 <= 0.003130800090730190277099609375)
        {
            _810 = 12.9200000762939453125 * _793;
        }
        else
        {
            _810 = (1.05499994754791259765625 * powr(_793, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _795 = _626.z;
        float _822;
        if (_795 <= 0.003130800090730190277099609375)
        {
            _822 = 12.9200000762939453125 * _795;
        }
        else
        {
            _822 = (1.05499994754791259765625 * powr(_795, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float4 _628 = _557;
        float3 _630 = float3(_798, _810, _822) * _628.w;
        float4 _870 = _628;
        _870.x = _630.x;
        _870.y = _630.y;
        _870.z = _630.z;
        _557 = _870;
    }
    out.entryPointParam_bloomCompositeFragment = _557;
    return out;
}

