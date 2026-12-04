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

struct _Array_std140_vector_float_4_5
{
    float4 data[5];
};

struct ColorMatrixParams_std140
{
    _Array_std140_vector_float_4_5 coefficients;
};

struct colorMatrixFragment_out
{
    float4 entryPointParam_colorMatrixFragment [[color(0)]];
};

struct colorMatrixFragment_in
{
    float2 input_texcoord [[user(locn0)]];
    float2 input_maskcoord [[user(locn1)]];
    float4 input_lightColor [[user(locn3)]];
    float3 input_darkColor [[user(locn4)]];
};

fragment colorMatrixFragment_out colorMatrixFragment(colorMatrixFragment_in in [[stage_in]], constant Draw2D_std140& draw [[buffer(2)]], constant ColorMatrixParams_std140& colorMatrix [[buffer(4)]], texture2d<float> image [[texture(0)]], texture2d<float> maskImage [[texture(1)]], sampler imageSmplr [[sampler(0)]], sampler maskImageSmplr [[sampler(1)]])
{
    colorMatrixFragment_out out = {};
    float2 _558;
    if (draw.sources.x != 0.0)
    {
        _558 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
    }
    else
    {
        _558 = in.input_texcoord;
    }
    float4 _582 = image.sample(imageSmplr, _558);
    if (!(draw.flags.y != 0.0))
    {
        float4 _587 = _582;
        float3 _591 = _587.xyz * _587.w;
        float4 _891 = _587;
        _891.x = _591.x;
        _891.y = _591.y;
        _891.z = _591.z;
        _582 = _891;
    }
    float3 _13;
    if (_582.w > 0.0)
    {
        _13 = _582.xyz / float3(_582.w);
    }
    else
    {
        _13 = float3(0.0);
    }
    float4 _15 = float4(_13, _582.w);
    float4 result = float4(0.0);
    int row = 0;
    float _22;
    for (;;)
    {
        if (!(row < 4))
        {
            break;
        }
        int column = 0;
        for (;;)
        {
            if (!(column < 5))
            {
                break;
            }
            int index = (row * 5) + column;
            if (column == 4)
            {
                _22 = 1.0;
            }
            else
            {
                _22 = _15[column];
            }
            result[row] += (colorMatrix.coefficients.data[index / 4][index - 4 * (index / 4)] * _22);
            column++;
            continue;
        }
        row++;
        continue;
    }
    float4 _231 = result;
    float4 _232 = fast::clamp(_231, float4(0.0), float4(1.0));
    result = _232;
    float _237 = _232.w;
    float2 _884 = in.input_maskcoord;
    float4 _885 = in.input_lightColor;
    float3 _886 = in.input_darkColor;
    float4 _600 = float4(_232.xyz * _237, _237);
    float _601;
    if (draw.flags.z != 0.0)
    {
        float2 _750;
        if (draw.sources.y != 0.0)
        {
            _750 = float2(_884.x, 1.0 - _884.y);
        }
        else
        {
            _750 = _884;
        }
        float4 _771 = maskImage.sample(maskImageSmplr, _750);
        if (!(draw.flags.w != 0.0))
        {
            float4 _776 = _771;
            float3 _780 = _776.xyz * _776.w;
            float4 _897 = _776;
            _897.x = _780.x;
            _897.y = _780.y;
            _897.z = _780.z;
            _771 = _897;
        }
        bool _684;
        if (draw.flags.z == 2.0)
        {
            _684 = true;
        }
        else
        {
            _684 = draw.flags.z == 4.0;
        }
        float _685;
        if (_684)
        {
            _685 = dot(_771.xyz, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
        }
        else
        {
            _685 = _771.w;
        }
        if (draw.flags.z == 5.0)
        {
            _684 = true;
        }
        else
        {
            _684 = draw.flags.z == 6.0;
        }
        if (_684)
        {
            float3 _686;
            if (_771.w > 0.0)
            {
                _686 = fast::clamp(_771.xyz / float3(_771.w), float3(0.0), float3(1.0));
            }
            else
            {
                _686 = float3(0.0);
            }
            float _798;
            if (_686.x <= 0.003130800090730190277099609375)
            {
                _798 = 12.9200000762939453125 * _686.x;
            }
            else
            {
                _798 = (1.05499994754791259765625 * powr(_686.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _810;
            if (_686.y <= 0.003130800090730190277099609375)
            {
                _810 = 12.9200000762939453125 * _686.y;
            }
            else
            {
                _810 = (1.05499994754791259765625 * powr(_686.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _822;
            if (_686.z <= 0.003130800090730190277099609375)
            {
                _822 = 12.9200000762939453125 * _686.z;
            }
            else
            {
                _822 = (1.05499994754791259765625 * powr(_686.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            _685 = dot(float3(_798, _810, _822), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _771.w;
        }
        if (draw.flags.z == 3.0)
        {
            _684 = true;
        }
        else
        {
            _684 = draw.flags.z == 4.0;
        }
        if (_684)
        {
            _684 = true;
        }
        else
        {
            _684 = draw.flags.z == 6.0;
        }
        if (_684)
        {
            _685 = 1.0 - _685;
        }
        _601 = _685;
    }
    else
    {
        _601 = 1.0;
    }
    float4 _616 = _600;
    float3 _631 = (_616.xyz * _885.xyz) + ((float3(_616.w) - _616.xyz) * _886);
    float4 _903 = _616;
    _903.x = _631.x;
    _903.y = _631.y;
    _903.z = _631.z;
    float4 _640 = _903 * _885.w;
    _600 = _640;
    float4 _602 = (_640 * _601) * float4(draw.tint.xyz * draw.tint.w, draw.tint.w);
    bool _603;
    if (draw.sources.w != 0.0)
    {
        _603 = _602.w > 0.0;
    }
    else
    {
        _603 = false;
    }
    if (_603)
    {
        float3 _671 = fast::clamp(_602.xyz / float3(_602.w), float3(0.0), float3(1.0));
        float _836 = _671.x;
        float _843;
        if (_836 <= 0.003130800090730190277099609375)
        {
            _843 = 12.9200000762939453125 * _836;
        }
        else
        {
            _843 = (1.05499994754791259765625 * powr(_836, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _838 = _671.y;
        float _855;
        if (_838 <= 0.003130800090730190277099609375)
        {
            _855 = 12.9200000762939453125 * _838;
        }
        else
        {
            _855 = (1.05499994754791259765625 * powr(_838, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _840 = _671.z;
        float _867;
        if (_840 <= 0.003130800090730190277099609375)
        {
            _867 = 12.9200000762939453125 * _840;
        }
        else
        {
            _867 = (1.05499994754791259765625 * powr(_840, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float4 _673 = _602;
        float3 _675 = float3(_843, _855, _867) * _673.w;
        float4 _909 = _673;
        _909.x = _675.x;
        _909.y = _675.y;
        _909.z = _675.z;
        _602 = _909;
    }
    out.entryPointParam_colorMatrixFragment = _602;
    return out;
}

