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
    float2 _600;
    if (draw_sources.x != 0.0f)
    {
        _600 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
    }
    else
    {
        _600 = input_texcoord;
    }
    float4 _624 = image.Sample(_image_sampler, _600);
    if (!(draw_flags.y != 0.0f))
    {
        float4 _629 = _624;
        float3 _633 = _629.xyz * _629.w;
        float4 _988 = _629;
        _988.x = _633.x;
        _988.y = _633.y;
        _988.z = _633.z;
        _624 = _988;
    }
    float4 result;
    if (blur_sigma > 0.0f)
    {
        int radius = int(ceil(3.0f * blur_sigma));
        uint _649_dummy_parameter;
        float2 _195 = float2(uint2(spvTextureSize(image, uint(0), _649_dummy_parameter)));
        float2 _15;
        if (blur_horizontal == 1.0f)
        {
            _15 = float2(1.0f / _195.x, 0.0f);
        }
        else
        {
            _15 = float2(0.0f, 1.0f / _195.y);
        }
        int i = -radius;
        float total = 0.0f;
        result = 0.0f.xxxx;
        bool _23;
        bool _24;
        bool _25;
        float2 _655;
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
                float _219 = float(i);
                float _225 = exp(((-0.5f) * (_219 / blur_sigma)) * (_219 / blur_sigma));
                float2 at = input_texcoord + (_15 * _219);
                total_1 = total + _225;
                float _231 = at.x;
                if (_231 < 0.0f)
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
                    _24 = _231 > 1.0f;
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
                    _655 = float2(at.x, 1.0f - at.y);
                }
                else
                {
                    _655 = at;
                }
                float4 _679 = image.Sample(_image_sampler, _655);
                if (!(draw_flags.y != 0.0f))
                {
                    float4 _684 = _679;
                    float3 _688 = _684.xyz * _684.w;
                    float4 _994 = _684;
                    _994.x = _688.x;
                    _994.y = _688.y;
                    _994.z = _688.z;
                    _679 = _994;
                }
                result += (_679 * _225);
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
        result = _624;
    }
    float2 _981 = input_maskcoord;
    float4 _982 = input_lightColor;
    float3 _983 = input_darkColor;
    float4 _697 = result;
    float _698;
    if (draw_flags.z != 0.0f)
    {
        float2 _847;
        if (draw_sources.y != 0.0f)
        {
            _847 = float2(_981.x, 1.0f - _981.y);
        }
        else
        {
            _847 = _981;
        }
        float4 _868 = maskImage.Sample(_maskImage_sampler, _847);
        if (!(draw_flags.w != 0.0f))
        {
            float4 _873 = _868;
            float3 _877 = _873.xyz * _873.w;
            float4 _1000 = _873;
            _1000.x = _877.x;
            _1000.y = _877.y;
            _1000.z = _877.z;
            _868 = _1000;
        }
        bool _781;
        if (draw_flags.z == 2.0f)
        {
            _781 = true;
        }
        else
        {
            _781 = draw_flags.z == 4.0f;
        }
        float _782;
        if (_781)
        {
            _782 = dot(_868.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
        }
        else
        {
            _782 = _868.w;
        }
        if (draw_flags.z == 5.0f)
        {
            _781 = true;
        }
        else
        {
            _781 = draw_flags.z == 6.0f;
        }
        if (_781)
        {
            float3 _783;
            if (_868.w > 0.0f)
            {
                _783 = clamp(_868.xyz / _868.w.xxx, 0.0f.xxx, 1.0f.xxx);
            }
            else
            {
                _783 = 0.0f.xxx;
            }
            float _895;
            if (_783.x <= 0.003130800090730190277099609375f)
            {
                _895 = 12.9200000762939453125f * _783.x;
            }
            else
            {
                _895 = (1.05499994754791259765625f * pow(_783.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _907;
            if (_783.y <= 0.003130800090730190277099609375f)
            {
                _907 = 12.9200000762939453125f * _783.y;
            }
            else
            {
                _907 = (1.05499994754791259765625f * pow(_783.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _919;
            if (_783.z <= 0.003130800090730190277099609375f)
            {
                _919 = 12.9200000762939453125f * _783.z;
            }
            else
            {
                _919 = (1.05499994754791259765625f * pow(_783.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            _782 = dot(float3(_895, _907, _919), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _868.w;
        }
        if (draw_flags.z == 3.0f)
        {
            _781 = true;
        }
        else
        {
            _781 = draw_flags.z == 4.0f;
        }
        if (_781)
        {
            _781 = true;
        }
        else
        {
            _781 = draw_flags.z == 6.0f;
        }
        if (_781)
        {
            _782 = 1.0f - _782;
        }
        _698 = _782;
    }
    else
    {
        _698 = 1.0f;
    }
    float4 _713 = _697;
    float3 _728 = (_713.xyz * _982.xyz) + ((_713.w.xxx - _713.xyz) * _983);
    float4 _1006 = _713;
    _1006.x = _728.x;
    _1006.y = _728.y;
    _1006.z = _728.z;
    float4 _737 = _1006 * _982.w;
    _697 = _737;
    float4 _699 = (_737 * _698) * float4(draw_tint.xyz * draw_tint.w, draw_tint.w);
    bool _700;
    if (draw_sources.w != 0.0f)
    {
        _700 = _699.w > 0.0f;
    }
    else
    {
        _700 = false;
    }
    if (_700)
    {
        float3 _768 = clamp(_699.xyz / _699.w.xxx, 0.0f.xxx, 1.0f.xxx);
        float _933 = _768.x;
        float _940;
        if (_933 <= 0.003130800090730190277099609375f)
        {
            _940 = 12.9200000762939453125f * _933;
        }
        else
        {
            _940 = (1.05499994754791259765625f * pow(_933, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _935 = _768.y;
        float _952;
        if (_935 <= 0.003130800090730190277099609375f)
        {
            _952 = 12.9200000762939453125f * _935;
        }
        else
        {
            _952 = (1.05499994754791259765625f * pow(_935, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _937 = _768.z;
        float _964;
        if (_937 <= 0.003130800090730190277099609375f)
        {
            _964 = 12.9200000762939453125f * _937;
        }
        else
        {
            _964 = (1.05499994754791259765625f * pow(_937, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float4 _770 = _699;
        float3 _772 = float3(_940, _952, _964) * _770.w;
        float4 _1012 = _770;
        _1012.x = _772.x;
        _1012.y = _772.y;
        _1012.z = _772.z;
        _699 = _1012;
    }
    entryPointParam_blurFragment = _699;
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
