cbuffer Draw2D_std140 : register(b2, space0)
{
    column_major float4x4 draw_transform : packoffset(c0);
    float4 draw_region : packoffset(c4);
    float4 draw_tint : packoffset(c5);
    float4 draw_flags : packoffset(c6);
    float4 draw_sources : packoffset(c7);
    float4 draw_target : packoffset(c8);
};

cbuffer UpscaleParams_std140 : register(b4, space0)
{
    float upscale_sharpness : packoffset(c0);
    float upscale_mode : packoffset(c0.y);
};

Texture2D<float4> image : register(t0, space0);
SamplerState _image_sampler : register(s0, space0);
Texture2D<float4> maskImage : register(t1, space0);
SamplerState _maskImage_sampler : register(s1, space0);

static float2 input_texcoord;
static float2 input_maskcoord;
static float4 input_lightColor;
static float3 input_darkColor;
static float4 entryPointParam_upscaleFragment;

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
    float4 entryPointParam_upscaleFragment : SV_Target0;
};

uint2 spvTextureSize(Texture2D<float4> Tex, uint Level, out uint Param)
{
    uint2 ret;
    Tex.GetDimensions(Level, ret.x, ret.y, Param);
    return ret;
}

void frag_main()
{
    float2 _664;
    if (draw_sources.x != 0.0f)
    {
        _664 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
    }
    else
    {
        _664 = input_texcoord;
    }
    float4 _688 = image.Sample(_image_sampler, _664);
    if (!(draw_flags.y != 0.0f))
    {
        float4 _693 = _688;
        float3 _697 = _693.xyz * _693.w;
        float4 _1535 = _693;
        _1535.x = _697.x;
        _1535.y = _697.y;
        _1535.z = _697.z;
        _688 = _1535;
    }
    float4 _707;
    do
    {
        float _715 = clamp(upscale_sharpness, 0.0f, 1.0f);
        if (upscale_mode < 0.5f)
        {
            _707 = _688;
            break;
        }
        uint _871_dummy_parameter;
        float2 _722 = float2(uint2(spvTextureSize(image, uint(0), _871_dummy_parameter)));
        float2 _724 = 1.0f.xx / _722;
        float2 _727 = (input_texcoord * _722) - 0.5f.xx;
        float2 _728 = floor(_727);
        float2 _729 = _727 - _728;
        float2 _732 = clamp((_728 + 0.5f.xx) * _724, 0.0f.xx, 1.0f.xx);
        float2 _877;
        if (draw_sources.x != 0.0f)
        {
            _877 = float2(_732.x, 1.0f - _732.y);
        }
        else
        {
            _877 = _732;
        }
        bool _900 = draw_flags.y != 0.0f;
        float4 _901 = image.Sample(_image_sampler, _877);
        if (!_900)
        {
            float4 _906 = _901;
            float3 _910 = _906.xyz * _906.w;
            float4 _1541 = _906;
            _1541.x = _910.x;
            _1541.y = _910.y;
            _1541.z = _910.z;
            _901 = _1541;
        }
        float2 _738 = clamp((_728 + float2(1.5f, 0.5f)) * _724, 0.0f.xx, 1.0f.xx);
        float2 _919;
        if (draw_sources.x != 0.0f)
        {
            _919 = float2(_738.x, 1.0f - _738.y);
        }
        else
        {
            _919 = _738;
        }
        float4 _937 = image.Sample(_image_sampler, _919);
        if (!_900)
        {
            float4 _942 = _937;
            float3 _946 = _942.xyz * _942.w;
            float4 _1547 = _942;
            _1547.x = _946.x;
            _1547.y = _946.y;
            _1547.z = _946.z;
            _937 = _1547;
        }
        float2 _743 = clamp((_728 + float2(0.5f, 1.5f)) * _724, 0.0f.xx, 1.0f.xx);
        float2 _955;
        if (draw_sources.x != 0.0f)
        {
            _955 = float2(_743.x, 1.0f - _743.y);
        }
        else
        {
            _955 = _743;
        }
        float4 _973 = image.Sample(_image_sampler, _955);
        if (!_900)
        {
            float4 _978 = _973;
            float3 _982 = _978.xyz * _978.w;
            float4 _1553 = _978;
            _1553.x = _982.x;
            _1553.y = _982.y;
            _1553.z = _982.z;
            _973 = _1553;
        }
        float2 _748 = clamp((_728 + 1.5f.xx) * _724, 0.0f.xx, 1.0f.xx);
        float2 _991;
        if (draw_sources.x != 0.0f)
        {
            _991 = float2(_748.x, 1.0f - _748.y);
        }
        else
        {
            _991 = _748;
        }
        float4 _1009 = image.Sample(_image_sampler, _991);
        if (!_900)
        {
            float4 _1014 = _1009;
            float3 _1018 = _1014.xyz * _1014.w;
            float4 _1559 = _1014;
            _1559.x = _1018.x;
            _1559.y = _1018.y;
            _1559.z = _1018.z;
            _1009 = _1559;
        }
        float2 _753 = clamp((_728 + float2(0.5f, -0.5f)) * _724, 0.0f.xx, 1.0f.xx);
        float2 _1027;
        if (draw_sources.x != 0.0f)
        {
            _1027 = float2(_753.x, 1.0f - _753.y);
        }
        else
        {
            _1027 = _753;
        }
        float4 _1045 = image.Sample(_image_sampler, _1027);
        if (!_900)
        {
            float4 _1050 = _1045;
            float3 _1054 = _1050.xyz * _1050.w;
            float4 _1565 = _1050;
            _1565.x = _1054.x;
            _1565.y = _1054.y;
            _1565.z = _1054.z;
            _1045 = _1565;
        }
        float2 _758 = clamp((_728 + float2(0.5f, 2.5f)) * _724, 0.0f.xx, 1.0f.xx);
        float2 _1063;
        if (draw_sources.x != 0.0f)
        {
            _1063 = float2(_758.x, 1.0f - _758.y);
        }
        else
        {
            _1063 = _758;
        }
        float4 _1081 = image.Sample(_image_sampler, _1063);
        if (!_900)
        {
            float4 _1086 = _1081;
            float3 _1090 = _1086.xyz * _1086.w;
            float4 _1571 = _1086;
            _1571.x = _1090.x;
            _1571.y = _1090.y;
            _1571.z = _1090.z;
            _1081 = _1571;
        }
        float2 _763 = clamp((_728 + float2(-0.5f, 0.5f)) * _724, 0.0f.xx, 1.0f.xx);
        float2 _1099;
        if (draw_sources.x != 0.0f)
        {
            _1099 = float2(_763.x, 1.0f - _763.y);
        }
        else
        {
            _1099 = _763;
        }
        float4 _1117 = image.Sample(_image_sampler, _1099);
        if (!_900)
        {
            float4 _1122 = _1117;
            float3 _1126 = _1122.xyz * _1122.w;
            float4 _1577 = _1122;
            _1577.x = _1126.x;
            _1577.y = _1126.y;
            _1577.z = _1126.z;
            _1117 = _1577;
        }
        float2 _768 = clamp((_728 + float2(2.5f, 0.5f)) * _724, 0.0f.xx, 1.0f.xx);
        float2 _1135;
        if (draw_sources.x != 0.0f)
        {
            _1135 = float2(_768.x, 1.0f - _768.y);
        }
        else
        {
            _1135 = _768;
        }
        float4 _1153 = image.Sample(_image_sampler, _1135);
        if (!_900)
        {
            float4 _1158 = _1153;
            float3 _1162 = _1158.xyz * _1158.w;
            float4 _1583 = _1158;
            _1583.x = _1162.x;
            _1583.y = _1162.y;
            _1583.z = _1162.z;
            _1153 = _1583;
        }
        float _781 = abs(dot(_937.xyz - _1117.xyz, float3(0.2989999949932098388671875f, 0.58700001239776611328125f, 0.114000000059604644775390625f))) + abs(dot(_1153.xyz - _901.xyz, float3(0.2989999949932098388671875f, 0.58700001239776611328125f, 0.114000000059604644775390625f)));
        float _791 = abs(dot(_973.xyz - _1045.xyz, float3(0.2989999949932098388671875f, 0.58700001239776611328125f, 0.114000000059604644775390625f))) + abs(dot(_1081.xyz - _901.xyz, float3(0.2989999949932098388671875f, 0.58700001239776611328125f, 0.114000000059604644775390625f)));
        float2 _708;
        if (_781 > _791)
        {
            _708 = float2(0.0f, 1.0f);
        }
        else
        {
            _708 = float2(1.0f, 0.0f);
        }
        float2 _806 = (_729 * _729) * (3.0f.xx - (_729 * 2.0f));
        float4 _808 = _806.x.xxxx;
        float4 _816 = min(min(_901, _937), min(_973, _1009));
        float4 _819 = max(max(_901, _937), max(_973, _1009));
        float2 _822 = (_708 * _724) * 0.5f;
        float2 _824 = clamp(input_texcoord - _822, 0.0f.xx, 1.0f.xx);
        float2 _1171;
        if (draw_sources.x != 0.0f)
        {
            _1171 = float2(_824.x, 1.0f - _824.y);
        }
        else
        {
            _1171 = _824;
        }
        float4 _1189 = image.Sample(_image_sampler, _1171);
        if (!_900)
        {
            float4 _1194 = _1189;
            float3 _1198 = _1194.xyz * _1194.w;
            float4 _1589 = _1194;
            _1589.x = _1198.x;
            _1589.y = _1198.y;
            _1589.z = _1198.z;
            _1189 = _1589;
        }
        float2 _828 = clamp(input_texcoord + _822, 0.0f.xx, 1.0f.xx);
        float2 _1207;
        if (draw_sources.x != 0.0f)
        {
            _1207 = float2(_828.x, 1.0f - _828.y);
        }
        else
        {
            _1207 = _828;
        }
        float4 _1225 = image.Sample(_image_sampler, _1207);
        if (!_900)
        {
            float4 _1230 = _1225;
            float3 _1234 = _1230.xyz * _1230.w;
            float4 _1595 = _1230;
            _1595.x = _1234.x;
            _1595.y = _1234.y;
            _1595.z = _1234.z;
            _1225 = _1595;
        }
        float4 _709 = clamp(lerp(lerp(lerp(_901, _937, _808), lerp(_973, _1009, _808), _806.y.xxxx), (_1189 + _1225) * 0.5f, (clamp(abs(_781 - _791) / max(_781 + _791, 9.9999997473787516355514526367188e-05f), 0.0f, 1.0f) * 0.25f).xxxx), _816, _819);
        if (_715 > 0.0f)
        {
            float4 _843 = _709;
            float3 _853 = clamp(_843.xyz + ((_843.xyz - ((((_1045.xyz + _1081.xyz) + _1117.xyz) + _1153.xyz) * 0.25f)) * (_715 * 0.85000002384185791015625f)), _816.xyz, _819.xyz);
            float4 _1601 = _843;
            _1601.x = _853.x;
            _1601.y = _853.y;
            _1601.z = _853.z;
            _709 = _1601;
        }
        _707 = _709;
        break;
    } while(false);
    float2 _1527 = input_maskcoord;
    float4 _1528 = input_lightColor;
    float3 _1529 = input_darkColor;
    float4 _1243 = _707;
    float _1244;
    if (draw_flags.z != 0.0f)
    {
        float2 _1393;
        if (draw_sources.y != 0.0f)
        {
            _1393 = float2(_1527.x, 1.0f - _1527.y);
        }
        else
        {
            _1393 = _1527;
        }
        float4 _1414 = maskImage.Sample(_maskImage_sampler, _1393);
        if (!(draw_flags.w != 0.0f))
        {
            float4 _1419 = _1414;
            float3 _1423 = _1419.xyz * _1419.w;
            float4 _1607 = _1419;
            _1607.x = _1423.x;
            _1607.y = _1423.y;
            _1607.z = _1423.z;
            _1414 = _1607;
        }
        bool _1327;
        if (draw_flags.z == 2.0f)
        {
            _1327 = true;
        }
        else
        {
            _1327 = draw_flags.z == 4.0f;
        }
        float _1328;
        if (_1327)
        {
            _1328 = dot(_1414.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
        }
        else
        {
            _1328 = _1414.w;
        }
        if (draw_flags.z == 5.0f)
        {
            _1327 = true;
        }
        else
        {
            _1327 = draw_flags.z == 6.0f;
        }
        if (_1327)
        {
            float3 _1329;
            if (_1414.w > 0.0f)
            {
                _1329 = clamp(_1414.xyz / _1414.w.xxx, 0.0f.xxx, 1.0f.xxx);
            }
            else
            {
                _1329 = 0.0f.xxx;
            }
            float _1441;
            if (_1329.x <= 0.003130800090730190277099609375f)
            {
                _1441 = 12.9200000762939453125f * _1329.x;
            }
            else
            {
                _1441 = (1.05499994754791259765625f * pow(_1329.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _1453;
            if (_1329.y <= 0.003130800090730190277099609375f)
            {
                _1453 = 12.9200000762939453125f * _1329.y;
            }
            else
            {
                _1453 = (1.05499994754791259765625f * pow(_1329.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _1465;
            if (_1329.z <= 0.003130800090730190277099609375f)
            {
                _1465 = 12.9200000762939453125f * _1329.z;
            }
            else
            {
                _1465 = (1.05499994754791259765625f * pow(_1329.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            _1328 = dot(float3(_1441, _1453, _1465), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _1414.w;
        }
        if (draw_flags.z == 3.0f)
        {
            _1327 = true;
        }
        else
        {
            _1327 = draw_flags.z == 4.0f;
        }
        if (_1327)
        {
            _1327 = true;
        }
        else
        {
            _1327 = draw_flags.z == 6.0f;
        }
        if (_1327)
        {
            _1328 = 1.0f - _1328;
        }
        _1244 = _1328;
    }
    else
    {
        _1244 = 1.0f;
    }
    float4 _1259 = _1243;
    float3 _1274 = (_1259.xyz * _1528.xyz) + ((_1259.w.xxx - _1259.xyz) * _1529);
    float4 _1613 = _1259;
    _1613.x = _1274.x;
    _1613.y = _1274.y;
    _1613.z = _1274.z;
    float4 _1283 = _1613 * _1528.w;
    _1243 = _1283;
    float4 _1245 = (_1283 * _1244) * float4(draw_tint.xyz * draw_tint.w, draw_tint.w);
    bool _1246;
    if (draw_sources.w != 0.0f)
    {
        _1246 = _1245.w > 0.0f;
    }
    else
    {
        _1246 = false;
    }
    if (_1246)
    {
        float3 _1314 = clamp(_1245.xyz / _1245.w.xxx, 0.0f.xxx, 1.0f.xxx);
        float _1479 = _1314.x;
        float _1486;
        if (_1479 <= 0.003130800090730190277099609375f)
        {
            _1486 = 12.9200000762939453125f * _1479;
        }
        else
        {
            _1486 = (1.05499994754791259765625f * pow(_1479, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _1481 = _1314.y;
        float _1498;
        if (_1481 <= 0.003130800090730190277099609375f)
        {
            _1498 = 12.9200000762939453125f * _1481;
        }
        else
        {
            _1498 = (1.05499994754791259765625f * pow(_1481, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _1483 = _1314.z;
        float _1510;
        if (_1483 <= 0.003130800090730190277099609375f)
        {
            _1510 = 12.9200000762939453125f * _1483;
        }
        else
        {
            _1510 = (1.05499994754791259765625f * pow(_1483, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float4 _1316 = _1245;
        float3 _1318 = float3(_1486, _1498, _1510) * _1316.w;
        float4 _1619 = _1316;
        _1619.x = _1318.x;
        _1619.y = _1318.y;
        _1619.z = _1318.z;
        _1245 = _1619;
    }
    entryPointParam_upscaleFragment = _1245;
}

SPIRV_Cross_Output main(SPIRV_Cross_Input stage_input)
{
    input_texcoord = stage_input.input_texcoord;
    input_maskcoord = stage_input.input_maskcoord;
    input_lightColor = stage_input.input_lightColor;
    input_darkColor = stage_input.input_darkColor;
    frag_main();
    SPIRV_Cross_Output stage_output;
    stage_output.entryPointParam_upscaleFragment = entryPointParam_upscaleFragment;
    return stage_output;
}
