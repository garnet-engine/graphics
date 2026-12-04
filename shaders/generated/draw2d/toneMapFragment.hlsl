cbuffer Draw2D_std140 : register(b2, space0)
{
    column_major float4x4 draw_transform : packoffset(c0);
    float4 draw_region : packoffset(c4);
    float4 draw_tint : packoffset(c5);
    float4 draw_flags : packoffset(c6);
    float4 draw_sources : packoffset(c7);
    float4 draw_target : packoffset(c8);
};

cbuffer ToneMapParams_std140 : register(b4, space0)
{
    float toneMap_exposure : packoffset(c0);
    float toneMap_curve : packoffset(c0.y);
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
        float2 _548;
        if (draw_sources.x != 0.0f)
        {
            _548 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
        }
        else
        {
            _548 = input_texcoord;
        }
        float4 _572 = image.Sample(_image_sampler, _548);
        if (!(draw_flags.y != 0.0f))
        {
            float4 _577 = _572;
            float3 _581 = _577.xyz * _577.w;
            float4 _1207 = _577;
            _1207.x = _581.x;
            _1207.y = _581.y;
            _1207.z = _581.z;
            _572 = _1207;
        }
        if (_572.w <= 0.0f)
        {
            float2 _1191 = input_maskcoord;
            float4 _1192 = input_lightColor;
            float3 _1193 = input_darkColor;
            float4 _590 = 0.0f.xxxx;
            float _591;
            if (draw_flags.z != 0.0f)
            {
                float2 _740;
                if (draw_sources.y != 0.0f)
                {
                    _740 = float2(_1191.x, 1.0f - _1191.y);
                }
                else
                {
                    _740 = _1191;
                }
                float4 _761 = maskImage.Sample(_maskImage_sampler, _740);
                if (!(draw_flags.w != 0.0f))
                {
                    float4 _766 = _761;
                    float3 _770 = _766.xyz * _766.w;
                    float4 _1213 = _766;
                    _1213.x = _770.x;
                    _1213.y = _770.y;
                    _1213.z = _770.z;
                    _761 = _1213;
                }
                bool _674;
                if (draw_flags.z == 2.0f)
                {
                    _674 = true;
                }
                else
                {
                    _674 = draw_flags.z == 4.0f;
                }
                float _675;
                if (_674)
                {
                    _675 = dot(_761.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
                }
                else
                {
                    _675 = _761.w;
                }
                if (draw_flags.z == 5.0f)
                {
                    _674 = true;
                }
                else
                {
                    _674 = draw_flags.z == 6.0f;
                }
                if (_674)
                {
                    float3 _676;
                    if (_761.w > 0.0f)
                    {
                        _676 = clamp(_761.xyz / _761.w.xxx, 0.0f.xxx, 1.0f.xxx);
                    }
                    else
                    {
                        _676 = 0.0f.xxx;
                    }
                    float _788;
                    if (_676.x <= 0.003130800090730190277099609375f)
                    {
                        _788 = 12.9200000762939453125f * _676.x;
                    }
                    else
                    {
                        _788 = (1.05499994754791259765625f * pow(_676.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                    }
                    float _800;
                    if (_676.y <= 0.003130800090730190277099609375f)
                    {
                        _800 = 12.9200000762939453125f * _676.y;
                    }
                    else
                    {
                        _800 = (1.05499994754791259765625f * pow(_676.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                    }
                    float _812;
                    if (_676.z <= 0.003130800090730190277099609375f)
                    {
                        _812 = 12.9200000762939453125f * _676.z;
                    }
                    else
                    {
                        _812 = (1.05499994754791259765625f * pow(_676.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                    }
                    _675 = dot(float3(_788, _800, _812), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _761.w;
                }
                if (draw_flags.z == 3.0f)
                {
                    _674 = true;
                }
                else
                {
                    _674 = draw_flags.z == 4.0f;
                }
                if (_674)
                {
                    _674 = true;
                }
                else
                {
                    _674 = draw_flags.z == 6.0f;
                }
                if (_674)
                {
                    _675 = 1.0f - _675;
                }
                _591 = _675;
            }
            else
            {
                _591 = 1.0f;
            }
            float4 _606 = _590;
            float3 _621 = (_606.xyz * _1192.xyz) + ((_606.w.xxx - _606.xyz) * _1193);
            float4 _1219 = _606;
            _1219.x = _621.x;
            _1219.y = _621.y;
            _1219.z = _621.z;
            float4 _630 = _1219 * _1192.w;
            _590 = _630;
            float4 _592 = (_630 * _591) * float4(draw_tint.xyz * draw_tint.w, draw_tint.w);
            bool _593;
            if (draw_sources.w != 0.0f)
            {
                _593 = _592.w > 0.0f;
            }
            else
            {
                _593 = false;
            }
            if (_593)
            {
                float3 _661 = clamp(_592.xyz / _592.w.xxx, 0.0f.xxx, 1.0f.xxx);
                float _826 = _661.x;
                float _833;
                if (_826 <= 0.003130800090730190277099609375f)
                {
                    _833 = 12.9200000762939453125f * _826;
                }
                else
                {
                    _833 = (1.05499994754791259765625f * pow(_826, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _828 = _661.y;
                float _845;
                if (_828 <= 0.003130800090730190277099609375f)
                {
                    _845 = 12.9200000762939453125f * _828;
                }
                else
                {
                    _845 = (1.05499994754791259765625f * pow(_828, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _830 = _661.z;
                float _857;
                if (_830 <= 0.003130800090730190277099609375f)
                {
                    _857 = 12.9200000762939453125f * _830;
                }
                else
                {
                    _857 = (1.05499994754791259765625f * pow(_830, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float4 _663 = _592;
                float3 _665 = float3(_833, _845, _857) * _663.w;
                float4 _1225 = _663;
                _1225.x = _665.x;
                _1225.y = _665.y;
                _1225.z = _665.z;
                _592 = _1225;
            }
            entryPointParam_toneMapFragment = _592;
            break;
        }
        float3 exposed = max(_572.xyz / _572.w.xxx, 0.0f.xxx) * toneMap_exposure;
        float3 _869;
        if (toneMap_curve > 1.5f)
        {
            _869 = clamp((exposed * ((exposed * 2.5099999904632568359375f) + 0.02999999932944774627685546875f.xxx)) / ((exposed * ((exposed * 2.4300000667572021484375f) + 0.589999973773956298828125f.xxx)) + 0.14000000059604644775390625f.xxx), 0.0f.xxx, 1.0f.xxx);
        }
        else
        {
            if (toneMap_curve > 0.5f)
            {
                float _889 = dot(exposed, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
                _869 = clamp(exposed * ((_889 / (1.0f + (_889 * 0.550000011920928955078125f))) / max(_889, 9.9999997473787516355514526367188e-06f)), 0.0f.xxx, 1.0f.xxx);
            }
            else
            {
                _869 = 1.0f.xxx - (1.0f.xxx / (1.0f.xxx + exposed));
            }
        }
        float2 _1197 = input_maskcoord;
        float4 _1198 = input_lightColor;
        float3 _1199 = input_darkColor;
        float4 _907 = float4(_869 * _572.w, _572.w);
        float _908;
        if (draw_flags.z != 0.0f)
        {
            float2 _1057;
            if (draw_sources.y != 0.0f)
            {
                _1057 = float2(_1197.x, 1.0f - _1197.y);
            }
            else
            {
                _1057 = _1197;
            }
            float4 _1078 = maskImage.Sample(_maskImage_sampler, _1057);
            if (!(draw_flags.w != 0.0f))
            {
                float4 _1083 = _1078;
                float3 _1087 = _1083.xyz * _1083.w;
                float4 _1231 = _1083;
                _1231.x = _1087.x;
                _1231.y = _1087.y;
                _1231.z = _1087.z;
                _1078 = _1231;
            }
            bool _991;
            if (draw_flags.z == 2.0f)
            {
                _991 = true;
            }
            else
            {
                _991 = draw_flags.z == 4.0f;
            }
            float _992;
            if (_991)
            {
                _992 = dot(_1078.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
            }
            else
            {
                _992 = _1078.w;
            }
            if (draw_flags.z == 5.0f)
            {
                _991 = true;
            }
            else
            {
                _991 = draw_flags.z == 6.0f;
            }
            if (_991)
            {
                float3 _993;
                if (_1078.w > 0.0f)
                {
                    _993 = clamp(_1078.xyz / _1078.w.xxx, 0.0f.xxx, 1.0f.xxx);
                }
                else
                {
                    _993 = 0.0f.xxx;
                }
                float _1105;
                if (_993.x <= 0.003130800090730190277099609375f)
                {
                    _1105 = 12.9200000762939453125f * _993.x;
                }
                else
                {
                    _1105 = (1.05499994754791259765625f * pow(_993.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _1117;
                if (_993.y <= 0.003130800090730190277099609375f)
                {
                    _1117 = 12.9200000762939453125f * _993.y;
                }
                else
                {
                    _1117 = (1.05499994754791259765625f * pow(_993.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _1129;
                if (_993.z <= 0.003130800090730190277099609375f)
                {
                    _1129 = 12.9200000762939453125f * _993.z;
                }
                else
                {
                    _1129 = (1.05499994754791259765625f * pow(_993.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                _992 = dot(float3(_1105, _1117, _1129), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _1078.w;
            }
            if (draw_flags.z == 3.0f)
            {
                _991 = true;
            }
            else
            {
                _991 = draw_flags.z == 4.0f;
            }
            if (_991)
            {
                _991 = true;
            }
            else
            {
                _991 = draw_flags.z == 6.0f;
            }
            if (_991)
            {
                _992 = 1.0f - _992;
            }
            _908 = _992;
        }
        else
        {
            _908 = 1.0f;
        }
        float4 _923 = _907;
        float3 _938 = (_923.xyz * _1198.xyz) + ((_923.w.xxx - _923.xyz) * _1199);
        float4 _1237 = _923;
        _1237.x = _938.x;
        _1237.y = _938.y;
        _1237.z = _938.z;
        float4 _947 = _1237 * _1198.w;
        _907 = _947;
        float4 _909 = (_947 * _908) * float4(draw_tint.xyz * draw_tint.w, draw_tint.w);
        bool _910;
        if (draw_sources.w != 0.0f)
        {
            _910 = _909.w > 0.0f;
        }
        else
        {
            _910 = false;
        }
        if (_910)
        {
            float3 _978 = clamp(_909.xyz / _909.w.xxx, 0.0f.xxx, 1.0f.xxx);
            float _1143 = _978.x;
            float _1150;
            if (_1143 <= 0.003130800090730190277099609375f)
            {
                _1150 = 12.9200000762939453125f * _1143;
            }
            else
            {
                _1150 = (1.05499994754791259765625f * pow(_1143, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _1145 = _978.y;
            float _1162;
            if (_1145 <= 0.003130800090730190277099609375f)
            {
                _1162 = 12.9200000762939453125f * _1145;
            }
            else
            {
                _1162 = (1.05499994754791259765625f * pow(_1145, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _1147 = _978.z;
            float _1174;
            if (_1147 <= 0.003130800090730190277099609375f)
            {
                _1174 = 12.9200000762939453125f * _1147;
            }
            else
            {
                _1174 = (1.05499994754791259765625f * pow(_1147, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float4 _980 = _909;
            float3 _982 = float3(_1150, _1162, _1174) * _980.w;
            float4 _1243 = _980;
            _1243.x = _982.x;
            _1243.y = _982.y;
            _1243.z = _982.z;
            _909 = _1243;
        }
        entryPointParam_toneMapFragment = _909;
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
