struct _Array_std140_vector_float_4_35
{
    float4 data[35];
};

cbuffer Draw2D_std140 : register(b2, space0)
{
    column_major float4x4 draw_transform : packoffset(c0);
    float4 draw_region : packoffset(c4);
    float4 draw_tint : packoffset(c5);
    float4 draw_flags : packoffset(c6);
    float4 draw_sources : packoffset(c7);
    float4 draw_target : packoffset(c8);
    _Array_std140_vector_float_4_35 draw_g : packoffset(c9);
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
    float2 _859;
    if (draw_sources.x != 0.0f)
    {
        _859 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
    }
    else
    {
        _859 = input_texcoord;
    }
    float4 _883 = image.Sample(_image_sampler, _859);
    if (!(draw_flags.y != 0.0f))
    {
        float4 _888 = _883;
        float3 _892 = _888.xyz * _888.w;
        float4 _1586 = _888;
        _1586.x = _892.x;
        _1586.y = _892.y;
        _1586.z = _892.z;
        _883 = _1586;
    }
    float _929 = clamp(taa_sharpening, 0.0f, 1.0f);
    uint _1149_dummy_parameter;
    float2 _933 = 1.0f.xx / float2(uint2(spvTextureSize(image, uint(0), _1149_dummy_parameter)));
    float3 _901;
    if (_883.w > 0.0f)
    {
        _901 = _883.xyz / _883.w.xxx;
    }
    else
    {
        _901 = 0.0f.xxx;
    }
    float3 _902 = 0.0f.xxx;
    float3 _903 = 0.0f.xxx;
    float3 _904 = 0.0f.xxx;
    float3 _905 = 0.0f.xxx;
    int _908 = -1;
    float3 _906 = 0.0f.xxx;
    float3 _907 = 0.0f.xxx;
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
            float2 _969 = clamp(input_texcoord + (float2(float(_914), float(_908)) * _933), 0.0f.xx, 1.0f.xx);
            if (draw_sources.x != 0.0f)
            {
                _1155 = float2(_969.x, 1.0f - _969.y);
            }
            else
            {
                _1155 = _969;
            }
            float4 _1179 = image.Sample(_image_sampler, _1155);
            if (!(draw_flags.y != 0.0f))
            {
                float4 _1184 = _1179;
                float3 _1188 = _1184.xyz * _1184.w;
                float4 _1592 = _1184;
                _1592.x = _1188.x;
                _1592.y = _1188.y;
                _1592.z = _1188.z;
                _1179 = _1592;
            }
            if (_1179.w > 0.0f)
            {
                _915 = _1179.xyz / _1179.w.xxx;
            }
            else
            {
                _915 = 0.0f.xxx;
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
            float _1202 = 0.5f * _915.y;
            float _1205 = 0.25f * _915.z;
            float3 _1213 = float3(((0.25f * _915.x) + _1202) + _1205, 0.5f * (_915.x - _915.z), (((-0.25f) * _915.x) + _1202) - _1205);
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
    float3 _1048 = _906 * 0.111111111938953399658203125f.xxx;
    float3 _1056 = sqrt(max((_907 * 0.111111111938953399658203125f.xxx) - (0.012345679104328155517578125f.xxx * (_906 * _906)), 0.0f.xxx)) * max(taa_varianceGamma, 0.25f);
    float2 _1061 = input_texcoord - taa_motion;
    float _1062 = _1061.x;
    if (_1062 >= 0.0f)
    {
        _910 = _1062 <= 1.0f;
    }
    else
    {
        _910 = false;
    }
    if (_910)
    {
        _910 = _1061.y >= 0.0f;
    }
    else
    {
        _910 = false;
    }
    if (_910)
    {
        _910 = _1061.y <= 1.0f;
    }
    else
    {
        _910 = false;
    }
    if (_910)
    {
        float2 _1220;
        if (draw_sources.y != 0.0f)
        {
            _1220 = float2(_1061.x, 1.0f - _1061.y);
        }
        else
        {
            _1220 = _1061;
        }
        float4 _1241 = maskImage.Sample(_maskImage_sampler, _1220);
        if (!(draw_flags.w != 0.0f))
        {
            float4 _1246 = _1241;
            float3 _1250 = _1246.xyz * _1246.w;
            float4 _1598 = _1246;
            _1598.x = _1250.x;
            _1598.y = _1250.y;
            _1598.z = _1250.z;
            _1241 = _1598;
        }
        if (_1241.w > 0.0f)
        {
            float3 _1094 = _1241.xyz / _1241.w.xxx;
            float _1261 = _1094.x;
            float _1264 = 0.5f * _1094.y;
            float _1266 = _1094.z;
            float _1267 = 0.25f * _1266;
            float3 _1096 = clamp(float3(((0.25f * _1261) + _1264) + _1267, 0.5f * (_1261 - _1266), (((-0.25f) * _1261) + _1264) - _1267), _1048 - _1056, _1048 + _1056);
            float _1278 = _1096.x;
            float _1279 = _1096.z;
            float _1280 = _1278 - _1279;
            float _1281 = _1096.y;
            _909 = lerp(max(float3(_1280 + _1281, _1278 + _1279, _1280 - _1281), 0.0f.xxx), _901, clamp(taa_blendFactor, 0.00999999977648258209228515625f, 1.0f).xxx);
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
    if (_929 > 0.0f)
    {
        _909 = clamp(_909 + ((_909 - ((((_902 + _903) + _904) + _905) * 0.25f)) * (_929 * 1.25f)), min(_901, min(min(_902, _903), min(_904, _905))), max(_901, max(max(_902, _903), max(_904, _905))));
    }
    float2 _1571 = input_maskcoord;
    float4 _1572 = input_lightColor;
    float3 _1573 = input_darkColor;
    float4 _1287 = float4(_909 * _883.w, _883.w);
    float _1288;
    if (draw_flags.z != 0.0f)
    {
        float2 _1437;
        if (draw_sources.y != 0.0f)
        {
            _1437 = float2(_1571.x, 1.0f - _1571.y);
        }
        else
        {
            _1437 = _1571;
        }
        float4 _1458 = maskImage.Sample(_maskImage_sampler, _1437);
        if (!(draw_flags.w != 0.0f))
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
        if (draw_flags.z == 2.0f)
        {
            _1371 = true;
        }
        else
        {
            _1371 = draw_flags.z == 4.0f;
        }
        float _1372;
        if (_1371)
        {
            _1372 = dot(_1458.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
        }
        else
        {
            _1372 = _1458.w;
        }
        if (draw_flags.z == 5.0f)
        {
            _1371 = true;
        }
        else
        {
            _1371 = draw_flags.z == 6.0f;
        }
        if (_1371)
        {
            float3 _1373;
            if (_1458.w > 0.0f)
            {
                _1373 = clamp(_1458.xyz / _1458.w.xxx, 0.0f.xxx, 1.0f.xxx);
            }
            else
            {
                _1373 = 0.0f.xxx;
            }
            float _1485;
            if (_1373.x <= 0.003130800090730190277099609375f)
            {
                _1485 = 12.9200000762939453125f * _1373.x;
            }
            else
            {
                _1485 = (1.05499994754791259765625f * pow(_1373.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _1497;
            if (_1373.y <= 0.003130800090730190277099609375f)
            {
                _1497 = 12.9200000762939453125f * _1373.y;
            }
            else
            {
                _1497 = (1.05499994754791259765625f * pow(_1373.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _1509;
            if (_1373.z <= 0.003130800090730190277099609375f)
            {
                _1509 = 12.9200000762939453125f * _1373.z;
            }
            else
            {
                _1509 = (1.05499994754791259765625f * pow(_1373.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            _1372 = dot(float3(_1485, _1497, _1509), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _1458.w;
        }
        if (draw_flags.z == 3.0f)
        {
            _1371 = true;
        }
        else
        {
            _1371 = draw_flags.z == 4.0f;
        }
        if (_1371)
        {
            _1371 = true;
        }
        else
        {
            _1371 = draw_flags.z == 6.0f;
        }
        if (_1371)
        {
            _1372 = 1.0f - _1372;
        }
        _1288 = _1372;
    }
    else
    {
        _1288 = 1.0f;
    }
    float4 _1303 = _1287;
    float3 _1318 = (_1303.xyz * _1572.xyz) + ((_1303.w.xxx - _1303.xyz) * _1573);
    float4 _1610 = _1303;
    _1610.x = _1318.x;
    _1610.y = _1318.y;
    _1610.z = _1318.z;
    float4 _1327 = _1610 * _1572.w;
    _1287 = _1327;
    float4 _1289 = (_1327 * _1288) * float4(draw_tint.xyz * draw_tint.w, draw_tint.w);
    bool _1290;
    if (draw_sources.w != 0.0f)
    {
        _1290 = _1289.w > 0.0f;
    }
    else
    {
        _1290 = false;
    }
    if (_1290)
    {
        float3 _1358 = clamp(_1289.xyz / _1289.w.xxx, 0.0f.xxx, 1.0f.xxx);
        float _1523 = _1358.x;
        float _1530;
        if (_1523 <= 0.003130800090730190277099609375f)
        {
            _1530 = 12.9200000762939453125f * _1523;
        }
        else
        {
            _1530 = (1.05499994754791259765625f * pow(_1523, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _1525 = _1358.y;
        float _1542;
        if (_1525 <= 0.003130800090730190277099609375f)
        {
            _1542 = 12.9200000762939453125f * _1525;
        }
        else
        {
            _1542 = (1.05499994754791259765625f * pow(_1525, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _1527 = _1358.z;
        float _1554;
        if (_1527 <= 0.003130800090730190277099609375f)
        {
            _1554 = 12.9200000762939453125f * _1527;
        }
        else
        {
            _1554 = (1.05499994754791259765625f * pow(_1527, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float4 _1360 = _1289;
        float3 _1362 = float3(_1530, _1542, _1554) * _1360.w;
        float4 _1616 = _1360;
        _1616.x = _1362.x;
        _1616.y = _1362.y;
        _1616.z = _1362.z;
        _1289 = _1616;
    }
    entryPointParam_taaFragment = _1289;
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
