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
static float2 input_paintcoord;
static float2 input_maskcoord;
static float4 input_lightColor;
static float3 input_darkColor;
static float4 entryPointParam_draw2dFragment;

struct SPIRV_Cross_Input
{
    float2 input_texcoord : TEXCOORD0;
    float2 input_maskcoord : TEXCOORD1;
    float2 input_paintcoord : TEXCOORD2;
    float4 input_lightColor : TEXCOORD3;
    float3 input_darkColor : TEXCOORD4;
    float4 garnet_link_position : SV_Position;
};

struct SPIRV_Cross_Output
{
    float4 entryPointParam_draw2dFragment : SV_Target0;
};

uint2 spvTextureSize(Texture2D<float4> Tex, uint Level, out uint Param)
{
    uint2 ret;
    Tex.GetDimensions(Level, ret.x, ret.y, Param);
    return ret;
}

void frag_main()
{
    bool _9142 = false;
    float2 _3875;
    if (draw_sources.x != 0.0f)
    {
        _3875 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
    }
    else
    {
        _3875 = input_texcoord;
    }
    float4 _3899 = image.Sample(_image_sampler, _3875);
    if (!(draw_flags.y != 0.0f))
    {
        float4 _3904 = _3899;
        float3 _3908 = _3904.xyz * _3904.w;
        float4 _9994 = _3904;
        _9994.x = _3908.x;
        _9994.y = _3908.y;
        _9994.z = _3908.z;
        _3899 = _9994;
    }
    float4 c = _3899;
    float4 _3918;
    do
    {
        bool _3938 = draw_g.data[29].x == 3.0f;
        bool _3919;
        if (_3938)
        {
            _3919 = true;
        }
        else
        {
            _3919 = draw_g.data[29].x == 4.0f;
        }
        if (_3919)
        {
            float2 _4374;
            if (draw_sources.y != 0.0f)
            {
                _4374 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
            }
            else
            {
                _4374 = input_texcoord;
            }
            bool _4394 = draw_flags.w != 0.0f;
            float4 _4395 = maskImage.Sample(_maskImage_sampler, _4374);
            if (!_4394)
            {
                float4 _4400 = _4395;
                float3 _4404 = _4400.xyz * _4400.w;
                float4 _10000 = _4400;
                _10000.x = _4404.x;
                _10000.y = _4404.y;
                _10000.z = _4404.z;
                _4395 = _10000;
            }
            if (_3938)
            {
                float4 _4414;
                do
                {
                    if (draw_g.data[29].y == 16.0f)
                    {
                        _4414 = min(_3899 + _4395, 1.0f.xxxx);
                        break;
                    }
                    float3 _4415;
                    if (_3899.w > 0.0f)
                    {
                        _4415 = clamp(_3899.xyz / _3899.w.xxx, 0.0f.xxx, 1.0f.xxx);
                    }
                    else
                    {
                        _4415 = 0.0f.xxx;
                    }
                    float3 _4416;
                    if (_4395.w > 0.0f)
                    {
                        _4416 = clamp(_4395.xyz / _4395.w.xxx, 0.0f.xxx, 1.0f.xxx);
                    }
                    else
                    {
                        _4416 = 0.0f.xxx;
                    }
                    float _4512;
                    do
                    {
                        if (draw_g.data[29].y == 1.0f)
                        {
                            _4512 = _4416.x * _4415.x;
                            break;
                        }
                        if (draw_g.data[29].y == 2.0f)
                        {
                            _4512 = (_4416.x + _4415.x) - (_4416.x * _4415.x);
                            break;
                        }
                        float _4513;
                        if (draw_g.data[29].y == 3.0f)
                        {
                            if (_4416.x <= 0.5f)
                            {
                                _4513 = (2.0f * _4416.x) * _4415.x;
                            }
                            else
                            {
                                _4513 = 1.0f - ((2.0f * (1.0f - _4416.x)) * (1.0f - _4415.x));
                            }
                            _4512 = _4513;
                            break;
                        }
                        if (draw_g.data[29].y == 4.0f)
                        {
                            _4512 = min(_4416.x, _4415.x);
                            break;
                        }
                        if (draw_g.data[29].y == 5.0f)
                        {
                            _4512 = max(_4416.x, _4415.x);
                            break;
                        }
                        if (draw_g.data[29].y == 6.0f)
                        {
                            if (_4416.x == 0.0f)
                            {
                                _4513 = 0.0f;
                            }
                            else
                            {
                                if (_4415.x == 1.0f)
                                {
                                    _4513 = 1.0f;
                                }
                                else
                                {
                                    _4513 = min(1.0f, _4416.x / (1.0f - _4415.x));
                                }
                            }
                            _4512 = _4513;
                            break;
                        }
                        if (draw_g.data[29].y == 7.0f)
                        {
                            if (_4416.x == 1.0f)
                            {
                                _4513 = 1.0f;
                            }
                            else
                            {
                                if (_4415.x == 0.0f)
                                {
                                    _4513 = 0.0f;
                                }
                                else
                                {
                                    _4513 = 1.0f - min(1.0f, (1.0f - _4416.x) / _4415.x);
                                }
                            }
                            _4512 = _4513;
                            break;
                        }
                        if (draw_g.data[29].y == 8.0f)
                        {
                            if (_4415.x <= 0.5f)
                            {
                                _4513 = (2.0f * _4416.x) * _4415.x;
                            }
                            else
                            {
                                _4513 = 1.0f - ((2.0f * (1.0f - _4416.x)) * (1.0f - _4415.x));
                            }
                            _4512 = _4513;
                            break;
                        }
                        if (draw_g.data[29].y == 9.0f)
                        {
                            if (_4416.x <= 0.25f)
                            {
                                _4513 = ((((16.0f * _4416.x) - 12.0f) * _4416.x) + 4.0f) * _4416.x;
                            }
                            else
                            {
                                _4513 = sqrt(_4416.x);
                            }
                            if (_4415.x <= 0.5f)
                            {
                                _4513 = _4416.x - (((1.0f - (2.0f * _4415.x)) * _4416.x) * (1.0f - _4416.x));
                            }
                            else
                            {
                                _4513 = _4416.x + (((2.0f * _4415.x) - 1.0f) * (_4513 - _4416.x));
                            }
                            _4512 = _4513;
                            break;
                        }
                        if (draw_g.data[29].y == 10.0f)
                        {
                            _4512 = abs(_4416.x - _4415.x);
                            break;
                        }
                        if (draw_g.data[29].y == 11.0f)
                        {
                            _4512 = (_4416.x + _4415.x) - ((2.0f * _4416.x) * _4415.x);
                            break;
                        }
                        _4512 = _4415.x;
                        break;
                    } while(false);
                    float _4641;
                    do
                    {
                        if (draw_g.data[29].y == 1.0f)
                        {
                            _4641 = _4416.y * _4415.y;
                            break;
                        }
                        if (draw_g.data[29].y == 2.0f)
                        {
                            _4641 = (_4416.y + _4415.y) - (_4416.y * _4415.y);
                            break;
                        }
                        float _4642;
                        if (draw_g.data[29].y == 3.0f)
                        {
                            if (_4416.y <= 0.5f)
                            {
                                _4642 = (2.0f * _4416.y) * _4415.y;
                            }
                            else
                            {
                                _4642 = 1.0f - ((2.0f * (1.0f - _4416.y)) * (1.0f - _4415.y));
                            }
                            _4641 = _4642;
                            break;
                        }
                        if (draw_g.data[29].y == 4.0f)
                        {
                            _4641 = min(_4416.y, _4415.y);
                            break;
                        }
                        if (draw_g.data[29].y == 5.0f)
                        {
                            _4641 = max(_4416.y, _4415.y);
                            break;
                        }
                        if (draw_g.data[29].y == 6.0f)
                        {
                            if (_4416.y == 0.0f)
                            {
                                _4642 = 0.0f;
                            }
                            else
                            {
                                if (_4415.y == 1.0f)
                                {
                                    _4642 = 1.0f;
                                }
                                else
                                {
                                    _4642 = min(1.0f, _4416.y / (1.0f - _4415.y));
                                }
                            }
                            _4641 = _4642;
                            break;
                        }
                        if (draw_g.data[29].y == 7.0f)
                        {
                            if (_4416.y == 1.0f)
                            {
                                _4642 = 1.0f;
                            }
                            else
                            {
                                if (_4415.y == 0.0f)
                                {
                                    _4642 = 0.0f;
                                }
                                else
                                {
                                    _4642 = 1.0f - min(1.0f, (1.0f - _4416.y) / _4415.y);
                                }
                            }
                            _4641 = _4642;
                            break;
                        }
                        if (draw_g.data[29].y == 8.0f)
                        {
                            if (_4415.y <= 0.5f)
                            {
                                _4642 = (2.0f * _4416.y) * _4415.y;
                            }
                            else
                            {
                                _4642 = 1.0f - ((2.0f * (1.0f - _4416.y)) * (1.0f - _4415.y));
                            }
                            _4641 = _4642;
                            break;
                        }
                        if (draw_g.data[29].y == 9.0f)
                        {
                            if (_4416.y <= 0.25f)
                            {
                                _4642 = ((((16.0f * _4416.y) - 12.0f) * _4416.y) + 4.0f) * _4416.y;
                            }
                            else
                            {
                                _4642 = sqrt(_4416.y);
                            }
                            if (_4415.y <= 0.5f)
                            {
                                _4642 = _4416.y - (((1.0f - (2.0f * _4415.y)) * _4416.y) * (1.0f - _4416.y));
                            }
                            else
                            {
                                _4642 = _4416.y + (((2.0f * _4415.y) - 1.0f) * (_4642 - _4416.y));
                            }
                            _4641 = _4642;
                            break;
                        }
                        if (draw_g.data[29].y == 10.0f)
                        {
                            _4641 = abs(_4416.y - _4415.y);
                            break;
                        }
                        if (draw_g.data[29].y == 11.0f)
                        {
                            _4641 = (_4416.y + _4415.y) - ((2.0f * _4416.y) * _4415.y);
                            break;
                        }
                        _4641 = _4415.y;
                        break;
                    } while(false);
                    float _4770;
                    do
                    {
                        if (draw_g.data[29].y == 1.0f)
                        {
                            _4770 = _4416.z * _4415.z;
                            break;
                        }
                        if (draw_g.data[29].y == 2.0f)
                        {
                            _4770 = (_4416.z + _4415.z) - (_4416.z * _4415.z);
                            break;
                        }
                        float _4771;
                        if (draw_g.data[29].y == 3.0f)
                        {
                            if (_4416.z <= 0.5f)
                            {
                                _4771 = (2.0f * _4416.z) * _4415.z;
                            }
                            else
                            {
                                _4771 = 1.0f - ((2.0f * (1.0f - _4416.z)) * (1.0f - _4415.z));
                            }
                            _4770 = _4771;
                            break;
                        }
                        if (draw_g.data[29].y == 4.0f)
                        {
                            _4770 = min(_4416.z, _4415.z);
                            break;
                        }
                        if (draw_g.data[29].y == 5.0f)
                        {
                            _4770 = max(_4416.z, _4415.z);
                            break;
                        }
                        if (draw_g.data[29].y == 6.0f)
                        {
                            if (_4416.z == 0.0f)
                            {
                                _4771 = 0.0f;
                            }
                            else
                            {
                                if (_4415.z == 1.0f)
                                {
                                    _4771 = 1.0f;
                                }
                                else
                                {
                                    _4771 = min(1.0f, _4416.z / (1.0f - _4415.z));
                                }
                            }
                            _4770 = _4771;
                            break;
                        }
                        if (draw_g.data[29].y == 7.0f)
                        {
                            if (_4416.z == 1.0f)
                            {
                                _4771 = 1.0f;
                            }
                            else
                            {
                                if (_4415.z == 0.0f)
                                {
                                    _4771 = 0.0f;
                                }
                                else
                                {
                                    _4771 = 1.0f - min(1.0f, (1.0f - _4416.z) / _4415.z);
                                }
                            }
                            _4770 = _4771;
                            break;
                        }
                        if (draw_g.data[29].y == 8.0f)
                        {
                            if (_4415.z <= 0.5f)
                            {
                                _4771 = (2.0f * _4416.z) * _4415.z;
                            }
                            else
                            {
                                _4771 = 1.0f - ((2.0f * (1.0f - _4416.z)) * (1.0f - _4415.z));
                            }
                            _4770 = _4771;
                            break;
                        }
                        if (draw_g.data[29].y == 9.0f)
                        {
                            if (_4416.z <= 0.25f)
                            {
                                _4771 = ((((16.0f * _4416.z) - 12.0f) * _4416.z) + 4.0f) * _4416.z;
                            }
                            else
                            {
                                _4771 = sqrt(_4416.z);
                            }
                            if (_4415.z <= 0.5f)
                            {
                                _4771 = _4416.z - (((1.0f - (2.0f * _4415.z)) * _4416.z) * (1.0f - _4416.z));
                            }
                            else
                            {
                                _4771 = _4416.z + (((2.0f * _4415.z) - 1.0f) * (_4771 - _4416.z));
                            }
                            _4770 = _4771;
                            break;
                        }
                        if (draw_g.data[29].y == 10.0f)
                        {
                            _4770 = abs(_4416.z - _4415.z);
                            break;
                        }
                        if (draw_g.data[29].y == 11.0f)
                        {
                            _4770 = (_4416.z + _4415.z) - ((2.0f * _4416.z) * _4415.z);
                            break;
                        }
                        _4770 = _4415.z;
                        break;
                    } while(false);
                    float3 _4417;
                    if (draw_g.data[29].y == 12.0f)
                    {
                        float _4936 = max(_4415.x, max(_4415.y, _4415.z)) - min(_4415.x, min(_4415.y, _4415.z));
                        float3 _4908;
                        if (_4936 > 0.0f)
                        {
                            _4908 = ((_4415 - min(_4415.x, min(_4415.y, _4415.z)).xxx) * (max(_4416.x, max(_4416.y, _4416.z)) - min(_4416.x, min(_4416.y, _4416.z)))) / _4936.xxx;
                        }
                        else
                        {
                            _4908 = 0.0f.xxx;
                        }
                        float _4939 = dot(_4416, float3(0.300000011920928955078125f, 0.589999973773956298828125f, 0.10999999940395355224609375f));
                        float3 _4946 = _4908 + (_4939 - dot(_4908, float3(0.300000011920928955078125f, 0.589999973773956298828125f, 0.10999999940395355224609375f))).xxx;
                        float _4947 = _4946.x;
                        float _4948 = _4946.y;
                        float _4949 = _4946.z;
                        float _4951 = min(_4947, min(_4948, _4949));
                        float _4953 = max(_4947, max(_4948, _4949));
                        float3 _4940;
                        if (_4951 < 0.0f)
                        {
                            _4940 = _4939.xxx + (((_4946 - _4939.xxx) * _4939) / (_4939 - _4951).xxx);
                        }
                        else
                        {
                            _4940 = _4946;
                        }
                        if (_4953 > 1.0f)
                        {
                            _4940 = _4939.xxx + (((_4940 - _4939.xxx) * (1.0f - _4939)) / (_4953 - _4939).xxx);
                        }
                        _4417 = _4940;
                    }
                    else
                    {
                        _4417 = float3(_4512, _4641, _4770);
                    }
                    if (draw_g.data[29].y == 13.0f)
                    {
                        float _5021 = max(_4416.x, max(_4416.y, _4416.z)) - min(_4416.x, min(_4416.y, _4416.z));
                        float3 _4993;
                        if (_5021 > 0.0f)
                        {
                            _4993 = ((_4416 - min(_4416.x, min(_4416.y, _4416.z)).xxx) * (max(_4415.x, max(_4415.y, _4415.z)) - min(_4415.x, min(_4415.y, _4415.z)))) / _5021.xxx;
                        }
                        else
                        {
                            _4993 = 0.0f.xxx;
                        }
                        float _5024 = dot(_4416, float3(0.300000011920928955078125f, 0.589999973773956298828125f, 0.10999999940395355224609375f));
                        float3 _5031 = _4993 + (_5024 - dot(_4993, float3(0.300000011920928955078125f, 0.589999973773956298828125f, 0.10999999940395355224609375f))).xxx;
                        float _5032 = _5031.x;
                        float _5033 = _5031.y;
                        float _5034 = _5031.z;
                        float _5036 = min(_5032, min(_5033, _5034));
                        float _5038 = max(_5032, max(_5033, _5034));
                        float3 _5025;
                        if (_5036 < 0.0f)
                        {
                            _5025 = _5024.xxx + (((_5031 - _5024.xxx) * _5024) / (_5024 - _5036).xxx);
                        }
                        else
                        {
                            _5025 = _5031;
                        }
                        if (_5038 > 1.0f)
                        {
                            _5025 = _5024.xxx + (((_5025 - _5024.xxx) * (1.0f - _5024)) / (_5038 - _5024).xxx);
                        }
                        _4417 = _5025;
                    }
                    if (draw_g.data[29].y == 14.0f)
                    {
                        float _5070 = dot(_4416, float3(0.300000011920928955078125f, 0.589999973773956298828125f, 0.10999999940395355224609375f));
                        float3 _5077 = _4415 + (_5070 - dot(_4415, float3(0.300000011920928955078125f, 0.589999973773956298828125f, 0.10999999940395355224609375f))).xxx;
                        float _5078 = _5077.x;
                        float _5079 = _5077.y;
                        float _5080 = _5077.z;
                        float _5082 = min(_5078, min(_5079, _5080));
                        float _5084 = max(_5078, max(_5079, _5080));
                        float3 _5071;
                        if (_5082 < 0.0f)
                        {
                            _5071 = _5070.xxx + (((_5077 - _5070.xxx) * _5070) / (_5070 - _5082).xxx);
                        }
                        else
                        {
                            _5071 = _5077;
                        }
                        if (_5084 > 1.0f)
                        {
                            _5071 = _5070.xxx + (((_5071 - _5070.xxx) * (1.0f - _5070)) / (_5084 - _5070).xxx);
                        }
                        _4417 = _5071;
                    }
                    if (draw_g.data[29].y == 15.0f)
                    {
                        float _5116 = dot(_4415, float3(0.300000011920928955078125f, 0.589999973773956298828125f, 0.10999999940395355224609375f));
                        float3 _5123 = _4416 + (_5116 - dot(_4416, float3(0.300000011920928955078125f, 0.589999973773956298828125f, 0.10999999940395355224609375f))).xxx;
                        float _5124 = _5123.x;
                        float _5125 = _5123.y;
                        float _5126 = _5123.z;
                        float _5128 = min(_5124, min(_5125, _5126));
                        float _5130 = max(_5124, max(_5125, _5126));
                        float3 _5117;
                        if (_5128 < 0.0f)
                        {
                            _5117 = _5116.xxx + (((_5123 - _5116.xxx) * _5116) / (_5116 - _5128).xxx);
                        }
                        else
                        {
                            _5117 = _5123;
                        }
                        if (_5130 > 1.0f)
                        {
                            _5117 = _5116.xxx + (((_5117 - _5116.xxx) * (1.0f - _5116)) / (_5130 - _5116).xxx);
                        }
                        _4417 = _5117;
                    }
                    float _4495 = 1.0f - _3899.w;
                    _4414 = float4(((_4395.xyz * _4495) + (_3899.xyz * (1.0f - _4395.w))) + (_4417 * (_3899.w * _4395.w)), _3899.w + (_4395.w * _4495));
                    break;
                } while(false);
                _3918 = _4414;
                break;
            }
            if (_3899.w <= 0.0f)
            {
                _3918 = _4395;
                break;
            }
            float2 _3961 = ((_3899.xy * 2.0f) / _3899.w.xx) - 1.0f.xx;
            float2 _3972 = (input_texcoord + (draw_g.data[29].yz * _3961.x)) + (float2(draw_g.data[29].w, draw_g.data[30].x) * _3961.y);
            float2 _5172;
            if (draw_sources.y != 0.0f)
            {
                _5172 = float2(_3972.x, 1.0f - _3972.y);
            }
            else
            {
                _5172 = _3972;
            }
            float4 _5187 = maskImage.Sample(_maskImage_sampler, _5172);
            if (!_4394)
            {
                float4 _5192 = _5187;
                float3 _5196 = _5192.xyz * _5192.w;
                float4 _10006 = _5192;
                _10006.x = _5196.x;
                _10006.y = _5196.y;
                _10006.z = _5196.z;
                _5187 = _10006;
            }
            _3918 = lerp(_4395, _5187, _3899.w.xxxx);
            break;
        }
        float3 _3920;
        float _3921;
        int _3922;
        if (draw_g.data[29].x == 1.0f)
        {
            if (_3899.w > 0.0f)
            {
                _3920 = _3899.xyz / _3899.w.xxx;
            }
            else
            {
                _3920 = 0.0f.xxx;
            }
            float4 _3923 = float4(_3920, _3899.w);
            float4 _3924 = 0.0f.xxxx;
            _3922 = 0;
            for (;;)
            {
                if (!(_3922 < 4))
                {
                    break;
                }
                int _3925 = 0;
                for (;;)
                {
                    if (!(_3925 < 5))
                    {
                        break;
                    }
                    int _4009 = (_3922 * 5) + _3925;
                    float4 _3926 = draw_g.data[30 + (_4009 / 4)];
                    if (_3925 == 4)
                    {
                        _3921 = 1.0f;
                    }
                    else
                    {
                        _3921 = _3923[_3925];
                    }
                    _3924[_3922] += (_3926[_4009 - 4 * (_4009 / 4)] * _3921);
                    _3925++;
                    continue;
                }
                _3922++;
                continue;
            }
            float4 _4042 = _3924;
            float4 _4043 = clamp(_4042, 0.0f.xxxx, 1.0f.xxxx);
            _3924 = _4043;
            float _4045 = _4043.w;
            _3918 = float4(_4043.xyz * _4045, _4045);
            break;
        }
        if (draw_g.data[29].x == 2.0f)
        {
            _3919 = draw_g.data[29].y > 0.0f;
        }
        else
        {
            _3919 = false;
        }
        if (_3919)
        {
            int _4060 = int(ceil(3.0f * draw_g.data[29].y));
            uint _5218_dummy_parameter;
            float2 _4062 = float2(uint2(spvTextureSize(image, uint(0), _5218_dummy_parameter)));
            float2 _3927;
            if (draw_g.data[29].z == 1.0f)
            {
                _3927 = float2(1.0f / _4062.x, 0.0f);
            }
            else
            {
                _3927 = float2(0.0f, 1.0f / _4062.y);
            }
            _3922 = -_4060;
            _3921 = 0.0f;
            float4 _3928 = 0.0f.xxxx;
            bool _3929;
            bool _3930;
            float2 _5224;
            for (;;)
            {
                float _4094;
                bool _4077_ladder_break = false;
                do
                {
                    if (!(_3922 <= _4060))
                    {
                        _4077_ladder_break = true;
                        break;
                    }
                    float _4084 = float(_3922);
                    float _4089 = exp(((-0.5f) * (_4084 / draw_g.data[29].y)) * (_4084 / draw_g.data[29].y));
                    float2 _4092 = input_texcoord + (_3927 * _4084);
                    _4094 = _3921 + _4089;
                    float _4095 = _4092.x;
                    if (_4095 < 0.0f)
                    {
                        _3919 = true;
                    }
                    else
                    {
                        _3919 = _4092.y < 0.0f;
                    }
                    if (_3919)
                    {
                        _3929 = true;
                    }
                    else
                    {
                        _3929 = _4095 > 1.0f;
                    }
                    if (_3929)
                    {
                        _3930 = true;
                    }
                    else
                    {
                        _3930 = _4092.y > 1.0f;
                    }
                    if (_3930)
                    {
                        break;
                    }
                    if (draw_sources.x != 0.0f)
                    {
                        _5224 = float2(_4092.x, 1.0f - _4092.y);
                    }
                    else
                    {
                        _5224 = _4092;
                    }
                    float4 _5248 = image.Sample(_image_sampler, _5224);
                    if (!(draw_flags.y != 0.0f))
                    {
                        float4 _5253 = _5248;
                        float3 _5257 = _5253.xyz * _5253.w;
                        float4 _10012 = _5253;
                        _10012.x = _5257.x;
                        _10012.y = _5257.y;
                        _10012.z = _5257.z;
                        _5248 = _10012;
                    }
                    _3928 += (_5248 * _4089);
                    break;
                } while(false);
                if (_4077_ladder_break)
                {
                    break;
                }
                _3922++;
                _3921 = _4094;
                continue;
            }
            _3918 = _3928 / _3921.xxxx;
            break;
        }
        if (draw_g.data[29].x == 5.0f)
        {
            if (_3899.w <= 0.0f)
            {
                _3918 = 0.0f.xxxx;
                break;
            }
            float3 _4144 = max(_3899.xyz / _3899.w.xxx, 0.0f.xxx) * draw_g.data[29].y;
            if (draw_g.data[29].z > 1.5f)
            {
                _3920 = clamp((_4144 * ((_4144 * 2.5099999904632568359375f) + 0.02999999932944774627685546875f.xxx)) / ((_4144 * ((_4144 * 2.4300000667572021484375f) + 0.589999973773956298828125f.xxx)) + 0.14000000059604644775390625f.xxx), 0.0f.xxx, 1.0f.xxx);
            }
            else
            {
                if (draw_g.data[29].z > 0.5f)
                {
                    float _4157 = dot(_4144, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
                    _3920 = clamp(_4144 * ((_4157 / (1.0f + (_4157 * 0.550000011920928955078125f))) / max(_4157, 9.9999997473787516355514526367188e-06f)), 0.0f.xxx, 1.0f.xxx);
                }
                else
                {
                    _3920 = 1.0f.xxx - (1.0f.xxx / (1.0f.xxx + _4144));
                }
            }
            _3918 = float4(_3920 * _3899.w, _3899.w);
            break;
        }
        if (draw_g.data[29].x == 6.0f)
        {
            uint _5358_dummy_parameter;
            float2 _5271 = float2(uint2(spvTextureSize(image, uint(0), _5358_dummy_parameter)));
            float2 _5273 = 1.0f.xx / _5271;
            float2 _5275 = input_texcoord + ((-1.0f).xx / _5271);
            float2 _5364;
            if (draw_sources.x != 0.0f)
            {
                _5364 = float2(_5275.x, 1.0f - _5275.y);
            }
            else
            {
                _5364 = _5275;
            }
            float4 _5380 = image.Sample(_image_sampler, _5364);
            float _5278 = dot(_5380.xyz, float3(0.2989999949932098388671875f, 0.58700001239776611328125f, 0.114000000059604644775390625f));
            float2 _5280 = input_texcoord + (float2(1.0f, -1.0f) / _5271);
            float2 _5382;
            if (draw_sources.x != 0.0f)
            {
                _5382 = float2(_5280.x, 1.0f - _5280.y);
            }
            else
            {
                _5382 = _5280;
            }
            float4 _5398 = image.Sample(_image_sampler, _5382);
            float _5283 = dot(_5398.xyz, float3(0.2989999949932098388671875f, 0.58700001239776611328125f, 0.114000000059604644775390625f));
            float2 _5285 = input_texcoord + (float2(-1.0f, 1.0f) / _5271);
            float2 _5400;
            if (draw_sources.x != 0.0f)
            {
                _5400 = float2(_5285.x, 1.0f - _5285.y);
            }
            else
            {
                _5400 = _5285;
            }
            float4 _5416 = image.Sample(_image_sampler, _5400);
            float _5288 = dot(_5416.xyz, float3(0.2989999949932098388671875f, 0.58700001239776611328125f, 0.114000000059604644775390625f));
            float2 _5289 = input_texcoord + _5273;
            float2 _5418;
            if (draw_sources.x != 0.0f)
            {
                _5418 = float2(_5289.x, 1.0f - _5289.y);
            }
            else
            {
                _5418 = _5289;
            }
            float4 _5434 = image.Sample(_image_sampler, _5418);
            float _5292 = dot(_5434.xyz, float3(0.2989999949932098388671875f, 0.58700001239776611328125f, 0.114000000059604644775390625f));
            float _5294 = dot(_3899.xyz, float3(0.2989999949932098388671875f, 0.58700001239776611328125f, 0.114000000059604644775390625f));
            float _5303 = _5278 + _5283;
            float _5306 = -(_5303 - (_5288 + _5292));
            float _5309 = (_5278 + _5288) - (_5283 + _5292);
            float2 _5322 = clamp(float2(_5306, _5309) * (1.0f / (min(abs(_5306), abs(_5309)) + max(((_5303 + _5288) + _5292) * 0.03125f, 0.0078125f))), (-8.0f).xx, 8.0f.xx) * _5273;
            float2 _5324 = input_texcoord + (_5322 * (-0.1666666567325592041015625f));
            float2 _5436;
            if (draw_sources.x != 0.0f)
            {
                _5436 = float2(_5324.x, 1.0f - _5324.y);
            }
            else
            {
                _5436 = _5324;
            }
            float4 _5452 = image.Sample(_image_sampler, _5436);
            float2 _5327 = input_texcoord + (_5322 * 0.166666686534881591796875f);
            float2 _5454;
            if (draw_sources.x != 0.0f)
            {
                _5454 = float2(_5327.x, 1.0f - _5327.y);
            }
            else
            {
                _5454 = _5327;
            }
            float4 _5470 = image.Sample(_image_sampler, _5454);
            float4 _5330 = (_5452 + _5470) * 0.5f;
            float2 _5332 = _5322 * 0.5f;
            float2 _5333 = input_texcoord - _5332;
            float2 _5472;
            if (draw_sources.x != 0.0f)
            {
                _5472 = float2(_5333.x, 1.0f - _5333.y);
            }
            else
            {
                _5472 = _5333;
            }
            float4 _5488 = image.Sample(_image_sampler, _5472);
            float2 _5335 = input_texcoord + _5332;
            float2 _5490;
            if (draw_sources.x != 0.0f)
            {
                _5490 = float2(_5335.x, 1.0f - _5335.y);
            }
            else
            {
                _5490 = _5335;
            }
            float4 _5506 = image.Sample(_image_sampler, _5490);
            float4 _5339 = (_5330 * 0.5f) + ((_5488 + _5506) * 0.25f);
            float _5341 = dot(_5339.xyz, float3(0.2989999949932098388671875f, 0.58700001239776611328125f, 0.114000000059604644775390625f));
            bool _5266;
            if (_5341 < min(_5294, min(min(_5278, _5283), min(_5288, _5292))))
            {
                _5266 = true;
            }
            else
            {
                _5266 = _5341 > max(_5294, max(max(_5278, _5283), max(_5288, _5292)));
            }
            float4 _5267;
            if (_5266)
            {
                _5267 = _5330;
            }
            else
            {
                _5267 = _5339;
            }
            _3918 = _5267;
            break;
        }
        if (draw_g.data[29].x == 7.0f)
        {
            if (_3899.w > 0.0f)
            {
                _3920 = max(_3899.xyz / _3899.w.xxx, 0.0f.xxx);
            }
            else
            {
                _3920 = 0.0f.xxx;
            }
            float _4200 = dot(_3920, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
            float _4203 = _4200 - draw_g.data[29].y;
            float _4206 = clamp(_4203 + draw_g.data[29].z, 0.0f, 2.0f * draw_g.data[29].z);
            if (draw_g.data[29].z > 0.0f)
            {
                _3921 = (_4206 * _4206) / ((4.0f * draw_g.data[29].z) + 9.9999997473787516355514526367188e-06f);
            }
            else
            {
                _3921 = 0.0f;
            }
            float _3931;
            if (_4200 > 9.9999997473787516355514526367188e-06f)
            {
                _3931 = max(_3921, _4203) / _4200;
            }
            else
            {
                _3931 = 0.0f;
            }
            _3918 = float4((_3920 * _3931) * _3899.w, _3899.w);
            break;
        }
        if (draw_g.data[29].x == 8.0f)
        {
            float2 _5514;
            if (draw_sources.y != 0.0f)
            {
                _5514 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
            }
            else
            {
                _5514 = input_texcoord;
            }
            float4 _5535 = maskImage.Sample(_maskImage_sampler, _5514);
            if (!(draw_flags.w != 0.0f))
            {
                float4 _5540 = _5535;
                float3 _5544 = _5540.xyz * _5540.w;
                float4 _10018 = _5540;
                _10018.x = _5544.x;
                _10018.y = _5544.y;
                _10018.z = _5544.z;
                _5535 = _10018;
            }
            float3 _4236 = max(_5535.xyz, 0.0f.xxx) * draw_g.data[29].y;
            _3918 = float4(_3899.xyz + _4236, max(_3899.w, clamp(max(_4236.x, max(_4236.y, _4236.z)), 0.0f, 1.0f)));
            break;
        }
        if (draw_g.data[29].x == 9.0f)
        {
            float4 _5554;
            do
            {
                bool _5578 = draw_g.data[30].w > 0.5f;
                uint _5725_dummy_parameter;
                float2 _5580 = float2(uint2(spvTextureSize(image, uint(0), _5725_dummy_parameter)));
                uint _5737_dummy_parameter;
                int2 _5582 = int2(uint2(spvTextureSize(maskImage, uint(0), _5737_dummy_parameter)));
                float2 _5775;
                if (draw_sources.y != 0.0f)
                {
                    _5775 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
                }
                else
                {
                    _5775 = input_texcoord;
                }
                float _5761 = dot(maskImage.Load(int3(int3(clamp(int2(floor(_5775 * float2(_5582))), int2(0, 0), _5582 - int2(1, 1)), 0).xy, 0)).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
                float _5743;
                if (_5578)
                {
                    _5743 = draw_g.data[29].w + (_5761 * (draw_g.data[30].x - draw_g.data[29].w));
                }
                else
                {
                    _5743 = (draw_g.data[29].w * draw_g.data[30].x) / max(draw_g.data[30].x - (_5761 * (draw_g.data[30].x - draw_g.data[29].w)), 9.9999999747524270787835121154785e-07f);
                }
                float _5793 = _5743 - draw_g.data[29].y;
                float _5796 = clamp(abs(_5793) / draw_g.data[29].z, 0.0f, 1.0f);
                float _5800 = (_5796 * _5796) * (3.0f - (2.0f * _5796));
                float _5790;
                if (_5793 < 0.0f)
                {
                    _5790 = (-_5800) * draw_g.data[30].y;
                }
                else
                {
                    _5790 = _5800 * draw_g.data[30].z;
                }
                float _5585 = abs(_5790);
                float _5586 = max(_5585, draw_g.data[30].y);
                if (_5586 < 0.25f)
                {
                    _5554 = _3899;
                    break;
                }
                float _5591 = max(0.00999999977648258209228515625f * _5743, 0.001000000047497451305389404296875f);
                int _5555 = 0;
                float4 _5556 = 0.0f.xxxx;
                float _5558 = 0.0f;
                float _5559 = 0.0f;
                float4 _5557 = _3899;
                float _5560 = 1.0f;
                float4 _5561;
                float _5562;
                float _5563;
                float4 _5564;
                float _5565;
                float _5809;
                float2 _5841;
                float _5856;
                float2 _5875;
                for (;;)
                {
                    if (!(_5555 < 32))
                    {
                        break;
                    }
                    float _5601 = float(_5555);
                    float _5605 = sqrt((_5601 + 0.5f) * 0.03125f) * _5586;
                    float _5606 = _5601 * 2.3999631404876708984375f;
                    float2 _5614 = clamp(input_texcoord + (float2(cos(_5606), sin(_5606)) * (_5605.xx / _5580)), 0.0f.xx, 1.0f.xx);
                    if (draw_sources.y != 0.0f)
                    {
                        _5841 = float2(_5614.x, 1.0f - _5614.y);
                    }
                    else
                    {
                        _5841 = _5614;
                    }
                    float _5827 = dot(maskImage.Load(int3(int3(clamp(int2(floor(_5841 * float2(_5582))), int2(0, 0), _5582 - int2(1, 1)), 0).xy, 0)).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
                    if (_5578)
                    {
                        _5809 = draw_g.data[29].w + (_5827 * (draw_g.data[30].x - draw_g.data[29].w));
                    }
                    else
                    {
                        _5809 = (draw_g.data[29].w * draw_g.data[30].x) / max(draw_g.data[30].x - (_5827 * (draw_g.data[30].x - draw_g.data[29].w)), 9.9999999747524270787835121154785e-07f);
                    }
                    float _5859 = _5809 - draw_g.data[29].y;
                    float _5862 = clamp(abs(_5859) / draw_g.data[29].z, 0.0f, 1.0f);
                    float _5866 = (_5862 * _5862) * (3.0f - (2.0f * _5862));
                    if (_5859 < 0.0f)
                    {
                        _5856 = (-_5866) * draw_g.data[30].y;
                    }
                    else
                    {
                        _5856 = _5866 * draw_g.data[30].z;
                    }
                    float _5617 = abs(_5856);
                    if (draw_sources.x != 0.0f)
                    {
                        _5875 = float2(_5614.x, 1.0f - _5614.y);
                    }
                    else
                    {
                        _5875 = _5614;
                    }
                    float4 _5899 = image.Sample(_image_sampler, _5875);
                    if (!(draw_flags.y != 0.0f))
                    {
                        float4 _5904 = _5899;
                        float3 _5908 = _5904.xyz * _5904.w;
                        float4 _10024 = _5904;
                        _10024.x = _5908.x;
                        _10024.y = _5908.y;
                        _10024.z = _5908.z;
                        _5899 = _10024;
                    }
                    if (_5809 < (_5743 - _5591))
                    {
                        if (_5856 < 0.0f)
                        {
                            float _5653 = smoothstep(_5605 - 0.5f, _5605 + 0.5f, _5617);
                            if (_5653 > 0.0f)
                            {
                                _5561 = _5556 + (_5899 * _5653);
                                _5562 = _5558 + _5653;
                                _5563 = _5559 + ((_5653 * ((_5586 * _5586) / max(_5617 * _5617, 1.0f))) * 0.03125f);
                            }
                            else
                            {
                                _5561 = _5556;
                                _5562 = _5558;
                                _5563 = _5559;
                            }
                            _5564 = _5557;
                            _5565 = _5560;
                        }
                        else
                        {
                            float _5641 = smoothstep(_5605 - 0.5f, _5605 + 0.5f, _5617);
                            _5561 = _5556;
                            _5562 = _5558;
                            _5563 = _5559;
                            _5564 = _5557 + (_5899 * _5641);
                            _5565 = _5560 + _5641;
                        }
                        _5557 = _5564;
                        _5560 = _5565;
                    }
                    else
                    {
                        float _5627 = smoothstep(_5605 - 0.5f, _5605 + 0.5f, min(_5617, _5585));
                        _5561 = _5556;
                        _5562 = _5558;
                        _5563 = _5559;
                        _5557 += (_5899 * _5627);
                        _5560 += _5627;
                    }
                    _5555++;
                    _5556 = _5561;
                    _5558 = _5562;
                    _5559 = _5563;
                    continue;
                }
                float4 _5692 = _5557 / _5560.xxxx;
                if (_5558 > 0.0f)
                {
                    _5554 = lerp(_5692, _5556 / _5558.xxxx, clamp(_5559, 0.0f, 1.0f).xxxx);
                    break;
                }
                _5554 = _5692;
                break;
            } while(false);
            _3918 = _5554;
            break;
        }
        if (draw_g.data[29].x == 10.0f)
        {
            if (draw_g.data[29].z <= 0.0f)
            {
                _3919 = true;
            }
            else
            {
                _3919 = _3899.w <= 0.0f;
            }
            if (_3919)
            {
                _3918 = _3899;
                break;
            }
            float3 _4270 = clamp(_3899.xyz / _3899.w.xxx, 0.0f.xxx, 1.0f.xxx);
            if (draw_g.data[29].w > 0.5f)
            {
                float _5919 = _4270.x;
                float _5926;
                if (_5919 <= 0.003130800090730190277099609375f)
                {
                    _5926 = 12.9200000762939453125f * _5919;
                }
                else
                {
                    _5926 = (1.05499994754791259765625f * pow(_5919, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _5921 = _4270.y;
                float _5938;
                if (_5921 <= 0.003130800090730190277099609375f)
                {
                    _5938 = 12.9200000762939453125f * _5921;
                }
                else
                {
                    _5938 = (1.05499994754791259765625f * pow(_5921, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _5923 = _4270.z;
                float _5950;
                if (_5923 <= 0.003130800090730190277099609375f)
                {
                    _5950 = 12.9200000762939453125f * _5923;
                }
                else
                {
                    _5950 = (1.05499994754791259765625f * pow(_5923, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                _3920 = float3(_5926, _5938, _5950);
            }
            else
            {
                _3920 = _4270;
            }
            float _4277 = draw_g.data[29].y - 1.0f;
            float _4280 = _3920.z * _4277;
            float _4281 = floor(_4280);
            float _4290 = (0.5f + (_3920.x * _4277)) / (draw_g.data[29].y * draw_g.data[29].y);
            float _4295 = (0.5f + (_3920.y * _4277)) / draw_g.data[29].y;
            float _4297 = (_4281 / draw_g.data[29].y) + _4290;
            float2 _5968;
            if (draw_sources.y != 0.0f)
            {
                _5968 = float2(_4297, 1.0f - _4295);
            }
            else
            {
                _5968 = float2(_4297, _4295);
            }
            float4 _5966 = maskImage.Sample(_maskImage_sampler, _5968);
            float _4302 = (min(_4281 + 1.0f, _4277) / draw_g.data[29].y) + _4290;
            float2 _5989;
            if (draw_sources.y != 0.0f)
            {
                _5989 = float2(_4302, 1.0f - _4295);
            }
            else
            {
                _5989 = float2(_4302, _4295);
            }
            _3918 = float4(lerp(_4270, lerp(_5966.xyz, maskImage.Sample(_maskImage_sampler, _5989).xyz, (_4280 - _4281).xxx), draw_g.data[29].z.xxx) * _3899.w, _3899.w);
            break;
        }
        if (draw_g.data[29].x == 11.0f)
        {
            if (_3899.w <= 0.0f)
            {
                _3918 = _3899;
                break;
            }
            float2 _4321 = (input_texcoord - 0.5f.xx) * 2.0f;
            _4321.x = _4321.x * draw_g.data[29].w;
            _3918 = float4(lerp(_3899.xyz / _3899.w.xxx, draw_g.data[30].xyz, clamp(smoothstep(1.0f - draw_g.data[29].z, 1.4500000476837158203125f, length(_4321)) * draw_g.data[29].y, 0.0f, 1.0f).xxx) * _3899.w, _3899.w);
            break;
        }
        if (draw_g.data[29].x == 12.0f)
        {
            float4 _6011;
            do
            {
                bool _6012;
                if (draw_g.data[30].z <= 0.0f)
                {
                    _6012 = true;
                }
                else
                {
                    _6012 = _3899.w <= 0.0f;
                }
                if (_6012)
                {
                    _6011 = _3899;
                    break;
                }
                uint _6227_dummy_parameter;
                int2 _6037 = int2(uint2(spvTextureSize(maskImage, uint(0), _6227_dummy_parameter)));
                float2 _6251;
                if (draw_sources.y != 0.0f)
                {
                    _6251 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
                }
                else
                {
                    _6251 = input_texcoord;
                }
                float _6250 = dot(maskImage.Load(int3(int3(clamp(int2(floor(_6251 * float2(_6037))), int2(0, 0), _6037 - int2(1, 1)), 0).xy, 0)).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
                if (_6250 >= 0.99989998340606689453125f)
                {
                    _6011 = _3899;
                    break;
                }
                float4x4 _6294 = transpose(float4x4(draw_g.data[1], draw_g.data[2], draw_g.data[3], draw_g.data[4]));
                float4x4 _6322 = transpose(float4x4(draw_g.data[5], draw_g.data[6], draw_g.data[7], draw_g.data[8]));
                float4 _6340 = mul(_6322, float4(float2((input_texcoord.x * 2.0f) - 1.0f, 1.0f - (input_texcoord.y * 2.0f)), _6250, 1.0f));
                float _6342 = _6340.w;
                float _6329;
                if (_6342 < 0.0f)
                {
                    _6329 = -1.0f;
                }
                else
                {
                    _6329 = 1.0f;
                }
                float3 _6352 = (_6340.xyz / max(abs(_6342), 9.9999999747524270787835121154785e-07f).xxx) * _6329;
                float3 _6354;
                do
                {
                    float2 _6363 = 1.0f.xx / float2(_6037);
                    float2 _6365 = float2(_6363.x, 0.0f);
                    float2 _6366 = input_texcoord - _6365;
                    float2 _6439;
                    if (draw_sources.y != 0.0f)
                    {
                        _6439 = float2(_6366.x, 1.0f - _6366.y);
                    }
                    else
                    {
                        _6439 = _6366;
                    }
                    float _6438 = dot(maskImage.Load(int3(int3(clamp(int2(floor(_6439 * float2(_6037))), int2(0, 0), _6037 - int2(1, 1)), 0).xy, 0)).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
                    float2 _6368 = input_texcoord + _6365;
                    float2 _6472;
                    if (draw_sources.y != 0.0f)
                    {
                        _6472 = float2(_6368.x, 1.0f - _6368.y);
                    }
                    else
                    {
                        _6472 = _6368;
                    }
                    float _6471 = dot(maskImage.Load(int3(int3(clamp(int2(floor(_6472 * float2(_6037))), int2(0, 0), _6037 - int2(1, 1)), 0).xy, 0)).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
                    float2 _6371 = float2(0.0f, _6363.y);
                    float2 _6372 = input_texcoord - _6371;
                    float2 _6505;
                    if (draw_sources.y != 0.0f)
                    {
                        _6505 = float2(_6372.x, 1.0f - _6372.y);
                    }
                    else
                    {
                        _6505 = _6372;
                    }
                    float _6504 = dot(maskImage.Load(int3(int3(clamp(int2(floor(_6505 * float2(_6037))), int2(0, 0), _6037 - int2(1, 1)), 0).xy, 0)).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
                    float2 _6374 = input_texcoord + _6371;
                    float2 _6538;
                    if (draw_sources.y != 0.0f)
                    {
                        _6538 = float2(_6374.x, 1.0f - _6374.y);
                    }
                    else
                    {
                        _6538 = _6374;
                    }
                    float _6537 = dot(maskImage.Load(int3(int3(clamp(int2(floor(_6538 * float2(_6037))), int2(0, 0), _6037 - int2(1, 1)), 0).xy, 0)).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
                    float4 _6564 = mul(_6322, float4(float2((_6366.x * 2.0f) - 1.0f, 1.0f - (_6366.y * 2.0f)), _6438, 1.0f));
                    float _6566 = _6564.w;
                    float _6553;
                    if (_6566 < 0.0f)
                    {
                        _6553 = -1.0f;
                    }
                    else
                    {
                        _6553 = 1.0f;
                    }
                    float4 _6588 = mul(_6322, float4(float2((_6368.x * 2.0f) - 1.0f, 1.0f - (_6368.y * 2.0f)), _6471, 1.0f));
                    float _6590 = _6588.w;
                    float _6577;
                    if (_6590 < 0.0f)
                    {
                        _6577 = -1.0f;
                    }
                    else
                    {
                        _6577 = 1.0f;
                    }
                    float4 _6612 = mul(_6322, float4(float2((_6372.x * 2.0f) - 1.0f, 1.0f - (_6372.y * 2.0f)), _6504, 1.0f));
                    float _6614 = _6612.w;
                    float _6601;
                    if (_6614 < 0.0f)
                    {
                        _6601 = -1.0f;
                    }
                    else
                    {
                        _6601 = 1.0f;
                    }
                    float4 _6636 = mul(_6322, float4(float2((_6374.x * 2.0f) - 1.0f, 1.0f - (_6374.y * 2.0f)), _6537, 1.0f));
                    float _6638 = _6636.w;
                    float _6625;
                    if (_6638 < 0.0f)
                    {
                        _6625 = -1.0f;
                    }
                    else
                    {
                        _6625 = 1.0f;
                    }
                    float3 _6355;
                    if (abs(_6471 - _6250) < abs(_6438 - _6250))
                    {
                        _6355 = ((_6588.xyz / max(abs(_6590), 9.9999999747524270787835121154785e-07f).xxx) * _6577) - _6352;
                    }
                    else
                    {
                        _6355 = _6352 - ((_6564.xyz / max(abs(_6566), 9.9999999747524270787835121154785e-07f).xxx) * _6553);
                    }
                    float3 _6356;
                    if (abs(_6537 - _6250) < abs(_6504 - _6250))
                    {
                        _6356 = ((_6636.xyz / max(abs(_6638), 9.9999999747524270787835121154785e-07f).xxx) * _6625) - _6352;
                    }
                    else
                    {
                        _6356 = _6352 - ((_6612.xyz / max(abs(_6614), 9.9999999747524270787835121154785e-07f).xxx) * _6601);
                    }
                    float3 _6402 = cross(_6356, _6355);
                    float _6403 = dot(_6402, _6402);
                    if (_6403 <= 9.9999999600419720025001879548654e-13f)
                    {
                        _6354 = normalize(draw_g.data[9].xyz - _6352);
                        break;
                    }
                    float3 _6410 = _6402 * rsqrt(_6403);
                    float3 _6357;
                    if (dot(_6410, draw_g.data[9].xyz - _6352) < 0.0f)
                    {
                        _6357 = -_6410;
                    }
                    else
                    {
                        _6357 = _6410;
                    }
                    _6354 = _6357;
                    break;
                } while(false);
                float3 _6057 = normalize(_6352 - draw_g.data[9].xyz);
                float3 _6058 = reflect(_6057, _6354);
                int _6063 = clamp(int(draw_g.data[29].y + 0.5f), 1, 64);
                float _6068 = min(draw_g.data[29].z, draw_g.data[29].w / float(_6063));
                float3 _6075 = _6352 + (_6354 * max(_6068 * 0.25f, 0.0199999995529651641845703125f));
                int _6013 = 1;
                float2 _6014;
                float _6015;
                bool _6016;
                bool _6017;
                bool _6018;
                bool _6019;
                bool _6020;
                float2 _6673;
                for (;;)
                {
                    bool _6078_ladder_break = false;
                    do
                    {
                        if (!(_6013 <= 64))
                        {
                            _6012 = false;
                            _6014 = 0.0f.xx;
                            _6015 = 0.0f;
                            _6078_ladder_break = true;
                            break;
                        }
                        if (_6013 > _6063)
                        {
                            _6012 = false;
                            _6014 = 0.0f.xx;
                            _6015 = 0.0f;
                            _6078_ladder_break = true;
                            break;
                        }
                        float _6090 = float(_6013) * _6068;
                        if (_6090 > draw_g.data[29].w)
                        {
                            _6012 = false;
                            _6014 = 0.0f.xx;
                            _6015 = 0.0f;
                            _6078_ladder_break = true;
                            break;
                        }
                        float4 _6097 = mul(_6294, float4(_6075 + (_6058 * _6090), 1.0f));
                        float _6098 = _6097.w;
                        if (_6098 <= 9.9999997473787516355514526367188e-06f)
                        {
                            _6012 = false;
                            _6014 = 0.0f.xx;
                            _6015 = 0.0f;
                            _6078_ladder_break = true;
                            break;
                        }
                        float3 _6104 = _6097.xyz / _6098.xxx;
                        float _6107 = (_6104.x * 0.5f) + 0.5f;
                        float _6109 = _6104.y * 0.5f;
                        float _6110 = 0.5f - _6109;
                        float2 _6111 = float2(_6107, _6110);
                        if (_6107 < 0.0f)
                        {
                            _6012 = true;
                        }
                        else
                        {
                            _6012 = _6107 > 1.0f;
                        }
                        if (_6012)
                        {
                            _6016 = true;
                        }
                        else
                        {
                            _6016 = _6110 < 0.0f;
                        }
                        if (_6016)
                        {
                            _6017 = true;
                        }
                        else
                        {
                            _6017 = _6110 > 1.0f;
                        }
                        if (_6017)
                        {
                            _6018 = true;
                        }
                        else
                        {
                            _6018 = _6104.z < 0.0f;
                        }
                        if (_6018)
                        {
                            _6019 = true;
                        }
                        else
                        {
                            _6019 = _6104.z > 1.0f;
                        }
                        if (_6019)
                        {
                            _6012 = false;
                            _6014 = 0.0f.xx;
                            _6015 = 0.0f;
                            _6078_ladder_break = true;
                            break;
                        }
                        if (draw_sources.y != 0.0f)
                        {
                            _6673 = float2(_6107, _6109 + 0.5f);
                        }
                        else
                        {
                            _6673 = _6111;
                        }
                        float _6672 = dot(maskImage.Load(int3(int3(clamp(int2(floor(_6673 * float2(_6037))), int2(0, 0), _6037 - int2(1, 1)), 0).xy, 0)).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
                        if (_6672 >= 0.99989998340606689453125f)
                        {
                            break;
                        }
                        float _6147 = _6104.z - _6672;
                        if (_6147 >= 0.0f)
                        {
                            _6020 = _6147 <= draw_g.data[30].x;
                        }
                        else
                        {
                            _6020 = false;
                        }
                        if (_6020)
                        {
                            _6012 = true;
                            _6014 = _6111;
                            _6015 = _6090;
                            _6078_ladder_break = true;
                            break;
                        }
                        break;
                    } while(false);
                    if (_6078_ladder_break)
                    {
                        break;
                    }
                    _6013++;
                    continue;
                }
                if (!_6012)
                {
                    _6011 = _3899;
                    break;
                }
                float2 _6688;
                if (draw_sources.x != 0.0f)
                {
                    _6688 = float2(_6014.x, 1.0f - _6014.y);
                }
                else
                {
                    _6688 = _6014;
                }
                float4 _6712 = image.Sample(_image_sampler, _6688);
                if (!(draw_flags.y != 0.0f))
                {
                    float4 _6717 = _6712;
                    float3 _6721 = _6717.xyz * _6717.w;
                    float4 _10033 = _6717;
                    _10033.x = _6721.x;
                    _10033.y = _6721.y;
                    _10033.z = _6721.z;
                    _6712 = _10033;
                }
                float3 _6021;
                if (_6712.w > 0.0f)
                {
                    _6021 = _6712.xyz / _6712.w.xxx;
                }
                else
                {
                    _6021 = 0.0f.xxx;
                }
                _6011 = float4(lerp(_3899.xyz / _3899.w.xxx, _6021, clamp(((clamp(min(min(_6014.x, 1.0f - _6014.x), min(_6014.y, 1.0f - _6014.y)) / max(draw_g.data[30].w, 9.9999997473787516355514526367188e-05f), 0.0f, 1.0f) * clamp(1.0f - (_6015 / draw_g.data[29].w), 0.0f, 1.0f)) * (0.039999999105930328369140625f + (0.959999978542327880859375f * pow(1.0f - clamp(dot(_6354, -_6057), 0.0f, 1.0f), 4.0f)))) * draw_g.data[30].z, 0.0f, 1.0f).xxx) * _3899.w, _3899.w);
                break;
            } while(false);
            _3918 = _6011;
            break;
        }
        if (draw_g.data[29].x == 13.0f)
        {
            float _6756 = clamp(draw_g.data[29].w, 0.0f, 1.0f);
            uint _6981_dummy_parameter;
            float2 _6760 = 1.0f.xx / float2(uint2(spvTextureSize(image, uint(0), _6981_dummy_parameter)));
            float3 _6730;
            if (_3899.w > 0.0f)
            {
                _6730 = _3899.xyz / _3899.w.xxx;
            }
            else
            {
                _6730 = 0.0f.xxx;
            }
            float3 _6731 = 0.0f.xxx;
            float3 _6732 = 0.0f.xxx;
            float3 _6733 = 0.0f.xxx;
            float3 _6734 = 0.0f.xxx;
            int _6737 = -1;
            float3 _6735 = 0.0f.xxx;
            float3 _6736 = 0.0f.xxx;
            float3 _6738;
            bool _6739;
            float3 _6744;
            bool _6745;
            bool _6746;
            bool _6747;
            float2 _6987;
            for (;;)
            {
                if (!(_6737 <= 1))
                {
                    break;
                }
                _6738 = _6731;
                float3 _6740 = _6732;
                float3 _6741 = _6733;
                float3 _6742 = _6734;
                int _6743 = -1;
                for (;;)
                {
                    if (!(_6743 <= 1))
                    {
                        break;
                    }
                    float2 _6796 = clamp(input_texcoord + (float2(float(_6743), float(_6737)) * _6760), 0.0f.xx, 1.0f.xx);
                    if (draw_sources.x != 0.0f)
                    {
                        _6987 = float2(_6796.x, 1.0f - _6796.y);
                    }
                    else
                    {
                        _6987 = _6796;
                    }
                    float4 _7011 = image.Sample(_image_sampler, _6987);
                    if (!(draw_flags.y != 0.0f))
                    {
                        float4 _7016 = _7011;
                        float3 _7020 = _7016.xyz * _7016.w;
                        float4 _10039 = _7016;
                        _10039.x = _7020.x;
                        _10039.y = _7020.y;
                        _10039.z = _7020.z;
                        _7011 = _10039;
                    }
                    if (_7011.w > 0.0f)
                    {
                        _6744 = _7011.xyz / _7011.w.xxx;
                    }
                    else
                    {
                        _6744 = 0.0f.xxx;
                    }
                    bool _6809 = _6743 == 0;
                    if (_6809)
                    {
                        _6739 = _6737 == (-1);
                    }
                    else
                    {
                        _6739 = false;
                    }
                    if (_6739)
                    {
                        _6738 = _6744;
                    }
                    if (_6809)
                    {
                        _6745 = _6737 == 1;
                    }
                    else
                    {
                        _6745 = false;
                    }
                    if (_6745)
                    {
                        _6740 = _6744;
                    }
                    if (_6743 == 1)
                    {
                        _6746 = _6737 == 0;
                    }
                    else
                    {
                        _6746 = false;
                    }
                    if (_6746)
                    {
                        _6741 = _6744;
                    }
                    if (_6743 == (-1))
                    {
                        _6747 = _6737 == 0;
                    }
                    else
                    {
                        _6747 = false;
                    }
                    if (_6747)
                    {
                        _6742 = _6744;
                    }
                    float _7034 = 0.5f * _6744.y;
                    float _7037 = 0.25f * _6744.z;
                    float3 _7045 = float3(((0.25f * _6744.x) + _7034) + _7037, 0.5f * (_6744.x - _6744.z), (((-0.25f) * _6744.x) + _7034) - _7037);
                    _6743++;
                    _6735 += _7045;
                    _6736 += (_7045 * _7045);
                    continue;
                }
                _6731 = _6738;
                _6732 = _6740;
                _6733 = _6741;
                _6734 = _6742;
                _6737++;
                continue;
            }
            float3 _6875 = _6735 * 0.111111111938953399658203125f.xxx;
            float3 _6883 = sqrt(max((_6736 * 0.111111111938953399658203125f.xxx) - (0.012345679104328155517578125f.xxx * (_6735 * _6735)), 0.0f.xxx)) * max(draw_g.data[29].z, 0.25f);
            float2 _6888 = input_texcoord - draw_g.data[30].xy;
            float _6889 = _6888.x;
            if (_6889 >= 0.0f)
            {
                _6739 = _6889 <= 1.0f;
            }
            else
            {
                _6739 = false;
            }
            if (_6739)
            {
                _6739 = _6888.y >= 0.0f;
            }
            else
            {
                _6739 = false;
            }
            if (_6739)
            {
                _6739 = _6888.y <= 1.0f;
            }
            else
            {
                _6739 = false;
            }
            if (_6739)
            {
                float2 _7058;
                if (draw_sources.y != 0.0f)
                {
                    _7058 = float2(_6888.x, 1.0f - _6888.y);
                }
                else
                {
                    _7058 = _6888;
                }
                float4 _7079 = maskImage.Sample(_maskImage_sampler, _7058);
                if (!(draw_flags.w != 0.0f))
                {
                    float4 _7084 = _7079;
                    float3 _7088 = _7084.xyz * _7084.w;
                    float4 _10045 = _7084;
                    _10045.x = _7088.x;
                    _10045.y = _7088.y;
                    _10045.z = _7088.z;
                    _7079 = _10045;
                }
                if (_7079.w > 0.0f)
                {
                    float3 _6921 = _7079.xyz / _7079.w.xxx;
                    float _7099 = _6921.x;
                    float _7102 = 0.5f * _6921.y;
                    float _7104 = _6921.z;
                    float _7105 = 0.25f * _7104;
                    float3 _6923 = clamp(float3(((0.25f * _7099) + _7102) + _7105, 0.5f * (_7099 - _7104), (((-0.25f) * _7099) + _7102) - _7105), _6875 - _6883, _6875 + _6883);
                    float _7116 = _6923.x;
                    float _7117 = _6923.z;
                    float _7118 = _7116 - _7117;
                    float _7119 = _6923.y;
                    _6738 = lerp(max(float3(_7118 + _7119, _7116 + _7117, _7118 - _7119), 0.0f.xxx), _6730, clamp(draw_g.data[29].y, 0.00999999977648258209228515625f, 1.0f).xxx);
                }
                else
                {
                    _6738 = _6730;
                }
            }
            else
            {
                _6738 = _6730;
            }
            if (_6756 > 0.0f)
            {
                _6738 = clamp(_6738 + ((_6738 - ((((_6731 + _6732) + _6733) + _6734) * 0.25f)) * (_6756 * 1.25f)), min(_6730, min(min(_6731, _6732), min(_6733, _6734))), max(_6730, max(max(_6731, _6732), max(_6733, _6734))));
            }
            _3918 = float4(_6738 * _3899.w, _3899.w);
            break;
        }
        if (draw_g.data[29].x == 14.0f)
        {
            float4 _7126;
            do
            {
                float _7134 = clamp(draw_g.data[29].y, 0.0f, 1.0f);
                if (draw_g.data[29].z < 0.5f)
                {
                    _7126 = _3899;
                    break;
                }
                uint _7294_dummy_parameter;
                float2 _7140 = float2(uint2(spvTextureSize(image, uint(0), _7294_dummy_parameter)));
                float2 _7142 = 1.0f.xx / _7140;
                float2 _7145 = (input_texcoord * _7140) - 0.5f.xx;
                float2 _7146 = floor(_7145);
                float2 _7147 = _7145 - _7146;
                float2 _7150 = clamp((_7146 + 0.5f.xx) * _7142, 0.0f.xx, 1.0f.xx);
                float2 _7300;
                if (draw_sources.x != 0.0f)
                {
                    _7300 = float2(_7150.x, 1.0f - _7150.y);
                }
                else
                {
                    _7300 = _7150;
                }
                bool _7323 = draw_flags.y != 0.0f;
                float4 _7324 = image.Sample(_image_sampler, _7300);
                if (!_7323)
                {
                    float4 _7329 = _7324;
                    float3 _7333 = _7329.xyz * _7329.w;
                    float4 _10051 = _7329;
                    _10051.x = _7333.x;
                    _10051.y = _7333.y;
                    _10051.z = _7333.z;
                    _7324 = _10051;
                }
                float2 _7156 = clamp((_7146 + float2(1.5f, 0.5f)) * _7142, 0.0f.xx, 1.0f.xx);
                float2 _7342;
                if (draw_sources.x != 0.0f)
                {
                    _7342 = float2(_7156.x, 1.0f - _7156.y);
                }
                else
                {
                    _7342 = _7156;
                }
                float4 _7360 = image.Sample(_image_sampler, _7342);
                if (!_7323)
                {
                    float4 _7365 = _7360;
                    float3 _7369 = _7365.xyz * _7365.w;
                    float4 _10057 = _7365;
                    _10057.x = _7369.x;
                    _10057.y = _7369.y;
                    _10057.z = _7369.z;
                    _7360 = _10057;
                }
                float2 _7161 = clamp((_7146 + float2(0.5f, 1.5f)) * _7142, 0.0f.xx, 1.0f.xx);
                float2 _7378;
                if (draw_sources.x != 0.0f)
                {
                    _7378 = float2(_7161.x, 1.0f - _7161.y);
                }
                else
                {
                    _7378 = _7161;
                }
                float4 _7396 = image.Sample(_image_sampler, _7378);
                if (!_7323)
                {
                    float4 _7401 = _7396;
                    float3 _7405 = _7401.xyz * _7401.w;
                    float4 _10063 = _7401;
                    _10063.x = _7405.x;
                    _10063.y = _7405.y;
                    _10063.z = _7405.z;
                    _7396 = _10063;
                }
                float2 _7166 = clamp((_7146 + 1.5f.xx) * _7142, 0.0f.xx, 1.0f.xx);
                float2 _7414;
                if (draw_sources.x != 0.0f)
                {
                    _7414 = float2(_7166.x, 1.0f - _7166.y);
                }
                else
                {
                    _7414 = _7166;
                }
                float4 _7432 = image.Sample(_image_sampler, _7414);
                if (!_7323)
                {
                    float4 _7437 = _7432;
                    float3 _7441 = _7437.xyz * _7437.w;
                    float4 _10069 = _7437;
                    _10069.x = _7441.x;
                    _10069.y = _7441.y;
                    _10069.z = _7441.z;
                    _7432 = _10069;
                }
                float2 _7171 = clamp((_7146 + float2(0.5f, -0.5f)) * _7142, 0.0f.xx, 1.0f.xx);
                float2 _7450;
                if (draw_sources.x != 0.0f)
                {
                    _7450 = float2(_7171.x, 1.0f - _7171.y);
                }
                else
                {
                    _7450 = _7171;
                }
                float4 _7468 = image.Sample(_image_sampler, _7450);
                if (!_7323)
                {
                    float4 _7473 = _7468;
                    float3 _7477 = _7473.xyz * _7473.w;
                    float4 _10075 = _7473;
                    _10075.x = _7477.x;
                    _10075.y = _7477.y;
                    _10075.z = _7477.z;
                    _7468 = _10075;
                }
                float2 _7176 = clamp((_7146 + float2(0.5f, 2.5f)) * _7142, 0.0f.xx, 1.0f.xx);
                float2 _7486;
                if (draw_sources.x != 0.0f)
                {
                    _7486 = float2(_7176.x, 1.0f - _7176.y);
                }
                else
                {
                    _7486 = _7176;
                }
                float4 _7504 = image.Sample(_image_sampler, _7486);
                if (!_7323)
                {
                    float4 _7509 = _7504;
                    float3 _7513 = _7509.xyz * _7509.w;
                    float4 _10081 = _7509;
                    _10081.x = _7513.x;
                    _10081.y = _7513.y;
                    _10081.z = _7513.z;
                    _7504 = _10081;
                }
                float2 _7181 = clamp((_7146 + float2(-0.5f, 0.5f)) * _7142, 0.0f.xx, 1.0f.xx);
                float2 _7522;
                if (draw_sources.x != 0.0f)
                {
                    _7522 = float2(_7181.x, 1.0f - _7181.y);
                }
                else
                {
                    _7522 = _7181;
                }
                float4 _7540 = image.Sample(_image_sampler, _7522);
                if (!_7323)
                {
                    float4 _7545 = _7540;
                    float3 _7549 = _7545.xyz * _7545.w;
                    float4 _10087 = _7545;
                    _10087.x = _7549.x;
                    _10087.y = _7549.y;
                    _10087.z = _7549.z;
                    _7540 = _10087;
                }
                float2 _7186 = clamp((_7146 + float2(2.5f, 0.5f)) * _7142, 0.0f.xx, 1.0f.xx);
                float2 _7558;
                if (draw_sources.x != 0.0f)
                {
                    _7558 = float2(_7186.x, 1.0f - _7186.y);
                }
                else
                {
                    _7558 = _7186;
                }
                float4 _7576 = image.Sample(_image_sampler, _7558);
                if (!_7323)
                {
                    float4 _7581 = _7576;
                    float3 _7585 = _7581.xyz * _7581.w;
                    float4 _10093 = _7581;
                    _10093.x = _7585.x;
                    _10093.y = _7585.y;
                    _10093.z = _7585.z;
                    _7576 = _10093;
                }
                float _7199 = abs(dot(_7360.xyz - _7540.xyz, float3(0.2989999949932098388671875f, 0.58700001239776611328125f, 0.114000000059604644775390625f))) + abs(dot(_7576.xyz - _7324.xyz, float3(0.2989999949932098388671875f, 0.58700001239776611328125f, 0.114000000059604644775390625f)));
                float _7209 = abs(dot(_7396.xyz - _7468.xyz, float3(0.2989999949932098388671875f, 0.58700001239776611328125f, 0.114000000059604644775390625f))) + abs(dot(_7504.xyz - _7324.xyz, float3(0.2989999949932098388671875f, 0.58700001239776611328125f, 0.114000000059604644775390625f)));
                float2 _7127;
                if (_7199 > _7209)
                {
                    _7127 = float2(0.0f, 1.0f);
                }
                else
                {
                    _7127 = float2(1.0f, 0.0f);
                }
                float2 _7224 = (_7147 * _7147) * (3.0f.xx - (_7147 * 2.0f));
                float4 _7226 = _7224.x.xxxx;
                float4 _7234 = min(min(_7324, _7360), min(_7396, _7432));
                float4 _7237 = max(max(_7324, _7360), max(_7396, _7432));
                float2 _7240 = (_7127 * _7142) * 0.5f;
                float2 _7242 = clamp(input_texcoord - _7240, 0.0f.xx, 1.0f.xx);
                float2 _7594;
                if (draw_sources.x != 0.0f)
                {
                    _7594 = float2(_7242.x, 1.0f - _7242.y);
                }
                else
                {
                    _7594 = _7242;
                }
                float4 _7612 = image.Sample(_image_sampler, _7594);
                if (!_7323)
                {
                    float4 _7617 = _7612;
                    float3 _7621 = _7617.xyz * _7617.w;
                    float4 _10099 = _7617;
                    _10099.x = _7621.x;
                    _10099.y = _7621.y;
                    _10099.z = _7621.z;
                    _7612 = _10099;
                }
                float2 _7246 = clamp(input_texcoord + _7240, 0.0f.xx, 1.0f.xx);
                float2 _7630;
                if (draw_sources.x != 0.0f)
                {
                    _7630 = float2(_7246.x, 1.0f - _7246.y);
                }
                else
                {
                    _7630 = _7246;
                }
                float4 _7648 = image.Sample(_image_sampler, _7630);
                if (!_7323)
                {
                    float4 _7653 = _7648;
                    float3 _7657 = _7653.xyz * _7653.w;
                    float4 _10105 = _7653;
                    _10105.x = _7657.x;
                    _10105.y = _7657.y;
                    _10105.z = _7657.z;
                    _7648 = _10105;
                }
                float4 _7128 = clamp(lerp(lerp(lerp(_7324, _7360, _7226), lerp(_7396, _7432, _7226), _7224.y.xxxx), (_7612 + _7648) * 0.5f, (clamp(abs(_7199 - _7209) / max(_7199 + _7209, 9.9999997473787516355514526367188e-05f), 0.0f, 1.0f) * 0.25f).xxxx), _7234, _7237);
                if (_7134 > 0.0f)
                {
                    float4 _7261 = _7128;
                    float3 _7271 = clamp(_7261.xyz + ((_7261.xyz - ((((_7468.xyz + _7504.xyz) + _7540.xyz) + _7576.xyz) * 0.25f)) * (_7134 * 0.85000002384185791015625f)), _7234.xyz, _7237.xyz);
                    float4 _10111 = _7261;
                    _10111.x = _7271.x;
                    _10111.y = _7271.y;
                    _10111.z = _7271.z;
                    _7128 = _10111;
                }
                _7126 = _7128;
                break;
            } while(false);
            _3918 = _7126;
            break;
        }
        if (draw_g.data[29].x == 15.0f)
        {
            float4 _7667;
            do
            {
                if (_3899.w <= 0.0f)
                {
                    _7667 = _3899;
                    break;
                }
                int _7685 = clamp(int(draw_g.data[29].y + 0.5f), 0, 8);
                float2 _7693 = float2(input_texcoord.x * draw_g.data[29].z, input_texcoord.y * draw_g.data[30].w);
                float3 _7668;
                if (draw_g.data[29].w > 0.5f)
                {
                    float2 _7841;
                    if (draw_sources.y != 0.0f)
                    {
                        _7841 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
                    }
                    else
                    {
                        _7841 = input_texcoord;
                    }
                    float3 _7702 = (maskImage.Sample(_maskImage_sampler, _7841).xyz * 2.0f) - 1.0f.xxx;
                    _7668 = normalize(float3(_7702.xy, max(_7702.z, 0.0500000007450580596923828125f)));
                }
                else
                {
                    _7668 = float3(0.0f, 0.0f, 1.0f);
                }
                int _7670 = 0;
                float3 _7669 = draw_g.data[30].xyz;
                float3 _7671;
                bool _7672;
                float _7673;
                for (;;)
                {
                    bool _7713_ladder_break = false;
                    do
                    {
                        if (!(_7670 < 8))
                        {
                            _7713_ladder_break = true;
                            break;
                        }
                        if (_7670 >= _7685)
                        {
                            _7713_ladder_break = true;
                            break;
                        }
                        int _7724 = _7670 * 3;
                        int _7725 = 1 + _7724;
                        int _7727 = _7724 + 2;
                        int _7729 = _7724 + 3;
                        if (draw_g.data[_7729].w < (-1.5f))
                        {
                            _7671 = _7669 + (draw_g.data[_7727].xyz * (draw_g.data[_7727].w * max(dot(_7668, normalize(float3(-draw_g.data[_7729].x, -draw_g.data[_7729].y, max(draw_g.data[_7725].w, 0.00999999977648258209228515625f)))), 0.0f)));
                        }
                        else
                        {
                            float2 _7735 = draw_g.data[_7725].xy - _7693;
                            float _7736 = length(_7735);
                            if (_7736 >= draw_g.data[_7725].z)
                            {
                                break;
                            }
                            float _7743 = 1.0f - (_7736 / max(draw_g.data[_7725].z, 9.9999997473787516355514526367188e-05f));
                            float _7744 = _7743 * _7743;
                            if (draw_g.data[_7729].w <= 1.5f)
                            {
                                _7672 = _7736 > 9.9999997473787516355514526367188e-05f;
                            }
                            else
                            {
                                _7672 = false;
                            }
                            if (_7672)
                            {
                                float _7764 = clamp((dot((_7693 - draw_g.data[_7725].xy) / _7736.xx, normalize(draw_g.data[_7729].xy)) - draw_g.data[_7729].w) / max(draw_g.data[_7729].z - draw_g.data[_7729].w, 9.9999997473787516355514526367188e-05f), 0.0f, 1.0f);
                                _7673 = _7744 * ((_7764 * _7764) * (3.0f - (2.0f * _7764)));
                            }
                            else
                            {
                                _7673 = _7744;
                            }
                            _7671 = _7669 + (draw_g.data[_7727].xyz * ((draw_g.data[_7727].w * _7673) * max(dot(_7668, normalize(float3(_7735, max(draw_g.data[_7725].w, 0.00999999977648258209228515625f)))), 0.0f)));
                        }
                        _7669 = _7671;
                        break;
                    } while(false);
                    if (_7713_ladder_break)
                    {
                        break;
                    }
                    _7670++;
                    continue;
                }
                _7667 = float4(((_3899.xyz / _3899.w.xxx) * _7669) * _3899.w, _3899.w);
                break;
            } while(false);
            _3918 = _7667;
            break;
        }
        _3918 = _3899;
        break;
    } while(false);
    c = _3918;
    if (draw_g.data[28].z != 0.0f)
    {
        float4 _7881;
        do
        {
            float3 _7887 = float3(input_paintcoord, 1.0f);
            float2 _7898 = (float2(dot(draw_g.data[25].xyz, _7887), dot(draw_g.data[26].xyz, _7887)) / draw_g.data[24].xy) * draw_g.data[27].xy;
            if (draw_g.data[28].w == 0.0f)
            {
                float4 _7957;
                do
                {
                    float2 _7958 = floor(_7898);
                    bool _7959;
                    if (draw_g.data[24].z == 3.0f)
                    {
                        if (_7958.x < 0.0f)
                        {
                            _7959 = true;
                        }
                        else
                        {
                            _7959 = _7958.x >= draw_g.data[27].x;
                        }
                    }
                    else
                    {
                        _7959 = false;
                    }
                    if (_7959)
                    {
                        _7959 = true;
                    }
                    else
                    {
                        if (draw_g.data[24].w == 3.0f)
                        {
                            if (_7958.y < 0.0f)
                            {
                                _7959 = true;
                            }
                            else
                            {
                                _7959 = _7958.y >= draw_g.data[27].y;
                            }
                        }
                        else
                        {
                            _7959 = false;
                        }
                    }
                    if (_7959)
                    {
                        _7957 = 0.0f.xxxx;
                        break;
                    }
                    float _8093;
                    do
                    {
                        if (draw_g.data[24].z == 1.0f)
                        {
                            _8093 = _7958.x - (draw_g.data[27].x * floor(_7958.x / draw_g.data[27].x));
                            break;
                        }
                        if (draw_g.data[24].z == 2.0f)
                        {
                            float _8107 = 2.0f * draw_g.data[27].x;
                            float _8111 = _7958.x - (_8107 * floor(_7958.x / _8107));
                            float _8094;
                            if (_8111 < draw_g.data[27].x)
                            {
                                _8094 = _8111;
                            }
                            else
                            {
                                _8094 = (_8107 - 1.0f) - _8111;
                            }
                            _8093 = _8094;
                            break;
                        }
                        _8093 = clamp(_7958.x, 0.0f, draw_g.data[27].x - 1.0f);
                        break;
                    } while(false);
                    float _8125;
                    do
                    {
                        if (draw_g.data[24].w == 1.0f)
                        {
                            _8125 = _7958.y - (draw_g.data[27].y * floor(_7958.y / draw_g.data[27].y));
                            break;
                        }
                        if (draw_g.data[24].w == 2.0f)
                        {
                            float _8139 = 2.0f * draw_g.data[27].y;
                            float _8143 = _7958.y - (_8139 * floor(_7958.y / _8139));
                            float _8126;
                            if (_8143 < draw_g.data[27].y)
                            {
                                _8126 = _8143;
                            }
                            else
                            {
                                _8126 = (_8139 - 1.0f) - _8143;
                            }
                            _8125 = _8126;
                            break;
                        }
                        _8125 = clamp(_7958.y, 0.0f, draw_g.data[27].y - 1.0f);
                        break;
                    } while(false);
                    _7958 = float2(_8093, _8125) - draw_g.data[27].zw;
                    float2 _8021 = draw_region.zw * draw_g.data[28].xy;
                    bool _8167 = draw_flags.x != 0.0f;
                    float2 _7960;
                    if (_8167)
                    {
                        _7960 = _8021.yx;
                    }
                    else
                    {
                        _7960 = _8021;
                    }
                    if (any(bool2(_7958.x < 0.0f.xx.x, _7958.y < 0.0f.xx.y)))
                    {
                        _7959 = true;
                    }
                    else
                    {
                        _7959 = any(bool2(_7958.x >= _7960.x, _7958.y >= _7960.y));
                    }
                    if (_7959)
                    {
                        _7957 = 0.0f.xxxx;
                        break;
                    }
                    if (_8167)
                    {
                        _7958 = float2((_8021.x - 1.0f) - _7958.y, _7958.x);
                    }
                    _7958 += (draw_region.xy * draw_g.data[28].xy);
                    if (draw_sources.x != 0.0f)
                    {
                        float2 _8063 = _7958;
                        _8063.y = (draw_g.data[28].y - 1.0f) - _8063.y;
                        _7958 = _8063;
                    }
                    float4 _8174 = image.Load(int3(int3(int2(round(_7958)), 0).xy, 0));
                    if (!(draw_flags.y != 0.0f))
                    {
                        float4 _8179 = _8174;
                        float3 _8183 = _8179.xyz * _8179.w;
                        float4 _10119 = _8179;
                        _10119.x = _8183.x;
                        _10119.y = _8183.y;
                        _10119.z = _8183.z;
                        _8174 = _10119;
                    }
                    _7957 = _8174;
                    break;
                } while(false);
                _7881 = _7957;
                break;
            }
            float2 _7907 = _7898 - 0.5f.xx;
            float2 _7908 = floor(_7907);
            float2 _7909 = _7907 - _7908;
            float4 _8193;
            do
            {
                float2 _8194 = _7908;
                bool _8195;
                if (draw_g.data[24].z == 3.0f)
                {
                    if (_8194.x < 0.0f)
                    {
                        _8195 = true;
                    }
                    else
                    {
                        _8195 = _8194.x >= draw_g.data[27].x;
                    }
                }
                else
                {
                    _8195 = false;
                }
                if (_8195)
                {
                    _8195 = true;
                }
                else
                {
                    if (draw_g.data[24].w == 3.0f)
                    {
                        if (_8194.y < 0.0f)
                        {
                            _8195 = true;
                        }
                        else
                        {
                            _8195 = _8194.y >= draw_g.data[27].y;
                        }
                    }
                    else
                    {
                        _8195 = false;
                    }
                }
                if (_8195)
                {
                    _8193 = 0.0f.xxxx;
                    break;
                }
                float _8329;
                do
                {
                    if (draw_g.data[24].z == 1.0f)
                    {
                        _8329 = _8194.x - (draw_g.data[27].x * floor(_8194.x / draw_g.data[27].x));
                        break;
                    }
                    if (draw_g.data[24].z == 2.0f)
                    {
                        float _8343 = 2.0f * draw_g.data[27].x;
                        float _8347 = _8194.x - (_8343 * floor(_8194.x / _8343));
                        float _8330;
                        if (_8347 < draw_g.data[27].x)
                        {
                            _8330 = _8347;
                        }
                        else
                        {
                            _8330 = (_8343 - 1.0f) - _8347;
                        }
                        _8329 = _8330;
                        break;
                    }
                    _8329 = clamp(_8194.x, 0.0f, draw_g.data[27].x - 1.0f);
                    break;
                } while(false);
                float _8361;
                do
                {
                    if (draw_g.data[24].w == 1.0f)
                    {
                        _8361 = _8194.y - (draw_g.data[27].y * floor(_8194.y / draw_g.data[27].y));
                        break;
                    }
                    if (draw_g.data[24].w == 2.0f)
                    {
                        float _8375 = 2.0f * draw_g.data[27].y;
                        float _8379 = _8194.y - (_8375 * floor(_8194.y / _8375));
                        float _8362;
                        if (_8379 < draw_g.data[27].y)
                        {
                            _8362 = _8379;
                        }
                        else
                        {
                            _8362 = (_8375 - 1.0f) - _8379;
                        }
                        _8361 = _8362;
                        break;
                    }
                    _8361 = clamp(_8194.y, 0.0f, draw_g.data[27].y - 1.0f);
                    break;
                } while(false);
                _8194 = float2(_8329, _8361) - draw_g.data[27].zw;
                float2 _8257 = draw_region.zw * draw_g.data[28].xy;
                bool _8403 = draw_flags.x != 0.0f;
                float2 _8196;
                if (_8403)
                {
                    _8196 = _8257.yx;
                }
                else
                {
                    _8196 = _8257;
                }
                if (any(bool2(_8194.x < 0.0f.xx.x, _8194.y < 0.0f.xx.y)))
                {
                    _8195 = true;
                }
                else
                {
                    _8195 = any(bool2(_8194.x >= _8196.x, _8194.y >= _8196.y));
                }
                if (_8195)
                {
                    _8193 = 0.0f.xxxx;
                    break;
                }
                if (_8403)
                {
                    _8194 = float2((_8257.x - 1.0f) - _8194.y, _8194.x);
                }
                _8194 += (draw_region.xy * draw_g.data[28].xy);
                if (draw_sources.x != 0.0f)
                {
                    float2 _8299 = _8194;
                    _8299.y = (draw_g.data[28].y - 1.0f) - _8299.y;
                    _8194 = _8299;
                }
                float4 _8410 = image.Load(int3(int3(int2(round(_8194)), 0).xy, 0));
                if (!(draw_flags.y != 0.0f))
                {
                    float4 _8415 = _8410;
                    float3 _8419 = _8415.xyz * _8415.w;
                    float4 _10127 = _8415;
                    _10127.x = _8419.x;
                    _10127.y = _8419.y;
                    _10127.z = _8419.z;
                    _8410 = _10127;
                }
                _8193 = _8410;
                break;
            } while(false);
            float4 _8429;
            do
            {
                float2 _8430 = _7908 + float2(1.0f, 0.0f);
                bool _8431;
                if (draw_g.data[24].z == 3.0f)
                {
                    if (_8430.x < 0.0f)
                    {
                        _8431 = true;
                    }
                    else
                    {
                        _8431 = _8430.x >= draw_g.data[27].x;
                    }
                }
                else
                {
                    _8431 = false;
                }
                if (_8431)
                {
                    _8431 = true;
                }
                else
                {
                    if (draw_g.data[24].w == 3.0f)
                    {
                        if (_8430.y < 0.0f)
                        {
                            _8431 = true;
                        }
                        else
                        {
                            _8431 = _8430.y >= draw_g.data[27].y;
                        }
                    }
                    else
                    {
                        _8431 = false;
                    }
                }
                if (_8431)
                {
                    _8429 = 0.0f.xxxx;
                    break;
                }
                float _8565;
                do
                {
                    if (draw_g.data[24].z == 1.0f)
                    {
                        _8565 = _8430.x - (draw_g.data[27].x * floor(_8430.x / draw_g.data[27].x));
                        break;
                    }
                    if (draw_g.data[24].z == 2.0f)
                    {
                        float _8579 = 2.0f * draw_g.data[27].x;
                        float _8583 = _8430.x - (_8579 * floor(_8430.x / _8579));
                        float _8566;
                        if (_8583 < draw_g.data[27].x)
                        {
                            _8566 = _8583;
                        }
                        else
                        {
                            _8566 = (_8579 - 1.0f) - _8583;
                        }
                        _8565 = _8566;
                        break;
                    }
                    _8565 = clamp(_8430.x, 0.0f, draw_g.data[27].x - 1.0f);
                    break;
                } while(false);
                float _8597;
                do
                {
                    if (draw_g.data[24].w == 1.0f)
                    {
                        _8597 = _8430.y - (draw_g.data[27].y * floor(_8430.y / draw_g.data[27].y));
                        break;
                    }
                    if (draw_g.data[24].w == 2.0f)
                    {
                        float _8611 = 2.0f * draw_g.data[27].y;
                        float _8615 = _8430.y - (_8611 * floor(_8430.y / _8611));
                        float _8598;
                        if (_8615 < draw_g.data[27].y)
                        {
                            _8598 = _8615;
                        }
                        else
                        {
                            _8598 = (_8611 - 1.0f) - _8615;
                        }
                        _8597 = _8598;
                        break;
                    }
                    _8597 = clamp(_8430.y, 0.0f, draw_g.data[27].y - 1.0f);
                    break;
                } while(false);
                _8430 = float2(_8565, _8597) - draw_g.data[27].zw;
                float2 _8493 = draw_region.zw * draw_g.data[28].xy;
                bool _8639 = draw_flags.x != 0.0f;
                float2 _8432;
                if (_8639)
                {
                    _8432 = _8493.yx;
                }
                else
                {
                    _8432 = _8493;
                }
                if (any(bool2(_8430.x < 0.0f.xx.x, _8430.y < 0.0f.xx.y)))
                {
                    _8431 = true;
                }
                else
                {
                    _8431 = any(bool2(_8430.x >= _8432.x, _8430.y >= _8432.y));
                }
                if (_8431)
                {
                    _8429 = 0.0f.xxxx;
                    break;
                }
                if (_8639)
                {
                    _8430 = float2((_8493.x - 1.0f) - _8430.y, _8430.x);
                }
                _8430 += (draw_region.xy * draw_g.data[28].xy);
                if (draw_sources.x != 0.0f)
                {
                    float2 _8535 = _8430;
                    _8535.y = (draw_g.data[28].y - 1.0f) - _8535.y;
                    _8430 = _8535;
                }
                float4 _8646 = image.Load(int3(int3(int2(round(_8430)), 0).xy, 0));
                if (!(draw_flags.y != 0.0f))
                {
                    float4 _8651 = _8646;
                    float3 _8655 = _8651.xyz * _8651.w;
                    float4 _10135 = _8651;
                    _10135.x = _8655.x;
                    _10135.y = _8655.y;
                    _10135.z = _8655.z;
                    _8646 = _10135;
                }
                _8429 = _8646;
                break;
            } while(false);
            float4 _7914 = _7909.x.xxxx;
            float4 _8665;
            do
            {
                float2 _8666 = _7908 + float2(0.0f, 1.0f);
                bool _8667;
                if (draw_g.data[24].z == 3.0f)
                {
                    if (_8666.x < 0.0f)
                    {
                        _8667 = true;
                    }
                    else
                    {
                        _8667 = _8666.x >= draw_g.data[27].x;
                    }
                }
                else
                {
                    _8667 = false;
                }
                if (_8667)
                {
                    _8667 = true;
                }
                else
                {
                    if (draw_g.data[24].w == 3.0f)
                    {
                        if (_8666.y < 0.0f)
                        {
                            _8667 = true;
                        }
                        else
                        {
                            _8667 = _8666.y >= draw_g.data[27].y;
                        }
                    }
                    else
                    {
                        _8667 = false;
                    }
                }
                if (_8667)
                {
                    _8665 = 0.0f.xxxx;
                    break;
                }
                float _8801;
                do
                {
                    if (draw_g.data[24].z == 1.0f)
                    {
                        _8801 = _8666.x - (draw_g.data[27].x * floor(_8666.x / draw_g.data[27].x));
                        break;
                    }
                    if (draw_g.data[24].z == 2.0f)
                    {
                        float _8815 = 2.0f * draw_g.data[27].x;
                        float _8819 = _8666.x - (_8815 * floor(_8666.x / _8815));
                        float _8802;
                        if (_8819 < draw_g.data[27].x)
                        {
                            _8802 = _8819;
                        }
                        else
                        {
                            _8802 = (_8815 - 1.0f) - _8819;
                        }
                        _8801 = _8802;
                        break;
                    }
                    _8801 = clamp(_8666.x, 0.0f, draw_g.data[27].x - 1.0f);
                    break;
                } while(false);
                float _8833;
                do
                {
                    if (draw_g.data[24].w == 1.0f)
                    {
                        _8833 = _8666.y - (draw_g.data[27].y * floor(_8666.y / draw_g.data[27].y));
                        break;
                    }
                    if (draw_g.data[24].w == 2.0f)
                    {
                        float _8847 = 2.0f * draw_g.data[27].y;
                        float _8851 = _8666.y - (_8847 * floor(_8666.y / _8847));
                        float _8834;
                        if (_8851 < draw_g.data[27].y)
                        {
                            _8834 = _8851;
                        }
                        else
                        {
                            _8834 = (_8847 - 1.0f) - _8851;
                        }
                        _8833 = _8834;
                        break;
                    }
                    _8833 = clamp(_8666.y, 0.0f, draw_g.data[27].y - 1.0f);
                    break;
                } while(false);
                _8666 = float2(_8801, _8833) - draw_g.data[27].zw;
                float2 _8729 = draw_region.zw * draw_g.data[28].xy;
                bool _8875 = draw_flags.x != 0.0f;
                float2 _8668;
                if (_8875)
                {
                    _8668 = _8729.yx;
                }
                else
                {
                    _8668 = _8729;
                }
                if (any(bool2(_8666.x < 0.0f.xx.x, _8666.y < 0.0f.xx.y)))
                {
                    _8667 = true;
                }
                else
                {
                    _8667 = any(bool2(_8666.x >= _8668.x, _8666.y >= _8668.y));
                }
                if (_8667)
                {
                    _8665 = 0.0f.xxxx;
                    break;
                }
                if (_8875)
                {
                    _8666 = float2((_8729.x - 1.0f) - _8666.y, _8666.x);
                }
                _8666 += (draw_region.xy * draw_g.data[28].xy);
                if (draw_sources.x != 0.0f)
                {
                    float2 _8771 = _8666;
                    _8771.y = (draw_g.data[28].y - 1.0f) - _8771.y;
                    _8666 = _8771;
                }
                float4 _8882 = image.Load(int3(int3(int2(round(_8666)), 0).xy, 0));
                if (!(draw_flags.y != 0.0f))
                {
                    float4 _8887 = _8882;
                    float3 _8891 = _8887.xyz * _8887.w;
                    float4 _10143 = _8887;
                    _10143.x = _8891.x;
                    _10143.y = _8891.y;
                    _10143.z = _8891.z;
                    _8882 = _10143;
                }
                _8665 = _8882;
                break;
            } while(false);
            float4 _8901;
            do
            {
                float2 _8902 = _7908 + 1.0f.xx;
                bool _8903;
                if (draw_g.data[24].z == 3.0f)
                {
                    if (_8902.x < 0.0f)
                    {
                        _8903 = true;
                    }
                    else
                    {
                        _8903 = _8902.x >= draw_g.data[27].x;
                    }
                }
                else
                {
                    _8903 = false;
                }
                if (_8903)
                {
                    _8903 = true;
                }
                else
                {
                    if (draw_g.data[24].w == 3.0f)
                    {
                        if (_8902.y < 0.0f)
                        {
                            _8903 = true;
                        }
                        else
                        {
                            _8903 = _8902.y >= draw_g.data[27].y;
                        }
                    }
                    else
                    {
                        _8903 = false;
                    }
                }
                if (_8903)
                {
                    _8901 = 0.0f.xxxx;
                    break;
                }
                float _9037;
                do
                {
                    if (draw_g.data[24].z == 1.0f)
                    {
                        _9037 = _8902.x - (draw_g.data[27].x * floor(_8902.x / draw_g.data[27].x));
                        break;
                    }
                    if (draw_g.data[24].z == 2.0f)
                    {
                        float _9051 = 2.0f * draw_g.data[27].x;
                        float _9055 = _8902.x - (_9051 * floor(_8902.x / _9051));
                        float _9038;
                        if (_9055 < draw_g.data[27].x)
                        {
                            _9038 = _9055;
                        }
                        else
                        {
                            _9038 = (_9051 - 1.0f) - _9055;
                        }
                        _9037 = _9038;
                        break;
                    }
                    _9037 = clamp(_8902.x, 0.0f, draw_g.data[27].x - 1.0f);
                    break;
                } while(false);
                float _9069;
                do
                {
                    if (draw_g.data[24].w == 1.0f)
                    {
                        _9069 = _8902.y - (draw_g.data[27].y * floor(_8902.y / draw_g.data[27].y));
                        break;
                    }
                    if (draw_g.data[24].w == 2.0f)
                    {
                        float _9083 = 2.0f * draw_g.data[27].y;
                        float _9087 = _8902.y - (_9083 * floor(_8902.y / _9083));
                        float _9070;
                        if (_9087 < draw_g.data[27].y)
                        {
                            _9070 = _9087;
                        }
                        else
                        {
                            _9070 = (_9083 - 1.0f) - _9087;
                        }
                        _9069 = _9070;
                        break;
                    }
                    _9069 = clamp(_8902.y, 0.0f, draw_g.data[27].y - 1.0f);
                    break;
                } while(false);
                _8902 = float2(_9037, _9069) - draw_g.data[27].zw;
                float2 _8965 = draw_region.zw * draw_g.data[28].xy;
                bool _9111 = draw_flags.x != 0.0f;
                float2 _8904;
                if (_9111)
                {
                    _8904 = _8965.yx;
                }
                else
                {
                    _8904 = _8965;
                }
                if (any(bool2(_8902.x < 0.0f.xx.x, _8902.y < 0.0f.xx.y)))
                {
                    _8903 = true;
                }
                else
                {
                    _8903 = any(bool2(_8902.x >= _8904.x, _8902.y >= _8904.y));
                }
                if (_8903)
                {
                    _8901 = 0.0f.xxxx;
                    break;
                }
                if (_9111)
                {
                    _8902 = float2((_8965.x - 1.0f) - _8902.y, _8902.x);
                }
                _8902 += (draw_region.xy * draw_g.data[28].xy);
                if (draw_sources.x != 0.0f)
                {
                    float2 _9007 = _8902;
                    _9007.y = (draw_g.data[28].y - 1.0f) - _9007.y;
                    _8902 = _9007;
                }
                float4 _9118 = image.Load(int3(int3(int2(round(_8902)), 0).xy, 0));
                if (!(draw_flags.y != 0.0f))
                {
                    float4 _9123 = _9118;
                    float3 _9127 = _9123.xyz * _9123.w;
                    float4 _10151 = _9123;
                    _10151.x = _9127.x;
                    _10151.y = _9127.y;
                    _10151.z = _9127.z;
                    _9118 = _10151;
                }
                _8901 = _9118;
                break;
            } while(false);
            _7881 = lerp(lerp(_8193, _8429, _7914), lerp(_8665, _8901, _7914), _7909.y.xxxx);
            break;
        } while(false);
        c = _7881;
    }
    if (draw_g.data[0].x != 0.0f)
    {
        _9142 = false;
        float4 _9143;
        do
        {
            float3 _9155 = float3(input_paintcoord, 1.0f);
            float2 _9160 = float2(dot(draw_g.data[2].xyz, _9155), dot(draw_g.data[3].xyz, _9155));
            float2 _9164 = draw_g.data[1].zw - draw_g.data[1].xy;
            float _9144;
            if (draw_g.data[0].x == 1.0f)
            {
                _9144 = dot(_9160 - draw_g.data[1].xy, _9164) / dot(_9164, _9164);
            }
            else
            {
                _9144 = length(_9160 - draw_g.data[1].xy) / draw_g.data[1].z;
            }
            if (draw_g.data[0].x == 3.0f)
            {
                float2 _9183 = float2(draw_g.data[2].w, draw_g.data[3].w);
                float2 _9184 = draw_g.data[1].xy - _9183;
                float2 _9185 = _9160 - _9183;
                float _9188 = draw_g.data[1].z - draw_g.data[1].w;
                float _9194 = max(max(length(_9184), length(_9185)), max(draw_g.data[1].w, abs(_9188)));
                float2 _9196 = _9184 / _9194.xx;
                float2 _9198 = _9185 / _9194.xx;
                float _9199 = draw_g.data[1].w / _9194;
                float _9200 = _9188 / _9194;
                float _9203 = dot(_9196, _9196) - (_9200 * _9200);
                float _9206 = dot(_9198, _9196) + (_9199 * _9200);
                float _9207 = (-2.0f) * _9206;
                float _9210 = dot(_9198, _9198) - (_9199 * _9199);
                if (abs(_9203) < 9.9999999747524270787835121154785e-07f)
                {
                    if (abs(_9207) < 9.9999999747524270787835121154785e-07f)
                    {
                        if (abs(_9210) > 9.9999999747524270787835121154785e-07f)
                        {
                            _9142 = true;
                            _9143 = 0.0f.xxxx;
                            break;
                        }
                        _9144 = 0.0f;
                    }
                    else
                    {
                        _9144 = (-_9210) / _9207;
                    }
                    if ((_9199 + (_9144 * _9200)) < 0.0f)
                    {
                        _9142 = true;
                        _9143 = 0.0f.xxxx;
                        break;
                    }
                }
                else
                {
                    float _9217 = (4.0f * (_9206 * _9206)) - ((4.0f * _9203) * _9210);
                    if (_9217 < 0.0f)
                    {
                        _9142 = true;
                        _9143 = 0.0f.xxxx;
                        break;
                    }
                    if (_9207 >= 0.0f)
                    {
                        _9144 = sqrt(_9217);
                    }
                    else
                    {
                        _9144 = -sqrt(_9217);
                    }
                    float _9228 = _9144;
                    float _9230 = (-0.5f) * (_9207 + _9228);
                    float _9231 = _9230 / _9203;
                    if (_9230 == 0.0f)
                    {
                        _9144 = _9231;
                    }
                    else
                    {
                        _9144 = _9210 / _9230;
                    }
                    bool _9239 = (_9199 + (_9231 * _9200)) >= 0.0f;
                    bool _9243 = (_9199 + (_9144 * _9200)) >= 0.0f;
                    bool _9145;
                    if (!_9239)
                    {
                        _9145 = !_9243;
                    }
                    else
                    {
                        _9145 = false;
                    }
                    if (_9145)
                    {
                        _9142 = true;
                        _9143 = 0.0f.xxxx;
                        break;
                    }
                    if (_9239)
                    {
                        _9145 = _9243;
                    }
                    else
                    {
                        _9145 = false;
                    }
                    if (_9145)
                    {
                        _9144 = max(_9231, _9144);
                    }
                    else
                    {
                        if (_9239)
                        {
                            _9144 = _9231;
                        }
                    }
                }
            }
            if (draw_g.data[0].y == 1.0f)
            {
                _9144 -= floor(_9144);
            }
            if (draw_g.data[0].y == 2.0f)
            {
                _9144 = 1.0f - abs((_9144 - (2.0f * floor(_9144 * 0.5f))) - 1.0f);
            }
            int _9304 = int(draw_g.data[0].z);
            float4 _9395 = draw_g.data[4];
            if (draw_g.data[0].w == 0.0f)
            {
                float4 _9400 = _9395;
                float3 _9404 = _9400.xyz * _9400.w;
                float4 _10157 = _9400;
                _10157.x = _9404.x;
                _10157.y = _9404.y;
                _10157.z = _9404.z;
                _9395 = _10157;
            }
            if (draw_g.data[0].w == 2.0f)
            {
                float _9434;
                if (_9395.x <= 0.003130800090730190277099609375f)
                {
                    _9434 = 12.9200000762939453125f * _9395.x;
                }
                else
                {
                    _9434 = (1.05499994754791259765625f * pow(_9395.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _9446;
                if (_9395.y <= 0.003130800090730190277099609375f)
                {
                    _9446 = 12.9200000762939453125f * _9395.y;
                }
                else
                {
                    _9446 = (1.05499994754791259765625f * pow(_9395.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _9458;
                if (_9395.z <= 0.003130800090730190277099609375f)
                {
                    _9458 = 12.9200000762939453125f * _9395.z;
                }
                else
                {
                    _9458 = (1.05499994754791259765625f * pow(_9395.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float3 _9433 = float3(_9434, _9446, _9458);
                float4 _10162 = _9395;
                _10162.x = _9433.x;
                _10162.y = _9433.y;
                _10162.z = _9433.z;
                _9395 = _10162;
            }
            if (_9144 < draw_g.data[20].x)
            {
                float4 _9476 = _9395;
                if (draw_g.data[0].w == 2.0f)
                {
                    float _9513;
                    if (_9476.x <= 0.040449999272823333740234375f)
                    {
                        _9513 = _9476.x * 0.077399380505084991455078125f;
                    }
                    else
                    {
                        _9513 = pow((_9476.x + 0.054999999701976776123046875f) * 0.947867333889007568359375f, 2.400000095367431640625f);
                    }
                    float _9525;
                    if (_9476.y <= 0.040449999272823333740234375f)
                    {
                        _9525 = _9476.y * 0.077399380505084991455078125f;
                    }
                    else
                    {
                        _9525 = pow((_9476.y + 0.054999999701976776123046875f) * 0.947867333889007568359375f, 2.400000095367431640625f);
                    }
                    float _9537;
                    if (_9476.z <= 0.040449999272823333740234375f)
                    {
                        _9537 = _9476.z * 0.077399380505084991455078125f;
                    }
                    else
                    {
                        _9537 = pow((_9476.z + 0.054999999701976776123046875f) * 0.947867333889007568359375f, 2.400000095367431640625f);
                    }
                    float4 _10168 = _9476;
                    _10168.x = _9513;
                    _10168.y = _9525;
                    _10168.z = _9537;
                    _9476 = _10168;
                }
                if (draw_g.data[0].w != 0.0f)
                {
                    float4 _9500 = _9476;
                    float3 _9504 = _9500.xyz * _9500.w;
                    float4 _10175 = _9500;
                    _10175.x = _9504.x;
                    _10175.y = _9504.y;
                    _10175.z = _9504.z;
                    _9476 = _10175;
                }
                _9142 = true;
                _9143 = _9476;
                break;
            }
            float4 _9147 = _9395;
            float _9146 = draw_g.data[20].x;
            int _9148 = 1;
            float _9600;
            float _9612;
            float _9624;
            float _9673;
            float _9685;
            float _9697;
            for (;;)
            {
                if (!(_9148 < 16))
                {
                    break;
                }
                if (_9148 >= _9304)
                {
                    break;
                }
                float4 _9149 = draw_g.data[20 + (_9148 / 4)];
                int _9332 = _9148 - 4 * (_9148 / 4);
                float4 _9561 = draw_g.data[4 + _9148];
                if (draw_g.data[0].w == 0.0f)
                {
                    float4 _9566 = _9561;
                    float3 _9570 = _9566.xyz * _9566.w;
                    float4 _10181 = _9566;
                    _10181.x = _9570.x;
                    _10181.y = _9570.y;
                    _10181.z = _9570.z;
                    _9561 = _10181;
                }
                if (draw_g.data[0].w == 2.0f)
                {
                    if (_9561.x <= 0.003130800090730190277099609375f)
                    {
                        _9600 = 12.9200000762939453125f * _9561.x;
                    }
                    else
                    {
                        _9600 = (1.05499994754791259765625f * pow(_9561.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                    }
                    if (_9561.y <= 0.003130800090730190277099609375f)
                    {
                        _9612 = 12.9200000762939453125f * _9561.y;
                    }
                    else
                    {
                        _9612 = (1.05499994754791259765625f * pow(_9561.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                    }
                    if (_9561.z <= 0.003130800090730190277099609375f)
                    {
                        _9624 = 12.9200000762939453125f * _9561.z;
                    }
                    else
                    {
                        _9624 = (1.05499994754791259765625f * pow(_9561.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                    }
                    float3 _9599 = float3(_9600, _9612, _9624);
                    float4 _10186 = _9561;
                    _10186.x = _9599.x;
                    _10186.y = _9599.y;
                    _10186.z = _9599.z;
                    _9561 = _10186;
                }
                if (_9144 < _9149[_9332])
                {
                    float4 _9636 = lerp(_9147, _9561, ((_9144 - _9146) / (_9149[_9332] - _9146)).xxxx);
                    if (draw_g.data[0].w == 2.0f)
                    {
                        if (_9636.x <= 0.040449999272823333740234375f)
                        {
                            _9673 = _9636.x * 0.077399380505084991455078125f;
                        }
                        else
                        {
                            _9673 = pow((_9636.x + 0.054999999701976776123046875f) * 0.947867333889007568359375f, 2.400000095367431640625f);
                        }
                        if (_9636.y <= 0.040449999272823333740234375f)
                        {
                            _9685 = _9636.y * 0.077399380505084991455078125f;
                        }
                        else
                        {
                            _9685 = pow((_9636.y + 0.054999999701976776123046875f) * 0.947867333889007568359375f, 2.400000095367431640625f);
                        }
                        if (_9636.z <= 0.040449999272823333740234375f)
                        {
                            _9697 = _9636.z * 0.077399380505084991455078125f;
                        }
                        else
                        {
                            _9697 = pow((_9636.z + 0.054999999701976776123046875f) * 0.947867333889007568359375f, 2.400000095367431640625f);
                        }
                        float4 _10192 = _9636;
                        _10192.x = _9673;
                        _10192.y = _9685;
                        _10192.z = _9697;
                        _9636 = _10192;
                    }
                    if (draw_g.data[0].w != 0.0f)
                    {
                        float4 _9660 = _9636;
                        float3 _9664 = _9660.xyz * _9660.w;
                        float4 _10199 = _9660;
                        _10199.x = _9664.x;
                        _10199.y = _9664.y;
                        _10199.z = _9664.z;
                        _9636 = _10199;
                    }
                    _9142 = true;
                    _9143 = _9636;
                    break;
                }
                _9147 = _9561;
                _9146 = _9149[_9332];
                _9148++;
                continue;
            }
            if (_9142)
            {
                break;
            }
            float4 _9709 = _9147;
            if (draw_g.data[0].w == 2.0f)
            {
                float _9746;
                if (_9709.x <= 0.040449999272823333740234375f)
                {
                    _9746 = _9709.x * 0.077399380505084991455078125f;
                }
                else
                {
                    _9746 = pow((_9709.x + 0.054999999701976776123046875f) * 0.947867333889007568359375f, 2.400000095367431640625f);
                }
                float _9758;
                if (_9709.y <= 0.040449999272823333740234375f)
                {
                    _9758 = _9709.y * 0.077399380505084991455078125f;
                }
                else
                {
                    _9758 = pow((_9709.y + 0.054999999701976776123046875f) * 0.947867333889007568359375f, 2.400000095367431640625f);
                }
                float _9770;
                if (_9709.z <= 0.040449999272823333740234375f)
                {
                    _9770 = _9709.z * 0.077399380505084991455078125f;
                }
                else
                {
                    _9770 = pow((_9709.z + 0.054999999701976776123046875f) * 0.947867333889007568359375f, 2.400000095367431640625f);
                }
                float4 _10204 = _9709;
                _10204.x = _9746;
                _10204.y = _9758;
                _10204.z = _9770;
                _9709 = _10204;
            }
            if (draw_g.data[0].w != 0.0f)
            {
                float4 _9733 = _9709;
                float3 _9737 = _9733.xyz * _9733.w;
                float4 _10211 = _9733;
                _10211.x = _9737.x;
                _10211.y = _9737.y;
                _10211.z = _9737.z;
                _9709 = _10211;
            }
            _9142 = true;
            _9143 = _9709;
            break;
        } while(false);
        c *= _9143;
    }
    float coverage;
    if (draw_flags.z != 0.0f)
    {
        float2 _9848;
        if (draw_sources.y != 0.0f)
        {
            _9848 = float2(input_maskcoord.x, 1.0f - input_maskcoord.y);
        }
        else
        {
            _9848 = input_maskcoord;
        }
        float4 _9869 = maskImage.Sample(_maskImage_sampler, _9848);
        if (!(draw_flags.w != 0.0f))
        {
            float4 _9874 = _9869;
            float3 _9878 = _9874.xyz * _9874.w;
            float4 _10217 = _9874;
            _10217.x = _9878.x;
            _10217.y = _9878.y;
            _10217.z = _9878.z;
            _9869 = _10217;
        }
        bool _9782;
        if (draw_flags.z == 2.0f)
        {
            _9782 = true;
        }
        else
        {
            _9782 = draw_flags.z == 4.0f;
        }
        float _9783;
        if (_9782)
        {
            _9783 = dot(_9869.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
        }
        else
        {
            _9783 = _9869.w;
        }
        if (draw_flags.z == 5.0f)
        {
            _9782 = true;
        }
        else
        {
            _9782 = draw_flags.z == 6.0f;
        }
        if (_9782)
        {
            float3 _9784;
            if (_9869.w > 0.0f)
            {
                _9784 = clamp(_9869.xyz / _9869.w.xxx, 0.0f.xxx, 1.0f.xxx);
            }
            else
            {
                _9784 = 0.0f.xxx;
            }
            float _9896;
            if (_9784.x <= 0.003130800090730190277099609375f)
            {
                _9896 = 12.9200000762939453125f * _9784.x;
            }
            else
            {
                _9896 = (1.05499994754791259765625f * pow(_9784.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _9908;
            if (_9784.y <= 0.003130800090730190277099609375f)
            {
                _9908 = 12.9200000762939453125f * _9784.y;
            }
            else
            {
                _9908 = (1.05499994754791259765625f * pow(_9784.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _9920;
            if (_9784.z <= 0.003130800090730190277099609375f)
            {
                _9920 = 12.9200000762939453125f * _9784.z;
            }
            else
            {
                _9920 = (1.05499994754791259765625f * pow(_9784.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            _9783 = dot(float3(_9896, _9908, _9920), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _9869.w;
        }
        if (draw_flags.z == 3.0f)
        {
            _9782 = true;
        }
        else
        {
            _9782 = draw_flags.z == 4.0f;
        }
        if (_9782)
        {
            _9782 = true;
        }
        else
        {
            _9782 = draw_flags.z == 6.0f;
        }
        if (_9782)
        {
            _9783 = 1.0f - _9783;
        }
        coverage = _9783;
    }
    else
    {
        coverage = 1.0f;
    }
    float4 _3729 = c;
    float3 _3746 = (_3729.xyz * input_lightColor.xyz) + ((_3729.w.xxx - _3729.xyz) * input_darkColor);
    float4 _10223 = _3729;
    _10223.x = _3746.x;
    _10223.y = _3746.y;
    _10223.z = _3746.z;
    float4 _3757 = _10223 * input_lightColor.w;
    c = _3757;
    float4 color = (_3757 * coverage) * float4(draw_tint.xyz * draw_tint.w, draw_tint.w);
    bool _14;
    if (draw_sources.w != 0.0f)
    {
        _14 = color.w > 0.0f;
    }
    else
    {
        _14 = false;
    }
    if (_14)
    {
        float3 _3792 = clamp(color.xyz / color.w.xxx, 0.0f.xxx, 1.0f.xxx);
        float _9934 = _3792.x;
        float _9941;
        if (_9934 <= 0.003130800090730190277099609375f)
        {
            _9941 = 12.9200000762939453125f * _9934;
        }
        else
        {
            _9941 = (1.05499994754791259765625f * pow(_9934, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _9936 = _3792.y;
        float _9953;
        if (_9936 <= 0.003130800090730190277099609375f)
        {
            _9953 = 12.9200000762939453125f * _9936;
        }
        else
        {
            _9953 = (1.05499994754791259765625f * pow(_9936, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _9938 = _3792.z;
        float _9965;
        if (_9938 <= 0.003130800090730190277099609375f)
        {
            _9965 = 12.9200000762939453125f * _9938;
        }
        else
        {
            _9965 = (1.05499994754791259765625f * pow(_9938, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float4 _3796 = color;
        float3 _3798 = float3(_9941, _9953, _9965) * _3796.w;
        float4 _10229 = _3796;
        _10229.x = _3798.x;
        _10229.y = _3798.y;
        _10229.z = _3798.z;
        color = _10229;
    }
    entryPointParam_draw2dFragment = color;
}

SPIRV_Cross_Output main(SPIRV_Cross_Input stage_input)
{
    input_texcoord = stage_input.input_texcoord;
    input_paintcoord = stage_input.input_paintcoord;
    input_maskcoord = stage_input.input_maskcoord;
    input_lightColor = stage_input.input_lightColor;
    input_darkColor = stage_input.input_darkColor;
    frag_main();
    SPIRV_Cross_Output stage_output;
    stage_output.entryPointParam_draw2dFragment = entryPointParam_draw2dFragment;
    return stage_output;
}
