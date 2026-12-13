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
        float2 _639;
        if (draw_sources.x != 0.0f)
        {
            _639 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
        }
        else
        {
            _639 = input_texcoord;
        }
        float4 _663 = image.Sample(_image_sampler, _639);
        if (!(draw_flags.y != 0.0f))
        {
            float4 _668 = _663;
            float3 _672 = _668.xyz * _668.w;
            float4 _1351 = _668;
            _1351.x = _672.x;
            _1351.y = _672.y;
            _1351.z = _672.z;
            _663 = _1351;
        }
        if (_663.w <= 0.0f)
        {
            float2 _1324 = input_maskcoord;
            float4 _1325 = input_lightColor;
            float3 _1326 = input_darkColor;
            float4 _681 = 0.0f.xxxx;
            float _682;
            if (draw_flags.z != 0.0f)
            {
                float2 _831;
                if (draw_sources.y != 0.0f)
                {
                    _831 = float2(_1324.x, 1.0f - _1324.y);
                }
                else
                {
                    _831 = _1324;
                }
                float4 _852 = maskImage.Sample(_maskImage_sampler, _831);
                if (!(draw_flags.w != 0.0f))
                {
                    float4 _857 = _852;
                    float3 _861 = _857.xyz * _857.w;
                    float4 _1357 = _857;
                    _1357.x = _861.x;
                    _1357.y = _861.y;
                    _1357.z = _861.z;
                    _852 = _1357;
                }
                bool _765;
                if (draw_flags.z == 2.0f)
                {
                    _765 = true;
                }
                else
                {
                    _765 = draw_flags.z == 4.0f;
                }
                float _766;
                if (_765)
                {
                    _766 = dot(_852.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
                }
                else
                {
                    _766 = _852.w;
                }
                if (draw_flags.z == 5.0f)
                {
                    _765 = true;
                }
                else
                {
                    _765 = draw_flags.z == 6.0f;
                }
                if (_765)
                {
                    float3 _767;
                    if (_852.w > 0.0f)
                    {
                        _767 = clamp(_852.xyz / _852.w.xxx, 0.0f.xxx, 1.0f.xxx);
                    }
                    else
                    {
                        _767 = 0.0f.xxx;
                    }
                    float _879;
                    if (_767.x <= 0.003130800090730190277099609375f)
                    {
                        _879 = 12.9200000762939453125f * _767.x;
                    }
                    else
                    {
                        _879 = (1.05499994754791259765625f * pow(_767.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                    }
                    float _891;
                    if (_767.y <= 0.003130800090730190277099609375f)
                    {
                        _891 = 12.9200000762939453125f * _767.y;
                    }
                    else
                    {
                        _891 = (1.05499994754791259765625f * pow(_767.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                    }
                    float _903;
                    if (_767.z <= 0.003130800090730190277099609375f)
                    {
                        _903 = 12.9200000762939453125f * _767.z;
                    }
                    else
                    {
                        _903 = (1.05499994754791259765625f * pow(_767.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                    }
                    _766 = dot(float3(_879, _891, _903), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _852.w;
                }
                if (draw_flags.z == 3.0f)
                {
                    _765 = true;
                }
                else
                {
                    _765 = draw_flags.z == 4.0f;
                }
                if (_765)
                {
                    _765 = true;
                }
                else
                {
                    _765 = draw_flags.z == 6.0f;
                }
                if (_765)
                {
                    _766 = 1.0f - _766;
                }
                _682 = _766;
            }
            else
            {
                _682 = 1.0f;
            }
            float4 _697 = _681;
            float3 _712 = (_697.xyz * _1325.xyz) + ((_697.w.xxx - _697.xyz) * _1326);
            float4 _1363 = _697;
            _1363.x = _712.x;
            _1363.y = _712.y;
            _1363.z = _712.z;
            float4 _721 = _1363 * _1325.w;
            _681 = _721;
            float4 _683 = (_721 * _682) * float4(draw_tint.xyz * draw_tint.w, draw_tint.w);
            bool _684;
            if (draw_sources.w != 0.0f)
            {
                _684 = _683.w > 0.0f;
            }
            else
            {
                _684 = false;
            }
            if (_684)
            {
                float3 _752 = clamp(_683.xyz / _683.w.xxx, 0.0f.xxx, 1.0f.xxx);
                float _917 = _752.x;
                float _924;
                if (_917 <= 0.003130800090730190277099609375f)
                {
                    _924 = 12.9200000762939453125f * _917;
                }
                else
                {
                    _924 = (1.05499994754791259765625f * pow(_917, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _919 = _752.y;
                float _936;
                if (_919 <= 0.003130800090730190277099609375f)
                {
                    _936 = 12.9200000762939453125f * _919;
                }
                else
                {
                    _936 = (1.05499994754791259765625f * pow(_919, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _921 = _752.z;
                float _948;
                if (_921 <= 0.003130800090730190277099609375f)
                {
                    _948 = 12.9200000762939453125f * _921;
                }
                else
                {
                    _948 = (1.05499994754791259765625f * pow(_921, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float4 _754 = _683;
                float3 _756 = float3(_924, _936, _948) * _754.w;
                float4 _1369 = _754;
                _1369.x = _756.x;
                _1369.y = _756.y;
                _1369.z = _756.z;
                _683 = _1369;
            }
            entryPointParam_toneMapFragment = _683;
            break;
        }
        float3 exposed = max(_663.xyz / _663.w.xxx, 0.0f.xxx) * toneMap_exposure;
        float3 _960;
        if (toneMap_curve > 2.5f)
        {
            float3 _1013 = clamp(log2(max(float3(dot(exposed, float3(0.842479050159454345703125f, 0.0784336030483245849609375f, 0.079223744571208953857421875f)), dot(exposed, float3(0.0423282422125339508056640625f, 0.87846863269805908203125f, 0.07916612923145294189453125f)), dot(exposed, float3(0.0423756539821624755859375f, 0.0784336030483245849609375f, 0.8791429996490478515625f))), 1.0000000133514319600180897396058e-10f.xxx)), (-12.47393035888671875f).xxx, 4.026069164276123046875f.xxx) + 12.47393035888671875f.xxx;
            float3 _1015 = _1013 * 0.060606062412261962890625f.xxx;
            float3 _1346 = _1013 * _1013;
            float3 _1016 = 0.0036730947904288768768310546875f.xxx * _1346;
            float3 _1017 = 1.3491625395545270293951034545898e-05f.xxx * (_1346 * _1346);
            float3 _1033 = (((((((_1017 * 15.5f) * _1016) - ((_1017 * 40.1399993896484375f) * _1015)) + (_1017 * 31.95999908447265625f)) - ((_1016 * 6.868000030517578125f) * _1015)) + (_1016 * 0.4298000037670135498046875f)) + (_1015 * 0.119099996984004974365234375f)) - 0.002319999970495700836181640625f.xxx;
            _960 = pow(clamp(float3(dot(_1033, float3(1.19687902927398681640625f, -0.0980208814144134521484375f, -0.099029742181301116943359375f)), dot(_1033, float3(-0.0528968535363674163818359375f, 1.1519031524658203125f, -0.098961174488067626953125f)), dot(_1033, float3(-0.0529716350138187408447265625f, -0.098043449223041534423828125f, 1.1510736942291259765625f))), 0.0f.xxx, 1.0f.xxx), 2.2000000476837158203125f.xxx);
        }
        else
        {
            if (toneMap_curve > 1.5f)
            {
                _960 = clamp((exposed * ((exposed * 2.5099999904632568359375f) + 0.02999999932944774627685546875f.xxx)) / ((exposed * ((exposed * 2.4300000667572021484375f) + 0.589999973773956298828125f.xxx)) + 0.14000000059604644775390625f.xxx), 0.0f.xxx, 1.0f.xxx);
            }
            else
            {
                if (toneMap_curve > 0.5f)
                {
                    float _984 = dot(exposed, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
                    _960 = clamp(exposed * ((_984 / (1.0f + (_984 * 0.550000011920928955078125f))) / max(_984, 9.9999997473787516355514526367188e-06f)), 0.0f.xxx, 1.0f.xxx);
                }
                else
                {
                    _960 = 1.0f.xxx - (1.0f.xxx / (1.0f.xxx + exposed));
                }
            }
        }
        float2 _1330 = input_maskcoord;
        float4 _1331 = input_lightColor;
        float3 _1332 = input_darkColor;
        float4 _1040 = float4(_960 * _663.w, _663.w);
        float _1041;
        if (draw_flags.z != 0.0f)
        {
            float2 _1190;
            if (draw_sources.y != 0.0f)
            {
                _1190 = float2(_1330.x, 1.0f - _1330.y);
            }
            else
            {
                _1190 = _1330;
            }
            float4 _1211 = maskImage.Sample(_maskImage_sampler, _1190);
            if (!(draw_flags.w != 0.0f))
            {
                float4 _1216 = _1211;
                float3 _1220 = _1216.xyz * _1216.w;
                float4 _1375 = _1216;
                _1375.x = _1220.x;
                _1375.y = _1220.y;
                _1375.z = _1220.z;
                _1211 = _1375;
            }
            bool _1124;
            if (draw_flags.z == 2.0f)
            {
                _1124 = true;
            }
            else
            {
                _1124 = draw_flags.z == 4.0f;
            }
            float _1125;
            if (_1124)
            {
                _1125 = dot(_1211.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
            }
            else
            {
                _1125 = _1211.w;
            }
            if (draw_flags.z == 5.0f)
            {
                _1124 = true;
            }
            else
            {
                _1124 = draw_flags.z == 6.0f;
            }
            if (_1124)
            {
                float3 _1126;
                if (_1211.w > 0.0f)
                {
                    _1126 = clamp(_1211.xyz / _1211.w.xxx, 0.0f.xxx, 1.0f.xxx);
                }
                else
                {
                    _1126 = 0.0f.xxx;
                }
                float _1238;
                if (_1126.x <= 0.003130800090730190277099609375f)
                {
                    _1238 = 12.9200000762939453125f * _1126.x;
                }
                else
                {
                    _1238 = (1.05499994754791259765625f * pow(_1126.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _1250;
                if (_1126.y <= 0.003130800090730190277099609375f)
                {
                    _1250 = 12.9200000762939453125f * _1126.y;
                }
                else
                {
                    _1250 = (1.05499994754791259765625f * pow(_1126.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _1262;
                if (_1126.z <= 0.003130800090730190277099609375f)
                {
                    _1262 = 12.9200000762939453125f * _1126.z;
                }
                else
                {
                    _1262 = (1.05499994754791259765625f * pow(_1126.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                _1125 = dot(float3(_1238, _1250, _1262), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _1211.w;
            }
            if (draw_flags.z == 3.0f)
            {
                _1124 = true;
            }
            else
            {
                _1124 = draw_flags.z == 4.0f;
            }
            if (_1124)
            {
                _1124 = true;
            }
            else
            {
                _1124 = draw_flags.z == 6.0f;
            }
            if (_1124)
            {
                _1125 = 1.0f - _1125;
            }
            _1041 = _1125;
        }
        else
        {
            _1041 = 1.0f;
        }
        float4 _1056 = _1040;
        float3 _1071 = (_1056.xyz * _1331.xyz) + ((_1056.w.xxx - _1056.xyz) * _1332);
        float4 _1381 = _1056;
        _1381.x = _1071.x;
        _1381.y = _1071.y;
        _1381.z = _1071.z;
        float4 _1080 = _1381 * _1331.w;
        _1040 = _1080;
        float4 _1042 = (_1080 * _1041) * float4(draw_tint.xyz * draw_tint.w, draw_tint.w);
        bool _1043;
        if (draw_sources.w != 0.0f)
        {
            _1043 = _1042.w > 0.0f;
        }
        else
        {
            _1043 = false;
        }
        if (_1043)
        {
            float3 _1111 = clamp(_1042.xyz / _1042.w.xxx, 0.0f.xxx, 1.0f.xxx);
            float _1276 = _1111.x;
            float _1283;
            if (_1276 <= 0.003130800090730190277099609375f)
            {
                _1283 = 12.9200000762939453125f * _1276;
            }
            else
            {
                _1283 = (1.05499994754791259765625f * pow(_1276, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _1278 = _1111.y;
            float _1295;
            if (_1278 <= 0.003130800090730190277099609375f)
            {
                _1295 = 12.9200000762939453125f * _1278;
            }
            else
            {
                _1295 = (1.05499994754791259765625f * pow(_1278, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _1280 = _1111.z;
            float _1307;
            if (_1280 <= 0.003130800090730190277099609375f)
            {
                _1307 = 12.9200000762939453125f * _1280;
            }
            else
            {
                _1307 = (1.05499994754791259765625f * pow(_1280, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float4 _1113 = _1042;
            float3 _1115 = float3(_1283, _1295, _1307) * _1113.w;
            float4 _1387 = _1113;
            _1387.x = _1115.x;
            _1387.y = _1115.y;
            _1387.z = _1115.z;
            _1042 = _1387;
        }
        entryPointParam_toneMapFragment = _1042;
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
