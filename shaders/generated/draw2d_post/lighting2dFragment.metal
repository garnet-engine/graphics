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
    float2 _674;
    if (draw.sources.x != 0.0)
    {
        _674 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
    }
    else
    {
        _674 = in.input_texcoord;
    }
    float4 _698 = image.sample(imageSmplr, _674);
    if (!(draw.flags.y != 0.0))
    {
        float4 _703 = _698;
        float3 _707 = _703.xyz * _703.w;
        float4 _1196 = _703;
        _1196.x = _707.x;
        _1196.y = _707.y;
        _1196.z = _707.z;
        _698 = _1196;
    }
    float4 _717;
    do
    {
        if (_698.w <= 0.0)
        {
            _717 = _698;
            break;
        }
        int _735 = clamp(int(lighting2d.lightCount + 0.5), 0, 8);
        float2 _745 = float2(in.input_texcoord.x * lighting2d.viewport.x, in.input_texcoord.y * lighting2d.viewport.y);
        float3 _718;
        if (lighting2d.normalMap > 0.5)
        {
            float2 _890;
            if (draw.sources.y != 0.0)
            {
                _890 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
            }
            else
            {
                _890 = in.input_texcoord;
            }
            float3 _754 = (maskImage.sample(maskImageSmplr, _890).xyz * 2.0) - float3(1.0);
            _718 = fast::normalize(float3(_754.xy, precise::max(_754.z, 0.0500000007450580596923828125)));
        }
        else
        {
            _718 = float3(0.0, 0.0, 1.0);
        }
        int _720 = 0;
        float3 _719 = lighting2d.ambient;
        float3 _721;
        bool _722;
        float _723;
        for (;;)
        {
            bool _767_ladder_break = false;
            do
            {
                if (!(_720 < 8))
                {
                    _767_ladder_break = true;
                    break;
                }
                if (_720 >= _735)
                {
                    _767_ladder_break = true;
                    break;
                }
                if (lighting2d.lightShape.data[_720].w < (-1.5))
                {
                    _721 = _719 + (lighting2d.lightColor.data[_720].xyz * (lighting2d.lightColor.data[_720].w * precise::max(dot(_718, fast::normalize(float3(-lighting2d.lightShape.data[_720].x, -lighting2d.lightShape.data[_720].y, precise::max(lighting2d.lightPlacement.data[_720].w, 0.00999999977648258209228515625)))), 0.0)));
                }
                else
                {
                    float2 _813 = lighting2d.lightPlacement.data[_720].xy - _745;
                    float _814 = length(_813);
                    if (_814 >= lighting2d.lightPlacement.data[_720].z)
                    {
                        break;
                    }
                    float _821 = 1.0 - (_814 / precise::max(lighting2d.lightPlacement.data[_720].z, 9.9999997473787516355514526367188e-05));
                    float _822 = _821 * _821;
                    if (lighting2d.lightShape.data[_720].w <= 1.5)
                    {
                        _722 = _814 > 9.9999997473787516355514526367188e-05;
                    }
                    else
                    {
                        _722 = false;
                    }
                    if (_722)
                    {
                        float _841 = fast::clamp((dot((_745 - lighting2d.lightPlacement.data[_720].xy) / float2(_814), fast::normalize(lighting2d.lightShape.data[_720].xy)) - lighting2d.lightShape.data[_720].w) / precise::max(lighting2d.lightShape.data[_720].z - lighting2d.lightShape.data[_720].w, 9.9999997473787516355514526367188e-05), 0.0, 1.0);
                        _723 = _822 * ((_841 * _841) * (3.0 - (2.0 * _841)));
                    }
                    else
                    {
                        _723 = _822;
                    }
                    _721 = _719 + (lighting2d.lightColor.data[_720].xyz * ((lighting2d.lightColor.data[_720].w * _723) * precise::max(dot(_718, fast::normalize(float3(_813, precise::max(lighting2d.lightPlacement.data[_720].w, 0.00999999977648258209228515625)))), 0.0)));
                }
                _719 = _721;
                break;
            } while(false);
            if (_767_ladder_break)
            {
                break;
            }
            _720++;
            continue;
        }
        _717 = float4(((_698.xyz / float3(_698.w)) * _719) * _698.w, _698.w);
        break;
    } while(false);
    float2 _1189 = in.input_maskcoord;
    float4 _1190 = in.input_lightColor;
    float3 _1191 = in.input_darkColor;
    float4 _905 = _717;
    float _906;
    if (draw.flags.z != 0.0)
    {
        float2 _1055;
        if (draw.sources.y != 0.0)
        {
            _1055 = float2(_1189.x, 1.0 - _1189.y);
        }
        else
        {
            _1055 = _1189;
        }
        float4 _1076 = maskImage.sample(maskImageSmplr, _1055);
        if (!(draw.flags.w != 0.0))
        {
            float4 _1081 = _1076;
            float3 _1085 = _1081.xyz * _1081.w;
            float4 _1202 = _1081;
            _1202.x = _1085.x;
            _1202.y = _1085.y;
            _1202.z = _1085.z;
            _1076 = _1202;
        }
        bool _989;
        if (draw.flags.z == 2.0)
        {
            _989 = true;
        }
        else
        {
            _989 = draw.flags.z == 4.0;
        }
        float _990;
        if (_989)
        {
            _990 = dot(_1076.xyz, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
        }
        else
        {
            _990 = _1076.w;
        }
        if (draw.flags.z == 5.0)
        {
            _989 = true;
        }
        else
        {
            _989 = draw.flags.z == 6.0;
        }
        if (_989)
        {
            float3 _991;
            if (_1076.w > 0.0)
            {
                _991 = fast::clamp(_1076.xyz / float3(_1076.w), float3(0.0), float3(1.0));
            }
            else
            {
                _991 = float3(0.0);
            }
            float _1103;
            if (_991.x <= 0.003130800090730190277099609375)
            {
                _1103 = 12.9200000762939453125 * _991.x;
            }
            else
            {
                _1103 = (1.05499994754791259765625 * powr(_991.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _1115;
            if (_991.y <= 0.003130800090730190277099609375)
            {
                _1115 = 12.9200000762939453125 * _991.y;
            }
            else
            {
                _1115 = (1.05499994754791259765625 * powr(_991.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _1127;
            if (_991.z <= 0.003130800090730190277099609375)
            {
                _1127 = 12.9200000762939453125 * _991.z;
            }
            else
            {
                _1127 = (1.05499994754791259765625 * powr(_991.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            _990 = dot(float3(_1103, _1115, _1127), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _1076.w;
        }
        if (draw.flags.z == 3.0)
        {
            _989 = true;
        }
        else
        {
            _989 = draw.flags.z == 4.0;
        }
        if (_989)
        {
            _989 = true;
        }
        else
        {
            _989 = draw.flags.z == 6.0;
        }
        if (_989)
        {
            _990 = 1.0 - _990;
        }
        _906 = _990;
    }
    else
    {
        _906 = 1.0;
    }
    float4 _921 = _905;
    float3 _936 = (_921.xyz * _1190.xyz) + ((float3(_921.w) - _921.xyz) * _1191);
    float4 _1208 = _921;
    _1208.x = _936.x;
    _1208.y = _936.y;
    _1208.z = _936.z;
    float4 _945 = _1208 * _1190.w;
    _905 = _945;
    float4 _907 = (_945 * _906) * float4(draw.tint.xyz * draw.tint.w, draw.tint.w);
    bool _908;
    if (draw.sources.w != 0.0)
    {
        _908 = _907.w > 0.0;
    }
    else
    {
        _908 = false;
    }
    if (_908)
    {
        float3 _976 = fast::clamp(_907.xyz / float3(_907.w), float3(0.0), float3(1.0));
        float _1141 = _976.x;
        float _1148;
        if (_1141 <= 0.003130800090730190277099609375)
        {
            _1148 = 12.9200000762939453125 * _1141;
        }
        else
        {
            _1148 = (1.05499994754791259765625 * powr(_1141, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _1143 = _976.y;
        float _1160;
        if (_1143 <= 0.003130800090730190277099609375)
        {
            _1160 = 12.9200000762939453125 * _1143;
        }
        else
        {
            _1160 = (1.05499994754791259765625 * powr(_1143, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _1145 = _976.z;
        float _1172;
        if (_1145 <= 0.003130800090730190277099609375)
        {
            _1172 = 12.9200000762939453125 * _1145;
        }
        else
        {
            _1172 = (1.05499994754791259765625 * powr(_1145, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float4 _978 = _907;
        float3 _980 = float3(_1148, _1160, _1172) * _978.w;
        float4 _1214 = _978;
        _1214.x = _980.x;
        _1214.y = _980.y;
        _1214.z = _980.z;
        _907 = _1214;
    }
    out.entryPointParam_lighting2dFragment = _907;
    return out;
}

