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
static float4 entryPointParam_depthOfFieldFragment;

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
    float4 entryPointParam_depthOfFieldFragment : SV_Target0;
};

uint2 spvTextureSize(Texture2D<float4> Tex, uint Level, out uint Param)
{
    uint2 ret;
    Tex.GetDimensions(Level, ret.x, ret.y, Param);
    return ret;
}

void frag_main()
{
    float2 _826;
    if (draw_sources.x != 0.0f)
    {
        _826 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
    }
    else
    {
        _826 = input_texcoord;
    }
    float4 _850 = image.Sample(_image_sampler, _826);
    if (!(draw_flags.y != 0.0f))
    {
        float4 _855 = _850;
        float3 _859 = _855.xyz * _855.w;
        float4 _1532 = _855;
        _1532.x = _859.x;
        _1532.y = _859.y;
        _1532.z = _859.z;
        _850 = _1532;
    }
    float4 _869;
    do
    {
        bool _893 = draw_g.data[30].w > 0.5f;
        uint _1041_dummy_parameter;
        float2 _895 = float2(uint2(spvTextureSize(image, uint(0), _1041_dummy_parameter)));
        uint _1053_dummy_parameter;
        int2 _897 = int2(uint2(spvTextureSize(maskImage, uint(0), _1053_dummy_parameter)));
        float2 _1094;
        if (draw_sources.y != 0.0f)
        {
            _1094 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
        }
        else
        {
            _1094 = input_texcoord;
        }
        float _1093 = dot(maskImage.Load(int3(int3(clamp(int2(floor(_1094 * float2(_897))), int2(0, 0), _897 - int2(1, 1)), 0).xy, 0)).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
        float _1059;
        if (_893)
        {
            _1059 = draw_g.data[29].w + (_1093 * (draw_g.data[30].x - draw_g.data[29].w));
        }
        else
        {
            _1059 = (draw_g.data[29].w * draw_g.data[30].x) / max(draw_g.data[30].x - (_1093 * (draw_g.data[30].x - draw_g.data[29].w)), 9.9999999747524270787835121154785e-07f);
        }
        float _1112 = _1059 - draw_g.data[29].y;
        float _1115 = clamp(abs(_1112) / draw_g.data[29].z, 0.0f, 1.0f);
        float _1119 = (_1115 * _1115) * (3.0f - (2.0f * _1115));
        float _1109;
        if (_1112 < 0.0f)
        {
            _1109 = (-_1119) * draw_g.data[30].y;
        }
        else
        {
            _1109 = _1119 * draw_g.data[30].z;
        }
        float _900 = abs(_1109);
        float _901 = max(_900, draw_g.data[30].y);
        if (_901 < 0.25f)
        {
            _869 = _850;
            break;
        }
        float _906 = max(0.00999999977648258209228515625f * _1059, 0.001000000047497451305389404296875f);
        int _870 = 0;
        float4 _871 = 0.0f.xxxx;
        float _873 = 0.0f;
        float _874 = 0.0f;
        float4 _872 = _850;
        float _875 = 1.0f;
        float4 _876;
        float _877;
        float _878;
        float4 _879;
        float _880;
        float _1128;
        float2 _1163;
        float _1178;
        float2 _1197;
        for (;;)
        {
            if (!(_870 < 32))
            {
                break;
            }
            float _916 = float(_870);
            float _920 = sqrt((_916 + 0.5f) * 0.03125f) * _901;
            float _921 = _916 * 2.3999631404876708984375f;
            float2 _929 = clamp(input_texcoord + (float2(cos(_921), sin(_921)) * (_920.xx / _895)), 0.0f.xx, 1.0f.xx);
            if (draw_sources.y != 0.0f)
            {
                _1163 = float2(_929.x, 1.0f - _929.y);
            }
            else
            {
                _1163 = _929;
            }
            float _1162 = dot(maskImage.Load(int3(int3(clamp(int2(floor(_1163 * float2(_897))), int2(0, 0), _897 - int2(1, 1)), 0).xy, 0)).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
            if (_893)
            {
                _1128 = draw_g.data[29].w + (_1162 * (draw_g.data[30].x - draw_g.data[29].w));
            }
            else
            {
                _1128 = (draw_g.data[29].w * draw_g.data[30].x) / max(draw_g.data[30].x - (_1162 * (draw_g.data[30].x - draw_g.data[29].w)), 9.9999999747524270787835121154785e-07f);
            }
            float _1181 = _1128 - draw_g.data[29].y;
            float _1184 = clamp(abs(_1181) / draw_g.data[29].z, 0.0f, 1.0f);
            float _1188 = (_1184 * _1184) * (3.0f - (2.0f * _1184));
            if (_1181 < 0.0f)
            {
                _1178 = (-_1188) * draw_g.data[30].y;
            }
            else
            {
                _1178 = _1188 * draw_g.data[30].z;
            }
            float _932 = abs(_1178);
            if (draw_sources.x != 0.0f)
            {
                _1197 = float2(_929.x, 1.0f - _929.y);
            }
            else
            {
                _1197 = _929;
            }
            float4 _1221 = image.SampleLevel(_image_sampler, _1197, 0.0f);
            if (!(draw_flags.y != 0.0f))
            {
                float4 _1226 = _1221;
                float3 _1230 = _1226.xyz * _1226.w;
                float4 _1538 = _1226;
                _1538.x = _1230.x;
                _1538.y = _1230.y;
                _1538.z = _1230.z;
                _1221 = _1538;
            }
            if (_1128 < (_1059 - _906))
            {
                if (_1178 < 0.0f)
                {
                    float _968 = smoothstep(_920 - 0.5f, _920 + 0.5f, _932);
                    if (_968 > 0.0f)
                    {
                        _876 = _871 + (_1221 * _968);
                        _877 = _873 + _968;
                        _878 = _874 + ((_968 * ((_901 * _901) / max(_932 * _932, 1.0f))) * 0.03125f);
                    }
                    else
                    {
                        _876 = _871;
                        _877 = _873;
                        _878 = _874;
                    }
                    _879 = _872;
                    _880 = _875;
                }
                else
                {
                    float _956 = smoothstep(_920 - 0.5f, _920 + 0.5f, _932);
                    _876 = _871;
                    _877 = _873;
                    _878 = _874;
                    _879 = _872 + (_1221 * _956);
                    _880 = _875 + _956;
                }
                _872 = _879;
                _875 = _880;
            }
            else
            {
                float _942 = smoothstep(_920 - 0.5f, _920 + 0.5f, min(_932, _900));
                _876 = _871;
                _877 = _873;
                _878 = _874;
                _872 += (_1221 * _942);
                _875 += _942;
            }
            _870++;
            _871 = _876;
            _873 = _877;
            _874 = _878;
            continue;
        }
        float4 _1007 = _872 / _875.xxxx;
        if (_873 > 0.0f)
        {
            _869 = lerp(_1007, _871 / _873.xxxx, clamp(_874, 0.0f, 1.0f).xxxx);
            break;
        }
        _869 = _1007;
        break;
    } while(false);
    float2 _1523 = input_maskcoord;
    float4 _1524 = input_lightColor;
    float3 _1525 = input_darkColor;
    float4 _1239 = _869;
    float _1240;
    if (draw_flags.z != 0.0f)
    {
        float2 _1389;
        if (draw_sources.y != 0.0f)
        {
            _1389 = float2(_1523.x, 1.0f - _1523.y);
        }
        else
        {
            _1389 = _1523;
        }
        float4 _1410 = maskImage.Sample(_maskImage_sampler, _1389);
        if (!(draw_flags.w != 0.0f))
        {
            float4 _1415 = _1410;
            float3 _1419 = _1415.xyz * _1415.w;
            float4 _1544 = _1415;
            _1544.x = _1419.x;
            _1544.y = _1419.y;
            _1544.z = _1419.z;
            _1410 = _1544;
        }
        bool _1323;
        if (draw_flags.z == 2.0f)
        {
            _1323 = true;
        }
        else
        {
            _1323 = draw_flags.z == 4.0f;
        }
        float _1324;
        if (_1323)
        {
            _1324 = dot(_1410.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
        }
        else
        {
            _1324 = _1410.w;
        }
        if (draw_flags.z == 5.0f)
        {
            _1323 = true;
        }
        else
        {
            _1323 = draw_flags.z == 6.0f;
        }
        if (_1323)
        {
            float3 _1325;
            if (_1410.w > 0.0f)
            {
                _1325 = clamp(_1410.xyz / _1410.w.xxx, 0.0f.xxx, 1.0f.xxx);
            }
            else
            {
                _1325 = 0.0f.xxx;
            }
            float _1437;
            if (_1325.x <= 0.003130800090730190277099609375f)
            {
                _1437 = 12.9200000762939453125f * _1325.x;
            }
            else
            {
                _1437 = (1.05499994754791259765625f * pow(_1325.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _1449;
            if (_1325.y <= 0.003130800090730190277099609375f)
            {
                _1449 = 12.9200000762939453125f * _1325.y;
            }
            else
            {
                _1449 = (1.05499994754791259765625f * pow(_1325.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _1461;
            if (_1325.z <= 0.003130800090730190277099609375f)
            {
                _1461 = 12.9200000762939453125f * _1325.z;
            }
            else
            {
                _1461 = (1.05499994754791259765625f * pow(_1325.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            _1324 = dot(float3(_1437, _1449, _1461), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _1410.w;
        }
        if (draw_flags.z == 3.0f)
        {
            _1323 = true;
        }
        else
        {
            _1323 = draw_flags.z == 4.0f;
        }
        if (_1323)
        {
            _1323 = true;
        }
        else
        {
            _1323 = draw_flags.z == 6.0f;
        }
        if (_1323)
        {
            _1324 = 1.0f - _1324;
        }
        _1240 = _1324;
    }
    else
    {
        _1240 = 1.0f;
    }
    float4 _1255 = _1239;
    float3 _1270 = (_1255.xyz * _1524.xyz) + ((_1255.w.xxx - _1255.xyz) * _1525);
    float4 _1550 = _1255;
    _1550.x = _1270.x;
    _1550.y = _1270.y;
    _1550.z = _1270.z;
    float4 _1279 = _1550 * _1524.w;
    _1239 = _1279;
    float4 _1241 = (_1279 * _1240) * float4(draw_tint.xyz * draw_tint.w, draw_tint.w);
    bool _1242;
    if (draw_sources.w != 0.0f)
    {
        _1242 = _1241.w > 0.0f;
    }
    else
    {
        _1242 = false;
    }
    if (_1242)
    {
        float3 _1310 = clamp(_1241.xyz / _1241.w.xxx, 0.0f.xxx, 1.0f.xxx);
        float _1475 = _1310.x;
        float _1482;
        if (_1475 <= 0.003130800090730190277099609375f)
        {
            _1482 = 12.9200000762939453125f * _1475;
        }
        else
        {
            _1482 = (1.05499994754791259765625f * pow(_1475, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _1477 = _1310.y;
        float _1494;
        if (_1477 <= 0.003130800090730190277099609375f)
        {
            _1494 = 12.9200000762939453125f * _1477;
        }
        else
        {
            _1494 = (1.05499994754791259765625f * pow(_1477, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _1479 = _1310.z;
        float _1506;
        if (_1479 <= 0.003130800090730190277099609375f)
        {
            _1506 = 12.9200000762939453125f * _1479;
        }
        else
        {
            _1506 = (1.05499994754791259765625f * pow(_1479, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float4 _1312 = _1241;
        float3 _1314 = float3(_1482, _1494, _1506) * _1312.w;
        float4 _1556 = _1312;
        _1556.x = _1314.x;
        _1556.y = _1314.y;
        _1556.z = _1314.z;
        _1241 = _1556;
    }
    entryPointParam_depthOfFieldFragment = _1241;
}

SPIRV_Cross_Output main(SPIRV_Cross_Input stage_input)
{
    input_texcoord = stage_input.input_texcoord;
    input_maskcoord = stage_input.input_maskcoord;
    input_lightColor = stage_input.input_lightColor;
    input_darkColor = stage_input.input_darkColor;
    frag_main();
    SPIRV_Cross_Output stage_output;
    stage_output.entryPointParam_depthOfFieldFragment = entryPointParam_depthOfFieldFragment;
    return stage_output;
}
