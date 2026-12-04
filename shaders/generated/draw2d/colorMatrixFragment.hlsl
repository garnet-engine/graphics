struct _Array_std140_vector_float_4_5
{
    float4 data[5];
};

cbuffer Draw2D_std140 : register(b2, space0)
{
    column_major float4x4 draw_transform : packoffset(c0);
    float4 draw_region : packoffset(c4);
    float4 draw_tint : packoffset(c5);
    float4 draw_flags : packoffset(c6);
    float4 draw_sources : packoffset(c7);
    float4 draw_target : packoffset(c8);
};

cbuffer ColorMatrixParams_std140 : register(b4, space0)
{
    _Array_std140_vector_float_4_5 colorMatrix_coefficients : packoffset(c0);
};

Texture2D<float4> image : register(t0, space0);
SamplerState _image_sampler : register(s0, space0);
Texture2D<float4> maskImage : register(t1, space0);
SamplerState _maskImage_sampler : register(s1, space0);

static float2 input_texcoord;
static float2 input_maskcoord;
static float4 input_lightColor;
static float3 input_darkColor;
static float4 entryPointParam_colorMatrixFragment;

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
    float4 entryPointParam_colorMatrixFragment : SV_Target0;
};

void frag_main()
{
    float2 _558;
    if (draw_sources.x != 0.0f)
    {
        _558 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
    }
    else
    {
        _558 = input_texcoord;
    }
    float4 _582 = image.Sample(_image_sampler, _558);
    if (!(draw_flags.y != 0.0f))
    {
        float4 _587 = _582;
        float3 _591 = _587.xyz * _587.w;
        float4 _891 = _587;
        _891.x = _591.x;
        _891.y = _591.y;
        _891.z = _591.z;
        _582 = _891;
    }
    float3 _13;
    if (_582.w > 0.0f)
    {
        _13 = _582.xyz / _582.w.xxx;
    }
    else
    {
        _13 = 0.0f.xxx;
    }
    float4 _15 = float4(_13, _582.w);
    float4 result = 0.0f.xxxx;
    int row = 0;
    float _22;
    for (;;)
    {
        if (!(row < 4))
        {
            break;
        }
        int column = 0;
        for (;;)
        {
            if (!(column < 5))
            {
                break;
            }
            int index = (row * 5) + column;
            if (column == 4)
            {
                _22 = 1.0f;
            }
            else
            {
                _22 = _15[column];
            }
            result[row] += (colorMatrix_coefficients.data[index / 4][index - 4 * (index / 4)] * _22);
            column++;
            continue;
        }
        row++;
        continue;
    }
    float4 _231 = result;
    float4 _232 = clamp(_231, 0.0f.xxxx, 1.0f.xxxx);
    result = _232;
    float _237 = _232.w;
    float2 _884 = input_maskcoord;
    float4 _885 = input_lightColor;
    float3 _886 = input_darkColor;
    float4 _600 = float4(_232.xyz * _237, _237);
    float _601;
    if (draw_flags.z != 0.0f)
    {
        float2 _750;
        if (draw_sources.y != 0.0f)
        {
            _750 = float2(_884.x, 1.0f - _884.y);
        }
        else
        {
            _750 = _884;
        }
        float4 _771 = maskImage.Sample(_maskImage_sampler, _750);
        if (!(draw_flags.w != 0.0f))
        {
            float4 _776 = _771;
            float3 _780 = _776.xyz * _776.w;
            float4 _897 = _776;
            _897.x = _780.x;
            _897.y = _780.y;
            _897.z = _780.z;
            _771 = _897;
        }
        bool _684;
        if (draw_flags.z == 2.0f)
        {
            _684 = true;
        }
        else
        {
            _684 = draw_flags.z == 4.0f;
        }
        float _685;
        if (_684)
        {
            _685 = dot(_771.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
        }
        else
        {
            _685 = _771.w;
        }
        if (draw_flags.z == 5.0f)
        {
            _684 = true;
        }
        else
        {
            _684 = draw_flags.z == 6.0f;
        }
        if (_684)
        {
            float3 _686;
            if (_771.w > 0.0f)
            {
                _686 = clamp(_771.xyz / _771.w.xxx, 0.0f.xxx, 1.0f.xxx);
            }
            else
            {
                _686 = 0.0f.xxx;
            }
            float _798;
            if (_686.x <= 0.003130800090730190277099609375f)
            {
                _798 = 12.9200000762939453125f * _686.x;
            }
            else
            {
                _798 = (1.05499994754791259765625f * pow(_686.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _810;
            if (_686.y <= 0.003130800090730190277099609375f)
            {
                _810 = 12.9200000762939453125f * _686.y;
            }
            else
            {
                _810 = (1.05499994754791259765625f * pow(_686.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _822;
            if (_686.z <= 0.003130800090730190277099609375f)
            {
                _822 = 12.9200000762939453125f * _686.z;
            }
            else
            {
                _822 = (1.05499994754791259765625f * pow(_686.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            _685 = dot(float3(_798, _810, _822), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _771.w;
        }
        if (draw_flags.z == 3.0f)
        {
            _684 = true;
        }
        else
        {
            _684 = draw_flags.z == 4.0f;
        }
        if (_684)
        {
            _684 = true;
        }
        else
        {
            _684 = draw_flags.z == 6.0f;
        }
        if (_684)
        {
            _685 = 1.0f - _685;
        }
        _601 = _685;
    }
    else
    {
        _601 = 1.0f;
    }
    float4 _616 = _600;
    float3 _631 = (_616.xyz * _885.xyz) + ((_616.w.xxx - _616.xyz) * _886);
    float4 _903 = _616;
    _903.x = _631.x;
    _903.y = _631.y;
    _903.z = _631.z;
    float4 _640 = _903 * _885.w;
    _600 = _640;
    float4 _602 = (_640 * _601) * float4(draw_tint.xyz * draw_tint.w, draw_tint.w);
    bool _603;
    if (draw_sources.w != 0.0f)
    {
        _603 = _602.w > 0.0f;
    }
    else
    {
        _603 = false;
    }
    if (_603)
    {
        float3 _671 = clamp(_602.xyz / _602.w.xxx, 0.0f.xxx, 1.0f.xxx);
        float _836 = _671.x;
        float _843;
        if (_836 <= 0.003130800090730190277099609375f)
        {
            _843 = 12.9200000762939453125f * _836;
        }
        else
        {
            _843 = (1.05499994754791259765625f * pow(_836, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _838 = _671.y;
        float _855;
        if (_838 <= 0.003130800090730190277099609375f)
        {
            _855 = 12.9200000762939453125f * _838;
        }
        else
        {
            _855 = (1.05499994754791259765625f * pow(_838, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _840 = _671.z;
        float _867;
        if (_840 <= 0.003130800090730190277099609375f)
        {
            _867 = 12.9200000762939453125f * _840;
        }
        else
        {
            _867 = (1.05499994754791259765625f * pow(_840, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float4 _673 = _602;
        float3 _675 = float3(_843, _855, _867) * _673.w;
        float4 _909 = _673;
        _909.x = _675.x;
        _909.y = _675.y;
        _909.z = _675.z;
        _602 = _909;
    }
    entryPointParam_colorMatrixFragment = _602;
}

SPIRV_Cross_Output main(SPIRV_Cross_Input stage_input)
{
    input_texcoord = stage_input.input_texcoord;
    input_maskcoord = stage_input.input_maskcoord;
    input_lightColor = stage_input.input_lightColor;
    input_darkColor = stage_input.input_darkColor;
    frag_main();
    SPIRV_Cross_Output stage_output;
    stage_output.entryPointParam_colorMatrixFragment = entryPointParam_colorMatrixFragment;
    return stage_output;
}
