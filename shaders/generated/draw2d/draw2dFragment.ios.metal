#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

struct _Array_std140_vector_float_4_35
{
    float4 data[35];
};

struct Draw2D_std140
{
    float4x4 transform;
    float4 region;
    float4 tint;
    float4 flags;
    float4 sources;
    float4 target;
    _Array_std140_vector_float_4_35 g;
};

struct draw2dFragment_out
{
    float4 entryPointParam_draw2dFragment [[color(0)]];
};

struct draw2dFragment_in
{
    float2 input_texcoord [[user(locn0)]];
    float2 input_maskcoord [[user(locn1)]];
    float2 input_paintcoord [[user(locn2)]];
    float4 input_lightColor [[user(locn3)]];
    float3 input_darkColor [[user(locn4)]];
};

fragment draw2dFragment_out draw2dFragment(draw2dFragment_in in [[stage_in]], constant Draw2D_std140& draw [[buffer(2)]], texture2d<float> image [[texture(0)]], texture2d<float> maskImage [[texture(1)]], sampler imageSmplr [[sampler(0)]], sampler maskImageSmplr [[sampler(1)]])
{
    bool _9142 = false;
    draw2dFragment_out out = {};
    float2 _3875;
    if (draw.sources.x != 0.0)
    {
        _3875 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
    }
    else
    {
        _3875 = in.input_texcoord;
    }
    float4 _3899 = image.sample(imageSmplr, _3875);
    if (!(draw.flags.y != 0.0))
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
        bool _3938 = draw.g.data[29].x == 3.0;
        bool _3919;
        if (_3938)
        {
            _3919 = true;
        }
        else
        {
            _3919 = draw.g.data[29].x == 4.0;
        }
        if (_3919)
        {
            float2 _4374;
            if (draw.sources.y != 0.0)
            {
                _4374 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
            }
            else
            {
                _4374 = in.input_texcoord;
            }
            bool _4394 = draw.flags.w != 0.0;
            float4 _4395 = maskImage.sample(maskImageSmplr, _4374);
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
                    if (draw.g.data[29].y == 16.0)
                    {
                        _4414 = precise::min(_3899 + _4395, float4(1.0));
                        break;
                    }
                    float3 _4415;
                    if (_3899.w > 0.0)
                    {
                        _4415 = fast::clamp(_3899.xyz / float3(_3899.w), float3(0.0), float3(1.0));
                    }
                    else
                    {
                        _4415 = float3(0.0);
                    }
                    float3 _4416;
                    if (_4395.w > 0.0)
                    {
                        _4416 = fast::clamp(_4395.xyz / float3(_4395.w), float3(0.0), float3(1.0));
                    }
                    else
                    {
                        _4416 = float3(0.0);
                    }
                    float _4512;
                    do
                    {
                        if (draw.g.data[29].y == 1.0)
                        {
                            _4512 = _4416.x * _4415.x;
                            break;
                        }
                        if (draw.g.data[29].y == 2.0)
                        {
                            _4512 = (_4416.x + _4415.x) - (_4416.x * _4415.x);
                            break;
                        }
                        float _4513;
                        if (draw.g.data[29].y == 3.0)
                        {
                            if (_4416.x <= 0.5)
                            {
                                _4513 = (2.0 * _4416.x) * _4415.x;
                            }
                            else
                            {
                                _4513 = 1.0 - ((2.0 * (1.0 - _4416.x)) * (1.0 - _4415.x));
                            }
                            _4512 = _4513;
                            break;
                        }
                        if (draw.g.data[29].y == 4.0)
                        {
                            _4512 = precise::min(_4416.x, _4415.x);
                            break;
                        }
                        if (draw.g.data[29].y == 5.0)
                        {
                            _4512 = precise::max(_4416.x, _4415.x);
                            break;
                        }
                        if (draw.g.data[29].y == 6.0)
                        {
                            if (_4416.x == 0.0)
                            {
                                _4513 = 0.0;
                            }
                            else
                            {
                                if (_4415.x == 1.0)
                                {
                                    _4513 = 1.0;
                                }
                                else
                                {
                                    _4513 = precise::min(1.0, _4416.x / (1.0 - _4415.x));
                                }
                            }
                            _4512 = _4513;
                            break;
                        }
                        if (draw.g.data[29].y == 7.0)
                        {
                            if (_4416.x == 1.0)
                            {
                                _4513 = 1.0;
                            }
                            else
                            {
                                if (_4415.x == 0.0)
                                {
                                    _4513 = 0.0;
                                }
                                else
                                {
                                    _4513 = 1.0 - precise::min(1.0, (1.0 - _4416.x) / _4415.x);
                                }
                            }
                            _4512 = _4513;
                            break;
                        }
                        if (draw.g.data[29].y == 8.0)
                        {
                            if (_4415.x <= 0.5)
                            {
                                _4513 = (2.0 * _4416.x) * _4415.x;
                            }
                            else
                            {
                                _4513 = 1.0 - ((2.0 * (1.0 - _4416.x)) * (1.0 - _4415.x));
                            }
                            _4512 = _4513;
                            break;
                        }
                        if (draw.g.data[29].y == 9.0)
                        {
                            if (_4416.x <= 0.25)
                            {
                                _4513 = ((((16.0 * _4416.x) - 12.0) * _4416.x) + 4.0) * _4416.x;
                            }
                            else
                            {
                                _4513 = sqrt(_4416.x);
                            }
                            if (_4415.x <= 0.5)
                            {
                                _4513 = _4416.x - (((1.0 - (2.0 * _4415.x)) * _4416.x) * (1.0 - _4416.x));
                            }
                            else
                            {
                                _4513 = _4416.x + (((2.0 * _4415.x) - 1.0) * (_4513 - _4416.x));
                            }
                            _4512 = _4513;
                            break;
                        }
                        if (draw.g.data[29].y == 10.0)
                        {
                            _4512 = abs(_4416.x - _4415.x);
                            break;
                        }
                        if (draw.g.data[29].y == 11.0)
                        {
                            _4512 = (_4416.x + _4415.x) - ((2.0 * _4416.x) * _4415.x);
                            break;
                        }
                        _4512 = _4415.x;
                        break;
                    } while(false);
                    float _4641;
                    do
                    {
                        if (draw.g.data[29].y == 1.0)
                        {
                            _4641 = _4416.y * _4415.y;
                            break;
                        }
                        if (draw.g.data[29].y == 2.0)
                        {
                            _4641 = (_4416.y + _4415.y) - (_4416.y * _4415.y);
                            break;
                        }
                        float _4642;
                        if (draw.g.data[29].y == 3.0)
                        {
                            if (_4416.y <= 0.5)
                            {
                                _4642 = (2.0 * _4416.y) * _4415.y;
                            }
                            else
                            {
                                _4642 = 1.0 - ((2.0 * (1.0 - _4416.y)) * (1.0 - _4415.y));
                            }
                            _4641 = _4642;
                            break;
                        }
                        if (draw.g.data[29].y == 4.0)
                        {
                            _4641 = precise::min(_4416.y, _4415.y);
                            break;
                        }
                        if (draw.g.data[29].y == 5.0)
                        {
                            _4641 = precise::max(_4416.y, _4415.y);
                            break;
                        }
                        if (draw.g.data[29].y == 6.0)
                        {
                            if (_4416.y == 0.0)
                            {
                                _4642 = 0.0;
                            }
                            else
                            {
                                if (_4415.y == 1.0)
                                {
                                    _4642 = 1.0;
                                }
                                else
                                {
                                    _4642 = precise::min(1.0, _4416.y / (1.0 - _4415.y));
                                }
                            }
                            _4641 = _4642;
                            break;
                        }
                        if (draw.g.data[29].y == 7.0)
                        {
                            if (_4416.y == 1.0)
                            {
                                _4642 = 1.0;
                            }
                            else
                            {
                                if (_4415.y == 0.0)
                                {
                                    _4642 = 0.0;
                                }
                                else
                                {
                                    _4642 = 1.0 - precise::min(1.0, (1.0 - _4416.y) / _4415.y);
                                }
                            }
                            _4641 = _4642;
                            break;
                        }
                        if (draw.g.data[29].y == 8.0)
                        {
                            if (_4415.y <= 0.5)
                            {
                                _4642 = (2.0 * _4416.y) * _4415.y;
                            }
                            else
                            {
                                _4642 = 1.0 - ((2.0 * (1.0 - _4416.y)) * (1.0 - _4415.y));
                            }
                            _4641 = _4642;
                            break;
                        }
                        if (draw.g.data[29].y == 9.0)
                        {
                            if (_4416.y <= 0.25)
                            {
                                _4642 = ((((16.0 * _4416.y) - 12.0) * _4416.y) + 4.0) * _4416.y;
                            }
                            else
                            {
                                _4642 = sqrt(_4416.y);
                            }
                            if (_4415.y <= 0.5)
                            {
                                _4642 = _4416.y - (((1.0 - (2.0 * _4415.y)) * _4416.y) * (1.0 - _4416.y));
                            }
                            else
                            {
                                _4642 = _4416.y + (((2.0 * _4415.y) - 1.0) * (_4642 - _4416.y));
                            }
                            _4641 = _4642;
                            break;
                        }
                        if (draw.g.data[29].y == 10.0)
                        {
                            _4641 = abs(_4416.y - _4415.y);
                            break;
                        }
                        if (draw.g.data[29].y == 11.0)
                        {
                            _4641 = (_4416.y + _4415.y) - ((2.0 * _4416.y) * _4415.y);
                            break;
                        }
                        _4641 = _4415.y;
                        break;
                    } while(false);
                    float _4770;
                    do
                    {
                        if (draw.g.data[29].y == 1.0)
                        {
                            _4770 = _4416.z * _4415.z;
                            break;
                        }
                        if (draw.g.data[29].y == 2.0)
                        {
                            _4770 = (_4416.z + _4415.z) - (_4416.z * _4415.z);
                            break;
                        }
                        float _4771;
                        if (draw.g.data[29].y == 3.0)
                        {
                            if (_4416.z <= 0.5)
                            {
                                _4771 = (2.0 * _4416.z) * _4415.z;
                            }
                            else
                            {
                                _4771 = 1.0 - ((2.0 * (1.0 - _4416.z)) * (1.0 - _4415.z));
                            }
                            _4770 = _4771;
                            break;
                        }
                        if (draw.g.data[29].y == 4.0)
                        {
                            _4770 = precise::min(_4416.z, _4415.z);
                            break;
                        }
                        if (draw.g.data[29].y == 5.0)
                        {
                            _4770 = precise::max(_4416.z, _4415.z);
                            break;
                        }
                        if (draw.g.data[29].y == 6.0)
                        {
                            if (_4416.z == 0.0)
                            {
                                _4771 = 0.0;
                            }
                            else
                            {
                                if (_4415.z == 1.0)
                                {
                                    _4771 = 1.0;
                                }
                                else
                                {
                                    _4771 = precise::min(1.0, _4416.z / (1.0 - _4415.z));
                                }
                            }
                            _4770 = _4771;
                            break;
                        }
                        if (draw.g.data[29].y == 7.0)
                        {
                            if (_4416.z == 1.0)
                            {
                                _4771 = 1.0;
                            }
                            else
                            {
                                if (_4415.z == 0.0)
                                {
                                    _4771 = 0.0;
                                }
                                else
                                {
                                    _4771 = 1.0 - precise::min(1.0, (1.0 - _4416.z) / _4415.z);
                                }
                            }
                            _4770 = _4771;
                            break;
                        }
                        if (draw.g.data[29].y == 8.0)
                        {
                            if (_4415.z <= 0.5)
                            {
                                _4771 = (2.0 * _4416.z) * _4415.z;
                            }
                            else
                            {
                                _4771 = 1.0 - ((2.0 * (1.0 - _4416.z)) * (1.0 - _4415.z));
                            }
                            _4770 = _4771;
                            break;
                        }
                        if (draw.g.data[29].y == 9.0)
                        {
                            if (_4416.z <= 0.25)
                            {
                                _4771 = ((((16.0 * _4416.z) - 12.0) * _4416.z) + 4.0) * _4416.z;
                            }
                            else
                            {
                                _4771 = sqrt(_4416.z);
                            }
                            if (_4415.z <= 0.5)
                            {
                                _4771 = _4416.z - (((1.0 - (2.0 * _4415.z)) * _4416.z) * (1.0 - _4416.z));
                            }
                            else
                            {
                                _4771 = _4416.z + (((2.0 * _4415.z) - 1.0) * (_4771 - _4416.z));
                            }
                            _4770 = _4771;
                            break;
                        }
                        if (draw.g.data[29].y == 10.0)
                        {
                            _4770 = abs(_4416.z - _4415.z);
                            break;
                        }
                        if (draw.g.data[29].y == 11.0)
                        {
                            _4770 = (_4416.z + _4415.z) - ((2.0 * _4416.z) * _4415.z);
                            break;
                        }
                        _4770 = _4415.z;
                        break;
                    } while(false);
                    float3 _4417;
                    if (draw.g.data[29].y == 12.0)
                    {
                        float _4936 = precise::max(_4415.x, precise::max(_4415.y, _4415.z)) - precise::min(_4415.x, precise::min(_4415.y, _4415.z));
                        float3 _4908;
                        if (_4936 > 0.0)
                        {
                            _4908 = ((_4415 - float3(precise::min(_4415.x, precise::min(_4415.y, _4415.z)))) * (precise::max(_4416.x, precise::max(_4416.y, _4416.z)) - precise::min(_4416.x, precise::min(_4416.y, _4416.z)))) / float3(_4936);
                        }
                        else
                        {
                            _4908 = float3(0.0);
                        }
                        float _4939 = dot(_4416, float3(0.300000011920928955078125, 0.589999973773956298828125, 0.10999999940395355224609375));
                        float3 _4946 = _4908 + float3(_4939 - dot(_4908, float3(0.300000011920928955078125, 0.589999973773956298828125, 0.10999999940395355224609375)));
                        float _4947 = _4946.x;
                        float _4948 = _4946.y;
                        float _4949 = _4946.z;
                        float _4951 = precise::min(_4947, precise::min(_4948, _4949));
                        float _4953 = precise::max(_4947, precise::max(_4948, _4949));
                        float3 _4940;
                        if (_4951 < 0.0)
                        {
                            _4940 = float3(_4939) + (((_4946 - float3(_4939)) * _4939) / float3(_4939 - _4951));
                        }
                        else
                        {
                            _4940 = _4946;
                        }
                        if (_4953 > 1.0)
                        {
                            _4940 = float3(_4939) + (((_4940 - float3(_4939)) * (1.0 - _4939)) / float3(_4953 - _4939));
                        }
                        _4417 = _4940;
                    }
                    else
                    {
                        _4417 = float3(_4512, _4641, _4770);
                    }
                    if (draw.g.data[29].y == 13.0)
                    {
                        float _5021 = precise::max(_4416.x, precise::max(_4416.y, _4416.z)) - precise::min(_4416.x, precise::min(_4416.y, _4416.z));
                        float3 _4993;
                        if (_5021 > 0.0)
                        {
                            _4993 = ((_4416 - float3(precise::min(_4416.x, precise::min(_4416.y, _4416.z)))) * (precise::max(_4415.x, precise::max(_4415.y, _4415.z)) - precise::min(_4415.x, precise::min(_4415.y, _4415.z)))) / float3(_5021);
                        }
                        else
                        {
                            _4993 = float3(0.0);
                        }
                        float _5024 = dot(_4416, float3(0.300000011920928955078125, 0.589999973773956298828125, 0.10999999940395355224609375));
                        float3 _5031 = _4993 + float3(_5024 - dot(_4993, float3(0.300000011920928955078125, 0.589999973773956298828125, 0.10999999940395355224609375)));
                        float _5032 = _5031.x;
                        float _5033 = _5031.y;
                        float _5034 = _5031.z;
                        float _5036 = precise::min(_5032, precise::min(_5033, _5034));
                        float _5038 = precise::max(_5032, precise::max(_5033, _5034));
                        float3 _5025;
                        if (_5036 < 0.0)
                        {
                            _5025 = float3(_5024) + (((_5031 - float3(_5024)) * _5024) / float3(_5024 - _5036));
                        }
                        else
                        {
                            _5025 = _5031;
                        }
                        if (_5038 > 1.0)
                        {
                            _5025 = float3(_5024) + (((_5025 - float3(_5024)) * (1.0 - _5024)) / float3(_5038 - _5024));
                        }
                        _4417 = _5025;
                    }
                    if (draw.g.data[29].y == 14.0)
                    {
                        float _5070 = dot(_4416, float3(0.300000011920928955078125, 0.589999973773956298828125, 0.10999999940395355224609375));
                        float3 _5077 = _4415 + float3(_5070 - dot(_4415, float3(0.300000011920928955078125, 0.589999973773956298828125, 0.10999999940395355224609375)));
                        float _5078 = _5077.x;
                        float _5079 = _5077.y;
                        float _5080 = _5077.z;
                        float _5082 = precise::min(_5078, precise::min(_5079, _5080));
                        float _5084 = precise::max(_5078, precise::max(_5079, _5080));
                        float3 _5071;
                        if (_5082 < 0.0)
                        {
                            _5071 = float3(_5070) + (((_5077 - float3(_5070)) * _5070) / float3(_5070 - _5082));
                        }
                        else
                        {
                            _5071 = _5077;
                        }
                        if (_5084 > 1.0)
                        {
                            _5071 = float3(_5070) + (((_5071 - float3(_5070)) * (1.0 - _5070)) / float3(_5084 - _5070));
                        }
                        _4417 = _5071;
                    }
                    if (draw.g.data[29].y == 15.0)
                    {
                        float _5116 = dot(_4415, float3(0.300000011920928955078125, 0.589999973773956298828125, 0.10999999940395355224609375));
                        float3 _5123 = _4416 + float3(_5116 - dot(_4416, float3(0.300000011920928955078125, 0.589999973773956298828125, 0.10999999940395355224609375)));
                        float _5124 = _5123.x;
                        float _5125 = _5123.y;
                        float _5126 = _5123.z;
                        float _5128 = precise::min(_5124, precise::min(_5125, _5126));
                        float _5130 = precise::max(_5124, precise::max(_5125, _5126));
                        float3 _5117;
                        if (_5128 < 0.0)
                        {
                            _5117 = float3(_5116) + (((_5123 - float3(_5116)) * _5116) / float3(_5116 - _5128));
                        }
                        else
                        {
                            _5117 = _5123;
                        }
                        if (_5130 > 1.0)
                        {
                            _5117 = float3(_5116) + (((_5117 - float3(_5116)) * (1.0 - _5116)) / float3(_5130 - _5116));
                        }
                        _4417 = _5117;
                    }
                    float _4495 = 1.0 - _3899.w;
                    _4414 = float4(((_4395.xyz * _4495) + (_3899.xyz * (1.0 - _4395.w))) + (_4417 * (_3899.w * _4395.w)), _3899.w + (_4395.w * _4495));
                    break;
                } while(false);
                _3918 = _4414;
                break;
            }
            if (_3899.w <= 0.0)
            {
                _3918 = _4395;
                break;
            }
            float2 _3961 = ((_3899.xy * 2.0) / float2(_3899.w)) - float2(1.0);
            float2 _3972 = (in.input_texcoord + (draw.g.data[29].yz * _3961.x)) + (float2(draw.g.data[29].w, draw.g.data[30].x) * _3961.y);
            float2 _5172;
            if (draw.sources.y != 0.0)
            {
                _5172 = float2(_3972.x, 1.0 - _3972.y);
            }
            else
            {
                _5172 = _3972;
            }
            float4 _5187 = maskImage.sample(maskImageSmplr, _5172);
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
            _3918 = mix(_4395, _5187, float4(_3899.w));
            break;
        }
        float3 _3920;
        float _3921;
        int _3922;
        if (draw.g.data[29].x == 1.0)
        {
            if (_3899.w > 0.0)
            {
                _3920 = _3899.xyz / float3(_3899.w);
            }
            else
            {
                _3920 = float3(0.0);
            }
            float4 _3923 = float4(_3920, _3899.w);
            float4 _3924 = float4(0.0);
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
                    float4 _3926 = draw.g.data[30 + (_4009 / 4)];
                    if (_3925 == 4)
                    {
                        _3921 = 1.0;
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
            float4 _4043 = fast::clamp(_4042, float4(0.0), float4(1.0));
            _3924 = _4043;
            float _4045 = _4043.w;
            _3918 = float4(_4043.xyz * _4045, _4045);
            break;
        }
        if (draw.g.data[29].x == 2.0)
        {
            _3919 = draw.g.data[29].y > 0.0;
        }
        else
        {
            _3919 = false;
        }
        if (_3919)
        {
            int _4060 = int(ceil(3.0 * draw.g.data[29].y));
            float2 _4062 = float2(uint2(uint2(image.get_width(), image.get_height())));
            float2 _3927;
            if (draw.g.data[29].z == 1.0)
            {
                _3927 = float2(1.0 / _4062.x, 0.0);
            }
            else
            {
                _3927 = float2(0.0, 1.0 / _4062.y);
            }
            _3922 = -_4060;
            _3921 = 0.0;
            float4 _3928 = float4(0.0);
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
                    float _4089 = exp(((-0.5) * (_4084 / draw.g.data[29].y)) * (_4084 / draw.g.data[29].y));
                    float2 _4092 = in.input_texcoord + (_3927 * _4084);
                    _4094 = _3921 + _4089;
                    float _4095 = _4092.x;
                    if (_4095 < 0.0)
                    {
                        _3919 = true;
                    }
                    else
                    {
                        _3919 = _4092.y < 0.0;
                    }
                    if (_3919)
                    {
                        _3929 = true;
                    }
                    else
                    {
                        _3929 = _4095 > 1.0;
                    }
                    if (_3929)
                    {
                        _3930 = true;
                    }
                    else
                    {
                        _3930 = _4092.y > 1.0;
                    }
                    if (_3930)
                    {
                        break;
                    }
                    if (draw.sources.x != 0.0)
                    {
                        _5224 = float2(_4092.x, 1.0 - _4092.y);
                    }
                    else
                    {
                        _5224 = _4092;
                    }
                    float4 _5248 = image.sample(imageSmplr, _5224);
                    if (!(draw.flags.y != 0.0))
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
            _3918 = _3928 / float4(_3921);
            break;
        }
        if (draw.g.data[29].x == 5.0)
        {
            if (_3899.w <= 0.0)
            {
                _3918 = float4(0.0);
                break;
            }
            float3 _4144 = precise::max(_3899.xyz / float3(_3899.w), float3(0.0)) * draw.g.data[29].y;
            if (draw.g.data[29].z > 1.5)
            {
                _3920 = fast::clamp((_4144 * ((_4144 * 2.5099999904632568359375) + float3(0.02999999932944774627685546875))) / ((_4144 * ((_4144 * 2.4300000667572021484375) + float3(0.589999973773956298828125))) + float3(0.14000000059604644775390625)), float3(0.0), float3(1.0));
            }
            else
            {
                if (draw.g.data[29].z > 0.5)
                {
                    float _4157 = dot(_4144, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
                    _3920 = fast::clamp(_4144 * ((_4157 / (1.0 + (_4157 * 0.550000011920928955078125))) / precise::max(_4157, 9.9999997473787516355514526367188e-06)), float3(0.0), float3(1.0));
                }
                else
                {
                    _3920 = float3(1.0) - (float3(1.0) / (float3(1.0) + _4144));
                }
            }
            _3918 = float4(_3920 * _3899.w, _3899.w);
            break;
        }
        if (draw.g.data[29].x == 6.0)
        {
            float2 _5271 = float2(uint2(uint2(image.get_width(), image.get_height())));
            float2 _5273 = float2(1.0) / _5271;
            float2 _5275 = in.input_texcoord + (float2(-1.0) / _5271);
            float2 _5364;
            if (draw.sources.x != 0.0)
            {
                _5364 = float2(_5275.x, 1.0 - _5275.y);
            }
            else
            {
                _5364 = _5275;
            }
            float4 _5380 = image.sample(imageSmplr, _5364);
            float _5278 = dot(_5380.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625));
            float2 _5280 = in.input_texcoord + (float2(1.0, -1.0) / _5271);
            float2 _5382;
            if (draw.sources.x != 0.0)
            {
                _5382 = float2(_5280.x, 1.0 - _5280.y);
            }
            else
            {
                _5382 = _5280;
            }
            float4 _5398 = image.sample(imageSmplr, _5382);
            float _5283 = dot(_5398.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625));
            float2 _5285 = in.input_texcoord + (float2(-1.0, 1.0) / _5271);
            float2 _5400;
            if (draw.sources.x != 0.0)
            {
                _5400 = float2(_5285.x, 1.0 - _5285.y);
            }
            else
            {
                _5400 = _5285;
            }
            float4 _5416 = image.sample(imageSmplr, _5400);
            float _5288 = dot(_5416.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625));
            float2 _5289 = in.input_texcoord + _5273;
            float2 _5418;
            if (draw.sources.x != 0.0)
            {
                _5418 = float2(_5289.x, 1.0 - _5289.y);
            }
            else
            {
                _5418 = _5289;
            }
            float4 _5434 = image.sample(imageSmplr, _5418);
            float _5292 = dot(_5434.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625));
            float _5294 = dot(_3899.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625));
            float _5303 = _5278 + _5283;
            float _5306 = -(_5303 - (_5288 + _5292));
            float _5309 = (_5278 + _5288) - (_5283 + _5292);
            float2 _5322 = fast::clamp(float2(_5306, _5309) * (1.0 / (precise::min(abs(_5306), abs(_5309)) + precise::max(((_5303 + _5288) + _5292) * 0.03125, 0.0078125))), float2(-8.0), float2(8.0)) * _5273;
            float2 _5324 = in.input_texcoord + (_5322 * (-0.1666666567325592041015625));
            float2 _5436;
            if (draw.sources.x != 0.0)
            {
                _5436 = float2(_5324.x, 1.0 - _5324.y);
            }
            else
            {
                _5436 = _5324;
            }
            float4 _5452 = image.sample(imageSmplr, _5436);
            float2 _5327 = in.input_texcoord + (_5322 * 0.166666686534881591796875);
            float2 _5454;
            if (draw.sources.x != 0.0)
            {
                _5454 = float2(_5327.x, 1.0 - _5327.y);
            }
            else
            {
                _5454 = _5327;
            }
            float4 _5470 = image.sample(imageSmplr, _5454);
            float4 _5330 = (_5452 + _5470) * 0.5;
            float2 _5332 = _5322 * 0.5;
            float2 _5333 = in.input_texcoord - _5332;
            float2 _5472;
            if (draw.sources.x != 0.0)
            {
                _5472 = float2(_5333.x, 1.0 - _5333.y);
            }
            else
            {
                _5472 = _5333;
            }
            float4 _5488 = image.sample(imageSmplr, _5472);
            float2 _5335 = in.input_texcoord + _5332;
            float2 _5490;
            if (draw.sources.x != 0.0)
            {
                _5490 = float2(_5335.x, 1.0 - _5335.y);
            }
            else
            {
                _5490 = _5335;
            }
            float4 _5506 = image.sample(imageSmplr, _5490);
            float4 _5339 = (_5330 * 0.5) + ((_5488 + _5506) * 0.25);
            float _5341 = dot(_5339.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625));
            bool _5266;
            if (_5341 < precise::min(_5294, precise::min(precise::min(_5278, _5283), precise::min(_5288, _5292))))
            {
                _5266 = true;
            }
            else
            {
                _5266 = _5341 > precise::max(_5294, precise::max(precise::max(_5278, _5283), precise::max(_5288, _5292)));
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
        if (draw.g.data[29].x == 7.0)
        {
            if (_3899.w > 0.0)
            {
                _3920 = precise::max(_3899.xyz / float3(_3899.w), float3(0.0));
            }
            else
            {
                _3920 = float3(0.0);
            }
            float _4200 = dot(_3920, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
            float _4203 = _4200 - draw.g.data[29].y;
            float _4206 = fast::clamp(_4203 + draw.g.data[29].z, 0.0, 2.0 * draw.g.data[29].z);
            if (draw.g.data[29].z > 0.0)
            {
                _3921 = (_4206 * _4206) / ((4.0 * draw.g.data[29].z) + 9.9999997473787516355514526367188e-06);
            }
            else
            {
                _3921 = 0.0;
            }
            float _3931;
            if (_4200 > 9.9999997473787516355514526367188e-06)
            {
                _3931 = precise::max(_3921, _4203) / _4200;
            }
            else
            {
                _3931 = 0.0;
            }
            _3918 = float4((_3920 * _3931) * _3899.w, _3899.w);
            break;
        }
        if (draw.g.data[29].x == 8.0)
        {
            float2 _5514;
            if (draw.sources.y != 0.0)
            {
                _5514 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
            }
            else
            {
                _5514 = in.input_texcoord;
            }
            float4 _5535 = maskImage.sample(maskImageSmplr, _5514);
            if (!(draw.flags.w != 0.0))
            {
                float4 _5540 = _5535;
                float3 _5544 = _5540.xyz * _5540.w;
                float4 _10018 = _5540;
                _10018.x = _5544.x;
                _10018.y = _5544.y;
                _10018.z = _5544.z;
                _5535 = _10018;
            }
            float3 _4236 = precise::max(_5535.xyz, float3(0.0)) * draw.g.data[29].y;
            _3918 = float4(_3899.xyz + _4236, precise::max(_3899.w, fast::clamp(precise::max(_4236.x, precise::max(_4236.y, _4236.z)), 0.0, 1.0)));
            break;
        }
        if (draw.g.data[29].x == 9.0)
        {
            float4 _5554;
            do
            {
                bool _5578 = draw.g.data[30].w > 0.5;
                float2 _5580 = float2(uint2(uint2(image.get_width(), image.get_height())));
                int2 _5582 = int2(uint2(uint2(maskImage.get_width(), maskImage.get_height())));
                float2 _5775;
                if (draw.sources.y != 0.0)
                {
                    _5775 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
                }
                else
                {
                    _5775 = in.input_texcoord;
                }
                float _5761 = dot(maskImage.read(uint2(int3(clamp(int2(floor(_5775 * float2(_5582))), int2(0), _5582 - int2(1)), 0).xy), 0).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                float _5743;
                if (_5578)
                {
                    _5743 = draw.g.data[29].w + (_5761 * (draw.g.data[30].x - draw.g.data[29].w));
                }
                else
                {
                    _5743 = (draw.g.data[29].w * draw.g.data[30].x) / precise::max(draw.g.data[30].x - (_5761 * (draw.g.data[30].x - draw.g.data[29].w)), 9.9999999747524270787835121154785e-07);
                }
                float _5793 = _5743 - draw.g.data[29].y;
                float _5796 = fast::clamp(abs(_5793) / draw.g.data[29].z, 0.0, 1.0);
                float _5800 = (_5796 * _5796) * (3.0 - (2.0 * _5796));
                float _5790;
                if (_5793 < 0.0)
                {
                    _5790 = (-_5800) * draw.g.data[30].y;
                }
                else
                {
                    _5790 = _5800 * draw.g.data[30].z;
                }
                float _5585 = abs(_5790);
                float _5586 = precise::max(_5585, draw.g.data[30].y);
                if (_5586 < 0.25)
                {
                    _5554 = _3899;
                    break;
                }
                float _5591 = precise::max(0.00999999977648258209228515625 * _5743, 0.001000000047497451305389404296875);
                int _5555 = 0;
                float4 _5556 = float4(0.0);
                float _5558 = 0.0;
                float _5559 = 0.0;
                float4 _5557 = _3899;
                float _5560 = 1.0;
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
                    float _5605 = sqrt((_5601 + 0.5) * 0.03125) * _5586;
                    float _5606 = _5601 * 2.3999631404876708984375;
                    float2 _5614 = fast::clamp(in.input_texcoord + (float2(cos(_5606), sin(_5606)) * (float2(_5605) / _5580)), float2(0.0), float2(1.0));
                    if (draw.sources.y != 0.0)
                    {
                        _5841 = float2(_5614.x, 1.0 - _5614.y);
                    }
                    else
                    {
                        _5841 = _5614;
                    }
                    float _5827 = dot(maskImage.read(uint2(int3(clamp(int2(floor(_5841 * float2(_5582))), int2(0), _5582 - int2(1)), 0).xy), 0).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                    if (_5578)
                    {
                        _5809 = draw.g.data[29].w + (_5827 * (draw.g.data[30].x - draw.g.data[29].w));
                    }
                    else
                    {
                        _5809 = (draw.g.data[29].w * draw.g.data[30].x) / precise::max(draw.g.data[30].x - (_5827 * (draw.g.data[30].x - draw.g.data[29].w)), 9.9999999747524270787835121154785e-07);
                    }
                    float _5859 = _5809 - draw.g.data[29].y;
                    float _5862 = fast::clamp(abs(_5859) / draw.g.data[29].z, 0.0, 1.0);
                    float _5866 = (_5862 * _5862) * (3.0 - (2.0 * _5862));
                    if (_5859 < 0.0)
                    {
                        _5856 = (-_5866) * draw.g.data[30].y;
                    }
                    else
                    {
                        _5856 = _5866 * draw.g.data[30].z;
                    }
                    float _5617 = abs(_5856);
                    if (draw.sources.x != 0.0)
                    {
                        _5875 = float2(_5614.x, 1.0 - _5614.y);
                    }
                    else
                    {
                        _5875 = _5614;
                    }
                    float4 _5899 = image.sample(imageSmplr, _5875);
                    if (!(draw.flags.y != 0.0))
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
                        if (_5856 < 0.0)
                        {
                            float _5653 = smoothstep(_5605 - 0.5, _5605 + 0.5, _5617);
                            if (_5653 > 0.0)
                            {
                                _5561 = _5556 + (_5899 * _5653);
                                _5562 = _5558 + _5653;
                                _5563 = _5559 + ((_5653 * ((_5586 * _5586) / precise::max(_5617 * _5617, 1.0))) * 0.03125);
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
                            float _5641 = smoothstep(_5605 - 0.5, _5605 + 0.5, _5617);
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
                        float _5627 = smoothstep(_5605 - 0.5, _5605 + 0.5, precise::min(_5617, _5585));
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
                float4 _5692 = _5557 / float4(_5560);
                if (_5558 > 0.0)
                {
                    _5554 = mix(_5692, _5556 / float4(_5558), float4(fast::clamp(_5559, 0.0, 1.0)));
                    break;
                }
                _5554 = _5692;
                break;
            } while(false);
            _3918 = _5554;
            break;
        }
        if (draw.g.data[29].x == 10.0)
        {
            if (draw.g.data[29].z <= 0.0)
            {
                _3919 = true;
            }
            else
            {
                _3919 = _3899.w <= 0.0;
            }
            if (_3919)
            {
                _3918 = _3899;
                break;
            }
            float3 _4270 = fast::clamp(_3899.xyz / float3(_3899.w), float3(0.0), float3(1.0));
            if (draw.g.data[29].w > 0.5)
            {
                float _5919 = _4270.x;
                float _5926;
                if (_5919 <= 0.003130800090730190277099609375)
                {
                    _5926 = 12.9200000762939453125 * _5919;
                }
                else
                {
                    _5926 = (1.05499994754791259765625 * powr(_5919, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _5921 = _4270.y;
                float _5938;
                if (_5921 <= 0.003130800090730190277099609375)
                {
                    _5938 = 12.9200000762939453125 * _5921;
                }
                else
                {
                    _5938 = (1.05499994754791259765625 * powr(_5921, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _5923 = _4270.z;
                float _5950;
                if (_5923 <= 0.003130800090730190277099609375)
                {
                    _5950 = 12.9200000762939453125 * _5923;
                }
                else
                {
                    _5950 = (1.05499994754791259765625 * powr(_5923, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                _3920 = float3(_5926, _5938, _5950);
            }
            else
            {
                _3920 = _4270;
            }
            float _4277 = draw.g.data[29].y - 1.0;
            float _4280 = _3920.z * _4277;
            float _4281 = floor(_4280);
            float _4290 = (0.5 + (_3920.x * _4277)) / (draw.g.data[29].y * draw.g.data[29].y);
            float _4295 = (0.5 + (_3920.y * _4277)) / draw.g.data[29].y;
            float _4297 = (_4281 / draw.g.data[29].y) + _4290;
            float2 _5968;
            if (draw.sources.y != 0.0)
            {
                _5968 = float2(_4297, 1.0 - _4295);
            }
            else
            {
                _5968 = float2(_4297, _4295);
            }
            float4 _5966 = maskImage.sample(maskImageSmplr, _5968);
            float _4302 = (precise::min(_4281 + 1.0, _4277) / draw.g.data[29].y) + _4290;
            float2 _5989;
            if (draw.sources.y != 0.0)
            {
                _5989 = float2(_4302, 1.0 - _4295);
            }
            else
            {
                _5989 = float2(_4302, _4295);
            }
            _3918 = float4(mix(_4270, mix(_5966.xyz, maskImage.sample(maskImageSmplr, _5989).xyz, float3(_4280 - _4281)), float3(draw.g.data[29].z)) * _3899.w, _3899.w);
            break;
        }
        if (draw.g.data[29].x == 11.0)
        {
            if (_3899.w <= 0.0)
            {
                _3918 = _3899;
                break;
            }
            float2 _4321 = (in.input_texcoord - float2(0.5)) * 2.0;
            _4321.x = _4321.x * draw.g.data[29].w;
            _3918 = float4(mix(_3899.xyz / float3(_3899.w), draw.g.data[30].xyz, float3(fast::clamp(smoothstep(1.0 - draw.g.data[29].z, 1.4500000476837158203125, length(_4321)) * draw.g.data[29].y, 0.0, 1.0))) * _3899.w, _3899.w);
            break;
        }
        if (draw.g.data[29].x == 12.0)
        {
            float4 _6011;
            do
            {
                bool _6012;
                if (draw.g.data[30].z <= 0.0)
                {
                    _6012 = true;
                }
                else
                {
                    _6012 = _3899.w <= 0.0;
                }
                if (_6012)
                {
                    _6011 = _3899;
                    break;
                }
                int2 _6037 = int2(uint2(uint2(maskImage.get_width(), maskImage.get_height())));
                float2 _6251;
                if (draw.sources.y != 0.0)
                {
                    _6251 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
                }
                else
                {
                    _6251 = in.input_texcoord;
                }
                float _6250 = dot(maskImage.read(uint2(int3(clamp(int2(floor(_6251 * float2(_6037))), int2(0), _6037 - int2(1)), 0).xy), 0).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                if (_6250 >= 0.99989998340606689453125)
                {
                    _6011 = _3899;
                    break;
                }
                float4x4 _6294 = transpose(float4x4(draw.g.data[1], draw.g.data[2], draw.g.data[3], draw.g.data[4]));
                float4x4 _6322 = transpose(float4x4(draw.g.data[5], draw.g.data[6], draw.g.data[7], draw.g.data[8]));
                float4 _6340 = float4(float2((in.input_texcoord.x * 2.0) - 1.0, 1.0 - (in.input_texcoord.y * 2.0)), _6250, 1.0) * _6322;
                float _6342 = _6340.w;
                float _6329;
                if (_6342 < 0.0)
                {
                    _6329 = -1.0;
                }
                else
                {
                    _6329 = 1.0;
                }
                float3 _6352 = (_6340.xyz / float3(precise::max(abs(_6342), 9.9999999747524270787835121154785e-07))) * _6329;
                float3 _6354;
                do
                {
                    float2 _6363 = float2(1.0) / float2(_6037);
                    float2 _6365 = float2(_6363.x, 0.0);
                    float2 _6366 = in.input_texcoord - _6365;
                    float2 _6439;
                    if (draw.sources.y != 0.0)
                    {
                        _6439 = float2(_6366.x, 1.0 - _6366.y);
                    }
                    else
                    {
                        _6439 = _6366;
                    }
                    float _6438 = dot(maskImage.read(uint2(int3(clamp(int2(floor(_6439 * float2(_6037))), int2(0), _6037 - int2(1)), 0).xy), 0).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                    float2 _6368 = in.input_texcoord + _6365;
                    float2 _6472;
                    if (draw.sources.y != 0.0)
                    {
                        _6472 = float2(_6368.x, 1.0 - _6368.y);
                    }
                    else
                    {
                        _6472 = _6368;
                    }
                    float _6471 = dot(maskImage.read(uint2(int3(clamp(int2(floor(_6472 * float2(_6037))), int2(0), _6037 - int2(1)), 0).xy), 0).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                    float2 _6371 = float2(0.0, _6363.y);
                    float2 _6372 = in.input_texcoord - _6371;
                    float2 _6505;
                    if (draw.sources.y != 0.0)
                    {
                        _6505 = float2(_6372.x, 1.0 - _6372.y);
                    }
                    else
                    {
                        _6505 = _6372;
                    }
                    float _6504 = dot(maskImage.read(uint2(int3(clamp(int2(floor(_6505 * float2(_6037))), int2(0), _6037 - int2(1)), 0).xy), 0).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                    float2 _6374 = in.input_texcoord + _6371;
                    float2 _6538;
                    if (draw.sources.y != 0.0)
                    {
                        _6538 = float2(_6374.x, 1.0 - _6374.y);
                    }
                    else
                    {
                        _6538 = _6374;
                    }
                    float _6537 = dot(maskImage.read(uint2(int3(clamp(int2(floor(_6538 * float2(_6037))), int2(0), _6037 - int2(1)), 0).xy), 0).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                    float4 _6564 = float4(float2((_6366.x * 2.0) - 1.0, 1.0 - (_6366.y * 2.0)), _6438, 1.0) * _6322;
                    float _6566 = _6564.w;
                    float _6553;
                    if (_6566 < 0.0)
                    {
                        _6553 = -1.0;
                    }
                    else
                    {
                        _6553 = 1.0;
                    }
                    float4 _6588 = float4(float2((_6368.x * 2.0) - 1.0, 1.0 - (_6368.y * 2.0)), _6471, 1.0) * _6322;
                    float _6590 = _6588.w;
                    float _6577;
                    if (_6590 < 0.0)
                    {
                        _6577 = -1.0;
                    }
                    else
                    {
                        _6577 = 1.0;
                    }
                    float4 _6612 = float4(float2((_6372.x * 2.0) - 1.0, 1.0 - (_6372.y * 2.0)), _6504, 1.0) * _6322;
                    float _6614 = _6612.w;
                    float _6601;
                    if (_6614 < 0.0)
                    {
                        _6601 = -1.0;
                    }
                    else
                    {
                        _6601 = 1.0;
                    }
                    float4 _6636 = float4(float2((_6374.x * 2.0) - 1.0, 1.0 - (_6374.y * 2.0)), _6537, 1.0) * _6322;
                    float _6638 = _6636.w;
                    float _6625;
                    if (_6638 < 0.0)
                    {
                        _6625 = -1.0;
                    }
                    else
                    {
                        _6625 = 1.0;
                    }
                    float3 _6355;
                    if (abs(_6471 - _6250) < abs(_6438 - _6250))
                    {
                        _6355 = ((_6588.xyz / float3(precise::max(abs(_6590), 9.9999999747524270787835121154785e-07))) * _6577) - _6352;
                    }
                    else
                    {
                        _6355 = _6352 - ((_6564.xyz / float3(precise::max(abs(_6566), 9.9999999747524270787835121154785e-07))) * _6553);
                    }
                    float3 _6356;
                    if (abs(_6537 - _6250) < abs(_6504 - _6250))
                    {
                        _6356 = ((_6636.xyz / float3(precise::max(abs(_6638), 9.9999999747524270787835121154785e-07))) * _6625) - _6352;
                    }
                    else
                    {
                        _6356 = _6352 - ((_6612.xyz / float3(precise::max(abs(_6614), 9.9999999747524270787835121154785e-07))) * _6601);
                    }
                    float3 _6402 = cross(_6356, _6355);
                    float _6403 = dot(_6402, _6402);
                    if (_6403 <= 9.9999999600419720025001879548654e-13)
                    {
                        _6354 = fast::normalize(draw.g.data[9].xyz - _6352);
                        break;
                    }
                    float3 _6410 = _6402 * rsqrt(_6403);
                    float3 _6357;
                    if (dot(_6410, draw.g.data[9].xyz - _6352) < 0.0)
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
                float3 _6057 = fast::normalize(_6352 - draw.g.data[9].xyz);
                float3 _6058 = reflect(_6057, _6354);
                int _6063 = clamp(int(draw.g.data[29].y + 0.5), 1, 64);
                float _6068 = precise::min(draw.g.data[29].z, draw.g.data[29].w / float(_6063));
                float3 _6075 = _6352 + (_6354 * precise::max(_6068 * 0.25, 0.0199999995529651641845703125));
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
                            _6014 = float2(0.0);
                            _6015 = 0.0;
                            _6078_ladder_break = true;
                            break;
                        }
                        if (_6013 > _6063)
                        {
                            _6012 = false;
                            _6014 = float2(0.0);
                            _6015 = 0.0;
                            _6078_ladder_break = true;
                            break;
                        }
                        float _6090 = float(_6013) * _6068;
                        if (_6090 > draw.g.data[29].w)
                        {
                            _6012 = false;
                            _6014 = float2(0.0);
                            _6015 = 0.0;
                            _6078_ladder_break = true;
                            break;
                        }
                        float4 _6097 = float4(_6075 + (_6058 * _6090), 1.0) * _6294;
                        float _6098 = _6097.w;
                        if (_6098 <= 9.9999997473787516355514526367188e-06)
                        {
                            _6012 = false;
                            _6014 = float2(0.0);
                            _6015 = 0.0;
                            _6078_ladder_break = true;
                            break;
                        }
                        float3 _6104 = _6097.xyz / float3(_6098);
                        float _6107 = (_6104.x * 0.5) + 0.5;
                        float _6109 = _6104.y * 0.5;
                        float _6110 = 0.5 - _6109;
                        float2 _6111 = float2(_6107, _6110);
                        if (_6107 < 0.0)
                        {
                            _6012 = true;
                        }
                        else
                        {
                            _6012 = _6107 > 1.0;
                        }
                        if (_6012)
                        {
                            _6016 = true;
                        }
                        else
                        {
                            _6016 = _6110 < 0.0;
                        }
                        if (_6016)
                        {
                            _6017 = true;
                        }
                        else
                        {
                            _6017 = _6110 > 1.0;
                        }
                        if (_6017)
                        {
                            _6018 = true;
                        }
                        else
                        {
                            _6018 = _6104.z < 0.0;
                        }
                        if (_6018)
                        {
                            _6019 = true;
                        }
                        else
                        {
                            _6019 = _6104.z > 1.0;
                        }
                        if (_6019)
                        {
                            _6012 = false;
                            _6014 = float2(0.0);
                            _6015 = 0.0;
                            _6078_ladder_break = true;
                            break;
                        }
                        if (draw.sources.y != 0.0)
                        {
                            _6673 = float2(_6107, _6109 + 0.5);
                        }
                        else
                        {
                            _6673 = _6111;
                        }
                        float _6672 = dot(maskImage.read(uint2(int3(clamp(int2(floor(_6673 * float2(_6037))), int2(0), _6037 - int2(1)), 0).xy), 0).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                        if (_6672 >= 0.99989998340606689453125)
                        {
                            break;
                        }
                        float _6147 = _6104.z - _6672;
                        if (_6147 >= 0.0)
                        {
                            _6020 = _6147 <= draw.g.data[30].x;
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
                if (draw.sources.x != 0.0)
                {
                    _6688 = float2(_6014.x, 1.0 - _6014.y);
                }
                else
                {
                    _6688 = _6014;
                }
                float4 _6712 = image.sample(imageSmplr, _6688);
                if (!(draw.flags.y != 0.0))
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
                if (_6712.w > 0.0)
                {
                    _6021 = _6712.xyz / float3(_6712.w);
                }
                else
                {
                    _6021 = float3(0.0);
                }
                _6011 = float4(mix(_3899.xyz / float3(_3899.w), _6021, float3(fast::clamp(((fast::clamp(precise::min(precise::min(_6014.x, 1.0 - _6014.x), precise::min(_6014.y, 1.0 - _6014.y)) / precise::max(draw.g.data[30].w, 9.9999997473787516355514526367188e-05), 0.0, 1.0) * fast::clamp(1.0 - (_6015 / draw.g.data[29].w), 0.0, 1.0)) * (0.039999999105930328369140625 + (0.959999978542327880859375 * powr(1.0 - fast::clamp(dot(_6354, -_6057), 0.0, 1.0), 4.0)))) * draw.g.data[30].z, 0.0, 1.0))) * _3899.w, _3899.w);
                break;
            } while(false);
            _3918 = _6011;
            break;
        }
        if (draw.g.data[29].x == 13.0)
        {
            float _6756 = fast::clamp(draw.g.data[29].w, 0.0, 1.0);
            float2 _6760 = float2(1.0) / float2(uint2(uint2(image.get_width(), image.get_height())));
            float3 _6730;
            if (_3899.w > 0.0)
            {
                _6730 = _3899.xyz / float3(_3899.w);
            }
            else
            {
                _6730 = float3(0.0);
            }
            float3 _6731 = float3(0.0);
            float3 _6732 = float3(0.0);
            float3 _6733 = float3(0.0);
            float3 _6734 = float3(0.0);
            int _6737 = -1;
            float3 _6735 = float3(0.0);
            float3 _6736 = float3(0.0);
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
                    float2 _6796 = fast::clamp(in.input_texcoord + (float2(float(_6743), float(_6737)) * _6760), float2(0.0), float2(1.0));
                    if (draw.sources.x != 0.0)
                    {
                        _6987 = float2(_6796.x, 1.0 - _6796.y);
                    }
                    else
                    {
                        _6987 = _6796;
                    }
                    float4 _7011 = image.sample(imageSmplr, _6987);
                    if (!(draw.flags.y != 0.0))
                    {
                        float4 _7016 = _7011;
                        float3 _7020 = _7016.xyz * _7016.w;
                        float4 _10039 = _7016;
                        _10039.x = _7020.x;
                        _10039.y = _7020.y;
                        _10039.z = _7020.z;
                        _7011 = _10039;
                    }
                    if (_7011.w > 0.0)
                    {
                        _6744 = _7011.xyz / float3(_7011.w);
                    }
                    else
                    {
                        _6744 = float3(0.0);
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
                    float _7034 = 0.5 * _6744.y;
                    float _7037 = 0.25 * _6744.z;
                    float3 _7045 = float3(((0.25 * _6744.x) + _7034) + _7037, 0.5 * (_6744.x - _6744.z), (((-0.25) * _6744.x) + _7034) - _7037);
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
            float3 _6875 = _6735 * float3(0.111111111938953399658203125);
            float3 _6883 = sqrt(precise::max((_6736 * float3(0.111111111938953399658203125)) - (float3(0.012345679104328155517578125) * (_6735 * _6735)), float3(0.0))) * precise::max(draw.g.data[29].z, 0.25);
            float2 _6888 = in.input_texcoord - draw.g.data[30].xy;
            float _6889 = _6888.x;
            if (_6889 >= 0.0)
            {
                _6739 = _6889 <= 1.0;
            }
            else
            {
                _6739 = false;
            }
            if (_6739)
            {
                _6739 = _6888.y >= 0.0;
            }
            else
            {
                _6739 = false;
            }
            if (_6739)
            {
                _6739 = _6888.y <= 1.0;
            }
            else
            {
                _6739 = false;
            }
            if (_6739)
            {
                float2 _7058;
                if (draw.sources.y != 0.0)
                {
                    _7058 = float2(_6888.x, 1.0 - _6888.y);
                }
                else
                {
                    _7058 = _6888;
                }
                float4 _7079 = maskImage.sample(maskImageSmplr, _7058);
                if (!(draw.flags.w != 0.0))
                {
                    float4 _7084 = _7079;
                    float3 _7088 = _7084.xyz * _7084.w;
                    float4 _10045 = _7084;
                    _10045.x = _7088.x;
                    _10045.y = _7088.y;
                    _10045.z = _7088.z;
                    _7079 = _10045;
                }
                if (_7079.w > 0.0)
                {
                    float3 _6921 = _7079.xyz / float3(_7079.w);
                    float _7099 = _6921.x;
                    float _7102 = 0.5 * _6921.y;
                    float _7104 = _6921.z;
                    float _7105 = 0.25 * _7104;
                    float3 _6923 = fast::clamp(float3(((0.25 * _7099) + _7102) + _7105, 0.5 * (_7099 - _7104), (((-0.25) * _7099) + _7102) - _7105), _6875 - _6883, _6875 + _6883);
                    float _7116 = _6923.x;
                    float _7117 = _6923.z;
                    float _7118 = _7116 - _7117;
                    float _7119 = _6923.y;
                    _6738 = mix(precise::max(float3(_7118 + _7119, _7116 + _7117, _7118 - _7119), float3(0.0)), _6730, float3(fast::clamp(draw.g.data[29].y, 0.00999999977648258209228515625, 1.0)));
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
            if (_6756 > 0.0)
            {
                _6738 = fast::clamp(_6738 + ((_6738 - ((((_6731 + _6732) + _6733) + _6734) * 0.25)) * (_6756 * 1.25)), precise::min(_6730, precise::min(precise::min(_6731, _6732), precise::min(_6733, _6734))), precise::max(_6730, precise::max(precise::max(_6731, _6732), precise::max(_6733, _6734))));
            }
            _3918 = float4(_6738 * _3899.w, _3899.w);
            break;
        }
        if (draw.g.data[29].x == 14.0)
        {
            float4 _7126;
            do
            {
                float _7134 = fast::clamp(draw.g.data[29].y, 0.0, 1.0);
                if (draw.g.data[29].z < 0.5)
                {
                    _7126 = _3899;
                    break;
                }
                float2 _7140 = float2(uint2(uint2(image.get_width(), image.get_height())));
                float2 _7142 = float2(1.0) / _7140;
                float2 _7145 = (in.input_texcoord * _7140) - float2(0.5);
                float2 _7146 = floor(_7145);
                float2 _7147 = _7145 - _7146;
                float2 _7150 = fast::clamp((_7146 + float2(0.5)) * _7142, float2(0.0), float2(1.0));
                float2 _7300;
                if (draw.sources.x != 0.0)
                {
                    _7300 = float2(_7150.x, 1.0 - _7150.y);
                }
                else
                {
                    _7300 = _7150;
                }
                bool _7323 = draw.flags.y != 0.0;
                float4 _7324 = image.sample(imageSmplr, _7300);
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
                float2 _7156 = fast::clamp((_7146 + float2(1.5, 0.5)) * _7142, float2(0.0), float2(1.0));
                float2 _7342;
                if (draw.sources.x != 0.0)
                {
                    _7342 = float2(_7156.x, 1.0 - _7156.y);
                }
                else
                {
                    _7342 = _7156;
                }
                float4 _7360 = image.sample(imageSmplr, _7342);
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
                float2 _7161 = fast::clamp((_7146 + float2(0.5, 1.5)) * _7142, float2(0.0), float2(1.0));
                float2 _7378;
                if (draw.sources.x != 0.0)
                {
                    _7378 = float2(_7161.x, 1.0 - _7161.y);
                }
                else
                {
                    _7378 = _7161;
                }
                float4 _7396 = image.sample(imageSmplr, _7378);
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
                float2 _7166 = fast::clamp((_7146 + float2(1.5)) * _7142, float2(0.0), float2(1.0));
                float2 _7414;
                if (draw.sources.x != 0.0)
                {
                    _7414 = float2(_7166.x, 1.0 - _7166.y);
                }
                else
                {
                    _7414 = _7166;
                }
                float4 _7432 = image.sample(imageSmplr, _7414);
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
                float2 _7171 = fast::clamp((_7146 + float2(0.5, -0.5)) * _7142, float2(0.0), float2(1.0));
                float2 _7450;
                if (draw.sources.x != 0.0)
                {
                    _7450 = float2(_7171.x, 1.0 - _7171.y);
                }
                else
                {
                    _7450 = _7171;
                }
                float4 _7468 = image.sample(imageSmplr, _7450);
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
                float2 _7176 = fast::clamp((_7146 + float2(0.5, 2.5)) * _7142, float2(0.0), float2(1.0));
                float2 _7486;
                if (draw.sources.x != 0.0)
                {
                    _7486 = float2(_7176.x, 1.0 - _7176.y);
                }
                else
                {
                    _7486 = _7176;
                }
                float4 _7504 = image.sample(imageSmplr, _7486);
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
                float2 _7181 = fast::clamp((_7146 + float2(-0.5, 0.5)) * _7142, float2(0.0), float2(1.0));
                float2 _7522;
                if (draw.sources.x != 0.0)
                {
                    _7522 = float2(_7181.x, 1.0 - _7181.y);
                }
                else
                {
                    _7522 = _7181;
                }
                float4 _7540 = image.sample(imageSmplr, _7522);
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
                float2 _7186 = fast::clamp((_7146 + float2(2.5, 0.5)) * _7142, float2(0.0), float2(1.0));
                float2 _7558;
                if (draw.sources.x != 0.0)
                {
                    _7558 = float2(_7186.x, 1.0 - _7186.y);
                }
                else
                {
                    _7558 = _7186;
                }
                float4 _7576 = image.sample(imageSmplr, _7558);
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
                float _7199 = abs(dot(_7360.xyz - _7540.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625))) + abs(dot(_7576.xyz - _7324.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float _7209 = abs(dot(_7396.xyz - _7468.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625))) + abs(dot(_7504.xyz - _7324.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float2 _7127;
                if (_7199 > _7209)
                {
                    _7127 = float2(0.0, 1.0);
                }
                else
                {
                    _7127 = float2(1.0, 0.0);
                }
                float2 _7224 = (_7147 * _7147) * (float2(3.0) - (_7147 * 2.0));
                float4 _7226 = float4(_7224.x);
                float4 _7234 = precise::min(precise::min(_7324, _7360), precise::min(_7396, _7432));
                float4 _7237 = precise::max(precise::max(_7324, _7360), precise::max(_7396, _7432));
                float2 _7240 = (_7127 * _7142) * 0.5;
                float2 _7242 = fast::clamp(in.input_texcoord - _7240, float2(0.0), float2(1.0));
                float2 _7594;
                if (draw.sources.x != 0.0)
                {
                    _7594 = float2(_7242.x, 1.0 - _7242.y);
                }
                else
                {
                    _7594 = _7242;
                }
                float4 _7612 = image.sample(imageSmplr, _7594);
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
                float2 _7246 = fast::clamp(in.input_texcoord + _7240, float2(0.0), float2(1.0));
                float2 _7630;
                if (draw.sources.x != 0.0)
                {
                    _7630 = float2(_7246.x, 1.0 - _7246.y);
                }
                else
                {
                    _7630 = _7246;
                }
                float4 _7648 = image.sample(imageSmplr, _7630);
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
                float4 _7128 = fast::clamp(mix(mix(mix(_7324, _7360, _7226), mix(_7396, _7432, _7226), float4(_7224.y)), (_7612 + _7648) * 0.5, float4(fast::clamp(abs(_7199 - _7209) / precise::max(_7199 + _7209, 9.9999997473787516355514526367188e-05), 0.0, 1.0) * 0.25)), _7234, _7237);
                if (_7134 > 0.0)
                {
                    float4 _7261 = _7128;
                    float3 _7271 = fast::clamp(_7261.xyz + ((_7261.xyz - ((((_7468.xyz + _7504.xyz) + _7540.xyz) + _7576.xyz) * 0.25)) * (_7134 * 0.85000002384185791015625)), _7234.xyz, _7237.xyz);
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
        if (draw.g.data[29].x == 15.0)
        {
            float4 _7667;
            do
            {
                if (_3899.w <= 0.0)
                {
                    _7667 = _3899;
                    break;
                }
                int _7685 = clamp(int(draw.g.data[29].y + 0.5), 0, 8);
                float2 _7693 = float2(in.input_texcoord.x * draw.g.data[29].z, in.input_texcoord.y * draw.g.data[30].w);
                float3 _7668;
                if (draw.g.data[29].w > 0.5)
                {
                    float2 _7841;
                    if (draw.sources.y != 0.0)
                    {
                        _7841 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
                    }
                    else
                    {
                        _7841 = in.input_texcoord;
                    }
                    float3 _7702 = (maskImage.sample(maskImageSmplr, _7841).xyz * 2.0) - float3(1.0);
                    _7668 = fast::normalize(float3(_7702.xy, precise::max(_7702.z, 0.0500000007450580596923828125)));
                }
                else
                {
                    _7668 = float3(0.0, 0.0, 1.0);
                }
                int _7670 = 0;
                float3 _7669 = draw.g.data[30].xyz;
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
                        if (draw.g.data[_7729].w < (-1.5))
                        {
                            _7671 = _7669 + (draw.g.data[_7727].xyz * (draw.g.data[_7727].w * precise::max(dot(_7668, fast::normalize(float3(-draw.g.data[_7729].x, -draw.g.data[_7729].y, precise::max(draw.g.data[_7725].w, 0.00999999977648258209228515625)))), 0.0)));
                        }
                        else
                        {
                            float2 _7735 = draw.g.data[_7725].xy - _7693;
                            float _7736 = length(_7735);
                            if (_7736 >= draw.g.data[_7725].z)
                            {
                                break;
                            }
                            float _7743 = 1.0 - (_7736 / precise::max(draw.g.data[_7725].z, 9.9999997473787516355514526367188e-05));
                            float _7744 = _7743 * _7743;
                            if (draw.g.data[_7729].w <= 1.5)
                            {
                                _7672 = _7736 > 9.9999997473787516355514526367188e-05;
                            }
                            else
                            {
                                _7672 = false;
                            }
                            if (_7672)
                            {
                                float _7764 = fast::clamp((dot((_7693 - draw.g.data[_7725].xy) / float2(_7736), fast::normalize(draw.g.data[_7729].xy)) - draw.g.data[_7729].w) / precise::max(draw.g.data[_7729].z - draw.g.data[_7729].w, 9.9999997473787516355514526367188e-05), 0.0, 1.0);
                                _7673 = _7744 * ((_7764 * _7764) * (3.0 - (2.0 * _7764)));
                            }
                            else
                            {
                                _7673 = _7744;
                            }
                            _7671 = _7669 + (draw.g.data[_7727].xyz * ((draw.g.data[_7727].w * _7673) * precise::max(dot(_7668, fast::normalize(float3(_7735, precise::max(draw.g.data[_7725].w, 0.00999999977648258209228515625)))), 0.0)));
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
                _7667 = float4(((_3899.xyz / float3(_3899.w)) * _7669) * _3899.w, _3899.w);
                break;
            } while(false);
            _3918 = _7667;
            break;
        }
        _3918 = _3899;
        break;
    } while(false);
    c = _3918;
    if (draw.g.data[28].z != 0.0)
    {
        float4 _7881;
        do
        {
            float3 _7887 = float3(in.input_paintcoord, 1.0);
            float2 _7898 = (float2(dot(draw.g.data[25].xyz, _7887), dot(draw.g.data[26].xyz, _7887)) / draw.g.data[24].xy) * draw.g.data[27].xy;
            if (draw.g.data[28].w == 0.0)
            {
                float4 _7957;
                do
                {
                    float2 _7958 = floor(_7898);
                    bool _7959;
                    if (draw.g.data[24].z == 3.0)
                    {
                        if (_7958.x < 0.0)
                        {
                            _7959 = true;
                        }
                        else
                        {
                            _7959 = _7958.x >= draw.g.data[27].x;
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
                        if (draw.g.data[24].w == 3.0)
                        {
                            if (_7958.y < 0.0)
                            {
                                _7959 = true;
                            }
                            else
                            {
                                _7959 = _7958.y >= draw.g.data[27].y;
                            }
                        }
                        else
                        {
                            _7959 = false;
                        }
                    }
                    if (_7959)
                    {
                        _7957 = float4(0.0);
                        break;
                    }
                    float _8093;
                    do
                    {
                        if (draw.g.data[24].z == 1.0)
                        {
                            _8093 = _7958.x - (draw.g.data[27].x * floor(_7958.x / draw.g.data[27].x));
                            break;
                        }
                        if (draw.g.data[24].z == 2.0)
                        {
                            float _8107 = 2.0 * draw.g.data[27].x;
                            float _8111 = _7958.x - (_8107 * floor(_7958.x / _8107));
                            float _8094;
                            if (_8111 < draw.g.data[27].x)
                            {
                                _8094 = _8111;
                            }
                            else
                            {
                                _8094 = (_8107 - 1.0) - _8111;
                            }
                            _8093 = _8094;
                            break;
                        }
                        _8093 = fast::clamp(_7958.x, 0.0, draw.g.data[27].x - 1.0);
                        break;
                    } while(false);
                    float _8125;
                    do
                    {
                        if (draw.g.data[24].w == 1.0)
                        {
                            _8125 = _7958.y - (draw.g.data[27].y * floor(_7958.y / draw.g.data[27].y));
                            break;
                        }
                        if (draw.g.data[24].w == 2.0)
                        {
                            float _8139 = 2.0 * draw.g.data[27].y;
                            float _8143 = _7958.y - (_8139 * floor(_7958.y / _8139));
                            float _8126;
                            if (_8143 < draw.g.data[27].y)
                            {
                                _8126 = _8143;
                            }
                            else
                            {
                                _8126 = (_8139 - 1.0) - _8143;
                            }
                            _8125 = _8126;
                            break;
                        }
                        _8125 = fast::clamp(_7958.y, 0.0, draw.g.data[27].y - 1.0);
                        break;
                    } while(false);
                    _7958 = float2(_8093, _8125) - draw.g.data[27].zw;
                    float2 _8021 = draw.region.zw * draw.g.data[28].xy;
                    bool _8167 = draw.flags.x != 0.0;
                    float2 _7960;
                    if (_8167)
                    {
                        _7960 = _8021.yx;
                    }
                    else
                    {
                        _7960 = _8021;
                    }
                    if (any(_7958 < float2(0.0)))
                    {
                        _7959 = true;
                    }
                    else
                    {
                        _7959 = any(_7958 >= _7960);
                    }
                    if (_7959)
                    {
                        _7957 = float4(0.0);
                        break;
                    }
                    if (_8167)
                    {
                        _7958 = float2((_8021.x - 1.0) - _7958.y, _7958.x);
                    }
                    _7958 += (draw.region.xy * draw.g.data[28].xy);
                    if (draw.sources.x != 0.0)
                    {
                        float2 _8063 = _7958;
                        _8063.y = (draw.g.data[28].y - 1.0) - _8063.y;
                        _7958 = _8063;
                    }
                    float4 _8174 = image.read(uint2(int3(int2(round(_7958)), 0).xy), 0);
                    if (!(draw.flags.y != 0.0))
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
            float2 _7907 = _7898 - float2(0.5);
            float2 _7908 = floor(_7907);
            float2 _7909 = _7907 - _7908;
            float4 _8193;
            do
            {
                float2 _8194 = _7908;
                bool _8195;
                if (draw.g.data[24].z == 3.0)
                {
                    if (_8194.x < 0.0)
                    {
                        _8195 = true;
                    }
                    else
                    {
                        _8195 = _8194.x >= draw.g.data[27].x;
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
                    if (draw.g.data[24].w == 3.0)
                    {
                        if (_8194.y < 0.0)
                        {
                            _8195 = true;
                        }
                        else
                        {
                            _8195 = _8194.y >= draw.g.data[27].y;
                        }
                    }
                    else
                    {
                        _8195 = false;
                    }
                }
                if (_8195)
                {
                    _8193 = float4(0.0);
                    break;
                }
                float _8329;
                do
                {
                    if (draw.g.data[24].z == 1.0)
                    {
                        _8329 = _8194.x - (draw.g.data[27].x * floor(_8194.x / draw.g.data[27].x));
                        break;
                    }
                    if (draw.g.data[24].z == 2.0)
                    {
                        float _8343 = 2.0 * draw.g.data[27].x;
                        float _8347 = _8194.x - (_8343 * floor(_8194.x / _8343));
                        float _8330;
                        if (_8347 < draw.g.data[27].x)
                        {
                            _8330 = _8347;
                        }
                        else
                        {
                            _8330 = (_8343 - 1.0) - _8347;
                        }
                        _8329 = _8330;
                        break;
                    }
                    _8329 = fast::clamp(_8194.x, 0.0, draw.g.data[27].x - 1.0);
                    break;
                } while(false);
                float _8361;
                do
                {
                    if (draw.g.data[24].w == 1.0)
                    {
                        _8361 = _8194.y - (draw.g.data[27].y * floor(_8194.y / draw.g.data[27].y));
                        break;
                    }
                    if (draw.g.data[24].w == 2.0)
                    {
                        float _8375 = 2.0 * draw.g.data[27].y;
                        float _8379 = _8194.y - (_8375 * floor(_8194.y / _8375));
                        float _8362;
                        if (_8379 < draw.g.data[27].y)
                        {
                            _8362 = _8379;
                        }
                        else
                        {
                            _8362 = (_8375 - 1.0) - _8379;
                        }
                        _8361 = _8362;
                        break;
                    }
                    _8361 = fast::clamp(_8194.y, 0.0, draw.g.data[27].y - 1.0);
                    break;
                } while(false);
                _8194 = float2(_8329, _8361) - draw.g.data[27].zw;
                float2 _8257 = draw.region.zw * draw.g.data[28].xy;
                bool _8403 = draw.flags.x != 0.0;
                float2 _8196;
                if (_8403)
                {
                    _8196 = _8257.yx;
                }
                else
                {
                    _8196 = _8257;
                }
                if (any(_8194 < float2(0.0)))
                {
                    _8195 = true;
                }
                else
                {
                    _8195 = any(_8194 >= _8196);
                }
                if (_8195)
                {
                    _8193 = float4(0.0);
                    break;
                }
                if (_8403)
                {
                    _8194 = float2((_8257.x - 1.0) - _8194.y, _8194.x);
                }
                _8194 += (draw.region.xy * draw.g.data[28].xy);
                if (draw.sources.x != 0.0)
                {
                    float2 _8299 = _8194;
                    _8299.y = (draw.g.data[28].y - 1.0) - _8299.y;
                    _8194 = _8299;
                }
                float4 _8410 = image.read(uint2(int3(int2(round(_8194)), 0).xy), 0);
                if (!(draw.flags.y != 0.0))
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
                float2 _8430 = _7908 + float2(1.0, 0.0);
                bool _8431;
                if (draw.g.data[24].z == 3.0)
                {
                    if (_8430.x < 0.0)
                    {
                        _8431 = true;
                    }
                    else
                    {
                        _8431 = _8430.x >= draw.g.data[27].x;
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
                    if (draw.g.data[24].w == 3.0)
                    {
                        if (_8430.y < 0.0)
                        {
                            _8431 = true;
                        }
                        else
                        {
                            _8431 = _8430.y >= draw.g.data[27].y;
                        }
                    }
                    else
                    {
                        _8431 = false;
                    }
                }
                if (_8431)
                {
                    _8429 = float4(0.0);
                    break;
                }
                float _8565;
                do
                {
                    if (draw.g.data[24].z == 1.0)
                    {
                        _8565 = _8430.x - (draw.g.data[27].x * floor(_8430.x / draw.g.data[27].x));
                        break;
                    }
                    if (draw.g.data[24].z == 2.0)
                    {
                        float _8579 = 2.0 * draw.g.data[27].x;
                        float _8583 = _8430.x - (_8579 * floor(_8430.x / _8579));
                        float _8566;
                        if (_8583 < draw.g.data[27].x)
                        {
                            _8566 = _8583;
                        }
                        else
                        {
                            _8566 = (_8579 - 1.0) - _8583;
                        }
                        _8565 = _8566;
                        break;
                    }
                    _8565 = fast::clamp(_8430.x, 0.0, draw.g.data[27].x - 1.0);
                    break;
                } while(false);
                float _8597;
                do
                {
                    if (draw.g.data[24].w == 1.0)
                    {
                        _8597 = _8430.y - (draw.g.data[27].y * floor(_8430.y / draw.g.data[27].y));
                        break;
                    }
                    if (draw.g.data[24].w == 2.0)
                    {
                        float _8611 = 2.0 * draw.g.data[27].y;
                        float _8615 = _8430.y - (_8611 * floor(_8430.y / _8611));
                        float _8598;
                        if (_8615 < draw.g.data[27].y)
                        {
                            _8598 = _8615;
                        }
                        else
                        {
                            _8598 = (_8611 - 1.0) - _8615;
                        }
                        _8597 = _8598;
                        break;
                    }
                    _8597 = fast::clamp(_8430.y, 0.0, draw.g.data[27].y - 1.0);
                    break;
                } while(false);
                _8430 = float2(_8565, _8597) - draw.g.data[27].zw;
                float2 _8493 = draw.region.zw * draw.g.data[28].xy;
                bool _8639 = draw.flags.x != 0.0;
                float2 _8432;
                if (_8639)
                {
                    _8432 = _8493.yx;
                }
                else
                {
                    _8432 = _8493;
                }
                if (any(_8430 < float2(0.0)))
                {
                    _8431 = true;
                }
                else
                {
                    _8431 = any(_8430 >= _8432);
                }
                if (_8431)
                {
                    _8429 = float4(0.0);
                    break;
                }
                if (_8639)
                {
                    _8430 = float2((_8493.x - 1.0) - _8430.y, _8430.x);
                }
                _8430 += (draw.region.xy * draw.g.data[28].xy);
                if (draw.sources.x != 0.0)
                {
                    float2 _8535 = _8430;
                    _8535.y = (draw.g.data[28].y - 1.0) - _8535.y;
                    _8430 = _8535;
                }
                float4 _8646 = image.read(uint2(int3(int2(round(_8430)), 0).xy), 0);
                if (!(draw.flags.y != 0.0))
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
            float4 _7914 = float4(_7909.x);
            float4 _8665;
            do
            {
                float2 _8666 = _7908 + float2(0.0, 1.0);
                bool _8667;
                if (draw.g.data[24].z == 3.0)
                {
                    if (_8666.x < 0.0)
                    {
                        _8667 = true;
                    }
                    else
                    {
                        _8667 = _8666.x >= draw.g.data[27].x;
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
                    if (draw.g.data[24].w == 3.0)
                    {
                        if (_8666.y < 0.0)
                        {
                            _8667 = true;
                        }
                        else
                        {
                            _8667 = _8666.y >= draw.g.data[27].y;
                        }
                    }
                    else
                    {
                        _8667 = false;
                    }
                }
                if (_8667)
                {
                    _8665 = float4(0.0);
                    break;
                }
                float _8801;
                do
                {
                    if (draw.g.data[24].z == 1.0)
                    {
                        _8801 = _8666.x - (draw.g.data[27].x * floor(_8666.x / draw.g.data[27].x));
                        break;
                    }
                    if (draw.g.data[24].z == 2.0)
                    {
                        float _8815 = 2.0 * draw.g.data[27].x;
                        float _8819 = _8666.x - (_8815 * floor(_8666.x / _8815));
                        float _8802;
                        if (_8819 < draw.g.data[27].x)
                        {
                            _8802 = _8819;
                        }
                        else
                        {
                            _8802 = (_8815 - 1.0) - _8819;
                        }
                        _8801 = _8802;
                        break;
                    }
                    _8801 = fast::clamp(_8666.x, 0.0, draw.g.data[27].x - 1.0);
                    break;
                } while(false);
                float _8833;
                do
                {
                    if (draw.g.data[24].w == 1.0)
                    {
                        _8833 = _8666.y - (draw.g.data[27].y * floor(_8666.y / draw.g.data[27].y));
                        break;
                    }
                    if (draw.g.data[24].w == 2.0)
                    {
                        float _8847 = 2.0 * draw.g.data[27].y;
                        float _8851 = _8666.y - (_8847 * floor(_8666.y / _8847));
                        float _8834;
                        if (_8851 < draw.g.data[27].y)
                        {
                            _8834 = _8851;
                        }
                        else
                        {
                            _8834 = (_8847 - 1.0) - _8851;
                        }
                        _8833 = _8834;
                        break;
                    }
                    _8833 = fast::clamp(_8666.y, 0.0, draw.g.data[27].y - 1.0);
                    break;
                } while(false);
                _8666 = float2(_8801, _8833) - draw.g.data[27].zw;
                float2 _8729 = draw.region.zw * draw.g.data[28].xy;
                bool _8875 = draw.flags.x != 0.0;
                float2 _8668;
                if (_8875)
                {
                    _8668 = _8729.yx;
                }
                else
                {
                    _8668 = _8729;
                }
                if (any(_8666 < float2(0.0)))
                {
                    _8667 = true;
                }
                else
                {
                    _8667 = any(_8666 >= _8668);
                }
                if (_8667)
                {
                    _8665 = float4(0.0);
                    break;
                }
                if (_8875)
                {
                    _8666 = float2((_8729.x - 1.0) - _8666.y, _8666.x);
                }
                _8666 += (draw.region.xy * draw.g.data[28].xy);
                if (draw.sources.x != 0.0)
                {
                    float2 _8771 = _8666;
                    _8771.y = (draw.g.data[28].y - 1.0) - _8771.y;
                    _8666 = _8771;
                }
                float4 _8882 = image.read(uint2(int3(int2(round(_8666)), 0).xy), 0);
                if (!(draw.flags.y != 0.0))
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
                float2 _8902 = _7908 + float2(1.0);
                bool _8903;
                if (draw.g.data[24].z == 3.0)
                {
                    if (_8902.x < 0.0)
                    {
                        _8903 = true;
                    }
                    else
                    {
                        _8903 = _8902.x >= draw.g.data[27].x;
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
                    if (draw.g.data[24].w == 3.0)
                    {
                        if (_8902.y < 0.0)
                        {
                            _8903 = true;
                        }
                        else
                        {
                            _8903 = _8902.y >= draw.g.data[27].y;
                        }
                    }
                    else
                    {
                        _8903 = false;
                    }
                }
                if (_8903)
                {
                    _8901 = float4(0.0);
                    break;
                }
                float _9037;
                do
                {
                    if (draw.g.data[24].z == 1.0)
                    {
                        _9037 = _8902.x - (draw.g.data[27].x * floor(_8902.x / draw.g.data[27].x));
                        break;
                    }
                    if (draw.g.data[24].z == 2.0)
                    {
                        float _9051 = 2.0 * draw.g.data[27].x;
                        float _9055 = _8902.x - (_9051 * floor(_8902.x / _9051));
                        float _9038;
                        if (_9055 < draw.g.data[27].x)
                        {
                            _9038 = _9055;
                        }
                        else
                        {
                            _9038 = (_9051 - 1.0) - _9055;
                        }
                        _9037 = _9038;
                        break;
                    }
                    _9037 = fast::clamp(_8902.x, 0.0, draw.g.data[27].x - 1.0);
                    break;
                } while(false);
                float _9069;
                do
                {
                    if (draw.g.data[24].w == 1.0)
                    {
                        _9069 = _8902.y - (draw.g.data[27].y * floor(_8902.y / draw.g.data[27].y));
                        break;
                    }
                    if (draw.g.data[24].w == 2.0)
                    {
                        float _9083 = 2.0 * draw.g.data[27].y;
                        float _9087 = _8902.y - (_9083 * floor(_8902.y / _9083));
                        float _9070;
                        if (_9087 < draw.g.data[27].y)
                        {
                            _9070 = _9087;
                        }
                        else
                        {
                            _9070 = (_9083 - 1.0) - _9087;
                        }
                        _9069 = _9070;
                        break;
                    }
                    _9069 = fast::clamp(_8902.y, 0.0, draw.g.data[27].y - 1.0);
                    break;
                } while(false);
                _8902 = float2(_9037, _9069) - draw.g.data[27].zw;
                float2 _8965 = draw.region.zw * draw.g.data[28].xy;
                bool _9111 = draw.flags.x != 0.0;
                float2 _8904;
                if (_9111)
                {
                    _8904 = _8965.yx;
                }
                else
                {
                    _8904 = _8965;
                }
                if (any(_8902 < float2(0.0)))
                {
                    _8903 = true;
                }
                else
                {
                    _8903 = any(_8902 >= _8904);
                }
                if (_8903)
                {
                    _8901 = float4(0.0);
                    break;
                }
                if (_9111)
                {
                    _8902 = float2((_8965.x - 1.0) - _8902.y, _8902.x);
                }
                _8902 += (draw.region.xy * draw.g.data[28].xy);
                if (draw.sources.x != 0.0)
                {
                    float2 _9007 = _8902;
                    _9007.y = (draw.g.data[28].y - 1.0) - _9007.y;
                    _8902 = _9007;
                }
                float4 _9118 = image.read(uint2(int3(int2(round(_8902)), 0).xy), 0);
                if (!(draw.flags.y != 0.0))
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
            _7881 = mix(mix(_8193, _8429, _7914), mix(_8665, _8901, _7914), float4(_7909.y));
            break;
        } while(false);
        c = _7881;
    }
    if (draw.g.data[0].x != 0.0)
    {
        _9142 = false;
        float4 _9143;
        do
        {
            float3 _9155 = float3(in.input_paintcoord, 1.0);
            float2 _9160 = float2(dot(draw.g.data[2].xyz, _9155), dot(draw.g.data[3].xyz, _9155));
            float2 _9164 = draw.g.data[1].zw - draw.g.data[1].xy;
            float _9144;
            if (draw.g.data[0].x == 1.0)
            {
                _9144 = dot(_9160 - draw.g.data[1].xy, _9164) / dot(_9164, _9164);
            }
            else
            {
                _9144 = length(_9160 - draw.g.data[1].xy) / draw.g.data[1].z;
            }
            if (draw.g.data[0].x == 3.0)
            {
                float2 _9183 = float2(draw.g.data[2].w, draw.g.data[3].w);
                float2 _9184 = draw.g.data[1].xy - _9183;
                float2 _9185 = _9160 - _9183;
                float _9188 = draw.g.data[1].z - draw.g.data[1].w;
                float _9194 = precise::max(precise::max(length(_9184), length(_9185)), precise::max(draw.g.data[1].w, abs(_9188)));
                float2 _9196 = _9184 / float2(_9194);
                float2 _9198 = _9185 / float2(_9194);
                float _9199 = draw.g.data[1].w / _9194;
                float _9200 = _9188 / _9194;
                float _9203 = dot(_9196, _9196) - (_9200 * _9200);
                float _9206 = dot(_9198, _9196) + (_9199 * _9200);
                float _9207 = (-2.0) * _9206;
                float _9210 = dot(_9198, _9198) - (_9199 * _9199);
                if (abs(_9203) < 9.9999999747524270787835121154785e-07)
                {
                    if (abs(_9207) < 9.9999999747524270787835121154785e-07)
                    {
                        if (abs(_9210) > 9.9999999747524270787835121154785e-07)
                        {
                            _9142 = true;
                            _9143 = float4(0.0);
                            break;
                        }
                        _9144 = 0.0;
                    }
                    else
                    {
                        _9144 = (-_9210) / _9207;
                    }
                    if ((_9199 + (_9144 * _9200)) < 0.0)
                    {
                        _9142 = true;
                        _9143 = float4(0.0);
                        break;
                    }
                }
                else
                {
                    float _9217 = (4.0 * (_9206 * _9206)) - ((4.0 * _9203) * _9210);
                    if (_9217 < 0.0)
                    {
                        _9142 = true;
                        _9143 = float4(0.0);
                        break;
                    }
                    if (_9207 >= 0.0)
                    {
                        _9144 = sqrt(_9217);
                    }
                    else
                    {
                        _9144 = -sqrt(_9217);
                    }
                    float _9228 = _9144;
                    float _9230 = (-0.5) * (_9207 + _9228);
                    float _9231 = _9230 / _9203;
                    if (_9230 == 0.0)
                    {
                        _9144 = _9231;
                    }
                    else
                    {
                        _9144 = _9210 / _9230;
                    }
                    bool _9239 = (_9199 + (_9231 * _9200)) >= 0.0;
                    bool _9243 = (_9199 + (_9144 * _9200)) >= 0.0;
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
                        _9143 = float4(0.0);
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
                        _9144 = precise::max(_9231, _9144);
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
            if (draw.g.data[0].y == 1.0)
            {
                _9144 -= floor(_9144);
            }
            if (draw.g.data[0].y == 2.0)
            {
                _9144 = 1.0 - abs((_9144 - (2.0 * floor(_9144 * 0.5))) - 1.0);
            }
            int _9304 = int(draw.g.data[0].z);
            float4 _9395 = draw.g.data[4];
            if (draw.g.data[0].w == 0.0)
            {
                float4 _9400 = _9395;
                float3 _9404 = _9400.xyz * _9400.w;
                float4 _10157 = _9400;
                _10157.x = _9404.x;
                _10157.y = _9404.y;
                _10157.z = _9404.z;
                _9395 = _10157;
            }
            if (draw.g.data[0].w == 2.0)
            {
                float _9434;
                if (_9395.x <= 0.003130800090730190277099609375)
                {
                    _9434 = 12.9200000762939453125 * _9395.x;
                }
                else
                {
                    _9434 = (1.05499994754791259765625 * powr(_9395.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _9446;
                if (_9395.y <= 0.003130800090730190277099609375)
                {
                    _9446 = 12.9200000762939453125 * _9395.y;
                }
                else
                {
                    _9446 = (1.05499994754791259765625 * powr(_9395.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _9458;
                if (_9395.z <= 0.003130800090730190277099609375)
                {
                    _9458 = 12.9200000762939453125 * _9395.z;
                }
                else
                {
                    _9458 = (1.05499994754791259765625 * powr(_9395.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float3 _9433 = float3(_9434, _9446, _9458);
                float4 _10162 = _9395;
                _10162.x = _9433.x;
                _10162.y = _9433.y;
                _10162.z = _9433.z;
                _9395 = _10162;
            }
            if (_9144 < draw.g.data[20].x)
            {
                float4 _9476 = _9395;
                if (draw.g.data[0].w == 2.0)
                {
                    float _9513;
                    if (_9476.x <= 0.040449999272823333740234375)
                    {
                        _9513 = _9476.x * 0.077399380505084991455078125;
                    }
                    else
                    {
                        _9513 = powr((_9476.x + 0.054999999701976776123046875) * 0.947867333889007568359375, 2.400000095367431640625);
                    }
                    float _9525;
                    if (_9476.y <= 0.040449999272823333740234375)
                    {
                        _9525 = _9476.y * 0.077399380505084991455078125;
                    }
                    else
                    {
                        _9525 = powr((_9476.y + 0.054999999701976776123046875) * 0.947867333889007568359375, 2.400000095367431640625);
                    }
                    float _9537;
                    if (_9476.z <= 0.040449999272823333740234375)
                    {
                        _9537 = _9476.z * 0.077399380505084991455078125;
                    }
                    else
                    {
                        _9537 = powr((_9476.z + 0.054999999701976776123046875) * 0.947867333889007568359375, 2.400000095367431640625);
                    }
                    float4 _10168 = _9476;
                    _10168.x = _9513;
                    _10168.y = _9525;
                    _10168.z = _9537;
                    _9476 = _10168;
                }
                if (draw.g.data[0].w != 0.0)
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
            float _9146 = draw.g.data[20].x;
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
                float4 _9149 = draw.g.data[20 + (_9148 / 4)];
                int _9332 = _9148 - 4 * (_9148 / 4);
                float4 _9561 = draw.g.data[4 + _9148];
                if (draw.g.data[0].w == 0.0)
                {
                    float4 _9566 = _9561;
                    float3 _9570 = _9566.xyz * _9566.w;
                    float4 _10181 = _9566;
                    _10181.x = _9570.x;
                    _10181.y = _9570.y;
                    _10181.z = _9570.z;
                    _9561 = _10181;
                }
                if (draw.g.data[0].w == 2.0)
                {
                    if (_9561.x <= 0.003130800090730190277099609375)
                    {
                        _9600 = 12.9200000762939453125 * _9561.x;
                    }
                    else
                    {
                        _9600 = (1.05499994754791259765625 * powr(_9561.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                    }
                    if (_9561.y <= 0.003130800090730190277099609375)
                    {
                        _9612 = 12.9200000762939453125 * _9561.y;
                    }
                    else
                    {
                        _9612 = (1.05499994754791259765625 * powr(_9561.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                    }
                    if (_9561.z <= 0.003130800090730190277099609375)
                    {
                        _9624 = 12.9200000762939453125 * _9561.z;
                    }
                    else
                    {
                        _9624 = (1.05499994754791259765625 * powr(_9561.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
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
                    float4 _9636 = mix(_9147, _9561, float4((_9144 - _9146) / (_9149[_9332] - _9146)));
                    if (draw.g.data[0].w == 2.0)
                    {
                        if (_9636.x <= 0.040449999272823333740234375)
                        {
                            _9673 = _9636.x * 0.077399380505084991455078125;
                        }
                        else
                        {
                            _9673 = powr((_9636.x + 0.054999999701976776123046875) * 0.947867333889007568359375, 2.400000095367431640625);
                        }
                        if (_9636.y <= 0.040449999272823333740234375)
                        {
                            _9685 = _9636.y * 0.077399380505084991455078125;
                        }
                        else
                        {
                            _9685 = powr((_9636.y + 0.054999999701976776123046875) * 0.947867333889007568359375, 2.400000095367431640625);
                        }
                        if (_9636.z <= 0.040449999272823333740234375)
                        {
                            _9697 = _9636.z * 0.077399380505084991455078125;
                        }
                        else
                        {
                            _9697 = powr((_9636.z + 0.054999999701976776123046875) * 0.947867333889007568359375, 2.400000095367431640625);
                        }
                        float4 _10192 = _9636;
                        _10192.x = _9673;
                        _10192.y = _9685;
                        _10192.z = _9697;
                        _9636 = _10192;
                    }
                    if (draw.g.data[0].w != 0.0)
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
            if (draw.g.data[0].w == 2.0)
            {
                float _9746;
                if (_9709.x <= 0.040449999272823333740234375)
                {
                    _9746 = _9709.x * 0.077399380505084991455078125;
                }
                else
                {
                    _9746 = powr((_9709.x + 0.054999999701976776123046875) * 0.947867333889007568359375, 2.400000095367431640625);
                }
                float _9758;
                if (_9709.y <= 0.040449999272823333740234375)
                {
                    _9758 = _9709.y * 0.077399380505084991455078125;
                }
                else
                {
                    _9758 = powr((_9709.y + 0.054999999701976776123046875) * 0.947867333889007568359375, 2.400000095367431640625);
                }
                float _9770;
                if (_9709.z <= 0.040449999272823333740234375)
                {
                    _9770 = _9709.z * 0.077399380505084991455078125;
                }
                else
                {
                    _9770 = powr((_9709.z + 0.054999999701976776123046875) * 0.947867333889007568359375, 2.400000095367431640625);
                }
                float4 _10204 = _9709;
                _10204.x = _9746;
                _10204.y = _9758;
                _10204.z = _9770;
                _9709 = _10204;
            }
            if (draw.g.data[0].w != 0.0)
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
    if (draw.flags.z != 0.0)
    {
        float2 _9848;
        if (draw.sources.y != 0.0)
        {
            _9848 = float2(in.input_maskcoord.x, 1.0 - in.input_maskcoord.y);
        }
        else
        {
            _9848 = in.input_maskcoord;
        }
        float4 _9869 = maskImage.sample(maskImageSmplr, _9848);
        if (!(draw.flags.w != 0.0))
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
        if (draw.flags.z == 2.0)
        {
            _9782 = true;
        }
        else
        {
            _9782 = draw.flags.z == 4.0;
        }
        float _9783;
        if (_9782)
        {
            _9783 = dot(_9869.xyz, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
        }
        else
        {
            _9783 = _9869.w;
        }
        if (draw.flags.z == 5.0)
        {
            _9782 = true;
        }
        else
        {
            _9782 = draw.flags.z == 6.0;
        }
        if (_9782)
        {
            float3 _9784;
            if (_9869.w > 0.0)
            {
                _9784 = fast::clamp(_9869.xyz / float3(_9869.w), float3(0.0), float3(1.0));
            }
            else
            {
                _9784 = float3(0.0);
            }
            float _9896;
            if (_9784.x <= 0.003130800090730190277099609375)
            {
                _9896 = 12.9200000762939453125 * _9784.x;
            }
            else
            {
                _9896 = (1.05499994754791259765625 * powr(_9784.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _9908;
            if (_9784.y <= 0.003130800090730190277099609375)
            {
                _9908 = 12.9200000762939453125 * _9784.y;
            }
            else
            {
                _9908 = (1.05499994754791259765625 * powr(_9784.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _9920;
            if (_9784.z <= 0.003130800090730190277099609375)
            {
                _9920 = 12.9200000762939453125 * _9784.z;
            }
            else
            {
                _9920 = (1.05499994754791259765625 * powr(_9784.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            _9783 = dot(float3(_9896, _9908, _9920), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _9869.w;
        }
        if (draw.flags.z == 3.0)
        {
            _9782 = true;
        }
        else
        {
            _9782 = draw.flags.z == 4.0;
        }
        if (_9782)
        {
            _9782 = true;
        }
        else
        {
            _9782 = draw.flags.z == 6.0;
        }
        if (_9782)
        {
            _9783 = 1.0 - _9783;
        }
        coverage = _9783;
    }
    else
    {
        coverage = 1.0;
    }
    float4 _3729 = c;
    float3 _3746 = (_3729.xyz * in.input_lightColor.xyz) + ((float3(_3729.w) - _3729.xyz) * in.input_darkColor);
    float4 _10223 = _3729;
    _10223.x = _3746.x;
    _10223.y = _3746.y;
    _10223.z = _3746.z;
    float4 _3757 = _10223 * in.input_lightColor.w;
    c = _3757;
    float4 color = (_3757 * coverage) * float4(draw.tint.xyz * draw.tint.w, draw.tint.w);
    bool _14;
    if (draw.sources.w != 0.0)
    {
        _14 = color.w > 0.0;
    }
    else
    {
        _14 = false;
    }
    if (_14)
    {
        float3 _3792 = fast::clamp(color.xyz / float3(color.w), float3(0.0), float3(1.0));
        float _9934 = _3792.x;
        float _9941;
        if (_9934 <= 0.003130800090730190277099609375)
        {
            _9941 = 12.9200000762939453125 * _9934;
        }
        else
        {
            _9941 = (1.05499994754791259765625 * powr(_9934, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _9936 = _3792.y;
        float _9953;
        if (_9936 <= 0.003130800090730190277099609375)
        {
            _9953 = 12.9200000762939453125 * _9936;
        }
        else
        {
            _9953 = (1.05499994754791259765625 * powr(_9936, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _9938 = _3792.z;
        float _9965;
        if (_9938 <= 0.003130800090730190277099609375)
        {
            _9965 = 12.9200000762939453125 * _9938;
        }
        else
        {
            _9965 = (1.05499994754791259765625 * powr(_9938, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float4 _3796 = color;
        float3 _3798 = float3(_9941, _9953, _9965) * _3796.w;
        float4 _10229 = _3796;
        _10229.x = _3798.x;
        _10229.y = _3798.y;
        _10229.z = _3798.z;
        color = _10229;
    }
    out.entryPointParam_draw2dFragment = color;
    return out;
}

