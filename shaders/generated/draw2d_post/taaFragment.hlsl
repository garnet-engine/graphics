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
    float2 taa_motion : packoffset(c1);
};

Texture2D<float4> image : register(t0, space0);
SamplerState _image_sampler : register(s0, space0);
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
    float2 _856;
    if (draw_sources.x != 0.0f)
    {
        _856 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
    }
    else
    {
        _856 = input_texcoord;
    }
    float4 _880 = image.Sample(_image_sampler, _856);
    if (!(draw_flags.y != 0.0f))
    {
        float4 _885 = _880;
        float3 _889 = _885.xyz * _885.w;
        float4 _1583 = _885;
        _1583.x = _889.x;
        _1583.y = _889.y;
        _1583.z = _889.z;
        _880 = _1583;
    }
    float _926 = clamp(taa_sharpening, 0.0f, 1.0f);
    uint _1146_dummy_parameter;
    float2 _930 = 1.0f.xx / float2(uint2(spvTextureSize(image, uint(0), _1146_dummy_parameter)));
    float3 _898;
    if (_880.w > 0.0f)
    {
        _898 = _880.xyz / _880.w.xxx;
    }
    else
    {
        _898 = 0.0f.xxx;
    }
    float3 _899 = 0.0f.xxx;
    float3 _900 = 0.0f.xxx;
    float3 _901 = 0.0f.xxx;
    float3 _902 = 0.0f.xxx;
    int _905 = -1;
    float3 _903 = 0.0f.xxx;
    float3 _904 = 0.0f.xxx;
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
            float2 _966 = clamp(input_texcoord + (float2(float(_911), float(_905)) * _930), 0.0f.xx, 1.0f.xx);
            if (draw_sources.x != 0.0f)
            {
                _1152 = float2(_966.x, 1.0f - _966.y);
            }
            else
            {
                _1152 = _966;
            }
            float4 _1176 = image.Sample(_image_sampler, _1152);
            if (!(draw_flags.y != 0.0f))
            {
                float4 _1181 = _1176;
                float3 _1185 = _1181.xyz * _1181.w;
                float4 _1589 = _1181;
                _1589.x = _1185.x;
                _1589.y = _1185.y;
                _1589.z = _1185.z;
                _1176 = _1589;
            }
            if (_1176.w > 0.0f)
            {
                _912 = _1176.xyz / _1176.w.xxx;
            }
            else
            {
                _912 = 0.0f.xxx;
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
            float _1199 = 0.5f * _912.y;
            float _1202 = 0.25f * _912.z;
            float3 _1210 = float3(((0.25f * _912.x) + _1199) + _1202, 0.5f * (_912.x - _912.z), (((-0.25f) * _912.x) + _1199) - _1202);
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
    float3 _1045 = _903 * 0.111111111938953399658203125f.xxx;
    float3 _1053 = sqrt(max((_904 * 0.111111111938953399658203125f.xxx) - (0.012345679104328155517578125f.xxx * (_903 * _903)), 0.0f.xxx)) * max(taa_varianceGamma, 0.25f);
    float2 _1058 = input_texcoord - taa_motion;
    float _1059 = _1058.x;
    if (_1059 >= 0.0f)
    {
        _907 = _1059 <= 1.0f;
    }
    else
    {
        _907 = false;
    }
    if (_907)
    {
        _907 = _1058.y >= 0.0f;
    }
    else
    {
        _907 = false;
    }
    if (_907)
    {
        _907 = _1058.y <= 1.0f;
    }
    else
    {
        _907 = false;
    }
    if (_907)
    {
        float2 _1217;
        if (draw_sources.y != 0.0f)
        {
            _1217 = float2(_1058.x, 1.0f - _1058.y);
        }
        else
        {
            _1217 = _1058;
        }
        float4 _1238 = maskImage.Sample(_maskImage_sampler, _1217);
        if (!(draw_flags.w != 0.0f))
        {
            float4 _1243 = _1238;
            float3 _1247 = _1243.xyz * _1243.w;
            float4 _1595 = _1243;
            _1595.x = _1247.x;
            _1595.y = _1247.y;
            _1595.z = _1247.z;
            _1238 = _1595;
        }
        if (_1238.w > 0.0f)
        {
            float3 _1091 = _1238.xyz / _1238.w.xxx;
            float _1258 = _1091.x;
            float _1261 = 0.5f * _1091.y;
            float _1263 = _1091.z;
            float _1264 = 0.25f * _1263;
            float3 _1093 = clamp(float3(((0.25f * _1258) + _1261) + _1264, 0.5f * (_1258 - _1263), (((-0.25f) * _1258) + _1261) - _1264), _1045 - _1053, _1045 + _1053);
            float _1275 = _1093.x;
            float _1276 = _1093.z;
            float _1277 = _1275 - _1276;
            float _1278 = _1093.y;
            _906 = lerp(max(float3(_1277 + _1278, _1275 + _1276, _1277 - _1278), 0.0f.xxx), _898, clamp(taa_blendFactor, 0.00999999977648258209228515625f, 1.0f).xxx);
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
    if (_926 > 0.0f)
    {
        _906 = clamp(_906 + ((_906 - ((((_899 + _900) + _901) + _902) * 0.25f)) * (_926 * 1.25f)), min(_898, min(min(_899, _900), min(_901, _902))), max(_898, max(max(_899, _900), max(_901, _902))));
    }
    float2 _1568 = input_maskcoord;
    float4 _1569 = input_lightColor;
    float3 _1570 = input_darkColor;
    float4 _1284 = float4(_906 * _880.w, _880.w);
    float _1285;
    if (draw_flags.z != 0.0f)
    {
        float2 _1434;
        if (draw_sources.y != 0.0f)
        {
            _1434 = float2(_1568.x, 1.0f - _1568.y);
        }
        else
        {
            _1434 = _1568;
        }
        float4 _1455 = maskImage.Sample(_maskImage_sampler, _1434);
        if (!(draw_flags.w != 0.0f))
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
        if (draw_flags.z == 2.0f)
        {
            _1368 = true;
        }
        else
        {
            _1368 = draw_flags.z == 4.0f;
        }
        float _1369;
        if (_1368)
        {
            _1369 = dot(_1455.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
        }
        else
        {
            _1369 = _1455.w;
        }
        if (draw_flags.z == 5.0f)
        {
            _1368 = true;
        }
        else
        {
            _1368 = draw_flags.z == 6.0f;
        }
        if (_1368)
        {
            float3 _1370;
            if (_1455.w > 0.0f)
            {
                _1370 = clamp(_1455.xyz / _1455.w.xxx, 0.0f.xxx, 1.0f.xxx);
            }
            else
            {
                _1370 = 0.0f.xxx;
            }
            float _1482;
            if (_1370.x <= 0.003130800090730190277099609375f)
            {
                _1482 = 12.9200000762939453125f * _1370.x;
            }
            else
            {
                _1482 = (1.05499994754791259765625f * pow(_1370.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _1494;
            if (_1370.y <= 0.003130800090730190277099609375f)
            {
                _1494 = 12.9200000762939453125f * _1370.y;
            }
            else
            {
                _1494 = (1.05499994754791259765625f * pow(_1370.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _1506;
            if (_1370.z <= 0.003130800090730190277099609375f)
            {
                _1506 = 12.9200000762939453125f * _1370.z;
            }
            else
            {
                _1506 = (1.05499994754791259765625f * pow(_1370.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            _1369 = dot(float3(_1482, _1494, _1506), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _1455.w;
        }
        if (draw_flags.z == 3.0f)
        {
            _1368 = true;
        }
        else
        {
            _1368 = draw_flags.z == 4.0f;
        }
        if (_1368)
        {
            _1368 = true;
        }
        else
        {
            _1368 = draw_flags.z == 6.0f;
        }
        if (_1368)
        {
            _1369 = 1.0f - _1369;
        }
        _1285 = _1369;
    }
    else
    {
        _1285 = 1.0f;
    }
    float4 _1300 = _1284;
    float3 _1315 = (_1300.xyz * _1569.xyz) + ((_1300.w.xxx - _1300.xyz) * _1570);
    float4 _1607 = _1300;
    _1607.x = _1315.x;
    _1607.y = _1315.y;
    _1607.z = _1315.z;
    float4 _1324 = _1607 * _1569.w;
    _1284 = _1324;
    float4 _1286 = (_1324 * _1285) * float4(draw_tint.xyz * draw_tint.w, draw_tint.w);
    bool _1287;
    if (draw_sources.w != 0.0f)
    {
        _1287 = _1286.w > 0.0f;
    }
    else
    {
        _1287 = false;
    }
    if (_1287)
    {
        float3 _1355 = clamp(_1286.xyz / _1286.w.xxx, 0.0f.xxx, 1.0f.xxx);
        float _1520 = _1355.x;
        float _1527;
        if (_1520 <= 0.003130800090730190277099609375f)
        {
            _1527 = 12.9200000762939453125f * _1520;
        }
        else
        {
            _1527 = (1.05499994754791259765625f * pow(_1520, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _1522 = _1355.y;
        float _1539;
        if (_1522 <= 0.003130800090730190277099609375f)
        {
            _1539 = 12.9200000762939453125f * _1522;
        }
        else
        {
            _1539 = (1.05499994754791259765625f * pow(_1522, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _1524 = _1355.z;
        float _1551;
        if (_1524 <= 0.003130800090730190277099609375f)
        {
            _1551 = 12.9200000762939453125f * _1524;
        }
        else
        {
            _1551 = (1.05499994754791259765625f * pow(_1524, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float4 _1357 = _1286;
        float3 _1359 = float3(_1527, _1539, _1551) * _1357.w;
        float4 _1613 = _1357;
        _1613.x = _1359.x;
        _1613.y = _1359.y;
        _1613.z = _1359.z;
        _1286 = _1613;
    }
    entryPointParam_taaFragment = _1286;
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
