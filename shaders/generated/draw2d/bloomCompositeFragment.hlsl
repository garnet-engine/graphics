cbuffer Draw2D_std140 : register(b2, space0)
{
    column_major float4x4 draw_transform : packoffset(c0);
    float4 draw_region : packoffset(c4);
    float4 draw_tint : packoffset(c5);
    float4 draw_flags : packoffset(c6);
    float4 draw_sources : packoffset(c7);
    float4 draw_target : packoffset(c8);
};

cbuffer BloomCompositeParams_std140 : register(b4, space0)
{
    float bloomComposite_intensity : packoffset(c0);
};

Texture2D<float4> image : register(t0, space0);
SamplerState _image_sampler : register(s0, space0);
Texture2D<float4> maskImage : register(t1, space0);
SamplerState _maskImage_sampler : register(s1, space0);

static float2 input_texcoord;
static float2 input_maskcoord;
static float4 input_lightColor;
static float3 input_darkColor;
static float4 entryPointParam_bloomCompositeFragment;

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
    float4 entryPointParam_bloomCompositeFragment : SV_Target0;
};

void frag_main()
{
    float2 _476;
    if (draw_sources.x != 0.0f)
    {
        _476 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
    }
    else
    {
        _476 = input_texcoord;
    }
    float4 _500 = image.Sample(_image_sampler, _476);
    if (!(draw_flags.y != 0.0f))
    {
        float4 _505 = _500;
        float3 _509 = _505.xyz * _505.w;
        float4 _873 = _505;
        _873.x = _509.x;
        _873.y = _509.y;
        _873.z = _509.z;
        _500 = _873;
    }
    float2 _543;
    if (draw_sources.y != 0.0f)
    {
        _543 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
    }
    else
    {
        _543 = input_texcoord;
    }
    float4 _564 = maskImage.Sample(_maskImage_sampler, _543);
    if (!(draw_flags.w != 0.0f))
    {
        float4 _569 = _564;
        float3 _573 = _569.xyz * _569.w;
        float4 _879 = _569;
        _879.x = _573.x;
        _879.y = _573.y;
        _879.z = _573.z;
        _564 = _879;
    }
    float3 _525 = max(_564.xyz, 0.0f.xxx) * bloomComposite_intensity;
    float2 _866 = input_maskcoord;
    float4 _867 = input_lightColor;
    float3 _868 = input_darkColor;
    float4 _582 = float4(_500.xyz + _525, max(_500.w, clamp(max(_525.x, max(_525.y, _525.z)), 0.0f, 1.0f)));
    float _583;
    if (draw_flags.z != 0.0f)
    {
        float2 _732;
        if (draw_sources.y != 0.0f)
        {
            _732 = float2(_866.x, 1.0f - _866.y);
        }
        else
        {
            _732 = _866;
        }
        float4 _753 = maskImage.Sample(_maskImage_sampler, _732);
        if (!(draw_flags.w != 0.0f))
        {
            float4 _758 = _753;
            float3 _762 = _758.xyz * _758.w;
            float4 _885 = _758;
            _885.x = _762.x;
            _885.y = _762.y;
            _885.z = _762.z;
            _753 = _885;
        }
        bool _666;
        if (draw_flags.z == 2.0f)
        {
            _666 = true;
        }
        else
        {
            _666 = draw_flags.z == 4.0f;
        }
        float _667;
        if (_666)
        {
            _667 = dot(_753.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
        }
        else
        {
            _667 = _753.w;
        }
        if (draw_flags.z == 5.0f)
        {
            _666 = true;
        }
        else
        {
            _666 = draw_flags.z == 6.0f;
        }
        if (_666)
        {
            float3 _668;
            if (_753.w > 0.0f)
            {
                _668 = clamp(_753.xyz / _753.w.xxx, 0.0f.xxx, 1.0f.xxx);
            }
            else
            {
                _668 = 0.0f.xxx;
            }
            float _780;
            if (_668.x <= 0.003130800090730190277099609375f)
            {
                _780 = 12.9200000762939453125f * _668.x;
            }
            else
            {
                _780 = (1.05499994754791259765625f * pow(_668.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _792;
            if (_668.y <= 0.003130800090730190277099609375f)
            {
                _792 = 12.9200000762939453125f * _668.y;
            }
            else
            {
                _792 = (1.05499994754791259765625f * pow(_668.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _804;
            if (_668.z <= 0.003130800090730190277099609375f)
            {
                _804 = 12.9200000762939453125f * _668.z;
            }
            else
            {
                _804 = (1.05499994754791259765625f * pow(_668.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            _667 = dot(float3(_780, _792, _804), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _753.w;
        }
        if (draw_flags.z == 3.0f)
        {
            _666 = true;
        }
        else
        {
            _666 = draw_flags.z == 4.0f;
        }
        if (_666)
        {
            _666 = true;
        }
        else
        {
            _666 = draw_flags.z == 6.0f;
        }
        if (_666)
        {
            _667 = 1.0f - _667;
        }
        _583 = _667;
    }
    else
    {
        _583 = 1.0f;
    }
    float4 _598 = _582;
    float3 _613 = (_598.xyz * _867.xyz) + ((_598.w.xxx - _598.xyz) * _868);
    float4 _891 = _598;
    _891.x = _613.x;
    _891.y = _613.y;
    _891.z = _613.z;
    float4 _622 = _891 * _867.w;
    _582 = _622;
    float4 _584 = (_622 * _583) * float4(draw_tint.xyz * draw_tint.w, draw_tint.w);
    bool _585;
    if (draw_sources.w != 0.0f)
    {
        _585 = _584.w > 0.0f;
    }
    else
    {
        _585 = false;
    }
    if (_585)
    {
        float3 _653 = clamp(_584.xyz / _584.w.xxx, 0.0f.xxx, 1.0f.xxx);
        float _818 = _653.x;
        float _825;
        if (_818 <= 0.003130800090730190277099609375f)
        {
            _825 = 12.9200000762939453125f * _818;
        }
        else
        {
            _825 = (1.05499994754791259765625f * pow(_818, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _820 = _653.y;
        float _837;
        if (_820 <= 0.003130800090730190277099609375f)
        {
            _837 = 12.9200000762939453125f * _820;
        }
        else
        {
            _837 = (1.05499994754791259765625f * pow(_820, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _822 = _653.z;
        float _849;
        if (_822 <= 0.003130800090730190277099609375f)
        {
            _849 = 12.9200000762939453125f * _822;
        }
        else
        {
            _849 = (1.05499994754791259765625f * pow(_822, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float4 _655 = _584;
        float3 _657 = float3(_825, _837, _849) * _655.w;
        float4 _897 = _655;
        _897.x = _657.x;
        _897.y = _657.y;
        _897.z = _657.z;
        _584 = _897;
    }
    entryPointParam_bloomCompositeFragment = _584;
}

SPIRV_Cross_Output main(SPIRV_Cross_Input stage_input)
{
    input_texcoord = stage_input.input_texcoord;
    input_maskcoord = stage_input.input_maskcoord;
    input_lightColor = stage_input.input_lightColor;
    input_darkColor = stage_input.input_darkColor;
    frag_main();
    SPIRV_Cross_Output stage_output;
    stage_output.entryPointParam_bloomCompositeFragment = entryPointParam_bloomCompositeFragment;
    return stage_output;
}
