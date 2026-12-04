struct _Array_std140_vector_float_4_35
{
    float4 data[35];
};

struct _Array_std140_vector_float_4_8
{
    float4 data[8];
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

cbuffer Lighting2DParams_std140 : register(b4, space0)
{
    float lighting2d_lightCount : packoffset(c0);
    float2 lighting2d_viewport : packoffset(c0.z);
    float lighting2d_normalMap : packoffset(c1);
    float3 lighting2d_ambient : packoffset(c2);
    _Array_std140_vector_float_4_8 lighting2d_lightPlacement : packoffset(c3);
    _Array_std140_vector_float_4_8 lighting2d_lightColor : packoffset(c11);
    _Array_std140_vector_float_4_8 lighting2d_lightShape : packoffset(c19);
};

Texture2D<float4> image : register(t0, space0);
SamplerState _image_sampler : register(s0, space0);
Texture2D<float4> maskImage : register(t1, space0);
SamplerState _maskImage_sampler : register(s1, space0);

static float2 input_texcoord;
static float2 input_maskcoord;
static float4 input_lightColor;
static float3 input_darkColor;
static float4 entryPointParam_lighting2dFragment;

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
    float4 entryPointParam_lighting2dFragment : SV_Target0;
};

void frag_main()
{
    float2 _677;
    if (draw_sources.x != 0.0f)
    {
        _677 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
    }
    else
    {
        _677 = input_texcoord;
    }
    float4 _701 = image.Sample(_image_sampler, _677);
    if (!(draw_flags.y != 0.0f))
    {
        float4 _706 = _701;
        float3 _710 = _706.xyz * _706.w;
        float4 _1199 = _706;
        _1199.x = _710.x;
        _1199.y = _710.y;
        _1199.z = _710.z;
        _701 = _1199;
    }
    float4 _720;
    do
    {
        if (_701.w <= 0.0f)
        {
            _720 = _701;
            break;
        }
        int _738 = clamp(int(lighting2d_lightCount + 0.5f), 0, 8);
        float2 _748 = float2(input_texcoord.x * lighting2d_viewport.x, input_texcoord.y * lighting2d_viewport.y);
        float3 _721;
        if (lighting2d_normalMap > 0.5f)
        {
            float2 _893;
            if (draw_sources.y != 0.0f)
            {
                _893 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
            }
            else
            {
                _893 = input_texcoord;
            }
            float3 _757 = (maskImage.Sample(_maskImage_sampler, _893).xyz * 2.0f) - 1.0f.xxx;
            _721 = normalize(float3(_757.xy, max(_757.z, 0.0500000007450580596923828125f)));
        }
        else
        {
            _721 = float3(0.0f, 0.0f, 1.0f);
        }
        int _723 = 0;
        float3 _722 = lighting2d_ambient;
        float3 _724;
        bool _725;
        float _726;
        for (;;)
        {
            bool _770_ladder_break = false;
            do
            {
                if (!(_723 < 8))
                {
                    _770_ladder_break = true;
                    break;
                }
                if (_723 >= _738)
                {
                    _770_ladder_break = true;
                    break;
                }
                if (lighting2d_lightShape.data[_723].w < (-1.5f))
                {
                    _724 = _722 + (lighting2d_lightColor.data[_723].xyz * (lighting2d_lightColor.data[_723].w * max(dot(_721, normalize(float3(-lighting2d_lightShape.data[_723].x, -lighting2d_lightShape.data[_723].y, max(lighting2d_lightPlacement.data[_723].w, 0.00999999977648258209228515625f)))), 0.0f)));
                }
                else
                {
                    float2 _816 = lighting2d_lightPlacement.data[_723].xy - _748;
                    float _817 = length(_816);
                    if (_817 >= lighting2d_lightPlacement.data[_723].z)
                    {
                        break;
                    }
                    float _824 = 1.0f - (_817 / max(lighting2d_lightPlacement.data[_723].z, 9.9999997473787516355514526367188e-05f));
                    float _825 = _824 * _824;
                    if (lighting2d_lightShape.data[_723].w <= 1.5f)
                    {
                        _725 = _817 > 9.9999997473787516355514526367188e-05f;
                    }
                    else
                    {
                        _725 = false;
                    }
                    if (_725)
                    {
                        float _844 = clamp((dot((_748 - lighting2d_lightPlacement.data[_723].xy) / _817.xx, normalize(lighting2d_lightShape.data[_723].xy)) - lighting2d_lightShape.data[_723].w) / max(lighting2d_lightShape.data[_723].z - lighting2d_lightShape.data[_723].w, 9.9999997473787516355514526367188e-05f), 0.0f, 1.0f);
                        _726 = _825 * ((_844 * _844) * (3.0f - (2.0f * _844)));
                    }
                    else
                    {
                        _726 = _825;
                    }
                    _724 = _722 + (lighting2d_lightColor.data[_723].xyz * ((lighting2d_lightColor.data[_723].w * _726) * max(dot(_721, normalize(float3(_816, max(lighting2d_lightPlacement.data[_723].w, 0.00999999977648258209228515625f)))), 0.0f)));
                }
                _722 = _724;
                break;
            } while(false);
            if (_770_ladder_break)
            {
                break;
            }
            _723++;
            continue;
        }
        _720 = float4(((_701.xyz / _701.w.xxx) * _722) * _701.w, _701.w);
        break;
    } while(false);
    float2 _1192 = input_maskcoord;
    float4 _1193 = input_lightColor;
    float3 _1194 = input_darkColor;
    float4 _908 = _720;
    float _909;
    if (draw_flags.z != 0.0f)
    {
        float2 _1058;
        if (draw_sources.y != 0.0f)
        {
            _1058 = float2(_1192.x, 1.0f - _1192.y);
        }
        else
        {
            _1058 = _1192;
        }
        float4 _1079 = maskImage.Sample(_maskImage_sampler, _1058);
        if (!(draw_flags.w != 0.0f))
        {
            float4 _1084 = _1079;
            float3 _1088 = _1084.xyz * _1084.w;
            float4 _1205 = _1084;
            _1205.x = _1088.x;
            _1205.y = _1088.y;
            _1205.z = _1088.z;
            _1079 = _1205;
        }
        bool _992;
        if (draw_flags.z == 2.0f)
        {
            _992 = true;
        }
        else
        {
            _992 = draw_flags.z == 4.0f;
        }
        float _993;
        if (_992)
        {
            _993 = dot(_1079.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
        }
        else
        {
            _993 = _1079.w;
        }
        if (draw_flags.z == 5.0f)
        {
            _992 = true;
        }
        else
        {
            _992 = draw_flags.z == 6.0f;
        }
        if (_992)
        {
            float3 _994;
            if (_1079.w > 0.0f)
            {
                _994 = clamp(_1079.xyz / _1079.w.xxx, 0.0f.xxx, 1.0f.xxx);
            }
            else
            {
                _994 = 0.0f.xxx;
            }
            float _1106;
            if (_994.x <= 0.003130800090730190277099609375f)
            {
                _1106 = 12.9200000762939453125f * _994.x;
            }
            else
            {
                _1106 = (1.05499994754791259765625f * pow(_994.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _1118;
            if (_994.y <= 0.003130800090730190277099609375f)
            {
                _1118 = 12.9200000762939453125f * _994.y;
            }
            else
            {
                _1118 = (1.05499994754791259765625f * pow(_994.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _1130;
            if (_994.z <= 0.003130800090730190277099609375f)
            {
                _1130 = 12.9200000762939453125f * _994.z;
            }
            else
            {
                _1130 = (1.05499994754791259765625f * pow(_994.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            _993 = dot(float3(_1106, _1118, _1130), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _1079.w;
        }
        if (draw_flags.z == 3.0f)
        {
            _992 = true;
        }
        else
        {
            _992 = draw_flags.z == 4.0f;
        }
        if (_992)
        {
            _992 = true;
        }
        else
        {
            _992 = draw_flags.z == 6.0f;
        }
        if (_992)
        {
            _993 = 1.0f - _993;
        }
        _909 = _993;
    }
    else
    {
        _909 = 1.0f;
    }
    float4 _924 = _908;
    float3 _939 = (_924.xyz * _1193.xyz) + ((_924.w.xxx - _924.xyz) * _1194);
    float4 _1211 = _924;
    _1211.x = _939.x;
    _1211.y = _939.y;
    _1211.z = _939.z;
    float4 _948 = _1211 * _1193.w;
    _908 = _948;
    float4 _910 = (_948 * _909) * float4(draw_tint.xyz * draw_tint.w, draw_tint.w);
    bool _911;
    if (draw_sources.w != 0.0f)
    {
        _911 = _910.w > 0.0f;
    }
    else
    {
        _911 = false;
    }
    if (_911)
    {
        float3 _979 = clamp(_910.xyz / _910.w.xxx, 0.0f.xxx, 1.0f.xxx);
        float _1144 = _979.x;
        float _1151;
        if (_1144 <= 0.003130800090730190277099609375f)
        {
            _1151 = 12.9200000762939453125f * _1144;
        }
        else
        {
            _1151 = (1.05499994754791259765625f * pow(_1144, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _1146 = _979.y;
        float _1163;
        if (_1146 <= 0.003130800090730190277099609375f)
        {
            _1163 = 12.9200000762939453125f * _1146;
        }
        else
        {
            _1163 = (1.05499994754791259765625f * pow(_1146, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _1148 = _979.z;
        float _1175;
        if (_1148 <= 0.003130800090730190277099609375f)
        {
            _1175 = 12.9200000762939453125f * _1148;
        }
        else
        {
            _1175 = (1.05499994754791259765625f * pow(_1148, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float4 _981 = _910;
        float3 _983 = float3(_1151, _1163, _1175) * _981.w;
        float4 _1217 = _981;
        _1217.x = _983.x;
        _1217.y = _983.y;
        _1217.z = _983.z;
        _910 = _1217;
    }
    entryPointParam_lighting2dFragment = _910;
}

SPIRV_Cross_Output main(SPIRV_Cross_Input stage_input)
{
    input_texcoord = stage_input.input_texcoord;
    input_maskcoord = stage_input.input_maskcoord;
    input_lightColor = stage_input.input_lightColor;
    input_darkColor = stage_input.input_darkColor;
    frag_main();
    SPIRV_Cross_Output stage_output;
    stage_output.entryPointParam_lighting2dFragment = entryPointParam_lighting2dFragment;
    return stage_output;
}
