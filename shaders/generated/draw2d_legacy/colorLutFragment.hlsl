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
static float4 entryPointParam_colorLutFragment;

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
    float4 entryPointParam_colorLutFragment : SV_Target0;
};

void frag_main()
{
    do
    {
        float2 _550;
        if (draw_sources.x != 0.0f)
        {
            _550 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
        }
        else
        {
            _550 = input_texcoord;
        }
        float4 _574 = image.Sample(_image_sampler, _550);
        if (!(draw_flags.y != 0.0f))
        {
            float4 _579 = _574;
            float3 _583 = _579.xyz * _579.w;
            float4 _1261 = _579;
            _1261.x = _583.x;
            _1261.y = _583.y;
            _1261.z = _583.z;
            _574 = _1261;
        }
        bool _14;
        if (draw_g.data[29].z <= 0.0f)
        {
            _14 = true;
        }
        else
        {
            _14 = _574.w <= 0.0f;
        }
        if (_14)
        {
            float2 _1248 = input_maskcoord;
            float4 _1249 = input_lightColor;
            float3 _1250 = input_darkColor;
            float4 _598 = _574;
            float _599;
            if (draw_flags.z != 0.0f)
            {
                float2 _748;
                if (draw_sources.y != 0.0f)
                {
                    _748 = float2(_1248.x, 1.0f - _1248.y);
                }
                else
                {
                    _748 = _1248;
                }
                float4 _769 = maskImage.Sample(_maskImage_sampler, _748);
                if (!(draw_flags.w != 0.0f))
                {
                    float4 _774 = _769;
                    float3 _778 = _774.xyz * _774.w;
                    float4 _1267 = _774;
                    _1267.x = _778.x;
                    _1267.y = _778.y;
                    _1267.z = _778.z;
                    _769 = _1267;
                }
                bool _682;
                if (draw_flags.z == 2.0f)
                {
                    _682 = true;
                }
                else
                {
                    _682 = draw_flags.z == 4.0f;
                }
                float _683;
                if (_682)
                {
                    _683 = dot(_769.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
                }
                else
                {
                    _683 = _769.w;
                }
                if (draw_flags.z == 5.0f)
                {
                    _682 = true;
                }
                else
                {
                    _682 = draw_flags.z == 6.0f;
                }
                if (_682)
                {
                    float3 _684;
                    if (_769.w > 0.0f)
                    {
                        _684 = clamp(_769.xyz / _769.w.xxx, 0.0f.xxx, 1.0f.xxx);
                    }
                    else
                    {
                        _684 = 0.0f.xxx;
                    }
                    float _796;
                    if (_684.x <= 0.003130800090730190277099609375f)
                    {
                        _796 = 12.9200000762939453125f * _684.x;
                    }
                    else
                    {
                        _796 = (1.05499994754791259765625f * pow(_684.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                    }
                    float _808;
                    if (_684.y <= 0.003130800090730190277099609375f)
                    {
                        _808 = 12.9200000762939453125f * _684.y;
                    }
                    else
                    {
                        _808 = (1.05499994754791259765625f * pow(_684.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                    }
                    float _820;
                    if (_684.z <= 0.003130800090730190277099609375f)
                    {
                        _820 = 12.9200000762939453125f * _684.z;
                    }
                    else
                    {
                        _820 = (1.05499994754791259765625f * pow(_684.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                    }
                    _683 = dot(float3(_796, _808, _820), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _769.w;
                }
                if (draw_flags.z == 3.0f)
                {
                    _682 = true;
                }
                else
                {
                    _682 = draw_flags.z == 4.0f;
                }
                if (_682)
                {
                    _682 = true;
                }
                else
                {
                    _682 = draw_flags.z == 6.0f;
                }
                if (_682)
                {
                    _683 = 1.0f - _683;
                }
                _599 = _683;
            }
            else
            {
                _599 = 1.0f;
            }
            float4 _614 = _598;
            float3 _629 = (_614.xyz * _1249.xyz) + ((_614.w.xxx - _614.xyz) * _1250);
            float4 _1273 = _614;
            _1273.x = _629.x;
            _1273.y = _629.y;
            _1273.z = _629.z;
            float4 _638 = _1273 * _1249.w;
            _598 = _638;
            float4 _600 = (_638 * _599) * float4(draw_tint.xyz * draw_tint.w, draw_tint.w);
            bool _601;
            if (draw_sources.w != 0.0f)
            {
                _601 = _600.w > 0.0f;
            }
            else
            {
                _601 = false;
            }
            if (_601)
            {
                float3 _669 = clamp(_600.xyz / _600.w.xxx, 0.0f.xxx, 1.0f.xxx);
                float _834 = _669.x;
                float _841;
                if (_834 <= 0.003130800090730190277099609375f)
                {
                    _841 = 12.9200000762939453125f * _834;
                }
                else
                {
                    _841 = (1.05499994754791259765625f * pow(_834, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _836 = _669.y;
                float _853;
                if (_836 <= 0.003130800090730190277099609375f)
                {
                    _853 = 12.9200000762939453125f * _836;
                }
                else
                {
                    _853 = (1.05499994754791259765625f * pow(_836, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _838 = _669.z;
                float _865;
                if (_838 <= 0.003130800090730190277099609375f)
                {
                    _865 = 12.9200000762939453125f * _838;
                }
                else
                {
                    _865 = (1.05499994754791259765625f * pow(_838, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float4 _671 = _600;
                float3 _673 = float3(_841, _853, _865) * _671.w;
                float4 _1279 = _671;
                _1279.x = _673.x;
                _1279.y = _673.y;
                _1279.z = _673.z;
                _600 = _1279;
            }
            entryPointParam_colorLutFragment = _600;
            break;
        }
        float3 _480 = clamp(_574.xyz / _574.w.xxx, 0.0f.xxx, 1.0f.xxx);
        float3 coord;
        if (draw_g.data[29].w > 0.5f)
        {
            float _879 = _480.x;
            float _886;
            if (_879 <= 0.003130800090730190277099609375f)
            {
                _886 = 12.9200000762939453125f * _879;
            }
            else
            {
                _886 = (1.05499994754791259765625f * pow(_879, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _881 = _480.y;
            float _898;
            if (_881 <= 0.003130800090730190277099609375f)
            {
                _898 = 12.9200000762939453125f * _881;
            }
            else
            {
                _898 = (1.05499994754791259765625f * pow(_881, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _883 = _480.z;
            float _910;
            if (_883 <= 0.003130800090730190277099609375f)
            {
                _910 = 12.9200000762939453125f * _883;
            }
            else
            {
                _910 = (1.05499994754791259765625f * pow(_883, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            coord = float3(_886, _898, _910);
        }
        else
        {
            coord = _480;
        }
        float maxIdx = draw_g.data[29].y - 1.0f;
        float blue = coord.z * maxIdx;
        float _496 = floor(blue);
        float uBase = (0.5f + (coord.x * maxIdx)) / (draw_g.data[29].y * draw_g.data[29].y);
        float v = (0.5f + (coord.y * maxIdx)) / draw_g.data[29].y;
        float _512 = (_496 / draw_g.data[29].y) + uBase;
        float2 _928;
        if (draw_sources.y != 0.0f)
        {
            _928 = float2(_512, 1.0f - v);
        }
        else
        {
            _928 = float2(_512, v);
        }
        float4 _926 = maskImage.Sample(_maskImage_sampler, _928);
        float _517 = (min(_496 + 1.0f, maxIdx) / draw_g.data[29].y) + uBase;
        float2 _949;
        if (draw_sources.y != 0.0f)
        {
            _949 = float2(_517, 1.0f - v);
        }
        else
        {
            _949 = float2(_517, v);
        }
        float2 _1254 = input_maskcoord;
        float4 _1255 = input_lightColor;
        float3 _1256 = input_darkColor;
        float4 _964 = float4(lerp(_480, lerp(_926.xyz, maskImage.Sample(_maskImage_sampler, _949).xyz, (blue - _496).xxx), draw_g.data[29].z.xxx) * _574.w, _574.w);
        float _965;
        if (draw_flags.z != 0.0f)
        {
            float2 _1114;
            if (draw_sources.y != 0.0f)
            {
                _1114 = float2(_1254.x, 1.0f - _1254.y);
            }
            else
            {
                _1114 = _1254;
            }
            float4 _1135 = maskImage.Sample(_maskImage_sampler, _1114);
            if (!(draw_flags.w != 0.0f))
            {
                float4 _1140 = _1135;
                float3 _1144 = _1140.xyz * _1140.w;
                float4 _1285 = _1140;
                _1285.x = _1144.x;
                _1285.y = _1144.y;
                _1285.z = _1144.z;
                _1135 = _1285;
            }
            bool _1048;
            if (draw_flags.z == 2.0f)
            {
                _1048 = true;
            }
            else
            {
                _1048 = draw_flags.z == 4.0f;
            }
            float _1049;
            if (_1048)
            {
                _1049 = dot(_1135.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
            }
            else
            {
                _1049 = _1135.w;
            }
            if (draw_flags.z == 5.0f)
            {
                _1048 = true;
            }
            else
            {
                _1048 = draw_flags.z == 6.0f;
            }
            if (_1048)
            {
                float3 _1050;
                if (_1135.w > 0.0f)
                {
                    _1050 = clamp(_1135.xyz / _1135.w.xxx, 0.0f.xxx, 1.0f.xxx);
                }
                else
                {
                    _1050 = 0.0f.xxx;
                }
                float _1162;
                if (_1050.x <= 0.003130800090730190277099609375f)
                {
                    _1162 = 12.9200000762939453125f * _1050.x;
                }
                else
                {
                    _1162 = (1.05499994754791259765625f * pow(_1050.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _1174;
                if (_1050.y <= 0.003130800090730190277099609375f)
                {
                    _1174 = 12.9200000762939453125f * _1050.y;
                }
                else
                {
                    _1174 = (1.05499994754791259765625f * pow(_1050.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _1186;
                if (_1050.z <= 0.003130800090730190277099609375f)
                {
                    _1186 = 12.9200000762939453125f * _1050.z;
                }
                else
                {
                    _1186 = (1.05499994754791259765625f * pow(_1050.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                _1049 = dot(float3(_1162, _1174, _1186), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _1135.w;
            }
            if (draw_flags.z == 3.0f)
            {
                _1048 = true;
            }
            else
            {
                _1048 = draw_flags.z == 4.0f;
            }
            if (_1048)
            {
                _1048 = true;
            }
            else
            {
                _1048 = draw_flags.z == 6.0f;
            }
            if (_1048)
            {
                _1049 = 1.0f - _1049;
            }
            _965 = _1049;
        }
        else
        {
            _965 = 1.0f;
        }
        float4 _980 = _964;
        float3 _995 = (_980.xyz * _1255.xyz) + ((_980.w.xxx - _980.xyz) * _1256);
        float4 _1291 = _980;
        _1291.x = _995.x;
        _1291.y = _995.y;
        _1291.z = _995.z;
        float4 _1004 = _1291 * _1255.w;
        _964 = _1004;
        float4 _966 = (_1004 * _965) * float4(draw_tint.xyz * draw_tint.w, draw_tint.w);
        bool _967;
        if (draw_sources.w != 0.0f)
        {
            _967 = _966.w > 0.0f;
        }
        else
        {
            _967 = false;
        }
        if (_967)
        {
            float3 _1035 = clamp(_966.xyz / _966.w.xxx, 0.0f.xxx, 1.0f.xxx);
            float _1200 = _1035.x;
            float _1207;
            if (_1200 <= 0.003130800090730190277099609375f)
            {
                _1207 = 12.9200000762939453125f * _1200;
            }
            else
            {
                _1207 = (1.05499994754791259765625f * pow(_1200, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _1202 = _1035.y;
            float _1219;
            if (_1202 <= 0.003130800090730190277099609375f)
            {
                _1219 = 12.9200000762939453125f * _1202;
            }
            else
            {
                _1219 = (1.05499994754791259765625f * pow(_1202, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _1204 = _1035.z;
            float _1231;
            if (_1204 <= 0.003130800090730190277099609375f)
            {
                _1231 = 12.9200000762939453125f * _1204;
            }
            else
            {
                _1231 = (1.05499994754791259765625f * pow(_1204, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float4 _1037 = _966;
            float3 _1039 = float3(_1207, _1219, _1231) * _1037.w;
            float4 _1297 = _1037;
            _1297.x = _1039.x;
            _1297.y = _1039.y;
            _1297.z = _1039.z;
            _966 = _1297;
        }
        entryPointParam_colorLutFragment = _966;
        break;
    } while(false);
}

SPIRV_Cross_Output main(SPIRV_Cross_Input stage_input)
{
    input_texcoord = stage_input.input_texcoord;
    input_maskcoord = stage_input.input_maskcoord;
    input_lightColor = stage_input.input_lightColor;
    input_darkColor = stage_input.input_darkColor;
    frag_main();
    SPIRV_Cross_Output stage_output;
    stage_output.entryPointParam_colorLutFragment = entryPointParam_colorLutFragment;
    return stage_output;
}
