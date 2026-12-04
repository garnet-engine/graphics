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
    float2 _674;
    if (draw_sources.x != 0.0f)
    {
        _674 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
    }
    else
    {
        _674 = input_texcoord;
    }
    float4 _698 = image.Sample(_image_sampler, _674);
    if (!(draw_flags.y != 0.0f))
    {
        float4 _703 = _698;
        float3 _707 = _703.xyz * _703.w;
        float4 _1196 = _703;
        _1196.x = _707.x;
        _1196.y = _707.y;
        _1196.z = _707.z;
        _698 = _1196;
    }
    float4 _717;
    do
    {
        if (_698.w <= 0.0f)
        {
            _717 = _698;
            break;
        }
        int _735 = clamp(int(lighting2d_lightCount + 0.5f), 0, 8);
        float2 _745 = float2(input_texcoord.x * lighting2d_viewport.x, input_texcoord.y * lighting2d_viewport.y);
        float3 _718;
        if (lighting2d_normalMap > 0.5f)
        {
            float2 _890;
            if (draw_sources.y != 0.0f)
            {
                _890 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
            }
            else
            {
                _890 = input_texcoord;
            }
            float3 _754 = (maskImage.Sample(_maskImage_sampler, _890).xyz * 2.0f) - 1.0f.xxx;
            _718 = normalize(float3(_754.xy, max(_754.z, 0.0500000007450580596923828125f)));
        }
        else
        {
            _718 = float3(0.0f, 0.0f, 1.0f);
        }
        int _720 = 0;
        float3 _719 = lighting2d_ambient;
        float3 _721;
        bool _722;
        float _723;
        for (;;)
        {
            bool _767_ladder_break = false;
            do
            {
                if (!(_720 < 8))
                {
                    _767_ladder_break = true;
                    break;
                }
                if (_720 >= _735)
                {
                    _767_ladder_break = true;
                    break;
                }
                if (lighting2d_lightShape.data[_720].w < (-1.5f))
                {
                    _721 = _719 + (lighting2d_lightColor.data[_720].xyz * (lighting2d_lightColor.data[_720].w * max(dot(_718, normalize(float3(-lighting2d_lightShape.data[_720].x, -lighting2d_lightShape.data[_720].y, max(lighting2d_lightPlacement.data[_720].w, 0.00999999977648258209228515625f)))), 0.0f)));
                }
                else
                {
                    float2 _813 = lighting2d_lightPlacement.data[_720].xy - _745;
                    float _814 = length(_813);
                    if (_814 >= lighting2d_lightPlacement.data[_720].z)
                    {
                        break;
                    }
                    float _821 = 1.0f - (_814 / max(lighting2d_lightPlacement.data[_720].z, 9.9999997473787516355514526367188e-05f));
                    float _822 = _821 * _821;
                    if (lighting2d_lightShape.data[_720].w <= 1.5f)
                    {
                        _722 = _814 > 9.9999997473787516355514526367188e-05f;
                    }
                    else
                    {
                        _722 = false;
                    }
                    if (_722)
                    {
                        float _841 = clamp((dot((_745 - lighting2d_lightPlacement.data[_720].xy) / _814.xx, normalize(lighting2d_lightShape.data[_720].xy)) - lighting2d_lightShape.data[_720].w) / max(lighting2d_lightShape.data[_720].z - lighting2d_lightShape.data[_720].w, 9.9999997473787516355514526367188e-05f), 0.0f, 1.0f);
                        _723 = _822 * ((_841 * _841) * (3.0f - (2.0f * _841)));
                    }
                    else
                    {
                        _723 = _822;
                    }
                    _721 = _719 + (lighting2d_lightColor.data[_720].xyz * ((lighting2d_lightColor.data[_720].w * _723) * max(dot(_718, normalize(float3(_813, max(lighting2d_lightPlacement.data[_720].w, 0.00999999977648258209228515625f)))), 0.0f)));
                }
                _719 = _721;
                break;
            } while(false);
            if (_767_ladder_break)
            {
                break;
            }
            _720++;
            continue;
        }
        _717 = float4(((_698.xyz / _698.w.xxx) * _719) * _698.w, _698.w);
        break;
    } while(false);
    float2 _1189 = input_maskcoord;
    float4 _1190 = input_lightColor;
    float3 _1191 = input_darkColor;
    float4 _905 = _717;
    float _906;
    if (draw_flags.z != 0.0f)
    {
        float2 _1055;
        if (draw_sources.y != 0.0f)
        {
            _1055 = float2(_1189.x, 1.0f - _1189.y);
        }
        else
        {
            _1055 = _1189;
        }
        float4 _1076 = maskImage.Sample(_maskImage_sampler, _1055);
        if (!(draw_flags.w != 0.0f))
        {
            float4 _1081 = _1076;
            float3 _1085 = _1081.xyz * _1081.w;
            float4 _1202 = _1081;
            _1202.x = _1085.x;
            _1202.y = _1085.y;
            _1202.z = _1085.z;
            _1076 = _1202;
        }
        bool _989;
        if (draw_flags.z == 2.0f)
        {
            _989 = true;
        }
        else
        {
            _989 = draw_flags.z == 4.0f;
        }
        float _990;
        if (_989)
        {
            _990 = dot(_1076.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
        }
        else
        {
            _990 = _1076.w;
        }
        if (draw_flags.z == 5.0f)
        {
            _989 = true;
        }
        else
        {
            _989 = draw_flags.z == 6.0f;
        }
        if (_989)
        {
            float3 _991;
            if (_1076.w > 0.0f)
            {
                _991 = clamp(_1076.xyz / _1076.w.xxx, 0.0f.xxx, 1.0f.xxx);
            }
            else
            {
                _991 = 0.0f.xxx;
            }
            float _1103;
            if (_991.x <= 0.003130800090730190277099609375f)
            {
                _1103 = 12.9200000762939453125f * _991.x;
            }
            else
            {
                _1103 = (1.05499994754791259765625f * pow(_991.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _1115;
            if (_991.y <= 0.003130800090730190277099609375f)
            {
                _1115 = 12.9200000762939453125f * _991.y;
            }
            else
            {
                _1115 = (1.05499994754791259765625f * pow(_991.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _1127;
            if (_991.z <= 0.003130800090730190277099609375f)
            {
                _1127 = 12.9200000762939453125f * _991.z;
            }
            else
            {
                _1127 = (1.05499994754791259765625f * pow(_991.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            _990 = dot(float3(_1103, _1115, _1127), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _1076.w;
        }
        if (draw_flags.z == 3.0f)
        {
            _989 = true;
        }
        else
        {
            _989 = draw_flags.z == 4.0f;
        }
        if (_989)
        {
            _989 = true;
        }
        else
        {
            _989 = draw_flags.z == 6.0f;
        }
        if (_989)
        {
            _990 = 1.0f - _990;
        }
        _906 = _990;
    }
    else
    {
        _906 = 1.0f;
    }
    float4 _921 = _905;
    float3 _936 = (_921.xyz * _1190.xyz) + ((_921.w.xxx - _921.xyz) * _1191);
    float4 _1208 = _921;
    _1208.x = _936.x;
    _1208.y = _936.y;
    _1208.z = _936.z;
    float4 _945 = _1208 * _1190.w;
    _905 = _945;
    float4 _907 = (_945 * _906) * float4(draw_tint.xyz * draw_tint.w, draw_tint.w);
    bool _908;
    if (draw_sources.w != 0.0f)
    {
        _908 = _907.w > 0.0f;
    }
    else
    {
        _908 = false;
    }
    if (_908)
    {
        float3 _976 = clamp(_907.xyz / _907.w.xxx, 0.0f.xxx, 1.0f.xxx);
        float _1141 = _976.x;
        float _1148;
        if (_1141 <= 0.003130800090730190277099609375f)
        {
            _1148 = 12.9200000762939453125f * _1141;
        }
        else
        {
            _1148 = (1.05499994754791259765625f * pow(_1141, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _1143 = _976.y;
        float _1160;
        if (_1143 <= 0.003130800090730190277099609375f)
        {
            _1160 = 12.9200000762939453125f * _1143;
        }
        else
        {
            _1160 = (1.05499994754791259765625f * pow(_1143, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _1145 = _976.z;
        float _1172;
        if (_1145 <= 0.003130800090730190277099609375f)
        {
            _1172 = 12.9200000762939453125f * _1145;
        }
        else
        {
            _1172 = (1.05499994754791259765625f * pow(_1145, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float4 _978 = _907;
        float3 _980 = float3(_1148, _1160, _1172) * _978.w;
        float4 _1214 = _978;
        _1214.x = _980.x;
        _1214.y = _980.y;
        _1214.z = _980.z;
        _907 = _1214;
    }
    entryPointParam_lighting2dFragment = _907;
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
