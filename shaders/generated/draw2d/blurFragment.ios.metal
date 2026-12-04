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
    float2 _600;
    if (draw.sources.x != 0.0)
    {
        _600 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
    }
    else
    {
        _600 = in.input_texcoord;
    }
    float4 _624 = image.sample(imageSmplr, _600);
    if (!(draw.flags.y != 0.0))
    {
        float4 _629 = _624;
        float3 _633 = _629.xyz * _629.w;
        float4 _988 = _629;
        _988.x = _633.x;
        _988.y = _633.y;
        _988.z = _633.z;
        _624 = _988;
    }
    float4 result;
    if (blur.sigma > 0.0)
    {
        int radius = int(ceil(3.0 * blur.sigma));
        float2 _195 = float2(uint2(uint2(image.get_width(), image.get_height())));
        float2 _15;
        if (blur.horizontal == 1.0)
        {
            _15 = float2(1.0 / _195.x, 0.0);
        }
        else
        {
            _15 = float2(0.0, 1.0 / _195.y);
        }
        int i = -radius;
        float total = 0.0;
        result = float4(0.0);
        bool _23;
        bool _24;
        bool _25;
        float2 _655;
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
                float _219 = float(i);
                float _225 = exp(((-0.5) * (_219 / blur.sigma)) * (_219 / blur.sigma));
                float2 at = in.input_texcoord + (_15 * _219);
                total_1 = total + _225;
                float _231 = at.x;
                if (_231 < 0.0)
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
                    _24 = _231 > 1.0;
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
                    _655 = float2(at.x, 1.0 - at.y);
                }
                else
                {
                    _655 = at;
                }
                float4 _679 = image.sample(imageSmplr, _655);
                if (!(draw.flags.y != 0.0))
                {
                    float4 _684 = _679;
                    float3 _688 = _684.xyz * _684.w;
                    float4 _994 = _684;
                    _994.x = _688.x;
                    _994.y = _688.y;
                    _994.z = _688.z;
                    _679 = _994;
                }
                result += (_679 * _225);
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
        result = _624;
    }
    float2 _981 = in.input_maskcoord;
    float4 _982 = in.input_lightColor;
    float3 _983 = in.input_darkColor;
    float4 _697 = result;
    float _698;
    if (draw.flags.z != 0.0)
    {
        float2 _847;
        if (draw.sources.y != 0.0)
        {
            _847 = float2(_981.x, 1.0 - _981.y);
        }
        else
        {
            _847 = _981;
        }
        float4 _868 = maskImage.sample(maskImageSmplr, _847);
        if (!(draw.flags.w != 0.0))
        {
            float4 _873 = _868;
            float3 _877 = _873.xyz * _873.w;
            float4 _1000 = _873;
            _1000.x = _877.x;
            _1000.y = _877.y;
            _1000.z = _877.z;
            _868 = _1000;
        }
        bool _781;
        if (draw.flags.z == 2.0)
        {
            _781 = true;
        }
        else
        {
            _781 = draw.flags.z == 4.0;
        }
        float _782;
        if (_781)
        {
            _782 = dot(_868.xyz, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
        }
        else
        {
            _782 = _868.w;
        }
        if (draw.flags.z == 5.0)
        {
            _781 = true;
        }
        else
        {
            _781 = draw.flags.z == 6.0;
        }
        if (_781)
        {
            float3 _783;
            if (_868.w > 0.0)
            {
                _783 = fast::clamp(_868.xyz / float3(_868.w), float3(0.0), float3(1.0));
            }
            else
            {
                _783 = float3(0.0);
            }
            float _895;
            if (_783.x <= 0.003130800090730190277099609375)
            {
                _895 = 12.9200000762939453125 * _783.x;
            }
            else
            {
                _895 = (1.05499994754791259765625 * powr(_783.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _907;
            if (_783.y <= 0.003130800090730190277099609375)
            {
                _907 = 12.9200000762939453125 * _783.y;
            }
            else
            {
                _907 = (1.05499994754791259765625 * powr(_783.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _919;
            if (_783.z <= 0.003130800090730190277099609375)
            {
                _919 = 12.9200000762939453125 * _783.z;
            }
            else
            {
                _919 = (1.05499994754791259765625 * powr(_783.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            _782 = dot(float3(_895, _907, _919), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _868.w;
        }
        if (draw.flags.z == 3.0)
        {
            _781 = true;
        }
        else
        {
            _781 = draw.flags.z == 4.0;
        }
        if (_781)
        {
            _781 = true;
        }
        else
        {
            _781 = draw.flags.z == 6.0;
        }
        if (_781)
        {
            _782 = 1.0 - _782;
        }
        _698 = _782;
    }
    else
    {
        _698 = 1.0;
    }
    float4 _713 = _697;
    float3 _728 = (_713.xyz * _982.xyz) + ((float3(_713.w) - _713.xyz) * _983);
    float4 _1006 = _713;
    _1006.x = _728.x;
    _1006.y = _728.y;
    _1006.z = _728.z;
    float4 _737 = _1006 * _982.w;
    _697 = _737;
    float4 _699 = (_737 * _698) * float4(draw.tint.xyz * draw.tint.w, draw.tint.w);
    bool _700;
    if (draw.sources.w != 0.0)
    {
        _700 = _699.w > 0.0;
    }
    else
    {
        _700 = false;
    }
    if (_700)
    {
        float3 _768 = fast::clamp(_699.xyz / float3(_699.w), float3(0.0), float3(1.0));
        float _933 = _768.x;
        float _940;
        if (_933 <= 0.003130800090730190277099609375)
        {
            _940 = 12.9200000762939453125 * _933;
        }
        else
        {
            _940 = (1.05499994754791259765625 * powr(_933, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _935 = _768.y;
        float _952;
        if (_935 <= 0.003130800090730190277099609375)
        {
            _952 = 12.9200000762939453125 * _935;
        }
        else
        {
            _952 = (1.05499994754791259765625 * powr(_935, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _937 = _768.z;
        float _964;
        if (_937 <= 0.003130800090730190277099609375)
        {
            _964 = 12.9200000762939453125 * _937;
        }
        else
        {
            _964 = (1.05499994754791259765625 * powr(_937, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float4 _770 = _699;
        float3 _772 = float3(_940, _952, _964) * _770.w;
        float4 _1012 = _770;
        _1012.x = _772.x;
        _1012.y = _772.y;
        _1012.z = _772.z;
        _699 = _1012;
    }
    out.entryPointParam_blurFragment = _699;
    return out;
}

