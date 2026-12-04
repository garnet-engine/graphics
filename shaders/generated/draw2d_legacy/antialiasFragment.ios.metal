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

struct antialiasFragment_out
{
    float4 entryPointParam_antialiasFragment [[color(0)]];
};

struct antialiasFragment_in
{
    float2 input_texcoord [[user(locn0)]];
    float2 input_maskcoord [[user(locn1)]];
    float4 input_lightColor [[user(locn3)]];
    float3 input_darkColor [[user(locn4)]];
};

fragment antialiasFragment_out antialiasFragment(antialiasFragment_in in [[stage_in]], constant Draw2D_std140& draw [[buffer(2)]], texture2d<float> image [[texture(0)]], texture2d<float> maskImage [[texture(1)]], sampler imageSmplr [[sampler(0)]], sampler maskImageSmplr [[sampler(1)]])
{
    antialiasFragment_out out = {};
    float2 _577;
    if (draw.sources.x != 0.0)
    {
        _577 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
    }
    else
    {
        _577 = in.input_texcoord;
    }
    float4 _601 = image.sample(imageSmplr, _577);
    if (!(draw.flags.y != 0.0))
    {
        float4 _606 = _601;
        float3 _610 = _606.xyz * _606.w;
        float4 _1068 = _606;
        _1068.x = _610.x;
        _1068.y = _610.y;
        _1068.z = _610.z;
        _601 = _1068;
    }
    float2 _154 = float2(uint2(uint2(image.get_width(), image.get_height())));
    float2 px = float2(1.0) / _154;
    float2 _160 = in.input_texcoord + (float2(-1.0) / _154);
    float2 _632;
    if (draw.sources.x != 0.0)
    {
        _632 = float2(_160.x, 1.0 - _160.y);
    }
    else
    {
        _632 = _160;
    }
    float4 _648 = image.sample(imageSmplr, _632);
    float _163 = dot(_648.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625));
    float2 _170 = in.input_texcoord + (float2(1.0, -1.0) / _154);
    float2 _650;
    if (draw.sources.x != 0.0)
    {
        _650 = float2(_170.x, 1.0 - _170.y);
    }
    else
    {
        _650 = _170;
    }
    float4 _666 = image.sample(imageSmplr, _650);
    float _173 = dot(_666.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625));
    float2 _176 = in.input_texcoord + (float2(-1.0, 1.0) / _154);
    float2 _668;
    if (draw.sources.x != 0.0)
    {
        _668 = float2(_176.x, 1.0 - _176.y);
    }
    else
    {
        _668 = _176;
    }
    float4 _684 = image.sample(imageSmplr, _668);
    float _179 = dot(_684.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625));
    float2 _180 = in.input_texcoord + px;
    float2 _686;
    if (draw.sources.x != 0.0)
    {
        _686 = float2(_180.x, 1.0 - _180.y);
    }
    else
    {
        _686 = _180;
    }
    float4 _702 = image.sample(imageSmplr, _686);
    float _183 = dot(_702.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625));
    float _185 = dot(_601.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625));
    float _195 = _163 + _173;
    float _198 = -(_195 - (_179 + _183));
    float _201 = (_163 + _179) - (_173 + _183);
    float2 dir = fast::clamp(float2(_198, _201) * (1.0 / (precise::min(abs(_198), abs(_201)) + precise::max(((_195 + _179) + _183) * 0.03125, 0.0078125))), float2(-8.0), float2(8.0)) * px;
    float2 _223 = in.input_texcoord + (dir * (-0.1666666567325592041015625));
    float2 _704;
    if (draw.sources.x != 0.0)
    {
        _704 = float2(_223.x, 1.0 - _223.y);
    }
    else
    {
        _704 = _223;
    }
    float4 _720 = image.sample(imageSmplr, _704);
    float2 _227 = in.input_texcoord + (dir * 0.166666686534881591796875);
    float2 _722;
    if (draw.sources.x != 0.0)
    {
        _722 = float2(_227.x, 1.0 - _227.y);
    }
    else
    {
        _722 = _227;
    }
    float4 _738 = image.sample(imageSmplr, _722);
    float4 a = (_720 + _738) * 0.5;
    float2 _233 = dir * 0.5;
    float2 _234 = in.input_texcoord - _233;
    float2 _740;
    if (draw.sources.x != 0.0)
    {
        _740 = float2(_234.x, 1.0 - _234.y);
    }
    else
    {
        _740 = _234;
    }
    float4 _756 = image.sample(imageSmplr, _740);
    float2 _236 = in.input_texcoord + _233;
    float2 _758;
    if (draw.sources.x != 0.0)
    {
        _758 = float2(_236.x, 1.0 - _236.y);
    }
    else
    {
        _758 = _236;
    }
    float4 _774 = image.sample(imageSmplr, _758);
    float4 b = (a * 0.5) + ((_756 + _774) * 0.25);
    float _243 = dot(b.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625));
    bool _14;
    if (_243 < precise::min(_185, precise::min(precise::min(_163, _173), precise::min(_179, _183))))
    {
        _14 = true;
    }
    else
    {
        _14 = _243 > precise::max(_185, precise::max(precise::max(_163, _173), precise::max(_179, _183)));
    }
    float4 _16;
    if (_14)
    {
        _16 = a;
    }
    else
    {
        _16 = b;
    }
    float2 _1060 = in.input_maskcoord;
    float4 _1061 = in.input_lightColor;
    float3 _1062 = in.input_darkColor;
    float4 _776 = _16;
    float _777;
    if (draw.flags.z != 0.0)
    {
        float2 _926;
        if (draw.sources.y != 0.0)
        {
            _926 = float2(_1060.x, 1.0 - _1060.y);
        }
        else
        {
            _926 = _1060;
        }
        float4 _947 = maskImage.sample(maskImageSmplr, _926);
        if (!(draw.flags.w != 0.0))
        {
            float4 _952 = _947;
            float3 _956 = _952.xyz * _952.w;
            float4 _1074 = _952;
            _1074.x = _956.x;
            _1074.y = _956.y;
            _1074.z = _956.z;
            _947 = _1074;
        }
        bool _860;
        if (draw.flags.z == 2.0)
        {
            _860 = true;
        }
        else
        {
            _860 = draw.flags.z == 4.0;
        }
        float _861;
        if (_860)
        {
            _861 = dot(_947.xyz, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
        }
        else
        {
            _861 = _947.w;
        }
        if (draw.flags.z == 5.0)
        {
            _860 = true;
        }
        else
        {
            _860 = draw.flags.z == 6.0;
        }
        if (_860)
        {
            float3 _862;
            if (_947.w > 0.0)
            {
                _862 = fast::clamp(_947.xyz / float3(_947.w), float3(0.0), float3(1.0));
            }
            else
            {
                _862 = float3(0.0);
            }
            float _974;
            if (_862.x <= 0.003130800090730190277099609375)
            {
                _974 = 12.9200000762939453125 * _862.x;
            }
            else
            {
                _974 = (1.05499994754791259765625 * powr(_862.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _986;
            if (_862.y <= 0.003130800090730190277099609375)
            {
                _986 = 12.9200000762939453125 * _862.y;
            }
            else
            {
                _986 = (1.05499994754791259765625 * powr(_862.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _998;
            if (_862.z <= 0.003130800090730190277099609375)
            {
                _998 = 12.9200000762939453125 * _862.z;
            }
            else
            {
                _998 = (1.05499994754791259765625 * powr(_862.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            _861 = dot(float3(_974, _986, _998), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _947.w;
        }
        if (draw.flags.z == 3.0)
        {
            _860 = true;
        }
        else
        {
            _860 = draw.flags.z == 4.0;
        }
        if (_860)
        {
            _860 = true;
        }
        else
        {
            _860 = draw.flags.z == 6.0;
        }
        if (_860)
        {
            _861 = 1.0 - _861;
        }
        _777 = _861;
    }
    else
    {
        _777 = 1.0;
    }
    float4 _792 = _776;
    float3 _807 = (_792.xyz * _1061.xyz) + ((float3(_792.w) - _792.xyz) * _1062);
    float4 _1080 = _792;
    _1080.x = _807.x;
    _1080.y = _807.y;
    _1080.z = _807.z;
    float4 _816 = _1080 * _1061.w;
    _776 = _816;
    float4 _778 = (_816 * _777) * float4(draw.tint.xyz * draw.tint.w, draw.tint.w);
    bool _779;
    if (draw.sources.w != 0.0)
    {
        _779 = _778.w > 0.0;
    }
    else
    {
        _779 = false;
    }
    if (_779)
    {
        float3 _847 = fast::clamp(_778.xyz / float3(_778.w), float3(0.0), float3(1.0));
        float _1012 = _847.x;
        float _1019;
        if (_1012 <= 0.003130800090730190277099609375)
        {
            _1019 = 12.9200000762939453125 * _1012;
        }
        else
        {
            _1019 = (1.05499994754791259765625 * powr(_1012, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _1014 = _847.y;
        float _1031;
        if (_1014 <= 0.003130800090730190277099609375)
        {
            _1031 = 12.9200000762939453125 * _1014;
        }
        else
        {
            _1031 = (1.05499994754791259765625 * powr(_1014, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _1016 = _847.z;
        float _1043;
        if (_1016 <= 0.003130800090730190277099609375)
        {
            _1043 = 12.9200000762939453125 * _1016;
        }
        else
        {
            _1043 = (1.05499994754791259765625 * powr(_1016, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float4 _849 = _778;
        float3 _851 = float3(_1019, _1031, _1043) * _849.w;
        float4 _1086 = _849;
        _1086.x = _851.x;
        _1086.y = _851.y;
        _1086.z = _851.z;
        _778 = _1086;
    }
    out.entryPointParam_antialiasFragment = _778;
    return out;
}

