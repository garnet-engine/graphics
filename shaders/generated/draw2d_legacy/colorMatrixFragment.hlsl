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
    float2 _567;
    if (draw_sources.x != 0.0f)
    {
        _567 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
    }
    else
    {
        _567 = input_texcoord;
    }
    float4 _591 = image.Sample(_image_sampler, _567);
    if (!(draw_flags.y != 0.0f))
    {
        float4 _596 = _591;
        float3 _600 = _596.xyz * _596.w;
        float4 _906 = _596;
        _906.x = _600.x;
        _906.y = _600.y;
        _906.z = _600.z;
        _591 = _906;
    }
    float3 _13;
    if (_591.w > 0.0f)
    {
        _13 = _591.xyz / _591.w.xxx;
    }
    else
    {
        _13 = 0.0f.xxx;
    }
    float4 _15 = float4(_13, _591.w);
    float4 result = 0.0f.xxxx;
    int row = 0;
    float _23;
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
            float4 _21 = draw_g.data[30 + (index / 4)];
            if (column == 4)
            {
                _23 = 1.0f;
            }
            else
            {
                _23 = _15[column];
            }
            result[row] += (_21[index - 4 * (index / 4)] * _23);
            column++;
            continue;
        }
        row++;
        continue;
    }
    float4 _240 = result;
    float4 _241 = clamp(_240, 0.0f.xxxx, 1.0f.xxxx);
    result = _241;
    float _246 = _241.w;
    float2 _899 = input_maskcoord;
    float4 _900 = input_lightColor;
    float3 _901 = input_darkColor;
    float4 _615 = float4(_241.xyz * _246, _246);
    float _616;
    if (draw_flags.z != 0.0f)
    {
        float2 _765;
        if (draw_sources.y != 0.0f)
        {
            _765 = float2(_899.x, 1.0f - _899.y);
        }
        else
        {
            _765 = _899;
        }
        float4 _786 = maskImage.Sample(_maskImage_sampler, _765);
        if (!(draw_flags.w != 0.0f))
        {
            float4 _791 = _786;
            float3 _795 = _791.xyz * _791.w;
            float4 _912 = _791;
            _912.x = _795.x;
            _912.y = _795.y;
            _912.z = _795.z;
            _786 = _912;
        }
        bool _699;
        if (draw_flags.z == 2.0f)
        {
            _699 = true;
        }
        else
        {
            _699 = draw_flags.z == 4.0f;
        }
        float _700;
        if (_699)
        {
            _700 = dot(_786.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
        }
        else
        {
            _700 = _786.w;
        }
        if (draw_flags.z == 5.0f)
        {
            _699 = true;
        }
        else
        {
            _699 = draw_flags.z == 6.0f;
        }
        if (_699)
        {
            float3 _701;
            if (_786.w > 0.0f)
            {
                _701 = clamp(_786.xyz / _786.w.xxx, 0.0f.xxx, 1.0f.xxx);
            }
            else
            {
                _701 = 0.0f.xxx;
            }
            float _813;
            if (_701.x <= 0.003130800090730190277099609375f)
            {
                _813 = 12.9200000762939453125f * _701.x;
            }
            else
            {
                _813 = (1.05499994754791259765625f * pow(_701.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _825;
            if (_701.y <= 0.003130800090730190277099609375f)
            {
                _825 = 12.9200000762939453125f * _701.y;
            }
            else
            {
                _825 = (1.05499994754791259765625f * pow(_701.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _837;
            if (_701.z <= 0.003130800090730190277099609375f)
            {
                _837 = 12.9200000762939453125f * _701.z;
            }
            else
            {
                _837 = (1.05499994754791259765625f * pow(_701.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            _700 = dot(float3(_813, _825, _837), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _786.w;
        }
        if (draw_flags.z == 3.0f)
        {
            _699 = true;
        }
        else
        {
            _699 = draw_flags.z == 4.0f;
        }
        if (_699)
        {
            _699 = true;
        }
        else
        {
            _699 = draw_flags.z == 6.0f;
        }
        if (_699)
        {
            _700 = 1.0f - _700;
        }
        _616 = _700;
    }
    else
    {
        _616 = 1.0f;
    }
    float4 _631 = _615;
    float3 _646 = (_631.xyz * _900.xyz) + ((_631.w.xxx - _631.xyz) * _901);
    float4 _918 = _631;
    _918.x = _646.x;
    _918.y = _646.y;
    _918.z = _646.z;
    float4 _655 = _918 * _900.w;
    _615 = _655;
    float4 _617 = (_655 * _616) * float4(draw_tint.xyz * draw_tint.w, draw_tint.w);
    bool _618;
    if (draw_sources.w != 0.0f)
    {
        _618 = _617.w > 0.0f;
    }
    else
    {
        _618 = false;
    }
    if (_618)
    {
        float3 _686 = clamp(_617.xyz / _617.w.xxx, 0.0f.xxx, 1.0f.xxx);
        float _851 = _686.x;
        float _858;
        if (_851 <= 0.003130800090730190277099609375f)
        {
            _858 = 12.9200000762939453125f * _851;
        }
        else
        {
            _858 = (1.05499994754791259765625f * pow(_851, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _853 = _686.y;
        float _870;
        if (_853 <= 0.003130800090730190277099609375f)
        {
            _870 = 12.9200000762939453125f * _853;
        }
        else
        {
            _870 = (1.05499994754791259765625f * pow(_853, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _855 = _686.z;
        float _882;
        if (_855 <= 0.003130800090730190277099609375f)
        {
            _882 = 12.9200000762939453125f * _855;
        }
        else
        {
            _882 = (1.05499994754791259765625f * pow(_855, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float4 _688 = _617;
        float3 _690 = float3(_858, _870, _882) * _688.w;
        float4 _924 = _688;
        _924.x = _690.x;
        _924.y = _690.y;
        _924.z = _690.z;
        _617 = _924;
    }
    entryPointParam_colorMatrixFragment = _617;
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
