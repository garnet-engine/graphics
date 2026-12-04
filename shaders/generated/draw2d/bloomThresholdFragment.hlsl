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
    float2 _519;
    if (draw_sources.x != 0.0f)
    {
        _519 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
    }
    else
    {
        _519 = input_texcoord;
    }
    float4 _543 = image.Sample(_image_sampler, _519);
    if (!(draw_flags.y != 0.0f))
    {
        float4 _548 = _543;
        float3 _552 = _548.xyz * _548.w;
        float4 _858 = _548;
        _858.x = _552.x;
        _858.y = _552.y;
        _858.z = _552.z;
        _543 = _858;
    }
    float3 straight;
    if (_543.w > 0.0f)
    {
        straight = max(_543.xyz / _543.w.xxx, 0.0f.xxx);
    }
    else
    {
        straight = 0.0f.xxx;
    }
    float _153 = dot(straight, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
    float _174 = _153 - draw_g.data[29].y;
    float _178 = clamp(_174 + draw_g.data[29].z, 0.0f, 2.0f * draw_g.data[29].z);
    float soft;
    if (draw_g.data[29].z > 0.0f)
    {
        soft = (_178 * _178) / ((4.0f * draw_g.data[29].z) + 9.9999997473787516355514526367188e-06f);
    }
    else
    {
        soft = 0.0f;
    }
    float scale;
    if (_153 > 9.9999997473787516355514526367188e-06f)
    {
        scale = max(soft, _174) / _153;
    }
    else
    {
        scale = 0.0f;
    }
    float2 _851 = input_maskcoord;
    float4 _852 = input_lightColor;
    float3 _853 = input_darkColor;
    float4 _567 = float4((straight * scale) * _543.w, _543.w);
    float _568;
    if (draw_flags.z != 0.0f)
    {
        float2 _717;
        if (draw_sources.y != 0.0f)
        {
            _717 = float2(_851.x, 1.0f - _851.y);
        }
        else
        {
            _717 = _851;
        }
        float4 _738 = maskImage.Sample(_maskImage_sampler, _717);
        if (!(draw_flags.w != 0.0f))
        {
            float4 _743 = _738;
            float3 _747 = _743.xyz * _743.w;
            float4 _864 = _743;
            _864.x = _747.x;
            _864.y = _747.y;
            _864.z = _747.z;
            _738 = _864;
        }
        bool _651;
        if (draw_flags.z == 2.0f)
        {
            _651 = true;
        }
        else
        {
            _651 = draw_flags.z == 4.0f;
        }
        float _652;
        if (_651)
        {
            _652 = dot(_738.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
        }
        else
        {
            _652 = _738.w;
        }
        if (draw_flags.z == 5.0f)
        {
            _651 = true;
        }
        else
        {
            _651 = draw_flags.z == 6.0f;
        }
        if (_651)
        {
            float3 _653;
            if (_738.w > 0.0f)
            {
                _653 = clamp(_738.xyz / _738.w.xxx, 0.0f.xxx, 1.0f.xxx);
            }
            else
            {
                _653 = 0.0f.xxx;
            }
            float _765;
            if (_653.x <= 0.003130800090730190277099609375f)
            {
                _765 = 12.9200000762939453125f * _653.x;
            }
            else
            {
                _765 = (1.05499994754791259765625f * pow(_653.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _777;
            if (_653.y <= 0.003130800090730190277099609375f)
            {
                _777 = 12.9200000762939453125f * _653.y;
            }
            else
            {
                _777 = (1.05499994754791259765625f * pow(_653.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _789;
            if (_653.z <= 0.003130800090730190277099609375f)
            {
                _789 = 12.9200000762939453125f * _653.z;
            }
            else
            {
                _789 = (1.05499994754791259765625f * pow(_653.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            _652 = dot(float3(_765, _777, _789), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _738.w;
        }
        if (draw_flags.z == 3.0f)
        {
            _651 = true;
        }
        else
        {
            _651 = draw_flags.z == 4.0f;
        }
        if (_651)
        {
            _651 = true;
        }
        else
        {
            _651 = draw_flags.z == 6.0f;
        }
        if (_651)
        {
            _652 = 1.0f - _652;
        }
        _568 = _652;
    }
    else
    {
        _568 = 1.0f;
    }
    float4 _583 = _567;
    float3 _598 = (_583.xyz * _852.xyz) + ((_583.w.xxx - _583.xyz) * _853);
    float4 _870 = _583;
    _870.x = _598.x;
    _870.y = _598.y;
    _870.z = _598.z;
    float4 _607 = _870 * _852.w;
    _567 = _607;
    float4 _569 = (_607 * _568) * float4(draw_tint.xyz * draw_tint.w, draw_tint.w);
    bool _570;
    if (draw_sources.w != 0.0f)
    {
        _570 = _569.w > 0.0f;
    }
    else
    {
        _570 = false;
    }
    if (_570)
    {
        float3 _638 = clamp(_569.xyz / _569.w.xxx, 0.0f.xxx, 1.0f.xxx);
        float _803 = _638.x;
        float _810;
        if (_803 <= 0.003130800090730190277099609375f)
        {
            _810 = 12.9200000762939453125f * _803;
        }
        else
        {
            _810 = (1.05499994754791259765625f * pow(_803, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _805 = _638.y;
        float _822;
        if (_805 <= 0.003130800090730190277099609375f)
        {
            _822 = 12.9200000762939453125f * _805;
        }
        else
        {
            _822 = (1.05499994754791259765625f * pow(_805, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _807 = _638.z;
        float _834;
        if (_807 <= 0.003130800090730190277099609375f)
        {
            _834 = 12.9200000762939453125f * _807;
        }
        else
        {
            _834 = (1.05499994754791259765625f * pow(_807, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float4 _640 = _569;
        float3 _642 = float3(_810, _822, _834) * _640.w;
        float4 _876 = _640;
        _876.x = _642.x;
        _876.y = _642.y;
        _876.z = _642.z;
        _569 = _876;
    }
    entryPointParam_bloomThresholdFragment = _569;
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
