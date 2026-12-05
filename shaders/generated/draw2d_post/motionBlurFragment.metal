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

struct MotionBlurParams_std140
{
    float intensity;
    float maxRadiusPx;
    float samples;
    float reserved;
};

struct motionBlurFragment_out
{
    float4 entryPointParam_motionBlurFragment [[color(0)]];
};

struct motionBlurFragment_in
{
    float2 input_texcoord [[user(locn0)]];
    float2 input_maskcoord [[user(locn1)]];
    float4 input_lightColor [[user(locn3)]];
    float3 input_darkColor [[user(locn4)]];
};

fragment motionBlurFragment_out motionBlurFragment(motionBlurFragment_in in [[stage_in]], constant Draw2D_std140& draw [[buffer(2)]], constant MotionBlurParams_std140& motionBlur [[buffer(4)]], texture2d<float> image [[texture(0)]], texture2d<float> maskImage [[texture(1)]], sampler imageSmplr [[sampler(0)]], sampler maskImageSmplr [[sampler(1)]])
{
    motionBlurFragment_out out = {};
    float2 _601;
    if (draw.sources.x != 0.0)
    {
        _601 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
    }
    else
    {
        _601 = in.input_texcoord;
    }
    float4 _625 = image.sample(imageSmplr, _601);
    if (!(draw.flags.y != 0.0))
    {
        float4 _630 = _625;
        float3 _634 = _630.xyz * _630.w;
        float4 _1087 = _630;
        _1087.x = _634.x;
        _1087.y = _634.y;
        _1087.z = _634.z;
        _625 = _1087;
    }
    float4 _644;
    do
    {
        bool _645;
        if (motionBlur.intensity <= 0.0)
        {
            _645 = true;
        }
        else
        {
            _645 = _625.w <= 0.0;
        }
        if (_645)
        {
            _644 = _625;
            break;
        }
        float2 _726;
        if (draw.sources.y != 0.0)
        {
            _726 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
        }
        else
        {
            _726 = in.input_texcoord;
        }
        float4 _724 = maskImage.sample(maskImageSmplr, _726);
        float2 _664 = _724.xy * motionBlur.intensity;
        float _668 = length(_664 * float2(uint2(uint2(image.get_width(), image.get_height()))));
        if (_668 <= 0.25)
        {
            _644 = _625;
            break;
        }
        float2 _676 = _664 * (precise::min(_668, motionBlur.maxRadiusPx) / _668);
        int _681 = clamp(int(motionBlur.samples + 0.5), 2, 32);
        int _646 = 0;
        float4 _647 = float4(0.0);
        float2 _754;
        for (;;)
        {
            if (!(_646 < 32))
            {
                break;
            }
            if (_646 >= _681)
            {
                break;
            }
            float2 _702 = fast::clamp(in.input_texcoord + (_676 * ((float(_646) / float(_681 - 1)) - 0.5)), float2(0.0), float2(1.0));
            if (draw.sources.x != 0.0)
            {
                _754 = float2(_702.x, 1.0 - _702.y);
            }
            else
            {
                _754 = _702;
            }
            float4 _778 = image.sample(imageSmplr, _754, level(0.0));
            if (!(draw.flags.y != 0.0))
            {
                float4 _783 = _778;
                float3 _787 = _783.xyz * _783.w;
                float4 _1093 = _783;
                _1093.x = _787.x;
                _1093.y = _787.y;
                _1093.z = _787.z;
                _778 = _1093;
            }
            _646++;
            _647 += _778;
            continue;
        }
        _644 = _647 / float4(float(_681));
        break;
    } while(false);
    float2 _1080 = in.input_maskcoord;
    float4 _1081 = in.input_lightColor;
    float3 _1082 = in.input_darkColor;
    float4 _796 = _644;
    float _797;
    if (draw.flags.z != 0.0)
    {
        float2 _946;
        if (draw.sources.y != 0.0)
        {
            _946 = float2(_1080.x, 1.0 - _1080.y);
        }
        else
        {
            _946 = _1080;
        }
        float4 _967 = maskImage.sample(maskImageSmplr, _946);
        if (!(draw.flags.w != 0.0))
        {
            float4 _972 = _967;
            float3 _976 = _972.xyz * _972.w;
            float4 _1099 = _972;
            _1099.x = _976.x;
            _1099.y = _976.y;
            _1099.z = _976.z;
            _967 = _1099;
        }
        bool _880;
        if (draw.flags.z == 2.0)
        {
            _880 = true;
        }
        else
        {
            _880 = draw.flags.z == 4.0;
        }
        float _881;
        if (_880)
        {
            _881 = dot(_967.xyz, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
        }
        else
        {
            _881 = _967.w;
        }
        if (draw.flags.z == 5.0)
        {
            _880 = true;
        }
        else
        {
            _880 = draw.flags.z == 6.0;
        }
        if (_880)
        {
            float3 _882;
            if (_967.w > 0.0)
            {
                _882 = fast::clamp(_967.xyz / float3(_967.w), float3(0.0), float3(1.0));
            }
            else
            {
                _882 = float3(0.0);
            }
            float _994;
            if (_882.x <= 0.003130800090730190277099609375)
            {
                _994 = 12.9200000762939453125 * _882.x;
            }
            else
            {
                _994 = (1.05499994754791259765625 * powr(_882.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _1006;
            if (_882.y <= 0.003130800090730190277099609375)
            {
                _1006 = 12.9200000762939453125 * _882.y;
            }
            else
            {
                _1006 = (1.05499994754791259765625 * powr(_882.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _1018;
            if (_882.z <= 0.003130800090730190277099609375)
            {
                _1018 = 12.9200000762939453125 * _882.z;
            }
            else
            {
                _1018 = (1.05499994754791259765625 * powr(_882.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            _881 = dot(float3(_994, _1006, _1018), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _967.w;
        }
        if (draw.flags.z == 3.0)
        {
            _880 = true;
        }
        else
        {
            _880 = draw.flags.z == 4.0;
        }
        if (_880)
        {
            _880 = true;
        }
        else
        {
            _880 = draw.flags.z == 6.0;
        }
        if (_880)
        {
            _881 = 1.0 - _881;
        }
        _797 = _881;
    }
    else
    {
        _797 = 1.0;
    }
    float4 _812 = _796;
    float3 _827 = (_812.xyz * _1081.xyz) + ((float3(_812.w) - _812.xyz) * _1082);
    float4 _1105 = _812;
    _1105.x = _827.x;
    _1105.y = _827.y;
    _1105.z = _827.z;
    float4 _836 = _1105 * _1081.w;
    _796 = _836;
    float4 _798 = (_836 * _797) * float4(draw.tint.xyz * draw.tint.w, draw.tint.w);
    bool _799;
    if (draw.sources.w != 0.0)
    {
        _799 = _798.w > 0.0;
    }
    else
    {
        _799 = false;
    }
    if (_799)
    {
        float3 _867 = fast::clamp(_798.xyz / float3(_798.w), float3(0.0), float3(1.0));
        float _1032 = _867.x;
        float _1039;
        if (_1032 <= 0.003130800090730190277099609375)
        {
            _1039 = 12.9200000762939453125 * _1032;
        }
        else
        {
            _1039 = (1.05499994754791259765625 * powr(_1032, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _1034 = _867.y;
        float _1051;
        if (_1034 <= 0.003130800090730190277099609375)
        {
            _1051 = 12.9200000762939453125 * _1034;
        }
        else
        {
            _1051 = (1.05499994754791259765625 * powr(_1034, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _1036 = _867.z;
        float _1063;
        if (_1036 <= 0.003130800090730190277099609375)
        {
            _1063 = 12.9200000762939453125 * _1036;
        }
        else
        {
            _1063 = (1.05499994754791259765625 * powr(_1036, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float4 _869 = _798;
        float3 _871 = float3(_1039, _1051, _1063) * _869.w;
        float4 _1111 = _869;
        _1111.x = _871.x;
        _1111.y = _871.y;
        _1111.z = _871.z;
        _798 = _1111;
    }
    out.entryPointParam_motionBlurFragment = _798;
    return out;
}

