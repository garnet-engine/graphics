cbuffer SsaoUniforms_std140 : register(b1, space0)
{
    column_major float4x4 ssao_inverseViewProjection : packoffset(c0);
    float4 ssao_eye : packoffset(c4);
    float4 ssao_settings : packoffset(c5);
    float4 ssao_pixel : packoffset(c6);
};

Texture2D<float4> depthImage : register(t0, space0);
SamplerState _depthImage_sampler : register(s0, space0);

static float4 gl_FragCoord;
static float4 entryPointParam_ssaoFragment;

struct SPIRV_Cross_Input
{
    float4 gl_FragCoord : SV_Position;
};

struct SPIRV_Cross_Output
{
    float4 entryPointParam_ssaoFragment : SV_Target0;
};

uint2 spvTextureSize(Texture2D<float4> Tex, uint Level, out uint Param)
{
    uint2 ret;
    Tex.GetDimensions(Level, ret.x, ret.y, Param);
    return ret;
}

void frag_main()
{
    do
    {
        float2 _49 = floor(gl_FragCoord.xy);
        uint _477_dummy_parameter;
        uint2 _477 = spvTextureSize(depthImage, uint(0), _477_dummy_parameter);
        float4 _493 = depthImage.Load(int3(int3(clamp(int2(_49), int2(0, 0), int2(int(_477.x), int(_477.y)) - int2(1, 1)), 0).xy, 0));
        float _495 = _493.x;
        if (_495 >= 1.0f)
        {
            entryPointParam_ssaoFragment = float4(0.0f, 0.0f, 0.0f, 1.0f);
            break;
        }
        float2 _514 = (((_49 + 0.5f.xx) * ssao_pixel.xy) * 2.0f) - 1.0f.xx;
        _514.y = _514.y * ssao_pixel.z;
        float4 _520 = mul(ssao_inverseViewProjection, float4(_514, _495, 1.0f));
        float3 _524 = _520.xyz / _520.w.xxx;
        uint _534_dummy_parameter;
        uint2 _534 = spvTextureSize(depthImage, uint(0), _534_dummy_parameter);
        float4 _550 = depthImage.Load(int3(int3(clamp(int2(_49 + float2(-1.0f, 0.0f)), int2(0, 0), int2(int(_534.x), int(_534.y)) - int2(1, 1)), 0).xy, 0));
        float _552 = _550.x;
        uint _562_dummy_parameter;
        uint2 _562 = spvTextureSize(depthImage, uint(0), _562_dummy_parameter);
        float4 _578 = depthImage.Load(int3(int3(clamp(int2(_49 + float2(1.0f, 0.0f)), int2(0, 0), int2(int(_562.x), int(_562.y)) - int2(1, 1)), 0).xy, 0));
        float _580 = _578.x;
        uint _590_dummy_parameter;
        uint2 _590 = spvTextureSize(depthImage, uint(0), _590_dummy_parameter);
        float4 _606 = depthImage.Load(int3(int3(clamp(int2(_49 + float2(0.0f, -1.0f)), int2(0, 0), int2(int(_590.x), int(_590.y)) - int2(1, 1)), 0).xy, 0));
        float _608 = _606.x;
        uint _618_dummy_parameter;
        uint2 _618 = spvTextureSize(depthImage, uint(0), _618_dummy_parameter);
        float4 _634 = depthImage.Load(int3(int3(clamp(int2(_49 + float2(0.0f, 1.0f)), int2(0, 0), int2(int(_618.x), int(_618.y)) - int2(1, 1)), 0).xy, 0));
        float _636 = _634.x;
        float3 _638;
        do
        {
            float2 _719 = (((_49 + float2(-0.5f, 0.5f)) * ssao_pixel.xy) * 2.0f) - 1.0f.xx;
            _719.y = _719.y * ssao_pixel.z;
            float4 _725 = mul(ssao_inverseViewProjection, float4(_719, _552, 1.0f));
            float2 _748 = (((_49 + float2(1.5f, 0.5f)) * ssao_pixel.xy) * 2.0f) - 1.0f.xx;
            _748.y = _748.y * ssao_pixel.z;
            float4 _754 = mul(ssao_inverseViewProjection, float4(_748, _580, 1.0f));
            float2 _777 = (((_49 + float2(0.5f, -0.5f)) * ssao_pixel.xy) * 2.0f) - 1.0f.xx;
            _777.y = _777.y * ssao_pixel.z;
            float4 _783 = mul(ssao_inverseViewProjection, float4(_777, _608, 1.0f));
            float2 _806 = (((_49 + float2(0.5f, 1.5f)) * ssao_pixel.xy) * 2.0f) - 1.0f.xx;
            _806.y = _806.y * ssao_pixel.z;
            float4 _812 = mul(ssao_inverseViewProjection, float4(_806, _636, 1.0f));
            float3 _639;
            if (abs(_580 - _495) < abs(_552 - _495))
            {
                _639 = (_754.xyz / _754.w.xxx) - _524;
            }
            else
            {
                _639 = _524 - (_725.xyz / _725.w.xxx);
            }
            float3 _640;
            if (abs(_636 - _495) < abs(_608 - _495))
            {
                _640 = (_812.xyz / _812.w.xxx) - _524;
            }
            else
            {
                _640 = _524 - (_783.xyz / _783.w.xxx);
            }
            float3 _682 = cross(_639, _640);
            float _683 = dot(_682, _682);
            if (_683 <= 9.9999999600419720025001879548654e-13f)
            {
                _638 = normalize(ssao_eye.xyz - _524);
                break;
            }
            float3 _690 = _682 * rsqrt(_683);
            float3 _641;
            if (dot(_690, ssao_eye.xyz - _524) < 0.0f)
            {
                _641 = -_690;
            }
            else
            {
                _641 = _690;
            }
            _638 = _641;
            break;
        } while(false);
        float2 _847 = (((_49 + float2(1.5f, 0.5f)) * ssao_pixel.xy) * 2.0f) - 1.0f.xx;
        _847.y = _847.y * ssao_pixel.z;
        float4 _853 = mul(ssao_inverseViewProjection, float4(_847, _495, 1.0f));
        float _828 = clamp(ssao_settings.x / max(length((_853.xyz / _853.w.xxx) - _524), 9.9999997473787516355514526367188e-06f), 2.0f, 32.0f);
        float _863 = frac(52.98291778564453125f * frac(dot(_49, float2(0.067110560834407806396484375f, 0.005837149918079376220703125f))));
        int count = int(ssao_eye.w);
        int i = 0;
        float occSum = 0.0f;
        float maxOcc;
        float maxOcc_1;
        float _922;
        bool _923;
        for (;;)
        {
            if (!(i < 32))
            {
                break;
            }
            if (i >= count)
            {
                break;
            }
            float _315 = float(i);
            float angle = (_315 + _863) * (6.283185482025146484375f / float(count));
            float2 _323 = float2(cos(angle), sin(angle));
            maxOcc = 0.0f;
            int s = 1;
            for (;;)
            {
                bool _25_ladder_break = false;
                do
                {
                    if (!(s <= 2))
                    {
                        _25_ladder_break = true;
                        break;
                    }
                    float2 sq = _49 + (_323 * max((_828 * ((float(s) - 0.5f) + (0.5f * frac((_863 * 7.13000011444091796875f) + (_315 * 0.37000000476837158203125f))))) * 0.5f, 1.0f));
                    uint _873_dummy_parameter;
                    uint2 _873 = spvTextureSize(depthImage, uint(0), _873_dummy_parameter);
                    float4 _889 = depthImage.Load(int3(int3(clamp(int2(sq), int2(0, 0), int2(int(_873.x), int(_873.y)) - int2(1, 1)), 0).xy, 0));
                    float _891 = _889.x;
                    if (_891 >= 1.0f)
                    {
                        maxOcc_1 = maxOcc;
                        break;
                    }
                    float2 _910 = (((sq + 0.5f.xx) * ssao_pixel.xy) * 2.0f) - 1.0f.xx;
                    _910.y = _910.y * ssao_pixel.z;
                    float4 _916 = mul(ssao_inverseViewProjection, float4(_910, _891, 1.0f));
                    do
                    {
                        float3 _930 = (_916.xyz / _916.w.xxx) - _524;
                        float _931 = length(_930);
                        if (_931 < 9.9999997473787516355514526367188e-06f)
                        {
                            _923 = true;
                        }
                        else
                        {
                            _923 = _931 > (ssao_settings.x * 1.5f);
                        }
                        if (_923)
                        {
                            _922 = 0.0f;
                            break;
                        }
                        _922 = max((dot(_930, _638) / _931) - ssao_settings.z, 0.0f) * (1.0f - smoothstep(ssao_settings.x * 0.5f, ssao_settings.x * 1.5f, _931));
                        break;
                    } while(false);
                    maxOcc_1 = max(maxOcc, _922);
                    break;
                } while(false);
                if (_25_ladder_break)
                {
                    break;
                }
                maxOcc = maxOcc_1;
                s++;
                continue;
            }
            i++;
            occSum += maxOcc;
            continue;
        }
        float _427 = clamp(((occSum / float(count)) * 2.0f) * ssao_settings.y, 0.0f, 1.0f);
        if (ssao_settings.w > 0.0f)
        {
            maxOcc = _427 * (1.0f - smoothstep(0.60000002384185791015625f * ssao_settings.w, ssao_settings.w, length(_524 - ssao_eye.xyz)));
        }
        else
        {
            maxOcc = _427;
        }
        entryPointParam_ssaoFragment = float4(maxOcc, 0.0f, 0.0f, 1.0f);
        break;
    } while(false);
}

SPIRV_Cross_Output main(SPIRV_Cross_Input stage_input)
{
    gl_FragCoord = stage_input.gl_FragCoord;
    gl_FragCoord.w = 1.0 / gl_FragCoord.w;
    frag_main();
    SPIRV_Cross_Output stage_output;
    stage_output.entryPointParam_ssaoFragment = entryPointParam_ssaoFragment;
    return stage_output;
}
