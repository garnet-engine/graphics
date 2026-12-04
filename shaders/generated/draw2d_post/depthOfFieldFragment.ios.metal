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

struct DepthOfFieldParams_std140
{
    float focusDistance;
    float focusRange;
    float near;
    float far;
    float nearRadius;
    float farRadius;
    float orthographic;
};

struct depthOfFieldFragment_out
{
    float4 entryPointParam_depthOfFieldFragment [[color(0)]];
};

struct depthOfFieldFragment_in
{
    float2 input_texcoord [[user(locn0)]];
    float2 input_maskcoord [[user(locn1)]];
    float4 input_lightColor [[user(locn3)]];
    float3 input_darkColor [[user(locn4)]];
};

fragment depthOfFieldFragment_out depthOfFieldFragment(depthOfFieldFragment_in in [[stage_in]], constant Draw2D_std140& draw [[buffer(2)]], constant DepthOfFieldParams_std140& depthOfFieldParams [[buffer(4)]], texture2d<float> image [[texture(0)]], texture2d<float> maskImage [[texture(1)]], sampler imageSmplr [[sampler(0)]], sampler maskImageSmplr [[sampler(1)]])
{
    depthOfFieldFragment_out out = {};
    float2 _819;
    if (draw.sources.x != 0.0)
    {
        _819 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
    }
    else
    {
        _819 = in.input_texcoord;
    }
    float4 _843 = image.sample(imageSmplr, _819);
    if (!(draw.flags.y != 0.0))
    {
        float4 _848 = _843;
        float3 _852 = _848.xyz * _848.w;
        float4 _1518 = _848;
        _1518.x = _852.x;
        _1518.y = _852.y;
        _1518.z = _852.z;
        _843 = _1518;
    }
    float4 _862;
    do
    {
        bool _891 = depthOfFieldParams.orthographic > 0.5;
        float2 _893 = float2(uint2(uint2(image.get_width(), image.get_height())));
        int2 _895 = int2(uint2(uint2(maskImage.get_width(), maskImage.get_height())));
        float2 _1080;
        if (draw.sources.y != 0.0)
        {
            _1080 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
        }
        else
        {
            _1080 = in.input_texcoord;
        }
        float _1079 = dot(maskImage.read(uint2(int3(clamp(int2(floor(_1080 * float2(_895))), int2(0), _895 - int2(1)), 0).xy), 0).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
        float _1045;
        if (_891)
        {
            _1045 = depthOfFieldParams.near + (_1079 * (depthOfFieldParams.far - depthOfFieldParams.near));
        }
        else
        {
            _1045 = (depthOfFieldParams.near * depthOfFieldParams.far) / precise::max(depthOfFieldParams.far - (_1079 * (depthOfFieldParams.far - depthOfFieldParams.near)), 9.9999999747524270787835121154785e-07);
        }
        float _1098 = _1045 - depthOfFieldParams.focusDistance;
        float _1101 = fast::clamp(abs(_1098) / depthOfFieldParams.focusRange, 0.0, 1.0);
        float _1105 = (_1101 * _1101) * (3.0 - (2.0 * _1101));
        float _1095;
        if (_1098 < 0.0)
        {
            _1095 = (-_1105) * depthOfFieldParams.nearRadius;
        }
        else
        {
            _1095 = _1105 * depthOfFieldParams.farRadius;
        }
        float _898 = abs(_1095);
        float _899 = precise::max(_898, depthOfFieldParams.nearRadius);
        if (_899 < 0.25)
        {
            _862 = _843;
            break;
        }
        float _904 = precise::max(0.00999999977648258209228515625 * _1045, 0.001000000047497451305389404296875);
        int _863 = 0;
        float4 _864 = float4(0.0);
        float _866 = 0.0;
        float _867 = 0.0;
        float4 _865 = _843;
        float _868 = 1.0;
        float4 _869;
        float _870;
        float _871;
        float4 _872;
        float _873;
        float _1114;
        float2 _1149;
        float _1164;
        float2 _1183;
        for (;;)
        {
            if (!(_863 < 32))
            {
                break;
            }
            float _914 = float(_863);
            float _918 = sqrt((_914 + 0.5) * 0.03125) * _899;
            float _919 = _914 * 2.3999631404876708984375;
            float2 _927 = fast::clamp(in.input_texcoord + (float2(cos(_919), sin(_919)) * (float2(_918) / _893)), float2(0.0), float2(1.0));
            if (draw.sources.y != 0.0)
            {
                _1149 = float2(_927.x, 1.0 - _927.y);
            }
            else
            {
                _1149 = _927;
            }
            float _1148 = dot(maskImage.read(uint2(int3(clamp(int2(floor(_1149 * float2(_895))), int2(0), _895 - int2(1)), 0).xy), 0).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
            if (_891)
            {
                _1114 = depthOfFieldParams.near + (_1148 * (depthOfFieldParams.far - depthOfFieldParams.near));
            }
            else
            {
                _1114 = (depthOfFieldParams.near * depthOfFieldParams.far) / precise::max(depthOfFieldParams.far - (_1148 * (depthOfFieldParams.far - depthOfFieldParams.near)), 9.9999999747524270787835121154785e-07);
            }
            float _1167 = _1114 - depthOfFieldParams.focusDistance;
            float _1170 = fast::clamp(abs(_1167) / depthOfFieldParams.focusRange, 0.0, 1.0);
            float _1174 = (_1170 * _1170) * (3.0 - (2.0 * _1170));
            if (_1167 < 0.0)
            {
                _1164 = (-_1174) * depthOfFieldParams.nearRadius;
            }
            else
            {
                _1164 = _1174 * depthOfFieldParams.farRadius;
            }
            float _930 = abs(_1164);
            if (draw.sources.x != 0.0)
            {
                _1183 = float2(_927.x, 1.0 - _927.y);
            }
            else
            {
                _1183 = _927;
            }
            float4 _1207 = image.sample(imageSmplr, _1183, level(0.0));
            if (!(draw.flags.y != 0.0))
            {
                float4 _1212 = _1207;
                float3 _1216 = _1212.xyz * _1212.w;
                float4 _1524 = _1212;
                _1524.x = _1216.x;
                _1524.y = _1216.y;
                _1524.z = _1216.z;
                _1207 = _1524;
            }
            if (_1114 < (_1045 - _904))
            {
                if (_1164 < 0.0)
                {
                    float _966 = smoothstep(_918 - 0.5, _918 + 0.5, _930);
                    if (_966 > 0.0)
                    {
                        _869 = _864 + (_1207 * _966);
                        _870 = _866 + _966;
                        _871 = _867 + ((_966 * ((_899 * _899) / precise::max(_930 * _930, 1.0))) * 0.03125);
                    }
                    else
                    {
                        _869 = _864;
                        _870 = _866;
                        _871 = _867;
                    }
                    _872 = _865;
                    _873 = _868;
                }
                else
                {
                    float _954 = smoothstep(_918 - 0.5, _918 + 0.5, _930);
                    _869 = _864;
                    _870 = _866;
                    _871 = _867;
                    _872 = _865 + (_1207 * _954);
                    _873 = _868 + _954;
                }
                _865 = _872;
                _868 = _873;
            }
            else
            {
                float _940 = smoothstep(_918 - 0.5, _918 + 0.5, precise::min(_930, _898));
                _869 = _864;
                _870 = _866;
                _871 = _867;
                _865 += (_1207 * _940);
                _868 += _940;
            }
            _863++;
            _864 = _869;
            _866 = _870;
            _867 = _871;
            continue;
        }
        float4 _1005 = _865 / float4(_868);
        if (_866 > 0.0)
        {
            _862 = mix(_1005, _864 / float4(_866), float4(fast::clamp(_867, 0.0, 1.0)));
            break;
        }
        _862 = _1005;
        break;
    } while(false);
    float2 _1509 = in.input_maskcoord;
    float4 _1510 = in.input_lightColor;
    float3 _1511 = in.input_darkColor;
    float4 _1225 = _862;
    float _1226;
    if (draw.flags.z != 0.0)
    {
        float2 _1375;
        if (draw.sources.y != 0.0)
        {
            _1375 = float2(_1509.x, 1.0 - _1509.y);
        }
        else
        {
            _1375 = _1509;
        }
        float4 _1396 = maskImage.sample(maskImageSmplr, _1375);
        if (!(draw.flags.w != 0.0))
        {
            float4 _1401 = _1396;
            float3 _1405 = _1401.xyz * _1401.w;
            float4 _1530 = _1401;
            _1530.x = _1405.x;
            _1530.y = _1405.y;
            _1530.z = _1405.z;
            _1396 = _1530;
        }
        bool _1309;
        if (draw.flags.z == 2.0)
        {
            _1309 = true;
        }
        else
        {
            _1309 = draw.flags.z == 4.0;
        }
        float _1310;
        if (_1309)
        {
            _1310 = dot(_1396.xyz, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
        }
        else
        {
            _1310 = _1396.w;
        }
        if (draw.flags.z == 5.0)
        {
            _1309 = true;
        }
        else
        {
            _1309 = draw.flags.z == 6.0;
        }
        if (_1309)
        {
            float3 _1311;
            if (_1396.w > 0.0)
            {
                _1311 = fast::clamp(_1396.xyz / float3(_1396.w), float3(0.0), float3(1.0));
            }
            else
            {
                _1311 = float3(0.0);
            }
            float _1423;
            if (_1311.x <= 0.003130800090730190277099609375)
            {
                _1423 = 12.9200000762939453125 * _1311.x;
            }
            else
            {
                _1423 = (1.05499994754791259765625 * powr(_1311.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _1435;
            if (_1311.y <= 0.003130800090730190277099609375)
            {
                _1435 = 12.9200000762939453125 * _1311.y;
            }
            else
            {
                _1435 = (1.05499994754791259765625 * powr(_1311.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _1447;
            if (_1311.z <= 0.003130800090730190277099609375)
            {
                _1447 = 12.9200000762939453125 * _1311.z;
            }
            else
            {
                _1447 = (1.05499994754791259765625 * powr(_1311.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            _1310 = dot(float3(_1423, _1435, _1447), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _1396.w;
        }
        if (draw.flags.z == 3.0)
        {
            _1309 = true;
        }
        else
        {
            _1309 = draw.flags.z == 4.0;
        }
        if (_1309)
        {
            _1309 = true;
        }
        else
        {
            _1309 = draw.flags.z == 6.0;
        }
        if (_1309)
        {
            _1310 = 1.0 - _1310;
        }
        _1226 = _1310;
    }
    else
    {
        _1226 = 1.0;
    }
    float4 _1241 = _1225;
    float3 _1256 = (_1241.xyz * _1510.xyz) + ((float3(_1241.w) - _1241.xyz) * _1511);
    float4 _1536 = _1241;
    _1536.x = _1256.x;
    _1536.y = _1256.y;
    _1536.z = _1256.z;
    float4 _1265 = _1536 * _1510.w;
    _1225 = _1265;
    float4 _1227 = (_1265 * _1226) * float4(draw.tint.xyz * draw.tint.w, draw.tint.w);
    bool _1228;
    if (draw.sources.w != 0.0)
    {
        _1228 = _1227.w > 0.0;
    }
    else
    {
        _1228 = false;
    }
    if (_1228)
    {
        float3 _1296 = fast::clamp(_1227.xyz / float3(_1227.w), float3(0.0), float3(1.0));
        float _1461 = _1296.x;
        float _1468;
        if (_1461 <= 0.003130800090730190277099609375)
        {
            _1468 = 12.9200000762939453125 * _1461;
        }
        else
        {
            _1468 = (1.05499994754791259765625 * powr(_1461, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _1463 = _1296.y;
        float _1480;
        if (_1463 <= 0.003130800090730190277099609375)
        {
            _1480 = 12.9200000762939453125 * _1463;
        }
        else
        {
            _1480 = (1.05499994754791259765625 * powr(_1463, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _1465 = _1296.z;
        float _1492;
        if (_1465 <= 0.003130800090730190277099609375)
        {
            _1492 = 12.9200000762939453125 * _1465;
        }
        else
        {
            _1492 = (1.05499994754791259765625 * powr(_1465, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float4 _1298 = _1227;
        float3 _1300 = float3(_1468, _1480, _1492) * _1298.w;
        float4 _1542 = _1298;
        _1542.x = _1300.x;
        _1542.y = _1300.y;
        _1542.z = _1300.z;
        _1227 = _1542;
    }
    out.entryPointParam_depthOfFieldFragment = _1227;
    return out;
}

