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
    float2 _675;
    if (draw_sources.x != 0.0f)
    {
        _675 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
    }
    else
    {
        _675 = input_texcoord;
    }
    float4 _699 = image.Sample(_image_sampler, _675);
    if (!(draw_flags.y != 0.0f))
    {
        float4 _704 = _699;
        float3 _708 = _704.xyz * _704.w;
        float4 _1551 = _704;
        _1551.x = _708.x;
        _1551.y = _708.y;
        _1551.z = _708.z;
        _699 = _1551;
    }
    float4 _718;
    do
    {
        float _726 = clamp(draw_g.data[29].y, 0.0f, 1.0f);
        if (draw_g.data[29].z < 0.5f)
        {
            _718 = _699;
            break;
        }
        uint _887_dummy_parameter;
        float2 _732 = float2(uint2(spvTextureSize(image, uint(0), _887_dummy_parameter)));
        float2 _734 = 1.0f.xx / _732;
        float2 _737 = (input_texcoord * _732) - 0.5f.xx;
        float2 _738 = floor(_737);
        float2 _739 = _737 - _738;
        float2 _742 = clamp((_738 + 0.5f.xx) * _734, 0.0f.xx, 1.0f.xx);
        float2 _893;
        if (draw_sources.x != 0.0f)
        {
            _893 = float2(_742.x, 1.0f - _742.y);
        }
        else
        {
            _893 = _742;
        }
        bool _916 = draw_flags.y != 0.0f;
        float4 _917 = image.Sample(_image_sampler, _893);
        if (!_916)
        {
            float4 _922 = _917;
            float3 _926 = _922.xyz * _922.w;
            float4 _1557 = _922;
            _1557.x = _926.x;
            _1557.y = _926.y;
            _1557.z = _926.z;
            _917 = _1557;
        }
        float2 _748 = clamp((_738 + float2(1.5f, 0.5f)) * _734, 0.0f.xx, 1.0f.xx);
        float2 _935;
        if (draw_sources.x != 0.0f)
        {
            _935 = float2(_748.x, 1.0f - _748.y);
        }
        else
        {
            _935 = _748;
        }
        float4 _953 = image.Sample(_image_sampler, _935);
        if (!_916)
        {
            float4 _958 = _953;
            float3 _962 = _958.xyz * _958.w;
            float4 _1563 = _958;
            _1563.x = _962.x;
            _1563.y = _962.y;
            _1563.z = _962.z;
            _953 = _1563;
        }
        float2 _753 = clamp((_738 + float2(0.5f, 1.5f)) * _734, 0.0f.xx, 1.0f.xx);
        float2 _971;
        if (draw_sources.x != 0.0f)
        {
            _971 = float2(_753.x, 1.0f - _753.y);
        }
        else
        {
            _971 = _753;
        }
        float4 _989 = image.Sample(_image_sampler, _971);
        if (!_916)
        {
            float4 _994 = _989;
            float3 _998 = _994.xyz * _994.w;
            float4 _1569 = _994;
            _1569.x = _998.x;
            _1569.y = _998.y;
            _1569.z = _998.z;
            _989 = _1569;
        }
        float2 _758 = clamp((_738 + 1.5f.xx) * _734, 0.0f.xx, 1.0f.xx);
        float2 _1007;
        if (draw_sources.x != 0.0f)
        {
            _1007 = float2(_758.x, 1.0f - _758.y);
        }
        else
        {
            _1007 = _758;
        }
        float4 _1025 = image.Sample(_image_sampler, _1007);
        if (!_916)
        {
            float4 _1030 = _1025;
            float3 _1034 = _1030.xyz * _1030.w;
            float4 _1575 = _1030;
            _1575.x = _1034.x;
            _1575.y = _1034.y;
            _1575.z = _1034.z;
            _1025 = _1575;
        }
        float2 _763 = clamp((_738 + float2(0.5f, -0.5f)) * _734, 0.0f.xx, 1.0f.xx);
        float2 _1043;
        if (draw_sources.x != 0.0f)
        {
            _1043 = float2(_763.x, 1.0f - _763.y);
        }
        else
        {
            _1043 = _763;
        }
        float4 _1061 = image.Sample(_image_sampler, _1043);
        if (!_916)
        {
            float4 _1066 = _1061;
            float3 _1070 = _1066.xyz * _1066.w;
            float4 _1581 = _1066;
            _1581.x = _1070.x;
            _1581.y = _1070.y;
            _1581.z = _1070.z;
            _1061 = _1581;
        }
        float2 _768 = clamp((_738 + float2(0.5f, 2.5f)) * _734, 0.0f.xx, 1.0f.xx);
        float2 _1079;
        if (draw_sources.x != 0.0f)
        {
            _1079 = float2(_768.x, 1.0f - _768.y);
        }
        else
        {
            _1079 = _768;
        }
        float4 _1097 = image.Sample(_image_sampler, _1079);
        if (!_916)
        {
            float4 _1102 = _1097;
            float3 _1106 = _1102.xyz * _1102.w;
            float4 _1587 = _1102;
            _1587.x = _1106.x;
            _1587.y = _1106.y;
            _1587.z = _1106.z;
            _1097 = _1587;
        }
        float2 _773 = clamp((_738 + float2(-0.5f, 0.5f)) * _734, 0.0f.xx, 1.0f.xx);
        float2 _1115;
        if (draw_sources.x != 0.0f)
        {
            _1115 = float2(_773.x, 1.0f - _773.y);
        }
        else
        {
            _1115 = _773;
        }
        float4 _1133 = image.Sample(_image_sampler, _1115);
        if (!_916)
        {
            float4 _1138 = _1133;
            float3 _1142 = _1138.xyz * _1138.w;
            float4 _1593 = _1138;
            _1593.x = _1142.x;
            _1593.y = _1142.y;
            _1593.z = _1142.z;
            _1133 = _1593;
        }
        float2 _778 = clamp((_738 + float2(2.5f, 0.5f)) * _734, 0.0f.xx, 1.0f.xx);
        float2 _1151;
        if (draw_sources.x != 0.0f)
        {
            _1151 = float2(_778.x, 1.0f - _778.y);
        }
        else
        {
            _1151 = _778;
        }
        float4 _1169 = image.Sample(_image_sampler, _1151);
        if (!_916)
        {
            float4 _1174 = _1169;
            float3 _1178 = _1174.xyz * _1174.w;
            float4 _1599 = _1174;
            _1599.x = _1178.x;
            _1599.y = _1178.y;
            _1599.z = _1178.z;
            _1169 = _1599;
        }
        float _791 = abs(dot(_953.xyz - _1133.xyz, float3(0.2989999949932098388671875f, 0.58700001239776611328125f, 0.114000000059604644775390625f))) + abs(dot(_1169.xyz - _917.xyz, float3(0.2989999949932098388671875f, 0.58700001239776611328125f, 0.114000000059604644775390625f)));
        float _801 = abs(dot(_989.xyz - _1061.xyz, float3(0.2989999949932098388671875f, 0.58700001239776611328125f, 0.114000000059604644775390625f))) + abs(dot(_1097.xyz - _917.xyz, float3(0.2989999949932098388671875f, 0.58700001239776611328125f, 0.114000000059604644775390625f)));
        float2 _719;
        if (_791 > _801)
        {
            _719 = float2(0.0f, 1.0f);
        }
        else
        {
            _719 = float2(1.0f, 0.0f);
        }
        float2 _816 = (_739 * _739) * (3.0f.xx - (_739 * 2.0f));
        float4 _818 = _816.x.xxxx;
        float4 _826 = min(min(_917, _953), min(_989, _1025));
        float4 _829 = max(max(_917, _953), max(_989, _1025));
        float2 _832 = (_719 * _734) * 0.5f;
        float2 _834 = clamp(input_texcoord - _832, 0.0f.xx, 1.0f.xx);
        float2 _1187;
        if (draw_sources.x != 0.0f)
        {
            _1187 = float2(_834.x, 1.0f - _834.y);
        }
        else
        {
            _1187 = _834;
        }
        float4 _1205 = image.Sample(_image_sampler, _1187);
        if (!_916)
        {
            float4 _1210 = _1205;
            float3 _1214 = _1210.xyz * _1210.w;
            float4 _1605 = _1210;
            _1605.x = _1214.x;
            _1605.y = _1214.y;
            _1605.z = _1214.z;
            _1205 = _1605;
        }
        float2 _838 = clamp(input_texcoord + _832, 0.0f.xx, 1.0f.xx);
        float2 _1223;
        if (draw_sources.x != 0.0f)
        {
            _1223 = float2(_838.x, 1.0f - _838.y);
        }
        else
        {
            _1223 = _838;
        }
        float4 _1241 = image.Sample(_image_sampler, _1223);
        if (!_916)
        {
            float4 _1246 = _1241;
            float3 _1250 = _1246.xyz * _1246.w;
            float4 _1611 = _1246;
            _1611.x = _1250.x;
            _1611.y = _1250.y;
            _1611.z = _1250.z;
            _1241 = _1611;
        }
        float4 _720 = clamp(lerp(lerp(lerp(_917, _953, _818), lerp(_989, _1025, _818), _816.y.xxxx), (_1205 + _1241) * 0.5f, (clamp(abs(_791 - _801) / max(_791 + _801, 9.9999997473787516355514526367188e-05f), 0.0f, 1.0f) * 0.25f).xxxx), _826, _829);
        if (_726 > 0.0f)
        {
            float4 _853 = _720;
            float3 _863 = clamp(_853.xyz + ((_853.xyz - ((((_1061.xyz + _1097.xyz) + _1133.xyz) + _1169.xyz) * 0.25f)) * (_726 * 0.85000002384185791015625f)), _826.xyz, _829.xyz);
            float4 _1617 = _853;
            _1617.x = _863.x;
            _1617.y = _863.y;
            _1617.z = _863.z;
            _720 = _1617;
        }
        _718 = _720;
        break;
    } while(false);
    float2 _1543 = input_maskcoord;
    float4 _1544 = input_lightColor;
    float3 _1545 = input_darkColor;
    float4 _1259 = _718;
    float _1260;
    if (draw_flags.z != 0.0f)
    {
        float2 _1409;
        if (draw_sources.y != 0.0f)
        {
            _1409 = float2(_1543.x, 1.0f - _1543.y);
        }
        else
        {
            _1409 = _1543;
        }
        float4 _1430 = maskImage.Sample(_maskImage_sampler, _1409);
        if (!(draw_flags.w != 0.0f))
        {
            float4 _1435 = _1430;
            float3 _1439 = _1435.xyz * _1435.w;
            float4 _1623 = _1435;
            _1623.x = _1439.x;
            _1623.y = _1439.y;
            _1623.z = _1439.z;
            _1430 = _1623;
        }
        bool _1343;
        if (draw_flags.z == 2.0f)
        {
            _1343 = true;
        }
        else
        {
            _1343 = draw_flags.z == 4.0f;
        }
        float _1344;
        if (_1343)
        {
            _1344 = dot(_1430.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
        }
        else
        {
            _1344 = _1430.w;
        }
        if (draw_flags.z == 5.0f)
        {
            _1343 = true;
        }
        else
        {
            _1343 = draw_flags.z == 6.0f;
        }
        if (_1343)
        {
            float3 _1345;
            if (_1430.w > 0.0f)
            {
                _1345 = clamp(_1430.xyz / _1430.w.xxx, 0.0f.xxx, 1.0f.xxx);
            }
            else
            {
                _1345 = 0.0f.xxx;
            }
            float _1457;
            if (_1345.x <= 0.003130800090730190277099609375f)
            {
                _1457 = 12.9200000762939453125f * _1345.x;
            }
            else
            {
                _1457 = (1.05499994754791259765625f * pow(_1345.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _1469;
            if (_1345.y <= 0.003130800090730190277099609375f)
            {
                _1469 = 12.9200000762939453125f * _1345.y;
            }
            else
            {
                _1469 = (1.05499994754791259765625f * pow(_1345.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _1481;
            if (_1345.z <= 0.003130800090730190277099609375f)
            {
                _1481 = 12.9200000762939453125f * _1345.z;
            }
            else
            {
                _1481 = (1.05499994754791259765625f * pow(_1345.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            _1344 = dot(float3(_1457, _1469, _1481), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _1430.w;
        }
        if (draw_flags.z == 3.0f)
        {
            _1343 = true;
        }
        else
        {
            _1343 = draw_flags.z == 4.0f;
        }
        if (_1343)
        {
            _1343 = true;
        }
        else
        {
            _1343 = draw_flags.z == 6.0f;
        }
        if (_1343)
        {
            _1344 = 1.0f - _1344;
        }
        _1260 = _1344;
    }
    else
    {
        _1260 = 1.0f;
    }
    float4 _1275 = _1259;
    float3 _1290 = (_1275.xyz * _1544.xyz) + ((_1275.w.xxx - _1275.xyz) * _1545);
    float4 _1629 = _1275;
    _1629.x = _1290.x;
    _1629.y = _1290.y;
    _1629.z = _1290.z;
    float4 _1299 = _1629 * _1544.w;
    _1259 = _1299;
    float4 _1261 = (_1299 * _1260) * float4(draw_tint.xyz * draw_tint.w, draw_tint.w);
    bool _1262;
    if (draw_sources.w != 0.0f)
    {
        _1262 = _1261.w > 0.0f;
    }
    else
    {
        _1262 = false;
    }
    if (_1262)
    {
        float3 _1330 = clamp(_1261.xyz / _1261.w.xxx, 0.0f.xxx, 1.0f.xxx);
        float _1495 = _1330.x;
        float _1502;
        if (_1495 <= 0.003130800090730190277099609375f)
        {
            _1502 = 12.9200000762939453125f * _1495;
        }
        else
        {
            _1502 = (1.05499994754791259765625f * pow(_1495, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _1497 = _1330.y;
        float _1514;
        if (_1497 <= 0.003130800090730190277099609375f)
        {
            _1514 = 12.9200000762939453125f * _1497;
        }
        else
        {
            _1514 = (1.05499994754791259765625f * pow(_1497, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _1499 = _1330.z;
        float _1526;
        if (_1499 <= 0.003130800090730190277099609375f)
        {
            _1526 = 12.9200000762939453125f * _1499;
        }
        else
        {
            _1526 = (1.05499994754791259765625f * pow(_1499, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float4 _1332 = _1261;
        float3 _1334 = float3(_1502, _1514, _1526) * _1332.w;
        float4 _1635 = _1332;
        _1635.x = _1334.x;
        _1635.y = _1334.y;
        _1635.z = _1334.z;
        _1261 = _1635;
    }
    entryPointParam_upscaleFragment = _1261;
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
