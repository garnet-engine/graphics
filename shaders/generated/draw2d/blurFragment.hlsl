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
    float blur_spacing : packoffset(c0.z);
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
    float2 _644;
    if (draw_sources.x != 0.0f)
    {
        _644 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
    }
    else
    {
        _644 = input_texcoord;
    }
    float4 _668 = image.Sample(_image_sampler, _644);
    if (!(draw_flags.y != 0.0f))
    {
        float4 _673 = _668;
        float3 _677 = _673.xyz * _673.w;
        float4 _1032 = _673;
        _1032.x = _677.x;
        _1032.y = _677.y;
        _1032.z = _677.z;
        _668 = _1032;
    }
    float4 result;
    if (blur_sigma > 0.0f)
    {
        int radius = int(ceil(3.0f * blur_sigma));
        uint _693_dummy_parameter;
        float2 _199 = float2(uint2(spvTextureSize(image, uint(0), _693_dummy_parameter)));
        bool horizontal = blur_horizontal == 1.0f;
        float _step;
        if (blur_spacing > 0.0f)
        {
            _step = blur_spacing;
        }
        else
        {
            if (horizontal)
            {
                _step = 1.0f / _199.x;
            }
            else
            {
                _step = 1.0f / _199.y;
            }
        }
        float2 _17;
        if (horizontal)
        {
            _17 = float2(_step, 0.0f);
        }
        else
        {
            _17 = float2(0.0f, _step);
        }
        int i = -radius;
        float total = 0.0f;
        result = 0.0f.xxxx;
        bool _24;
        bool _25;
        bool _26;
        float2 _699;
        for (;;)
        {
            float total_1;
            bool _40_ladder_break = false;
            do
            {
                if (!(i <= radius))
                {
                    _40_ladder_break = true;
                    break;
                }
                float _238 = float(i);
                float _244 = exp(((-0.5f) * (_238 / blur_sigma)) * (_238 / blur_sigma));
                float2 at = input_texcoord + (_17 * _238);
                total_1 = total + _244;
                float _250 = at.x;
                if (_250 < 0.0f)
                {
                    _24 = true;
                }
                else
                {
                    _24 = at.y < 0.0f;
                }
                if (_24)
                {
                    _25 = true;
                }
                else
                {
                    _25 = _250 > 1.0f;
                }
                if (_25)
                {
                    _26 = true;
                }
                else
                {
                    _26 = at.y > 1.0f;
                }
                if (_26)
                {
                    break;
                }
                if (draw_sources.x != 0.0f)
                {
                    _699 = float2(at.x, 1.0f - at.y);
                }
                else
                {
                    _699 = at;
                }
                float4 _723 = image.SampleLevel(_image_sampler, _699, 0.0f);
                if (!(draw_flags.y != 0.0f))
                {
                    float4 _728 = _723;
                    float3 _732 = _728.xyz * _728.w;
                    float4 _1038 = _728;
                    _1038.x = _732.x;
                    _1038.y = _732.y;
                    _1038.z = _732.z;
                    _723 = _1038;
                }
                result += (_723 * _244);
                break;
            } while(false);
            if (_40_ladder_break)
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
        result = _668;
    }
    float2 _1025 = input_maskcoord;
    float4 _1026 = input_lightColor;
    float3 _1027 = input_darkColor;
    float4 _741 = result;
    float _742;
    if (draw_flags.z != 0.0f)
    {
        float2 _891;
        if (draw_sources.y != 0.0f)
        {
            _891 = float2(_1025.x, 1.0f - _1025.y);
        }
        else
        {
            _891 = _1025;
        }
        float4 _912 = maskImage.Sample(_maskImage_sampler, _891);
        if (!(draw_flags.w != 0.0f))
        {
            float4 _917 = _912;
            float3 _921 = _917.xyz * _917.w;
            float4 _1044 = _917;
            _1044.x = _921.x;
            _1044.y = _921.y;
            _1044.z = _921.z;
            _912 = _1044;
        }
        bool _825;
        if (draw_flags.z == 2.0f)
        {
            _825 = true;
        }
        else
        {
            _825 = draw_flags.z == 4.0f;
        }
        float _826;
        if (_825)
        {
            _826 = dot(_912.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
        }
        else
        {
            _826 = _912.w;
        }
        if (draw_flags.z == 5.0f)
        {
            _825 = true;
        }
        else
        {
            _825 = draw_flags.z == 6.0f;
        }
        if (_825)
        {
            float3 _827;
            if (_912.w > 0.0f)
            {
                _827 = clamp(_912.xyz / _912.w.xxx, 0.0f.xxx, 1.0f.xxx);
            }
            else
            {
                _827 = 0.0f.xxx;
            }
            float _939;
            if (_827.x <= 0.003130800090730190277099609375f)
            {
                _939 = 12.9200000762939453125f * _827.x;
            }
            else
            {
                _939 = (1.05499994754791259765625f * pow(_827.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _951;
            if (_827.y <= 0.003130800090730190277099609375f)
            {
                _951 = 12.9200000762939453125f * _827.y;
            }
            else
            {
                _951 = (1.05499994754791259765625f * pow(_827.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _963;
            if (_827.z <= 0.003130800090730190277099609375f)
            {
                _963 = 12.9200000762939453125f * _827.z;
            }
            else
            {
                _963 = (1.05499994754791259765625f * pow(_827.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            _826 = dot(float3(_939, _951, _963), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _912.w;
        }
        if (draw_flags.z == 3.0f)
        {
            _825 = true;
        }
        else
        {
            _825 = draw_flags.z == 4.0f;
        }
        if (_825)
        {
            _825 = true;
        }
        else
        {
            _825 = draw_flags.z == 6.0f;
        }
        if (_825)
        {
            _826 = 1.0f - _826;
        }
        _742 = _826;
    }
    else
    {
        _742 = 1.0f;
    }
    float4 _757 = _741;
    float3 _772 = (_757.xyz * _1026.xyz) + ((_757.w.xxx - _757.xyz) * _1027);
    float4 _1050 = _757;
    _1050.x = _772.x;
    _1050.y = _772.y;
    _1050.z = _772.z;
    float4 _781 = _1050 * _1026.w;
    _741 = _781;
    float4 _743 = (_781 * _742) * float4(draw_tint.xyz * draw_tint.w, draw_tint.w);
    bool _744;
    if (draw_sources.w != 0.0f)
    {
        _744 = _743.w > 0.0f;
    }
    else
    {
        _744 = false;
    }
    if (_744)
    {
        float3 _812 = clamp(_743.xyz / _743.w.xxx, 0.0f.xxx, 1.0f.xxx);
        float _977 = _812.x;
        float _984;
        if (_977 <= 0.003130800090730190277099609375f)
        {
            _984 = 12.9200000762939453125f * _977;
        }
        else
        {
            _984 = (1.05499994754791259765625f * pow(_977, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _979 = _812.y;
        float _996;
        if (_979 <= 0.003130800090730190277099609375f)
        {
            _996 = 12.9200000762939453125f * _979;
        }
        else
        {
            _996 = (1.05499994754791259765625f * pow(_979, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _981 = _812.z;
        float _1008;
        if (_981 <= 0.003130800090730190277099609375f)
        {
            _1008 = 12.9200000762939453125f * _981;
        }
        else
        {
            _1008 = (1.05499994754791259765625f * pow(_981, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float4 _814 = _743;
        float3 _816 = float3(_984, _996, _1008) * _814.w;
        float4 _1056 = _814;
        _1056.x = _816.x;
        _1056.y = _816.y;
        _1056.z = _816.z;
        _743 = _1056;
    }
    entryPointParam_blurFragment = _743;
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
