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

fragment taaFragment_out taaFragment(taaFragment_in in [[stage_in]], constant Draw2D_std140& draw [[buffer(2)]], texture2d<float> image [[texture(0)]], texture2d<float> maskImage [[texture(1)]], sampler imageSmplr [[sampler(0)]], sampler maskImageSmplr [[sampler(1)]])
{
    taaFragment_out out = {};
    float2 _866;
    if (draw.sources.x != 0.0)
    {
        _866 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
    }
    else
    {
        _866 = in.input_texcoord;
    }
    float4 _890 = image.sample(imageSmplr, _866);
    if (!(draw.flags.y != 0.0))
    {
        float4 _895 = _890;
        float3 _899 = _895.xyz * _895.w;
        float4 _1603 = _895;
        _1603.x = _899.x;
        _1603.y = _899.y;
        _1603.z = _899.z;
        _890 = _1603;
    }
    float _934 = fast::clamp(draw.g.data[29].w, 0.0, 1.0);
    float2 _938 = float2(1.0) / float2(uint2(uint2(image.get_width(), image.get_height())));
    float3 _908;
    if (_890.w > 0.0)
    {
        _908 = _890.xyz / float3(_890.w);
    }
    else
    {
        _908 = float3(0.0);
    }
    float3 _909 = float3(0.0);
    float3 _910 = float3(0.0);
    float3 _911 = float3(0.0);
    float3 _912 = float3(0.0);
    int _915 = -1;
    float3 _913 = float3(0.0);
    float3 _914 = float3(0.0);
    float3 _916;
    bool _917;
    float3 _922;
    bool _923;
    bool _924;
    bool _925;
    float2 _1166;
    for (;;)
    {
        if (!(_915 <= 1))
        {
            break;
        }
        _916 = _909;
        float3 _918 = _910;
        float3 _919 = _911;
        float3 _920 = _912;
        int _921 = -1;
        for (;;)
        {
            if (!(_921 <= 1))
            {
                break;
            }
            float2 _974 = fast::clamp(in.input_texcoord + (float2(float(_921), float(_915)) * _938), float2(0.0), float2(1.0));
            if (draw.sources.x != 0.0)
            {
                _1166 = float2(_974.x, 1.0 - _974.y);
            }
            else
            {
                _1166 = _974;
            }
            float4 _1190 = image.sample(imageSmplr, _1166);
            if (!(draw.flags.y != 0.0))
            {
                float4 _1195 = _1190;
                float3 _1199 = _1195.xyz * _1195.w;
                float4 _1609 = _1195;
                _1609.x = _1199.x;
                _1609.y = _1199.y;
                _1609.z = _1199.z;
                _1190 = _1609;
            }
            if (_1190.w > 0.0)
            {
                _922 = _1190.xyz / float3(_1190.w);
            }
            else
            {
                _922 = float3(0.0);
            }
            bool _987 = _921 == 0;
            if (_987)
            {
                _917 = _915 == (-1);
            }
            else
            {
                _917 = false;
            }
            if (_917)
            {
                _916 = _922;
            }
            if (_987)
            {
                _923 = _915 == 1;
            }
            else
            {
                _923 = false;
            }
            if (_923)
            {
                _918 = _922;
            }
            if (_921 == 1)
            {
                _924 = _915 == 0;
            }
            else
            {
                _924 = false;
            }
            if (_924)
            {
                _919 = _922;
            }
            if (_921 == (-1))
            {
                _925 = _915 == 0;
            }
            else
            {
                _925 = false;
            }
            if (_925)
            {
                _920 = _922;
            }
            float _1213 = 0.5 * _922.y;
            float _1216 = 0.25 * _922.z;
            float3 _1224 = float3(((0.25 * _922.x) + _1213) + _1216, 0.5 * (_922.x - _922.z), (((-0.25) * _922.x) + _1213) - _1216);
            _921++;
            _913 += _1224;
            _914 += (_1224 * _1224);
            continue;
        }
        _909 = _916;
        _910 = _918;
        _911 = _919;
        _912 = _920;
        _915++;
        continue;
    }
    float3 _1053 = _913 * float3(0.111111111938953399658203125);
    float3 _1061 = sqrt(precise::max((_914 * float3(0.111111111938953399658203125)) - (float3(0.012345679104328155517578125) * (_913 * _913)), float3(0.0))) * precise::max(draw.g.data[29].z, 0.25);
    float2 _1066 = in.input_texcoord - draw.g.data[30].xy;
    float _1067 = _1066.x;
    if (_1067 >= 0.0)
    {
        _917 = _1067 <= 1.0;
    }
    else
    {
        _917 = false;
    }
    if (_917)
    {
        _917 = _1066.y >= 0.0;
    }
    else
    {
        _917 = false;
    }
    if (_917)
    {
        _917 = _1066.y <= 1.0;
    }
    else
    {
        _917 = false;
    }
    if (_917)
    {
        float2 _1237;
        if (draw.sources.y != 0.0)
        {
            _1237 = float2(_1066.x, 1.0 - _1066.y);
        }
        else
        {
            _1237 = _1066;
        }
        float4 _1258 = maskImage.sample(maskImageSmplr, _1237);
        if (!(draw.flags.w != 0.0))
        {
            float4 _1263 = _1258;
            float3 _1267 = _1263.xyz * _1263.w;
            float4 _1615 = _1263;
            _1615.x = _1267.x;
            _1615.y = _1267.y;
            _1615.z = _1267.z;
            _1258 = _1615;
        }
        if (_1258.w > 0.0)
        {
            float3 _1099 = _1258.xyz / float3(_1258.w);
            float _1278 = _1099.x;
            float _1281 = 0.5 * _1099.y;
            float _1283 = _1099.z;
            float _1284 = 0.25 * _1283;
            float3 _1101 = fast::clamp(float3(((0.25 * _1278) + _1281) + _1284, 0.5 * (_1278 - _1283), (((-0.25) * _1278) + _1281) - _1284), _1053 - _1061, _1053 + _1061);
            float _1295 = _1101.x;
            float _1296 = _1101.z;
            float _1297 = _1295 - _1296;
            float _1298 = _1101.y;
            _916 = mix(precise::max(float3(_1297 + _1298, _1295 + _1296, _1297 - _1298), float3(0.0)), _908, float3(fast::clamp(draw.g.data[29].y, 0.00999999977648258209228515625, 1.0)));
        }
        else
        {
            _916 = _908;
        }
    }
    else
    {
        _916 = _908;
    }
    if (_934 > 0.0)
    {
        _916 = fast::clamp(_916 + ((_916 - ((((_909 + _910) + _911) + _912) * 0.25)) * (_934 * 1.25)), precise::min(_908, precise::min(precise::min(_909, _910), precise::min(_911, _912))), precise::max(_908, precise::max(precise::max(_909, _910), precise::max(_911, _912))));
    }
    float2 _1588 = in.input_maskcoord;
    float4 _1589 = in.input_lightColor;
    float3 _1590 = in.input_darkColor;
    float4 _1304 = float4(_916 * _890.w, _890.w);
    float _1305;
    if (draw.flags.z != 0.0)
    {
        float2 _1454;
        if (draw.sources.y != 0.0)
        {
            _1454 = float2(_1588.x, 1.0 - _1588.y);
        }
        else
        {
            _1454 = _1588;
        }
        float4 _1475 = maskImage.sample(maskImageSmplr, _1454);
        if (!(draw.flags.w != 0.0))
        {
            float4 _1480 = _1475;
            float3 _1484 = _1480.xyz * _1480.w;
            float4 _1621 = _1480;
            _1621.x = _1484.x;
            _1621.y = _1484.y;
            _1621.z = _1484.z;
            _1475 = _1621;
        }
        bool _1388;
        if (draw.flags.z == 2.0)
        {
            _1388 = true;
        }
        else
        {
            _1388 = draw.flags.z == 4.0;
        }
        float _1389;
        if (_1388)
        {
            _1389 = dot(_1475.xyz, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
        }
        else
        {
            _1389 = _1475.w;
        }
        if (draw.flags.z == 5.0)
        {
            _1388 = true;
        }
        else
        {
            _1388 = draw.flags.z == 6.0;
        }
        if (_1388)
        {
            float3 _1390;
            if (_1475.w > 0.0)
            {
                _1390 = fast::clamp(_1475.xyz / float3(_1475.w), float3(0.0), float3(1.0));
            }
            else
            {
                _1390 = float3(0.0);
            }
            float _1502;
            if (_1390.x <= 0.003130800090730190277099609375)
            {
                _1502 = 12.9200000762939453125 * _1390.x;
            }
            else
            {
                _1502 = (1.05499994754791259765625 * powr(_1390.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _1514;
            if (_1390.y <= 0.003130800090730190277099609375)
            {
                _1514 = 12.9200000762939453125 * _1390.y;
            }
            else
            {
                _1514 = (1.05499994754791259765625 * powr(_1390.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _1526;
            if (_1390.z <= 0.003130800090730190277099609375)
            {
                _1526 = 12.9200000762939453125 * _1390.z;
            }
            else
            {
                _1526 = (1.05499994754791259765625 * powr(_1390.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            _1389 = dot(float3(_1502, _1514, _1526), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _1475.w;
        }
        if (draw.flags.z == 3.0)
        {
            _1388 = true;
        }
        else
        {
            _1388 = draw.flags.z == 4.0;
        }
        if (_1388)
        {
            _1388 = true;
        }
        else
        {
            _1388 = draw.flags.z == 6.0;
        }
        if (_1388)
        {
            _1389 = 1.0 - _1389;
        }
        _1305 = _1389;
    }
    else
    {
        _1305 = 1.0;
    }
    float4 _1320 = _1304;
    float3 _1335 = (_1320.xyz * _1589.xyz) + ((float3(_1320.w) - _1320.xyz) * _1590);
    float4 _1627 = _1320;
    _1627.x = _1335.x;
    _1627.y = _1335.y;
    _1627.z = _1335.z;
    float4 _1344 = _1627 * _1589.w;
    _1304 = _1344;
    float4 _1306 = (_1344 * _1305) * float4(draw.tint.xyz * draw.tint.w, draw.tint.w);
    bool _1307;
    if (draw.sources.w != 0.0)
    {
        _1307 = _1306.w > 0.0;
    }
    else
    {
        _1307 = false;
    }
    if (_1307)
    {
        float3 _1375 = fast::clamp(_1306.xyz / float3(_1306.w), float3(0.0), float3(1.0));
        float _1540 = _1375.x;
        float _1547;
        if (_1540 <= 0.003130800090730190277099609375)
        {
            _1547 = 12.9200000762939453125 * _1540;
        }
        else
        {
            _1547 = (1.05499994754791259765625 * powr(_1540, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _1542 = _1375.y;
        float _1559;
        if (_1542 <= 0.003130800090730190277099609375)
        {
            _1559 = 12.9200000762939453125 * _1542;
        }
        else
        {
            _1559 = (1.05499994754791259765625 * powr(_1542, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _1544 = _1375.z;
        float _1571;
        if (_1544 <= 0.003130800090730190277099609375)
        {
            _1571 = 12.9200000762939453125 * _1544;
        }
        else
        {
            _1571 = (1.05499994754791259765625 * powr(_1544, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float4 _1377 = _1306;
        float3 _1379 = float3(_1547, _1559, _1571) * _1377.w;
        float4 _1633 = _1377;
        _1633.x = _1379.x;
        _1633.y = _1379.y;
        _1633.z = _1379.z;
        _1306 = _1633;
    }
    out.entryPointParam_taaFragment = _1306;
    return out;
}

