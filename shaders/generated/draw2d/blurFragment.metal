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

struct BlurParams_std140
{
    float sigma;
    float horizontal;
};

struct blurFragment_out
{
    float4 entryPointParam_blurFragment [[color(0)]];
};

struct blurFragment_in
{
    float2 input_texcoord [[user(locn0)]];
    float2 input_maskcoord [[user(locn1)]];
    float4 input_lightColor [[user(locn3)]];
    float3 input_darkColor [[user(locn4)]];
};

fragment blurFragment_out blurFragment(blurFragment_in in [[stage_in]], constant Draw2D_std140& draw [[buffer(2)]], constant BlurParams_std140& blur [[buffer(4)]], texture2d<float> image [[texture(0)]], texture2d<float> maskImage [[texture(1)]], sampler imageSmplr [[sampler(0)]], sampler maskImageSmplr [[sampler(1)]])
{
    blurFragment_out out = {};
    float2 _597;
    if (draw.sources.x != 0.0)
    {
        _597 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
    }
    else
    {
        _597 = in.input_texcoord;
    }
    float4 _621 = image.sample(imageSmplr, _597);
    if (!(draw.flags.y != 0.0))
    {
        float4 _626 = _621;
        float3 _630 = _626.xyz * _626.w;
        float4 _985 = _626;
        _985.x = _630.x;
        _985.y = _630.y;
        _985.z = _630.z;
        _621 = _985;
    }
    float4 result;
    if (blur.sigma > 0.0)
    {
        int radius = int(ceil(3.0 * blur.sigma));
        float2 _192 = float2(uint2(uint2(image.get_width(), image.get_height())));
        float2 _15;
        if (blur.horizontal == 1.0)
        {
            _15 = float2(1.0 / _192.x, 0.0);
        }
        else
        {
            _15 = float2(0.0, 1.0 / _192.y);
        }
        int i = -radius;
        float total = 0.0;
        result = float4(0.0);
        bool _23;
        bool _24;
        bool _25;
        float2 _652;
        for (;;)
        {
            float total_1;
            bool _33_ladder_break = false;
            do
            {
                if (!(i <= radius))
                {
                    _33_ladder_break = true;
                    break;
                }
                float _216 = float(i);
                float _222 = exp(((-0.5) * (_216 / blur.sigma)) * (_216 / blur.sigma));
                float2 at = in.input_texcoord + (_15 * _216);
                total_1 = total + _222;
                float _228 = at.x;
                if (_228 < 0.0)
                {
                    _23 = true;
                }
                else
                {
                    _23 = at.y < 0.0;
                }
                if (_23)
                {
                    _24 = true;
                }
                else
                {
                    _24 = _228 > 1.0;
                }
                if (_24)
                {
                    _25 = true;
                }
                else
                {
                    _25 = at.y > 1.0;
                }
                if (_25)
                {
                    break;
                }
                if (draw.sources.x != 0.0)
                {
                    _652 = float2(at.x, 1.0 - at.y);
                }
                else
                {
                    _652 = at;
                }
                float4 _676 = image.sample(imageSmplr, _652);
                if (!(draw.flags.y != 0.0))
                {
                    float4 _681 = _676;
                    float3 _685 = _681.xyz * _681.w;
                    float4 _991 = _681;
                    _991.x = _685.x;
                    _991.y = _685.y;
                    _991.z = _685.z;
                    _676 = _991;
                }
                result += (_676 * _222);
                break;
            } while(false);
            if (_33_ladder_break)
            {
                break;
            }
            i++;
            total = total_1;
            continue;
        }
        result /= float4(total);
    }
    else
    {
        result = _621;
    }
    float2 _978 = in.input_maskcoord;
    float4 _979 = in.input_lightColor;
    float3 _980 = in.input_darkColor;
    float4 _694 = result;
    float _695;
    if (draw.flags.z != 0.0)
    {
        float2 _844;
        if (draw.sources.y != 0.0)
        {
            _844 = float2(_978.x, 1.0 - _978.y);
        }
        else
        {
            _844 = _978;
        }
        float4 _865 = maskImage.sample(maskImageSmplr, _844);
        if (!(draw.flags.w != 0.0))
        {
            float4 _870 = _865;
            float3 _874 = _870.xyz * _870.w;
            float4 _997 = _870;
            _997.x = _874.x;
            _997.y = _874.y;
            _997.z = _874.z;
            _865 = _997;
        }
        bool _778;
        if (draw.flags.z == 2.0)
        {
            _778 = true;
        }
        else
        {
            _778 = draw.flags.z == 4.0;
        }
        float _779;
        if (_778)
        {
            _779 = dot(_865.xyz, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
        }
        else
        {
            _779 = _865.w;
        }
        if (draw.flags.z == 5.0)
        {
            _778 = true;
        }
        else
        {
            _778 = draw.flags.z == 6.0;
        }
        if (_778)
        {
            float3 _780;
            if (_865.w > 0.0)
            {
                _780 = fast::clamp(_865.xyz / float3(_865.w), float3(0.0), float3(1.0));
            }
            else
            {
                _780 = float3(0.0);
            }
            float _892;
            if (_780.x <= 0.003130800090730190277099609375)
            {
                _892 = 12.9200000762939453125 * _780.x;
            }
            else
            {
                _892 = (1.05499994754791259765625 * powr(_780.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _904;
            if (_780.y <= 0.003130800090730190277099609375)
            {
                _904 = 12.9200000762939453125 * _780.y;
            }
            else
            {
                _904 = (1.05499994754791259765625 * powr(_780.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _916;
            if (_780.z <= 0.003130800090730190277099609375)
            {
                _916 = 12.9200000762939453125 * _780.z;
            }
            else
            {
                _916 = (1.05499994754791259765625 * powr(_780.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            _779 = dot(float3(_892, _904, _916), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _865.w;
        }
        if (draw.flags.z == 3.0)
        {
            _778 = true;
        }
        else
        {
            _778 = draw.flags.z == 4.0;
        }
        if (_778)
        {
            _778 = true;
        }
        else
        {
            _778 = draw.flags.z == 6.0;
        }
        if (_778)
        {
            _779 = 1.0 - _779;
        }
        _695 = _779;
    }
    else
    {
        _695 = 1.0;
    }
    float4 _710 = _694;
    float3 _725 = (_710.xyz * _979.xyz) + ((float3(_710.w) - _710.xyz) * _980);
    float4 _1003 = _710;
    _1003.x = _725.x;
    _1003.y = _725.y;
    _1003.z = _725.z;
    float4 _734 = _1003 * _979.w;
    _694 = _734;
    float4 _696 = (_734 * _695) * float4(draw.tint.xyz * draw.tint.w, draw.tint.w);
    bool _697;
    if (draw.sources.w != 0.0)
    {
        _697 = _696.w > 0.0;
    }
    else
    {
        _697 = false;
    }
    if (_697)
    {
        float3 _765 = fast::clamp(_696.xyz / float3(_696.w), float3(0.0), float3(1.0));
        float _930 = _765.x;
        float _937;
        if (_930 <= 0.003130800090730190277099609375)
        {
            _937 = 12.9200000762939453125 * _930;
        }
        else
        {
            _937 = (1.05499994754791259765625 * powr(_930, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _932 = _765.y;
        float _949;
        if (_932 <= 0.003130800090730190277099609375)
        {
            _949 = 12.9200000762939453125 * _932;
        }
        else
        {
            _949 = (1.05499994754791259765625 * powr(_932, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _934 = _765.z;
        float _961;
        if (_934 <= 0.003130800090730190277099609375)
        {
            _961 = 12.9200000762939453125 * _934;
        }
        else
        {
            _961 = (1.05499994754791259765625 * powr(_934, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float4 _767 = _696;
        float3 _769 = float3(_937, _949, _961) * _767.w;
        float4 _1009 = _767;
        _1009.x = _769.x;
        _1009.y = _769.y;
        _1009.z = _769.z;
        _696 = _1009;
    }
    out.entryPointParam_blurFragment = _696;
    return out;
}

