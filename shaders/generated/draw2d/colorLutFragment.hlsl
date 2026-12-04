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

cbuffer ColorLutParams_std140 : register(b4, space0)
{
    float colorLut_size : packoffset(c0);
    float colorLut_intensity : packoffset(c0.y);
    float colorLut_srgbInput : packoffset(c0.z);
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
            float4 _1248 = _572;
            _1248.x = _576.x;
            _1248.y = _576.y;
            _1248.z = _576.z;
            _567 = _1248;
        }
        bool _14;
        if (colorLut_intensity <= 0.0f)
        {
            _14 = true;
        }
        else
        {
            _14 = _567.w <= 0.0f;
        }
        if (_14)
        {
            float2 _1235 = input_maskcoord;
            float4 _1236 = input_lightColor;
            float3 _1237 = input_darkColor;
            float4 _585 = _567;
            float _586;
            if (draw_flags.z != 0.0f)
            {
                float2 _735;
                if (draw_sources.y != 0.0f)
                {
                    _735 = float2(_1235.x, 1.0f - _1235.y);
                }
                else
                {
                    _735 = _1235;
                }
                float4 _756 = maskImage.Sample(_maskImage_sampler, _735);
                if (!(draw_flags.w != 0.0f))
                {
                    float4 _761 = _756;
                    float3 _765 = _761.xyz * _761.w;
                    float4 _1254 = _761;
                    _1254.x = _765.x;
                    _1254.y = _765.y;
                    _1254.z = _765.z;
                    _756 = _1254;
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
            float3 _616 = (_601.xyz * _1236.xyz) + ((_601.w.xxx - _601.xyz) * _1237);
            float4 _1260 = _601;
            _1260.x = _616.x;
            _1260.y = _616.y;
            _1260.z = _616.z;
            float4 _625 = _1260 * _1236.w;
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
                float4 _1266 = _658;
                _1266.x = _660.x;
                _1266.y = _660.y;
                _1266.z = _660.z;
                _587 = _1266;
            }
            entryPointParam_colorLutFragment = _587;
            break;
        }
        float3 _472 = clamp(_567.xyz / _567.w.xxx, 0.0f.xxx, 1.0f.xxx);
        float3 coord;
        if (colorLut_srgbInput > 0.5f)
        {
            float _866 = _472.x;
            float _873;
            if (_866 <= 0.003130800090730190277099609375f)
            {
                _873 = 12.9200000762939453125f * _866;
            }
            else
            {
                _873 = (1.05499994754791259765625f * pow(_866, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _868 = _472.y;
            float _885;
            if (_868 <= 0.003130800090730190277099609375f)
            {
                _885 = 12.9200000762939453125f * _868;
            }
            else
            {
                _885 = (1.05499994754791259765625f * pow(_868, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _870 = _472.z;
            float _897;
            if (_870 <= 0.003130800090730190277099609375f)
            {
                _897 = 12.9200000762939453125f * _870;
            }
            else
            {
                _897 = (1.05499994754791259765625f * pow(_870, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            coord = float3(_873, _885, _897);
        }
        else
        {
            coord = _472;
        }
        float maxIdx = colorLut_size - 1.0f;
        float blue = coord.z * maxIdx;
        float _489 = floor(blue);
        float uBase = (0.5f + (coord.x * maxIdx)) / (colorLut_size * colorLut_size);
        float v = (0.5f + (coord.y * maxIdx)) / colorLut_size;
        float _505 = (_489 / colorLut_size) + uBase;
        float2 _915;
        if (draw_sources.y != 0.0f)
        {
            _915 = float2(_505, 1.0f - v);
        }
        else
        {
            _915 = float2(_505, v);
        }
        float4 _913 = maskImage.Sample(_maskImage_sampler, _915);
        float _510 = (min(_489 + 1.0f, maxIdx) / colorLut_size) + uBase;
        float2 _936;
        if (draw_sources.y != 0.0f)
        {
            _936 = float2(_510, 1.0f - v);
        }
        else
        {
            _936 = float2(_510, v);
        }
        float2 _1241 = input_maskcoord;
        float4 _1242 = input_lightColor;
        float3 _1243 = input_darkColor;
        float4 _951 = float4(lerp(_472, lerp(_913.xyz, maskImage.Sample(_maskImage_sampler, _936).xyz, (blue - _489).xxx), colorLut_intensity.xxx) * _567.w, _567.w);
        float _952;
        if (draw_flags.z != 0.0f)
        {
            float2 _1101;
            if (draw_sources.y != 0.0f)
            {
                _1101 = float2(_1241.x, 1.0f - _1241.y);
            }
            else
            {
                _1101 = _1241;
            }
            float4 _1122 = maskImage.Sample(_maskImage_sampler, _1101);
            if (!(draw_flags.w != 0.0f))
            {
                float4 _1127 = _1122;
                float3 _1131 = _1127.xyz * _1127.w;
                float4 _1272 = _1127;
                _1272.x = _1131.x;
                _1272.y = _1131.y;
                _1272.z = _1131.z;
                _1122 = _1272;
            }
            bool _1035;
            if (draw_flags.z == 2.0f)
            {
                _1035 = true;
            }
            else
            {
                _1035 = draw_flags.z == 4.0f;
            }
            float _1036;
            if (_1035)
            {
                _1036 = dot(_1122.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
            }
            else
            {
                _1036 = _1122.w;
            }
            if (draw_flags.z == 5.0f)
            {
                _1035 = true;
            }
            else
            {
                _1035 = draw_flags.z == 6.0f;
            }
            if (_1035)
            {
                float3 _1037;
                if (_1122.w > 0.0f)
                {
                    _1037 = clamp(_1122.xyz / _1122.w.xxx, 0.0f.xxx, 1.0f.xxx);
                }
                else
                {
                    _1037 = 0.0f.xxx;
                }
                float _1149;
                if (_1037.x <= 0.003130800090730190277099609375f)
                {
                    _1149 = 12.9200000762939453125f * _1037.x;
                }
                else
                {
                    _1149 = (1.05499994754791259765625f * pow(_1037.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _1161;
                if (_1037.y <= 0.003130800090730190277099609375f)
                {
                    _1161 = 12.9200000762939453125f * _1037.y;
                }
                else
                {
                    _1161 = (1.05499994754791259765625f * pow(_1037.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _1173;
                if (_1037.z <= 0.003130800090730190277099609375f)
                {
                    _1173 = 12.9200000762939453125f * _1037.z;
                }
                else
                {
                    _1173 = (1.05499994754791259765625f * pow(_1037.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                _1036 = dot(float3(_1149, _1161, _1173), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _1122.w;
            }
            if (draw_flags.z == 3.0f)
            {
                _1035 = true;
            }
            else
            {
                _1035 = draw_flags.z == 4.0f;
            }
            if (_1035)
            {
                _1035 = true;
            }
            else
            {
                _1035 = draw_flags.z == 6.0f;
            }
            if (_1035)
            {
                _1036 = 1.0f - _1036;
            }
            _952 = _1036;
        }
        else
        {
            _952 = 1.0f;
        }
        float4 _967 = _951;
        float3 _982 = (_967.xyz * _1242.xyz) + ((_967.w.xxx - _967.xyz) * _1243);
        float4 _1278 = _967;
        _1278.x = _982.x;
        _1278.y = _982.y;
        _1278.z = _982.z;
        float4 _991 = _1278 * _1242.w;
        _951 = _991;
        float4 _953 = (_991 * _952) * float4(draw_tint.xyz * draw_tint.w, draw_tint.w);
        bool _954;
        if (draw_sources.w != 0.0f)
        {
            _954 = _953.w > 0.0f;
        }
        else
        {
            _954 = false;
        }
        if (_954)
        {
            float3 _1022 = clamp(_953.xyz / _953.w.xxx, 0.0f.xxx, 1.0f.xxx);
            float _1187 = _1022.x;
            float _1194;
            if (_1187 <= 0.003130800090730190277099609375f)
            {
                _1194 = 12.9200000762939453125f * _1187;
            }
            else
            {
                _1194 = (1.05499994754791259765625f * pow(_1187, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _1189 = _1022.y;
            float _1206;
            if (_1189 <= 0.003130800090730190277099609375f)
            {
                _1206 = 12.9200000762939453125f * _1189;
            }
            else
            {
                _1206 = (1.05499994754791259765625f * pow(_1189, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _1191 = _1022.z;
            float _1218;
            if (_1191 <= 0.003130800090730190277099609375f)
            {
                _1218 = 12.9200000762939453125f * _1191;
            }
            else
            {
                _1218 = (1.05499994754791259765625f * pow(_1191, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float4 _1024 = _953;
            float3 _1026 = float3(_1194, _1206, _1218) * _1024.w;
            float4 _1284 = _1024;
            _1284.x = _1026.x;
            _1284.y = _1026.y;
            _1284.z = _1026.z;
            _953 = _1284;
        }
        entryPointParam_colorLutFragment = _953;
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
