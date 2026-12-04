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

fragment colorMatrixFragment_out colorMatrixFragment(colorMatrixFragment_in in [[stage_in]], constant Draw2D_std140& draw [[buffer(2)]], texture2d<float> image [[texture(0)]], texture2d<float> maskImage [[texture(1)]], sampler imageSmplr [[sampler(0)]], sampler maskImageSmplr [[sampler(1)]])
{
    colorMatrixFragment_out out = {};
    float2 _567;
    if (draw.sources.x != 0.0)
    {
        _567 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
    }
    else
    {
        _567 = in.input_texcoord;
    }
    float4 _591 = image.sample(imageSmplr, _567);
    if (!(draw.flags.y != 0.0))
    {
        float4 _596 = _591;
        float3 _600 = _596.xyz * _596.w;
        float4 _906 = _596;
        _906.x = _600.x;
        _906.y = _600.y;
        _906.z = _600.z;
        _591 = _906;
    }
    float3 _13;
    if (_591.w > 0.0)
    {
        _13 = _591.xyz / float3(_591.w);
    }
    else
    {
        _13 = float3(0.0);
    }
    float4 _15 = float4(_13, _591.w);
    float4 result = float4(0.0);
    int row = 0;
    float _23;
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
            float4 _21 = draw.g.data[30 + (index / 4)];
            if (column == 4)
            {
                _23 = 1.0;
            }
            else
            {
                _23 = _15[column];
            }
            result[row] += (_21[index - 4 * (index / 4)] * _23);
            column++;
            continue;
        }
        row++;
        continue;
    }
    float4 _240 = result;
    float4 _241 = fast::clamp(_240, float4(0.0), float4(1.0));
    result = _241;
    float _246 = _241.w;
    float2 _899 = in.input_maskcoord;
    float4 _900 = in.input_lightColor;
    float3 _901 = in.input_darkColor;
    float4 _615 = float4(_241.xyz * _246, _246);
    float _616;
    if (draw.flags.z != 0.0)
    {
        float2 _765;
        if (draw.sources.y != 0.0)
        {
            _765 = float2(_899.x, 1.0 - _899.y);
        }
        else
        {
            _765 = _899;
        }
        float4 _786 = maskImage.sample(maskImageSmplr, _765);
        if (!(draw.flags.w != 0.0))
        {
            float4 _791 = _786;
            float3 _795 = _791.xyz * _791.w;
            float4 _912 = _791;
            _912.x = _795.x;
            _912.y = _795.y;
            _912.z = _795.z;
            _786 = _912;
        }
        bool _699;
        if (draw.flags.z == 2.0)
        {
            _699 = true;
        }
        else
        {
            _699 = draw.flags.z == 4.0;
        }
        float _700;
        if (_699)
        {
            _700 = dot(_786.xyz, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
        }
        else
        {
            _700 = _786.w;
        }
        if (draw.flags.z == 5.0)
        {
            _699 = true;
        }
        else
        {
            _699 = draw.flags.z == 6.0;
        }
        if (_699)
        {
            float3 _701;
            if (_786.w > 0.0)
            {
                _701 = fast::clamp(_786.xyz / float3(_786.w), float3(0.0), float3(1.0));
            }
            else
            {
                _701 = float3(0.0);
            }
            float _813;
            if (_701.x <= 0.003130800090730190277099609375)
            {
                _813 = 12.9200000762939453125 * _701.x;
            }
            else
            {
                _813 = (1.05499994754791259765625 * powr(_701.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _825;
            if (_701.y <= 0.003130800090730190277099609375)
            {
                _825 = 12.9200000762939453125 * _701.y;
            }
            else
            {
                _825 = (1.05499994754791259765625 * powr(_701.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _837;
            if (_701.z <= 0.003130800090730190277099609375)
            {
                _837 = 12.9200000762939453125 * _701.z;
            }
            else
            {
                _837 = (1.05499994754791259765625 * powr(_701.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            _700 = dot(float3(_813, _825, _837), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _786.w;
        }
        if (draw.flags.z == 3.0)
        {
            _699 = true;
        }
        else
        {
            _699 = draw.flags.z == 4.0;
        }
        if (_699)
        {
            _699 = true;
        }
        else
        {
            _699 = draw.flags.z == 6.0;
        }
        if (_699)
        {
            _700 = 1.0 - _700;
        }
        _616 = _700;
    }
    else
    {
        _616 = 1.0;
    }
    float4 _631 = _615;
    float3 _646 = (_631.xyz * _900.xyz) + ((float3(_631.w) - _631.xyz) * _901);
    float4 _918 = _631;
    _918.x = _646.x;
    _918.y = _646.y;
    _918.z = _646.z;
    float4 _655 = _918 * _900.w;
    _615 = _655;
    float4 _617 = (_655 * _616) * float4(draw.tint.xyz * draw.tint.w, draw.tint.w);
    bool _618;
    if (draw.sources.w != 0.0)
    {
        _618 = _617.w > 0.0;
    }
    else
    {
        _618 = false;
    }
    if (_618)
    {
        float3 _686 = fast::clamp(_617.xyz / float3(_617.w), float3(0.0), float3(1.0));
        float _851 = _686.x;
        float _858;
        if (_851 <= 0.003130800090730190277099609375)
        {
            _858 = 12.9200000762939453125 * _851;
        }
        else
        {
            _858 = (1.05499994754791259765625 * powr(_851, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _853 = _686.y;
        float _870;
        if (_853 <= 0.003130800090730190277099609375)
        {
            _870 = 12.9200000762939453125 * _853;
        }
        else
        {
            _870 = (1.05499994754791259765625 * powr(_853, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _855 = _686.z;
        float _882;
        if (_855 <= 0.003130800090730190277099609375)
        {
            _882 = 12.9200000762939453125 * _855;
        }
        else
        {
            _882 = (1.05499994754791259765625 * powr(_855, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float4 _688 = _617;
        float3 _690 = float3(_858, _870, _882) * _688.w;
        float4 _924 = _688;
        _924.x = _690.x;
        _924.y = _690.y;
        _924.z = _690.z;
        _617 = _924;
    }
    out.entryPointParam_colorMatrixFragment = _617;
    return out;
}

