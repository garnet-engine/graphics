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
    float2 _561;
    if (draw.sources.x != 0.0)
    {
        _561 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
    }
    else
    {
        _561 = in.input_texcoord;
    }
    float4 _585 = image.sample(imageSmplr, _561);
    if (!(draw.flags.y != 0.0))
    {
        float4 _590 = _585;
        float3 _594 = _590.xyz * _590.w;
        float4 _894 = _590;
        _894.x = _594.x;
        _894.y = _594.y;
        _894.z = _594.z;
        _585 = _894;
    }
    float3 _13;
    if (_585.w > 0.0)
    {
        _13 = _585.xyz / float3(_585.w);
    }
    else
    {
        _13 = float3(0.0);
    }
    float4 _15 = float4(_13, _585.w);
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
    float4 _234 = result;
    float4 _235 = fast::clamp(_234, float4(0.0), float4(1.0));
    result = _235;
    float _240 = _235.w;
    float2 _887 = in.input_maskcoord;
    float4 _888 = in.input_lightColor;
    float3 _889 = in.input_darkColor;
    float4 _603 = float4(_235.xyz * _240, _240);
    float _604;
    if (draw.flags.z != 0.0)
    {
        float2 _753;
        if (draw.sources.y != 0.0)
        {
            _753 = float2(_887.x, 1.0 - _887.y);
        }
        else
        {
            _753 = _887;
        }
        float4 _774 = maskImage.sample(maskImageSmplr, _753);
        if (!(draw.flags.w != 0.0))
        {
            float4 _779 = _774;
            float3 _783 = _779.xyz * _779.w;
            float4 _900 = _779;
            _900.x = _783.x;
            _900.y = _783.y;
            _900.z = _783.z;
            _774 = _900;
        }
        bool _687;
        if (draw.flags.z == 2.0)
        {
            _687 = true;
        }
        else
        {
            _687 = draw.flags.z == 4.0;
        }
        float _688;
        if (_687)
        {
            _688 = dot(_774.xyz, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
        }
        else
        {
            _688 = _774.w;
        }
        if (draw.flags.z == 5.0)
        {
            _687 = true;
        }
        else
        {
            _687 = draw.flags.z == 6.0;
        }
        if (_687)
        {
            float3 _689;
            if (_774.w > 0.0)
            {
                _689 = fast::clamp(_774.xyz / float3(_774.w), float3(0.0), float3(1.0));
            }
            else
            {
                _689 = float3(0.0);
            }
            float _801;
            if (_689.x <= 0.003130800090730190277099609375)
            {
                _801 = 12.9200000762939453125 * _689.x;
            }
            else
            {
                _801 = (1.05499994754791259765625 * powr(_689.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _813;
            if (_689.y <= 0.003130800090730190277099609375)
            {
                _813 = 12.9200000762939453125 * _689.y;
            }
            else
            {
                _813 = (1.05499994754791259765625 * powr(_689.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _825;
            if (_689.z <= 0.003130800090730190277099609375)
            {
                _825 = 12.9200000762939453125 * _689.z;
            }
            else
            {
                _825 = (1.05499994754791259765625 * powr(_689.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            _688 = dot(float3(_801, _813, _825), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _774.w;
        }
        if (draw.flags.z == 3.0)
        {
            _687 = true;
        }
        else
        {
            _687 = draw.flags.z == 4.0;
        }
        if (_687)
        {
            _687 = true;
        }
        else
        {
            _687 = draw.flags.z == 6.0;
        }
        if (_687)
        {
            _688 = 1.0 - _688;
        }
        _604 = _688;
    }
    else
    {
        _604 = 1.0;
    }
    float4 _619 = _603;
    float3 _634 = (_619.xyz * _888.xyz) + ((float3(_619.w) - _619.xyz) * _889);
    float4 _906 = _619;
    _906.x = _634.x;
    _906.y = _634.y;
    _906.z = _634.z;
    float4 _643 = _906 * _888.w;
    _603 = _643;
    float4 _605 = (_643 * _604) * float4(draw.tint.xyz * draw.tint.w, draw.tint.w);
    bool _606;
    if (draw.sources.w != 0.0)
    {
        _606 = _605.w > 0.0;
    }
    else
    {
        _606 = false;
    }
    if (_606)
    {
        float3 _674 = fast::clamp(_605.xyz / float3(_605.w), float3(0.0), float3(1.0));
        float _839 = _674.x;
        float _846;
        if (_839 <= 0.003130800090730190277099609375)
        {
            _846 = 12.9200000762939453125 * _839;
        }
        else
        {
            _846 = (1.05499994754791259765625 * powr(_839, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _841 = _674.y;
        float _858;
        if (_841 <= 0.003130800090730190277099609375)
        {
            _858 = 12.9200000762939453125 * _841;
        }
        else
        {
            _858 = (1.05499994754791259765625 * powr(_841, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _843 = _674.z;
        float _870;
        if (_843 <= 0.003130800090730190277099609375)
        {
            _870 = 12.9200000762939453125 * _843;
        }
        else
        {
            _870 = (1.05499994754791259765625 * powr(_843, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float4 _676 = _605;
        float3 _678 = float3(_846, _858, _870) * _676.w;
        float4 _912 = _676;
        _912.x = _678.x;
        _912.y = _678.y;
        _912.z = _678.z;
        _605 = _912;
    }
    out.entryPointParam_colorMatrixFragment = _605;
    return out;
}

