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

fragment blurFragment_out blurFragment(blurFragment_in in [[stage_in]], constant Draw2D_std140& draw [[buffer(2)]], texture2d<float> image [[texture(0)]], texture2d<float> maskImage [[texture(1)]], sampler imageSmplr [[sampler(0)]], sampler maskImageSmplr [[sampler(1)]])
{
    blurFragment_out out = {};
    float2 _607;
    if (draw.sources.x != 0.0)
    {
        _607 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
    }
    else
    {
        _607 = in.input_texcoord;
    }
    float4 _631 = image.sample(imageSmplr, _607);
    if (!(draw.flags.y != 0.0))
    {
        float4 _636 = _631;
        float3 _640 = _636.xyz * _636.w;
        float4 _1001 = _636;
        _1001.x = _640.x;
        _1001.y = _640.y;
        _1001.z = _640.z;
        _631 = _1001;
    }
    float4 result;
    if (draw.g.data[29].y > 0.0)
    {
        int radius = int(ceil(3.0 * draw.g.data[29].y));
        float2 _203 = float2(uint2(uint2(image.get_width(), image.get_height())));
        float2 _15;
        if (draw.g.data[29].z == 1.0)
        {
            _15 = float2(1.0 / _203.x, 0.0);
        }
        else
        {
            _15 = float2(0.0, 1.0 / _203.y);
        }
        int i = -radius;
        float total = 0.0;
        result = float4(0.0);
        bool _23;
        bool _24;
        bool _25;
        float2 _668;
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
                float _226 = float(i);
                float _232 = exp(((-0.5) * (_226 / draw.g.data[29].y)) * (_226 / draw.g.data[29].y));
                float2 at = in.input_texcoord + (_15 * _226);
                total_1 = total + _232;
                float _238 = at.x;
                if (_238 < 0.0)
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
                    _24 = _238 > 1.0;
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
                    _668 = float2(at.x, 1.0 - at.y);
                }
                else
                {
                    _668 = at;
                }
                float4 _692 = image.sample(imageSmplr, _668);
                if (!(draw.flags.y != 0.0))
                {
                    float4 _697 = _692;
                    float3 _701 = _697.xyz * _697.w;
                    float4 _1007 = _697;
                    _1007.x = _701.x;
                    _1007.y = _701.y;
                    _1007.z = _701.z;
                    _692 = _1007;
                }
                result += (_692 * _232);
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
        result = _631;
    }
    float2 _994 = in.input_maskcoord;
    float4 _995 = in.input_lightColor;
    float3 _996 = in.input_darkColor;
    float4 _710 = result;
    float _711;
    if (draw.flags.z != 0.0)
    {
        float2 _860;
        if (draw.sources.y != 0.0)
        {
            _860 = float2(_994.x, 1.0 - _994.y);
        }
        else
        {
            _860 = _994;
        }
        float4 _881 = maskImage.sample(maskImageSmplr, _860);
        if (!(draw.flags.w != 0.0))
        {
            float4 _886 = _881;
            float3 _890 = _886.xyz * _886.w;
            float4 _1013 = _886;
            _1013.x = _890.x;
            _1013.y = _890.y;
            _1013.z = _890.z;
            _881 = _1013;
        }
        bool _794;
        if (draw.flags.z == 2.0)
        {
            _794 = true;
        }
        else
        {
            _794 = draw.flags.z == 4.0;
        }
        float _795;
        if (_794)
        {
            _795 = dot(_881.xyz, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
        }
        else
        {
            _795 = _881.w;
        }
        if (draw.flags.z == 5.0)
        {
            _794 = true;
        }
        else
        {
            _794 = draw.flags.z == 6.0;
        }
        if (_794)
        {
            float3 _796;
            if (_881.w > 0.0)
            {
                _796 = fast::clamp(_881.xyz / float3(_881.w), float3(0.0), float3(1.0));
            }
            else
            {
                _796 = float3(0.0);
            }
            float _908;
            if (_796.x <= 0.003130800090730190277099609375)
            {
                _908 = 12.9200000762939453125 * _796.x;
            }
            else
            {
                _908 = (1.05499994754791259765625 * powr(_796.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _920;
            if (_796.y <= 0.003130800090730190277099609375)
            {
                _920 = 12.9200000762939453125 * _796.y;
            }
            else
            {
                _920 = (1.05499994754791259765625 * powr(_796.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _932;
            if (_796.z <= 0.003130800090730190277099609375)
            {
                _932 = 12.9200000762939453125 * _796.z;
            }
            else
            {
                _932 = (1.05499994754791259765625 * powr(_796.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            _795 = dot(float3(_908, _920, _932), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _881.w;
        }
        if (draw.flags.z == 3.0)
        {
            _794 = true;
        }
        else
        {
            _794 = draw.flags.z == 4.0;
        }
        if (_794)
        {
            _794 = true;
        }
        else
        {
            _794 = draw.flags.z == 6.0;
        }
        if (_794)
        {
            _795 = 1.0 - _795;
        }
        _711 = _795;
    }
    else
    {
        _711 = 1.0;
    }
    float4 _726 = _710;
    float3 _741 = (_726.xyz * _995.xyz) + ((float3(_726.w) - _726.xyz) * _996);
    float4 _1019 = _726;
    _1019.x = _741.x;
    _1019.y = _741.y;
    _1019.z = _741.z;
    float4 _750 = _1019 * _995.w;
    _710 = _750;
    float4 _712 = (_750 * _711) * float4(draw.tint.xyz * draw.tint.w, draw.tint.w);
    bool _713;
    if (draw.sources.w != 0.0)
    {
        _713 = _712.w > 0.0;
    }
    else
    {
        _713 = false;
    }
    if (_713)
    {
        float3 _781 = fast::clamp(_712.xyz / float3(_712.w), float3(0.0), float3(1.0));
        float _946 = _781.x;
        float _953;
        if (_946 <= 0.003130800090730190277099609375)
        {
            _953 = 12.9200000762939453125 * _946;
        }
        else
        {
            _953 = (1.05499994754791259765625 * powr(_946, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _948 = _781.y;
        float _965;
        if (_948 <= 0.003130800090730190277099609375)
        {
            _965 = 12.9200000762939453125 * _948;
        }
        else
        {
            _965 = (1.05499994754791259765625 * powr(_948, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _950 = _781.z;
        float _977;
        if (_950 <= 0.003130800090730190277099609375)
        {
            _977 = 12.9200000762939453125 * _950;
        }
        else
        {
            _977 = (1.05499994754791259765625 * powr(_950, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float4 _783 = _712;
        float3 _785 = float3(_953, _965, _977) * _783.w;
        float4 _1025 = _783;
        _1025.x = _785.x;
        _1025.y = _785.y;
        _1025.z = _785.z;
        _712 = _1025;
    }
    out.entryPointParam_blurFragment = _712;
    return out;
}

