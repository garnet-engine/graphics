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

struct DisplacementParams_std140
{
    float2 red;
    float2 green;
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

fragment displacementFragment_out displacementFragment(displacementFragment_in in [[stage_in]], constant Draw2D_std140& draw [[buffer(2)]], constant DisplacementParams_std140& displacement [[buffer(4)]], texture2d<float> image [[texture(0)]], texture2d<float> maskImage [[texture(1)]], sampler imageSmplr [[sampler(0)]], sampler maskImageSmplr [[sampler(1)]])
{
    displacementFragment_out out = {};
    do
    {
        float2 _493;
        if (draw.sources.x != 0.0)
        {
            _493 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
        }
        else
        {
            _493 = in.input_texcoord;
        }
        float4 _517 = image.sample(imageSmplr, _493);
        if (!(draw.flags.y != 0.0))
        {
            float4 _522 = _517;
            float3 _526 = _522.xyz * _522.w;
            float4 _1196 = _522;
            _1196.x = _526.x;
            _1196.y = _526.y;
            _1196.z = _526.z;
            _517 = _1196;
        }
        float2 _541;
        if (draw.sources.y != 0.0)
        {
            _541 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
        }
        else
        {
            _541 = in.input_texcoord;
        }
        bool _561 = draw.flags.w != 0.0;
        float4 _562 = maskImage.sample(maskImageSmplr, _541);
        if (!_561)
        {
            float4 _567 = _562;
            float3 _571 = _567.xyz * _567.w;
            float4 _1202 = _567;
            _1202.x = _571.x;
            _1202.y = _571.y;
            _1202.z = _571.z;
            _562 = _1202;
        }
        if (_517.w <= 0.0)
        {
            float2 _1182 = in.input_maskcoord;
            float4 _1183 = in.input_lightColor;
            float3 _1184 = in.input_darkColor;
            float4 _580 = _562;
            float _581;
            if (draw.flags.z != 0.0)
            {
                float2 _730;
                if (draw.sources.y != 0.0)
                {
                    _730 = float2(_1182.x, 1.0 - _1182.y);
                }
                else
                {
                    _730 = _1182;
                }
                float4 _751 = maskImage.sample(maskImageSmplr, _730);
                if (!(draw.flags.w != 0.0))
                {
                    float4 _756 = _751;
                    float3 _760 = _756.xyz * _756.w;
                    float4 _1208 = _756;
                    _1208.x = _760.x;
                    _1208.y = _760.y;
                    _1208.z = _760.z;
                    _751 = _1208;
                }
                bool _664;
                if (draw.flags.z == 2.0)
                {
                    _664 = true;
                }
                else
                {
                    _664 = draw.flags.z == 4.0;
                }
                float _665;
                if (_664)
                {
                    _665 = dot(_751.xyz, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
                }
                else
                {
                    _665 = _751.w;
                }
                if (draw.flags.z == 5.0)
                {
                    _664 = true;
                }
                else
                {
                    _664 = draw.flags.z == 6.0;
                }
                if (_664)
                {
                    float3 _666;
                    if (_751.w > 0.0)
                    {
                        _666 = fast::clamp(_751.xyz / float3(_751.w), float3(0.0), float3(1.0));
                    }
                    else
                    {
                        _666 = float3(0.0);
                    }
                    float _778;
                    if (_666.x <= 0.003130800090730190277099609375)
                    {
                        _778 = 12.9200000762939453125 * _666.x;
                    }
                    else
                    {
                        _778 = (1.05499994754791259765625 * powr(_666.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                    }
                    float _790;
                    if (_666.y <= 0.003130800090730190277099609375)
                    {
                        _790 = 12.9200000762939453125 * _666.y;
                    }
                    else
                    {
                        _790 = (1.05499994754791259765625 * powr(_666.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                    }
                    float _802;
                    if (_666.z <= 0.003130800090730190277099609375)
                    {
                        _802 = 12.9200000762939453125 * _666.z;
                    }
                    else
                    {
                        _802 = (1.05499994754791259765625 * powr(_666.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                    }
                    _665 = dot(float3(_778, _790, _802), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _751.w;
                }
                if (draw.flags.z == 3.0)
                {
                    _664 = true;
                }
                else
                {
                    _664 = draw.flags.z == 4.0;
                }
                if (_664)
                {
                    _664 = true;
                }
                else
                {
                    _664 = draw.flags.z == 6.0;
                }
                if (_664)
                {
                    _665 = 1.0 - _665;
                }
                _581 = _665;
            }
            else
            {
                _581 = 1.0;
            }
            float4 _596 = _580;
            float3 _611 = (_596.xyz * _1183.xyz) + ((float3(_596.w) - _596.xyz) * _1184);
            float4 _1214 = _596;
            _1214.x = _611.x;
            _1214.y = _611.y;
            _1214.z = _611.z;
            float4 _620 = _1214 * _1183.w;
            _580 = _620;
            float4 _582 = (_620 * _581) * float4(draw.tint.xyz * draw.tint.w, draw.tint.w);
            bool _583;
            if (draw.sources.w != 0.0)
            {
                _583 = _582.w > 0.0;
            }
            else
            {
                _583 = false;
            }
            if (_583)
            {
                float3 _651 = fast::clamp(_582.xyz / float3(_582.w), float3(0.0), float3(1.0));
                float _816 = _651.x;
                float _823;
                if (_816 <= 0.003130800090730190277099609375)
                {
                    _823 = 12.9200000762939453125 * _816;
                }
                else
                {
                    _823 = (1.05499994754791259765625 * powr(_816, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _818 = _651.y;
                float _835;
                if (_818 <= 0.003130800090730190277099609375)
                {
                    _835 = 12.9200000762939453125 * _818;
                }
                else
                {
                    _835 = (1.05499994754791259765625 * powr(_818, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _820 = _651.z;
                float _847;
                if (_820 <= 0.003130800090730190277099609375)
                {
                    _847 = 12.9200000762939453125 * _820;
                }
                else
                {
                    _847 = (1.05499994754791259765625 * powr(_820, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float4 _653 = _582;
                float3 _655 = float3(_823, _835, _847) * _653.w;
                float4 _1220 = _653;
                _1220.x = _655.x;
                _1220.y = _655.y;
                _1220.z = _655.z;
                _582 = _1220;
            }
            out.entryPointParam_displacementFragment = _582;
            break;
        }
        float2 offset = ((_517.xy * 2.0) / float2(_517.w)) - float2(1.0);
        float2 at = (in.input_texcoord + (displacement.red * offset.x)) + (displacement.green * offset.y);
        float2 _865;
        if (draw.sources.y != 0.0)
        {
            _865 = float2(at.x, 1.0 - at.y);
        }
        else
        {
            _865 = at;
        }
        float4 _880 = maskImage.sample(maskImageSmplr, _865);
        if (!_561)
        {
            float4 _885 = _880;
            float3 _889 = _885.xyz * _885.w;
            float4 _1226 = _885;
            _1226.x = _889.x;
            _1226.y = _889.y;
            _1226.z = _889.z;
            _880 = _1226;
        }
        float2 _1188 = in.input_maskcoord;
        float4 _1189 = in.input_lightColor;
        float3 _1190 = in.input_darkColor;
        float4 _898 = mix(_562, _880, float4(_517.w));
        float _899;
        if (draw.flags.z != 0.0)
        {
            float2 _1048;
            if (draw.sources.y != 0.0)
            {
                _1048 = float2(_1188.x, 1.0 - _1188.y);
            }
            else
            {
                _1048 = _1188;
            }
            float4 _1069 = maskImage.sample(maskImageSmplr, _1048);
            if (!(draw.flags.w != 0.0))
            {
                float4 _1074 = _1069;
                float3 _1078 = _1074.xyz * _1074.w;
                float4 _1232 = _1074;
                _1232.x = _1078.x;
                _1232.y = _1078.y;
                _1232.z = _1078.z;
                _1069 = _1232;
            }
            bool _982;
            if (draw.flags.z == 2.0)
            {
                _982 = true;
            }
            else
            {
                _982 = draw.flags.z == 4.0;
            }
            float _983;
            if (_982)
            {
                _983 = dot(_1069.xyz, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
            }
            else
            {
                _983 = _1069.w;
            }
            if (draw.flags.z == 5.0)
            {
                _982 = true;
            }
            else
            {
                _982 = draw.flags.z == 6.0;
            }
            if (_982)
            {
                float3 _984;
                if (_1069.w > 0.0)
                {
                    _984 = fast::clamp(_1069.xyz / float3(_1069.w), float3(0.0), float3(1.0));
                }
                else
                {
                    _984 = float3(0.0);
                }
                float _1096;
                if (_984.x <= 0.003130800090730190277099609375)
                {
                    _1096 = 12.9200000762939453125 * _984.x;
                }
                else
                {
                    _1096 = (1.05499994754791259765625 * powr(_984.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _1108;
                if (_984.y <= 0.003130800090730190277099609375)
                {
                    _1108 = 12.9200000762939453125 * _984.y;
                }
                else
                {
                    _1108 = (1.05499994754791259765625 * powr(_984.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _1120;
                if (_984.z <= 0.003130800090730190277099609375)
                {
                    _1120 = 12.9200000762939453125 * _984.z;
                }
                else
                {
                    _1120 = (1.05499994754791259765625 * powr(_984.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                _983 = dot(float3(_1096, _1108, _1120), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _1069.w;
            }
            if (draw.flags.z == 3.0)
            {
                _982 = true;
            }
            else
            {
                _982 = draw.flags.z == 4.0;
            }
            if (_982)
            {
                _982 = true;
            }
            else
            {
                _982 = draw.flags.z == 6.0;
            }
            if (_982)
            {
                _983 = 1.0 - _983;
            }
            _899 = _983;
        }
        else
        {
            _899 = 1.0;
        }
        float4 _914 = _898;
        float3 _929 = (_914.xyz * _1189.xyz) + ((float3(_914.w) - _914.xyz) * _1190);
        float4 _1238 = _914;
        _1238.x = _929.x;
        _1238.y = _929.y;
        _1238.z = _929.z;
        float4 _938 = _1238 * _1189.w;
        _898 = _938;
        float4 _900 = (_938 * _899) * float4(draw.tint.xyz * draw.tint.w, draw.tint.w);
        bool _901;
        if (draw.sources.w != 0.0)
        {
            _901 = _900.w > 0.0;
        }
        else
        {
            _901 = false;
        }
        if (_901)
        {
            float3 _969 = fast::clamp(_900.xyz / float3(_900.w), float3(0.0), float3(1.0));
            float _1134 = _969.x;
            float _1141;
            if (_1134 <= 0.003130800090730190277099609375)
            {
                _1141 = 12.9200000762939453125 * _1134;
            }
            else
            {
                _1141 = (1.05499994754791259765625 * powr(_1134, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _1136 = _969.y;
            float _1153;
            if (_1136 <= 0.003130800090730190277099609375)
            {
                _1153 = 12.9200000762939453125 * _1136;
            }
            else
            {
                _1153 = (1.05499994754791259765625 * powr(_1136, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _1138 = _969.z;
            float _1165;
            if (_1138 <= 0.003130800090730190277099609375)
            {
                _1165 = 12.9200000762939453125 * _1138;
            }
            else
            {
                _1165 = (1.05499994754791259765625 * powr(_1138, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float4 _971 = _900;
            float3 _973 = float3(_1141, _1153, _1165) * _971.w;
            float4 _1244 = _971;
            _1244.x = _973.x;
            _1244.y = _973.y;
            _1244.z = _973.z;
            _900 = _1244;
        }
        out.entryPointParam_displacementFragment = _900;
        break;
    } while(false);
    return out;
}

