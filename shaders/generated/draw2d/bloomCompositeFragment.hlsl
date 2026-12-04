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
    float2 _468;
    if (draw_sources.x != 0.0f)
    {
        _468 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
    }
    else
    {
        _468 = input_texcoord;
    }
    float4 _492 = image.Sample(_image_sampler, _468);
    if (!(draw_flags.y != 0.0f))
    {
        float4 _497 = _492;
        float3 _501 = _497.xyz * _497.w;
        float4 _846 = _497;
        _846.x = _501.x;
        _846.y = _501.y;
        _846.z = _501.z;
        _492 = _846;
    }
    float2 _516;
    if (draw_sources.y != 0.0f)
    {
        _516 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
    }
    else
    {
        _516 = input_texcoord;
    }
    float4 _537 = maskImage.Sample(_maskImage_sampler, _516);
    if (!(draw_flags.w != 0.0f))
    {
        float4 _542 = _537;
        float3 _546 = _542.xyz * _542.w;
        float4 _852 = _542;
        _852.x = _546.x;
        _852.y = _546.y;
        _852.z = _546.z;
        _537 = _852;
    }
    float3 added = max(_537.xyz, 0.0f.xxx) * bloomComposite_intensity;
    float2 _839 = input_maskcoord;
    float4 _840 = input_lightColor;
    float3 _841 = input_darkColor;
    float4 _555 = float4(_492.xyz + added, max(_492.w, clamp(max(added.x, max(added.y, added.z)), 0.0f, 1.0f)));
    float _556;
    if (draw_flags.z != 0.0f)
    {
        float2 _705;
        if (draw_sources.y != 0.0f)
        {
            _705 = float2(_839.x, 1.0f - _839.y);
        }
        else
        {
            _705 = _839;
        }
        float4 _726 = maskImage.Sample(_maskImage_sampler, _705);
        if (!(draw_flags.w != 0.0f))
        {
            float4 _731 = _726;
            float3 _735 = _731.xyz * _731.w;
            float4 _858 = _731;
            _858.x = _735.x;
            _858.y = _735.y;
            _858.z = _735.z;
            _726 = _858;
        }
        bool _639;
        if (draw_flags.z == 2.0f)
        {
            _639 = true;
        }
        else
        {
            _639 = draw_flags.z == 4.0f;
        }
        float _640;
        if (_639)
        {
            _640 = dot(_726.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
        }
        else
        {
            _640 = _726.w;
        }
        if (draw_flags.z == 5.0f)
        {
            _639 = true;
        }
        else
        {
            _639 = draw_flags.z == 6.0f;
        }
        if (_639)
        {
            float3 _641;
            if (_726.w > 0.0f)
            {
                _641 = clamp(_726.xyz / _726.w.xxx, 0.0f.xxx, 1.0f.xxx);
            }
            else
            {
                _641 = 0.0f.xxx;
            }
            float _753;
            if (_641.x <= 0.003130800090730190277099609375f)
            {
                _753 = 12.9200000762939453125f * _641.x;
            }
            else
            {
                _753 = (1.05499994754791259765625f * pow(_641.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _765;
            if (_641.y <= 0.003130800090730190277099609375f)
            {
                _765 = 12.9200000762939453125f * _641.y;
            }
            else
            {
                _765 = (1.05499994754791259765625f * pow(_641.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _777;
            if (_641.z <= 0.003130800090730190277099609375f)
            {
                _777 = 12.9200000762939453125f * _641.z;
            }
            else
            {
                _777 = (1.05499994754791259765625f * pow(_641.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            _640 = dot(float3(_753, _765, _777), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _726.w;
        }
        if (draw_flags.z == 3.0f)
        {
            _639 = true;
        }
        else
        {
            _639 = draw_flags.z == 4.0f;
        }
        if (_639)
        {
            _639 = true;
        }
        else
        {
            _639 = draw_flags.z == 6.0f;
        }
        if (_639)
        {
            _640 = 1.0f - _640;
        }
        _556 = _640;
    }
    else
    {
        _556 = 1.0f;
    }
    float4 _571 = _555;
    float3 _586 = (_571.xyz * _840.xyz) + ((_571.w.xxx - _571.xyz) * _841);
    float4 _864 = _571;
    _864.x = _586.x;
    _864.y = _586.y;
    _864.z = _586.z;
    float4 _595 = _864 * _840.w;
    _555 = _595;
    float4 _557 = (_595 * _556) * float4(draw_tint.xyz * draw_tint.w, draw_tint.w);
    bool _558;
    if (draw_sources.w != 0.0f)
    {
        _558 = _557.w > 0.0f;
    }
    else
    {
        _558 = false;
    }
    if (_558)
    {
        float3 _626 = clamp(_557.xyz / _557.w.xxx, 0.0f.xxx, 1.0f.xxx);
        float _791 = _626.x;
        float _798;
        if (_791 <= 0.003130800090730190277099609375f)
        {
            _798 = 12.9200000762939453125f * _791;
        }
        else
        {
            _798 = (1.05499994754791259765625f * pow(_791, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _793 = _626.y;
        float _810;
        if (_793 <= 0.003130800090730190277099609375f)
        {
            _810 = 12.9200000762939453125f * _793;
        }
        else
        {
            _810 = (1.05499994754791259765625f * pow(_793, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _795 = _626.z;
        float _822;
        if (_795 <= 0.003130800090730190277099609375f)
        {
            _822 = 12.9200000762939453125f * _795;
        }
        else
        {
            _822 = (1.05499994754791259765625f * pow(_795, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float4 _628 = _557;
        float3 _630 = float3(_798, _810, _822) * _628.w;
        float4 _870 = _628;
        _870.x = _630.x;
        _870.y = _630.y;
        _870.z = _630.z;
        _557 = _870;
    }
    entryPointParam_bloomCompositeFragment = _557;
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
