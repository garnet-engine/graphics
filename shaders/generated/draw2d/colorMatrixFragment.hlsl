struct _Array_std140_vector_float_4_35
{
    float4 data[35];
};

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
    _Array_std140_vector_float_4_35 draw_g : packoffset(c9);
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
    float2 _561;
    if (draw_sources.x != 0.0f)
    {
        _561 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
    }
    else
    {
        _561 = input_texcoord;
    }
    float4 _585 = image.Sample(_image_sampler, _561);
    if (!(draw_flags.y != 0.0f))
    {
        float4 _590 = _585;
        float3 _594 = _590.xyz * _590.w;
        float4 _894 = _590;
        _894.x = _594.x;
        _894.y = _594.y;
        _894.z = _594.z;
        _585 = _894;
    }
    float3 _13;
    if (_585.w > 0.0f)
    {
        _13 = _585.xyz / _585.w.xxx;
    }
    else
    {
        _13 = 0.0f.xxx;
    }
    float4 _15 = float4(_13, _585.w);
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
    float4 _234 = result;
    float4 _235 = clamp(_234, 0.0f.xxxx, 1.0f.xxxx);
    result = _235;
    float _240 = _235.w;
    float2 _887 = input_maskcoord;
    float4 _888 = input_lightColor;
    float3 _889 = input_darkColor;
    float4 _603 = float4(_235.xyz * _240, _240);
    float _604;
    if (draw_flags.z != 0.0f)
    {
        float2 _753;
        if (draw_sources.y != 0.0f)
        {
            _753 = float2(_887.x, 1.0f - _887.y);
        }
        else
        {
            _753 = _887;
        }
        float4 _774 = maskImage.Sample(_maskImage_sampler, _753);
        if (!(draw_flags.w != 0.0f))
        {
            float4 _779 = _774;
            float3 _783 = _779.xyz * _779.w;
            float4 _900 = _779;
            _900.x = _783.x;
            _900.y = _783.y;
            _900.z = _783.z;
            _774 = _900;
        }
        bool _687;
        if (draw_flags.z == 2.0f)
        {
            _687 = true;
        }
        else
        {
            _687 = draw_flags.z == 4.0f;
        }
        float _688;
        if (_687)
        {
            _688 = dot(_774.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
        }
        else
        {
            _688 = _774.w;
        }
        if (draw_flags.z == 5.0f)
        {
            _687 = true;
        }
        else
        {
            _687 = draw_flags.z == 6.0f;
        }
        if (_687)
        {
            float3 _689;
            if (_774.w > 0.0f)
            {
                _689 = clamp(_774.xyz / _774.w.xxx, 0.0f.xxx, 1.0f.xxx);
            }
            else
            {
                _689 = 0.0f.xxx;
            }
            float _801;
            if (_689.x <= 0.003130800090730190277099609375f)
            {
                _801 = 12.9200000762939453125f * _689.x;
            }
            else
            {
                _801 = (1.05499994754791259765625f * pow(_689.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _813;
            if (_689.y <= 0.003130800090730190277099609375f)
            {
                _813 = 12.9200000762939453125f * _689.y;
            }
            else
            {
                _813 = (1.05499994754791259765625f * pow(_689.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _825;
            if (_689.z <= 0.003130800090730190277099609375f)
            {
                _825 = 12.9200000762939453125f * _689.z;
            }
            else
            {
                _825 = (1.05499994754791259765625f * pow(_689.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            _688 = dot(float3(_801, _813, _825), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _774.w;
        }
        if (draw_flags.z == 3.0f)
        {
            _687 = true;
        }
        else
        {
            _687 = draw_flags.z == 4.0f;
        }
        if (_687)
        {
            _687 = true;
        }
        else
        {
            _687 = draw_flags.z == 6.0f;
        }
        if (_687)
        {
            _688 = 1.0f - _688;
        }
        _604 = _688;
    }
    else
    {
        _604 = 1.0f;
    }
    float4 _619 = _603;
    float3 _634 = (_619.xyz * _888.xyz) + ((_619.w.xxx - _619.xyz) * _889);
    float4 _906 = _619;
    _906.x = _634.x;
    _906.y = _634.y;
    _906.z = _634.z;
    float4 _643 = _906 * _888.w;
    _603 = _643;
    float4 _605 = (_643 * _604) * float4(draw_tint.xyz * draw_tint.w, draw_tint.w);
    bool _606;
    if (draw_sources.w != 0.0f)
    {
        _606 = _605.w > 0.0f;
    }
    else
    {
        _606 = false;
    }
    if (_606)
    {
        float3 _674 = clamp(_605.xyz / _605.w.xxx, 0.0f.xxx, 1.0f.xxx);
        float _839 = _674.x;
        float _846;
        if (_839 <= 0.003130800090730190277099609375f)
        {
            _846 = 12.9200000762939453125f * _839;
        }
        else
        {
            _846 = (1.05499994754791259765625f * pow(_839, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _841 = _674.y;
        float _858;
        if (_841 <= 0.003130800090730190277099609375f)
        {
            _858 = 12.9200000762939453125f * _841;
        }
        else
        {
            _858 = (1.05499994754791259765625f * pow(_841, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _843 = _674.z;
        float _870;
        if (_843 <= 0.003130800090730190277099609375f)
        {
            _870 = 12.9200000762939453125f * _843;
        }
        else
        {
            _870 = (1.05499994754791259765625f * pow(_843, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float4 _676 = _605;
        float3 _678 = float3(_846, _858, _870) * _676.w;
        float4 _912 = _676;
        _912.x = _678.x;
        _912.y = _678.y;
        _912.z = _678.z;
        _605 = _912;
    }
    entryPointParam_colorMatrixFragment = _605;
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
