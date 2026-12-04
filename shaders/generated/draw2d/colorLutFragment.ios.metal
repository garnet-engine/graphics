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

struct ColorLutParams_std140
{
    float size;
    float intensity;
    float srgbInput;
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

fragment colorLutFragment_out colorLutFragment(colorLutFragment_in in [[stage_in]], constant Draw2D_std140& draw [[buffer(2)]], constant ColorLutParams_std140& colorLut [[buffer(4)]], texture2d<float> image [[texture(0)]], texture2d<float> maskImage [[texture(1)]], sampler imageSmplr [[sampler(0)]], sampler maskImageSmplr [[sampler(1)]])
{
    colorLutFragment_out out = {};
    do
    {
        float2 _549;
        if (draw.sources.x != 0.0)
        {
            _549 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
        }
        else
        {
            _549 = in.input_texcoord;
        }
        float4 _573 = image.sample(imageSmplr, _549);
        if (!(draw.flags.y != 0.0))
        {
            float4 _578 = _573;
            float3 _582 = _578.xyz * _578.w;
            float4 _1295 = _578;
            _1295.x = _582.x;
            _1295.y = _582.y;
            _1295.z = _582.z;
            _573 = _1295;
        }
        bool _14;
        if (colorLut.intensity <= 0.0)
        {
            _14 = true;
        }
        else
        {
            _14 = _573.w <= 0.0;
        }
        if (_14)
        {
            float2 _1282 = in.input_maskcoord;
            float4 _1283 = in.input_lightColor;
            float3 _1284 = in.input_darkColor;
            float4 _591 = _573;
            float _592;
            if (draw.flags.z != 0.0)
            {
                float2 _741;
                if (draw.sources.y != 0.0)
                {
                    _741 = float2(_1282.x, 1.0 - _1282.y);
                }
                else
                {
                    _741 = _1282;
                }
                float4 _762 = maskImage.sample(maskImageSmplr, _741);
                if (!(draw.flags.w != 0.0))
                {
                    float4 _767 = _762;
                    float3 _771 = _767.xyz * _767.w;
                    float4 _1301 = _767;
                    _1301.x = _771.x;
                    _1301.y = _771.y;
                    _1301.z = _771.z;
                    _762 = _1301;
                }
                bool _675;
                if (draw.flags.z == 2.0)
                {
                    _675 = true;
                }
                else
                {
                    _675 = draw.flags.z == 4.0;
                }
                float _676;
                if (_675)
                {
                    _676 = dot(_762.xyz, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
                }
                else
                {
                    _676 = _762.w;
                }
                if (draw.flags.z == 5.0)
                {
                    _675 = true;
                }
                else
                {
                    _675 = draw.flags.z == 6.0;
                }
                if (_675)
                {
                    float3 _677;
                    if (_762.w > 0.0)
                    {
                        _677 = fast::clamp(_762.xyz / float3(_762.w), float3(0.0), float3(1.0));
                    }
                    else
                    {
                        _677 = float3(0.0);
                    }
                    float _789;
                    if (_677.x <= 0.003130800090730190277099609375)
                    {
                        _789 = 12.9200000762939453125 * _677.x;
                    }
                    else
                    {
                        _789 = (1.05499994754791259765625 * powr(_677.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                    }
                    float _801;
                    if (_677.y <= 0.003130800090730190277099609375)
                    {
                        _801 = 12.9200000762939453125 * _677.y;
                    }
                    else
                    {
                        _801 = (1.05499994754791259765625 * powr(_677.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                    }
                    float _813;
                    if (_677.z <= 0.003130800090730190277099609375)
                    {
                        _813 = 12.9200000762939453125 * _677.z;
                    }
                    else
                    {
                        _813 = (1.05499994754791259765625 * powr(_677.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                    }
                    _676 = dot(float3(_789, _801, _813), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _762.w;
                }
                if (draw.flags.z == 3.0)
                {
                    _675 = true;
                }
                else
                {
                    _675 = draw.flags.z == 4.0;
                }
                if (_675)
                {
                    _675 = true;
                }
                else
                {
                    _675 = draw.flags.z == 6.0;
                }
                if (_675)
                {
                    _676 = 1.0 - _676;
                }
                _592 = _676;
            }
            else
            {
                _592 = 1.0;
            }
            float4 _607 = _591;
            float3 _622 = (_607.xyz * _1283.xyz) + ((float3(_607.w) - _607.xyz) * _1284);
            float4 _1307 = _607;
            _1307.x = _622.x;
            _1307.y = _622.y;
            _1307.z = _622.z;
            float4 _631 = _1307 * _1283.w;
            _591 = _631;
            float4 _593 = (_631 * _592) * float4(draw.tint.xyz * draw.tint.w, draw.tint.w);
            bool _594;
            if (draw.sources.w != 0.0)
            {
                _594 = _593.w > 0.0;
            }
            else
            {
                _594 = false;
            }
            if (_594)
            {
                float3 _662 = fast::clamp(_593.xyz / float3(_593.w), float3(0.0), float3(1.0));
                float _827 = _662.x;
                float _834;
                if (_827 <= 0.003130800090730190277099609375)
                {
                    _834 = 12.9200000762939453125 * _827;
                }
                else
                {
                    _834 = (1.05499994754791259765625 * powr(_827, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _829 = _662.y;
                float _846;
                if (_829 <= 0.003130800090730190277099609375)
                {
                    _846 = 12.9200000762939453125 * _829;
                }
                else
                {
                    _846 = (1.05499994754791259765625 * powr(_829, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _831 = _662.z;
                float _858;
                if (_831 <= 0.003130800090730190277099609375)
                {
                    _858 = 12.9200000762939453125 * _831;
                }
                else
                {
                    _858 = (1.05499994754791259765625 * powr(_831, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float4 _664 = _593;
                float3 _666 = float3(_834, _846, _858) * _664.w;
                float4 _1313 = _664;
                _1313.x = _666.x;
                _1313.y = _666.y;
                _1313.z = _666.z;
                _593 = _1313;
            }
            out.entryPointParam_colorLutFragment = _593;
            break;
        }
        float3 _463 = fast::clamp(_573.xyz / float3(_573.w), float3(0.0), float3(1.0));
        float3 _870;
        if (colorLut.srgbInput > 0.5)
        {
            float _913 = _463.x;
            float _920;
            if (_913 <= 0.003130800090730190277099609375)
            {
                _920 = 12.9200000762939453125 * _913;
            }
            else
            {
                _920 = (1.05499994754791259765625 * powr(_913, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _915 = _463.y;
            float _932;
            if (_915 <= 0.003130800090730190277099609375)
            {
                _932 = 12.9200000762939453125 * _915;
            }
            else
            {
                _932 = (1.05499994754791259765625 * powr(_915, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _917 = _463.z;
            float _944;
            if (_917 <= 0.003130800090730190277099609375)
            {
                _944 = 12.9200000762939453125 * _917;
            }
            else
            {
                _944 = (1.05499994754791259765625 * powr(_917, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            _870 = float3(_920, _932, _944);
        }
        else
        {
            _870 = _463;
        }
        float _878 = colorLut.size - 1.0;
        float _881 = _870.z * _878;
        float _882 = floor(_881);
        float _891 = (0.5 + (_870.x * _878)) / (colorLut.size * colorLut.size);
        float _896 = (0.5 + (_870.y * _878)) / colorLut.size;
        float _898 = (_882 / colorLut.size) + _891;
        float2 _962;
        if (draw.sources.y != 0.0)
        {
            _962 = float2(_898, 1.0 - _896);
        }
        else
        {
            _962 = float2(_898, _896);
        }
        float4 _960 = maskImage.sample(maskImageSmplr, _962);
        float _903 = (precise::min(_882 + 1.0, _878) / colorLut.size) + _891;
        float2 _983;
        if (draw.sources.y != 0.0)
        {
            _983 = float2(_903, 1.0 - _896);
        }
        else
        {
            _983 = float2(_903, _896);
        }
        float2 _1288 = in.input_maskcoord;
        float4 _1289 = in.input_lightColor;
        float3 _1290 = in.input_darkColor;
        float4 _998 = float4(mix(_463, mix(_960.xyz, maskImage.sample(maskImageSmplr, _983).xyz, float3(_881 - _882)), float3(colorLut.intensity)) * _573.w, _573.w);
        float _999;
        if (draw.flags.z != 0.0)
        {
            float2 _1148;
            if (draw.sources.y != 0.0)
            {
                _1148 = float2(_1288.x, 1.0 - _1288.y);
            }
            else
            {
                _1148 = _1288;
            }
            float4 _1169 = maskImage.sample(maskImageSmplr, _1148);
            if (!(draw.flags.w != 0.0))
            {
                float4 _1174 = _1169;
                float3 _1178 = _1174.xyz * _1174.w;
                float4 _1319 = _1174;
                _1319.x = _1178.x;
                _1319.y = _1178.y;
                _1319.z = _1178.z;
                _1169 = _1319;
            }
            bool _1082;
            if (draw.flags.z == 2.0)
            {
                _1082 = true;
            }
            else
            {
                _1082 = draw.flags.z == 4.0;
            }
            float _1083;
            if (_1082)
            {
                _1083 = dot(_1169.xyz, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
            }
            else
            {
                _1083 = _1169.w;
            }
            if (draw.flags.z == 5.0)
            {
                _1082 = true;
            }
            else
            {
                _1082 = draw.flags.z == 6.0;
            }
            if (_1082)
            {
                float3 _1084;
                if (_1169.w > 0.0)
                {
                    _1084 = fast::clamp(_1169.xyz / float3(_1169.w), float3(0.0), float3(1.0));
                }
                else
                {
                    _1084 = float3(0.0);
                }
                float _1196;
                if (_1084.x <= 0.003130800090730190277099609375)
                {
                    _1196 = 12.9200000762939453125 * _1084.x;
                }
                else
                {
                    _1196 = (1.05499994754791259765625 * powr(_1084.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _1208;
                if (_1084.y <= 0.003130800090730190277099609375)
                {
                    _1208 = 12.9200000762939453125 * _1084.y;
                }
                else
                {
                    _1208 = (1.05499994754791259765625 * powr(_1084.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _1220;
                if (_1084.z <= 0.003130800090730190277099609375)
                {
                    _1220 = 12.9200000762939453125 * _1084.z;
                }
                else
                {
                    _1220 = (1.05499994754791259765625 * powr(_1084.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                _1083 = dot(float3(_1196, _1208, _1220), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _1169.w;
            }
            if (draw.flags.z == 3.0)
            {
                _1082 = true;
            }
            else
            {
                _1082 = draw.flags.z == 4.0;
            }
            if (_1082)
            {
                _1082 = true;
            }
            else
            {
                _1082 = draw.flags.z == 6.0;
            }
            if (_1082)
            {
                _1083 = 1.0 - _1083;
            }
            _999 = _1083;
        }
        else
        {
            _999 = 1.0;
        }
        float4 _1014 = _998;
        float3 _1029 = (_1014.xyz * _1289.xyz) + ((float3(_1014.w) - _1014.xyz) * _1290);
        float4 _1325 = _1014;
        _1325.x = _1029.x;
        _1325.y = _1029.y;
        _1325.z = _1029.z;
        float4 _1038 = _1325 * _1289.w;
        _998 = _1038;
        float4 _1000 = (_1038 * _999) * float4(draw.tint.xyz * draw.tint.w, draw.tint.w);
        bool _1001;
        if (draw.sources.w != 0.0)
        {
            _1001 = _1000.w > 0.0;
        }
        else
        {
            _1001 = false;
        }
        if (_1001)
        {
            float3 _1069 = fast::clamp(_1000.xyz / float3(_1000.w), float3(0.0), float3(1.0));
            float _1234 = _1069.x;
            float _1241;
            if (_1234 <= 0.003130800090730190277099609375)
            {
                _1241 = 12.9200000762939453125 * _1234;
            }
            else
            {
                _1241 = (1.05499994754791259765625 * powr(_1234, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _1236 = _1069.y;
            float _1253;
            if (_1236 <= 0.003130800090730190277099609375)
            {
                _1253 = 12.9200000762939453125 * _1236;
            }
            else
            {
                _1253 = (1.05499994754791259765625 * powr(_1236, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _1238 = _1069.z;
            float _1265;
            if (_1238 <= 0.003130800090730190277099609375)
            {
                _1265 = 12.9200000762939453125 * _1238;
            }
            else
            {
                _1265 = (1.05499994754791259765625 * powr(_1238, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float4 _1071 = _1000;
            float3 _1073 = float3(_1241, _1253, _1265) * _1071.w;
            float4 _1331 = _1071;
            _1331.x = _1073.x;
            _1331.y = _1073.y;
            _1331.z = _1073.z;
            _1000 = _1331;
        }
        out.entryPointParam_colorLutFragment = _1000;
        break;
    } while(false);
    return out;
}

