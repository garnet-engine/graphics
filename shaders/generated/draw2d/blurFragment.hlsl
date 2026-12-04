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
    float2 _607;
    if (draw_sources.x != 0.0f)
    {
        _607 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
    }
    else
    {
        _607 = input_texcoord;
    }
    float4 _631 = image.Sample(_image_sampler, _607);
    if (!(draw_flags.y != 0.0f))
    {
        float4 _636 = _631;
        float3 _640 = _636.xyz * _636.w;
        float4 _1001 = _636;
        _1001.x = _640.x;
        _1001.y = _640.y;
        _1001.z = _640.z;
        _631 = _1001;
    }
    float4 result;
    if (draw_g.data[29].y > 0.0f)
    {
        int radius = int(ceil(3.0f * draw_g.data[29].y));
        uint _662_dummy_parameter;
        float2 _203 = float2(uint2(spvTextureSize(image, uint(0), _662_dummy_parameter)));
        float2 _15;
        if (draw_g.data[29].z == 1.0f)
        {
            _15 = float2(1.0f / _203.x, 0.0f);
        }
        else
        {
            _15 = float2(0.0f, 1.0f / _203.y);
        }
        int i = -radius;
        float total = 0.0f;
        result = 0.0f.xxxx;
        bool _23;
        bool _24;
        bool _25;
        float2 _668;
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
                float _226 = float(i);
                float _232 = exp(((-0.5f) * (_226 / draw_g.data[29].y)) * (_226 / draw_g.data[29].y));
                float2 at = input_texcoord + (_15 * _226);
                total_1 = total + _232;
                float _238 = at.x;
                if (_238 < 0.0f)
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
                    _24 = _238 > 1.0f;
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
                    _668 = float2(at.x, 1.0f - at.y);
                }
                else
                {
                    _668 = at;
                }
                float4 _692 = image.Sample(_image_sampler, _668);
                if (!(draw_flags.y != 0.0f))
                {
                    float4 _697 = _692;
                    float3 _701 = _697.xyz * _697.w;
                    float4 _1007 = _697;
                    _1007.x = _701.x;
                    _1007.y = _701.y;
                    _1007.z = _701.z;
                    _692 = _1007;
                }
                result += (_692 * _232);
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
        result = _631;
    }
    float2 _994 = input_maskcoord;
    float4 _995 = input_lightColor;
    float3 _996 = input_darkColor;
    float4 _710 = result;
    float _711;
    if (draw_flags.z != 0.0f)
    {
        float2 _860;
        if (draw_sources.y != 0.0f)
        {
            _860 = float2(_994.x, 1.0f - _994.y);
        }
        else
        {
            _860 = _994;
        }
        float4 _881 = maskImage.Sample(_maskImage_sampler, _860);
        if (!(draw_flags.w != 0.0f))
        {
            float4 _886 = _881;
            float3 _890 = _886.xyz * _886.w;
            float4 _1013 = _886;
            _1013.x = _890.x;
            _1013.y = _890.y;
            _1013.z = _890.z;
            _881 = _1013;
        }
        bool _794;
        if (draw_flags.z == 2.0f)
        {
            _794 = true;
        }
        else
        {
            _794 = draw_flags.z == 4.0f;
        }
        float _795;
        if (_794)
        {
            _795 = dot(_881.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
        }
        else
        {
            _795 = _881.w;
        }
        if (draw_flags.z == 5.0f)
        {
            _794 = true;
        }
        else
        {
            _794 = draw_flags.z == 6.0f;
        }
        if (_794)
        {
            float3 _796;
            if (_881.w > 0.0f)
            {
                _796 = clamp(_881.xyz / _881.w.xxx, 0.0f.xxx, 1.0f.xxx);
            }
            else
            {
                _796 = 0.0f.xxx;
            }
            float _908;
            if (_796.x <= 0.003130800090730190277099609375f)
            {
                _908 = 12.9200000762939453125f * _796.x;
            }
            else
            {
                _908 = (1.05499994754791259765625f * pow(_796.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _920;
            if (_796.y <= 0.003130800090730190277099609375f)
            {
                _920 = 12.9200000762939453125f * _796.y;
            }
            else
            {
                _920 = (1.05499994754791259765625f * pow(_796.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _932;
            if (_796.z <= 0.003130800090730190277099609375f)
            {
                _932 = 12.9200000762939453125f * _796.z;
            }
            else
            {
                _932 = (1.05499994754791259765625f * pow(_796.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            _795 = dot(float3(_908, _920, _932), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _881.w;
        }
        if (draw_flags.z == 3.0f)
        {
            _794 = true;
        }
        else
        {
            _794 = draw_flags.z == 4.0f;
        }
        if (_794)
        {
            _794 = true;
        }
        else
        {
            _794 = draw_flags.z == 6.0f;
        }
        if (_794)
        {
            _795 = 1.0f - _795;
        }
        _711 = _795;
    }
    else
    {
        _711 = 1.0f;
    }
    float4 _726 = _710;
    float3 _741 = (_726.xyz * _995.xyz) + ((_726.w.xxx - _726.xyz) * _996);
    float4 _1019 = _726;
    _1019.x = _741.x;
    _1019.y = _741.y;
    _1019.z = _741.z;
    float4 _750 = _1019 * _995.w;
    _710 = _750;
    float4 _712 = (_750 * _711) * float4(draw_tint.xyz * draw_tint.w, draw_tint.w);
    bool _713;
    if (draw_sources.w != 0.0f)
    {
        _713 = _712.w > 0.0f;
    }
    else
    {
        _713 = false;
    }
    if (_713)
    {
        float3 _781 = clamp(_712.xyz / _712.w.xxx, 0.0f.xxx, 1.0f.xxx);
        float _946 = _781.x;
        float _953;
        if (_946 <= 0.003130800090730190277099609375f)
        {
            _953 = 12.9200000762939453125f * _946;
        }
        else
        {
            _953 = (1.05499994754791259765625f * pow(_946, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _948 = _781.y;
        float _965;
        if (_948 <= 0.003130800090730190277099609375f)
        {
            _965 = 12.9200000762939453125f * _948;
        }
        else
        {
            _965 = (1.05499994754791259765625f * pow(_948, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _950 = _781.z;
        float _977;
        if (_950 <= 0.003130800090730190277099609375f)
        {
            _977 = 12.9200000762939453125f * _950;
        }
        else
        {
            _977 = (1.05499994754791259765625f * pow(_950, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float4 _783 = _712;
        float3 _785 = float3(_953, _965, _977) * _783.w;
        float4 _1025 = _783;
        _1025.x = _785.x;
        _1025.y = _785.y;
        _1025.z = _785.z;
        _712 = _1025;
    }
    entryPointParam_blurFragment = _712;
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
