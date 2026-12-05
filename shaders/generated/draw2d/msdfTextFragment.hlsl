cbuffer Draw2D_std140 : register(b2, space0)
{
    column_major float4x4 draw_transform : packoffset(c0);
    float4 draw_region : packoffset(c4);
    float4 draw_tint : packoffset(c5);
    float4 draw_flags : packoffset(c6);
    float4 draw_sources : packoffset(c7);
    float4 draw_target : packoffset(c8);
};

cbuffer MsdfTextParams_std140 : register(b4, space0)
{
    float msdfText_pxRange : packoffset(c0);
    float msdfText_mode : packoffset(c0.y);
    float msdfText_outlineWidth : packoffset(c0.z);
    float msdfText_shadowSoftness : packoffset(c0.w);
    float4 msdfText_outlineColor : packoffset(c1);
    float4 msdfText_shadowColor : packoffset(c2);
    float2 msdfText_shadowOffset : packoffset(c3);
    float2 msdfText_atlasSize : packoffset(c3.z);
};

Texture2D<float4> image : register(t0, space0);
SamplerState _image_sampler : register(s0, space0);
Texture2D<float4> maskImage : register(t1, space0);
SamplerState _maskImage_sampler : register(s1, space0);

static float2 input_texcoord;
static float2 input_maskcoord;
static float4 input_lightColor;
static float3 input_darkColor;
static float4 entryPointParam_msdfTextFragment;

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
    float4 entryPointParam_msdfTextFragment : SV_Target0;
};

void frag_main()
{
    float2 _573;
    if (draw_sources.x != 0.0f)
    {
        _573 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
    }
    else
    {
        _573 = input_texcoord;
    }
    float4 _589 = image.Sample(_image_sampler, _573);
    bool _7;
    if (msdfText_mode > 0.5f)
    {
        _7 = msdfText_mode < 1.5f;
    }
    else
    {
        _7 = false;
    }
    float sd;
    if (_7)
    {
        sd = _589.w;
    }
    else
    {
        float _110 = _589.x;
        float _111 = _589.y;
        sd = max(min(_110, _111), min(max(_110, _111), _589.z));
    }
    float2 _608 = fwidth(input_texcoord);
    float _605 = max(0.5f * dot(msdfText_pxRange.xx / max(msdfText_atlasSize, 1.0f.xx), 1.0f.xx / max(_608, 9.9999999747524270787835121154785e-07f.xx)), 1.0f);
    float4 outColor = float4(draw_tint.xyz * draw_tint.w, draw_tint.w) * clamp(((sd - 0.5f) * _605) + 0.5f, 0.0f, 1.0f);
    if (msdfText_outlineWidth > 0.0f)
    {
        _7 = msdfText_outlineColor.w > 0.0f;
    }
    else
    {
        _7 = false;
    }
    float outerSd;
    if (_7)
    {
        if (msdfText_mode > 1.5f)
        {
            outerSd = _589.w;
        }
        else
        {
            outerSd = sd;
        }
        outColor += ((float4(msdfText_outlineColor.xyz * msdfText_outlineColor.w, msdfText_outlineColor.w) * clamp(((outerSd - clamp(0.5f - msdfText_outlineWidth, 0.0f, 0.5f)) * _605) + 0.5f, 0.0f, 1.0f)) * (1.0f - outColor.w));
    }
    if (msdfText_shadowColor.w > 0.0f)
    {
        float2 shadowUv = input_texcoord - msdfText_shadowOffset;
        float2 _609;
        if (draw_sources.x != 0.0f)
        {
            _609 = float2(shadowUv.x, 1.0f - shadowUv.y);
        }
        else
        {
            _609 = shadowUv;
        }
        float4 _625 = image.Sample(_image_sampler, _609);
        if (msdfText_mode > 0.5f)
        {
            outerSd = _625.w;
        }
        else
        {
            float _237 = _625.x;
            float _238 = _625.y;
            outerSd = max(min(_237, _238), min(max(_237, _238), _625.z));
        }
        outColor += ((float4(msdfText_shadowColor.xyz * msdfText_shadowColor.w, msdfText_shadowColor.w) * clamp(((outerSd - 0.5f) * (_605 / max(1.0f, msdfText_shadowSoftness * _605))) + 0.5f, 0.0f, 1.0f)) * (1.0f - outColor.w));
    }
    if (draw_flags.z != 0.0f)
    {
        float2 _693;
        if (draw_sources.y != 0.0f)
        {
            _693 = float2(input_maskcoord.x, 1.0f - input_maskcoord.y);
        }
        else
        {
            _693 = input_maskcoord;
        }
        float4 _714 = maskImage.Sample(_maskImage_sampler, _693);
        if (!(draw_flags.w != 0.0f))
        {
            float4 _719 = _714;
            float3 _723 = _719.xyz * _719.w;
            float4 _823 = _719;
            _823.x = _723.x;
            _823.y = _723.y;
            _823.z = _723.z;
            _714 = _823;
        }
        bool _627;
        if (draw_flags.z == 2.0f)
        {
            _627 = true;
        }
        else
        {
            _627 = draw_flags.z == 4.0f;
        }
        float _628;
        if (_627)
        {
            _628 = dot(_714.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
        }
        else
        {
            _628 = _714.w;
        }
        if (draw_flags.z == 5.0f)
        {
            _627 = true;
        }
        else
        {
            _627 = draw_flags.z == 6.0f;
        }
        if (_627)
        {
            float3 _629;
            if (_714.w > 0.0f)
            {
                _629 = clamp(_714.xyz / _714.w.xxx, 0.0f.xxx, 1.0f.xxx);
            }
            else
            {
                _629 = 0.0f.xxx;
            }
            float _741;
            if (_629.x <= 0.003130800090730190277099609375f)
            {
                _741 = 12.9200000762939453125f * _629.x;
            }
            else
            {
                _741 = (1.05499994754791259765625f * pow(_629.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _753;
            if (_629.y <= 0.003130800090730190277099609375f)
            {
                _753 = 12.9200000762939453125f * _629.y;
            }
            else
            {
                _753 = (1.05499994754791259765625f * pow(_629.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _765;
            if (_629.z <= 0.003130800090730190277099609375f)
            {
                _765 = 12.9200000762939453125f * _629.z;
            }
            else
            {
                _765 = (1.05499994754791259765625f * pow(_629.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            _628 = dot(float3(_741, _753, _765), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _714.w;
        }
        if (draw_flags.z == 3.0f)
        {
            _627 = true;
        }
        else
        {
            _627 = draw_flags.z == 4.0f;
        }
        if (_627)
        {
            _627 = true;
        }
        else
        {
            _627 = draw_flags.z == 6.0f;
        }
        if (_627)
        {
            _628 = 1.0f - _628;
        }
        outerSd = _628;
    }
    else
    {
        outerSd = 1.0f;
    }
    float4 _501 = outColor;
    float3 _518 = (_501.xyz * input_lightColor.xyz) + ((_501.w.xxx - _501.xyz) * input_darkColor);
    float4 _829 = _501;
    _829.x = _518.x;
    _829.y = _518.y;
    _829.z = _518.z;
    outColor = _829 * (input_lightColor.w * outerSd);
    if (draw_sources.w != 0.0f)
    {
        _7 = outColor.w > 0.0f;
    }
    else
    {
        _7 = false;
    }
    if (_7)
    {
        float3 _553 = clamp(outColor.xyz / outColor.w.xxx, 0.0f.xxx, 1.0f.xxx);
        float _779 = _553.x;
        float _786;
        if (_779 <= 0.003130800090730190277099609375f)
        {
            _786 = 12.9200000762939453125f * _779;
        }
        else
        {
            _786 = (1.05499994754791259765625f * pow(_779, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _781 = _553.y;
        float _798;
        if (_781 <= 0.003130800090730190277099609375f)
        {
            _798 = 12.9200000762939453125f * _781;
        }
        else
        {
            _798 = (1.05499994754791259765625f * pow(_781, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _783 = _553.z;
        float _810;
        if (_783 <= 0.003130800090730190277099609375f)
        {
            _810 = 12.9200000762939453125f * _783;
        }
        else
        {
            _810 = (1.05499994754791259765625f * pow(_783, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float4 _557 = outColor;
        float3 _559 = float3(_786, _798, _810) * _557.w;
        float4 _835 = _557;
        _835.x = _559.x;
        _835.y = _559.y;
        _835.z = _559.z;
        outColor = _835;
    }
    entryPointParam_msdfTextFragment = outColor;
}

SPIRV_Cross_Output main(SPIRV_Cross_Input stage_input)
{
    input_texcoord = stage_input.input_texcoord;
    input_maskcoord = stage_input.input_maskcoord;
    input_lightColor = stage_input.input_lightColor;
    input_darkColor = stage_input.input_darkColor;
    frag_main();
    SPIRV_Cross_Output stage_output;
    stage_output.entryPointParam_msdfTextFragment = entryPointParam_msdfTextFragment;
    return stage_output;
}
