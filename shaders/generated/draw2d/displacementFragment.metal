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

struct displacementFragment_out
{
    float4 entryPointParam_displacementFragment [[color(0)]];
};

struct displacementFragment_in
{
    float2 input_texcoord [[user(locn0)]];
    float2 input_maskcoord [[user(locn1)]];
    float4 input_lightColor [[user(locn3)]];
    float3 input_darkColor [[user(locn4)]];
};

fragment displacementFragment_out displacementFragment(displacementFragment_in in [[stage_in]], constant Draw2D_std140& draw [[buffer(2)]], texture2d<float> image [[texture(0)]], texture2d<float> maskImage [[texture(1)]], sampler imageSmplr [[sampler(0)]], sampler maskImageSmplr [[sampler(1)]])
{
    displacementFragment_out out = {};
    do
    {
        float2 _508;
        if (draw.sources.x != 0.0)
        {
            _508 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
        }
        else
        {
            _508 = in.input_texcoord;
        }
        float4 _532 = image.sample(imageSmplr, _508);
        if (!(draw.flags.y != 0.0))
        {
            float4 _537 = _532;
            float3 _541 = _537.xyz * _537.w;
            float4 _1223 = _537;
            _1223.x = _541.x;
            _1223.y = _541.y;
            _1223.z = _541.z;
            _532 = _1223;
        }
        float2 _556;
        if (draw.sources.y != 0.0)
        {
            _556 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
        }
        else
        {
            _556 = in.input_texcoord;
        }
        bool _576 = draw.flags.w != 0.0;
        float4 _577 = maskImage.sample(maskImageSmplr, _556);
        if (!_576)
        {
            float4 _582 = _577;
            float3 _586 = _582.xyz * _582.w;
            float4 _1229 = _582;
            _1229.x = _586.x;
            _1229.y = _586.y;
            _1229.z = _586.z;
            _577 = _1229;
        }
        if (_532.w <= 0.0)
        {
            float2 _1209 = in.input_maskcoord;
            float4 _1210 = in.input_lightColor;
            float3 _1211 = in.input_darkColor;
            float4 _595 = _577;
            float _596;
            if (draw.flags.z != 0.0)
            {
                float2 _745;
                if (draw.sources.y != 0.0)
                {
                    _745 = float2(_1209.x, 1.0 - _1209.y);
                }
                else
                {
                    _745 = _1209;
                }
                float4 _766 = maskImage.sample(maskImageSmplr, _745);
                if (!(draw.flags.w != 0.0))
                {
                    float4 _771 = _766;
                    float3 _775 = _771.xyz * _771.w;
                    float4 _1235 = _771;
                    _1235.x = _775.x;
                    _1235.y = _775.y;
                    _1235.z = _775.z;
                    _766 = _1235;
                }
                bool _679;
                if (draw.flags.z == 2.0)
                {
                    _679 = true;
                }
                else
                {
                    _679 = draw.flags.z == 4.0;
                }
                float _680;
                if (_679)
                {
                    _680 = dot(_766.xyz, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
                }
                else
                {
                    _680 = _766.w;
                }
                if (draw.flags.z == 5.0)
                {
                    _679 = true;
                }
                else
                {
                    _679 = draw.flags.z == 6.0;
                }
                if (_679)
                {
                    float3 _681;
                    if (_766.w > 0.0)
                    {
                        _681 = fast::clamp(_766.xyz / float3(_766.w), float3(0.0), float3(1.0));
                    }
                    else
                    {
                        _681 = float3(0.0);
                    }
                    float _793;
                    if (_681.x <= 0.003130800090730190277099609375)
                    {
                        _793 = 12.9200000762939453125 * _681.x;
                    }
                    else
                    {
                        _793 = (1.05499994754791259765625 * powr(_681.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                    }
                    float _805;
                    if (_681.y <= 0.003130800090730190277099609375)
                    {
                        _805 = 12.9200000762939453125 * _681.y;
                    }
                    else
                    {
                        _805 = (1.05499994754791259765625 * powr(_681.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                    }
                    float _817;
                    if (_681.z <= 0.003130800090730190277099609375)
                    {
                        _817 = 12.9200000762939453125 * _681.z;
                    }
                    else
                    {
                        _817 = (1.05499994754791259765625 * powr(_681.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                    }
                    _680 = dot(float3(_793, _805, _817), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _766.w;
                }
                if (draw.flags.z == 3.0)
                {
                    _679 = true;
                }
                else
                {
                    _679 = draw.flags.z == 4.0;
                }
                if (_679)
                {
                    _679 = true;
                }
                else
                {
                    _679 = draw.flags.z == 6.0;
                }
                if (_679)
                {
                    _680 = 1.0 - _680;
                }
                _596 = _680;
            }
            else
            {
                _596 = 1.0;
            }
            float4 _611 = _595;
            float3 _626 = (_611.xyz * _1210.xyz) + ((float3(_611.w) - _611.xyz) * _1211);
            float4 _1241 = _611;
            _1241.x = _626.x;
            _1241.y = _626.y;
            _1241.z = _626.z;
            float4 _635 = _1241 * _1210.w;
            _595 = _635;
            float4 _597 = (_635 * _596) * float4(draw.tint.xyz * draw.tint.w, draw.tint.w);
            bool _598;
            if (draw.sources.w != 0.0)
            {
                _598 = _597.w > 0.0;
            }
            else
            {
                _598 = false;
            }
            if (_598)
            {
                float3 _666 = fast::clamp(_597.xyz / float3(_597.w), float3(0.0), float3(1.0));
                float _831 = _666.x;
                float _838;
                if (_831 <= 0.003130800090730190277099609375)
                {
                    _838 = 12.9200000762939453125 * _831;
                }
                else
                {
                    _838 = (1.05499994754791259765625 * powr(_831, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _833 = _666.y;
                float _850;
                if (_833 <= 0.003130800090730190277099609375)
                {
                    _850 = 12.9200000762939453125 * _833;
                }
                else
                {
                    _850 = (1.05499994754791259765625 * powr(_833, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _835 = _666.z;
                float _862;
                if (_835 <= 0.003130800090730190277099609375)
                {
                    _862 = 12.9200000762939453125 * _835;
                }
                else
                {
                    _862 = (1.05499994754791259765625 * powr(_835, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float4 _668 = _597;
                float3 _670 = float3(_838, _850, _862) * _668.w;
                float4 _1247 = _668;
                _1247.x = _670.x;
                _1247.y = _670.y;
                _1247.z = _670.z;
                _597 = _1247;
            }
            out.entryPointParam_displacementFragment = _597;
            break;
        }
        float2 displacement = ((_532.xy * 2.0) / float2(_532.w)) - float2(1.0);
        float2 at = (in.input_texcoord + (draw.g.data[29].yz * displacement.x)) + (float2(draw.g.data[29].w, draw.g.data[30].x) * displacement.y);
        float2 _892;
        if (draw.sources.y != 0.0)
        {
            _892 = float2(at.x, 1.0 - at.y);
        }
        else
        {
            _892 = at;
        }
        float4 _907 = maskImage.sample(maskImageSmplr, _892);
        if (!_576)
        {
            float4 _912 = _907;
            float3 _916 = _912.xyz * _912.w;
            float4 _1253 = _912;
            _1253.x = _916.x;
            _1253.y = _916.y;
            _1253.z = _916.z;
            _907 = _1253;
        }
        float2 _1215 = in.input_maskcoord;
        float4 _1216 = in.input_lightColor;
        float3 _1217 = in.input_darkColor;
        float4 _925 = mix(_577, _907, float4(_532.w));
        float _926;
        if (draw.flags.z != 0.0)
        {
            float2 _1075;
            if (draw.sources.y != 0.0)
            {
                _1075 = float2(_1215.x, 1.0 - _1215.y);
            }
            else
            {
                _1075 = _1215;
            }
            float4 _1096 = maskImage.sample(maskImageSmplr, _1075);
            if (!(draw.flags.w != 0.0))
            {
                float4 _1101 = _1096;
                float3 _1105 = _1101.xyz * _1101.w;
                float4 _1259 = _1101;
                _1259.x = _1105.x;
                _1259.y = _1105.y;
                _1259.z = _1105.z;
                _1096 = _1259;
            }
            bool _1009;
            if (draw.flags.z == 2.0)
            {
                _1009 = true;
            }
            else
            {
                _1009 = draw.flags.z == 4.0;
            }
            float _1010;
            if (_1009)
            {
                _1010 = dot(_1096.xyz, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
            }
            else
            {
                _1010 = _1096.w;
            }
            if (draw.flags.z == 5.0)
            {
                _1009 = true;
            }
            else
            {
                _1009 = draw.flags.z == 6.0;
            }
            if (_1009)
            {
                float3 _1011;
                if (_1096.w > 0.0)
                {
                    _1011 = fast::clamp(_1096.xyz / float3(_1096.w), float3(0.0), float3(1.0));
                }
                else
                {
                    _1011 = float3(0.0);
                }
                float _1123;
                if (_1011.x <= 0.003130800090730190277099609375)
                {
                    _1123 = 12.9200000762939453125 * _1011.x;
                }
                else
                {
                    _1123 = (1.05499994754791259765625 * powr(_1011.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _1135;
                if (_1011.y <= 0.003130800090730190277099609375)
                {
                    _1135 = 12.9200000762939453125 * _1011.y;
                }
                else
                {
                    _1135 = (1.05499994754791259765625 * powr(_1011.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _1147;
                if (_1011.z <= 0.003130800090730190277099609375)
                {
                    _1147 = 12.9200000762939453125 * _1011.z;
                }
                else
                {
                    _1147 = (1.05499994754791259765625 * powr(_1011.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                _1010 = dot(float3(_1123, _1135, _1147), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _1096.w;
            }
            if (draw.flags.z == 3.0)
            {
                _1009 = true;
            }
            else
            {
                _1009 = draw.flags.z == 4.0;
            }
            if (_1009)
            {
                _1009 = true;
            }
            else
            {
                _1009 = draw.flags.z == 6.0;
            }
            if (_1009)
            {
                _1010 = 1.0 - _1010;
            }
            _926 = _1010;
        }
        else
        {
            _926 = 1.0;
        }
        float4 _941 = _925;
        float3 _956 = (_941.xyz * _1216.xyz) + ((float3(_941.w) - _941.xyz) * _1217);
        float4 _1265 = _941;
        _1265.x = _956.x;
        _1265.y = _956.y;
        _1265.z = _956.z;
        float4 _965 = _1265 * _1216.w;
        _925 = _965;
        float4 _927 = (_965 * _926) * float4(draw.tint.xyz * draw.tint.w, draw.tint.w);
        bool _928;
        if (draw.sources.w != 0.0)
        {
            _928 = _927.w > 0.0;
        }
        else
        {
            _928 = false;
        }
        if (_928)
        {
            float3 _996 = fast::clamp(_927.xyz / float3(_927.w), float3(0.0), float3(1.0));
            float _1161 = _996.x;
            float _1168;
            if (_1161 <= 0.003130800090730190277099609375)
            {
                _1168 = 12.9200000762939453125 * _1161;
            }
            else
            {
                _1168 = (1.05499994754791259765625 * powr(_1161, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _1163 = _996.y;
            float _1180;
            if (_1163 <= 0.003130800090730190277099609375)
            {
                _1180 = 12.9200000762939453125 * _1163;
            }
            else
            {
                _1180 = (1.05499994754791259765625 * powr(_1163, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _1165 = _996.z;
            float _1192;
            if (_1165 <= 0.003130800090730190277099609375)
            {
                _1192 = 12.9200000762939453125 * _1165;
            }
            else
            {
                _1192 = (1.05499994754791259765625 * powr(_1165, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float4 _998 = _927;
            float3 _1000 = float3(_1168, _1180, _1192) * _998.w;
            float4 _1271 = _998;
            _1271.x = _1000.x;
            _1271.y = _1000.y;
            _1271.z = _1000.z;
            _927 = _1271;
        }
        out.entryPointParam_displacementFragment = _927;
        break;
    } while(false);
    return out;
}

