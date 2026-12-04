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
    float2 _859;
    if (draw.sources.x != 0.0)
    {
        _859 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
    }
    else
    {
        _859 = in.input_texcoord;
    }
    float4 _883 = image.sample(imageSmplr, _859);
    if (!(draw.flags.y != 0.0))
    {
        float4 _888 = _883;
        float3 _892 = _888.xyz * _888.w;
        float4 _1586 = _888;
        _1586.x = _892.x;
        _1586.y = _892.y;
        _1586.z = _892.z;
        _883 = _1586;
    }
    float _929 = fast::clamp(taa.sharpening, 0.0, 1.0);
    float2 _933 = float2(1.0) / float2(uint2(uint2(image.get_width(), image.get_height())));
    float3 _901;
    if (_883.w > 0.0)
    {
        _901 = _883.xyz / float3(_883.w);
    }
    else
    {
        _901 = float3(0.0);
    }
    float3 _902 = float3(0.0);
    float3 _903 = float3(0.0);
    float3 _904 = float3(0.0);
    float3 _905 = float3(0.0);
    int _908 = -1;
    float3 _906 = float3(0.0);
    float3 _907 = float3(0.0);
    float3 _909;
    bool _910;
    float3 _915;
    bool _916;
    bool _917;
    bool _918;
    float2 _1155;
    for (;;)
    {
        if (!(_908 <= 1))
        {
            break;
        }
        _909 = _902;
        float3 _911 = _903;
        float3 _912 = _904;
        float3 _913 = _905;
        int _914 = -1;
        for (;;)
        {
            if (!(_914 <= 1))
            {
                break;
            }
            float2 _969 = fast::clamp(in.input_texcoord + (float2(float(_914), float(_908)) * _933), float2(0.0), float2(1.0));
            if (draw.sources.x != 0.0)
            {
                _1155 = float2(_969.x, 1.0 - _969.y);
            }
            else
            {
                _1155 = _969;
            }
            float4 _1179 = image.sample(imageSmplr, _1155);
            if (!(draw.flags.y != 0.0))
            {
                float4 _1184 = _1179;
                float3 _1188 = _1184.xyz * _1184.w;
                float4 _1592 = _1184;
                _1592.x = _1188.x;
                _1592.y = _1188.y;
                _1592.z = _1188.z;
                _1179 = _1592;
            }
            if (_1179.w > 0.0)
            {
                _915 = _1179.xyz / float3(_1179.w);
            }
            else
            {
                _915 = float3(0.0);
            }
            bool _982 = _914 == 0;
            if (_982)
            {
                _910 = _908 == (-1);
            }
            else
            {
                _910 = false;
            }
            if (_910)
            {
                _909 = _915;
            }
            if (_982)
            {
                _916 = _908 == 1;
            }
            else
            {
                _916 = false;
            }
            if (_916)
            {
                _911 = _915;
            }
            if (_914 == 1)
            {
                _917 = _908 == 0;
            }
            else
            {
                _917 = false;
            }
            if (_917)
            {
                _912 = _915;
            }
            if (_914 == (-1))
            {
                _918 = _908 == 0;
            }
            else
            {
                _918 = false;
            }
            if (_918)
            {
                _913 = _915;
            }
            float _1202 = 0.5 * _915.y;
            float _1205 = 0.25 * _915.z;
            float3 _1213 = float3(((0.25 * _915.x) + _1202) + _1205, 0.5 * (_915.x - _915.z), (((-0.25) * _915.x) + _1202) - _1205);
            _914++;
            _906 += _1213;
            _907 += (_1213 * _1213);
            continue;
        }
        _902 = _909;
        _903 = _911;
        _904 = _912;
        _905 = _913;
        _908++;
        continue;
    }
    float3 _1048 = _906 * float3(0.111111111938953399658203125);
    float3 _1056 = sqrt(precise::max((_907 * float3(0.111111111938953399658203125)) - (float3(0.012345679104328155517578125) * (_906 * _906)), float3(0.0))) * precise::max(taa.varianceGamma, 0.25);
    float2 _1061 = in.input_texcoord - taa.motion;
    float _1062 = _1061.x;
    if (_1062 >= 0.0)
    {
        _910 = _1062 <= 1.0;
    }
    else
    {
        _910 = false;
    }
    if (_910)
    {
        _910 = _1061.y >= 0.0;
    }
    else
    {
        _910 = false;
    }
    if (_910)
    {
        _910 = _1061.y <= 1.0;
    }
    else
    {
        _910 = false;
    }
    if (_910)
    {
        float2 _1220;
        if (draw.sources.y != 0.0)
        {
            _1220 = float2(_1061.x, 1.0 - _1061.y);
        }
        else
        {
            _1220 = _1061;
        }
        float4 _1241 = maskImage.sample(maskImageSmplr, _1220);
        if (!(draw.flags.w != 0.0))
        {
            float4 _1246 = _1241;
            float3 _1250 = _1246.xyz * _1246.w;
            float4 _1598 = _1246;
            _1598.x = _1250.x;
            _1598.y = _1250.y;
            _1598.z = _1250.z;
            _1241 = _1598;
        }
        if (_1241.w > 0.0)
        {
            float3 _1094 = _1241.xyz / float3(_1241.w);
            float _1261 = _1094.x;
            float _1264 = 0.5 * _1094.y;
            float _1266 = _1094.z;
            float _1267 = 0.25 * _1266;
            float3 _1096 = fast::clamp(float3(((0.25 * _1261) + _1264) + _1267, 0.5 * (_1261 - _1266), (((-0.25) * _1261) + _1264) - _1267), _1048 - _1056, _1048 + _1056);
            float _1278 = _1096.x;
            float _1279 = _1096.z;
            float _1280 = _1278 - _1279;
            float _1281 = _1096.y;
            _909 = mix(precise::max(float3(_1280 + _1281, _1278 + _1279, _1280 - _1281), float3(0.0)), _901, float3(fast::clamp(taa.blendFactor, 0.00999999977648258209228515625, 1.0)));
        }
        else
        {
            _909 = _901;
        }
    }
    else
    {
        _909 = _901;
    }
    if (_929 > 0.0)
    {
        _909 = fast::clamp(_909 + ((_909 - ((((_902 + _903) + _904) + _905) * 0.25)) * (_929 * 1.25)), precise::min(_901, precise::min(precise::min(_902, _903), precise::min(_904, _905))), precise::max(_901, precise::max(precise::max(_902, _903), precise::max(_904, _905))));
    }
    float2 _1571 = in.input_maskcoord;
    float4 _1572 = in.input_lightColor;
    float3 _1573 = in.input_darkColor;
    float4 _1287 = float4(_909 * _883.w, _883.w);
    float _1288;
    if (draw.flags.z != 0.0)
    {
        float2 _1437;
        if (draw.sources.y != 0.0)
        {
            _1437 = float2(_1571.x, 1.0 - _1571.y);
        }
        else
        {
            _1437 = _1571;
        }
        float4 _1458 = maskImage.sample(maskImageSmplr, _1437);
        if (!(draw.flags.w != 0.0))
        {
            float4 _1463 = _1458;
            float3 _1467 = _1463.xyz * _1463.w;
            float4 _1604 = _1463;
            _1604.x = _1467.x;
            _1604.y = _1467.y;
            _1604.z = _1467.z;
            _1458 = _1604;
        }
        bool _1371;
        if (draw.flags.z == 2.0)
        {
            _1371 = true;
        }
        else
        {
            _1371 = draw.flags.z == 4.0;
        }
        float _1372;
        if (_1371)
        {
            _1372 = dot(_1458.xyz, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
        }
        else
        {
            _1372 = _1458.w;
        }
        if (draw.flags.z == 5.0)
        {
            _1371 = true;
        }
        else
        {
            _1371 = draw.flags.z == 6.0;
        }
        if (_1371)
        {
            float3 _1373;
            if (_1458.w > 0.0)
            {
                _1373 = fast::clamp(_1458.xyz / float3(_1458.w), float3(0.0), float3(1.0));
            }
            else
            {
                _1373 = float3(0.0);
            }
            float _1485;
            if (_1373.x <= 0.003130800090730190277099609375)
            {
                _1485 = 12.9200000762939453125 * _1373.x;
            }
            else
            {
                _1485 = (1.05499994754791259765625 * powr(_1373.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _1497;
            if (_1373.y <= 0.003130800090730190277099609375)
            {
                _1497 = 12.9200000762939453125 * _1373.y;
            }
            else
            {
                _1497 = (1.05499994754791259765625 * powr(_1373.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _1509;
            if (_1373.z <= 0.003130800090730190277099609375)
            {
                _1509 = 12.9200000762939453125 * _1373.z;
            }
            else
            {
                _1509 = (1.05499994754791259765625 * powr(_1373.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            _1372 = dot(float3(_1485, _1497, _1509), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _1458.w;
        }
        if (draw.flags.z == 3.0)
        {
            _1371 = true;
        }
        else
        {
            _1371 = draw.flags.z == 4.0;
        }
        if (_1371)
        {
            _1371 = true;
        }
        else
        {
            _1371 = draw.flags.z == 6.0;
        }
        if (_1371)
        {
            _1372 = 1.0 - _1372;
        }
        _1288 = _1372;
    }
    else
    {
        _1288 = 1.0;
    }
    float4 _1303 = _1287;
    float3 _1318 = (_1303.xyz * _1572.xyz) + ((float3(_1303.w) - _1303.xyz) * _1573);
    float4 _1610 = _1303;
    _1610.x = _1318.x;
    _1610.y = _1318.y;
    _1610.z = _1318.z;
    float4 _1327 = _1610 * _1572.w;
    _1287 = _1327;
    float4 _1289 = (_1327 * _1288) * float4(draw.tint.xyz * draw.tint.w, draw.tint.w);
    bool _1290;
    if (draw.sources.w != 0.0)
    {
        _1290 = _1289.w > 0.0;
    }
    else
    {
        _1290 = false;
    }
    if (_1290)
    {
        float3 _1358 = fast::clamp(_1289.xyz / float3(_1289.w), float3(0.0), float3(1.0));
        float _1523 = _1358.x;
        float _1530;
        if (_1523 <= 0.003130800090730190277099609375)
        {
            _1530 = 12.9200000762939453125 * _1523;
        }
        else
        {
            _1530 = (1.05499994754791259765625 * powr(_1523, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _1525 = _1358.y;
        float _1542;
        if (_1525 <= 0.003130800090730190277099609375)
        {
            _1542 = 12.9200000762939453125 * _1525;
        }
        else
        {
            _1542 = (1.05499994754791259765625 * powr(_1525, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _1527 = _1358.z;
        float _1554;
        if (_1527 <= 0.003130800090730190277099609375)
        {
            _1554 = 12.9200000762939453125 * _1527;
        }
        else
        {
            _1554 = (1.05499994754791259765625 * powr(_1527, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float4 _1360 = _1289;
        float3 _1362 = float3(_1530, _1542, _1554) * _1360.w;
        float4 _1616 = _1360;
        _1616.x = _1362.x;
        _1616.y = _1362.y;
        _1616.z = _1362.z;
        _1289 = _1616;
    }
    out.entryPointParam_taaFragment = _1289;
    return out;
}

