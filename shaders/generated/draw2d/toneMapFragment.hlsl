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
static float4 entryPointParam_toneMapFragment;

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
    float4 entryPointParam_toneMapFragment : SV_Target0;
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
            float4 _1177 = _579;
            _1177.x = _583.x;
            _1177.y = _583.y;
            _1177.z = _583.z;
            _574 = _1177;
        }
        if (_574.w <= 0.0f)
        {
            float2 _1161 = input_maskcoord;
            float4 _1162 = input_lightColor;
            float3 _1163 = input_darkColor;
            float4 _592 = 0.0f.xxxx;
            float _593;
            if (draw_flags.z != 0.0f)
            {
                float2 _742;
                if (draw_sources.y != 0.0f)
                {
                    _742 = float2(_1161.x, 1.0f - _1161.y);
                }
                else
                {
                    _742 = _1161;
                }
                float4 _763 = maskImage.Sample(_maskImage_sampler, _742);
                if (!(draw_flags.w != 0.0f))
                {
                    float4 _768 = _763;
                    float3 _772 = _768.xyz * _768.w;
                    float4 _1183 = _768;
                    _1183.x = _772.x;
                    _1183.y = _772.y;
                    _1183.z = _772.z;
                    _763 = _1183;
                }
                bool _676;
                if (draw_flags.z == 2.0f)
                {
                    _676 = true;
                }
                else
                {
                    _676 = draw_flags.z == 4.0f;
                }
                float _677;
                if (_676)
                {
                    _677 = dot(_763.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
                }
                else
                {
                    _677 = _763.w;
                }
                if (draw_flags.z == 5.0f)
                {
                    _676 = true;
                }
                else
                {
                    _676 = draw_flags.z == 6.0f;
                }
                if (_676)
                {
                    float3 _678;
                    if (_763.w > 0.0f)
                    {
                        _678 = clamp(_763.xyz / _763.w.xxx, 0.0f.xxx, 1.0f.xxx);
                    }
                    else
                    {
                        _678 = 0.0f.xxx;
                    }
                    float _790;
                    if (_678.x <= 0.003130800090730190277099609375f)
                    {
                        _790 = 12.9200000762939453125f * _678.x;
                    }
                    else
                    {
                        _790 = (1.05499994754791259765625f * pow(_678.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                    }
                    float _802;
                    if (_678.y <= 0.003130800090730190277099609375f)
                    {
                        _802 = 12.9200000762939453125f * _678.y;
                    }
                    else
                    {
                        _802 = (1.05499994754791259765625f * pow(_678.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                    }
                    float _814;
                    if (_678.z <= 0.003130800090730190277099609375f)
                    {
                        _814 = 12.9200000762939453125f * _678.z;
                    }
                    else
                    {
                        _814 = (1.05499994754791259765625f * pow(_678.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                    }
                    _677 = dot(float3(_790, _802, _814), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _763.w;
                }
                if (draw_flags.z == 3.0f)
                {
                    _676 = true;
                }
                else
                {
                    _676 = draw_flags.z == 4.0f;
                }
                if (_676)
                {
                    _676 = true;
                }
                else
                {
                    _676 = draw_flags.z == 6.0f;
                }
                if (_676)
                {
                    _677 = 1.0f - _677;
                }
                _593 = _677;
            }
            else
            {
                _593 = 1.0f;
            }
            float4 _608 = _592;
            float3 _623 = (_608.xyz * _1162.xyz) + ((_608.w.xxx - _608.xyz) * _1163);
            float4 _1189 = _608;
            _1189.x = _623.x;
            _1189.y = _623.y;
            _1189.z = _623.z;
            float4 _632 = _1189 * _1162.w;
            _592 = _632;
            float4 _594 = (_632 * _593) * float4(draw_tint.xyz * draw_tint.w, draw_tint.w);
            bool _595;
            if (draw_sources.w != 0.0f)
            {
                _595 = _594.w > 0.0f;
            }
            else
            {
                _595 = false;
            }
            if (_595)
            {
                float3 _663 = clamp(_594.xyz / _594.w.xxx, 0.0f.xxx, 1.0f.xxx);
                float _828 = _663.x;
                float _835;
                if (_828 <= 0.003130800090730190277099609375f)
                {
                    _835 = 12.9200000762939453125f * _828;
                }
                else
                {
                    _835 = (1.05499994754791259765625f * pow(_828, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _830 = _663.y;
                float _847;
                if (_830 <= 0.003130800090730190277099609375f)
                {
                    _847 = 12.9200000762939453125f * _830;
                }
                else
                {
                    _847 = (1.05499994754791259765625f * pow(_830, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _832 = _663.z;
                float _859;
                if (_832 <= 0.003130800090730190277099609375f)
                {
                    _859 = 12.9200000762939453125f * _832;
                }
                else
                {
                    _859 = (1.05499994754791259765625f * pow(_832, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float4 _665 = _594;
                float3 _667 = float3(_835, _847, _859) * _665.w;
                float4 _1195 = _665;
                _1195.x = _667.x;
                _1195.y = _667.y;
                _1195.z = _667.z;
                _594 = _1195;
            }
            entryPointParam_toneMapFragment = _594;
            break;
        }
        float3 exposed = max(_574.xyz / _574.w.xxx, 0.0f.xxx) * draw_g.data[29].y;
        float3 mapped;
        if (draw_g.data[29].z > 1.5f)
        {
            mapped = clamp((exposed * ((exposed * 2.5099999904632568359375f) + 0.02999999932944774627685546875f.xxx)) / ((exposed * ((exposed * 2.4300000667572021484375f) + 0.589999973773956298828125f.xxx)) + 0.14000000059604644775390625f.xxx), 0.0f.xxx, 1.0f.xxx);
        }
        else
        {
            if (draw_g.data[29].z > 0.5f)
            {
                float _501 = dot(exposed, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
                mapped = clamp(exposed * ((_501 / (1.0f + (_501 * 0.550000011920928955078125f))) / max(_501, 9.9999997473787516355514526367188e-06f)), 0.0f.xxx, 1.0f.xxx);
            }
            else
            {
                mapped = 1.0f.xxx - (1.0f.xxx / (1.0f.xxx + exposed));
            }
        }
        float2 _1167 = input_maskcoord;
        float4 _1168 = input_lightColor;
        float3 _1169 = input_darkColor;
        float4 _877 = float4(mapped * _574.w, _574.w);
        float _878;
        if (draw_flags.z != 0.0f)
        {
            float2 _1027;
            if (draw_sources.y != 0.0f)
            {
                _1027 = float2(_1167.x, 1.0f - _1167.y);
            }
            else
            {
                _1027 = _1167;
            }
            float4 _1048 = maskImage.Sample(_maskImage_sampler, _1027);
            if (!(draw_flags.w != 0.0f))
            {
                float4 _1053 = _1048;
                float3 _1057 = _1053.xyz * _1053.w;
                float4 _1201 = _1053;
                _1201.x = _1057.x;
                _1201.y = _1057.y;
                _1201.z = _1057.z;
                _1048 = _1201;
            }
            bool _961;
            if (draw_flags.z == 2.0f)
            {
                _961 = true;
            }
            else
            {
                _961 = draw_flags.z == 4.0f;
            }
            float _962;
            if (_961)
            {
                _962 = dot(_1048.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
            }
            else
            {
                _962 = _1048.w;
            }
            if (draw_flags.z == 5.0f)
            {
                _961 = true;
            }
            else
            {
                _961 = draw_flags.z == 6.0f;
            }
            if (_961)
            {
                float3 _963;
                if (_1048.w > 0.0f)
                {
                    _963 = clamp(_1048.xyz / _1048.w.xxx, 0.0f.xxx, 1.0f.xxx);
                }
                else
                {
                    _963 = 0.0f.xxx;
                }
                float _1075;
                if (_963.x <= 0.003130800090730190277099609375f)
                {
                    _1075 = 12.9200000762939453125f * _963.x;
                }
                else
                {
                    _1075 = (1.05499994754791259765625f * pow(_963.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _1087;
                if (_963.y <= 0.003130800090730190277099609375f)
                {
                    _1087 = 12.9200000762939453125f * _963.y;
                }
                else
                {
                    _1087 = (1.05499994754791259765625f * pow(_963.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _1099;
                if (_963.z <= 0.003130800090730190277099609375f)
                {
                    _1099 = 12.9200000762939453125f * _963.z;
                }
                else
                {
                    _1099 = (1.05499994754791259765625f * pow(_963.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                _962 = dot(float3(_1075, _1087, _1099), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _1048.w;
            }
            if (draw_flags.z == 3.0f)
            {
                _961 = true;
            }
            else
            {
                _961 = draw_flags.z == 4.0f;
            }
            if (_961)
            {
                _961 = true;
            }
            else
            {
                _961 = draw_flags.z == 6.0f;
            }
            if (_961)
            {
                _962 = 1.0f - _962;
            }
            _878 = _962;
        }
        else
        {
            _878 = 1.0f;
        }
        float4 _893 = _877;
        float3 _908 = (_893.xyz * _1168.xyz) + ((_893.w.xxx - _893.xyz) * _1169);
        float4 _1207 = _893;
        _1207.x = _908.x;
        _1207.y = _908.y;
        _1207.z = _908.z;
        float4 _917 = _1207 * _1168.w;
        _877 = _917;
        float4 _879 = (_917 * _878) * float4(draw_tint.xyz * draw_tint.w, draw_tint.w);
        bool _880;
        if (draw_sources.w != 0.0f)
        {
            _880 = _879.w > 0.0f;
        }
        else
        {
            _880 = false;
        }
        if (_880)
        {
            float3 _948 = clamp(_879.xyz / _879.w.xxx, 0.0f.xxx, 1.0f.xxx);
            float _1113 = _948.x;
            float _1120;
            if (_1113 <= 0.003130800090730190277099609375f)
            {
                _1120 = 12.9200000762939453125f * _1113;
            }
            else
            {
                _1120 = (1.05499994754791259765625f * pow(_1113, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _1115 = _948.y;
            float _1132;
            if (_1115 <= 0.003130800090730190277099609375f)
            {
                _1132 = 12.9200000762939453125f * _1115;
            }
            else
            {
                _1132 = (1.05499994754791259765625f * pow(_1115, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _1117 = _948.z;
            float _1144;
            if (_1117 <= 0.003130800090730190277099609375f)
            {
                _1144 = 12.9200000762939453125f * _1117;
            }
            else
            {
                _1144 = (1.05499994754791259765625f * pow(_1117, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float4 _950 = _879;
            float3 _952 = float3(_1120, _1132, _1144) * _950.w;
            float4 _1213 = _950;
            _1213.x = _952.x;
            _1213.y = _952.y;
            _1213.z = _952.z;
            _879 = _1213;
        }
        entryPointParam_toneMapFragment = _879;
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
    stage_output.entryPointParam_toneMapFragment = entryPointParam_toneMapFragment;
    return stage_output;
}
