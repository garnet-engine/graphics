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
    bool _9167 = false;
    float2 _3900;
    if (draw_sources.x != 0.0f)
    {
        _3900 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
    }
    else
    {
        _3900 = input_texcoord;
    }
    float4 _3924 = image.Sample(_image_sampler, _3900);
    if (!(draw_flags.y != 0.0f))
    {
        float4 _3929 = _3924;
        float3 _3933 = _3929.xyz * _3929.w;
        float4 _10019 = _3929;
        _10019.x = _3933.x;
        _10019.y = _3933.y;
        _10019.z = _3933.z;
        _3924 = _10019;
    }
    float4 c = _3924;
    float4 _3943;
    do
    {
        bool _3963 = draw_g.data[29].x == 3.0f;
        bool _3944;
        if (_3963)
        {
            _3944 = true;
        }
        else
        {
            _3944 = draw_g.data[29].x == 4.0f;
        }
        if (_3944)
        {
            float2 _4399;
            if (draw_sources.y != 0.0f)
            {
                _4399 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
            }
            else
            {
                _4399 = input_texcoord;
            }
            bool _4419 = draw_flags.w != 0.0f;
            float4 _4420 = maskImage.Sample(_maskImage_sampler, _4399);
            if (!_4419)
            {
                float4 _4425 = _4420;
                float3 _4429 = _4425.xyz * _4425.w;
                float4 _10025 = _4425;
                _10025.x = _4429.x;
                _10025.y = _4429.y;
                _10025.z = _4429.z;
                _4420 = _10025;
            }
            if (_3963)
            {
                float4 _4439;
                do
                {
                    if (draw_g.data[29].y == 16.0f)
                    {
                        _4439 = min(_3924 + _4420, 1.0f.xxxx);
                        break;
                    }
                    float3 _4440;
                    if (_3924.w > 0.0f)
                    {
                        _4440 = clamp(_3924.xyz / _3924.w.xxx, 0.0f.xxx, 1.0f.xxx);
                    }
                    else
                    {
                        _4440 = 0.0f.xxx;
                    }
                    float3 _4441;
                    if (_4420.w > 0.0f)
                    {
                        _4441 = clamp(_4420.xyz / _4420.w.xxx, 0.0f.xxx, 1.0f.xxx);
                    }
                    else
                    {
                        _4441 = 0.0f.xxx;
                    }
                    float _4537;
                    do
                    {
                        if (draw_g.data[29].y == 1.0f)
                        {
                            _4537 = _4441.x * _4440.x;
                            break;
                        }
                        if (draw_g.data[29].y == 2.0f)
                        {
                            _4537 = (_4441.x + _4440.x) - (_4441.x * _4440.x);
                            break;
                        }
                        float _4538;
                        if (draw_g.data[29].y == 3.0f)
                        {
                            if (_4441.x <= 0.5f)
                            {
                                _4538 = (2.0f * _4441.x) * _4440.x;
                            }
                            else
                            {
                                _4538 = 1.0f - ((2.0f * (1.0f - _4441.x)) * (1.0f - _4440.x));
                            }
                            _4537 = _4538;
                            break;
                        }
                        if (draw_g.data[29].y == 4.0f)
                        {
                            _4537 = min(_4441.x, _4440.x);
                            break;
                        }
                        if (draw_g.data[29].y == 5.0f)
                        {
                            _4537 = max(_4441.x, _4440.x);
                            break;
                        }
                        if (draw_g.data[29].y == 6.0f)
                        {
                            if (_4441.x == 0.0f)
                            {
                                _4538 = 0.0f;
                            }
                            else
                            {
                                if (_4440.x == 1.0f)
                                {
                                    _4538 = 1.0f;
                                }
                                else
                                {
                                    _4538 = min(1.0f, _4441.x / (1.0f - _4440.x));
                                }
                            }
                            _4537 = _4538;
                            break;
                        }
                        if (draw_g.data[29].y == 7.0f)
                        {
                            if (_4441.x == 1.0f)
                            {
                                _4538 = 1.0f;
                            }
                            else
                            {
                                if (_4440.x == 0.0f)
                                {
                                    _4538 = 0.0f;
                                }
                                else
                                {
                                    _4538 = 1.0f - min(1.0f, (1.0f - _4441.x) / _4440.x);
                                }
                            }
                            _4537 = _4538;
                            break;
                        }
                        if (draw_g.data[29].y == 8.0f)
                        {
                            if (_4440.x <= 0.5f)
                            {
                                _4538 = (2.0f * _4441.x) * _4440.x;
                            }
                            else
                            {
                                _4538 = 1.0f - ((2.0f * (1.0f - _4441.x)) * (1.0f - _4440.x));
                            }
                            _4537 = _4538;
                            break;
                        }
                        if (draw_g.data[29].y == 9.0f)
                        {
                            if (_4441.x <= 0.25f)
                            {
                                _4538 = ((((16.0f * _4441.x) - 12.0f) * _4441.x) + 4.0f) * _4441.x;
                            }
                            else
                            {
                                _4538 = sqrt(_4441.x);
                            }
                            if (_4440.x <= 0.5f)
                            {
                                _4538 = _4441.x - (((1.0f - (2.0f * _4440.x)) * _4441.x) * (1.0f - _4441.x));
                            }
                            else
                            {
                                _4538 = _4441.x + (((2.0f * _4440.x) - 1.0f) * (_4538 - _4441.x));
                            }
                            _4537 = _4538;
                            break;
                        }
                        if (draw_g.data[29].y == 10.0f)
                        {
                            _4537 = abs(_4441.x - _4440.x);
                            break;
                        }
                        if (draw_g.data[29].y == 11.0f)
                        {
                            _4537 = (_4441.x + _4440.x) - ((2.0f * _4441.x) * _4440.x);
                            break;
                        }
                        _4537 = _4440.x;
                        break;
                    } while(false);
                    float _4666;
                    do
                    {
                        if (draw_g.data[29].y == 1.0f)
                        {
                            _4666 = _4441.y * _4440.y;
                            break;
                        }
                        if (draw_g.data[29].y == 2.0f)
                        {
                            _4666 = (_4441.y + _4440.y) - (_4441.y * _4440.y);
                            break;
                        }
                        float _4667;
                        if (draw_g.data[29].y == 3.0f)
                        {
                            if (_4441.y <= 0.5f)
                            {
                                _4667 = (2.0f * _4441.y) * _4440.y;
                            }
                            else
                            {
                                _4667 = 1.0f - ((2.0f * (1.0f - _4441.y)) * (1.0f - _4440.y));
                            }
                            _4666 = _4667;
                            break;
                        }
                        if (draw_g.data[29].y == 4.0f)
                        {
                            _4666 = min(_4441.y, _4440.y);
                            break;
                        }
                        if (draw_g.data[29].y == 5.0f)
                        {
                            _4666 = max(_4441.y, _4440.y);
                            break;
                        }
                        if (draw_g.data[29].y == 6.0f)
                        {
                            if (_4441.y == 0.0f)
                            {
                                _4667 = 0.0f;
                            }
                            else
                            {
                                if (_4440.y == 1.0f)
                                {
                                    _4667 = 1.0f;
                                }
                                else
                                {
                                    _4667 = min(1.0f, _4441.y / (1.0f - _4440.y));
                                }
                            }
                            _4666 = _4667;
                            break;
                        }
                        if (draw_g.data[29].y == 7.0f)
                        {
                            if (_4441.y == 1.0f)
                            {
                                _4667 = 1.0f;
                            }
                            else
                            {
                                if (_4440.y == 0.0f)
                                {
                                    _4667 = 0.0f;
                                }
                                else
                                {
                                    _4667 = 1.0f - min(1.0f, (1.0f - _4441.y) / _4440.y);
                                }
                            }
                            _4666 = _4667;
                            break;
                        }
                        if (draw_g.data[29].y == 8.0f)
                        {
                            if (_4440.y <= 0.5f)
                            {
                                _4667 = (2.0f * _4441.y) * _4440.y;
                            }
                            else
                            {
                                _4667 = 1.0f - ((2.0f * (1.0f - _4441.y)) * (1.0f - _4440.y));
                            }
                            _4666 = _4667;
                            break;
                        }
                        if (draw_g.data[29].y == 9.0f)
                        {
                            if (_4441.y <= 0.25f)
                            {
                                _4667 = ((((16.0f * _4441.y) - 12.0f) * _4441.y) + 4.0f) * _4441.y;
                            }
                            else
                            {
                                _4667 = sqrt(_4441.y);
                            }
                            if (_4440.y <= 0.5f)
                            {
                                _4667 = _4441.y - (((1.0f - (2.0f * _4440.y)) * _4441.y) * (1.0f - _4441.y));
                            }
                            else
                            {
                                _4667 = _4441.y + (((2.0f * _4440.y) - 1.0f) * (_4667 - _4441.y));
                            }
                            _4666 = _4667;
                            break;
                        }
                        if (draw_g.data[29].y == 10.0f)
                        {
                            _4666 = abs(_4441.y - _4440.y);
                            break;
                        }
                        if (draw_g.data[29].y == 11.0f)
                        {
                            _4666 = (_4441.y + _4440.y) - ((2.0f * _4441.y) * _4440.y);
                            break;
                        }
                        _4666 = _4440.y;
                        break;
                    } while(false);
                    float _4795;
                    do
                    {
                        if (draw_g.data[29].y == 1.0f)
                        {
                            _4795 = _4441.z * _4440.z;
                            break;
                        }
                        if (draw_g.data[29].y == 2.0f)
                        {
                            _4795 = (_4441.z + _4440.z) - (_4441.z * _4440.z);
                            break;
                        }
                        float _4796;
                        if (draw_g.data[29].y == 3.0f)
                        {
                            if (_4441.z <= 0.5f)
                            {
                                _4796 = (2.0f * _4441.z) * _4440.z;
                            }
                            else
                            {
                                _4796 = 1.0f - ((2.0f * (1.0f - _4441.z)) * (1.0f - _4440.z));
                            }
                            _4795 = _4796;
                            break;
                        }
                        if (draw_g.data[29].y == 4.0f)
                        {
                            _4795 = min(_4441.z, _4440.z);
                            break;
                        }
                        if (draw_g.data[29].y == 5.0f)
                        {
                            _4795 = max(_4441.z, _4440.z);
                            break;
                        }
                        if (draw_g.data[29].y == 6.0f)
                        {
                            if (_4441.z == 0.0f)
                            {
                                _4796 = 0.0f;
                            }
                            else
                            {
                                if (_4440.z == 1.0f)
                                {
                                    _4796 = 1.0f;
                                }
                                else
                                {
                                    _4796 = min(1.0f, _4441.z / (1.0f - _4440.z));
                                }
                            }
                            _4795 = _4796;
                            break;
                        }
                        if (draw_g.data[29].y == 7.0f)
                        {
                            if (_4441.z == 1.0f)
                            {
                                _4796 = 1.0f;
                            }
                            else
                            {
                                if (_4440.z == 0.0f)
                                {
                                    _4796 = 0.0f;
                                }
                                else
                                {
                                    _4796 = 1.0f - min(1.0f, (1.0f - _4441.z) / _4440.z);
                                }
                            }
                            _4795 = _4796;
                            break;
                        }
                        if (draw_g.data[29].y == 8.0f)
                        {
                            if (_4440.z <= 0.5f)
                            {
                                _4796 = (2.0f * _4441.z) * _4440.z;
                            }
                            else
                            {
                                _4796 = 1.0f - ((2.0f * (1.0f - _4441.z)) * (1.0f - _4440.z));
                            }
                            _4795 = _4796;
                            break;
                        }
                        if (draw_g.data[29].y == 9.0f)
                        {
                            if (_4441.z <= 0.25f)
                            {
                                _4796 = ((((16.0f * _4441.z) - 12.0f) * _4441.z) + 4.0f) * _4441.z;
                            }
                            else
                            {
                                _4796 = sqrt(_4441.z);
                            }
                            if (_4440.z <= 0.5f)
                            {
                                _4796 = _4441.z - (((1.0f - (2.0f * _4440.z)) * _4441.z) * (1.0f - _4441.z));
                            }
                            else
                            {
                                _4796 = _4441.z + (((2.0f * _4440.z) - 1.0f) * (_4796 - _4441.z));
                            }
                            _4795 = _4796;
                            break;
                        }
                        if (draw_g.data[29].y == 10.0f)
                        {
                            _4795 = abs(_4441.z - _4440.z);
                            break;
                        }
                        if (draw_g.data[29].y == 11.0f)
                        {
                            _4795 = (_4441.z + _4440.z) - ((2.0f * _4441.z) * _4440.z);
                            break;
                        }
                        _4795 = _4440.z;
                        break;
                    } while(false);
                    float3 _4442;
                    if (draw_g.data[29].y == 12.0f)
                    {
                        float _4961 = max(_4440.x, max(_4440.y, _4440.z)) - min(_4440.x, min(_4440.y, _4440.z));
                        float3 _4933;
                        if (_4961 > 0.0f)
                        {
                            _4933 = ((_4440 - min(_4440.x, min(_4440.y, _4440.z)).xxx) * (max(_4441.x, max(_4441.y, _4441.z)) - min(_4441.x, min(_4441.y, _4441.z)))) / _4961.xxx;
                        }
                        else
                        {
                            _4933 = 0.0f.xxx;
                        }
                        float _4964 = dot(_4441, float3(0.300000011920928955078125f, 0.589999973773956298828125f, 0.10999999940395355224609375f));
                        float3 _4971 = _4933 + (_4964 - dot(_4933, float3(0.300000011920928955078125f, 0.589999973773956298828125f, 0.10999999940395355224609375f))).xxx;
                        float _4972 = _4971.x;
                        float _4973 = _4971.y;
                        float _4974 = _4971.z;
                        float _4976 = min(_4972, min(_4973, _4974));
                        float _4978 = max(_4972, max(_4973, _4974));
                        float3 _4965;
                        if (_4976 < 0.0f)
                        {
                            _4965 = _4964.xxx + (((_4971 - _4964.xxx) * _4964) / (_4964 - _4976).xxx);
                        }
                        else
                        {
                            _4965 = _4971;
                        }
                        if (_4978 > 1.0f)
                        {
                            _4965 = _4964.xxx + (((_4965 - _4964.xxx) * (1.0f - _4964)) / (_4978 - _4964).xxx);
                        }
                        _4442 = _4965;
                    }
                    else
                    {
                        _4442 = float3(_4537, _4666, _4795);
                    }
                    if (draw_g.data[29].y == 13.0f)
                    {
                        float _5046 = max(_4441.x, max(_4441.y, _4441.z)) - min(_4441.x, min(_4441.y, _4441.z));
                        float3 _5018;
                        if (_5046 > 0.0f)
                        {
                            _5018 = ((_4441 - min(_4441.x, min(_4441.y, _4441.z)).xxx) * (max(_4440.x, max(_4440.y, _4440.z)) - min(_4440.x, min(_4440.y, _4440.z)))) / _5046.xxx;
                        }
                        else
                        {
                            _5018 = 0.0f.xxx;
                        }
                        float _5049 = dot(_4441, float3(0.300000011920928955078125f, 0.589999973773956298828125f, 0.10999999940395355224609375f));
                        float3 _5056 = _5018 + (_5049 - dot(_5018, float3(0.300000011920928955078125f, 0.589999973773956298828125f, 0.10999999940395355224609375f))).xxx;
                        float _5057 = _5056.x;
                        float _5058 = _5056.y;
                        float _5059 = _5056.z;
                        float _5061 = min(_5057, min(_5058, _5059));
                        float _5063 = max(_5057, max(_5058, _5059));
                        float3 _5050;
                        if (_5061 < 0.0f)
                        {
                            _5050 = _5049.xxx + (((_5056 - _5049.xxx) * _5049) / (_5049 - _5061).xxx);
                        }
                        else
                        {
                            _5050 = _5056;
                        }
                        if (_5063 > 1.0f)
                        {
                            _5050 = _5049.xxx + (((_5050 - _5049.xxx) * (1.0f - _5049)) / (_5063 - _5049).xxx);
                        }
                        _4442 = _5050;
                    }
                    if (draw_g.data[29].y == 14.0f)
                    {
                        float _5095 = dot(_4441, float3(0.300000011920928955078125f, 0.589999973773956298828125f, 0.10999999940395355224609375f));
                        float3 _5102 = _4440 + (_5095 - dot(_4440, float3(0.300000011920928955078125f, 0.589999973773956298828125f, 0.10999999940395355224609375f))).xxx;
                        float _5103 = _5102.x;
                        float _5104 = _5102.y;
                        float _5105 = _5102.z;
                        float _5107 = min(_5103, min(_5104, _5105));
                        float _5109 = max(_5103, max(_5104, _5105));
                        float3 _5096;
                        if (_5107 < 0.0f)
                        {
                            _5096 = _5095.xxx + (((_5102 - _5095.xxx) * _5095) / (_5095 - _5107).xxx);
                        }
                        else
                        {
                            _5096 = _5102;
                        }
                        if (_5109 > 1.0f)
                        {
                            _5096 = _5095.xxx + (((_5096 - _5095.xxx) * (1.0f - _5095)) / (_5109 - _5095).xxx);
                        }
                        _4442 = _5096;
                    }
                    if (draw_g.data[29].y == 15.0f)
                    {
                        float _5141 = dot(_4440, float3(0.300000011920928955078125f, 0.589999973773956298828125f, 0.10999999940395355224609375f));
                        float3 _5148 = _4441 + (_5141 - dot(_4441, float3(0.300000011920928955078125f, 0.589999973773956298828125f, 0.10999999940395355224609375f))).xxx;
                        float _5149 = _5148.x;
                        float _5150 = _5148.y;
                        float _5151 = _5148.z;
                        float _5153 = min(_5149, min(_5150, _5151));
                        float _5155 = max(_5149, max(_5150, _5151));
                        float3 _5142;
                        if (_5153 < 0.0f)
                        {
                            _5142 = _5141.xxx + (((_5148 - _5141.xxx) * _5141) / (_5141 - _5153).xxx);
                        }
                        else
                        {
                            _5142 = _5148;
                        }
                        if (_5155 > 1.0f)
                        {
                            _5142 = _5141.xxx + (((_5142 - _5141.xxx) * (1.0f - _5141)) / (_5155 - _5141).xxx);
                        }
                        _4442 = _5142;
                    }
                    float _4520 = 1.0f - _3924.w;
                    _4439 = float4(((_4420.xyz * _4520) + (_3924.xyz * (1.0f - _4420.w))) + (_4442 * (_3924.w * _4420.w)), _3924.w + (_4420.w * _4520));
                    break;
                } while(false);
                _3943 = _4439;
                break;
            }
            if (_3924.w <= 0.0f)
            {
                _3943 = _4420;
                break;
            }
            float2 _3986 = ((_3924.xy * 2.0f) / _3924.w.xx) - 1.0f.xx;
            float2 _3997 = (input_texcoord + (draw_g.data[29].yz * _3986.x)) + (float2(draw_g.data[29].w, draw_g.data[30].x) * _3986.y);
            float2 _5197;
            if (draw_sources.y != 0.0f)
            {
                _5197 = float2(_3997.x, 1.0f - _3997.y);
            }
            else
            {
                _5197 = _3997;
            }
            float4 _5212 = maskImage.Sample(_maskImage_sampler, _5197);
            if (!_4419)
            {
                float4 _5217 = _5212;
                float3 _5221 = _5217.xyz * _5217.w;
                float4 _10031 = _5217;
                _10031.x = _5221.x;
                _10031.y = _5221.y;
                _10031.z = _5221.z;
                _5212 = _10031;
            }
            _3943 = lerp(_4420, _5212, _3924.w.xxxx);
            break;
        }
        float3 _3945;
        float _3946;
        int _3947;
        if (draw_g.data[29].x == 1.0f)
        {
            if (_3924.w > 0.0f)
            {
                _3945 = _3924.xyz / _3924.w.xxx;
            }
            else
            {
                _3945 = 0.0f.xxx;
            }
            float4 _3948 = float4(_3945, _3924.w);
            float4 _3949 = 0.0f.xxxx;
            _3947 = 0;
            for (;;)
            {
                if (!(_3947 < 4))
                {
                    break;
                }
                int _3950 = 0;
                for (;;)
                {
                    if (!(_3950 < 5))
                    {
                        break;
                    }
                    int _4034 = (_3947 * 5) + _3950;
                    float4 _3951 = draw_g.data[30 + (_4034 / 4)];
                    if (_3950 == 4)
                    {
                        _3946 = 1.0f;
                    }
                    else
                    {
                        _3946 = _3948[_3950];
                    }
                    _3949[_3947] += (_3951[_4034 - 4 * (_4034 / 4)] * _3946);
                    _3950++;
                    continue;
                }
                _3947++;
                continue;
            }
            float4 _4067 = _3949;
            float4 _4068 = clamp(_4067, 0.0f.xxxx, 1.0f.xxxx);
            _3949 = _4068;
            float _4070 = _4068.w;
            _3943 = float4(_4068.xyz * _4070, _4070);
            break;
        }
        if (draw_g.data[29].x == 2.0f)
        {
            _3944 = draw_g.data[29].y > 0.0f;
        }
        else
        {
            _3944 = false;
        }
        if (_3944)
        {
            int _4085 = int(ceil(3.0f * draw_g.data[29].y));
            uint _5243_dummy_parameter;
            float2 _4087 = float2(uint2(spvTextureSize(image, uint(0), _5243_dummy_parameter)));
            float2 _3952;
            if (draw_g.data[29].z == 1.0f)
            {
                _3952 = float2(1.0f / _4087.x, 0.0f);
            }
            else
            {
                _3952 = float2(0.0f, 1.0f / _4087.y);
            }
            _3947 = -_4085;
            _3946 = 0.0f;
            float4 _3953 = 0.0f.xxxx;
            bool _3954;
            bool _3955;
            float2 _5249;
            for (;;)
            {
                float _4119;
                bool _4102_ladder_break = false;
                do
                {
                    if (!(_3947 <= _4085))
                    {
                        _4102_ladder_break = true;
                        break;
                    }
                    float _4109 = float(_3947);
                    float _4114 = exp(((-0.5f) * (_4109 / draw_g.data[29].y)) * (_4109 / draw_g.data[29].y));
                    float2 _4117 = input_texcoord + (_3952 * _4109);
                    _4119 = _3946 + _4114;
                    float _4120 = _4117.x;
                    if (_4120 < 0.0f)
                    {
                        _3944 = true;
                    }
                    else
                    {
                        _3944 = _4117.y < 0.0f;
                    }
                    if (_3944)
                    {
                        _3954 = true;
                    }
                    else
                    {
                        _3954 = _4120 > 1.0f;
                    }
                    if (_3954)
                    {
                        _3955 = true;
                    }
                    else
                    {
                        _3955 = _4117.y > 1.0f;
                    }
                    if (_3955)
                    {
                        break;
                    }
                    if (draw_sources.x != 0.0f)
                    {
                        _5249 = float2(_4117.x, 1.0f - _4117.y);
                    }
                    else
                    {
                        _5249 = _4117;
                    }
                    float4 _5273 = image.Sample(_image_sampler, _5249);
                    if (!(draw_flags.y != 0.0f))
                    {
                        float4 _5278 = _5273;
                        float3 _5282 = _5278.xyz * _5278.w;
                        float4 _10037 = _5278;
                        _10037.x = _5282.x;
                        _10037.y = _5282.y;
                        _10037.z = _5282.z;
                        _5273 = _10037;
                    }
                    _3953 += (_5273 * _4114);
                    break;
                } while(false);
                if (_4102_ladder_break)
                {
                    break;
                }
                _3947++;
                _3946 = _4119;
                continue;
            }
            _3943 = _3953 / _3946.xxxx;
            break;
        }
        if (draw_g.data[29].x == 5.0f)
        {
            if (_3924.w <= 0.0f)
            {
                _3943 = 0.0f.xxxx;
                break;
            }
            float3 _4169 = max(_3924.xyz / _3924.w.xxx, 0.0f.xxx) * draw_g.data[29].y;
            if (draw_g.data[29].z > 1.5f)
            {
                _3945 = clamp((_4169 * ((_4169 * 2.5099999904632568359375f) + 0.02999999932944774627685546875f.xxx)) / ((_4169 * ((_4169 * 2.4300000667572021484375f) + 0.589999973773956298828125f.xxx)) + 0.14000000059604644775390625f.xxx), 0.0f.xxx, 1.0f.xxx);
            }
            else
            {
                if (draw_g.data[29].z > 0.5f)
                {
                    float _4182 = dot(_4169, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
                    _3945 = clamp(_4169 * ((_4182 / (1.0f + (_4182 * 0.550000011920928955078125f))) / max(_4182, 9.9999997473787516355514526367188e-06f)), 0.0f.xxx, 1.0f.xxx);
                }
                else
                {
                    _3945 = 1.0f.xxx - (1.0f.xxx / (1.0f.xxx + _4169));
                }
            }
            _3943 = float4(_3945 * _3924.w, _3924.w);
            break;
        }
        if (draw_g.data[29].x == 6.0f)
        {
            uint _5383_dummy_parameter;
            float2 _5296 = float2(uint2(spvTextureSize(image, uint(0), _5383_dummy_parameter)));
            float2 _5298 = 1.0f.xx / _5296;
            float2 _5300 = input_texcoord + ((-1.0f).xx / _5296);
            float2 _5389;
            if (draw_sources.x != 0.0f)
            {
                _5389 = float2(_5300.x, 1.0f - _5300.y);
            }
            else
            {
                _5389 = _5300;
            }
            float4 _5405 = image.Sample(_image_sampler, _5389);
            float _5303 = dot(_5405.xyz, float3(0.2989999949932098388671875f, 0.58700001239776611328125f, 0.114000000059604644775390625f));
            float2 _5305 = input_texcoord + (float2(1.0f, -1.0f) / _5296);
            float2 _5407;
            if (draw_sources.x != 0.0f)
            {
                _5407 = float2(_5305.x, 1.0f - _5305.y);
            }
            else
            {
                _5407 = _5305;
            }
            float4 _5423 = image.Sample(_image_sampler, _5407);
            float _5308 = dot(_5423.xyz, float3(0.2989999949932098388671875f, 0.58700001239776611328125f, 0.114000000059604644775390625f));
            float2 _5310 = input_texcoord + (float2(-1.0f, 1.0f) / _5296);
            float2 _5425;
            if (draw_sources.x != 0.0f)
            {
                _5425 = float2(_5310.x, 1.0f - _5310.y);
            }
            else
            {
                _5425 = _5310;
            }
            float4 _5441 = image.Sample(_image_sampler, _5425);
            float _5313 = dot(_5441.xyz, float3(0.2989999949932098388671875f, 0.58700001239776611328125f, 0.114000000059604644775390625f));
            float2 _5314 = input_texcoord + _5298;
            float2 _5443;
            if (draw_sources.x != 0.0f)
            {
                _5443 = float2(_5314.x, 1.0f - _5314.y);
            }
            else
            {
                _5443 = _5314;
            }
            float4 _5459 = image.Sample(_image_sampler, _5443);
            float _5317 = dot(_5459.xyz, float3(0.2989999949932098388671875f, 0.58700001239776611328125f, 0.114000000059604644775390625f));
            float _5319 = dot(_3924.xyz, float3(0.2989999949932098388671875f, 0.58700001239776611328125f, 0.114000000059604644775390625f));
            float _5328 = _5303 + _5308;
            float _5331 = -(_5328 - (_5313 + _5317));
            float _5334 = (_5303 + _5313) - (_5308 + _5317);
            float2 _5347 = clamp(float2(_5331, _5334) * (1.0f / (min(abs(_5331), abs(_5334)) + max(((_5328 + _5313) + _5317) * 0.03125f, 0.0078125f))), (-8.0f).xx, 8.0f.xx) * _5298;
            float2 _5349 = input_texcoord + (_5347 * (-0.1666666567325592041015625f));
            float2 _5461;
            if (draw_sources.x != 0.0f)
            {
                _5461 = float2(_5349.x, 1.0f - _5349.y);
            }
            else
            {
                _5461 = _5349;
            }
            float4 _5477 = image.Sample(_image_sampler, _5461);
            float2 _5352 = input_texcoord + (_5347 * 0.166666686534881591796875f);
            float2 _5479;
            if (draw_sources.x != 0.0f)
            {
                _5479 = float2(_5352.x, 1.0f - _5352.y);
            }
            else
            {
                _5479 = _5352;
            }
            float4 _5495 = image.Sample(_image_sampler, _5479);
            float4 _5355 = (_5477 + _5495) * 0.5f;
            float2 _5357 = _5347 * 0.5f;
            float2 _5358 = input_texcoord - _5357;
            float2 _5497;
            if (draw_sources.x != 0.0f)
            {
                _5497 = float2(_5358.x, 1.0f - _5358.y);
            }
            else
            {
                _5497 = _5358;
            }
            float4 _5513 = image.Sample(_image_sampler, _5497);
            float2 _5360 = input_texcoord + _5357;
            float2 _5515;
            if (draw_sources.x != 0.0f)
            {
                _5515 = float2(_5360.x, 1.0f - _5360.y);
            }
            else
            {
                _5515 = _5360;
            }
            float4 _5531 = image.Sample(_image_sampler, _5515);
            float4 _5364 = (_5355 * 0.5f) + ((_5513 + _5531) * 0.25f);
            float _5366 = dot(_5364.xyz, float3(0.2989999949932098388671875f, 0.58700001239776611328125f, 0.114000000059604644775390625f));
            bool _5291;
            if (_5366 < min(_5319, min(min(_5303, _5308), min(_5313, _5317))))
            {
                _5291 = true;
            }
            else
            {
                _5291 = _5366 > max(_5319, max(max(_5303, _5308), max(_5313, _5317)));
            }
            float4 _5292;
            if (_5291)
            {
                _5292 = _5355;
            }
            else
            {
                _5292 = _5364;
            }
            _3943 = _5292;
            break;
        }
        if (draw_g.data[29].x == 7.0f)
        {
            if (_3924.w > 0.0f)
            {
                _3945 = max(_3924.xyz / _3924.w.xxx, 0.0f.xxx);
            }
            else
            {
                _3945 = 0.0f.xxx;
            }
            float _4225 = dot(_3945, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
            float _4228 = _4225 - draw_g.data[29].y;
            float _4231 = clamp(_4228 + draw_g.data[29].z, 0.0f, 2.0f * draw_g.data[29].z);
            if (draw_g.data[29].z > 0.0f)
            {
                _3946 = (_4231 * _4231) / ((4.0f * draw_g.data[29].z) + 9.9999997473787516355514526367188e-06f);
            }
            else
            {
                _3946 = 0.0f;
            }
            float _3956;
            if (_4225 > 9.9999997473787516355514526367188e-06f)
            {
                _3956 = max(_3946, _4228) / _4225;
            }
            else
            {
                _3956 = 0.0f;
            }
            _3943 = float4((_3945 * _3956) * _3924.w, _3924.w);
            break;
        }
        if (draw_g.data[29].x == 8.0f)
        {
            float2 _5539;
            if (draw_sources.y != 0.0f)
            {
                _5539 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
            }
            else
            {
                _5539 = input_texcoord;
            }
            float4 _5560 = maskImage.Sample(_maskImage_sampler, _5539);
            if (!(draw_flags.w != 0.0f))
            {
                float4 _5565 = _5560;
                float3 _5569 = _5565.xyz * _5565.w;
                float4 _10043 = _5565;
                _10043.x = _5569.x;
                _10043.y = _5569.y;
                _10043.z = _5569.z;
                _5560 = _10043;
            }
            float3 _4261 = max(_5560.xyz, 0.0f.xxx) * draw_g.data[29].y;
            _3943 = float4(_3924.xyz + _4261, max(_3924.w, clamp(max(_4261.x, max(_4261.y, _4261.z)), 0.0f, 1.0f)));
            break;
        }
        if (draw_g.data[29].x == 9.0f)
        {
            float4 _5579;
            do
            {
                bool _5603 = draw_g.data[30].w > 0.5f;
                uint _5750_dummy_parameter;
                float2 _5605 = float2(uint2(spvTextureSize(image, uint(0), _5750_dummy_parameter)));
                uint _5762_dummy_parameter;
                int2 _5607 = int2(uint2(spvTextureSize(maskImage, uint(0), _5762_dummy_parameter)));
                float2 _5800;
                if (draw_sources.y != 0.0f)
                {
                    _5800 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
                }
                else
                {
                    _5800 = input_texcoord;
                }
                float _5786 = dot(maskImage.Load(int3(int3(clamp(int2(floor(_5800 * float2(_5607))), int2(0, 0), _5607 - int2(1, 1)), 0).xy, 0)).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
                float _5768;
                if (_5603)
                {
                    _5768 = draw_g.data[29].w + (_5786 * (draw_g.data[30].x - draw_g.data[29].w));
                }
                else
                {
                    _5768 = (draw_g.data[29].w * draw_g.data[30].x) / max(draw_g.data[30].x - (_5786 * (draw_g.data[30].x - draw_g.data[29].w)), 9.9999999747524270787835121154785e-07f);
                }
                float _5818 = _5768 - draw_g.data[29].y;
                float _5821 = clamp(abs(_5818) / draw_g.data[29].z, 0.0f, 1.0f);
                float _5825 = (_5821 * _5821) * (3.0f - (2.0f * _5821));
                float _5815;
                if (_5818 < 0.0f)
                {
                    _5815 = (-_5825) * draw_g.data[30].y;
                }
                else
                {
                    _5815 = _5825 * draw_g.data[30].z;
                }
                float _5610 = abs(_5815);
                float _5611 = max(_5610, draw_g.data[30].y);
                if (_5611 < 0.25f)
                {
                    _5579 = _3924;
                    break;
                }
                float _5616 = max(0.00999999977648258209228515625f * _5768, 0.001000000047497451305389404296875f);
                int _5580 = 0;
                float4 _5581 = 0.0f.xxxx;
                float _5583 = 0.0f;
                float _5584 = 0.0f;
                float4 _5582 = _3924;
                float _5585 = 1.0f;
                float4 _5586;
                float _5587;
                float _5588;
                float4 _5589;
                float _5590;
                float _5834;
                float2 _5866;
                float _5881;
                float2 _5900;
                for (;;)
                {
                    if (!(_5580 < 32))
                    {
                        break;
                    }
                    float _5626 = float(_5580);
                    float _5630 = sqrt((_5626 + 0.5f) * 0.03125f) * _5611;
                    float _5631 = _5626 * 2.3999631404876708984375f;
                    float2 _5639 = clamp(input_texcoord + (float2(cos(_5631), sin(_5631)) * (_5630.xx / _5605)), 0.0f.xx, 1.0f.xx);
                    if (draw_sources.y != 0.0f)
                    {
                        _5866 = float2(_5639.x, 1.0f - _5639.y);
                    }
                    else
                    {
                        _5866 = _5639;
                    }
                    float _5852 = dot(maskImage.Load(int3(int3(clamp(int2(floor(_5866 * float2(_5607))), int2(0, 0), _5607 - int2(1, 1)), 0).xy, 0)).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
                    if (_5603)
                    {
                        _5834 = draw_g.data[29].w + (_5852 * (draw_g.data[30].x - draw_g.data[29].w));
                    }
                    else
                    {
                        _5834 = (draw_g.data[29].w * draw_g.data[30].x) / max(draw_g.data[30].x - (_5852 * (draw_g.data[30].x - draw_g.data[29].w)), 9.9999999747524270787835121154785e-07f);
                    }
                    float _5884 = _5834 - draw_g.data[29].y;
                    float _5887 = clamp(abs(_5884) / draw_g.data[29].z, 0.0f, 1.0f);
                    float _5891 = (_5887 * _5887) * (3.0f - (2.0f * _5887));
                    if (_5884 < 0.0f)
                    {
                        _5881 = (-_5891) * draw_g.data[30].y;
                    }
                    else
                    {
                        _5881 = _5891 * draw_g.data[30].z;
                    }
                    float _5642 = abs(_5881);
                    if (draw_sources.x != 0.0f)
                    {
                        _5900 = float2(_5639.x, 1.0f - _5639.y);
                    }
                    else
                    {
                        _5900 = _5639;
                    }
                    float4 _5924 = image.SampleLevel(_image_sampler, _5900, 0.0f);
                    if (!(draw_flags.y != 0.0f))
                    {
                        float4 _5929 = _5924;
                        float3 _5933 = _5929.xyz * _5929.w;
                        float4 _10049 = _5929;
                        _10049.x = _5933.x;
                        _10049.y = _5933.y;
                        _10049.z = _5933.z;
                        _5924 = _10049;
                    }
                    if (_5834 < (_5768 - _5616))
                    {
                        if (_5881 < 0.0f)
                        {
                            float _5678 = smoothstep(_5630 - 0.5f, _5630 + 0.5f, _5642);
                            if (_5678 > 0.0f)
                            {
                                _5586 = _5581 + (_5924 * _5678);
                                _5587 = _5583 + _5678;
                                _5588 = _5584 + ((_5678 * ((_5611 * _5611) / max(_5642 * _5642, 1.0f))) * 0.03125f);
                            }
                            else
                            {
                                _5586 = _5581;
                                _5587 = _5583;
                                _5588 = _5584;
                            }
                            _5589 = _5582;
                            _5590 = _5585;
                        }
                        else
                        {
                            float _5666 = smoothstep(_5630 - 0.5f, _5630 + 0.5f, _5642);
                            _5586 = _5581;
                            _5587 = _5583;
                            _5588 = _5584;
                            _5589 = _5582 + (_5924 * _5666);
                            _5590 = _5585 + _5666;
                        }
                        _5582 = _5589;
                        _5585 = _5590;
                    }
                    else
                    {
                        float _5652 = smoothstep(_5630 - 0.5f, _5630 + 0.5f, min(_5642, _5610));
                        _5586 = _5581;
                        _5587 = _5583;
                        _5588 = _5584;
                        _5582 += (_5924 * _5652);
                        _5585 += _5652;
                    }
                    _5580++;
                    _5581 = _5586;
                    _5583 = _5587;
                    _5584 = _5588;
                    continue;
                }
                float4 _5717 = _5582 / _5585.xxxx;
                if (_5583 > 0.0f)
                {
                    _5579 = lerp(_5717, _5581 / _5583.xxxx, clamp(_5584, 0.0f, 1.0f).xxxx);
                    break;
                }
                _5579 = _5717;
                break;
            } while(false);
            _3943 = _5579;
            break;
        }
        if (draw_g.data[29].x == 10.0f)
        {
            if (draw_g.data[29].z <= 0.0f)
            {
                _3944 = true;
            }
            else
            {
                _3944 = _3924.w <= 0.0f;
            }
            if (_3944)
            {
                _3943 = _3924;
                break;
            }
            float3 _4295 = clamp(_3924.xyz / _3924.w.xxx, 0.0f.xxx, 1.0f.xxx);
            if (draw_g.data[29].w > 0.5f)
            {
                float _5944 = _4295.x;
                float _5951;
                if (_5944 <= 0.003130800090730190277099609375f)
                {
                    _5951 = 12.9200000762939453125f * _5944;
                }
                else
                {
                    _5951 = (1.05499994754791259765625f * pow(_5944, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _5946 = _4295.y;
                float _5963;
                if (_5946 <= 0.003130800090730190277099609375f)
                {
                    _5963 = 12.9200000762939453125f * _5946;
                }
                else
                {
                    _5963 = (1.05499994754791259765625f * pow(_5946, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _5948 = _4295.z;
                float _5975;
                if (_5948 <= 0.003130800090730190277099609375f)
                {
                    _5975 = 12.9200000762939453125f * _5948;
                }
                else
                {
                    _5975 = (1.05499994754791259765625f * pow(_5948, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                _3945 = float3(_5951, _5963, _5975);
            }
            else
            {
                _3945 = _4295;
            }
            float _4302 = draw_g.data[29].y - 1.0f;
            float _4305 = _3945.z * _4302;
            float _4306 = floor(_4305);
            float _4315 = (0.5f + (_3945.x * _4302)) / (draw_g.data[29].y * draw_g.data[29].y);
            float _4320 = (0.5f + (_3945.y * _4302)) / draw_g.data[29].y;
            float _4322 = (_4306 / draw_g.data[29].y) + _4315;
            float2 _5993;
            if (draw_sources.y != 0.0f)
            {
                _5993 = float2(_4322, 1.0f - _4320);
            }
            else
            {
                _5993 = float2(_4322, _4320);
            }
            float4 _5991 = maskImage.Sample(_maskImage_sampler, _5993);
            float _4327 = (min(_4306 + 1.0f, _4302) / draw_g.data[29].y) + _4315;
            float2 _6014;
            if (draw_sources.y != 0.0f)
            {
                _6014 = float2(_4327, 1.0f - _4320);
            }
            else
            {
                _6014 = float2(_4327, _4320);
            }
            _3943 = float4(lerp(_4295, lerp(_5991.xyz, maskImage.Sample(_maskImage_sampler, _6014).xyz, (_4305 - _4306).xxx), draw_g.data[29].z.xxx) * _3924.w, _3924.w);
            break;
        }
        if (draw_g.data[29].x == 11.0f)
        {
            if (_3924.w <= 0.0f)
            {
                _3943 = _3924;
                break;
            }
            float2 _4346 = (input_texcoord - 0.5f.xx) * 2.0f;
            _4346.x = _4346.x * draw_g.data[29].w;
            _3943 = float4(lerp(_3924.xyz / _3924.w.xxx, draw_g.data[30].xyz, clamp(smoothstep(1.0f - draw_g.data[29].z, 1.4500000476837158203125f, length(_4346)) * draw_g.data[29].y, 0.0f, 1.0f).xxx) * _3924.w, _3924.w);
            break;
        }
        if (draw_g.data[29].x == 12.0f)
        {
            float4 _6036;
            do
            {
                bool _6037;
                if (draw_g.data[30].z <= 0.0f)
                {
                    _6037 = true;
                }
                else
                {
                    _6037 = _3924.w <= 0.0f;
                }
                if (_6037)
                {
                    _6036 = _3924;
                    break;
                }
                uint _6252_dummy_parameter;
                int2 _6062 = int2(uint2(spvTextureSize(maskImage, uint(0), _6252_dummy_parameter)));
                float2 _6276;
                if (draw_sources.y != 0.0f)
                {
                    _6276 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
                }
                else
                {
                    _6276 = input_texcoord;
                }
                float _6275 = dot(maskImage.Load(int3(int3(clamp(int2(floor(_6276 * float2(_6062))), int2(0, 0), _6062 - int2(1, 1)), 0).xy, 0)).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
                if (_6275 >= 0.99989998340606689453125f)
                {
                    _6036 = _3924;
                    break;
                }
                float4x4 _6319 = transpose(float4x4(draw_g.data[1], draw_g.data[2], draw_g.data[3], draw_g.data[4]));
                float4x4 _6347 = transpose(float4x4(draw_g.data[5], draw_g.data[6], draw_g.data[7], draw_g.data[8]));
                float4 _6365 = mul(_6347, float4(float2((input_texcoord.x * 2.0f) - 1.0f, 1.0f - (input_texcoord.y * 2.0f)), _6275, 1.0f));
                float _6367 = _6365.w;
                float _6354;
                if (_6367 < 0.0f)
                {
                    _6354 = -1.0f;
                }
                else
                {
                    _6354 = 1.0f;
                }
                float3 _6377 = (_6365.xyz / max(abs(_6367), 9.9999999747524270787835121154785e-07f).xxx) * _6354;
                float3 _6379;
                do
                {
                    float2 _6388 = 1.0f.xx / float2(_6062);
                    float2 _6390 = float2(_6388.x, 0.0f);
                    float2 _6391 = input_texcoord - _6390;
                    float2 _6464;
                    if (draw_sources.y != 0.0f)
                    {
                        _6464 = float2(_6391.x, 1.0f - _6391.y);
                    }
                    else
                    {
                        _6464 = _6391;
                    }
                    float _6463 = dot(maskImage.Load(int3(int3(clamp(int2(floor(_6464 * float2(_6062))), int2(0, 0), _6062 - int2(1, 1)), 0).xy, 0)).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
                    float2 _6393 = input_texcoord + _6390;
                    float2 _6497;
                    if (draw_sources.y != 0.0f)
                    {
                        _6497 = float2(_6393.x, 1.0f - _6393.y);
                    }
                    else
                    {
                        _6497 = _6393;
                    }
                    float _6496 = dot(maskImage.Load(int3(int3(clamp(int2(floor(_6497 * float2(_6062))), int2(0, 0), _6062 - int2(1, 1)), 0).xy, 0)).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
                    float2 _6396 = float2(0.0f, _6388.y);
                    float2 _6397 = input_texcoord - _6396;
                    float2 _6530;
                    if (draw_sources.y != 0.0f)
                    {
                        _6530 = float2(_6397.x, 1.0f - _6397.y);
                    }
                    else
                    {
                        _6530 = _6397;
                    }
                    float _6529 = dot(maskImage.Load(int3(int3(clamp(int2(floor(_6530 * float2(_6062))), int2(0, 0), _6062 - int2(1, 1)), 0).xy, 0)).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
                    float2 _6399 = input_texcoord + _6396;
                    float2 _6563;
                    if (draw_sources.y != 0.0f)
                    {
                        _6563 = float2(_6399.x, 1.0f - _6399.y);
                    }
                    else
                    {
                        _6563 = _6399;
                    }
                    float _6562 = dot(maskImage.Load(int3(int3(clamp(int2(floor(_6563 * float2(_6062))), int2(0, 0), _6062 - int2(1, 1)), 0).xy, 0)).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
                    float4 _6589 = mul(_6347, float4(float2((_6391.x * 2.0f) - 1.0f, 1.0f - (_6391.y * 2.0f)), _6463, 1.0f));
                    float _6591 = _6589.w;
                    float _6578;
                    if (_6591 < 0.0f)
                    {
                        _6578 = -1.0f;
                    }
                    else
                    {
                        _6578 = 1.0f;
                    }
                    float4 _6613 = mul(_6347, float4(float2((_6393.x * 2.0f) - 1.0f, 1.0f - (_6393.y * 2.0f)), _6496, 1.0f));
                    float _6615 = _6613.w;
                    float _6602;
                    if (_6615 < 0.0f)
                    {
                        _6602 = -1.0f;
                    }
                    else
                    {
                        _6602 = 1.0f;
                    }
                    float4 _6637 = mul(_6347, float4(float2((_6397.x * 2.0f) - 1.0f, 1.0f - (_6397.y * 2.0f)), _6529, 1.0f));
                    float _6639 = _6637.w;
                    float _6626;
                    if (_6639 < 0.0f)
                    {
                        _6626 = -1.0f;
                    }
                    else
                    {
                        _6626 = 1.0f;
                    }
                    float4 _6661 = mul(_6347, float4(float2((_6399.x * 2.0f) - 1.0f, 1.0f - (_6399.y * 2.0f)), _6562, 1.0f));
                    float _6663 = _6661.w;
                    float _6650;
                    if (_6663 < 0.0f)
                    {
                        _6650 = -1.0f;
                    }
                    else
                    {
                        _6650 = 1.0f;
                    }
                    float3 _6380;
                    if (abs(_6496 - _6275) < abs(_6463 - _6275))
                    {
                        _6380 = ((_6613.xyz / max(abs(_6615), 9.9999999747524270787835121154785e-07f).xxx) * _6602) - _6377;
                    }
                    else
                    {
                        _6380 = _6377 - ((_6589.xyz / max(abs(_6591), 9.9999999747524270787835121154785e-07f).xxx) * _6578);
                    }
                    float3 _6381;
                    if (abs(_6562 - _6275) < abs(_6529 - _6275))
                    {
                        _6381 = ((_6661.xyz / max(abs(_6663), 9.9999999747524270787835121154785e-07f).xxx) * _6650) - _6377;
                    }
                    else
                    {
                        _6381 = _6377 - ((_6637.xyz / max(abs(_6639), 9.9999999747524270787835121154785e-07f).xxx) * _6626);
                    }
                    float3 _6427 = cross(_6381, _6380);
                    float _6428 = dot(_6427, _6427);
                    if (_6428 <= 9.9999999600419720025001879548654e-13f)
                    {
                        _6379 = normalize(draw_g.data[9].xyz - _6377);
                        break;
                    }
                    float3 _6435 = _6427 * rsqrt(_6428);
                    float3 _6382;
                    if (dot(_6435, draw_g.data[9].xyz - _6377) < 0.0f)
                    {
                        _6382 = -_6435;
                    }
                    else
                    {
                        _6382 = _6435;
                    }
                    _6379 = _6382;
                    break;
                } while(false);
                float3 _6082 = normalize(_6377 - draw_g.data[9].xyz);
                float3 _6083 = reflect(_6082, _6379);
                int _6088 = clamp(int(draw_g.data[29].y + 0.5f), 1, 64);
                float _6093 = min(draw_g.data[29].z, draw_g.data[29].w / float(_6088));
                float3 _6100 = _6377 + (_6379 * max(_6093 * 0.25f, 0.0199999995529651641845703125f));
                int _6038 = 1;
                float2 _6039;
                float _6040;
                bool _6041;
                bool _6042;
                bool _6043;
                bool _6044;
                bool _6045;
                float2 _6698;
                for (;;)
                {
                    bool _6103_ladder_break = false;
                    do
                    {
                        if (!(_6038 <= 64))
                        {
                            _6037 = false;
                            _6039 = 0.0f.xx;
                            _6040 = 0.0f;
                            _6103_ladder_break = true;
                            break;
                        }
                        if (_6038 > _6088)
                        {
                            _6037 = false;
                            _6039 = 0.0f.xx;
                            _6040 = 0.0f;
                            _6103_ladder_break = true;
                            break;
                        }
                        float _6115 = float(_6038) * _6093;
                        if (_6115 > draw_g.data[29].w)
                        {
                            _6037 = false;
                            _6039 = 0.0f.xx;
                            _6040 = 0.0f;
                            _6103_ladder_break = true;
                            break;
                        }
                        float4 _6122 = mul(_6319, float4(_6100 + (_6083 * _6115), 1.0f));
                        float _6123 = _6122.w;
                        if (_6123 <= 9.9999997473787516355514526367188e-06f)
                        {
                            _6037 = false;
                            _6039 = 0.0f.xx;
                            _6040 = 0.0f;
                            _6103_ladder_break = true;
                            break;
                        }
                        float3 _6129 = _6122.xyz / _6123.xxx;
                        float _6132 = (_6129.x * 0.5f) + 0.5f;
                        float _6134 = _6129.y * 0.5f;
                        float _6135 = 0.5f - _6134;
                        float2 _6136 = float2(_6132, _6135);
                        if (_6132 < 0.0f)
                        {
                            _6037 = true;
                        }
                        else
                        {
                            _6037 = _6132 > 1.0f;
                        }
                        if (_6037)
                        {
                            _6041 = true;
                        }
                        else
                        {
                            _6041 = _6135 < 0.0f;
                        }
                        if (_6041)
                        {
                            _6042 = true;
                        }
                        else
                        {
                            _6042 = _6135 > 1.0f;
                        }
                        if (_6042)
                        {
                            _6043 = true;
                        }
                        else
                        {
                            _6043 = _6129.z < 0.0f;
                        }
                        if (_6043)
                        {
                            _6044 = true;
                        }
                        else
                        {
                            _6044 = _6129.z > 1.0f;
                        }
                        if (_6044)
                        {
                            _6037 = false;
                            _6039 = 0.0f.xx;
                            _6040 = 0.0f;
                            _6103_ladder_break = true;
                            break;
                        }
                        if (draw_sources.y != 0.0f)
                        {
                            _6698 = float2(_6132, _6134 + 0.5f);
                        }
                        else
                        {
                            _6698 = _6136;
                        }
                        float _6697 = dot(maskImage.Load(int3(int3(clamp(int2(floor(_6698 * float2(_6062))), int2(0, 0), _6062 - int2(1, 1)), 0).xy, 0)).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
                        if (_6697 >= 0.99989998340606689453125f)
                        {
                            break;
                        }
                        float _6172 = _6129.z - _6697;
                        if (_6172 >= 0.0f)
                        {
                            _6045 = _6172 <= draw_g.data[30].x;
                        }
                        else
                        {
                            _6045 = false;
                        }
                        if (_6045)
                        {
                            _6037 = true;
                            _6039 = _6136;
                            _6040 = _6115;
                            _6103_ladder_break = true;
                            break;
                        }
                        break;
                    } while(false);
                    if (_6103_ladder_break)
                    {
                        break;
                    }
                    _6038++;
                    continue;
                }
                if (!_6037)
                {
                    _6036 = _3924;
                    break;
                }
                float2 _6713;
                if (draw_sources.x != 0.0f)
                {
                    _6713 = float2(_6039.x, 1.0f - _6039.y);
                }
                else
                {
                    _6713 = _6039;
                }
                float4 _6737 = image.Sample(_image_sampler, _6713);
                if (!(draw_flags.y != 0.0f))
                {
                    float4 _6742 = _6737;
                    float3 _6746 = _6742.xyz * _6742.w;
                    float4 _10058 = _6742;
                    _10058.x = _6746.x;
                    _10058.y = _6746.y;
                    _10058.z = _6746.z;
                    _6737 = _10058;
                }
                float3 _6046;
                if (_6737.w > 0.0f)
                {
                    _6046 = _6737.xyz / _6737.w.xxx;
                }
                else
                {
                    _6046 = 0.0f.xxx;
                }
                _6036 = float4(lerp(_3924.xyz / _3924.w.xxx, _6046, clamp(((clamp(min(min(_6039.x, 1.0f - _6039.x), min(_6039.y, 1.0f - _6039.y)) / max(draw_g.data[30].w, 9.9999997473787516355514526367188e-05f), 0.0f, 1.0f) * clamp(1.0f - (_6040 / draw_g.data[29].w), 0.0f, 1.0f)) * (0.039999999105930328369140625f + (0.959999978542327880859375f * pow(1.0f - clamp(dot(_6379, -_6082), 0.0f, 1.0f), 4.0f)))) * draw_g.data[30].z, 0.0f, 1.0f).xxx) * _3924.w, _3924.w);
                break;
            } while(false);
            _3943 = _6036;
            break;
        }
        if (draw_g.data[29].x == 13.0f)
        {
            float _6781 = clamp(draw_g.data[29].w, 0.0f, 1.0f);
            uint _7006_dummy_parameter;
            float2 _6785 = 1.0f.xx / float2(uint2(spvTextureSize(image, uint(0), _7006_dummy_parameter)));
            float3 _6755;
            if (_3924.w > 0.0f)
            {
                _6755 = _3924.xyz / _3924.w.xxx;
            }
            else
            {
                _6755 = 0.0f.xxx;
            }
            float3 _6756 = 0.0f.xxx;
            float3 _6757 = 0.0f.xxx;
            float3 _6758 = 0.0f.xxx;
            float3 _6759 = 0.0f.xxx;
            int _6762 = -1;
            float3 _6760 = 0.0f.xxx;
            float3 _6761 = 0.0f.xxx;
            float3 _6763;
            bool _6764;
            float3 _6769;
            bool _6770;
            bool _6771;
            bool _6772;
            float2 _7012;
            for (;;)
            {
                if (!(_6762 <= 1))
                {
                    break;
                }
                _6763 = _6756;
                float3 _6765 = _6757;
                float3 _6766 = _6758;
                float3 _6767 = _6759;
                int _6768 = -1;
                for (;;)
                {
                    if (!(_6768 <= 1))
                    {
                        break;
                    }
                    float2 _6821 = clamp(input_texcoord + (float2(float(_6768), float(_6762)) * _6785), 0.0f.xx, 1.0f.xx);
                    if (draw_sources.x != 0.0f)
                    {
                        _7012 = float2(_6821.x, 1.0f - _6821.y);
                    }
                    else
                    {
                        _7012 = _6821;
                    }
                    float4 _7036 = image.Sample(_image_sampler, _7012);
                    if (!(draw_flags.y != 0.0f))
                    {
                        float4 _7041 = _7036;
                        float3 _7045 = _7041.xyz * _7041.w;
                        float4 _10064 = _7041;
                        _10064.x = _7045.x;
                        _10064.y = _7045.y;
                        _10064.z = _7045.z;
                        _7036 = _10064;
                    }
                    if (_7036.w > 0.0f)
                    {
                        _6769 = _7036.xyz / _7036.w.xxx;
                    }
                    else
                    {
                        _6769 = 0.0f.xxx;
                    }
                    bool _6834 = _6768 == 0;
                    if (_6834)
                    {
                        _6764 = _6762 == (-1);
                    }
                    else
                    {
                        _6764 = false;
                    }
                    if (_6764)
                    {
                        _6763 = _6769;
                    }
                    if (_6834)
                    {
                        _6770 = _6762 == 1;
                    }
                    else
                    {
                        _6770 = false;
                    }
                    if (_6770)
                    {
                        _6765 = _6769;
                    }
                    if (_6768 == 1)
                    {
                        _6771 = _6762 == 0;
                    }
                    else
                    {
                        _6771 = false;
                    }
                    if (_6771)
                    {
                        _6766 = _6769;
                    }
                    if (_6768 == (-1))
                    {
                        _6772 = _6762 == 0;
                    }
                    else
                    {
                        _6772 = false;
                    }
                    if (_6772)
                    {
                        _6767 = _6769;
                    }
                    float _7059 = 0.5f * _6769.y;
                    float _7062 = 0.25f * _6769.z;
                    float3 _7070 = float3(((0.25f * _6769.x) + _7059) + _7062, 0.5f * (_6769.x - _6769.z), (((-0.25f) * _6769.x) + _7059) - _7062);
                    _6768++;
                    _6760 += _7070;
                    _6761 += (_7070 * _7070);
                    continue;
                }
                _6756 = _6763;
                _6757 = _6765;
                _6758 = _6766;
                _6759 = _6767;
                _6762++;
                continue;
            }
            float3 _6900 = _6760 * 0.111111111938953399658203125f.xxx;
            float3 _6908 = sqrt(max((_6761 * 0.111111111938953399658203125f.xxx) - (0.012345679104328155517578125f.xxx * (_6760 * _6760)), 0.0f.xxx)) * max(draw_g.data[29].z, 0.25f);
            float2 _6913 = input_texcoord - draw_g.data[30].xy;
            float _6914 = _6913.x;
            if (_6914 >= 0.0f)
            {
                _6764 = _6914 <= 1.0f;
            }
            else
            {
                _6764 = false;
            }
            if (_6764)
            {
                _6764 = _6913.y >= 0.0f;
            }
            else
            {
                _6764 = false;
            }
            if (_6764)
            {
                _6764 = _6913.y <= 1.0f;
            }
            else
            {
                _6764 = false;
            }
            if (_6764)
            {
                float2 _7083;
                if (draw_sources.y != 0.0f)
                {
                    _7083 = float2(_6913.x, 1.0f - _6913.y);
                }
                else
                {
                    _7083 = _6913;
                }
                float4 _7104 = maskImage.Sample(_maskImage_sampler, _7083);
                if (!(draw_flags.w != 0.0f))
                {
                    float4 _7109 = _7104;
                    float3 _7113 = _7109.xyz * _7109.w;
                    float4 _10070 = _7109;
                    _10070.x = _7113.x;
                    _10070.y = _7113.y;
                    _10070.z = _7113.z;
                    _7104 = _10070;
                }
                if (_7104.w > 0.0f)
                {
                    float3 _6946 = _7104.xyz / _7104.w.xxx;
                    float _7124 = _6946.x;
                    float _7127 = 0.5f * _6946.y;
                    float _7129 = _6946.z;
                    float _7130 = 0.25f * _7129;
                    float3 _6948 = clamp(float3(((0.25f * _7124) + _7127) + _7130, 0.5f * (_7124 - _7129), (((-0.25f) * _7124) + _7127) - _7130), _6900 - _6908, _6900 + _6908);
                    float _7141 = _6948.x;
                    float _7142 = _6948.z;
                    float _7143 = _7141 - _7142;
                    float _7144 = _6948.y;
                    _6763 = lerp(max(float3(_7143 + _7144, _7141 + _7142, _7143 - _7144), 0.0f.xxx), _6755, clamp(draw_g.data[29].y, 0.00999999977648258209228515625f, 1.0f).xxx);
                }
                else
                {
                    _6763 = _6755;
                }
            }
            else
            {
                _6763 = _6755;
            }
            if (_6781 > 0.0f)
            {
                _6763 = clamp(_6763 + ((_6763 - ((((_6756 + _6757) + _6758) + _6759) * 0.25f)) * (_6781 * 1.25f)), min(_6755, min(min(_6756, _6757), min(_6758, _6759))), max(_6755, max(max(_6756, _6757), max(_6758, _6759))));
            }
            _3943 = float4(_6763 * _3924.w, _3924.w);
            break;
        }
        if (draw_g.data[29].x == 14.0f)
        {
            float4 _7151;
            do
            {
                float _7159 = clamp(draw_g.data[29].y, 0.0f, 1.0f);
                if (draw_g.data[29].z < 0.5f)
                {
                    _7151 = _3924;
                    break;
                }
                uint _7319_dummy_parameter;
                float2 _7165 = float2(uint2(spvTextureSize(image, uint(0), _7319_dummy_parameter)));
                float2 _7167 = 1.0f.xx / _7165;
                float2 _7170 = (input_texcoord * _7165) - 0.5f.xx;
                float2 _7171 = floor(_7170);
                float2 _7172 = _7170 - _7171;
                float2 _7175 = clamp((_7171 + 0.5f.xx) * _7167, 0.0f.xx, 1.0f.xx);
                float2 _7325;
                if (draw_sources.x != 0.0f)
                {
                    _7325 = float2(_7175.x, 1.0f - _7175.y);
                }
                else
                {
                    _7325 = _7175;
                }
                bool _7348 = draw_flags.y != 0.0f;
                float4 _7349 = image.Sample(_image_sampler, _7325);
                if (!_7348)
                {
                    float4 _7354 = _7349;
                    float3 _7358 = _7354.xyz * _7354.w;
                    float4 _10076 = _7354;
                    _10076.x = _7358.x;
                    _10076.y = _7358.y;
                    _10076.z = _7358.z;
                    _7349 = _10076;
                }
                float2 _7181 = clamp((_7171 + float2(1.5f, 0.5f)) * _7167, 0.0f.xx, 1.0f.xx);
                float2 _7367;
                if (draw_sources.x != 0.0f)
                {
                    _7367 = float2(_7181.x, 1.0f - _7181.y);
                }
                else
                {
                    _7367 = _7181;
                }
                float4 _7385 = image.Sample(_image_sampler, _7367);
                if (!_7348)
                {
                    float4 _7390 = _7385;
                    float3 _7394 = _7390.xyz * _7390.w;
                    float4 _10082 = _7390;
                    _10082.x = _7394.x;
                    _10082.y = _7394.y;
                    _10082.z = _7394.z;
                    _7385 = _10082;
                }
                float2 _7186 = clamp((_7171 + float2(0.5f, 1.5f)) * _7167, 0.0f.xx, 1.0f.xx);
                float2 _7403;
                if (draw_sources.x != 0.0f)
                {
                    _7403 = float2(_7186.x, 1.0f - _7186.y);
                }
                else
                {
                    _7403 = _7186;
                }
                float4 _7421 = image.Sample(_image_sampler, _7403);
                if (!_7348)
                {
                    float4 _7426 = _7421;
                    float3 _7430 = _7426.xyz * _7426.w;
                    float4 _10088 = _7426;
                    _10088.x = _7430.x;
                    _10088.y = _7430.y;
                    _10088.z = _7430.z;
                    _7421 = _10088;
                }
                float2 _7191 = clamp((_7171 + 1.5f.xx) * _7167, 0.0f.xx, 1.0f.xx);
                float2 _7439;
                if (draw_sources.x != 0.0f)
                {
                    _7439 = float2(_7191.x, 1.0f - _7191.y);
                }
                else
                {
                    _7439 = _7191;
                }
                float4 _7457 = image.Sample(_image_sampler, _7439);
                if (!_7348)
                {
                    float4 _7462 = _7457;
                    float3 _7466 = _7462.xyz * _7462.w;
                    float4 _10094 = _7462;
                    _10094.x = _7466.x;
                    _10094.y = _7466.y;
                    _10094.z = _7466.z;
                    _7457 = _10094;
                }
                float2 _7196 = clamp((_7171 + float2(0.5f, -0.5f)) * _7167, 0.0f.xx, 1.0f.xx);
                float2 _7475;
                if (draw_sources.x != 0.0f)
                {
                    _7475 = float2(_7196.x, 1.0f - _7196.y);
                }
                else
                {
                    _7475 = _7196;
                }
                float4 _7493 = image.Sample(_image_sampler, _7475);
                if (!_7348)
                {
                    float4 _7498 = _7493;
                    float3 _7502 = _7498.xyz * _7498.w;
                    float4 _10100 = _7498;
                    _10100.x = _7502.x;
                    _10100.y = _7502.y;
                    _10100.z = _7502.z;
                    _7493 = _10100;
                }
                float2 _7201 = clamp((_7171 + float2(0.5f, 2.5f)) * _7167, 0.0f.xx, 1.0f.xx);
                float2 _7511;
                if (draw_sources.x != 0.0f)
                {
                    _7511 = float2(_7201.x, 1.0f - _7201.y);
                }
                else
                {
                    _7511 = _7201;
                }
                float4 _7529 = image.Sample(_image_sampler, _7511);
                if (!_7348)
                {
                    float4 _7534 = _7529;
                    float3 _7538 = _7534.xyz * _7534.w;
                    float4 _10106 = _7534;
                    _10106.x = _7538.x;
                    _10106.y = _7538.y;
                    _10106.z = _7538.z;
                    _7529 = _10106;
                }
                float2 _7206 = clamp((_7171 + float2(-0.5f, 0.5f)) * _7167, 0.0f.xx, 1.0f.xx);
                float2 _7547;
                if (draw_sources.x != 0.0f)
                {
                    _7547 = float2(_7206.x, 1.0f - _7206.y);
                }
                else
                {
                    _7547 = _7206;
                }
                float4 _7565 = image.Sample(_image_sampler, _7547);
                if (!_7348)
                {
                    float4 _7570 = _7565;
                    float3 _7574 = _7570.xyz * _7570.w;
                    float4 _10112 = _7570;
                    _10112.x = _7574.x;
                    _10112.y = _7574.y;
                    _10112.z = _7574.z;
                    _7565 = _10112;
                }
                float2 _7211 = clamp((_7171 + float2(2.5f, 0.5f)) * _7167, 0.0f.xx, 1.0f.xx);
                float2 _7583;
                if (draw_sources.x != 0.0f)
                {
                    _7583 = float2(_7211.x, 1.0f - _7211.y);
                }
                else
                {
                    _7583 = _7211;
                }
                float4 _7601 = image.Sample(_image_sampler, _7583);
                if (!_7348)
                {
                    float4 _7606 = _7601;
                    float3 _7610 = _7606.xyz * _7606.w;
                    float4 _10118 = _7606;
                    _10118.x = _7610.x;
                    _10118.y = _7610.y;
                    _10118.z = _7610.z;
                    _7601 = _10118;
                }
                float _7224 = abs(dot(_7385.xyz - _7565.xyz, float3(0.2989999949932098388671875f, 0.58700001239776611328125f, 0.114000000059604644775390625f))) + abs(dot(_7601.xyz - _7349.xyz, float3(0.2989999949932098388671875f, 0.58700001239776611328125f, 0.114000000059604644775390625f)));
                float _7234 = abs(dot(_7421.xyz - _7493.xyz, float3(0.2989999949932098388671875f, 0.58700001239776611328125f, 0.114000000059604644775390625f))) + abs(dot(_7529.xyz - _7349.xyz, float3(0.2989999949932098388671875f, 0.58700001239776611328125f, 0.114000000059604644775390625f)));
                float2 _7152;
                if (_7224 > _7234)
                {
                    _7152 = float2(0.0f, 1.0f);
                }
                else
                {
                    _7152 = float2(1.0f, 0.0f);
                }
                float2 _7249 = (_7172 * _7172) * (3.0f.xx - (_7172 * 2.0f));
                float4 _7251 = _7249.x.xxxx;
                float4 _7259 = min(min(_7349, _7385), min(_7421, _7457));
                float4 _7262 = max(max(_7349, _7385), max(_7421, _7457));
                float2 _7265 = (_7152 * _7167) * 0.5f;
                float2 _7267 = clamp(input_texcoord - _7265, 0.0f.xx, 1.0f.xx);
                float2 _7619;
                if (draw_sources.x != 0.0f)
                {
                    _7619 = float2(_7267.x, 1.0f - _7267.y);
                }
                else
                {
                    _7619 = _7267;
                }
                float4 _7637 = image.Sample(_image_sampler, _7619);
                if (!_7348)
                {
                    float4 _7642 = _7637;
                    float3 _7646 = _7642.xyz * _7642.w;
                    float4 _10124 = _7642;
                    _10124.x = _7646.x;
                    _10124.y = _7646.y;
                    _10124.z = _7646.z;
                    _7637 = _10124;
                }
                float2 _7271 = clamp(input_texcoord + _7265, 0.0f.xx, 1.0f.xx);
                float2 _7655;
                if (draw_sources.x != 0.0f)
                {
                    _7655 = float2(_7271.x, 1.0f - _7271.y);
                }
                else
                {
                    _7655 = _7271;
                }
                float4 _7673 = image.Sample(_image_sampler, _7655);
                if (!_7348)
                {
                    float4 _7678 = _7673;
                    float3 _7682 = _7678.xyz * _7678.w;
                    float4 _10130 = _7678;
                    _10130.x = _7682.x;
                    _10130.y = _7682.y;
                    _10130.z = _7682.z;
                    _7673 = _10130;
                }
                float4 _7153 = clamp(lerp(lerp(lerp(_7349, _7385, _7251), lerp(_7421, _7457, _7251), _7249.y.xxxx), (_7637 + _7673) * 0.5f, (clamp(abs(_7224 - _7234) / max(_7224 + _7234, 9.9999997473787516355514526367188e-05f), 0.0f, 1.0f) * 0.25f).xxxx), _7259, _7262);
                if (_7159 > 0.0f)
                {
                    float4 _7286 = _7153;
                    float3 _7296 = clamp(_7286.xyz + ((_7286.xyz - ((((_7493.xyz + _7529.xyz) + _7565.xyz) + _7601.xyz) * 0.25f)) * (_7159 * 0.85000002384185791015625f)), _7259.xyz, _7262.xyz);
                    float4 _10136 = _7286;
                    _10136.x = _7296.x;
                    _10136.y = _7296.y;
                    _10136.z = _7296.z;
                    _7153 = _10136;
                }
                _7151 = _7153;
                break;
            } while(false);
            _3943 = _7151;
            break;
        }
        if (draw_g.data[29].x == 15.0f)
        {
            float4 _7692;
            do
            {
                if (_3924.w <= 0.0f)
                {
                    _7692 = _3924;
                    break;
                }
                int _7710 = clamp(int(draw_g.data[29].y + 0.5f), 0, 8);
                float2 _7718 = float2(input_texcoord.x * draw_g.data[29].z, input_texcoord.y * draw_g.data[30].w);
                float3 _7693;
                if (draw_g.data[29].w > 0.5f)
                {
                    float2 _7866;
                    if (draw_sources.y != 0.0f)
                    {
                        _7866 = float2(input_texcoord.x, 1.0f - input_texcoord.y);
                    }
                    else
                    {
                        _7866 = input_texcoord;
                    }
                    float3 _7727 = (maskImage.Sample(_maskImage_sampler, _7866).xyz * 2.0f) - 1.0f.xxx;
                    _7693 = normalize(float3(_7727.xy, max(_7727.z, 0.0500000007450580596923828125f)));
                }
                else
                {
                    _7693 = float3(0.0f, 0.0f, 1.0f);
                }
                int _7695 = 0;
                float3 _7694 = draw_g.data[30].xyz;
                float3 _7696;
                bool _7697;
                float _7698;
                for (;;)
                {
                    bool _7738_ladder_break = false;
                    do
                    {
                        if (!(_7695 < 8))
                        {
                            _7738_ladder_break = true;
                            break;
                        }
                        if (_7695 >= _7710)
                        {
                            _7738_ladder_break = true;
                            break;
                        }
                        int _7749 = _7695 * 3;
                        int _7750 = 1 + _7749;
                        int _7752 = _7749 + 2;
                        int _7754 = _7749 + 3;
                        if (draw_g.data[_7754].w < (-1.5f))
                        {
                            _7696 = _7694 + (draw_g.data[_7752].xyz * (draw_g.data[_7752].w * max(dot(_7693, normalize(float3(-draw_g.data[_7754].x, -draw_g.data[_7754].y, max(draw_g.data[_7750].w, 0.00999999977648258209228515625f)))), 0.0f)));
                        }
                        else
                        {
                            float2 _7760 = draw_g.data[_7750].xy - _7718;
                            float _7761 = length(_7760);
                            if (_7761 >= draw_g.data[_7750].z)
                            {
                                break;
                            }
                            float _7768 = 1.0f - (_7761 / max(draw_g.data[_7750].z, 9.9999997473787516355514526367188e-05f));
                            float _7769 = _7768 * _7768;
                            if (draw_g.data[_7754].w <= 1.5f)
                            {
                                _7697 = _7761 > 9.9999997473787516355514526367188e-05f;
                            }
                            else
                            {
                                _7697 = false;
                            }
                            if (_7697)
                            {
                                float _7789 = clamp((dot((_7718 - draw_g.data[_7750].xy) / _7761.xx, normalize(draw_g.data[_7754].xy)) - draw_g.data[_7754].w) / max(draw_g.data[_7754].z - draw_g.data[_7754].w, 9.9999997473787516355514526367188e-05f), 0.0f, 1.0f);
                                _7698 = _7769 * ((_7789 * _7789) * (3.0f - (2.0f * _7789)));
                            }
                            else
                            {
                                _7698 = _7769;
                            }
                            _7696 = _7694 + (draw_g.data[_7752].xyz * ((draw_g.data[_7752].w * _7698) * max(dot(_7693, normalize(float3(_7760, max(draw_g.data[_7750].w, 0.00999999977648258209228515625f)))), 0.0f)));
                        }
                        _7694 = _7696;
                        break;
                    } while(false);
                    if (_7738_ladder_break)
                    {
                        break;
                    }
                    _7695++;
                    continue;
                }
                _7692 = float4(((_3924.xyz / _3924.w.xxx) * _7694) * _3924.w, _3924.w);
                break;
            } while(false);
            _3943 = _7692;
            break;
        }
        _3943 = _3924;
        break;
    } while(false);
    c = _3943;
    if (draw_g.data[28].z != 0.0f)
    {
        float4 _7906;
        do
        {
            float3 _7912 = float3(input_paintcoord, 1.0f);
            float2 _7923 = (float2(dot(draw_g.data[25].xyz, _7912), dot(draw_g.data[26].xyz, _7912)) / draw_g.data[24].xy) * draw_g.data[27].xy;
            if (draw_g.data[28].w == 0.0f)
            {
                float4 _7982;
                do
                {
                    float2 _7983 = floor(_7923);
                    bool _7984;
                    if (draw_g.data[24].z == 3.0f)
                    {
                        if (_7983.x < 0.0f)
                        {
                            _7984 = true;
                        }
                        else
                        {
                            _7984 = _7983.x >= draw_g.data[27].x;
                        }
                    }
                    else
                    {
                        _7984 = false;
                    }
                    if (_7984)
                    {
                        _7984 = true;
                    }
                    else
                    {
                        if (draw_g.data[24].w == 3.0f)
                        {
                            if (_7983.y < 0.0f)
                            {
                                _7984 = true;
                            }
                            else
                            {
                                _7984 = _7983.y >= draw_g.data[27].y;
                            }
                        }
                        else
                        {
                            _7984 = false;
                        }
                    }
                    if (_7984)
                    {
                        _7982 = 0.0f.xxxx;
                        break;
                    }
                    float _8118;
                    do
                    {
                        if (draw_g.data[24].z == 1.0f)
                        {
                            _8118 = _7983.x - (draw_g.data[27].x * floor(_7983.x / draw_g.data[27].x));
                            break;
                        }
                        if (draw_g.data[24].z == 2.0f)
                        {
                            float _8132 = 2.0f * draw_g.data[27].x;
                            float _8136 = _7983.x - (_8132 * floor(_7983.x / _8132));
                            float _8119;
                            if (_8136 < draw_g.data[27].x)
                            {
                                _8119 = _8136;
                            }
                            else
                            {
                                _8119 = (_8132 - 1.0f) - _8136;
                            }
                            _8118 = _8119;
                            break;
                        }
                        _8118 = clamp(_7983.x, 0.0f, draw_g.data[27].x - 1.0f);
                        break;
                    } while(false);
                    float _8150;
                    do
                    {
                        if (draw_g.data[24].w == 1.0f)
                        {
                            _8150 = _7983.y - (draw_g.data[27].y * floor(_7983.y / draw_g.data[27].y));
                            break;
                        }
                        if (draw_g.data[24].w == 2.0f)
                        {
                            float _8164 = 2.0f * draw_g.data[27].y;
                            float _8168 = _7983.y - (_8164 * floor(_7983.y / _8164));
                            float _8151;
                            if (_8168 < draw_g.data[27].y)
                            {
                                _8151 = _8168;
                            }
                            else
                            {
                                _8151 = (_8164 - 1.0f) - _8168;
                            }
                            _8150 = _8151;
                            break;
                        }
                        _8150 = clamp(_7983.y, 0.0f, draw_g.data[27].y - 1.0f);
                        break;
                    } while(false);
                    _7983 = float2(_8118, _8150) - draw_g.data[27].zw;
                    float2 _8046 = draw_region.zw * draw_g.data[28].xy;
                    bool _8192 = draw_flags.x != 0.0f;
                    float2 _7985;
                    if (_8192)
                    {
                        _7985 = _8046.yx;
                    }
                    else
                    {
                        _7985 = _8046;
                    }
                    if (any(bool2(_7983.x < 0.0f.xx.x, _7983.y < 0.0f.xx.y)))
                    {
                        _7984 = true;
                    }
                    else
                    {
                        _7984 = any(bool2(_7983.x >= _7985.x, _7983.y >= _7985.y));
                    }
                    if (_7984)
                    {
                        _7982 = 0.0f.xxxx;
                        break;
                    }
                    if (_8192)
                    {
                        _7983 = float2((_8046.x - 1.0f) - _7983.y, _7983.x);
                    }
                    _7983 += (draw_region.xy * draw_g.data[28].xy);
                    if (draw_sources.x != 0.0f)
                    {
                        float2 _8088 = _7983;
                        _8088.y = (draw_g.data[28].y - 1.0f) - _8088.y;
                        _7983 = _8088;
                    }
                    float4 _8199 = image.Load(int3(int3(int2(round(_7983)), 0).xy, 0));
                    if (!(draw_flags.y != 0.0f))
                    {
                        float4 _8204 = _8199;
                        float3 _8208 = _8204.xyz * _8204.w;
                        float4 _10144 = _8204;
                        _10144.x = _8208.x;
                        _10144.y = _8208.y;
                        _10144.z = _8208.z;
                        _8199 = _10144;
                    }
                    _7982 = _8199;
                    break;
                } while(false);
                _7906 = _7982;
                break;
            }
            float2 _7932 = _7923 - 0.5f.xx;
            float2 _7933 = floor(_7932);
            float2 _7934 = _7932 - _7933;
            float4 _8218;
            do
            {
                float2 _8219 = _7933;
                bool _8220;
                if (draw_g.data[24].z == 3.0f)
                {
                    if (_8219.x < 0.0f)
                    {
                        _8220 = true;
                    }
                    else
                    {
                        _8220 = _8219.x >= draw_g.data[27].x;
                    }
                }
                else
                {
                    _8220 = false;
                }
                if (_8220)
                {
                    _8220 = true;
                }
                else
                {
                    if (draw_g.data[24].w == 3.0f)
                    {
                        if (_8219.y < 0.0f)
                        {
                            _8220 = true;
                        }
                        else
                        {
                            _8220 = _8219.y >= draw_g.data[27].y;
                        }
                    }
                    else
                    {
                        _8220 = false;
                    }
                }
                if (_8220)
                {
                    _8218 = 0.0f.xxxx;
                    break;
                }
                float _8354;
                do
                {
                    if (draw_g.data[24].z == 1.0f)
                    {
                        _8354 = _8219.x - (draw_g.data[27].x * floor(_8219.x / draw_g.data[27].x));
                        break;
                    }
                    if (draw_g.data[24].z == 2.0f)
                    {
                        float _8368 = 2.0f * draw_g.data[27].x;
                        float _8372 = _8219.x - (_8368 * floor(_8219.x / _8368));
                        float _8355;
                        if (_8372 < draw_g.data[27].x)
                        {
                            _8355 = _8372;
                        }
                        else
                        {
                            _8355 = (_8368 - 1.0f) - _8372;
                        }
                        _8354 = _8355;
                        break;
                    }
                    _8354 = clamp(_8219.x, 0.0f, draw_g.data[27].x - 1.0f);
                    break;
                } while(false);
                float _8386;
                do
                {
                    if (draw_g.data[24].w == 1.0f)
                    {
                        _8386 = _8219.y - (draw_g.data[27].y * floor(_8219.y / draw_g.data[27].y));
                        break;
                    }
                    if (draw_g.data[24].w == 2.0f)
                    {
                        float _8400 = 2.0f * draw_g.data[27].y;
                        float _8404 = _8219.y - (_8400 * floor(_8219.y / _8400));
                        float _8387;
                        if (_8404 < draw_g.data[27].y)
                        {
                            _8387 = _8404;
                        }
                        else
                        {
                            _8387 = (_8400 - 1.0f) - _8404;
                        }
                        _8386 = _8387;
                        break;
                    }
                    _8386 = clamp(_8219.y, 0.0f, draw_g.data[27].y - 1.0f);
                    break;
                } while(false);
                _8219 = float2(_8354, _8386) - draw_g.data[27].zw;
                float2 _8282 = draw_region.zw * draw_g.data[28].xy;
                bool _8428 = draw_flags.x != 0.0f;
                float2 _8221;
                if (_8428)
                {
                    _8221 = _8282.yx;
                }
                else
                {
                    _8221 = _8282;
                }
                if (any(bool2(_8219.x < 0.0f.xx.x, _8219.y < 0.0f.xx.y)))
                {
                    _8220 = true;
                }
                else
                {
                    _8220 = any(bool2(_8219.x >= _8221.x, _8219.y >= _8221.y));
                }
                if (_8220)
                {
                    _8218 = 0.0f.xxxx;
                    break;
                }
                if (_8428)
                {
                    _8219 = float2((_8282.x - 1.0f) - _8219.y, _8219.x);
                }
                _8219 += (draw_region.xy * draw_g.data[28].xy);
                if (draw_sources.x != 0.0f)
                {
                    float2 _8324 = _8219;
                    _8324.y = (draw_g.data[28].y - 1.0f) - _8324.y;
                    _8219 = _8324;
                }
                float4 _8435 = image.Load(int3(int3(int2(round(_8219)), 0).xy, 0));
                if (!(draw_flags.y != 0.0f))
                {
                    float4 _8440 = _8435;
                    float3 _8444 = _8440.xyz * _8440.w;
                    float4 _10152 = _8440;
                    _10152.x = _8444.x;
                    _10152.y = _8444.y;
                    _10152.z = _8444.z;
                    _8435 = _10152;
                }
                _8218 = _8435;
                break;
            } while(false);
            float4 _8454;
            do
            {
                float2 _8455 = _7933 + float2(1.0f, 0.0f);
                bool _8456;
                if (draw_g.data[24].z == 3.0f)
                {
                    if (_8455.x < 0.0f)
                    {
                        _8456 = true;
                    }
                    else
                    {
                        _8456 = _8455.x >= draw_g.data[27].x;
                    }
                }
                else
                {
                    _8456 = false;
                }
                if (_8456)
                {
                    _8456 = true;
                }
                else
                {
                    if (draw_g.data[24].w == 3.0f)
                    {
                        if (_8455.y < 0.0f)
                        {
                            _8456 = true;
                        }
                        else
                        {
                            _8456 = _8455.y >= draw_g.data[27].y;
                        }
                    }
                    else
                    {
                        _8456 = false;
                    }
                }
                if (_8456)
                {
                    _8454 = 0.0f.xxxx;
                    break;
                }
                float _8590;
                do
                {
                    if (draw_g.data[24].z == 1.0f)
                    {
                        _8590 = _8455.x - (draw_g.data[27].x * floor(_8455.x / draw_g.data[27].x));
                        break;
                    }
                    if (draw_g.data[24].z == 2.0f)
                    {
                        float _8604 = 2.0f * draw_g.data[27].x;
                        float _8608 = _8455.x - (_8604 * floor(_8455.x / _8604));
                        float _8591;
                        if (_8608 < draw_g.data[27].x)
                        {
                            _8591 = _8608;
                        }
                        else
                        {
                            _8591 = (_8604 - 1.0f) - _8608;
                        }
                        _8590 = _8591;
                        break;
                    }
                    _8590 = clamp(_8455.x, 0.0f, draw_g.data[27].x - 1.0f);
                    break;
                } while(false);
                float _8622;
                do
                {
                    if (draw_g.data[24].w == 1.0f)
                    {
                        _8622 = _8455.y - (draw_g.data[27].y * floor(_8455.y / draw_g.data[27].y));
                        break;
                    }
                    if (draw_g.data[24].w == 2.0f)
                    {
                        float _8636 = 2.0f * draw_g.data[27].y;
                        float _8640 = _8455.y - (_8636 * floor(_8455.y / _8636));
                        float _8623;
                        if (_8640 < draw_g.data[27].y)
                        {
                            _8623 = _8640;
                        }
                        else
                        {
                            _8623 = (_8636 - 1.0f) - _8640;
                        }
                        _8622 = _8623;
                        break;
                    }
                    _8622 = clamp(_8455.y, 0.0f, draw_g.data[27].y - 1.0f);
                    break;
                } while(false);
                _8455 = float2(_8590, _8622) - draw_g.data[27].zw;
                float2 _8518 = draw_region.zw * draw_g.data[28].xy;
                bool _8664 = draw_flags.x != 0.0f;
                float2 _8457;
                if (_8664)
                {
                    _8457 = _8518.yx;
                }
                else
                {
                    _8457 = _8518;
                }
                if (any(bool2(_8455.x < 0.0f.xx.x, _8455.y < 0.0f.xx.y)))
                {
                    _8456 = true;
                }
                else
                {
                    _8456 = any(bool2(_8455.x >= _8457.x, _8455.y >= _8457.y));
                }
                if (_8456)
                {
                    _8454 = 0.0f.xxxx;
                    break;
                }
                if (_8664)
                {
                    _8455 = float2((_8518.x - 1.0f) - _8455.y, _8455.x);
                }
                _8455 += (draw_region.xy * draw_g.data[28].xy);
                if (draw_sources.x != 0.0f)
                {
                    float2 _8560 = _8455;
                    _8560.y = (draw_g.data[28].y - 1.0f) - _8560.y;
                    _8455 = _8560;
                }
                float4 _8671 = image.Load(int3(int3(int2(round(_8455)), 0).xy, 0));
                if (!(draw_flags.y != 0.0f))
                {
                    float4 _8676 = _8671;
                    float3 _8680 = _8676.xyz * _8676.w;
                    float4 _10160 = _8676;
                    _10160.x = _8680.x;
                    _10160.y = _8680.y;
                    _10160.z = _8680.z;
                    _8671 = _10160;
                }
                _8454 = _8671;
                break;
            } while(false);
            float4 _7939 = _7934.x.xxxx;
            float4 _8690;
            do
            {
                float2 _8691 = _7933 + float2(0.0f, 1.0f);
                bool _8692;
                if (draw_g.data[24].z == 3.0f)
                {
                    if (_8691.x < 0.0f)
                    {
                        _8692 = true;
                    }
                    else
                    {
                        _8692 = _8691.x >= draw_g.data[27].x;
                    }
                }
                else
                {
                    _8692 = false;
                }
                if (_8692)
                {
                    _8692 = true;
                }
                else
                {
                    if (draw_g.data[24].w == 3.0f)
                    {
                        if (_8691.y < 0.0f)
                        {
                            _8692 = true;
                        }
                        else
                        {
                            _8692 = _8691.y >= draw_g.data[27].y;
                        }
                    }
                    else
                    {
                        _8692 = false;
                    }
                }
                if (_8692)
                {
                    _8690 = 0.0f.xxxx;
                    break;
                }
                float _8826;
                do
                {
                    if (draw_g.data[24].z == 1.0f)
                    {
                        _8826 = _8691.x - (draw_g.data[27].x * floor(_8691.x / draw_g.data[27].x));
                        break;
                    }
                    if (draw_g.data[24].z == 2.0f)
                    {
                        float _8840 = 2.0f * draw_g.data[27].x;
                        float _8844 = _8691.x - (_8840 * floor(_8691.x / _8840));
                        float _8827;
                        if (_8844 < draw_g.data[27].x)
                        {
                            _8827 = _8844;
                        }
                        else
                        {
                            _8827 = (_8840 - 1.0f) - _8844;
                        }
                        _8826 = _8827;
                        break;
                    }
                    _8826 = clamp(_8691.x, 0.0f, draw_g.data[27].x - 1.0f);
                    break;
                } while(false);
                float _8858;
                do
                {
                    if (draw_g.data[24].w == 1.0f)
                    {
                        _8858 = _8691.y - (draw_g.data[27].y * floor(_8691.y / draw_g.data[27].y));
                        break;
                    }
                    if (draw_g.data[24].w == 2.0f)
                    {
                        float _8872 = 2.0f * draw_g.data[27].y;
                        float _8876 = _8691.y - (_8872 * floor(_8691.y / _8872));
                        float _8859;
                        if (_8876 < draw_g.data[27].y)
                        {
                            _8859 = _8876;
                        }
                        else
                        {
                            _8859 = (_8872 - 1.0f) - _8876;
                        }
                        _8858 = _8859;
                        break;
                    }
                    _8858 = clamp(_8691.y, 0.0f, draw_g.data[27].y - 1.0f);
                    break;
                } while(false);
                _8691 = float2(_8826, _8858) - draw_g.data[27].zw;
                float2 _8754 = draw_region.zw * draw_g.data[28].xy;
                bool _8900 = draw_flags.x != 0.0f;
                float2 _8693;
                if (_8900)
                {
                    _8693 = _8754.yx;
                }
                else
                {
                    _8693 = _8754;
                }
                if (any(bool2(_8691.x < 0.0f.xx.x, _8691.y < 0.0f.xx.y)))
                {
                    _8692 = true;
                }
                else
                {
                    _8692 = any(bool2(_8691.x >= _8693.x, _8691.y >= _8693.y));
                }
                if (_8692)
                {
                    _8690 = 0.0f.xxxx;
                    break;
                }
                if (_8900)
                {
                    _8691 = float2((_8754.x - 1.0f) - _8691.y, _8691.x);
                }
                _8691 += (draw_region.xy * draw_g.data[28].xy);
                if (draw_sources.x != 0.0f)
                {
                    float2 _8796 = _8691;
                    _8796.y = (draw_g.data[28].y - 1.0f) - _8796.y;
                    _8691 = _8796;
                }
                float4 _8907 = image.Load(int3(int3(int2(round(_8691)), 0).xy, 0));
                if (!(draw_flags.y != 0.0f))
                {
                    float4 _8912 = _8907;
                    float3 _8916 = _8912.xyz * _8912.w;
                    float4 _10168 = _8912;
                    _10168.x = _8916.x;
                    _10168.y = _8916.y;
                    _10168.z = _8916.z;
                    _8907 = _10168;
                }
                _8690 = _8907;
                break;
            } while(false);
            float4 _8926;
            do
            {
                float2 _8927 = _7933 + 1.0f.xx;
                bool _8928;
                if (draw_g.data[24].z == 3.0f)
                {
                    if (_8927.x < 0.0f)
                    {
                        _8928 = true;
                    }
                    else
                    {
                        _8928 = _8927.x >= draw_g.data[27].x;
                    }
                }
                else
                {
                    _8928 = false;
                }
                if (_8928)
                {
                    _8928 = true;
                }
                else
                {
                    if (draw_g.data[24].w == 3.0f)
                    {
                        if (_8927.y < 0.0f)
                        {
                            _8928 = true;
                        }
                        else
                        {
                            _8928 = _8927.y >= draw_g.data[27].y;
                        }
                    }
                    else
                    {
                        _8928 = false;
                    }
                }
                if (_8928)
                {
                    _8926 = 0.0f.xxxx;
                    break;
                }
                float _9062;
                do
                {
                    if (draw_g.data[24].z == 1.0f)
                    {
                        _9062 = _8927.x - (draw_g.data[27].x * floor(_8927.x / draw_g.data[27].x));
                        break;
                    }
                    if (draw_g.data[24].z == 2.0f)
                    {
                        float _9076 = 2.0f * draw_g.data[27].x;
                        float _9080 = _8927.x - (_9076 * floor(_8927.x / _9076));
                        float _9063;
                        if (_9080 < draw_g.data[27].x)
                        {
                            _9063 = _9080;
                        }
                        else
                        {
                            _9063 = (_9076 - 1.0f) - _9080;
                        }
                        _9062 = _9063;
                        break;
                    }
                    _9062 = clamp(_8927.x, 0.0f, draw_g.data[27].x - 1.0f);
                    break;
                } while(false);
                float _9094;
                do
                {
                    if (draw_g.data[24].w == 1.0f)
                    {
                        _9094 = _8927.y - (draw_g.data[27].y * floor(_8927.y / draw_g.data[27].y));
                        break;
                    }
                    if (draw_g.data[24].w == 2.0f)
                    {
                        float _9108 = 2.0f * draw_g.data[27].y;
                        float _9112 = _8927.y - (_9108 * floor(_8927.y / _9108));
                        float _9095;
                        if (_9112 < draw_g.data[27].y)
                        {
                            _9095 = _9112;
                        }
                        else
                        {
                            _9095 = (_9108 - 1.0f) - _9112;
                        }
                        _9094 = _9095;
                        break;
                    }
                    _9094 = clamp(_8927.y, 0.0f, draw_g.data[27].y - 1.0f);
                    break;
                } while(false);
                _8927 = float2(_9062, _9094) - draw_g.data[27].zw;
                float2 _8990 = draw_region.zw * draw_g.data[28].xy;
                bool _9136 = draw_flags.x != 0.0f;
                float2 _8929;
                if (_9136)
                {
                    _8929 = _8990.yx;
                }
                else
                {
                    _8929 = _8990;
                }
                if (any(bool2(_8927.x < 0.0f.xx.x, _8927.y < 0.0f.xx.y)))
                {
                    _8928 = true;
                }
                else
                {
                    _8928 = any(bool2(_8927.x >= _8929.x, _8927.y >= _8929.y));
                }
                if (_8928)
                {
                    _8926 = 0.0f.xxxx;
                    break;
                }
                if (_9136)
                {
                    _8927 = float2((_8990.x - 1.0f) - _8927.y, _8927.x);
                }
                _8927 += (draw_region.xy * draw_g.data[28].xy);
                if (draw_sources.x != 0.0f)
                {
                    float2 _9032 = _8927;
                    _9032.y = (draw_g.data[28].y - 1.0f) - _9032.y;
                    _8927 = _9032;
                }
                float4 _9143 = image.Load(int3(int3(int2(round(_8927)), 0).xy, 0));
                if (!(draw_flags.y != 0.0f))
                {
                    float4 _9148 = _9143;
                    float3 _9152 = _9148.xyz * _9148.w;
                    float4 _10176 = _9148;
                    _10176.x = _9152.x;
                    _10176.y = _9152.y;
                    _10176.z = _9152.z;
                    _9143 = _10176;
                }
                _8926 = _9143;
                break;
            } while(false);
            _7906 = lerp(lerp(_8218, _8454, _7939), lerp(_8690, _8926, _7939), _7934.y.xxxx);
            break;
        } while(false);
        c = _7906;
    }
    if (draw_g.data[0].x != 0.0f)
    {
        _9167 = false;
        float4 _9168;
        do
        {
            float3 _9180 = float3(input_paintcoord, 1.0f);
            float2 _9185 = float2(dot(draw_g.data[2].xyz, _9180), dot(draw_g.data[3].xyz, _9180));
            float2 _9189 = draw_g.data[1].zw - draw_g.data[1].xy;
            float _9169;
            if (draw_g.data[0].x == 1.0f)
            {
                _9169 = dot(_9185 - draw_g.data[1].xy, _9189) / dot(_9189, _9189);
            }
            else
            {
                _9169 = length(_9185 - draw_g.data[1].xy) / draw_g.data[1].z;
            }
            if (draw_g.data[0].x == 3.0f)
            {
                float2 _9208 = float2(draw_g.data[2].w, draw_g.data[3].w);
                float2 _9209 = draw_g.data[1].xy - _9208;
                float2 _9210 = _9185 - _9208;
                float _9213 = draw_g.data[1].z - draw_g.data[1].w;
                float _9219 = max(max(length(_9209), length(_9210)), max(draw_g.data[1].w, abs(_9213)));
                float2 _9221 = _9209 / _9219.xx;
                float2 _9223 = _9210 / _9219.xx;
                float _9224 = draw_g.data[1].w / _9219;
                float _9225 = _9213 / _9219;
                float _9228 = dot(_9221, _9221) - (_9225 * _9225);
                float _9231 = dot(_9223, _9221) + (_9224 * _9225);
                float _9232 = (-2.0f) * _9231;
                float _9235 = dot(_9223, _9223) - (_9224 * _9224);
                if (abs(_9228) < 9.9999999747524270787835121154785e-07f)
                {
                    if (abs(_9232) < 9.9999999747524270787835121154785e-07f)
                    {
                        if (abs(_9235) > 9.9999999747524270787835121154785e-07f)
                        {
                            _9167 = true;
                            _9168 = 0.0f.xxxx;
                            break;
                        }
                        _9169 = 0.0f;
                    }
                    else
                    {
                        _9169 = (-_9235) / _9232;
                    }
                    if ((_9224 + (_9169 * _9225)) < 0.0f)
                    {
                        _9167 = true;
                        _9168 = 0.0f.xxxx;
                        break;
                    }
                }
                else
                {
                    float _9242 = (4.0f * (_9231 * _9231)) - ((4.0f * _9228) * _9235);
                    if (_9242 < 0.0f)
                    {
                        _9167 = true;
                        _9168 = 0.0f.xxxx;
                        break;
                    }
                    if (_9232 >= 0.0f)
                    {
                        _9169 = sqrt(_9242);
                    }
                    else
                    {
                        _9169 = -sqrt(_9242);
                    }
                    float _9253 = _9169;
                    float _9255 = (-0.5f) * (_9232 + _9253);
                    float _9256 = _9255 / _9228;
                    if (_9255 == 0.0f)
                    {
                        _9169 = _9256;
                    }
                    else
                    {
                        _9169 = _9235 / _9255;
                    }
                    bool _9264 = (_9224 + (_9256 * _9225)) >= 0.0f;
                    bool _9268 = (_9224 + (_9169 * _9225)) >= 0.0f;
                    bool _9170;
                    if (!_9264)
                    {
                        _9170 = !_9268;
                    }
                    else
                    {
                        _9170 = false;
                    }
                    if (_9170)
                    {
                        _9167 = true;
                        _9168 = 0.0f.xxxx;
                        break;
                    }
                    if (_9264)
                    {
                        _9170 = _9268;
                    }
                    else
                    {
                        _9170 = false;
                    }
                    if (_9170)
                    {
                        _9169 = max(_9256, _9169);
                    }
                    else
                    {
                        if (_9264)
                        {
                            _9169 = _9256;
                        }
                    }
                }
            }
            if (draw_g.data[0].y == 1.0f)
            {
                _9169 -= floor(_9169);
            }
            if (draw_g.data[0].y == 2.0f)
            {
                _9169 = 1.0f - abs((_9169 - (2.0f * floor(_9169 * 0.5f))) - 1.0f);
            }
            int _9329 = int(draw_g.data[0].z);
            float4 _9420 = draw_g.data[4];
            if (draw_g.data[0].w == 0.0f)
            {
                float4 _9425 = _9420;
                float3 _9429 = _9425.xyz * _9425.w;
                float4 _10182 = _9425;
                _10182.x = _9429.x;
                _10182.y = _9429.y;
                _10182.z = _9429.z;
                _9420 = _10182;
            }
            if (draw_g.data[0].w == 2.0f)
            {
                float _9459;
                if (_9420.x <= 0.003130800090730190277099609375f)
                {
                    _9459 = 12.9200000762939453125f * _9420.x;
                }
                else
                {
                    _9459 = (1.05499994754791259765625f * pow(_9420.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _9471;
                if (_9420.y <= 0.003130800090730190277099609375f)
                {
                    _9471 = 12.9200000762939453125f * _9420.y;
                }
                else
                {
                    _9471 = (1.05499994754791259765625f * pow(_9420.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float _9483;
                if (_9420.z <= 0.003130800090730190277099609375f)
                {
                    _9483 = 12.9200000762939453125f * _9420.z;
                }
                else
                {
                    _9483 = (1.05499994754791259765625f * pow(_9420.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                }
                float3 _9458 = float3(_9459, _9471, _9483);
                float4 _10187 = _9420;
                _10187.x = _9458.x;
                _10187.y = _9458.y;
                _10187.z = _9458.z;
                _9420 = _10187;
            }
            if (_9169 < draw_g.data[20].x)
            {
                float4 _9501 = _9420;
                if (draw_g.data[0].w == 2.0f)
                {
                    float _9538;
                    if (_9501.x <= 0.040449999272823333740234375f)
                    {
                        _9538 = _9501.x * 0.077399380505084991455078125f;
                    }
                    else
                    {
                        _9538 = pow((_9501.x + 0.054999999701976776123046875f) * 0.947867333889007568359375f, 2.400000095367431640625f);
                    }
                    float _9550;
                    if (_9501.y <= 0.040449999272823333740234375f)
                    {
                        _9550 = _9501.y * 0.077399380505084991455078125f;
                    }
                    else
                    {
                        _9550 = pow((_9501.y + 0.054999999701976776123046875f) * 0.947867333889007568359375f, 2.400000095367431640625f);
                    }
                    float _9562;
                    if (_9501.z <= 0.040449999272823333740234375f)
                    {
                        _9562 = _9501.z * 0.077399380505084991455078125f;
                    }
                    else
                    {
                        _9562 = pow((_9501.z + 0.054999999701976776123046875f) * 0.947867333889007568359375f, 2.400000095367431640625f);
                    }
                    float4 _10193 = _9501;
                    _10193.x = _9538;
                    _10193.y = _9550;
                    _10193.z = _9562;
                    _9501 = _10193;
                }
                if (draw_g.data[0].w != 0.0f)
                {
                    float4 _9525 = _9501;
                    float3 _9529 = _9525.xyz * _9525.w;
                    float4 _10200 = _9525;
                    _10200.x = _9529.x;
                    _10200.y = _9529.y;
                    _10200.z = _9529.z;
                    _9501 = _10200;
                }
                _9167 = true;
                _9168 = _9501;
                break;
            }
            float4 _9172 = _9420;
            float _9171 = draw_g.data[20].x;
            int _9173 = 1;
            float _9625;
            float _9637;
            float _9649;
            float _9698;
            float _9710;
            float _9722;
            for (;;)
            {
                if (!(_9173 < 16))
                {
                    break;
                }
                if (_9173 >= _9329)
                {
                    break;
                }
                float4 _9174 = draw_g.data[20 + (_9173 / 4)];
                int _9357 = _9173 - 4 * (_9173 / 4);
                float4 _9586 = draw_g.data[4 + _9173];
                if (draw_g.data[0].w == 0.0f)
                {
                    float4 _9591 = _9586;
                    float3 _9595 = _9591.xyz * _9591.w;
                    float4 _10206 = _9591;
                    _10206.x = _9595.x;
                    _10206.y = _9595.y;
                    _10206.z = _9595.z;
                    _9586 = _10206;
                }
                if (draw_g.data[0].w == 2.0f)
                {
                    if (_9586.x <= 0.003130800090730190277099609375f)
                    {
                        _9625 = 12.9200000762939453125f * _9586.x;
                    }
                    else
                    {
                        _9625 = (1.05499994754791259765625f * pow(_9586.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                    }
                    if (_9586.y <= 0.003130800090730190277099609375f)
                    {
                        _9637 = 12.9200000762939453125f * _9586.y;
                    }
                    else
                    {
                        _9637 = (1.05499994754791259765625f * pow(_9586.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                    }
                    if (_9586.z <= 0.003130800090730190277099609375f)
                    {
                        _9649 = 12.9200000762939453125f * _9586.z;
                    }
                    else
                    {
                        _9649 = (1.05499994754791259765625f * pow(_9586.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
                    }
                    float3 _9624 = float3(_9625, _9637, _9649);
                    float4 _10211 = _9586;
                    _10211.x = _9624.x;
                    _10211.y = _9624.y;
                    _10211.z = _9624.z;
                    _9586 = _10211;
                }
                if (_9169 < _9174[_9357])
                {
                    float4 _9661 = lerp(_9172, _9586, ((_9169 - _9171) / (_9174[_9357] - _9171)).xxxx);
                    if (draw_g.data[0].w == 2.0f)
                    {
                        if (_9661.x <= 0.040449999272823333740234375f)
                        {
                            _9698 = _9661.x * 0.077399380505084991455078125f;
                        }
                        else
                        {
                            _9698 = pow((_9661.x + 0.054999999701976776123046875f) * 0.947867333889007568359375f, 2.400000095367431640625f);
                        }
                        if (_9661.y <= 0.040449999272823333740234375f)
                        {
                            _9710 = _9661.y * 0.077399380505084991455078125f;
                        }
                        else
                        {
                            _9710 = pow((_9661.y + 0.054999999701976776123046875f) * 0.947867333889007568359375f, 2.400000095367431640625f);
                        }
                        if (_9661.z <= 0.040449999272823333740234375f)
                        {
                            _9722 = _9661.z * 0.077399380505084991455078125f;
                        }
                        else
                        {
                            _9722 = pow((_9661.z + 0.054999999701976776123046875f) * 0.947867333889007568359375f, 2.400000095367431640625f);
                        }
                        float4 _10217 = _9661;
                        _10217.x = _9698;
                        _10217.y = _9710;
                        _10217.z = _9722;
                        _9661 = _10217;
                    }
                    if (draw_g.data[0].w != 0.0f)
                    {
                        float4 _9685 = _9661;
                        float3 _9689 = _9685.xyz * _9685.w;
                        float4 _10224 = _9685;
                        _10224.x = _9689.x;
                        _10224.y = _9689.y;
                        _10224.z = _9689.z;
                        _9661 = _10224;
                    }
                    _9167 = true;
                    _9168 = _9661;
                    break;
                }
                _9172 = _9586;
                _9171 = _9174[_9357];
                _9173++;
                continue;
            }
            if (_9167)
            {
                break;
            }
            float4 _9734 = _9172;
            if (draw_g.data[0].w == 2.0f)
            {
                float _9771;
                if (_9734.x <= 0.040449999272823333740234375f)
                {
                    _9771 = _9734.x * 0.077399380505084991455078125f;
                }
                else
                {
                    _9771 = pow((_9734.x + 0.054999999701976776123046875f) * 0.947867333889007568359375f, 2.400000095367431640625f);
                }
                float _9783;
                if (_9734.y <= 0.040449999272823333740234375f)
                {
                    _9783 = _9734.y * 0.077399380505084991455078125f;
                }
                else
                {
                    _9783 = pow((_9734.y + 0.054999999701976776123046875f) * 0.947867333889007568359375f, 2.400000095367431640625f);
                }
                float _9795;
                if (_9734.z <= 0.040449999272823333740234375f)
                {
                    _9795 = _9734.z * 0.077399380505084991455078125f;
                }
                else
                {
                    _9795 = pow((_9734.z + 0.054999999701976776123046875f) * 0.947867333889007568359375f, 2.400000095367431640625f);
                }
                float4 _10229 = _9734;
                _10229.x = _9771;
                _10229.y = _9783;
                _10229.z = _9795;
                _9734 = _10229;
            }
            if (draw_g.data[0].w != 0.0f)
            {
                float4 _9758 = _9734;
                float3 _9762 = _9758.xyz * _9758.w;
                float4 _10236 = _9758;
                _10236.x = _9762.x;
                _10236.y = _9762.y;
                _10236.z = _9762.z;
                _9734 = _10236;
            }
            _9167 = true;
            _9168 = _9734;
            break;
        } while(false);
        c *= _9168;
    }
    float coverage;
    if (draw_flags.z != 0.0f)
    {
        float2 _9873;
        if (draw_sources.y != 0.0f)
        {
            _9873 = float2(input_maskcoord.x, 1.0f - input_maskcoord.y);
        }
        else
        {
            _9873 = input_maskcoord;
        }
        float4 _9894 = maskImage.Sample(_maskImage_sampler, _9873);
        if (!(draw_flags.w != 0.0f))
        {
            float4 _9899 = _9894;
            float3 _9903 = _9899.xyz * _9899.w;
            float4 _10242 = _9899;
            _10242.x = _9903.x;
            _10242.y = _9903.y;
            _10242.z = _9903.z;
            _9894 = _10242;
        }
        bool _9807;
        if (draw_flags.z == 2.0f)
        {
            _9807 = true;
        }
        else
        {
            _9807 = draw_flags.z == 4.0f;
        }
        float _9808;
        if (_9807)
        {
            _9808 = dot(_9894.xyz, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f));
        }
        else
        {
            _9808 = _9894.w;
        }
        if (draw_flags.z == 5.0f)
        {
            _9807 = true;
        }
        else
        {
            _9807 = draw_flags.z == 6.0f;
        }
        if (_9807)
        {
            float3 _9809;
            if (_9894.w > 0.0f)
            {
                _9809 = clamp(_9894.xyz / _9894.w.xxx, 0.0f.xxx, 1.0f.xxx);
            }
            else
            {
                _9809 = 0.0f.xxx;
            }
            float _9921;
            if (_9809.x <= 0.003130800090730190277099609375f)
            {
                _9921 = 12.9200000762939453125f * _9809.x;
            }
            else
            {
                _9921 = (1.05499994754791259765625f * pow(_9809.x, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _9933;
            if (_9809.y <= 0.003130800090730190277099609375f)
            {
                _9933 = 12.9200000762939453125f * _9809.y;
            }
            else
            {
                _9933 = (1.05499994754791259765625f * pow(_9809.y, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            float _9945;
            if (_9809.z <= 0.003130800090730190277099609375f)
            {
                _9945 = 12.9200000762939453125f * _9809.z;
            }
            else
            {
                _9945 = (1.05499994754791259765625f * pow(_9809.z, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
            }
            _9808 = dot(float3(_9921, _9933, _9945), float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)) * _9894.w;
        }
        if (draw_flags.z == 3.0f)
        {
            _9807 = true;
        }
        else
        {
            _9807 = draw_flags.z == 4.0f;
        }
        if (_9807)
        {
            _9807 = true;
        }
        else
        {
            _9807 = draw_flags.z == 6.0f;
        }
        if (_9807)
        {
            _9808 = 1.0f - _9808;
        }
        coverage = _9808;
    }
    else
    {
        coverage = 1.0f;
    }
    float4 _3754 = c;
    float3 _3771 = (_3754.xyz * input_lightColor.xyz) + ((_3754.w.xxx - _3754.xyz) * input_darkColor);
    float4 _10248 = _3754;
    _10248.x = _3771.x;
    _10248.y = _3771.y;
    _10248.z = _3771.z;
    float4 _3782 = _10248 * input_lightColor.w;
    c = _3782;
    float4 color = (_3782 * coverage) * float4(draw_tint.xyz * draw_tint.w, draw_tint.w);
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
        float3 _3817 = clamp(color.xyz / color.w.xxx, 0.0f.xxx, 1.0f.xxx);
        float _9959 = _3817.x;
        float _9966;
        if (_9959 <= 0.003130800090730190277099609375f)
        {
            _9966 = 12.9200000762939453125f * _9959;
        }
        else
        {
            _9966 = (1.05499994754791259765625f * pow(_9959, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _9961 = _3817.y;
        float _9978;
        if (_9961 <= 0.003130800090730190277099609375f)
        {
            _9978 = 12.9200000762939453125f * _9961;
        }
        else
        {
            _9978 = (1.05499994754791259765625f * pow(_9961, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float _9963 = _3817.z;
        float _9990;
        if (_9963 <= 0.003130800090730190277099609375f)
        {
            _9990 = 12.9200000762939453125f * _9963;
        }
        else
        {
            _9990 = (1.05499994754791259765625f * pow(_9963, 0.4166666567325592041015625f)) - 0.054999999701976776123046875f;
        }
        float4 _3821 = color;
        float3 _3823 = float3(_9966, _9978, _9990) * _3821.w;
        float4 _10254 = _3821;
        _10254.x = _3823.x;
        _10254.y = _3823.y;
        _10254.z = _3823.z;
        color = _10254;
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
