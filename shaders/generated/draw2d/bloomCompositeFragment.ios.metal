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

fragment bloomCompositeFragment_out bloomCompositeFragment(bloomCompositeFragment_in in [[stage_in]], constant Draw2D_std140& draw [[buffer(2)]], texture2d<float> image [[texture(0)]], texture2d<float> maskImage [[texture(1)]], sampler imageSmplr [[sampler(0)]], sampler maskImageSmplr [[sampler(1)]])
{
    bloomCompositeFragment_out out = {};
    float2 _480;
    if (draw.sources.x != 0.0)
    {
        _480 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
    }
    else
    {
        _480 = in.input_texcoord;
    }
    float4 _504 = image.sample(imageSmplr, _480);
    if (!(draw.flags.y != 0.0))
    {
        float4 _509 = _504;
        float3 _513 = _509.xyz * _509.w;
        float4 _864 = _509;
        _864.x = _513.x;
        _864.y = _513.y;
        _864.z = _513.z;
        _504 = _864;
    }
    float2 _528;
    if (draw.sources.y != 0.0)
    {
        _528 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
    }
    else
    {
        _528 = in.input_texcoord;
    }
    float4 _549 = maskImage.sample(maskImageSmplr, _528);
    if (!(draw.flags.w != 0.0))
    {
        float4 _554 = _549;
        float3 _558 = _554.xyz * _554.w;
        float4 _870 = _554;
        _870.x = _558.x;
        _870.y = _558.y;
        _870.z = _558.z;
        _549 = _870;
    }
    float3 added = precise::max(_549.xyz, float3(0.0)) * draw.g.data[29].y;
    float2 _857 = in.input_maskcoord;
    float4 _858 = in.input_lightColor;
    float3 _859 = in.input_darkColor;
    float4 _573 = float4(_504.xyz + added, precise::max(_504.w, fast::clamp(precise::max(added.x, precise::max(added.y, added.z)), 0.0, 1.0)));
    float _574;
    if (draw.flags.z != 0.0)
    {
        float2 _723;
        if (draw.sources.y != 0.0)
        {
            _723 = float2(_857.x, 1.0 - _857.y);
        }
        else
        {
            _723 = _857;
        }
        float4 _744 = maskImage.sample(maskImageSmplr, _723);
        if (!(draw.flags.w != 0.0))
        {
            float4 _749 = _744;
            float3 _753 = _749.xyz * _749.w;
            float4 _876 = _749;
            _876.x = _753.x;
            _876.y = _753.y;
            _876.z = _753.z;
            _744 = _876;
        }
        bool _657;
        if (draw.flags.z == 2.0)
        {
            _657 = true;
        }
        else
        {
            _657 = draw.flags.z == 4.0;
        }
        float _658;
        if (_657)
        {
            _658 = dot(_744.xyz, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
        }
        else
        {
            _658 = _744.w;
        }
        if (draw.flags.z == 5.0)
        {
            _657 = true;
        }
        else
        {
            _657 = draw.flags.z == 6.0;
        }
        if (_657)
        {
            float3 _659;
            if (_744.w > 0.0)
            {
                _659 = fast::clamp(_744.xyz / float3(_744.w), float3(0.0), float3(1.0));
            }
            else
            {
                _659 = float3(0.0);
            }
            float _771;
            if (_659.x <= 0.003130800090730190277099609375)
            {
                _771 = 12.9200000762939453125 * _659.x;
            }
            else
            {
                _771 = (1.05499994754791259765625 * powr(_659.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _783;
            if (_659.y <= 0.003130800090730190277099609375)
            {
                _783 = 12.9200000762939453125 * _659.y;
            }
            else
            {
                _783 = (1.05499994754791259765625 * powr(_659.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _795;
            if (_659.z <= 0.003130800090730190277099609375)
            {
                _795 = 12.9200000762939453125 * _659.z;
            }
            else
            {
                _795 = (1.05499994754791259765625 * powr(_659.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            _658 = dot(float3(_771, _783, _795), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _744.w;
        }
        if (draw.flags.z == 3.0)
        {
            _657 = true;
        }
        else
        {
            _657 = draw.flags.z == 4.0;
        }
        if (_657)
        {
            _657 = true;
        }
        else
        {
            _657 = draw.flags.z == 6.0;
        }
        if (_657)
        {
            _658 = 1.0 - _658;
        }
        _574 = _658;
    }
    else
    {
        _574 = 1.0;
    }
    float4 _589 = _573;
    float3 _604 = (_589.xyz * _858.xyz) + ((float3(_589.w) - _589.xyz) * _859);
    float4 _882 = _589;
    _882.x = _604.x;
    _882.y = _604.y;
    _882.z = _604.z;
    float4 _613 = _882 * _858.w;
    _573 = _613;
    float4 _575 = (_613 * _574) * float4(draw.tint.xyz * draw.tint.w, draw.tint.w);
    bool _576;
    if (draw.sources.w != 0.0)
    {
        _576 = _575.w > 0.0;
    }
    else
    {
        _576 = false;
    }
    if (_576)
    {
        float3 _644 = fast::clamp(_575.xyz / float3(_575.w), float3(0.0), float3(1.0));
        float _809 = _644.x;
        float _816;
        if (_809 <= 0.003130800090730190277099609375)
        {
            _816 = 12.9200000762939453125 * _809;
        }
        else
        {
            _816 = (1.05499994754791259765625 * powr(_809, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _811 = _644.y;
        float _828;
        if (_811 <= 0.003130800090730190277099609375)
        {
            _828 = 12.9200000762939453125 * _811;
        }
        else
        {
            _828 = (1.05499994754791259765625 * powr(_811, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _813 = _644.z;
        float _840;
        if (_813 <= 0.003130800090730190277099609375)
        {
            _840 = 12.9200000762939453125 * _813;
        }
        else
        {
            _840 = (1.05499994754791259765625 * powr(_813, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float4 _646 = _575;
        float3 _648 = float3(_816, _828, _840) * _646.w;
        float4 _888 = _646;
        _888.x = _648.x;
        _888.y = _648.y;
        _888.z = _648.z;
        _575 = _888;
    }
    out.entryPointParam_bloomCompositeFragment = _575;
    return out;
}

