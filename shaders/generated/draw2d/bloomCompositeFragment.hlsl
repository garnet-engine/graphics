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
    float2 _471;
    if (draw_sources.x != 0.0f)
    {
        _471 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
    }
    else
    {
        _471 = input_texcoord;
    }
    float4 _495 = image.Sample(_image_sampler, _471);
    if (!(draw_flags.y != 0.0f))
    {
        float4 _500 = _495;
        float3 _504 = _500.xyz * _500.w;
        float4 _849 = _500;
        _849.x = _504.x;
        _849.y = _504.y;
        _849.z = _504.z;
        _495 = _849;
    }
    float2 _519;
    if (draw_sources.y != 0.0f)
    {
        _519 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
    }
    else
    {
        _519 = input_texcoord;
    }
    float4 _540 = maskImage.Sample(_maskImage_sampler, _519);
    if (!(draw_flags.w != 0.0f))
    {
        float4 _545 = _540;
        float3 _549 = _545.xyz * _545.w;
        float4 _855 = _545;
        _855.x = _549.x;
        _855.y = _549.y;
        _855.z = _549.z;
        _540 = _855;
    }
    float3 added = max(_540.xyz, 0.0f.xxx) * bloomComposite_intensity;
    float2 _842 = input_maskcoord;
    float4 _843 = input_lightColor;
    float3 _844 = input_darkColor;
    float4 _558 = float4(_495.xyz + added, max(_495.w, clamp(max(added.x, max(added.y, added.z)), 0.0f, 1.0f)));
    float _559;
    if (draw_flags.z != 0.0f)
    {
        float2 _708;
        if (draw_sources.y != 0.0f)
        {
            _708 = float2(_842.x, 1.0f - _842.y);
        }
        else
        {
            _708 = _842;
        }
        float4 _729 = maskImage.Sample(_maskImage_sampler, _708);
        if (!(draw_flags.w != 0.0f))
        {
            float4 _734 = _729;
            float3 _738 = _734.xyz * _734.w;
            float4 _861 = _734;
            _861.x = _738.x;
            _861.y = _738.y;
            _861.z = _738.z;
            _729 = _861;
        }
        bool _642;
        if (draw_flags.z == 2.0f)
        {
            _642 = true;
        }
        else
        {
            _642 = draw_flags.z == 4.0f;
        }
        float _643;
        if (_642)
        {
            _643 = dot(_729.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
        }
        else
        {
            _643 = _729.w;
        }
        if (draw_flags.z == 5.0f)
        {
            _642 = true;
        }
        else
        {
            _642 = draw_flags.z == 6.0f;
        }
        if (_642)
        {
            float3 _644;
            if (_729.w > 0.0f)
            {
                _644 = clamp(_729.xyz / _729.w.xxx, 0.0f.xxx, 1.0f.xxx);
            }
            else
            {
                _644 = 0.0f.xxx;
            }
            float _756;
            if (_644.x <= 0.003130800090730190277099609375f)
            {
                _756 = 12.9200000762939453125f * _644.x;
            }
            else
            {
                _756 = (1.05499994754791259765625f * pow(_644.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _768;
            if (_644.y <= 0.003130800090730190277099609375f)
            {
                _768 = 12.9200000762939453125f * _644.y;
            }
            else
            {
                _768 = (1.05499994754791259765625f * pow(_644.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _780;
            if (_644.z <= 0.003130800090730190277099609375f)
            {
                _780 = 12.9200000762939453125f * _644.z;
            }
            else
            {
                _780 = (1.05499994754791259765625f * pow(_644.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            _643 = dot(float3(_756, _768, _780), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _729.w;
        }
        if (draw_flags.z == 3.0f)
        {
            _642 = true;
        }
        else
        {
            _642 = draw_flags.z == 4.0f;
        }
        if (_642)
        {
            _642 = true;
        }
        else
        {
            _642 = draw_flags.z == 6.0f;
        }
        if (_642)
        {
            _643 = 1.0f - _643;
        }
        _559 = _643;
    }
    else
    {
        _559 = 1.0f;
    }
    float4 _574 = _558;
    float3 _589 = (_574.xyz * _843.xyz) + ((_574.w.xxx - _574.xyz) * _844);
    float4 _867 = _574;
    _867.x = _589.x;
    _867.y = _589.y;
    _867.z = _589.z;
    float4 _598 = _867 * _843.w;
    _558 = _598;
    float4 _560 = (_598 * _559) * float4(draw_tint.xyz * draw_tint.w, draw_tint.w);
    bool _561;
    if (draw_sources.w != 0.0f)
    {
        _561 = _560.w > 0.0f;
    }
    else
    {
        _561 = false;
    }
    if (_561)
    {
        float3 _629 = clamp(_560.xyz / _560.w.xxx, 0.0f.xxx, 1.0f.xxx);
        float _794 = _629.x;
        float _801;
        if (_794 <= 0.003130800090730190277099609375f)
        {
            _801 = 12.9200000762939453125f * _794;
        }
        else
        {
            _801 = (1.05499994754791259765625f * pow(_794, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _796 = _629.y;
        float _813;
        if (_796 <= 0.003130800090730190277099609375f)
        {
            _813 = 12.9200000762939453125f * _796;
        }
        else
        {
            _813 = (1.05499994754791259765625f * pow(_796, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _798 = _629.z;
        float _825;
        if (_798 <= 0.003130800090730190277099609375f)
        {
            _825 = 12.9200000762939453125f * _798;
        }
        else
        {
            _825 = (1.05499994754791259765625f * pow(_798, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float4 _631 = _560;
        float3 _633 = float3(_801, _813, _825) * _631.w;
        float4 _873 = _631;
        _873.x = _633.x;
        _873.y = _633.y;
        _873.z = _633.z;
        _560 = _873;
    }
    entryPointParam_bloomCompositeFragment = _560;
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
