cbuffer Draw2D_std140 : register(b2, space0)
{
    column_major float4x4 draw_transform : packoffset(c0);
    float4 draw_region : packoffset(c4);
    float4 draw_tint : packoffset(c5);
    float4 draw_flags : packoffset(c6);
    float4 draw_sources : packoffset(c7);
    float4 draw_target : packoffset(c8);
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
        float2 _549;
        if (draw_sources.x != 0.0f)
        {
            _549 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
        }
        else
        {
            _549 = input_texcoord;
        }
        float4 _573 = image.Sample(_image_sampler, _549);
        if (!(draw_flags.y != 0.0f))
        {
            float4 _578 = _573;
            float3 _582 = _578.xyz * _578.w;
            float4 _1295 = _578;
            _1295.x = _582.x;
            _1295.y = _582.y;
            _1295.z = _582.z;
            _573 = _1295;
        }
        bool _14;
        if (colorLut_intensity <= 0.0f)
        {
            _14 = true;
        }
        else
        {
            _14 = _573.w <= 0.0f;
        }
        if (_14)
        {
            float2 _1282 = input_maskcoord;
            float4 _1283 = input_lightColor;
            float3 _1284 = input_darkColor;
            float4 _591 = _573;
            float _592;
            if (draw_flags.z != 0.0f)
            {
                float2 _741;
                if (draw_sources.y != 0.0f)
                {
                    _741 = float2(_1282.x, 1.0f - _1282.y);
                }
                else
                {
                    _741 = _1282;
                }
                float4 _762 = maskImage.Sample(_maskImage_sampler, _741);
                if (!(draw_flags.w != 0.0f))
                {
                    float4 _767 = _762;
                    float3 _771 = _767.xyz * _767.w;
                    float4 _1301 = _767;
                    _1301.x = _771.x;
                    _1301.y = _771.y;
                    _1301.z = _771.z;
                    _762 = _1301;
                }
                bool _675;
                if (draw_flags.z == 2.0f)
                {
                    _675 = true;
                }
                else
                {
                    _675 = draw_flags.z == 4.0f;
                }
                float _676;
                if (_675)
                {
                    _676 = dot(_762.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
                }
                else
                {
                    _676 = _762.w;
                }
                if (draw_flags.z == 5.0f)
                {
                    _675 = true;
                }
                else
                {
                    _675 = draw_flags.z == 6.0f;
                }
                if (_675)
                {
                    float3 _677;
                    if (_762.w > 0.0f)
                    {
                        _677 = clamp(_762.xyz / _762.w.xxx, 0.0f.xxx, 1.0f.xxx);
                    }
                    else
                    {
                        _677 = 0.0f.xxx;
                    }
                    float _789;
                    if (_677.x <= 0.003130800090730190277099609375f)
                    {
                        _789 = 12.9200000762939453125f * _677.x;
                    }
                    else
                    {
                        _789 = (1.05499994754791259765625f * pow(_677.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                    }
                    float _801;
                    if (_677.y <= 0.003130800090730190277099609375f)
                    {
                        _801 = 12.9200000762939453125f * _677.y;
                    }
                    else
                    {
                        _801 = (1.05499994754791259765625f * pow(_677.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                    }
                    float _813;
                    if (_677.z <= 0.003130800090730190277099609375f)
                    {
                        _813 = 12.9200000762939453125f * _677.z;
                    }
                    else
                    {
                        _813 = (1.05499994754791259765625f * pow(_677.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                    }
                    _676 = dot(float3(_789, _801, _813), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _762.w;
                }
                if (draw_flags.z == 3.0f)
                {
                    _675 = true;
                }
                else
                {
                    _675 = draw_flags.z == 4.0f;
                }
                if (_675)
                {
                    _675 = true;
                }
                else
                {
                    _675 = draw_flags.z == 6.0f;
                }
                if (_675)
                {
                    _676 = 1.0f - _676;
                }
                _592 = _676;
            }
            else
            {
                _592 = 1.0f;
            }
            float4 _607 = _591;
            float3 _622 = (_607.xyz * _1283.xyz) + ((_607.w.xxx - _607.xyz) * _1284);
            float4 _1307 = _607;
            _1307.x = _622.x;
            _1307.y = _622.y;
            _1307.z = _622.z;
            float4 _631 = _1307 * _1283.w;
            _591 = _631;
            float4 _593 = (_631 * _592) * float4(draw_tint.xyz * draw_tint.w, draw_tint.w);
            bool _594;
            if (draw_sources.w != 0.0f)
            {
                _594 = _593.w > 0.0f;
            }
            else
            {
                _594 = false;
            }
            if (_594)
            {
                float3 _662 = clamp(_593.xyz / _593.w.xxx, 0.0f.xxx, 1.0f.xxx);
                float _827 = _662.x;
                float _834;
                if (_827 <= 0.003130800090730190277099609375f)
                {
                    _834 = 12.9200000762939453125f * _827;
                }
                else
                {
                    _834 = (1.05499994754791259765625f * pow(_827, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _829 = _662.y;
                float _846;
                if (_829 <= 0.003130800090730190277099609375f)
                {
                    _846 = 12.9200000762939453125f * _829;
                }
                else
                {
                    _846 = (1.05499994754791259765625f * pow(_829, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _831 = _662.z;
                float _858;
                if (_831 <= 0.003130800090730190277099609375f)
                {
                    _858 = 12.9200000762939453125f * _831;
                }
                else
                {
                    _858 = (1.05499994754791259765625f * pow(_831, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float4 _664 = _593;
                float3 _666 = float3(_834, _846, _858) * _664.w;
                float4 _1313 = _664;
                _1313.x = _666.x;
                _1313.y = _666.y;
                _1313.z = _666.z;
                _593 = _1313;
            }
            entryPointParam_colorLutFragment = _593;
            break;
        }
        float3 _463 = clamp(_573.xyz / _573.w.xxx, 0.0f.xxx, 1.0f.xxx);
        float3 _870;
        if (colorLut_srgbInput > 0.5f)
        {
            float _913 = _463.x;
            float _920;
            if (_913 <= 0.003130800090730190277099609375f)
            {
                _920 = 12.9200000762939453125f * _913;
            }
            else
            {
                _920 = (1.05499994754791259765625f * pow(_913, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _915 = _463.y;
            float _932;
            if (_915 <= 0.003130800090730190277099609375f)
            {
                _932 = 12.9200000762939453125f * _915;
            }
            else
            {
                _932 = (1.05499994754791259765625f * pow(_915, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _917 = _463.z;
            float _944;
            if (_917 <= 0.003130800090730190277099609375f)
            {
                _944 = 12.9200000762939453125f * _917;
            }
            else
            {
                _944 = (1.05499994754791259765625f * pow(_917, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            _870 = float3(_920, _932, _944);
        }
        else
        {
            _870 = _463;
        }
        float _878 = colorLut_size - 1.0f;
        float _881 = _870.z * _878;
        float _882 = floor(_881);
        float _891 = (0.5f + (_870.x * _878)) / (colorLut_size * colorLut_size);
        float _896 = (0.5f + (_870.y * _878)) / colorLut_size;
        float _898 = (_882 / colorLut_size) + _891;
        float2 _962;
        if (draw_sources.y != 0.0f)
        {
            _962 = float2(_898, 1.0f - _896);
        }
        else
        {
            _962 = float2(_898, _896);
        }
        float4 _960 = maskImage.Sample(_maskImage_sampler, _962);
        float _903 = (min(_882 + 1.0f, _878) / colorLut_size) + _891;
        float2 _983;
        if (draw_sources.y != 0.0f)
        {
            _983 = float2(_903, 1.0f - _896);
        }
        else
        {
            _983 = float2(_903, _896);
        }
        float2 _1288 = input_maskcoord;
        float4 _1289 = input_lightColor;
        float3 _1290 = input_darkColor;
        float4 _998 = float4(lerp(_463, lerp(_960.xyz, maskImage.Sample(_maskImage_sampler, _983).xyz, (_881 - _882).xxx), colorLut_intensity.xxx) * _573.w, _573.w);
        float _999;
        if (draw_flags.z != 0.0f)
        {
            float2 _1148;
            if (draw_sources.y != 0.0f)
            {
                _1148 = float2(_1288.x, 1.0f - _1288.y);
            }
            else
            {
                _1148 = _1288;
            }
            float4 _1169 = maskImage.Sample(_maskImage_sampler, _1148);
            if (!(draw_flags.w != 0.0f))
            {
                float4 _1174 = _1169;
                float3 _1178 = _1174.xyz * _1174.w;
                float4 _1319 = _1174;
                _1319.x = _1178.x;
                _1319.y = _1178.y;
                _1319.z = _1178.z;
                _1169 = _1319;
            }
            bool _1082;
            if (draw_flags.z == 2.0f)
            {
                _1082 = true;
            }
            else
            {
                _1082 = draw_flags.z == 4.0f;
            }
            float _1083;
            if (_1082)
            {
                _1083 = dot(_1169.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
            }
            else
            {
                _1083 = _1169.w;
            }
            if (draw_flags.z == 5.0f)
            {
                _1082 = true;
            }
            else
            {
                _1082 = draw_flags.z == 6.0f;
            }
            if (_1082)
            {
                float3 _1084;
                if (_1169.w > 0.0f)
                {
                    _1084 = clamp(_1169.xyz / _1169.w.xxx, 0.0f.xxx, 1.0f.xxx);
                }
                else
                {
                    _1084 = 0.0f.xxx;
                }
                float _1196;
                if (_1084.x <= 0.003130800090730190277099609375f)
                {
                    _1196 = 12.9200000762939453125f * _1084.x;
                }
                else
                {
                    _1196 = (1.05499994754791259765625f * pow(_1084.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _1208;
                if (_1084.y <= 0.003130800090730190277099609375f)
                {
                    _1208 = 12.9200000762939453125f * _1084.y;
                }
                else
                {
                    _1208 = (1.05499994754791259765625f * pow(_1084.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _1220;
                if (_1084.z <= 0.003130800090730190277099609375f)
                {
                    _1220 = 12.9200000762939453125f * _1084.z;
                }
                else
                {
                    _1220 = (1.05499994754791259765625f * pow(_1084.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                _1083 = dot(float3(_1196, _1208, _1220), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _1169.w;
            }
            if (draw_flags.z == 3.0f)
            {
                _1082 = true;
            }
            else
            {
                _1082 = draw_flags.z == 4.0f;
            }
            if (_1082)
            {
                _1082 = true;
            }
            else
            {
                _1082 = draw_flags.z == 6.0f;
            }
            if (_1082)
            {
                _1083 = 1.0f - _1083;
            }
            _999 = _1083;
        }
        else
        {
            _999 = 1.0f;
        }
        float4 _1014 = _998;
        float3 _1029 = (_1014.xyz * _1289.xyz) + ((_1014.w.xxx - _1014.xyz) * _1290);
        float4 _1325 = _1014;
        _1325.x = _1029.x;
        _1325.y = _1029.y;
        _1325.z = _1029.z;
        float4 _1038 = _1325 * _1289.w;
        _998 = _1038;
        float4 _1000 = (_1038 * _999) * float4(draw_tint.xyz * draw_tint.w, draw_tint.w);
        bool _1001;
        if (draw_sources.w != 0.0f)
        {
            _1001 = _1000.w > 0.0f;
        }
        else
        {
            _1001 = false;
        }
        if (_1001)
        {
            float3 _1069 = clamp(_1000.xyz / _1000.w.xxx, 0.0f.xxx, 1.0f.xxx);
            float _1234 = _1069.x;
            float _1241;
            if (_1234 <= 0.003130800090730190277099609375f)
            {
                _1241 = 12.9200000762939453125f * _1234;
            }
            else
            {
                _1241 = (1.05499994754791259765625f * pow(_1234, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _1236 = _1069.y;
            float _1253;
            if (_1236 <= 0.003130800090730190277099609375f)
            {
                _1253 = 12.9200000762939453125f * _1236;
            }
            else
            {
                _1253 = (1.05499994754791259765625f * pow(_1236, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _1238 = _1069.z;
            float _1265;
            if (_1238 <= 0.003130800090730190277099609375f)
            {
                _1265 = 12.9200000762939453125f * _1238;
            }
            else
            {
                _1265 = (1.05499994754791259765625f * pow(_1238, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float4 _1071 = _1000;
            float3 _1073 = float3(_1241, _1253, _1265) * _1071.w;
            float4 _1331 = _1071;
            _1331.x = _1073.x;
            _1331.y = _1073.y;
            _1331.z = _1073.z;
            _1000 = _1331;
        }
        entryPointParam_colorLutFragment = _1000;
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
