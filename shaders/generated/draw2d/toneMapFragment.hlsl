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
        float2 _543;
        if (draw_sources.x != 0.0f)
        {
            _543 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
        }
        else
        {
            _543 = input_texcoord;
        }
        float4 _567 = image.Sample(_image_sampler, _543);
        if (!(draw_flags.y != 0.0f))
        {
            float4 _572 = _567;
            float3 _576 = _572.xyz * _572.w;
            float4 _1164 = _572;
            _1164.x = _576.x;
            _1164.y = _576.y;
            _1164.z = _576.z;
            _567 = _1164;
        }
        if (_567.w <= 0.0f)
        {
            float2 _1148 = input_maskcoord;
            float4 _1149 = input_lightColor;
            float3 _1150 = input_darkColor;
            float4 _585 = 0.0f.xxxx;
            float _586;
            if (draw_flags.z != 0.0f)
            {
                float2 _735;
                if (draw_sources.y != 0.0f)
                {
                    _735 = float2(_1148.x, 1.0f - _1148.y);
                }
                else
                {
                    _735 = _1148;
                }
                float4 _756 = maskImage.Sample(_maskImage_sampler, _735);
                if (!(draw_flags.w != 0.0f))
                {
                    float4 _761 = _756;
                    float3 _765 = _761.xyz * _761.w;
                    float4 _1170 = _761;
                    _1170.x = _765.x;
                    _1170.y = _765.y;
                    _1170.z = _765.z;
                    _756 = _1170;
                }
                bool _669;
                if (draw_flags.z == 2.0f)
                {
                    _669 = true;
                }
                else
                {
                    _669 = draw_flags.z == 4.0f;
                }
                float _670;
                if (_669)
                {
                    _670 = dot(_756.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
                }
                else
                {
                    _670 = _756.w;
                }
                if (draw_flags.z == 5.0f)
                {
                    _669 = true;
                }
                else
                {
                    _669 = draw_flags.z == 6.0f;
                }
                if (_669)
                {
                    float3 _671;
                    if (_756.w > 0.0f)
                    {
                        _671 = clamp(_756.xyz / _756.w.xxx, 0.0f.xxx, 1.0f.xxx);
                    }
                    else
                    {
                        _671 = 0.0f.xxx;
                    }
                    float _783;
                    if (_671.x <= 0.003130800090730190277099609375f)
                    {
                        _783 = 12.9200000762939453125f * _671.x;
                    }
                    else
                    {
                        _783 = (1.05499994754791259765625f * pow(_671.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                    }
                    float _795;
                    if (_671.y <= 0.003130800090730190277099609375f)
                    {
                        _795 = 12.9200000762939453125f * _671.y;
                    }
                    else
                    {
                        _795 = (1.05499994754791259765625f * pow(_671.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                    }
                    float _807;
                    if (_671.z <= 0.003130800090730190277099609375f)
                    {
                        _807 = 12.9200000762939453125f * _671.z;
                    }
                    else
                    {
                        _807 = (1.05499994754791259765625f * pow(_671.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                    }
                    _670 = dot(float3(_783, _795, _807), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _756.w;
                }
                if (draw_flags.z == 3.0f)
                {
                    _669 = true;
                }
                else
                {
                    _669 = draw_flags.z == 4.0f;
                }
                if (_669)
                {
                    _669 = true;
                }
                else
                {
                    _669 = draw_flags.z == 6.0f;
                }
                if (_669)
                {
                    _670 = 1.0f - _670;
                }
                _586 = _670;
            }
            else
            {
                _586 = 1.0f;
            }
            float4 _601 = _585;
            float3 _616 = (_601.xyz * _1149.xyz) + ((_601.w.xxx - _601.xyz) * _1150);
            float4 _1176 = _601;
            _1176.x = _616.x;
            _1176.y = _616.y;
            _1176.z = _616.z;
            float4 _625 = _1176 * _1149.w;
            _585 = _625;
            float4 _587 = (_625 * _586) * float4(draw_tint.xyz * draw_tint.w, draw_tint.w);
            bool _588;
            if (draw_sources.w != 0.0f)
            {
                _588 = _587.w > 0.0f;
            }
            else
            {
                _588 = false;
            }
            if (_588)
            {
                float3 _656 = clamp(_587.xyz / _587.w.xxx, 0.0f.xxx, 1.0f.xxx);
                float _821 = _656.x;
                float _828;
                if (_821 <= 0.003130800090730190277099609375f)
                {
                    _828 = 12.9200000762939453125f * _821;
                }
                else
                {
                    _828 = (1.05499994754791259765625f * pow(_821, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _823 = _656.y;
                float _840;
                if (_823 <= 0.003130800090730190277099609375f)
                {
                    _840 = 12.9200000762939453125f * _823;
                }
                else
                {
                    _840 = (1.05499994754791259765625f * pow(_823, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _825 = _656.z;
                float _852;
                if (_825 <= 0.003130800090730190277099609375f)
                {
                    _852 = 12.9200000762939453125f * _825;
                }
                else
                {
                    _852 = (1.05499994754791259765625f * pow(_825, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float4 _658 = _587;
                float3 _660 = float3(_828, _840, _852) * _658.w;
                float4 _1182 = _658;
                _1182.x = _660.x;
                _1182.y = _660.y;
                _1182.z = _660.z;
                _587 = _1182;
            }
            entryPointParam_toneMapFragment = _587;
            break;
        }
        float3 exposed = max(_567.xyz / _567.w.xxx, 0.0f.xxx) * toneMap_exposure;
        float3 mapped;
        if (toneMap_curve > 1.5f)
        {
            mapped = clamp((exposed * ((exposed * 2.5099999904632568359375f) + 0.02999999932944774627685546875f.xxx)) / ((exposed * ((exposed * 2.4300000667572021484375f) + 0.589999973773956298828125f.xxx)) + 0.14000000059604644775390625f.xxx), 0.0f.xxx, 1.0f.xxx);
        }
        else
        {
            if (toneMap_curve > 0.5f)
            {
                float _494 = dot(exposed, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
                mapped = clamp(exposed * ((_494 / (1.0f + (_494 * 0.550000011920928955078125f))) / max(_494, 9.9999997473787516355514526367188e-06f)), 0.0f.xxx, 1.0f.xxx);
            }
            else
            {
                mapped = 1.0f.xxx - (1.0f.xxx / (1.0f.xxx + exposed));
            }
        }
        float2 _1154 = input_maskcoord;
        float4 _1155 = input_lightColor;
        float3 _1156 = input_darkColor;
        float4 _864 = float4(mapped * _567.w, _567.w);
        float _865;
        if (draw_flags.z != 0.0f)
        {
            float2 _1014;
            if (draw_sources.y != 0.0f)
            {
                _1014 = float2(_1154.x, 1.0f - _1154.y);
            }
            else
            {
                _1014 = _1154;
            }
            float4 _1035 = maskImage.Sample(_maskImage_sampler, _1014);
            if (!(draw_flags.w != 0.0f))
            {
                float4 _1040 = _1035;
                float3 _1044 = _1040.xyz * _1040.w;
                float4 _1188 = _1040;
                _1188.x = _1044.x;
                _1188.y = _1044.y;
                _1188.z = _1044.z;
                _1035 = _1188;
            }
            bool _948;
            if (draw_flags.z == 2.0f)
            {
                _948 = true;
            }
            else
            {
                _948 = draw_flags.z == 4.0f;
            }
            float _949;
            if (_948)
            {
                _949 = dot(_1035.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
            }
            else
            {
                _949 = _1035.w;
            }
            if (draw_flags.z == 5.0f)
            {
                _948 = true;
            }
            else
            {
                _948 = draw_flags.z == 6.0f;
            }
            if (_948)
            {
                float3 _950;
                if (_1035.w > 0.0f)
                {
                    _950 = clamp(_1035.xyz / _1035.w.xxx, 0.0f.xxx, 1.0f.xxx);
                }
                else
                {
                    _950 = 0.0f.xxx;
                }
                float _1062;
                if (_950.x <= 0.003130800090730190277099609375f)
                {
                    _1062 = 12.9200000762939453125f * _950.x;
                }
                else
                {
                    _1062 = (1.05499994754791259765625f * pow(_950.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _1074;
                if (_950.y <= 0.003130800090730190277099609375f)
                {
                    _1074 = 12.9200000762939453125f * _950.y;
                }
                else
                {
                    _1074 = (1.05499994754791259765625f * pow(_950.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _1086;
                if (_950.z <= 0.003130800090730190277099609375f)
                {
                    _1086 = 12.9200000762939453125f * _950.z;
                }
                else
                {
                    _1086 = (1.05499994754791259765625f * pow(_950.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                _949 = dot(float3(_1062, _1074, _1086), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _1035.w;
            }
            if (draw_flags.z == 3.0f)
            {
                _948 = true;
            }
            else
            {
                _948 = draw_flags.z == 4.0f;
            }
            if (_948)
            {
                _948 = true;
            }
            else
            {
                _948 = draw_flags.z == 6.0f;
            }
            if (_948)
            {
                _949 = 1.0f - _949;
            }
            _865 = _949;
        }
        else
        {
            _865 = 1.0f;
        }
        float4 _880 = _864;
        float3 _895 = (_880.xyz * _1155.xyz) + ((_880.w.xxx - _880.xyz) * _1156);
        float4 _1194 = _880;
        _1194.x = _895.x;
        _1194.y = _895.y;
        _1194.z = _895.z;
        float4 _904 = _1194 * _1155.w;
        _864 = _904;
        float4 _866 = (_904 * _865) * float4(draw_tint.xyz * draw_tint.w, draw_tint.w);
        bool _867;
        if (draw_sources.w != 0.0f)
        {
            _867 = _866.w > 0.0f;
        }
        else
        {
            _867 = false;
        }
        if (_867)
        {
            float3 _935 = clamp(_866.xyz / _866.w.xxx, 0.0f.xxx, 1.0f.xxx);
            float _1100 = _935.x;
            float _1107;
            if (_1100 <= 0.003130800090730190277099609375f)
            {
                _1107 = 12.9200000762939453125f * _1100;
            }
            else
            {
                _1107 = (1.05499994754791259765625f * pow(_1100, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _1102 = _935.y;
            float _1119;
            if (_1102 <= 0.003130800090730190277099609375f)
            {
                _1119 = 12.9200000762939453125f * _1102;
            }
            else
            {
                _1119 = (1.05499994754791259765625f * pow(_1102, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _1104 = _935.z;
            float _1131;
            if (_1104 <= 0.003130800090730190277099609375f)
            {
                _1131 = 12.9200000762939453125f * _1104;
            }
            else
            {
                _1131 = (1.05499994754791259765625f * pow(_1104, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float4 _937 = _866;
            float3 _939 = float3(_1107, _1119, _1131) * _937.w;
            float4 _1200 = _937;
            _1200.x = _939.x;
            _1200.y = _939.y;
            _1200.z = _939.z;
            _866 = _1200;
        }
        entryPointParam_toneMapFragment = _866;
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
