cbuffer Draw2D_std140 : register(b2, space0)
{
    column_major float4x4 draw_transform : packoffset(c0);
    float4 draw_region : packoffset(c4);
    float4 draw_tint : packoffset(c5);
    float4 draw_flags : packoffset(c6);
    float4 draw_sources : packoffset(c7);
    float4 draw_target : packoffset(c8);
};

cbuffer BlurParams_std140 : register(b4, space0)
{
    float blur_sigma : packoffset(c0);
    float blur_horizontal : packoffset(c0.y);
};

Texture2D<float4> image : register(t0, space0);
SamplerState _image_sampler : register(s0, space0);
Texture2D<float4> maskImage : register(t1, space0);
SamplerState _maskImage_sampler : register(s1, space0);

static float2 input_texcoord;
static float2 input_maskcoord;
static float4 input_lightColor;
static float3 input_darkColor;
static float4 entryPointParam_blurFragment;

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
    float4 entryPointParam_blurFragment : SV_Target0;
};

uint2 spvTextureSize(Texture2D<float4> Tex, uint Level, out uint Param)
{
    uint2 ret;
    Tex.GetDimensions(Level, ret.x, ret.y, Param);
    return ret;
}

void frag_main()
{
    float2 _597;
    if (draw_sources.x != 0.0f)
    {
        _597 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
    }
    else
    {
        _597 = input_texcoord;
    }
    float4 _621 = image.Sample(_image_sampler, _597);
    if (!(draw_flags.y != 0.0f))
    {
        float4 _626 = _621;
        float3 _630 = _626.xyz * _626.w;
        float4 _985 = _626;
        _985.x = _630.x;
        _985.y = _630.y;
        _985.z = _630.z;
        _621 = _985;
    }
    float4 result;
    if (blur_sigma > 0.0f)
    {
        int radius = int(ceil(3.0f * blur_sigma));
        uint _646_dummy_parameter;
        float2 _192 = float2(uint2(spvTextureSize(image, uint(0), _646_dummy_parameter)));
        float2 _15;
        if (blur_horizontal == 1.0f)
        {
            _15 = float2(1.0f / _192.x, 0.0f);
        }
        else
        {
            _15 = float2(0.0f, 1.0f / _192.y);
        }
        int i = -radius;
        float total = 0.0f;
        result = 0.0f.xxxx;
        bool _23;
        bool _24;
        bool _25;
        float2 _652;
        for (;;)
        {
            float total_1;
            bool _33_ladder_break = false;
            do
            {
                if (!(i <= radius))
                {
                    _33_ladder_break = true;
                    break;
                }
                float _216 = float(i);
                float _222 = exp(((-0.5f) * (_216 / blur_sigma)) * (_216 / blur_sigma));
                float2 at = input_texcoord + (_15 * _216);
                total_1 = total + _222;
                float _228 = at.x;
                if (_228 < 0.0f)
                {
                    _23 = true;
                }
                else
                {
                    _23 = at.y < 0.0f;
                }
                if (_23)
                {
                    _24 = true;
                }
                else
                {
                    _24 = _228 > 1.0f;
                }
                if (_24)
                {
                    _25 = true;
                }
                else
                {
                    _25 = at.y > 1.0f;
                }
                if (_25)
                {
                    break;
                }
                if (draw_sources.x != 0.0f)
                {
                    _652 = float2(at.x, 1.0f - at.y);
                }
                else
                {
                    _652 = at;
                }
                float4 _676 = image.Sample(_image_sampler, _652);
                if (!(draw_flags.y != 0.0f))
                {
                    float4 _681 = _676;
                    float3 _685 = _681.xyz * _681.w;
                    float4 _991 = _681;
                    _991.x = _685.x;
                    _991.y = _685.y;
                    _991.z = _685.z;
                    _676 = _991;
                }
                result += (_676 * _222);
                break;
            } while(false);
            if (_33_ladder_break)
            {
                break;
            }
            i++;
            total = total_1;
            continue;
        }
        result /= total.xxxx;
    }
    else
    {
        result = _621;
    }
    float2 _978 = input_maskcoord;
    float4 _979 = input_lightColor;
    float3 _980 = input_darkColor;
    float4 _694 = result;
    float _695;
    if (draw_flags.z != 0.0f)
    {
        float2 _844;
        if (draw_sources.y != 0.0f)
        {
            _844 = float2(_978.x, 1.0f - _978.y);
        }
        else
        {
            _844 = _978;
        }
        float4 _865 = maskImage.Sample(_maskImage_sampler, _844);
        if (!(draw_flags.w != 0.0f))
        {
            float4 _870 = _865;
            float3 _874 = _870.xyz * _870.w;
            float4 _997 = _870;
            _997.x = _874.x;
            _997.y = _874.y;
            _997.z = _874.z;
            _865 = _997;
        }
        bool _778;
        if (draw_flags.z == 2.0f)
        {
            _778 = true;
        }
        else
        {
            _778 = draw_flags.z == 4.0f;
        }
        float _779;
        if (_778)
        {
            _779 = dot(_865.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
        }
        else
        {
            _779 = _865.w;
        }
        if (draw_flags.z == 5.0f)
        {
            _778 = true;
        }
        else
        {
            _778 = draw_flags.z == 6.0f;
        }
        if (_778)
        {
            float3 _780;
            if (_865.w > 0.0f)
            {
                _780 = clamp(_865.xyz / _865.w.xxx, 0.0f.xxx, 1.0f.xxx);
            }
            else
            {
                _780 = 0.0f.xxx;
            }
            float _892;
            if (_780.x <= 0.003130800090730190277099609375f)
            {
                _892 = 12.9200000762939453125f * _780.x;
            }
            else
            {
                _892 = (1.05499994754791259765625f * pow(_780.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _904;
            if (_780.y <= 0.003130800090730190277099609375f)
            {
                _904 = 12.9200000762939453125f * _780.y;
            }
            else
            {
                _904 = (1.05499994754791259765625f * pow(_780.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _916;
            if (_780.z <= 0.003130800090730190277099609375f)
            {
                _916 = 12.9200000762939453125f * _780.z;
            }
            else
            {
                _916 = (1.05499994754791259765625f * pow(_780.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            _779 = dot(float3(_892, _904, _916), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _865.w;
        }
        if (draw_flags.z == 3.0f)
        {
            _778 = true;
        }
        else
        {
            _778 = draw_flags.z == 4.0f;
        }
        if (_778)
        {
            _778 = true;
        }
        else
        {
            _778 = draw_flags.z == 6.0f;
        }
        if (_778)
        {
            _779 = 1.0f - _779;
        }
        _695 = _779;
    }
    else
    {
        _695 = 1.0f;
    }
    float4 _710 = _694;
    float3 _725 = (_710.xyz * _979.xyz) + ((_710.w.xxx - _710.xyz) * _980);
    float4 _1003 = _710;
    _1003.x = _725.x;
    _1003.y = _725.y;
    _1003.z = _725.z;
    float4 _734 = _1003 * _979.w;
    _694 = _734;
    float4 _696 = (_734 * _695) * float4(draw_tint.xyz * draw_tint.w, draw_tint.w);
    bool _697;
    if (draw_sources.w != 0.0f)
    {
        _697 = _696.w > 0.0f;
    }
    else
    {
        _697 = false;
    }
    if (_697)
    {
        float3 _765 = clamp(_696.xyz / _696.w.xxx, 0.0f.xxx, 1.0f.xxx);
        float _930 = _765.x;
        float _937;
        if (_930 <= 0.003130800090730190277099609375f)
        {
            _937 = 12.9200000762939453125f * _930;
        }
        else
        {
            _937 = (1.05499994754791259765625f * pow(_930, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _932 = _765.y;
        float _949;
        if (_932 <= 0.003130800090730190277099609375f)
        {
            _949 = 12.9200000762939453125f * _932;
        }
        else
        {
            _949 = (1.05499994754791259765625f * pow(_932, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _934 = _765.z;
        float _961;
        if (_934 <= 0.003130800090730190277099609375f)
        {
            _961 = 12.9200000762939453125f * _934;
        }
        else
        {
            _961 = (1.05499994754791259765625f * pow(_934, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float4 _767 = _696;
        float3 _769 = float3(_937, _949, _961) * _767.w;
        float4 _1009 = _767;
        _1009.x = _769.x;
        _1009.y = _769.y;
        _1009.z = _769.z;
        _696 = _1009;
    }
    entryPointParam_blurFragment = _696;
}

SPIRV_Cross_Output main(SPIRV_Cross_Input stage_input)
{
    input_texcoord = stage_input.input_texcoord;
    input_maskcoord = stage_input.input_maskcoord;
    input_lightColor = stage_input.input_lightColor;
    input_darkColor = stage_input.input_darkColor;
    frag_main();
    SPIRV_Cross_Output stage_output;
    stage_output.entryPointParam_blurFragment = entryPointParam_blurFragment;
    return stage_output;
}
