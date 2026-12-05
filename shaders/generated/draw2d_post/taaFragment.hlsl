cbuffer Draw2D_std140 : register(b2, space0)
{
    column_major float4x4 draw_transform : packoffset(c0);
    float4 draw_region : packoffset(c4);
    float4 draw_tint : packoffset(c5);
    float4 draw_flags : packoffset(c6);
    float4 draw_sources : packoffset(c7);
    float4 draw_target : packoffset(c8);
};

cbuffer TAAParams_std140 : register(b4, space0)
{
    float taa_blendFactor : packoffset(c0);
    float taa_varianceGamma : packoffset(c0.y);
    float taa_sharpening : packoffset(c0.z);
    float taa_useVelocity : packoffset(c0.w);
    float2 taa_motion : packoffset(c1);
};

Texture2D<float4> image : register(t0, space0);
SamplerState _image_sampler : register(s0, space0);
Texture2D<float4> auxImage : register(t5, space0);
SamplerState _auxImage_sampler : register(s5, space0);
Texture2D<float4> maskImage : register(t1, space0);
SamplerState _maskImage_sampler : register(s1, space0);

static float2 input_texcoord;
static float2 input_maskcoord;
static float4 input_lightColor;
static float3 input_darkColor;
static float4 entryPointParam_taaFragment;

struct SPIRV_Cross_Input
{
    float2 input_texcoord : TEXCOORD0;
    float2 input_maskcoord : TEXCOORD1;
    float2 garnet_link2 : TEXCOORD2;
    float4 input_lightColor : TEXCOORD3;
    float3 input_darkColor : TEXCOORD4;
    float4 garnet_link_position : SV_Position;
};

struct SPIRV_Cross_Output
{
    float4 entryPointParam_taaFragment : SV_Target0;
};

uint2 spvTextureSize(Texture2D<float4> Tex, uint Level, out uint Param)
{
    uint2 ret;
    Tex.GetDimensions(Level, ret.x, ret.y, Param);
    return ret;
}

void frag_main()
{
    float2 _897;
    if (draw_sources.x != 0.0f)
    {
        _897 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
    }
    else
    {
        _897 = input_texcoord;
    }
    float4 _921 = image.Sample(_image_sampler, _897);
    if (!(draw_flags.y != 0.0f))
    {
        float4 _926 = _921;
        float3 _930 = _926.xyz * _926.w;
        float4 _1652 = _926;
        _1652.x = _930.x;
        _1652.y = _930.y;
        _1652.z = _930.z;
        _921 = _1652;
    }
    float _968 = clamp(taa_sharpening, 0.0f, 1.0f);
    uint _1197_dummy_parameter;
    float2 _972 = 1.0f.xx / float2(uint2(spvTextureSize(image, uint(0), _1197_dummy_parameter)));
    float3 _939;
    if (_921.w > 0.0f)
    {
        _939 = _921.xyz / _921.w.xxx;
    }
    else
    {
        _939 = 0.0f.xxx;
    }
    float3 _940 = 0.0f.xxx;
    float3 _941 = 0.0f.xxx;
    float3 _942 = 0.0f.xxx;
    float3 _943 = 0.0f.xxx;
    int _946 = -1;
    float3 _944 = 0.0f.xxx;
    float3 _945 = 0.0f.xxx;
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
            float2 _1008 = clamp(input_texcoord + (float2(float(_952), float(_946)) * _972), 0.0f.xx, 1.0f.xx);
            if (draw_sources.x != 0.0f)
            {
                _1203 = float2(_1008.x, 1.0f - _1008.y);
            }
            else
            {
                _1203 = _1008;
            }
            float4 _1227 = image.Sample(_image_sampler, _1203);
            if (!(draw_flags.y != 0.0f))
            {
                float4 _1232 = _1227;
                float3 _1236 = _1232.xyz * _1232.w;
                float4 _1658 = _1232;
                _1658.x = _1236.x;
                _1658.y = _1236.y;
                _1658.z = _1236.z;
                _1227 = _1658;
            }
            if (_1227.w > 0.0f)
            {
                _953 = _1227.xyz / _1227.w.xxx;
            }
            else
            {
                _953 = 0.0f.xxx;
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
            float _1250 = 0.5f * _953.y;
            float _1253 = 0.25f * _953.z;
            float3 _1261 = float3(((0.25f * _953.x) + _1250) + _1253, 0.5f * (_953.x - _953.z), (((-0.25f) * _953.x) + _1250) - _1253);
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
    float3 _1087 = _944 * 0.111111111938953399658203125f.xxx;
    float3 _1095 = sqrt(max((_945 * 0.111111111938953399658203125f.xxx) - (0.012345679104328155517578125f.xxx * (_944 * _944)), 0.0f.xxx)) * max(taa_varianceGamma, 0.25f);
    float2 _957;
    if (taa_useVelocity > 0.5f)
    {
        float2 _1262;
        if (draw_target.z != 0.0f)
        {
            _1262 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
        }
        else
        {
            _1262 = input_texcoord;
        }
        _957 = auxImage.Sample(_auxImage_sampler, _1262).xy;
    }
    else
    {
        _957 = taa_motion;
    }
    float2 _1109 = input_texcoord - _957;
    float _1110 = _1109.x;
    if (_1110 >= 0.0f)
    {
        _948 = _1110 <= 1.0f;
    }
    else
    {
        _948 = false;
    }
    if (_948)
    {
        _948 = _1109.y >= 0.0f;
    }
    else
    {
        _948 = false;
    }
    if (_948)
    {
        _948 = _1109.y <= 1.0f;
    }
    else
    {
        _948 = false;
    }
    if (_948)
    {
        float2 _1286;
        if (draw_sources.y != 0.0f)
        {
            _1286 = float2(_1109.x, 1.0f - _1109.y);
        }
        else
        {
            _1286 = _1109;
        }
        float4 _1307 = maskImage.Sample(_maskImage_sampler, _1286);
        if (!(draw_flags.w != 0.0f))
        {
            float4 _1312 = _1307;
            float3 _1316 = _1312.xyz * _1312.w;
            float4 _1664 = _1312;
            _1664.x = _1316.x;
            _1664.y = _1316.y;
            _1664.z = _1316.z;
            _1307 = _1664;
        }
        if (_1307.w > 0.0f)
        {
            float3 _1142 = _1307.xyz / _1307.w.xxx;
            float _1327 = _1142.x;
            float _1330 = 0.5f * _1142.y;
            float _1332 = _1142.z;
            float _1333 = 0.25f * _1332;
            float3 _1144 = clamp(float3(((0.25f * _1327) + _1330) + _1333, 0.5f * (_1327 - _1332), (((-0.25f) * _1327) + _1330) - _1333), _1087 - _1095, _1087 + _1095);
            float _1344 = _1144.x;
            float _1345 = _1144.z;
            float _1346 = _1344 - _1345;
            float _1347 = _1144.y;
            _947 = lerp(max(float3(_1346 + _1347, _1344 + _1345, _1346 - _1347), 0.0f.xxx), _939, clamp(taa_blendFactor, 0.00999999977648258209228515625f, 1.0f).xxx);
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
    if (_968 > 0.0f)
    {
        _947 = clamp(_947 + ((_947 - ((((_940 + _941) + _942) + _943) * 0.25f)) * (_968 * 1.25f)), min(_939, min(min(_940, _941), min(_942, _943))), max(_939, max(max(_940, _941), max(_942, _943))));
    }
    float2 _1637 = input_maskcoord;
    float4 _1638 = input_lightColor;
    float3 _1639 = input_darkColor;
    float4 _1353 = float4(_947 * _921.w, _921.w);
    float _1354;
    if (draw_flags.z != 0.0f)
    {
        float2 _1503;
        if (draw_sources.y != 0.0f)
        {
            _1503 = float2(_1637.x, 1.0f - _1637.y);
        }
        else
        {
            _1503 = _1637;
        }
        float4 _1524 = maskImage.Sample(_maskImage_sampler, _1503);
        if (!(draw_flags.w != 0.0f))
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
        if (draw_flags.z == 2.0f)
        {
            _1437 = true;
        }
        else
        {
            _1437 = draw_flags.z == 4.0f;
        }
        float _1438;
        if (_1437)
        {
            _1438 = dot(_1524.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
        }
        else
        {
            _1438 = _1524.w;
        }
        if (draw_flags.z == 5.0f)
        {
            _1437 = true;
        }
        else
        {
            _1437 = draw_flags.z == 6.0f;
        }
        if (_1437)
        {
            float3 _1439;
            if (_1524.w > 0.0f)
            {
                _1439 = clamp(_1524.xyz / _1524.w.xxx, 0.0f.xxx, 1.0f.xxx);
            }
            else
            {
                _1439 = 0.0f.xxx;
            }
            float _1551;
            if (_1439.x <= 0.003130800090730190277099609375f)
            {
                _1551 = 12.9200000762939453125f * _1439.x;
            }
            else
            {
                _1551 = (1.05499994754791259765625f * pow(_1439.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _1563;
            if (_1439.y <= 0.003130800090730190277099609375f)
            {
                _1563 = 12.9200000762939453125f * _1439.y;
            }
            else
            {
                _1563 = (1.05499994754791259765625f * pow(_1439.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _1575;
            if (_1439.z <= 0.003130800090730190277099609375f)
            {
                _1575 = 12.9200000762939453125f * _1439.z;
            }
            else
            {
                _1575 = (1.05499994754791259765625f * pow(_1439.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            _1438 = dot(float3(_1551, _1563, _1575), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _1524.w;
        }
        if (draw_flags.z == 3.0f)
        {
            _1437 = true;
        }
        else
        {
            _1437 = draw_flags.z == 4.0f;
        }
        if (_1437)
        {
            _1437 = true;
        }
        else
        {
            _1437 = draw_flags.z == 6.0f;
        }
        if (_1437)
        {
            _1438 = 1.0f - _1438;
        }
        _1354 = _1438;
    }
    else
    {
        _1354 = 1.0f;
    }
    float4 _1369 = _1353;
    float3 _1384 = (_1369.xyz * _1638.xyz) + ((_1369.w.xxx - _1369.xyz) * _1639);
    float4 _1676 = _1369;
    _1676.x = _1384.x;
    _1676.y = _1384.y;
    _1676.z = _1384.z;
    float4 _1393 = _1676 * _1638.w;
    _1353 = _1393;
    float4 _1355 = (_1393 * _1354) * float4(draw_tint.xyz * draw_tint.w, draw_tint.w);
    bool _1356;
    if (draw_sources.w != 0.0f)
    {
        _1356 = _1355.w > 0.0f;
    }
    else
    {
        _1356 = false;
    }
    if (_1356)
    {
        float3 _1424 = clamp(_1355.xyz / _1355.w.xxx, 0.0f.xxx, 1.0f.xxx);
        float _1589 = _1424.x;
        float _1596;
        if (_1589 <= 0.003130800090730190277099609375f)
        {
            _1596 = 12.9200000762939453125f * _1589;
        }
        else
        {
            _1596 = (1.05499994754791259765625f * pow(_1589, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _1591 = _1424.y;
        float _1608;
        if (_1591 <= 0.003130800090730190277099609375f)
        {
            _1608 = 12.9200000762939453125f * _1591;
        }
        else
        {
            _1608 = (1.05499994754791259765625f * pow(_1591, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _1593 = _1424.z;
        float _1620;
        if (_1593 <= 0.003130800090730190277099609375f)
        {
            _1620 = 12.9200000762939453125f * _1593;
        }
        else
        {
            _1620 = (1.05499994754791259765625f * pow(_1593, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float4 _1426 = _1355;
        float3 _1428 = float3(_1596, _1608, _1620) * _1426.w;
        float4 _1682 = _1426;
        _1682.x = _1428.x;
        _1682.y = _1428.y;
        _1682.z = _1428.z;
        _1355 = _1682;
    }
    entryPointParam_taaFragment = _1355;
}

SPIRV_Cross_Output main(SPIRV_Cross_Input stage_input)
{
    input_texcoord = stage_input.input_texcoord;
    input_maskcoord = stage_input.input_maskcoord;
    input_lightColor = stage_input.input_lightColor;
    input_darkColor = stage_input.input_darkColor;
    frag_main();
    SPIRV_Cross_Output stage_output;
    stage_output.entryPointParam_taaFragment = entryPointParam_taaFragment;
    return stage_output;
}
