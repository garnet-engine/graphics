cbuffer Draw2D_std140 : register(b2, space0)
{
    column_major float4x4 draw_transform : packoffset(c0);
    float4 draw_region : packoffset(c4);
    float4 draw_tint : packoffset(c5);
    float4 draw_flags : packoffset(c6);
    float4 draw_sources : packoffset(c7);
    float4 draw_target : packoffset(c8);
};

cbuffer BloomThresholdParams_std140 : register(b4, space0)
{
    float bloomThreshold_threshold : packoffset(c0);
    float bloomThreshold_knee : packoffset(c0.y);
};

Texture2D<float4> image : register(t0, space0);
SamplerState _image_sampler : register(s0, space0);
Texture2D<float4> maskImage : register(t1, space0);
SamplerState _maskImage_sampler : register(s1, space0);

static float2 input_texcoord;
static float2 input_maskcoord;
static float4 input_lightColor;
static float3 input_darkColor;
static float4 entryPointParam_bloomThresholdFragment;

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
    float4 entryPointParam_bloomThresholdFragment : SV_Target0;
};

void frag_main()
{
    float2 _508;
    if (draw_sources.x != 0.0f)
    {
        _508 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
    }
    else
    {
        _508 = input_texcoord;
    }
    float4 _532 = image.Sample(_image_sampler, _508);
    if (!(draw_flags.y != 0.0f))
    {
        float4 _537 = _532;
        float3 _541 = _537.xyz * _537.w;
        float4 _841 = _537;
        _841.x = _541.x;
        _841.y = _541.y;
        _841.z = _541.z;
        _532 = _841;
    }
    float3 straight;
    if (_532.w > 0.0f)
    {
        straight = max(_532.xyz / _532.w.xxx, 0.0f.xxx);
    }
    else
    {
        straight = 0.0f.xxx;
    }
    float _150 = dot(straight, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
    float _163 = _150 - bloomThreshold_threshold;
    float _167 = clamp(_163 + bloomThreshold_knee, 0.0f, 2.0f * bloomThreshold_knee);
    float soft;
    if (bloomThreshold_knee > 0.0f)
    {
        soft = (_167 * _167) / ((4.0f * bloomThreshold_knee) + 9.9999997473787516355514526367188e-06f);
    }
    else
    {
        soft = 0.0f;
    }
    float scale;
    if (_150 > 9.9999997473787516355514526367188e-06f)
    {
        scale = max(soft, _163) / _150;
    }
    else
    {
        scale = 0.0f;
    }
    float2 _834 = input_maskcoord;
    float4 _835 = input_lightColor;
    float3 _836 = input_darkColor;
    float4 _550 = float4((straight * scale) * _532.w, _532.w);
    float _551;
    if (draw_flags.z != 0.0f)
    {
        float2 _700;
        if (draw_sources.y != 0.0f)
        {
            _700 = float2(_834.x, 1.0f - _834.y);
        }
        else
        {
            _700 = _834;
        }
        float4 _721 = maskImage.Sample(_maskImage_sampler, _700);
        if (!(draw_flags.w != 0.0f))
        {
            float4 _726 = _721;
            float3 _730 = _726.xyz * _726.w;
            float4 _847 = _726;
            _847.x = _730.x;
            _847.y = _730.y;
            _847.z = _730.z;
            _721 = _847;
        }
        bool _634;
        if (draw_flags.z == 2.0f)
        {
            _634 = true;
        }
        else
        {
            _634 = draw_flags.z == 4.0f;
        }
        float _635;
        if (_634)
        {
            _635 = dot(_721.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
        }
        else
        {
            _635 = _721.w;
        }
        if (draw_flags.z == 5.0f)
        {
            _634 = true;
        }
        else
        {
            _634 = draw_flags.z == 6.0f;
        }
        if (_634)
        {
            float3 _636;
            if (_721.w > 0.0f)
            {
                _636 = clamp(_721.xyz / _721.w.xxx, 0.0f.xxx, 1.0f.xxx);
            }
            else
            {
                _636 = 0.0f.xxx;
            }
            float _748;
            if (_636.x <= 0.003130800090730190277099609375f)
            {
                _748 = 12.9200000762939453125f * _636.x;
            }
            else
            {
                _748 = (1.05499994754791259765625f * pow(_636.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _760;
            if (_636.y <= 0.003130800090730190277099609375f)
            {
                _760 = 12.9200000762939453125f * _636.y;
            }
            else
            {
                _760 = (1.05499994754791259765625f * pow(_636.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _772;
            if (_636.z <= 0.003130800090730190277099609375f)
            {
                _772 = 12.9200000762939453125f * _636.z;
            }
            else
            {
                _772 = (1.05499994754791259765625f * pow(_636.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            _635 = dot(float3(_748, _760, _772), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _721.w;
        }
        if (draw_flags.z == 3.0f)
        {
            _634 = true;
        }
        else
        {
            _634 = draw_flags.z == 4.0f;
        }
        if (_634)
        {
            _634 = true;
        }
        else
        {
            _634 = draw_flags.z == 6.0f;
        }
        if (_634)
        {
            _635 = 1.0f - _635;
        }
        _551 = _635;
    }
    else
    {
        _551 = 1.0f;
    }
    float4 _566 = _550;
    float3 _581 = (_566.xyz * _835.xyz) + ((_566.w.xxx - _566.xyz) * _836);
    float4 _853 = _566;
    _853.x = _581.x;
    _853.y = _581.y;
    _853.z = _581.z;
    float4 _590 = _853 * _835.w;
    _550 = _590;
    float4 _552 = (_590 * _551) * float4(draw_tint.xyz * draw_tint.w, draw_tint.w);
    bool _553;
    if (draw_sources.w != 0.0f)
    {
        _553 = _552.w > 0.0f;
    }
    else
    {
        _553 = false;
    }
    if (_553)
    {
        float3 _621 = clamp(_552.xyz / _552.w.xxx, 0.0f.xxx, 1.0f.xxx);
        float _786 = _621.x;
        float _793;
        if (_786 <= 0.003130800090730190277099609375f)
        {
            _793 = 12.9200000762939453125f * _786;
        }
        else
        {
            _793 = (1.05499994754791259765625f * pow(_786, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _788 = _621.y;
        float _805;
        if (_788 <= 0.003130800090730190277099609375f)
        {
            _805 = 12.9200000762939453125f * _788;
        }
        else
        {
            _805 = (1.05499994754791259765625f * pow(_788, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _790 = _621.z;
        float _817;
        if (_790 <= 0.003130800090730190277099609375f)
        {
            _817 = 12.9200000762939453125f * _790;
        }
        else
        {
            _817 = (1.05499994754791259765625f * pow(_790, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float4 _623 = _552;
        float3 _625 = float3(_793, _805, _817) * _623.w;
        float4 _859 = _623;
        _859.x = _625.x;
        _859.y = _625.y;
        _859.z = _625.z;
        _552 = _859;
    }
    entryPointParam_bloomThresholdFragment = _552;
}

SPIRV_Cross_Output main(SPIRV_Cross_Input stage_input)
{
    input_texcoord = stage_input.input_texcoord;
    input_maskcoord = stage_input.input_maskcoord;
    input_lightColor = stage_input.input_lightColor;
    input_darkColor = stage_input.input_darkColor;
    frag_main();
    SPIRV_Cross_Output stage_output;
    stage_output.entryPointParam_bloomThresholdFragment = entryPointParam_bloomThresholdFragment;
    return stage_output;
}
