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
    float2 _822;
    if (draw.sources.x != 0.0)
    {
        _822 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
    }
    else
    {
        _822 = in.input_texcoord;
    }
    float4 _846 = image.sample(imageSmplr, _822);
    if (!(draw.flags.y != 0.0))
    {
        float4 _851 = _846;
        float3 _855 = _851.xyz * _851.w;
        float4 _1521 = _851;
        _1521.x = _855.x;
        _1521.y = _855.y;
        _1521.z = _855.z;
        _846 = _1521;
    }
    float4 _865;
    do
    {
        bool _894 = depthOfFieldParams.orthographic > 0.5;
        float2 _896 = float2(uint2(uint2(image.get_width(), image.get_height())));
        int2 _898 = int2(uint2(uint2(maskImage.get_width(), maskImage.get_height())));
        float2 _1083;
        if (draw.sources.y != 0.0)
        {
            _1083 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
        }
        else
        {
            _1083 = in.input_texcoord;
        }
        float _1082 = dot(maskImage.read(uint2(int3(clamp(int2(floor(_1083 * float2(_898))), int2(0), _898 - int2(1)), 0).xy), 0).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
        float _1048;
        if (_894)
        {
            _1048 = depthOfFieldParams.near + (_1082 * (depthOfFieldParams.far - depthOfFieldParams.near));
        }
        else
        {
            _1048 = (depthOfFieldParams.near * depthOfFieldParams.far) / precise::max(depthOfFieldParams.far - (_1082 * (depthOfFieldParams.far - depthOfFieldParams.near)), 9.9999999747524270787835121154785e-07);
        }
        float _1101 = _1048 - depthOfFieldParams.focusDistance;
        float _1104 = fast::clamp(abs(_1101) / depthOfFieldParams.focusRange, 0.0, 1.0);
        float _1108 = (_1104 * _1104) * (3.0 - (2.0 * _1104));
        float _1098;
        if (_1101 < 0.0)
        {
            _1098 = (-_1108) * depthOfFieldParams.nearRadius;
        }
        else
        {
            _1098 = _1108 * depthOfFieldParams.farRadius;
        }
        float _901 = abs(_1098);
        float _902 = precise::max(_901, depthOfFieldParams.nearRadius);
        if (_902 < 0.25)
        {
            _865 = _846;
            break;
        }
        float _907 = precise::max(0.00999999977648258209228515625 * _1048, 0.001000000047497451305389404296875);
        int _866 = 0;
        float4 _867 = float4(0.0);
        float _869 = 0.0;
        float _870 = 0.0;
        float4 _868 = _846;
        float _871 = 1.0;
        float4 _872;
        float _873;
        float _874;
        float4 _875;
        float _876;
        float _1117;
        float2 _1152;
        float _1167;
        float2 _1186;
        for (;;)
        {
            if (!(_866 < 32))
            {
                break;
            }
            float _917 = float(_866);
            float _921 = sqrt((_917 + 0.5) * 0.03125) * _902;
            float _922 = _917 * 2.3999631404876708984375;
            float2 _930 = fast::clamp(in.input_texcoord + (float2(cos(_922), sin(_922)) * (float2(_921) / _896)), float2(0.0), float2(1.0));
            if (draw.sources.y != 0.0)
            {
                _1152 = float2(_930.x, 1.0 - _930.y);
            }
            else
            {
                _1152 = _930;
            }
            float _1151 = dot(maskImage.read(uint2(int3(clamp(int2(floor(_1152 * float2(_898))), int2(0), _898 - int2(1)), 0).xy), 0).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
            if (_894)
            {
                _1117 = depthOfFieldParams.near + (_1151 * (depthOfFieldParams.far - depthOfFieldParams.near));
            }
            else
            {
                _1117 = (depthOfFieldParams.near * depthOfFieldParams.far) / precise::max(depthOfFieldParams.far - (_1151 * (depthOfFieldParams.far - depthOfFieldParams.near)), 9.9999999747524270787835121154785e-07);
            }
            float _1170 = _1117 - depthOfFieldParams.focusDistance;
            float _1173 = fast::clamp(abs(_1170) / depthOfFieldParams.focusRange, 0.0, 1.0);
            float _1177 = (_1173 * _1173) * (3.0 - (2.0 * _1173));
            if (_1170 < 0.0)
            {
                _1167 = (-_1177) * depthOfFieldParams.nearRadius;
            }
            else
            {
                _1167 = _1177 * depthOfFieldParams.farRadius;
            }
            float _933 = abs(_1167);
            if (draw.sources.x != 0.0)
            {
                _1186 = float2(_930.x, 1.0 - _930.y);
            }
            else
            {
                _1186 = _930;
            }
            float4 _1210 = image.sample(imageSmplr, _1186, level(0.0));
            if (!(draw.flags.y != 0.0))
            {
                float4 _1215 = _1210;
                float3 _1219 = _1215.xyz * _1215.w;
                float4 _1527 = _1215;
                _1527.x = _1219.x;
                _1527.y = _1219.y;
                _1527.z = _1219.z;
                _1210 = _1527;
            }
            if (_1117 < (_1048 - _907))
            {
                if (_1167 < 0.0)
                {
                    float _969 = smoothstep(_921 - 0.5, _921 + 0.5, _933);
                    if (_969 > 0.0)
                    {
                        _872 = _867 + (_1210 * _969);
                        _873 = _869 + _969;
                        _874 = _870 + ((_969 * ((_902 * _902) / precise::max(_933 * _933, 1.0))) * 0.03125);
                    }
                    else
                    {
                        _872 = _867;
                        _873 = _869;
                        _874 = _870;
                    }
                    _875 = _868;
                    _876 = _871;
                }
                else
                {
                    float _957 = smoothstep(_921 - 0.5, _921 + 0.5, _933);
                    _872 = _867;
                    _873 = _869;
                    _874 = _870;
                    _875 = _868 + (_1210 * _957);
                    _876 = _871 + _957;
                }
                _868 = _875;
                _871 = _876;
            }
            else
            {
                float _943 = smoothstep(_921 - 0.5, _921 + 0.5, precise::min(_933, _901));
                _872 = _867;
                _873 = _869;
                _874 = _870;
                _868 += (_1210 * _943);
                _871 += _943;
            }
            _866++;
            _867 = _872;
            _869 = _873;
            _870 = _874;
            continue;
        }
        float4 _1008 = _868 / float4(_871);
        if (_869 > 0.0)
        {
            _865 = mix(_1008, _867 / float4(_869), float4(fast::clamp(_870, 0.0, 1.0)));
            break;
        }
        _865 = _1008;
        break;
    } while(false);
    float2 _1512 = in.input_maskcoord;
    float4 _1513 = in.input_lightColor;
    float3 _1514 = in.input_darkColor;
    float4 _1228 = _865;
    float _1229;
    if (draw.flags.z != 0.0)
    {
        float2 _1378;
        if (draw.sources.y != 0.0)
        {
            _1378 = float2(_1512.x, 1.0 - _1512.y);
        }
        else
        {
            _1378 = _1512;
        }
        float4 _1399 = maskImage.sample(maskImageSmplr, _1378);
        if (!(draw.flags.w != 0.0))
        {
            float4 _1404 = _1399;
            float3 _1408 = _1404.xyz * _1404.w;
            float4 _1533 = _1404;
            _1533.x = _1408.x;
            _1533.y = _1408.y;
            _1533.z = _1408.z;
            _1399 = _1533;
        }
        bool _1312;
        if (draw.flags.z == 2.0)
        {
            _1312 = true;
        }
        else
        {
            _1312 = draw.flags.z == 4.0;
        }
        float _1313;
        if (_1312)
        {
            _1313 = dot(_1399.xyz, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
        }
        else
        {
            _1313 = _1399.w;
        }
        if (draw.flags.z == 5.0)
        {
            _1312 = true;
        }
        else
        {
            _1312 = draw.flags.z == 6.0;
        }
        if (_1312)
        {
            float3 _1314;
            if (_1399.w > 0.0)
            {
                _1314 = fast::clamp(_1399.xyz / float3(_1399.w), float3(0.0), float3(1.0));
            }
            else
            {
                _1314 = float3(0.0);
            }
            float _1426;
            if (_1314.x <= 0.003130800090730190277099609375)
            {
                _1426 = 12.9200000762939453125 * _1314.x;
            }
            else
            {
                _1426 = (1.05499994754791259765625 * powr(_1314.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _1438;
            if (_1314.y <= 0.003130800090730190277099609375)
            {
                _1438 = 12.9200000762939453125 * _1314.y;
            }
            else
            {
                _1438 = (1.05499994754791259765625 * powr(_1314.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _1450;
            if (_1314.z <= 0.003130800090730190277099609375)
            {
                _1450 = 12.9200000762939453125 * _1314.z;
            }
            else
            {
                _1450 = (1.05499994754791259765625 * powr(_1314.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            _1313 = dot(float3(_1426, _1438, _1450), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _1399.w;
        }
        if (draw.flags.z == 3.0)
        {
            _1312 = true;
        }
        else
        {
            _1312 = draw.flags.z == 4.0;
        }
        if (_1312)
        {
            _1312 = true;
        }
        else
        {
            _1312 = draw.flags.z == 6.0;
        }
        if (_1312)
        {
            _1313 = 1.0 - _1313;
        }
        _1229 = _1313;
    }
    else
    {
        _1229 = 1.0;
    }
    float4 _1244 = _1228;
    float3 _1259 = (_1244.xyz * _1513.xyz) + ((float3(_1244.w) - _1244.xyz) * _1514);
    float4 _1539 = _1244;
    _1539.x = _1259.x;
    _1539.y = _1259.y;
    _1539.z = _1259.z;
    float4 _1268 = _1539 * _1513.w;
    _1228 = _1268;
    float4 _1230 = (_1268 * _1229) * float4(draw.tint.xyz * draw.tint.w, draw.tint.w);
    bool _1231;
    if (draw.sources.w != 0.0)
    {
        _1231 = _1230.w > 0.0;
    }
    else
    {
        _1231 = false;
    }
    if (_1231)
    {
        float3 _1299 = fast::clamp(_1230.xyz / float3(_1230.w), float3(0.0), float3(1.0));
        float _1464 = _1299.x;
        float _1471;
        if (_1464 <= 0.003130800090730190277099609375)
        {
            _1471 = 12.9200000762939453125 * _1464;
        }
        else
        {
            _1471 = (1.05499994754791259765625 * powr(_1464, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _1466 = _1299.y;
        float _1483;
        if (_1466 <= 0.003130800090730190277099609375)
        {
            _1483 = 12.9200000762939453125 * _1466;
        }
        else
        {
            _1483 = (1.05499994754791259765625 * powr(_1466, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _1468 = _1299.z;
        float _1495;
        if (_1468 <= 0.003130800090730190277099609375)
        {
            _1495 = 12.9200000762939453125 * _1468;
        }
        else
        {
            _1495 = (1.05499994754791259765625 * powr(_1468, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float4 _1301 = _1230;
        float3 _1303 = float3(_1471, _1483, _1495) * _1301.w;
        float4 _1545 = _1301;
        _1545.x = _1303.x;
        _1545.y = _1303.y;
        _1545.z = _1303.z;
        _1230 = _1545;
    }
    out.entryPointParam_depthOfFieldFragment = _1230;
    return out;
}

