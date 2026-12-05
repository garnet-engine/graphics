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
    float useVelocity;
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

fragment taaFragment_out taaFragment(taaFragment_in in [[stage_in]], constant Draw2D_std140& draw [[buffer(2)]], constant TAAParams_std140& taa [[buffer(4)]], texture2d<float> image [[texture(0)]], texture2d<float> maskImage [[texture(1)]], texture2d<float> auxImage [[texture(5)]], sampler imageSmplr [[sampler(0)]], sampler maskImageSmplr [[sampler(1)]], sampler auxImageSmplr [[sampler(5)]])
{
    taaFragment_out out = {};
    float2 _897;
    if (draw.sources.x != 0.0)
    {
        _897 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
    }
    else
    {
        _897 = in.input_texcoord;
    }
    float4 _921 = image.sample(imageSmplr, _897);
    if (!(draw.flags.y != 0.0))
    {
        float4 _926 = _921;
        float3 _930 = _926.xyz * _926.w;
        float4 _1652 = _926;
        _1652.x = _930.x;
        _1652.y = _930.y;
        _1652.z = _930.z;
        _921 = _1652;
    }
    float _968 = fast::clamp(taa.sharpening, 0.0, 1.0);
    float2 _972 = float2(1.0) / float2(uint2(uint2(image.get_width(), image.get_height())));
    float3 _939;
    if (_921.w > 0.0)
    {
        _939 = _921.xyz / float3(_921.w);
    }
    else
    {
        _939 = float3(0.0);
    }
    float3 _940 = float3(0.0);
    float3 _941 = float3(0.0);
    float3 _942 = float3(0.0);
    float3 _943 = float3(0.0);
    int _946 = -1;
    float3 _944 = float3(0.0);
    float3 _945 = float3(0.0);
    float3 _947;
    bool _948;
    float3 _953;
    bool _954;
    bool _955;
    bool _956;
    float2 _1203;
    for (;;)
    {
        if (!(_946 <= 1))
        {
            break;
        }
        _947 = _940;
        float3 _949 = _941;
        float3 _950 = _942;
        float3 _951 = _943;
        int _952 = -1;
        for (;;)
        {
            if (!(_952 <= 1))
            {
                break;
            }
            float2 _1008 = fast::clamp(in.input_texcoord + (float2(float(_952), float(_946)) * _972), float2(0.0), float2(1.0));
            if (draw.sources.x != 0.0)
            {
                _1203 = float2(_1008.x, 1.0 - _1008.y);
            }
            else
            {
                _1203 = _1008;
            }
            float4 _1227 = image.sample(imageSmplr, _1203);
            if (!(draw.flags.y != 0.0))
            {
                float4 _1232 = _1227;
                float3 _1236 = _1232.xyz * _1232.w;
                float4 _1658 = _1232;
                _1658.x = _1236.x;
                _1658.y = _1236.y;
                _1658.z = _1236.z;
                _1227 = _1658;
            }
            if (_1227.w > 0.0)
            {
                _953 = _1227.xyz / float3(_1227.w);
            }
            else
            {
                _953 = float3(0.0);
            }
            bool _1021 = _952 == 0;
            if (_1021)
            {
                _948 = _946 == (-1);
            }
            else
            {
                _948 = false;
            }
            if (_948)
            {
                _947 = _953;
            }
            if (_1021)
            {
                _954 = _946 == 1;
            }
            else
            {
                _954 = false;
            }
            if (_954)
            {
                _949 = _953;
            }
            if (_952 == 1)
            {
                _955 = _946 == 0;
            }
            else
            {
                _955 = false;
            }
            if (_955)
            {
                _950 = _953;
            }
            if (_952 == (-1))
            {
                _956 = _946 == 0;
            }
            else
            {
                _956 = false;
            }
            if (_956)
            {
                _951 = _953;
            }
            float _1250 = 0.5 * _953.y;
            float _1253 = 0.25 * _953.z;
            float3 _1261 = float3(((0.25 * _953.x) + _1250) + _1253, 0.5 * (_953.x - _953.z), (((-0.25) * _953.x) + _1250) - _1253);
            _952++;
            _944 += _1261;
            _945 += (_1261 * _1261);
            continue;
        }
        _940 = _947;
        _941 = _949;
        _942 = _950;
        _943 = _951;
        _946++;
        continue;
    }
    float3 _1087 = _944 * float3(0.111111111938953399658203125);
    float3 _1095 = sqrt(precise::max((_945 * float3(0.111111111938953399658203125)) - (float3(0.012345679104328155517578125) * (_944 * _944)), float3(0.0))) * precise::max(taa.varianceGamma, 0.25);
    float2 _957;
    if (taa.useVelocity > 0.5)
    {
        float2 _1262;
        if (draw.target.z != 0.0)
        {
            _1262 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
        }
        else
        {
            _1262 = in.input_texcoord;
        }
        _957 = auxImage.sample(auxImageSmplr, _1262).xy;
    }
    else
    {
        _957 = taa.motion;
    }
    float2 _1109 = in.input_texcoord - _957;
    float _1110 = _1109.x;
    if (_1110 >= 0.0)
    {
        _948 = _1110 <= 1.0;
    }
    else
    {
        _948 = false;
    }
    if (_948)
    {
        _948 = _1109.y >= 0.0;
    }
    else
    {
        _948 = false;
    }
    if (_948)
    {
        _948 = _1109.y <= 1.0;
    }
    else
    {
        _948 = false;
    }
    if (_948)
    {
        float2 _1286;
        if (draw.sources.y != 0.0)
        {
            _1286 = float2(_1109.x, 1.0 - _1109.y);
        }
        else
        {
            _1286 = _1109;
        }
        float4 _1307 = maskImage.sample(maskImageSmplr, _1286);
        if (!(draw.flags.w != 0.0))
        {
            float4 _1312 = _1307;
            float3 _1316 = _1312.xyz * _1312.w;
            float4 _1664 = _1312;
            _1664.x = _1316.x;
            _1664.y = _1316.y;
            _1664.z = _1316.z;
            _1307 = _1664;
        }
        if (_1307.w > 0.0)
        {
            float3 _1142 = _1307.xyz / float3(_1307.w);
            float _1327 = _1142.x;
            float _1330 = 0.5 * _1142.y;
            float _1332 = _1142.z;
            float _1333 = 0.25 * _1332;
            float3 _1144 = fast::clamp(float3(((0.25 * _1327) + _1330) + _1333, 0.5 * (_1327 - _1332), (((-0.25) * _1327) + _1330) - _1333), _1087 - _1095, _1087 + _1095);
            float _1344 = _1144.x;
            float _1345 = _1144.z;
            float _1346 = _1344 - _1345;
            float _1347 = _1144.y;
            _947 = mix(precise::max(float3(_1346 + _1347, _1344 + _1345, _1346 - _1347), float3(0.0)), _939, float3(fast::clamp(taa.blendFactor, 0.00999999977648258209228515625, 1.0)));
        }
        else
        {
            _947 = _939;
        }
    }
    else
    {
        _947 = _939;
    }
    if (_968 > 0.0)
    {
        _947 = fast::clamp(_947 + ((_947 - ((((_940 + _941) + _942) + _943) * 0.25)) * (_968 * 1.25)), precise::min(_939, precise::min(precise::min(_940, _941), precise::min(_942, _943))), precise::max(_939, precise::max(precise::max(_940, _941), precise::max(_942, _943))));
    }
    float2 _1637 = in.input_maskcoord;
    float4 _1638 = in.input_lightColor;
    float3 _1639 = in.input_darkColor;
    float4 _1353 = float4(_947 * _921.w, _921.w);
    float _1354;
    if (draw.flags.z != 0.0)
    {
        float2 _1503;
        if (draw.sources.y != 0.0)
        {
            _1503 = float2(_1637.x, 1.0 - _1637.y);
        }
        else
        {
            _1503 = _1637;
        }
        float4 _1524 = maskImage.sample(maskImageSmplr, _1503);
        if (!(draw.flags.w != 0.0))
        {
            float4 _1529 = _1524;
            float3 _1533 = _1529.xyz * _1529.w;
            float4 _1670 = _1529;
            _1670.x = _1533.x;
            _1670.y = _1533.y;
            _1670.z = _1533.z;
            _1524 = _1670;
        }
        bool _1437;
        if (draw.flags.z == 2.0)
        {
            _1437 = true;
        }
        else
        {
            _1437 = draw.flags.z == 4.0;
        }
        float _1438;
        if (_1437)
        {
            _1438 = dot(_1524.xyz, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
        }
        else
        {
            _1438 = _1524.w;
        }
        if (draw.flags.z == 5.0)
        {
            _1437 = true;
        }
        else
        {
            _1437 = draw.flags.z == 6.0;
        }
        if (_1437)
        {
            float3 _1439;
            if (_1524.w > 0.0)
            {
                _1439 = fast::clamp(_1524.xyz / float3(_1524.w), float3(0.0), float3(1.0));
            }
            else
            {
                _1439 = float3(0.0);
            }
            float _1551;
            if (_1439.x <= 0.003130800090730190277099609375)
            {
                _1551 = 12.9200000762939453125 * _1439.x;
            }
            else
            {
                _1551 = (1.05499994754791259765625 * powr(_1439.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _1563;
            if (_1439.y <= 0.003130800090730190277099609375)
            {
                _1563 = 12.9200000762939453125 * _1439.y;
            }
            else
            {
                _1563 = (1.05499994754791259765625 * powr(_1439.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _1575;
            if (_1439.z <= 0.003130800090730190277099609375)
            {
                _1575 = 12.9200000762939453125 * _1439.z;
            }
            else
            {
                _1575 = (1.05499994754791259765625 * powr(_1439.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            _1438 = dot(float3(_1551, _1563, _1575), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _1524.w;
        }
        if (draw.flags.z == 3.0)
        {
            _1437 = true;
        }
        else
        {
            _1437 = draw.flags.z == 4.0;
        }
        if (_1437)
        {
            _1437 = true;
        }
        else
        {
            _1437 = draw.flags.z == 6.0;
        }
        if (_1437)
        {
            _1438 = 1.0 - _1438;
        }
        _1354 = _1438;
    }
    else
    {
        _1354 = 1.0;
    }
    float4 _1369 = _1353;
    float3 _1384 = (_1369.xyz * _1638.xyz) + ((float3(_1369.w) - _1369.xyz) * _1639);
    float4 _1676 = _1369;
    _1676.x = _1384.x;
    _1676.y = _1384.y;
    _1676.z = _1384.z;
    float4 _1393 = _1676 * _1638.w;
    _1353 = _1393;
    float4 _1355 = (_1393 * _1354) * float4(draw.tint.xyz * draw.tint.w, draw.tint.w);
    bool _1356;
    if (draw.sources.w != 0.0)
    {
        _1356 = _1355.w > 0.0;
    }
    else
    {
        _1356 = false;
    }
    if (_1356)
    {
        float3 _1424 = fast::clamp(_1355.xyz / float3(_1355.w), float3(0.0), float3(1.0));
        float _1589 = _1424.x;
        float _1596;
        if (_1589 <= 0.003130800090730190277099609375)
        {
            _1596 = 12.9200000762939453125 * _1589;
        }
        else
        {
            _1596 = (1.05499994754791259765625 * powr(_1589, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _1591 = _1424.y;
        float _1608;
        if (_1591 <= 0.003130800090730190277099609375)
        {
            _1608 = 12.9200000762939453125 * _1591;
        }
        else
        {
            _1608 = (1.05499994754791259765625 * powr(_1591, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _1593 = _1424.z;
        float _1620;
        if (_1593 <= 0.003130800090730190277099609375)
        {
            _1620 = 12.9200000762939453125 * _1593;
        }
        else
        {
            _1620 = (1.05499994754791259765625 * powr(_1593, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float4 _1426 = _1355;
        float3 _1428 = float3(_1596, _1608, _1620) * _1426.w;
        float4 _1682 = _1426;
        _1682.x = _1428.x;
        _1682.y = _1428.y;
        _1682.z = _1428.z;
        _1355 = _1682;
    }
    out.entryPointParam_taaFragment = _1355;
    return out;
}

