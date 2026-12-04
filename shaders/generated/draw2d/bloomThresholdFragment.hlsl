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
    float2 _511;
    if (draw_sources.x != 0.0f)
    {
        _511 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
    }
    else
    {
        _511 = input_texcoord;
    }
    float4 _535 = image.Sample(_image_sampler, _511);
    if (!(draw_flags.y != 0.0f))
    {
        float4 _540 = _535;
        float3 _544 = _540.xyz * _540.w;
        float4 _844 = _540;
        _844.x = _544.x;
        _844.y = _544.y;
        _844.z = _544.z;
        _535 = _844;
    }
    float3 straight;
    if (_535.w > 0.0f)
    {
        straight = max(_535.xyz / _535.w.xxx, 0.0f.xxx);
    }
    else
    {
        straight = 0.0f.xxx;
    }
    float _153 = dot(straight, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
    float _166 = _153 - bloomThreshold_threshold;
    float _170 = clamp(_166 + bloomThreshold_knee, 0.0f, 2.0f * bloomThreshold_knee);
    float soft;
    if (bloomThreshold_knee > 0.0f)
    {
        soft = (_170 * _170) / ((4.0f * bloomThreshold_knee) + 9.9999997473787516355514526367188e-06f);
    }
    else
    {
        soft = 0.0f;
    }
    float scale;
    if (_153 > 9.9999997473787516355514526367188e-06f)
    {
        scale = max(soft, _166) / _153;
    }
    else
    {
        scale = 0.0f;
    }
    float2 _837 = input_maskcoord;
    float4 _838 = input_lightColor;
    float3 _839 = input_darkColor;
    float4 _553 = float4((straight * scale) * _535.w, _535.w);
    float _554;
    if (draw_flags.z != 0.0f)
    {
        float2 _703;
        if (draw_sources.y != 0.0f)
        {
            _703 = float2(_837.x, 1.0f - _837.y);
        }
        else
        {
            _703 = _837;
        }
        float4 _724 = maskImage.Sample(_maskImage_sampler, _703);
        if (!(draw_flags.w != 0.0f))
        {
            float4 _729 = _724;
            float3 _733 = _729.xyz * _729.w;
            float4 _850 = _729;
            _850.x = _733.x;
            _850.y = _733.y;
            _850.z = _733.z;
            _724 = _850;
        }
        bool _637;
        if (draw_flags.z == 2.0f)
        {
            _637 = true;
        }
        else
        {
            _637 = draw_flags.z == 4.0f;
        }
        float _638;
        if (_637)
        {
            _638 = dot(_724.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
        }
        else
        {
            _638 = _724.w;
        }
        if (draw_flags.z == 5.0f)
        {
            _637 = true;
        }
        else
        {
            _637 = draw_flags.z == 6.0f;
        }
        if (_637)
        {
            float3 _639;
            if (_724.w > 0.0f)
            {
                _639 = clamp(_724.xyz / _724.w.xxx, 0.0f.xxx, 1.0f.xxx);
            }
            else
            {
                _639 = 0.0f.xxx;
            }
            float _751;
            if (_639.x <= 0.003130800090730190277099609375f)
            {
                _751 = 12.9200000762939453125f * _639.x;
            }
            else
            {
                _751 = (1.05499994754791259765625f * pow(_639.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _763;
            if (_639.y <= 0.003130800090730190277099609375f)
            {
                _763 = 12.9200000762939453125f * _639.y;
            }
            else
            {
                _763 = (1.05499994754791259765625f * pow(_639.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _775;
            if (_639.z <= 0.003130800090730190277099609375f)
            {
                _775 = 12.9200000762939453125f * _639.z;
            }
            else
            {
                _775 = (1.05499994754791259765625f * pow(_639.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            _638 = dot(float3(_751, _763, _775), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _724.w;
        }
        if (draw_flags.z == 3.0f)
        {
            _637 = true;
        }
        else
        {
            _637 = draw_flags.z == 4.0f;
        }
        if (_637)
        {
            _637 = true;
        }
        else
        {
            _637 = draw_flags.z == 6.0f;
        }
        if (_637)
        {
            _638 = 1.0f - _638;
        }
        _554 = _638;
    }
    else
    {
        _554 = 1.0f;
    }
    float4 _569 = _553;
    float3 _584 = (_569.xyz * _838.xyz) + ((_569.w.xxx - _569.xyz) * _839);
    float4 _856 = _569;
    _856.x = _584.x;
    _856.y = _584.y;
    _856.z = _584.z;
    float4 _593 = _856 * _838.w;
    _553 = _593;
    float4 _555 = (_593 * _554) * float4(draw_tint.xyz * draw_tint.w, draw_tint.w);
    bool _556;
    if (draw_sources.w != 0.0f)
    {
        _556 = _555.w > 0.0f;
    }
    else
    {
        _556 = false;
    }
    if (_556)
    {
        float3 _624 = clamp(_555.xyz / _555.w.xxx, 0.0f.xxx, 1.0f.xxx);
        float _789 = _624.x;
        float _796;
        if (_789 <= 0.003130800090730190277099609375f)
        {
            _796 = 12.9200000762939453125f * _789;
        }
        else
        {
            _796 = (1.05499994754791259765625f * pow(_789, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _791 = _624.y;
        float _808;
        if (_791 <= 0.003130800090730190277099609375f)
        {
            _808 = 12.9200000762939453125f * _791;
        }
        else
        {
            _808 = (1.05499994754791259765625f * pow(_791, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _793 = _624.z;
        float _820;
        if (_793 <= 0.003130800090730190277099609375f)
        {
            _820 = 12.9200000762939453125f * _793;
        }
        else
        {
            _820 = (1.05499994754791259765625f * pow(_793, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float4 _626 = _555;
        float3 _628 = float3(_796, _808, _820) * _626.w;
        float4 _862 = _626;
        _862.x = _628.x;
        _862.y = _628.y;
        _862.z = _628.z;
        _555 = _862;
    }
    entryPointParam_bloomThresholdFragment = _555;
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
