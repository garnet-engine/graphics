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
    float2 _669;
    if (draw_sources.x != 0.0f)
    {
        _669 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
    }
    else
    {
        _669 = input_texcoord;
    }
    float4 _693 = image.Sample(_image_sampler, _669);
    if (!(draw_flags.y != 0.0f))
    {
        float4 _698 = _693;
        float3 _702 = _698.xyz * _698.w;
        float4 _1210 = _698;
        _1210.x = _702.x;
        _1210.y = _702.y;
        _1210.z = _702.z;
        _693 = _1210;
    }
    float4 _712;
    do
    {
        if (_693.w <= 0.0f)
        {
            _712 = _693;
            break;
        }
        int _730 = clamp(int(draw_g.data[29].y + 0.5f), 0, 8);
        float2 _738 = float2(input_texcoord.x * draw_g.data[29].z, input_texcoord.y * draw_g.data[30].w);
        float3 _713;
        if (draw_g.data[29].w > 0.5f)
        {
            float2 _886;
            if (draw_sources.y != 0.0f)
            {
                _886 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
            }
            else
            {
                _886 = input_texcoord;
            }
            float3 _746 = (maskImage.Sample(_maskImage_sampler, _886).xyz * 2.0f) - 1.0f.xxx;
            _713 = normalize(float3(_746.xy, max(_746.z, 0.0500000007450580596923828125f)));
        }
        else
        {
            _713 = float3(0.0f, 0.0f, 1.0f);
        }
        int _715 = 0;
        float3 _714 = draw_g.data[30].xyz;
        float3 _716;
        bool _717;
        float _718;
        for (;;)
        {
            bool _758_ladder_break = false;
            do
            {
                if (!(_715 < 8))
                {
                    _758_ladder_break = true;
                    break;
                }
                if (_715 >= _730)
                {
                    _758_ladder_break = true;
                    break;
                }
                int _768 = _715 * 3;
                int _769 = 1 + _768;
                int _771 = _768 + 2;
                int _773 = _768 + 3;
                if (draw_g.data[_773].w < (-1.5f))
                {
                    _716 = _714 + (draw_g.data[_771].xyz * (draw_g.data[_771].w * max(dot(_713, normalize(float3(-draw_g.data[_773].x, -draw_g.data[_773].y, max(draw_g.data[_769].w, 0.00999999977648258209228515625f)))), 0.0f)));
                }
                else
                {
                    float2 _797 = draw_g.data[_769].xy - _738;
                    float _798 = length(_797);
                    if (_798 >= draw_g.data[_769].z)
                    {
                        break;
                    }
                    float _805 = 1.0f - (_798 / max(draw_g.data[_769].z, 9.9999997473787516355514526367188e-05f));
                    float _806 = _805 * _805;
                    if (draw_g.data[_773].w <= 1.5f)
                    {
                        _717 = _798 > 9.9999997473787516355514526367188e-05f;
                    }
                    else
                    {
                        _717 = false;
                    }
                    if (_717)
                    {
                        float _825 = clamp((dot((_738 - draw_g.data[_769].xy) / _798.xx, normalize(draw_g.data[_773].xy)) - draw_g.data[_773].w) / max(draw_g.data[_773].z - draw_g.data[_773].w, 9.9999997473787516355514526367188e-05f), 0.0f, 1.0f);
                        _718 = _806 * ((_825 * _825) * (3.0f - (2.0f * _825)));
                    }
                    else
                    {
                        _718 = _806;
                    }
                    _716 = _714 + (draw_g.data[_771].xyz * ((draw_g.data[_771].w * _718) * max(dot(_713, normalize(float3(_797, max(draw_g.data[_769].w, 0.00999999977648258209228515625f)))), 0.0f)));
                }
                _714 = _716;
                break;
            } while(false);
            if (_758_ladder_break)
            {
                break;
            }
            _715++;
            continue;
        }
        _712 = float4(((_693.xyz / _693.w.xxx) * _714) * _693.w, _693.w);
        break;
    } while(false);
    float2 _1203 = input_maskcoord;
    float4 _1204 = input_lightColor;
    float3 _1205 = input_darkColor;
    float4 _919 = _712;
    float _920;
    if (draw_flags.z != 0.0f)
    {
        float2 _1069;
        if (draw_sources.y != 0.0f)
        {
            _1069 = float2(_1203.x, 1.0f - _1203.y);
        }
        else
        {
            _1069 = _1203;
        }
        float4 _1090 = maskImage.Sample(_maskImage_sampler, _1069);
        if (!(draw_flags.w != 0.0f))
        {
            float4 _1095 = _1090;
            float3 _1099 = _1095.xyz * _1095.w;
            float4 _1216 = _1095;
            _1216.x = _1099.x;
            _1216.y = _1099.y;
            _1216.z = _1099.z;
            _1090 = _1216;
        }
        bool _1003;
        if (draw_flags.z == 2.0f)
        {
            _1003 = true;
        }
        else
        {
            _1003 = draw_flags.z == 4.0f;
        }
        float _1004;
        if (_1003)
        {
            _1004 = dot(_1090.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
        }
        else
        {
            _1004 = _1090.w;
        }
        if (draw_flags.z == 5.0f)
        {
            _1003 = true;
        }
        else
        {
            _1003 = draw_flags.z == 6.0f;
        }
        if (_1003)
        {
            float3 _1005;
            if (_1090.w > 0.0f)
            {
                _1005 = clamp(_1090.xyz / _1090.w.xxx, 0.0f.xxx, 1.0f.xxx);
            }
            else
            {
                _1005 = 0.0f.xxx;
            }
            float _1117;
            if (_1005.x <= 0.003130800090730190277099609375f)
            {
                _1117 = 12.9200000762939453125f * _1005.x;
            }
            else
            {
                _1117 = (1.05499994754791259765625f * pow(_1005.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _1129;
            if (_1005.y <= 0.003130800090730190277099609375f)
            {
                _1129 = 12.9200000762939453125f * _1005.y;
            }
            else
            {
                _1129 = (1.05499994754791259765625f * pow(_1005.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _1141;
            if (_1005.z <= 0.003130800090730190277099609375f)
            {
                _1141 = 12.9200000762939453125f * _1005.z;
            }
            else
            {
                _1141 = (1.05499994754791259765625f * pow(_1005.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            _1004 = dot(float3(_1117, _1129, _1141), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _1090.w;
        }
        if (draw_flags.z == 3.0f)
        {
            _1003 = true;
        }
        else
        {
            _1003 = draw_flags.z == 4.0f;
        }
        if (_1003)
        {
            _1003 = true;
        }
        else
        {
            _1003 = draw_flags.z == 6.0f;
        }
        if (_1003)
        {
            _1004 = 1.0f - _1004;
        }
        _920 = _1004;
    }
    else
    {
        _920 = 1.0f;
    }
    float4 _935 = _919;
    float3 _950 = (_935.xyz * _1204.xyz) + ((_935.w.xxx - _935.xyz) * _1205);
    float4 _1222 = _935;
    _1222.x = _950.x;
    _1222.y = _950.y;
    _1222.z = _950.z;
    float4 _959 = _1222 * _1204.w;
    _919 = _959;
    float4 _921 = (_959 * _920) * float4(draw_tint.xyz * draw_tint.w, draw_tint.w);
    bool _922;
    if (draw_sources.w != 0.0f)
    {
        _922 = _921.w > 0.0f;
    }
    else
    {
        _922 = false;
    }
    if (_922)
    {
        float3 _990 = clamp(_921.xyz / _921.w.xxx, 0.0f.xxx, 1.0f.xxx);
        float _1155 = _990.x;
        float _1162;
        if (_1155 <= 0.003130800090730190277099609375f)
        {
            _1162 = 12.9200000762939453125f * _1155;
        }
        else
        {
            _1162 = (1.05499994754791259765625f * pow(_1155, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _1157 = _990.y;
        float _1174;
        if (_1157 <= 0.003130800090730190277099609375f)
        {
            _1174 = 12.9200000762939453125f * _1157;
        }
        else
        {
            _1174 = (1.05499994754791259765625f * pow(_1157, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _1159 = _990.z;
        float _1186;
        if (_1159 <= 0.003130800090730190277099609375f)
        {
            _1186 = 12.9200000762939453125f * _1159;
        }
        else
        {
            _1186 = (1.05499994754791259765625f * pow(_1159, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float4 _992 = _921;
        float3 _994 = float3(_1162, _1174, _1186) * _992.w;
        float4 _1228 = _992;
        _1228.x = _994.x;
        _1228.y = _994.y;
        _1228.z = _994.z;
        _921 = _1228;
    }
    entryPointParam_lighting2dFragment = _921;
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
