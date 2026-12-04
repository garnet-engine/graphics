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

struct TAAParams_std140
{
    float blendFactor;
    float varianceGamma;
    float sharpening;
    float2 motion;
};

struct taaFragment_out
{
    float4 entryPointParam_taaFragment [[color(0)]];
};

struct taaFragment_in
{
    float2 input_texcoord [[user(locn0)]];
    float2 input_maskcoord [[user(locn1)]];
    float4 input_lightColor [[user(locn3)]];
    float3 input_darkColor [[user(locn4)]];
};

fragment taaFragment_out taaFragment(taaFragment_in in [[stage_in]], constant Draw2D_std140& draw [[buffer(2)]], constant TAAParams_std140& taa [[buffer(4)]], texture2d<float> image [[texture(0)]], texture2d<float> maskImage [[texture(1)]], sampler imageSmplr [[sampler(0)]], sampler maskImageSmplr [[sampler(1)]])
{
    taaFragment_out out = {};
    float2 _856;
    if (draw.sources.x != 0.0)
    {
        _856 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
    }
    else
    {
        _856 = in.input_texcoord;
    }
    float4 _880 = image.sample(imageSmplr, _856);
    if (!(draw.flags.y != 0.0))
    {
        float4 _885 = _880;
        float3 _889 = _885.xyz * _885.w;
        float4 _1583 = _885;
        _1583.x = _889.x;
        _1583.y = _889.y;
        _1583.z = _889.z;
        _880 = _1583;
    }
    float _926 = fast::clamp(taa.sharpening, 0.0, 1.0);
    float2 _930 = float2(1.0) / float2(uint2(uint2(image.get_width(), image.get_height())));
    float3 _898;
    if (_880.w > 0.0)
    {
        _898 = _880.xyz / float3(_880.w);
    }
    else
    {
        _898 = float3(0.0);
    }
    float3 _899 = float3(0.0);
    float3 _900 = float3(0.0);
    float3 _901 = float3(0.0);
    float3 _902 = float3(0.0);
    int _905 = -1;
    float3 _903 = float3(0.0);
    float3 _904 = float3(0.0);
    float3 _906;
    bool _907;
    float3 _912;
    bool _913;
    bool _914;
    bool _915;
    float2 _1152;
    for (;;)
    {
        if (!(_905 <= 1))
        {
            break;
        }
        _906 = _899;
        float3 _908 = _900;
        float3 _909 = _901;
        float3 _910 = _902;
        int _911 = -1;
        for (;;)
        {
            if (!(_911 <= 1))
            {
                break;
            }
            float2 _966 = fast::clamp(in.input_texcoord + (float2(float(_911), float(_905)) * _930), float2(0.0), float2(1.0));
            if (draw.sources.x != 0.0)
            {
                _1152 = float2(_966.x, 1.0 - _966.y);
            }
            else
            {
                _1152 = _966;
            }
            float4 _1176 = image.sample(imageSmplr, _1152);
            if (!(draw.flags.y != 0.0))
            {
                float4 _1181 = _1176;
                float3 _1185 = _1181.xyz * _1181.w;
                float4 _1589 = _1181;
                _1589.x = _1185.x;
                _1589.y = _1185.y;
                _1589.z = _1185.z;
                _1176 = _1589;
            }
            if (_1176.w > 0.0)
            {
                _912 = _1176.xyz / float3(_1176.w);
            }
            else
            {
                _912 = float3(0.0);
            }
            bool _979 = _911 == 0;
            if (_979)
            {
                _907 = _905 == (-1);
            }
            else
            {
                _907 = false;
            }
            if (_907)
            {
                _906 = _912;
            }
            if (_979)
            {
                _913 = _905 == 1;
            }
            else
            {
                _913 = false;
            }
            if (_913)
            {
                _908 = _912;
            }
            if (_911 == 1)
            {
                _914 = _905 == 0;
            }
            else
            {
                _914 = false;
            }
            if (_914)
            {
                _909 = _912;
            }
            if (_911 == (-1))
            {
                _915 = _905 == 0;
            }
            else
            {
                _915 = false;
            }
            if (_915)
            {
                _910 = _912;
            }
            float _1199 = 0.5 * _912.y;
            float _1202 = 0.25 * _912.z;
            float3 _1210 = float3(((0.25 * _912.x) + _1199) + _1202, 0.5 * (_912.x - _912.z), (((-0.25) * _912.x) + _1199) - _1202);
            _911++;
            _903 += _1210;
            _904 += (_1210 * _1210);
            continue;
        }
        _899 = _906;
        _900 = _908;
        _901 = _909;
        _902 = _910;
        _905++;
        continue;
    }
    float3 _1045 = _903 * float3(0.111111111938953399658203125);
    float3 _1053 = sqrt(precise::max((_904 * float3(0.111111111938953399658203125)) - (float3(0.012345679104328155517578125) * (_903 * _903)), float3(0.0))) * precise::max(taa.varianceGamma, 0.25);
    float2 _1058 = in.input_texcoord - taa.motion;
    float _1059 = _1058.x;
    if (_1059 >= 0.0)
    {
        _907 = _1059 <= 1.0;
    }
    else
    {
        _907 = false;
    }
    if (_907)
    {
        _907 = _1058.y >= 0.0;
    }
    else
    {
        _907 = false;
    }
    if (_907)
    {
        _907 = _1058.y <= 1.0;
    }
    else
    {
        _907 = false;
    }
    if (_907)
    {
        float2 _1217;
        if (draw.sources.y != 0.0)
        {
            _1217 = float2(_1058.x, 1.0 - _1058.y);
        }
        else
        {
            _1217 = _1058;
        }
        float4 _1238 = maskImage.sample(maskImageSmplr, _1217);
        if (!(draw.flags.w != 0.0))
        {
            float4 _1243 = _1238;
            float3 _1247 = _1243.xyz * _1243.w;
            float4 _1595 = _1243;
            _1595.x = _1247.x;
            _1595.y = _1247.y;
            _1595.z = _1247.z;
            _1238 = _1595;
        }
        if (_1238.w > 0.0)
        {
            float3 _1091 = _1238.xyz / float3(_1238.w);
            float _1258 = _1091.x;
            float _1261 = 0.5 * _1091.y;
            float _1263 = _1091.z;
            float _1264 = 0.25 * _1263;
            float3 _1093 = fast::clamp(float3(((0.25 * _1258) + _1261) + _1264, 0.5 * (_1258 - _1263), (((-0.25) * _1258) + _1261) - _1264), _1045 - _1053, _1045 + _1053);
            float _1275 = _1093.x;
            float _1276 = _1093.z;
            float _1277 = _1275 - _1276;
            float _1278 = _1093.y;
            _906 = mix(precise::max(float3(_1277 + _1278, _1275 + _1276, _1277 - _1278), float3(0.0)), _898, float3(fast::clamp(taa.blendFactor, 0.00999999977648258209228515625, 1.0)));
        }
        else
        {
            _906 = _898;
        }
    }
    else
    {
        _906 = _898;
    }
    if (_926 > 0.0)
    {
        _906 = fast::clamp(_906 + ((_906 - ((((_899 + _900) + _901) + _902) * 0.25)) * (_926 * 1.25)), precise::min(_898, precise::min(precise::min(_899, _900), precise::min(_901, _902))), precise::max(_898, precise::max(precise::max(_899, _900), precise::max(_901, _902))));
    }
    float2 _1568 = in.input_maskcoord;
    float4 _1569 = in.input_lightColor;
    float3 _1570 = in.input_darkColor;
    float4 _1284 = float4(_906 * _880.w, _880.w);
    float _1285;
    if (draw.flags.z != 0.0)
    {
        float2 _1434;
        if (draw.sources.y != 0.0)
        {
            _1434 = float2(_1568.x, 1.0 - _1568.y);
        }
        else
        {
            _1434 = _1568;
        }
        float4 _1455 = maskImage.sample(maskImageSmplr, _1434);
        if (!(draw.flags.w != 0.0))
        {
            float4 _1460 = _1455;
            float3 _1464 = _1460.xyz * _1460.w;
            float4 _1601 = _1460;
            _1601.x = _1464.x;
            _1601.y = _1464.y;
            _1601.z = _1464.z;
            _1455 = _1601;
        }
        bool _1368;
        if (draw.flags.z == 2.0)
        {
            _1368 = true;
        }
        else
        {
            _1368 = draw.flags.z == 4.0;
        }
        float _1369;
        if (_1368)
        {
            _1369 = dot(_1455.xyz, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
        }
        else
        {
            _1369 = _1455.w;
        }
        if (draw.flags.z == 5.0)
        {
            _1368 = true;
        }
        else
        {
            _1368 = draw.flags.z == 6.0;
        }
        if (_1368)
        {
            float3 _1370;
            if (_1455.w > 0.0)
            {
                _1370 = fast::clamp(_1455.xyz / float3(_1455.w), float3(0.0), float3(1.0));
            }
            else
            {
                _1370 = float3(0.0);
            }
            float _1482;
            if (_1370.x <= 0.003130800090730190277099609375)
            {
                _1482 = 12.9200000762939453125 * _1370.x;
            }
            else
            {
                _1482 = (1.05499994754791259765625 * powr(_1370.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _1494;
            if (_1370.y <= 0.003130800090730190277099609375)
            {
                _1494 = 12.9200000762939453125 * _1370.y;
            }
            else
            {
                _1494 = (1.05499994754791259765625 * powr(_1370.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _1506;
            if (_1370.z <= 0.003130800090730190277099609375)
            {
                _1506 = 12.9200000762939453125 * _1370.z;
            }
            else
            {
                _1506 = (1.05499994754791259765625 * powr(_1370.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            _1369 = dot(float3(_1482, _1494, _1506), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _1455.w;
        }
        if (draw.flags.z == 3.0)
        {
            _1368 = true;
        }
        else
        {
            _1368 = draw.flags.z == 4.0;
        }
        if (_1368)
        {
            _1368 = true;
        }
        else
        {
            _1368 = draw.flags.z == 6.0;
        }
        if (_1368)
        {
            _1369 = 1.0 - _1369;
        }
        _1285 = _1369;
    }
    else
    {
        _1285 = 1.0;
    }
    float4 _1300 = _1284;
    float3 _1315 = (_1300.xyz * _1569.xyz) + ((float3(_1300.w) - _1300.xyz) * _1570);
    float4 _1607 = _1300;
    _1607.x = _1315.x;
    _1607.y = _1315.y;
    _1607.z = _1315.z;
    float4 _1324 = _1607 * _1569.w;
    _1284 = _1324;
    float4 _1286 = (_1324 * _1285) * float4(draw.tint.xyz * draw.tint.w, draw.tint.w);
    bool _1287;
    if (draw.sources.w != 0.0)
    {
        _1287 = _1286.w > 0.0;
    }
    else
    {
        _1287 = false;
    }
    if (_1287)
    {
        float3 _1355 = fast::clamp(_1286.xyz / float3(_1286.w), float3(0.0), float3(1.0));
        float _1520 = _1355.x;
        float _1527;
        if (_1520 <= 0.003130800090730190277099609375)
        {
            _1527 = 12.9200000762939453125 * _1520;
        }
        else
        {
            _1527 = (1.05499994754791259765625 * powr(_1520, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _1522 = _1355.y;
        float _1539;
        if (_1522 <= 0.003130800090730190277099609375)
        {
            _1539 = 12.9200000762939453125 * _1522;
        }
        else
        {
            _1539 = (1.05499994754791259765625 * powr(_1522, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _1524 = _1355.z;
        float _1551;
        if (_1524 <= 0.003130800090730190277099609375)
        {
            _1551 = 12.9200000762939453125 * _1524;
        }
        else
        {
            _1551 = (1.05499994754791259765625 * powr(_1524, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float4 _1357 = _1286;
        float3 _1359 = float3(_1527, _1539, _1551) * _1357.w;
        float4 _1613 = _1357;
        _1613.x = _1359.x;
        _1613.y = _1359.y;
        _1613.z = _1359.z;
        _1286 = _1613;
    }
    out.entryPointParam_taaFragment = _1286;
    return out;
}

