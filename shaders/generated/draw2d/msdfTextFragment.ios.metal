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

struct MsdfTextParams_std140
{
    float pxRange;
    float mode;
    float outlineWidth;
    float shadowSoftness;
    float4 outlineColor;
    float4 shadowColor;
    float2 shadowOffset;
    float2 atlasSize;
};

struct msdfTextFragment_out
{
    float4 entryPointParam_msdfTextFragment [[color(0)]];
};

struct msdfTextFragment_in
{
    float2 input_texcoord [[user(locn0)]];
    float2 input_maskcoord [[user(locn1)]];
    float4 input_lightColor [[user(locn3)]];
    float3 input_darkColor [[user(locn4)]];
};

fragment msdfTextFragment_out msdfTextFragment(msdfTextFragment_in in [[stage_in]], constant Draw2D_std140& draw [[buffer(2)]], constant MsdfTextParams_std140& msdfText [[buffer(4)]], texture2d<float> image [[texture(0)]], texture2d<float> maskImage [[texture(1)]], sampler imageSmplr [[sampler(0)]], sampler maskImageSmplr [[sampler(1)]])
{
    msdfTextFragment_out out = {};
    float2 _573;
    if (draw.sources.x != 0.0)
    {
        _573 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
    }
    else
    {
        _573 = in.input_texcoord;
    }
    float4 _589 = image.sample(imageSmplr, _573);
    bool _7;
    if (msdfText.mode > 0.5)
    {
        _7 = msdfText.mode < 1.5;
    }
    else
    {
        _7 = false;
    }
    float sd;
    if (_7)
    {
        sd = _589.w;
    }
    else
    {
        float _110 = _589.x;
        float _111 = _589.y;
        sd = precise::max(precise::min(_110, _111), precise::min(precise::max(_110, _111), _589.z));
    }
    float2 _608 = fwidth(in.input_texcoord);
    float _605 = precise::max(0.5 * dot(float2(msdfText.pxRange) / precise::max(msdfText.atlasSize, float2(1.0)), float2(1.0) / precise::max(_608, float2(9.9999999747524270787835121154785e-07))), 1.0);
    float4 outColor = float4(draw.tint.xyz * draw.tint.w, draw.tint.w) * fast::clamp(((sd - 0.5) * _605) + 0.5, 0.0, 1.0);
    if (msdfText.outlineWidth > 0.0)
    {
        _7 = msdfText.outlineColor.w > 0.0;
    }
    else
    {
        _7 = false;
    }
    float outerSd;
    if (_7)
    {
        if (msdfText.mode > 1.5)
        {
            outerSd = _589.w;
        }
        else
        {
            outerSd = sd;
        }
        outColor += ((float4(msdfText.outlineColor.xyz * msdfText.outlineColor.w, msdfText.outlineColor.w) * fast::clamp(((outerSd - fast::clamp(0.5 - msdfText.outlineWidth, 0.0, 0.5)) * _605) + 0.5, 0.0, 1.0)) * (1.0 - outColor.w));
    }
    if (msdfText.shadowColor.w > 0.0)
    {
        float2 shadowUv = in.input_texcoord - msdfText.shadowOffset;
        float2 _609;
        if (draw.sources.x != 0.0)
        {
            _609 = float2(shadowUv.x, 1.0 - shadowUv.y);
        }
        else
        {
            _609 = shadowUv;
        }
        float4 _625 = image.sample(imageSmplr, _609);
        if (msdfText.mode > 0.5)
        {
            outerSd = _625.w;
        }
        else
        {
            float _237 = _625.x;
            float _238 = _625.y;
            outerSd = precise::max(precise::min(_237, _238), precise::min(precise::max(_237, _238), _625.z));
        }
        outColor += ((float4(msdfText.shadowColor.xyz * msdfText.shadowColor.w, msdfText.shadowColor.w) * fast::clamp(((outerSd - 0.5) * (_605 / precise::max(1.0, msdfText.shadowSoftness * _605))) + 0.5, 0.0, 1.0)) * (1.0 - outColor.w));
    }
    if (draw.flags.z != 0.0)
    {
        float2 _693;
        if (draw.sources.y != 0.0)
        {
            _693 = float2(in.input_maskcoord.x, 1.0 - in.input_maskcoord.y);
        }
        else
        {
            _693 = in.input_maskcoord;
        }
        float4 _714 = maskImage.sample(maskImageSmplr, _693);
        if (!(draw.flags.w != 0.0))
        {
            float4 _719 = _714;
            float3 _723 = _719.xyz * _719.w;
            float4 _823 = _719;
            _823.x = _723.x;
            _823.y = _723.y;
            _823.z = _723.z;
            _714 = _823;
        }
        bool _627;
        if (draw.flags.z == 2.0)
        {
            _627 = true;
        }
        else
        {
            _627 = draw.flags.z == 4.0;
        }
        float _628;
        if (_627)
        {
            _628 = dot(_714.xyz, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
        }
        else
        {
            _628 = _714.w;
        }
        if (draw.flags.z == 5.0)
        {
            _627 = true;
        }
        else
        {
            _627 = draw.flags.z == 6.0;
        }
        if (_627)
        {
            float3 _629;
            if (_714.w > 0.0)
            {
                _629 = fast::clamp(_714.xyz / float3(_714.w), float3(0.0), float3(1.0));
            }
            else
            {
                _629 = float3(0.0);
            }
            float _741;
            if (_629.x <= 0.003130800090730190277099609375)
            {
                _741 = 12.9200000762939453125 * _629.x;
            }
            else
            {
                _741 = (1.05499994754791259765625 * powr(_629.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _753;
            if (_629.y <= 0.003130800090730190277099609375)
            {
                _753 = 12.9200000762939453125 * _629.y;
            }
            else
            {
                _753 = (1.05499994754791259765625 * powr(_629.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _765;
            if (_629.z <= 0.003130800090730190277099609375)
            {
                _765 = 12.9200000762939453125 * _629.z;
            }
            else
            {
                _765 = (1.05499994754791259765625 * powr(_629.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            _628 = dot(float3(_741, _753, _765), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _714.w;
        }
        if (draw.flags.z == 3.0)
        {
            _627 = true;
        }
        else
        {
            _627 = draw.flags.z == 4.0;
        }
        if (_627)
        {
            _627 = true;
        }
        else
        {
            _627 = draw.flags.z == 6.0;
        }
        if (_627)
        {
            _628 = 1.0 - _628;
        }
        outerSd = _628;
    }
    else
    {
        outerSd = 1.0;
    }
    float4 _501 = outColor;
    float3 _518 = (_501.xyz * in.input_lightColor.xyz) + ((float3(_501.w) - _501.xyz) * in.input_darkColor);
    float4 _829 = _501;
    _829.x = _518.x;
    _829.y = _518.y;
    _829.z = _518.z;
    outColor = _829 * (in.input_lightColor.w * outerSd);
    if (draw.sources.w != 0.0)
    {
        _7 = outColor.w > 0.0;
    }
    else
    {
        _7 = false;
    }
    if (_7)
    {
        float3 _553 = fast::clamp(outColor.xyz / float3(outColor.w), float3(0.0), float3(1.0));
        float _779 = _553.x;
        float _786;
        if (_779 <= 0.003130800090730190277099609375)
        {
            _786 = 12.9200000762939453125 * _779;
        }
        else
        {
            _786 = (1.05499994754791259765625 * powr(_779, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _781 = _553.y;
        float _798;
        if (_781 <= 0.003130800090730190277099609375)
        {
            _798 = 12.9200000762939453125 * _781;
        }
        else
        {
            _798 = (1.05499994754791259765625 * powr(_781, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _783 = _553.z;
        float _810;
        if (_783 <= 0.003130800090730190277099609375)
        {
            _810 = 12.9200000762939453125 * _783;
        }
        else
        {
            _810 = (1.05499994754791259765625 * powr(_783, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float4 _557 = outColor;
        float3 _559 = float3(_786, _798, _810) * _557.w;
        float4 _835 = _557;
        _835.x = _559.x;
        _835.y = _559.y;
        _835.z = _559.z;
        outColor = _835;
    }
    out.entryPointParam_msdfTextFragment = outColor;
    return out;
}

