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
    float2 _480;
    if (draw_sources.x != 0.0f)
    {
        _480 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
    }
    else
    {
        _480 = input_texcoord;
    }
    float4 _504 = image.Sample(_image_sampler, _480);
    if (!(draw_flags.y != 0.0f))
    {
        float4 _509 = _504;
        float3 _513 = _509.xyz * _509.w;
        float4 _864 = _509;
        _864.x = _513.x;
        _864.y = _513.y;
        _864.z = _513.z;
        _504 = _864;
    }
    float2 _528;
    if (draw_sources.y != 0.0f)
    {
        _528 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
    }
    else
    {
        _528 = input_texcoord;
    }
    float4 _549 = maskImage.Sample(_maskImage_sampler, _528);
    if (!(draw_flags.w != 0.0f))
    {
        float4 _554 = _549;
        float3 _558 = _554.xyz * _554.w;
        float4 _870 = _554;
        _870.x = _558.x;
        _870.y = _558.y;
        _870.z = _558.z;
        _549 = _870;
    }
    float3 added = max(_549.xyz, 0.0f.xxx) * draw_g.data[29].y;
    float2 _857 = input_maskcoord;
    float4 _858 = input_lightColor;
    float3 _859 = input_darkColor;
    float4 _573 = float4(_504.xyz + added, max(_504.w, clamp(max(added.x, max(added.y, added.z)), 0.0f, 1.0f)));
    float _574;
    if (draw_flags.z != 0.0f)
    {
        float2 _723;
        if (draw_sources.y != 0.0f)
        {
            _723 = float2(_857.x, 1.0f - _857.y);
        }
        else
        {
            _723 = _857;
        }
        float4 _744 = maskImage.Sample(_maskImage_sampler, _723);
        if (!(draw_flags.w != 0.0f))
        {
            float4 _749 = _744;
            float3 _753 = _749.xyz * _749.w;
            float4 _876 = _749;
            _876.x = _753.x;
            _876.y = _753.y;
            _876.z = _753.z;
            _744 = _876;
        }
        bool _657;
        if (draw_flags.z == 2.0f)
        {
            _657 = true;
        }
        else
        {
            _657 = draw_flags.z == 4.0f;
        }
        float _658;
        if (_657)
        {
            _658 = dot(_744.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
        }
        else
        {
            _658 = _744.w;
        }
        if (draw_flags.z == 5.0f)
        {
            _657 = true;
        }
        else
        {
            _657 = draw_flags.z == 6.0f;
        }
        if (_657)
        {
            float3 _659;
            if (_744.w > 0.0f)
            {
                _659 = clamp(_744.xyz / _744.w.xxx, 0.0f.xxx, 1.0f.xxx);
            }
            else
            {
                _659 = 0.0f.xxx;
            }
            float _771;
            if (_659.x <= 0.003130800090730190277099609375f)
            {
                _771 = 12.9200000762939453125f * _659.x;
            }
            else
            {
                _771 = (1.05499994754791259765625f * pow(_659.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _783;
            if (_659.y <= 0.003130800090730190277099609375f)
            {
                _783 = 12.9200000762939453125f * _659.y;
            }
            else
            {
                _783 = (1.05499994754791259765625f * pow(_659.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _795;
            if (_659.z <= 0.003130800090730190277099609375f)
            {
                _795 = 12.9200000762939453125f * _659.z;
            }
            else
            {
                _795 = (1.05499994754791259765625f * pow(_659.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            _658 = dot(float3(_771, _783, _795), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _744.w;
        }
        if (draw_flags.z == 3.0f)
        {
            _657 = true;
        }
        else
        {
            _657 = draw_flags.z == 4.0f;
        }
        if (_657)
        {
            _657 = true;
        }
        else
        {
            _657 = draw_flags.z == 6.0f;
        }
        if (_657)
        {
            _658 = 1.0f - _658;
        }
        _574 = _658;
    }
    else
    {
        _574 = 1.0f;
    }
    float4 _589 = _573;
    float3 _604 = (_589.xyz * _858.xyz) + ((_589.w.xxx - _589.xyz) * _859);
    float4 _882 = _589;
    _882.x = _604.x;
    _882.y = _604.y;
    _882.z = _604.z;
    float4 _613 = _882 * _858.w;
    _573 = _613;
    float4 _575 = (_613 * _574) * float4(draw_tint.xyz * draw_tint.w, draw_tint.w);
    bool _576;
    if (draw_sources.w != 0.0f)
    {
        _576 = _575.w > 0.0f;
    }
    else
    {
        _576 = false;
    }
    if (_576)
    {
        float3 _644 = clamp(_575.xyz / _575.w.xxx, 0.0f.xxx, 1.0f.xxx);
        float _809 = _644.x;
        float _816;
        if (_809 <= 0.003130800090730190277099609375f)
        {
            _816 = 12.9200000762939453125f * _809;
        }
        else
        {
            _816 = (1.05499994754791259765625f * pow(_809, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _811 = _644.y;
        float _828;
        if (_811 <= 0.003130800090730190277099609375f)
        {
            _828 = 12.9200000762939453125f * _811;
        }
        else
        {
            _828 = (1.05499994754791259765625f * pow(_811, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _813 = _644.z;
        float _840;
        if (_813 <= 0.003130800090730190277099609375f)
        {
            _840 = 12.9200000762939453125f * _813;
        }
        else
        {
            _840 = (1.05499994754791259765625f * pow(_813, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float4 _646 = _575;
        float3 _648 = float3(_816, _828, _840) * _646.w;
        float4 _888 = _646;
        _888.x = _648.x;
        _888.y = _648.y;
        _888.z = _648.z;
        _575 = _888;
    }
    entryPointParam_bloomCompositeFragment = _575;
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
