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

struct colorLutFragment_out
{
    float4 entryPointParam_colorLutFragment [[color(0)]];
};

struct colorLutFragment_in
{
    float2 input_texcoord [[user(locn0)]];
    float2 input_maskcoord [[user(locn1)]];
    float4 input_lightColor [[user(locn3)]];
    float3 input_darkColor [[user(locn4)]];
};

fragment colorLutFragment_out colorLutFragment(colorLutFragment_in in [[stage_in]], constant Draw2D_std140& draw [[buffer(2)]], texture2d<float> image [[texture(0)]], texture2d<float> maskImage [[texture(1)]], sampler imageSmplr [[sampler(0)]], sampler maskImageSmplr [[sampler(1)]])
{
    colorLutFragment_out out = {};
    do
    {
        float2 _550;
        if (draw.sources.x != 0.0)
        {
            _550 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
        }
        else
        {
            _550 = in.input_texcoord;
        }
        float4 _574 = image.sample(imageSmplr, _550);
        if (!(draw.flags.y != 0.0))
        {
            float4 _579 = _574;
            float3 _583 = _579.xyz * _579.w;
            float4 _1261 = _579;
            _1261.x = _583.x;
            _1261.y = _583.y;
            _1261.z = _583.z;
            _574 = _1261;
        }
        bool _14;
        if (draw.g.data[29].z <= 0.0)
        {
            _14 = true;
        }
        else
        {
            _14 = _574.w <= 0.0;
        }
        if (_14)
        {
            float2 _1248 = in.input_maskcoord;
            float4 _1249 = in.input_lightColor;
            float3 _1250 = in.input_darkColor;
            float4 _598 = _574;
            float _599;
            if (draw.flags.z != 0.0)
            {
                float2 _748;
                if (draw.sources.y != 0.0)
                {
                    _748 = float2(_1248.x, 1.0 - _1248.y);
                }
                else
                {
                    _748 = _1248;
                }
                float4 _769 = maskImage.sample(maskImageSmplr, _748);
                if (!(draw.flags.w != 0.0))
                {
                    float4 _774 = _769;
                    float3 _778 = _774.xyz * _774.w;
                    float4 _1267 = _774;
                    _1267.x = _778.x;
                    _1267.y = _778.y;
                    _1267.z = _778.z;
                    _769 = _1267;
                }
                bool _682;
                if (draw.flags.z == 2.0)
                {
                    _682 = true;
                }
                else
                {
                    _682 = draw.flags.z == 4.0;
                }
                float _683;
                if (_682)
                {
                    _683 = dot(_769.xyz, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
                }
                else
                {
                    _683 = _769.w;
                }
                if (draw.flags.z == 5.0)
                {
                    _682 = true;
                }
                else
                {
                    _682 = draw.flags.z == 6.0;
                }
                if (_682)
                {
                    float3 _684;
                    if (_769.w > 0.0)
                    {
                        _684 = fast::clamp(_769.xyz / float3(_769.w), float3(0.0), float3(1.0));
                    }
                    else
                    {
                        _684 = float3(0.0);
                    }
                    float _796;
                    if (_684.x <= 0.003130800090730190277099609375)
                    {
                        _796 = 12.9200000762939453125 * _684.x;
                    }
                    else
                    {
                        _796 = (1.05499994754791259765625 * powr(_684.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                    }
                    float _808;
                    if (_684.y <= 0.003130800090730190277099609375)
                    {
                        _808 = 12.9200000762939453125 * _684.y;
                    }
                    else
                    {
                        _808 = (1.05499994754791259765625 * powr(_684.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                    }
                    float _820;
                    if (_684.z <= 0.003130800090730190277099609375)
                    {
                        _820 = 12.9200000762939453125 * _684.z;
                    }
                    else
                    {
                        _820 = (1.05499994754791259765625 * powr(_684.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                    }
                    _683 = dot(float3(_796, _808, _820), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _769.w;
                }
                if (draw.flags.z == 3.0)
                {
                    _682 = true;
                }
                else
                {
                    _682 = draw.flags.z == 4.0;
                }
                if (_682)
                {
                    _682 = true;
                }
                else
                {
                    _682 = draw.flags.z == 6.0;
                }
                if (_682)
                {
                    _683 = 1.0 - _683;
                }
                _599 = _683;
            }
            else
            {
                _599 = 1.0;
            }
            float4 _614 = _598;
            float3 _629 = (_614.xyz * _1249.xyz) + ((float3(_614.w) - _614.xyz) * _1250);
            float4 _1273 = _614;
            _1273.x = _629.x;
            _1273.y = _629.y;
            _1273.z = _629.z;
            float4 _638 = _1273 * _1249.w;
            _598 = _638;
            float4 _600 = (_638 * _599) * float4(draw.tint.xyz * draw.tint.w, draw.tint.w);
            bool _601;
            if (draw.sources.w != 0.0)
            {
                _601 = _600.w > 0.0;
            }
            else
            {
                _601 = false;
            }
            if (_601)
            {
                float3 _669 = fast::clamp(_600.xyz / float3(_600.w), float3(0.0), float3(1.0));
                float _834 = _669.x;
                float _841;
                if (_834 <= 0.003130800090730190277099609375)
                {
                    _841 = 12.9200000762939453125 * _834;
                }
                else
                {
                    _841 = (1.05499994754791259765625 * powr(_834, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _836 = _669.y;
                float _853;
                if (_836 <= 0.003130800090730190277099609375)
                {
                    _853 = 12.9200000762939453125 * _836;
                }
                else
                {
                    _853 = (1.05499994754791259765625 * powr(_836, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _838 = _669.z;
                float _865;
                if (_838 <= 0.003130800090730190277099609375)
                {
                    _865 = 12.9200000762939453125 * _838;
                }
                else
                {
                    _865 = (1.05499994754791259765625 * powr(_838, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float4 _671 = _600;
                float3 _673 = float3(_841, _853, _865) * _671.w;
                float4 _1279 = _671;
                _1279.x = _673.x;
                _1279.y = _673.y;
                _1279.z = _673.z;
                _600 = _1279;
            }
            out.entryPointParam_colorLutFragment = _600;
            break;
        }
        float3 _480 = fast::clamp(_574.xyz / float3(_574.w), float3(0.0), float3(1.0));
        float3 coord;
        if (draw.g.data[29].w > 0.5)
        {
            float _879 = _480.x;
            float _886;
            if (_879 <= 0.003130800090730190277099609375)
            {
                _886 = 12.9200000762939453125 * _879;
            }
            else
            {
                _886 = (1.05499994754791259765625 * powr(_879, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _881 = _480.y;
            float _898;
            if (_881 <= 0.003130800090730190277099609375)
            {
                _898 = 12.9200000762939453125 * _881;
            }
            else
            {
                _898 = (1.05499994754791259765625 * powr(_881, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _883 = _480.z;
            float _910;
            if (_883 <= 0.003130800090730190277099609375)
            {
                _910 = 12.9200000762939453125 * _883;
            }
            else
            {
                _910 = (1.05499994754791259765625 * powr(_883, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            coord = float3(_886, _898, _910);
        }
        else
        {
            coord = _480;
        }
        float maxIdx = draw.g.data[29].y - 1.0;
        float blue = coord.z * maxIdx;
        float _496 = floor(blue);
        float uBase = (0.5 + (coord.x * maxIdx)) / (draw.g.data[29].y * draw.g.data[29].y);
        float v = (0.5 + (coord.y * maxIdx)) / draw.g.data[29].y;
        float _512 = (_496 / draw.g.data[29].y) + uBase;
        float2 _928;
        if (draw.sources.y != 0.0)
        {
            _928 = float2(_512, 1.0 - v);
        }
        else
        {
            _928 = float2(_512, v);
        }
        float4 _926 = maskImage.sample(maskImageSmplr, _928);
        float _517 = (precise::min(_496 + 1.0, maxIdx) / draw.g.data[29].y) + uBase;
        float2 _949;
        if (draw.sources.y != 0.0)
        {
            _949 = float2(_517, 1.0 - v);
        }
        else
        {
            _949 = float2(_517, v);
        }
        float2 _1254 = in.input_maskcoord;
        float4 _1255 = in.input_lightColor;
        float3 _1256 = in.input_darkColor;
        float4 _964 = float4(mix(_480, mix(_926.xyz, maskImage.sample(maskImageSmplr, _949).xyz, float3(blue - _496)), float3(draw.g.data[29].z)) * _574.w, _574.w);
        float _965;
        if (draw.flags.z != 0.0)
        {
            float2 _1114;
            if (draw.sources.y != 0.0)
            {
                _1114 = float2(_1254.x, 1.0 - _1254.y);
            }
            else
            {
                _1114 = _1254;
            }
            float4 _1135 = maskImage.sample(maskImageSmplr, _1114);
            if (!(draw.flags.w != 0.0))
            {
                float4 _1140 = _1135;
                float3 _1144 = _1140.xyz * _1140.w;
                float4 _1285 = _1140;
                _1285.x = _1144.x;
                _1285.y = _1144.y;
                _1285.z = _1144.z;
                _1135 = _1285;
            }
            bool _1048;
            if (draw.flags.z == 2.0)
            {
                _1048 = true;
            }
            else
            {
                _1048 = draw.flags.z == 4.0;
            }
            float _1049;
            if (_1048)
            {
                _1049 = dot(_1135.xyz, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
            }
            else
            {
                _1049 = _1135.w;
            }
            if (draw.flags.z == 5.0)
            {
                _1048 = true;
            }
            else
            {
                _1048 = draw.flags.z == 6.0;
            }
            if (_1048)
            {
                float3 _1050;
                if (_1135.w > 0.0)
                {
                    _1050 = fast::clamp(_1135.xyz / float3(_1135.w), float3(0.0), float3(1.0));
                }
                else
                {
                    _1050 = float3(0.0);
                }
                float _1162;
                if (_1050.x <= 0.003130800090730190277099609375)
                {
                    _1162 = 12.9200000762939453125 * _1050.x;
                }
                else
                {
                    _1162 = (1.05499994754791259765625 * powr(_1050.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _1174;
                if (_1050.y <= 0.003130800090730190277099609375)
                {
                    _1174 = 12.9200000762939453125 * _1050.y;
                }
                else
                {
                    _1174 = (1.05499994754791259765625 * powr(_1050.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _1186;
                if (_1050.z <= 0.003130800090730190277099609375)
                {
                    _1186 = 12.9200000762939453125 * _1050.z;
                }
                else
                {
                    _1186 = (1.05499994754791259765625 * powr(_1050.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                _1049 = dot(float3(_1162, _1174, _1186), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _1135.w;
            }
            if (draw.flags.z == 3.0)
            {
                _1048 = true;
            }
            else
            {
                _1048 = draw.flags.z == 4.0;
            }
            if (_1048)
            {
                _1048 = true;
            }
            else
            {
                _1048 = draw.flags.z == 6.0;
            }
            if (_1048)
            {
                _1049 = 1.0 - _1049;
            }
            _965 = _1049;
        }
        else
        {
            _965 = 1.0;
        }
        float4 _980 = _964;
        float3 _995 = (_980.xyz * _1255.xyz) + ((float3(_980.w) - _980.xyz) * _1256);
        float4 _1291 = _980;
        _1291.x = _995.x;
        _1291.y = _995.y;
        _1291.z = _995.z;
        float4 _1004 = _1291 * _1255.w;
        _964 = _1004;
        float4 _966 = (_1004 * _965) * float4(draw.tint.xyz * draw.tint.w, draw.tint.w);
        bool _967;
        if (draw.sources.w != 0.0)
        {
            _967 = _966.w > 0.0;
        }
        else
        {
            _967 = false;
        }
        if (_967)
        {
            float3 _1035 = fast::clamp(_966.xyz / float3(_966.w), float3(0.0), float3(1.0));
            float _1200 = _1035.x;
            float _1207;
            if (_1200 <= 0.003130800090730190277099609375)
            {
                _1207 = 12.9200000762939453125 * _1200;
            }
            else
            {
                _1207 = (1.05499994754791259765625 * powr(_1200, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _1202 = _1035.y;
            float _1219;
            if (_1202 <= 0.003130800090730190277099609375)
            {
                _1219 = 12.9200000762939453125 * _1202;
            }
            else
            {
                _1219 = (1.05499994754791259765625 * powr(_1202, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _1204 = _1035.z;
            float _1231;
            if (_1204 <= 0.003130800090730190277099609375)
            {
                _1231 = 12.9200000762939453125 * _1204;
            }
            else
            {
                _1231 = (1.05499994754791259765625 * powr(_1204, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float4 _1037 = _966;
            float3 _1039 = float3(_1207, _1219, _1231) * _1037.w;
            float4 _1297 = _1037;
            _1297.x = _1039.x;
            _1297.y = _1039.y;
            _1297.z = _1039.z;
            _966 = _1297;
        }
        out.entryPointParam_colorLutFragment = _966;
        break;
    } while(false);
    return out;
}

