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

struct _Array_std140_vector_float_4_8
{
    float4 data[8];
};

struct Lighting2DParams_std140
{
    float lightCount;
    float2 viewport;
    float normalMap;
    float3 ambient;
    _Array_std140_vector_float_4_8 lightPlacement;
    _Array_std140_vector_float_4_8 lightColor;
    _Array_std140_vector_float_4_8 lightShape;
};

struct lighting2dFragment_out
{
    float4 entryPointParam_lighting2dFragment [[color(0)]];
};

struct lighting2dFragment_in
{
    float2 input_texcoord [[user(locn0)]];
    float2 input_maskcoord [[user(locn1)]];
    float4 input_lightColor [[user(locn3)]];
    float3 input_darkColor [[user(locn4)]];
};

fragment lighting2dFragment_out lighting2dFragment(lighting2dFragment_in in [[stage_in]], constant Draw2D_std140& draw [[buffer(2)]], constant Lighting2DParams_std140& lighting2d [[buffer(4)]], texture2d<float> image [[texture(0)]], texture2d<float> maskImage [[texture(1)]], sampler imageSmplr [[sampler(0)]], sampler maskImageSmplr [[sampler(1)]])
{
    lighting2dFragment_out out = {};
    float2 _677;
    if (draw.sources.x != 0.0)
    {
        _677 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
    }
    else
    {
        _677 = in.input_texcoord;
    }
    float4 _701 = image.sample(imageSmplr, _677);
    if (!(draw.flags.y != 0.0))
    {
        float4 _706 = _701;
        float3 _710 = _706.xyz * _706.w;
        float4 _1199 = _706;
        _1199.x = _710.x;
        _1199.y = _710.y;
        _1199.z = _710.z;
        _701 = _1199;
    }
    float4 _720;
    do
    {
        if (_701.w <= 0.0)
        {
            _720 = _701;
            break;
        }
        int _738 = clamp(int(lighting2d.lightCount + 0.5), 0, 8);
        float2 _748 = float2(in.input_texcoord.x * lighting2d.viewport.x, in.input_texcoord.y * lighting2d.viewport.y);
        float3 _721;
        if (lighting2d.normalMap > 0.5)
        {
            float2 _893;
            if (draw.sources.y != 0.0)
            {
                _893 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
            }
            else
            {
                _893 = in.input_texcoord;
            }
            float3 _757 = (maskImage.sample(maskImageSmplr, _893).xyz * 2.0) - float3(1.0);
            _721 = fast::normalize(float3(_757.xy, precise::max(_757.z, 0.0500000007450580596923828125)));
        }
        else
        {
            _721 = float3(0.0, 0.0, 1.0);
        }
        int _723 = 0;
        float3 _722 = lighting2d.ambient;
        float3 _724;
        bool _725;
        float _726;
        for (;;)
        {
            bool _770_ladder_break = false;
            do
            {
                if (!(_723 < 8))
                {
                    _770_ladder_break = true;
                    break;
                }
                if (_723 >= _738)
                {
                    _770_ladder_break = true;
                    break;
                }
                if (lighting2d.lightShape.data[_723].w < (-1.5))
                {
                    _724 = _722 + (lighting2d.lightColor.data[_723].xyz * (lighting2d.lightColor.data[_723].w * precise::max(dot(_721, fast::normalize(float3(-lighting2d.lightShape.data[_723].x, -lighting2d.lightShape.data[_723].y, precise::max(lighting2d.lightPlacement.data[_723].w, 0.00999999977648258209228515625)))), 0.0)));
                }
                else
                {
                    float2 _816 = lighting2d.lightPlacement.data[_723].xy - _748;
                    float _817 = length(_816);
                    if (_817 >= lighting2d.lightPlacement.data[_723].z)
                    {
                        break;
                    }
                    float _824 = 1.0 - (_817 / precise::max(lighting2d.lightPlacement.data[_723].z, 9.9999997473787516355514526367188e-05));
                    float _825 = _824 * _824;
                    if (lighting2d.lightShape.data[_723].w <= 1.5)
                    {
                        _725 = _817 > 9.9999997473787516355514526367188e-05;
                    }
                    else
                    {
                        _725 = false;
                    }
                    if (_725)
                    {
                        float _844 = fast::clamp((dot((_748 - lighting2d.lightPlacement.data[_723].xy) / float2(_817), fast::normalize(lighting2d.lightShape.data[_723].xy)) - lighting2d.lightShape.data[_723].w) / precise::max(lighting2d.lightShape.data[_723].z - lighting2d.lightShape.data[_723].w, 9.9999997473787516355514526367188e-05), 0.0, 1.0);
                        _726 = _825 * ((_844 * _844) * (3.0 - (2.0 * _844)));
                    }
                    else
                    {
                        _726 = _825;
                    }
                    _724 = _722 + (lighting2d.lightColor.data[_723].xyz * ((lighting2d.lightColor.data[_723].w * _726) * precise::max(dot(_721, fast::normalize(float3(_816, precise::max(lighting2d.lightPlacement.data[_723].w, 0.00999999977648258209228515625)))), 0.0)));
                }
                _722 = _724;
                break;
            } while(false);
            if (_770_ladder_break)
            {
                break;
            }
            _723++;
            continue;
        }
        _720 = float4(((_701.xyz / float3(_701.w)) * _722) * _701.w, _701.w);
        break;
    } while(false);
    float2 _1192 = in.input_maskcoord;
    float4 _1193 = in.input_lightColor;
    float3 _1194 = in.input_darkColor;
    float4 _908 = _720;
    float _909;
    if (draw.flags.z != 0.0)
    {
        float2 _1058;
        if (draw.sources.y != 0.0)
        {
            _1058 = float2(_1192.x, 1.0 - _1192.y);
        }
        else
        {
            _1058 = _1192;
        }
        float4 _1079 = maskImage.sample(maskImageSmplr, _1058);
        if (!(draw.flags.w != 0.0))
        {
            float4 _1084 = _1079;
            float3 _1088 = _1084.xyz * _1084.w;
            float4 _1205 = _1084;
            _1205.x = _1088.x;
            _1205.y = _1088.y;
            _1205.z = _1088.z;
            _1079 = _1205;
        }
        bool _992;
        if (draw.flags.z == 2.0)
        {
            _992 = true;
        }
        else
        {
            _992 = draw.flags.z == 4.0;
        }
        float _993;
        if (_992)
        {
            _993 = dot(_1079.xyz, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
        }
        else
        {
            _993 = _1079.w;
        }
        if (draw.flags.z == 5.0)
        {
            _992 = true;
        }
        else
        {
            _992 = draw.flags.z == 6.0;
        }
        if (_992)
        {
            float3 _994;
            if (_1079.w > 0.0)
            {
                _994 = fast::clamp(_1079.xyz / float3(_1079.w), float3(0.0), float3(1.0));
            }
            else
            {
                _994 = float3(0.0);
            }
            float _1106;
            if (_994.x <= 0.003130800090730190277099609375)
            {
                _1106 = 12.9200000762939453125 * _994.x;
            }
            else
            {
                _1106 = (1.05499994754791259765625 * powr(_994.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _1118;
            if (_994.y <= 0.003130800090730190277099609375)
            {
                _1118 = 12.9200000762939453125 * _994.y;
            }
            else
            {
                _1118 = (1.05499994754791259765625 * powr(_994.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _1130;
            if (_994.z <= 0.003130800090730190277099609375)
            {
                _1130 = 12.9200000762939453125 * _994.z;
            }
            else
            {
                _1130 = (1.05499994754791259765625 * powr(_994.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            _993 = dot(float3(_1106, _1118, _1130), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _1079.w;
        }
        if (draw.flags.z == 3.0)
        {
            _992 = true;
        }
        else
        {
            _992 = draw.flags.z == 4.0;
        }
        if (_992)
        {
            _992 = true;
        }
        else
        {
            _992 = draw.flags.z == 6.0;
        }
        if (_992)
        {
            _993 = 1.0 - _993;
        }
        _909 = _993;
    }
    else
    {
        _909 = 1.0;
    }
    float4 _924 = _908;
    float3 _939 = (_924.xyz * _1193.xyz) + ((float3(_924.w) - _924.xyz) * _1194);
    float4 _1211 = _924;
    _1211.x = _939.x;
    _1211.y = _939.y;
    _1211.z = _939.z;
    float4 _948 = _1211 * _1193.w;
    _908 = _948;
    float4 _910 = (_948 * _909) * float4(draw.tint.xyz * draw.tint.w, draw.tint.w);
    bool _911;
    if (draw.sources.w != 0.0)
    {
        _911 = _910.w > 0.0;
    }
    else
    {
        _911 = false;
    }
    if (_911)
    {
        float3 _979 = fast::clamp(_910.xyz / float3(_910.w), float3(0.0), float3(1.0));
        float _1144 = _979.x;
        float _1151;
        if (_1144 <= 0.003130800090730190277099609375)
        {
            _1151 = 12.9200000762939453125 * _1144;
        }
        else
        {
            _1151 = (1.05499994754791259765625 * powr(_1144, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _1146 = _979.y;
        float _1163;
        if (_1146 <= 0.003130800090730190277099609375)
        {
            _1163 = 12.9200000762939453125 * _1146;
        }
        else
        {
            _1163 = (1.05499994754791259765625 * powr(_1146, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _1148 = _979.z;
        float _1175;
        if (_1148 <= 0.003130800090730190277099609375)
        {
            _1175 = 12.9200000762939453125 * _1148;
        }
        else
        {
            _1175 = (1.05499994754791259765625 * powr(_1148, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float4 _981 = _910;
        float3 _983 = float3(_1151, _1163, _1175) * _981.w;
        float4 _1217 = _981;
        _1217.x = _983.x;
        _1217.y = _983.y;
        _1217.z = _983.z;
        _910 = _1217;
    }
    out.entryPointParam_lighting2dFragment = _910;
    return out;
}

