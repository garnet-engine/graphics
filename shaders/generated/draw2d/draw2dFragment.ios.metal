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
    bool _6010 = false;
    draw2dFragment_out out = {};
    float2 _2623;
    if (draw.sources.x != 0.0)
    {
        _2623 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
    }
    else
    {
        _2623 = in.input_texcoord;
    }
    float4 _2647 = image.sample(imageSmplr, _2623);
    if (!(draw.flags.y != 0.0))
    {
        float4 _2652 = _2647;
        float3 _2656 = _2652.xyz * _2652.w;
        float4 _6854 = _2652;
        _6854.x = _2656.x;
        _6854.y = _2656.y;
        _6854.z = _2656.z;
        _2647 = _6854;
    }
    float4 c = _2647;
    float4 _2666;
    do
    {
        bool _2686 = draw.g.data[29].x == 3.0;
        bool _2667;
        if (_2686)
        {
            _2667 = true;
        }
        else
        {
            _2667 = draw.g.data[29].x == 4.0;
        }
        if (_2667)
        {
            float2 _3106;
            if (draw.sources.y != 0.0)
            {
                _3106 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
            }
            else
            {
                _3106 = in.input_texcoord;
            }
            bool _3126 = draw.flags.w != 0.0;
            float4 _3127 = maskImage.sample(maskImageSmplr, _3106);
            if (!_3126)
            {
                float4 _3132 = _3127;
                float3 _3136 = _3132.xyz * _3132.w;
                float4 _6860 = _3132;
                _6860.x = _3136.x;
                _6860.y = _3136.y;
                _6860.z = _3136.z;
                _3127 = _6860;
            }
            if (_2686)
            {
                float4 _3146;
                do
                {
                    if (draw.g.data[29].y == 16.0)
                    {
                        _3146 = precise::min(_2647 + _3127, float4(1.0));
                        break;
                    }
                    float3 _3147;
                    if (_2647.w > 0.0)
                    {
                        _3147 = fast::clamp(_2647.xyz / float3(_2647.w), float3(0.0), float3(1.0));
                    }
                    else
                    {
                        _3147 = float3(0.0);
                    }
                    float3 _3148;
                    if (_3127.w > 0.0)
                    {
                        _3148 = fast::clamp(_3127.xyz / float3(_3127.w), float3(0.0), float3(1.0));
                    }
                    else
                    {
                        _3148 = float3(0.0);
                    }
                    float _3244;
                    do
                    {
                        if (draw.g.data[29].y == 1.0)
                        {
                            _3244 = _3148.x * _3147.x;
                            break;
                        }
                        if (draw.g.data[29].y == 2.0)
                        {
                            _3244 = (_3148.x + _3147.x) - (_3148.x * _3147.x);
                            break;
                        }
                        float _3245;
                        if (draw.g.data[29].y == 3.0)
                        {
                            if (_3148.x <= 0.5)
                            {
                                _3245 = (2.0 * _3148.x) * _3147.x;
                            }
                            else
                            {
                                _3245 = 1.0 - ((2.0 * (1.0 - _3148.x)) * (1.0 - _3147.x));
                            }
                            _3244 = _3245;
                            break;
                        }
                        if (draw.g.data[29].y == 4.0)
                        {
                            _3244 = precise::min(_3148.x, _3147.x);
                            break;
                        }
                        if (draw.g.data[29].y == 5.0)
                        {
                            _3244 = precise::max(_3148.x, _3147.x);
                            break;
                        }
                        if (draw.g.data[29].y == 6.0)
                        {
                            if (_3148.x == 0.0)
                            {
                                _3245 = 0.0;
                            }
                            else
                            {
                                if (_3147.x == 1.0)
                                {
                                    _3245 = 1.0;
                                }
                                else
                                {
                                    _3245 = precise::min(1.0, _3148.x / (1.0 - _3147.x));
                                }
                            }
                            _3244 = _3245;
                            break;
                        }
                        if (draw.g.data[29].y == 7.0)
                        {
                            if (_3148.x == 1.0)
                            {
                                _3245 = 1.0;
                            }
                            else
                            {
                                if (_3147.x == 0.0)
                                {
                                    _3245 = 0.0;
                                }
                                else
                                {
                                    _3245 = 1.0 - precise::min(1.0, (1.0 - _3148.x) / _3147.x);
                                }
                            }
                            _3244 = _3245;
                            break;
                        }
                        if (draw.g.data[29].y == 8.0)
                        {
                            if (_3147.x <= 0.5)
                            {
                                _3245 = (2.0 * _3148.x) * _3147.x;
                            }
                            else
                            {
                                _3245 = 1.0 - ((2.0 * (1.0 - _3148.x)) * (1.0 - _3147.x));
                            }
                            _3244 = _3245;
                            break;
                        }
                        if (draw.g.data[29].y == 9.0)
                        {
                            if (_3148.x <= 0.25)
                            {
                                _3245 = ((((16.0 * _3148.x) - 12.0) * _3148.x) + 4.0) * _3148.x;
                            }
                            else
                            {
                                _3245 = sqrt(_3148.x);
                            }
                            if (_3147.x <= 0.5)
                            {
                                _3245 = _3148.x - (((1.0 - (2.0 * _3147.x)) * _3148.x) * (1.0 - _3148.x));
                            }
                            else
                            {
                                _3245 = _3148.x + (((2.0 * _3147.x) - 1.0) * (_3245 - _3148.x));
                            }
                            _3244 = _3245;
                            break;
                        }
                        if (draw.g.data[29].y == 10.0)
                        {
                            _3244 = abs(_3148.x - _3147.x);
                            break;
                        }
                        if (draw.g.data[29].y == 11.0)
                        {
                            _3244 = (_3148.x + _3147.x) - ((2.0 * _3148.x) * _3147.x);
                            break;
                        }
                        _3244 = _3147.x;
                        break;
                    } while(false);
                    float _3373;
                    do
                    {
                        if (draw.g.data[29].y == 1.0)
                        {
                            _3373 = _3148.y * _3147.y;
                            break;
                        }
                        if (draw.g.data[29].y == 2.0)
                        {
                            _3373 = (_3148.y + _3147.y) - (_3148.y * _3147.y);
                            break;
                        }
                        float _3374;
                        if (draw.g.data[29].y == 3.0)
                        {
                            if (_3148.y <= 0.5)
                            {
                                _3374 = (2.0 * _3148.y) * _3147.y;
                            }
                            else
                            {
                                _3374 = 1.0 - ((2.0 * (1.0 - _3148.y)) * (1.0 - _3147.y));
                            }
                            _3373 = _3374;
                            break;
                        }
                        if (draw.g.data[29].y == 4.0)
                        {
                            _3373 = precise::min(_3148.y, _3147.y);
                            break;
                        }
                        if (draw.g.data[29].y == 5.0)
                        {
                            _3373 = precise::max(_3148.y, _3147.y);
                            break;
                        }
                        if (draw.g.data[29].y == 6.0)
                        {
                            if (_3148.y == 0.0)
                            {
                                _3374 = 0.0;
                            }
                            else
                            {
                                if (_3147.y == 1.0)
                                {
                                    _3374 = 1.0;
                                }
                                else
                                {
                                    _3374 = precise::min(1.0, _3148.y / (1.0 - _3147.y));
                                }
                            }
                            _3373 = _3374;
                            break;
                        }
                        if (draw.g.data[29].y == 7.0)
                        {
                            if (_3148.y == 1.0)
                            {
                                _3374 = 1.0;
                            }
                            else
                            {
                                if (_3147.y == 0.0)
                                {
                                    _3374 = 0.0;
                                }
                                else
                                {
                                    _3374 = 1.0 - precise::min(1.0, (1.0 - _3148.y) / _3147.y);
                                }
                            }
                            _3373 = _3374;
                            break;
                        }
                        if (draw.g.data[29].y == 8.0)
                        {
                            if (_3147.y <= 0.5)
                            {
                                _3374 = (2.0 * _3148.y) * _3147.y;
                            }
                            else
                            {
                                _3374 = 1.0 - ((2.0 * (1.0 - _3148.y)) * (1.0 - _3147.y));
                            }
                            _3373 = _3374;
                            break;
                        }
                        if (draw.g.data[29].y == 9.0)
                        {
                            if (_3148.y <= 0.25)
                            {
                                _3374 = ((((16.0 * _3148.y) - 12.0) * _3148.y) + 4.0) * _3148.y;
                            }
                            else
                            {
                                _3374 = sqrt(_3148.y);
                            }
                            if (_3147.y <= 0.5)
                            {
                                _3374 = _3148.y - (((1.0 - (2.0 * _3147.y)) * _3148.y) * (1.0 - _3148.y));
                            }
                            else
                            {
                                _3374 = _3148.y + (((2.0 * _3147.y) - 1.0) * (_3374 - _3148.y));
                            }
                            _3373 = _3374;
                            break;
                        }
                        if (draw.g.data[29].y == 10.0)
                        {
                            _3373 = abs(_3148.y - _3147.y);
                            break;
                        }
                        if (draw.g.data[29].y == 11.0)
                        {
                            _3373 = (_3148.y + _3147.y) - ((2.0 * _3148.y) * _3147.y);
                            break;
                        }
                        _3373 = _3147.y;
                        break;
                    } while(false);
                    float _3502;
                    do
                    {
                        if (draw.g.data[29].y == 1.0)
                        {
                            _3502 = _3148.z * _3147.z;
                            break;
                        }
                        if (draw.g.data[29].y == 2.0)
                        {
                            _3502 = (_3148.z + _3147.z) - (_3148.z * _3147.z);
                            break;
                        }
                        float _3503;
                        if (draw.g.data[29].y == 3.0)
                        {
                            if (_3148.z <= 0.5)
                            {
                                _3503 = (2.0 * _3148.z) * _3147.z;
                            }
                            else
                            {
                                _3503 = 1.0 - ((2.0 * (1.0 - _3148.z)) * (1.0 - _3147.z));
                            }
                            _3502 = _3503;
                            break;
                        }
                        if (draw.g.data[29].y == 4.0)
                        {
                            _3502 = precise::min(_3148.z, _3147.z);
                            break;
                        }
                        if (draw.g.data[29].y == 5.0)
                        {
                            _3502 = precise::max(_3148.z, _3147.z);
                            break;
                        }
                        if (draw.g.data[29].y == 6.0)
                        {
                            if (_3148.z == 0.0)
                            {
                                _3503 = 0.0;
                            }
                            else
                            {
                                if (_3147.z == 1.0)
                                {
                                    _3503 = 1.0;
                                }
                                else
                                {
                                    _3503 = precise::min(1.0, _3148.z / (1.0 - _3147.z));
                                }
                            }
                            _3502 = _3503;
                            break;
                        }
                        if (draw.g.data[29].y == 7.0)
                        {
                            if (_3148.z == 1.0)
                            {
                                _3503 = 1.0;
                            }
                            else
                            {
                                if (_3147.z == 0.0)
                                {
                                    _3503 = 0.0;
                                }
                                else
                                {
                                    _3503 = 1.0 - precise::min(1.0, (1.0 - _3148.z) / _3147.z);
                                }
                            }
                            _3502 = _3503;
                            break;
                        }
                        if (draw.g.data[29].y == 8.0)
                        {
                            if (_3147.z <= 0.5)
                            {
                                _3503 = (2.0 * _3148.z) * _3147.z;
                            }
                            else
                            {
                                _3503 = 1.0 - ((2.0 * (1.0 - _3148.z)) * (1.0 - _3147.z));
                            }
                            _3502 = _3503;
                            break;
                        }
                        if (draw.g.data[29].y == 9.0)
                        {
                            if (_3148.z <= 0.25)
                            {
                                _3503 = ((((16.0 * _3148.z) - 12.0) * _3148.z) + 4.0) * _3148.z;
                            }
                            else
                            {
                                _3503 = sqrt(_3148.z);
                            }
                            if (_3147.z <= 0.5)
                            {
                                _3503 = _3148.z - (((1.0 - (2.0 * _3147.z)) * _3148.z) * (1.0 - _3148.z));
                            }
                            else
                            {
                                _3503 = _3148.z + (((2.0 * _3147.z) - 1.0) * (_3503 - _3148.z));
                            }
                            _3502 = _3503;
                            break;
                        }
                        if (draw.g.data[29].y == 10.0)
                        {
                            _3502 = abs(_3148.z - _3147.z);
                            break;
                        }
                        if (draw.g.data[29].y == 11.0)
                        {
                            _3502 = (_3148.z + _3147.z) - ((2.0 * _3148.z) * _3147.z);
                            break;
                        }
                        _3502 = _3147.z;
                        break;
                    } while(false);
                    float3 _3149;
                    if (draw.g.data[29].y == 12.0)
                    {
                        float _3668 = precise::max(_3147.x, precise::max(_3147.y, _3147.z)) - precise::min(_3147.x, precise::min(_3147.y, _3147.z));
                        float3 _3640;
                        if (_3668 > 0.0)
                        {
                            _3640 = ((_3147 - float3(precise::min(_3147.x, precise::min(_3147.y, _3147.z)))) * (precise::max(_3148.x, precise::max(_3148.y, _3148.z)) - precise::min(_3148.x, precise::min(_3148.y, _3148.z)))) / float3(_3668);
                        }
                        else
                        {
                            _3640 = float3(0.0);
                        }
                        float _3671 = dot(_3148, float3(0.300000011920928955078125, 0.589999973773956298828125, 0.10999999940395355224609375));
                        float3 _3678 = _3640 + float3(_3671 - dot(_3640, float3(0.300000011920928955078125, 0.589999973773956298828125, 0.10999999940395355224609375)));
                        float _3679 = _3678.x;
                        float _3680 = _3678.y;
                        float _3681 = _3678.z;
                        float _3683 = precise::min(_3679, precise::min(_3680, _3681));
                        float _3685 = precise::max(_3679, precise::max(_3680, _3681));
                        float3 _3672;
                        if (_3683 < 0.0)
                        {
                            _3672 = float3(_3671) + (((_3678 - float3(_3671)) * _3671) / float3(_3671 - _3683));
                        }
                        else
                        {
                            _3672 = _3678;
                        }
                        if (_3685 > 1.0)
                        {
                            _3672 = float3(_3671) + (((_3672 - float3(_3671)) * (1.0 - _3671)) / float3(_3685 - _3671));
                        }
                        _3149 = _3672;
                    }
                    else
                    {
                        _3149 = float3(_3244, _3373, _3502);
                    }
                    if (draw.g.data[29].y == 13.0)
                    {
                        float _3753 = precise::max(_3148.x, precise::max(_3148.y, _3148.z)) - precise::min(_3148.x, precise::min(_3148.y, _3148.z));
                        float3 _3725;
                        if (_3753 > 0.0)
                        {
                            _3725 = ((_3148 - float3(precise::min(_3148.x, precise::min(_3148.y, _3148.z)))) * (precise::max(_3147.x, precise::max(_3147.y, _3147.z)) - precise::min(_3147.x, precise::min(_3147.y, _3147.z)))) / float3(_3753);
                        }
                        else
                        {
                            _3725 = float3(0.0);
                        }
                        float _3756 = dot(_3148, float3(0.300000011920928955078125, 0.589999973773956298828125, 0.10999999940395355224609375));
                        float3 _3763 = _3725 + float3(_3756 - dot(_3725, float3(0.300000011920928955078125, 0.589999973773956298828125, 0.10999999940395355224609375)));
                        float _3764 = _3763.x;
                        float _3765 = _3763.y;
                        float _3766 = _3763.z;
                        float _3768 = precise::min(_3764, precise::min(_3765, _3766));
                        float _3770 = precise::max(_3764, precise::max(_3765, _3766));
                        float3 _3757;
                        if (_3768 < 0.0)
                        {
                            _3757 = float3(_3756) + (((_3763 - float3(_3756)) * _3756) / float3(_3756 - _3768));
                        }
                        else
                        {
                            _3757 = _3763;
                        }
                        if (_3770 > 1.0)
                        {
                            _3757 = float3(_3756) + (((_3757 - float3(_3756)) * (1.0 - _3756)) / float3(_3770 - _3756));
                        }
                        _3149 = _3757;
                    }
                    if (draw.g.data[29].y == 14.0)
                    {
                        float _3802 = dot(_3148, float3(0.300000011920928955078125, 0.589999973773956298828125, 0.10999999940395355224609375));
                        float3 _3809 = _3147 + float3(_3802 - dot(_3147, float3(0.300000011920928955078125, 0.589999973773956298828125, 0.10999999940395355224609375)));
                        float _3810 = _3809.x;
                        float _3811 = _3809.y;
                        float _3812 = _3809.z;
                        float _3814 = precise::min(_3810, precise::min(_3811, _3812));
                        float _3816 = precise::max(_3810, precise::max(_3811, _3812));
                        float3 _3803;
                        if (_3814 < 0.0)
                        {
                            _3803 = float3(_3802) + (((_3809 - float3(_3802)) * _3802) / float3(_3802 - _3814));
                        }
                        else
                        {
                            _3803 = _3809;
                        }
                        if (_3816 > 1.0)
                        {
                            _3803 = float3(_3802) + (((_3803 - float3(_3802)) * (1.0 - _3802)) / float3(_3816 - _3802));
                        }
                        _3149 = _3803;
                    }
                    if (draw.g.data[29].y == 15.0)
                    {
                        float _3848 = dot(_3147, float3(0.300000011920928955078125, 0.589999973773956298828125, 0.10999999940395355224609375));
                        float3 _3855 = _3148 + float3(_3848 - dot(_3148, float3(0.300000011920928955078125, 0.589999973773956298828125, 0.10999999940395355224609375)));
                        float _3856 = _3855.x;
                        float _3857 = _3855.y;
                        float _3858 = _3855.z;
                        float _3860 = precise::min(_3856, precise::min(_3857, _3858));
                        float _3862 = precise::max(_3856, precise::max(_3857, _3858));
                        float3 _3849;
                        if (_3860 < 0.0)
                        {
                            _3849 = float3(_3848) + (((_3855 - float3(_3848)) * _3848) / float3(_3848 - _3860));
                        }
                        else
                        {
                            _3849 = _3855;
                        }
                        if (_3862 > 1.0)
                        {
                            _3849 = float3(_3848) + (((_3849 - float3(_3848)) * (1.0 - _3848)) / float3(_3862 - _3848));
                        }
                        _3149 = _3849;
                    }
                    float _3227 = 1.0 - _2647.w;
                    _3146 = float4(((_3127.xyz * _3227) + (_2647.xyz * (1.0 - _3127.w))) + (_3149 * (_2647.w * _3127.w)), _2647.w + (_3127.w * _3227));
                    break;
                } while(false);
                _2666 = _3146;
                break;
            }
            if (_2647.w <= 0.0)
            {
                _2666 = _3127;
                break;
            }
            float2 _2709 = ((_2647.xy * 2.0) / float2(_2647.w)) - float2(1.0);
            float2 _2720 = (in.input_texcoord + (draw.g.data[29].yz * _2709.x)) + (float2(draw.g.data[29].w, draw.g.data[30].x) * _2709.y);
            float2 _3904;
            if (draw.sources.y != 0.0)
            {
                _3904 = float2(_2720.x, 1.0 - _2720.y);
            }
            else
            {
                _3904 = _2720;
            }
            float4 _3919 = maskImage.sample(maskImageSmplr, _3904);
            if (!_3126)
            {
                float4 _3924 = _3919;
                float3 _3928 = _3924.xyz * _3924.w;
                float4 _6866 = _3924;
                _6866.x = _3928.x;
                _6866.y = _3928.y;
                _6866.z = _3928.z;
                _3919 = _6866;
            }
            _2666 = mix(_3127, _3919, float4(_2647.w));
            break;
        }
        float3 _2668;
        float _2669;
        int _2670;
        if (draw.g.data[29].x == 1.0)
        {
            if (_2647.w > 0.0)
            {
                _2668 = _2647.xyz / float3(_2647.w);
            }
            else
            {
                _2668 = float3(0.0);
            }
            float4 _2671 = float4(_2668, _2647.w);
            float4 _2672 = float4(0.0);
            _2670 = 0;
            for (;;)
            {
                if (!(_2670 < 4))
                {
                    break;
                }
                int _2673 = 0;
                for (;;)
                {
                    if (!(_2673 < 5))
                    {
                        break;
                    }
                    int _2757 = (_2670 * 5) + _2673;
                    float4 _2674 = draw.g.data[30 + (_2757 / 4)];
                    if (_2673 == 4)
                    {
                        _2669 = 1.0;
                    }
                    else
                    {
                        _2669 = _2671[_2673];
                    }
                    _2672[_2670] += (_2674[_2757 - 4 * (_2757 / 4)] * _2669);
                    _2673++;
                    continue;
                }
                _2670++;
                continue;
            }
            float4 _2790 = _2672;
            float4 _2791 = fast::clamp(_2790, float4(0.0), float4(1.0));
            _2672 = _2791;
            float _2793 = _2791.w;
            _2666 = float4(_2791.xyz * _2793, _2793);
            break;
        }
        if (draw.g.data[29].x == 2.0)
        {
            _2667 = draw.g.data[29].y > 0.0;
        }
        else
        {
            _2667 = false;
        }
        if (_2667)
        {
            int _2808 = int(ceil(3.0 * draw.g.data[29].y));
            float2 _2810 = float2(uint2(uint2(image.get_width(), image.get_height())));
            float2 _2675;
            if (draw.g.data[29].z == 1.0)
            {
                _2675 = float2(1.0 / _2810.x, 0.0);
            }
            else
            {
                _2675 = float2(0.0, 1.0 / _2810.y);
            }
            _2670 = -_2808;
            _2669 = 0.0;
            float4 _2676 = float4(0.0);
            bool _2677;
            bool _2678;
            float2 _3956;
            for (;;)
            {
                float _2842;
                bool _2825_ladder_break = false;
                do
                {
                    if (!(_2670 <= _2808))
                    {
                        _2825_ladder_break = true;
                        break;
                    }
                    float _2832 = float(_2670);
                    float _2837 = exp(((-0.5) * (_2832 / draw.g.data[29].y)) * (_2832 / draw.g.data[29].y));
                    float2 _2840 = in.input_texcoord + (_2675 * _2832);
                    _2842 = _2669 + _2837;
                    float _2843 = _2840.x;
                    if (_2843 < 0.0)
                    {
                        _2667 = true;
                    }
                    else
                    {
                        _2667 = _2840.y < 0.0;
                    }
                    if (_2667)
                    {
                        _2677 = true;
                    }
                    else
                    {
                        _2677 = _2843 > 1.0;
                    }
                    if (_2677)
                    {
                        _2678 = true;
                    }
                    else
                    {
                        _2678 = _2840.y > 1.0;
                    }
                    if (_2678)
                    {
                        break;
                    }
                    if (draw.sources.x != 0.0)
                    {
                        _3956 = float2(_2840.x, 1.0 - _2840.y);
                    }
                    else
                    {
                        _3956 = _2840;
                    }
                    float4 _3980 = image.sample(imageSmplr, _3956);
                    if (!(draw.flags.y != 0.0))
                    {
                        float4 _3985 = _3980;
                        float3 _3989 = _3985.xyz * _3985.w;
                        float4 _6872 = _3985;
                        _6872.x = _3989.x;
                        _6872.y = _3989.y;
                        _6872.z = _3989.z;
                        _3980 = _6872;
                    }
                    _2676 += (_3980 * _2837);
                    break;
                } while(false);
                if (_2825_ladder_break)
                {
                    break;
                }
                _2670++;
                _2669 = _2842;
                continue;
            }
            _2666 = _2676 / float4(_2669);
            break;
        }
        if (draw.g.data[29].x == 5.0)
        {
            if (_2647.w <= 0.0)
            {
                _2666 = float4(0.0);
                break;
            }
            float3 _2892 = precise::max(_2647.xyz / float3(_2647.w), float3(0.0)) * draw.g.data[29].y;
            if (draw.g.data[29].z > 1.5)
            {
                _2668 = fast::clamp((_2892 * ((_2892 * 2.5099999904632568359375) + float3(0.02999999932944774627685546875))) / ((_2892 * ((_2892 * 2.4300000667572021484375) + float3(0.589999973773956298828125))) + float3(0.14000000059604644775390625)), float3(0.0), float3(1.0));
            }
            else
            {
                if (draw.g.data[29].z > 0.5)
                {
                    float _2905 = dot(_2892, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
                    _2668 = fast::clamp(_2892 * ((_2905 / (1.0 + (_2905 * 0.550000011920928955078125))) / precise::max(_2905, 9.9999997473787516355514526367188e-06)), float3(0.0), float3(1.0));
                }
                else
                {
                    _2668 = float3(1.0) - (float3(1.0) / (float3(1.0) + _2892));
                }
            }
            _2666 = float4(_2668 * _2647.w, _2647.w);
            break;
        }
        if (draw.g.data[29].x == 6.0)
        {
            float2 _4003 = float2(uint2(uint2(image.get_width(), image.get_height())));
            float2 _4005 = float2(1.0) / _4003;
            float2 _4007 = in.input_texcoord + (float2(-1.0) / _4003);
            float2 _4096;
            if (draw.sources.x != 0.0)
            {
                _4096 = float2(_4007.x, 1.0 - _4007.y);
            }
            else
            {
                _4096 = _4007;
            }
            float4 _4112 = image.sample(imageSmplr, _4096);
            float _4010 = dot(_4112.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625));
            float2 _4012 = in.input_texcoord + (float2(1.0, -1.0) / _4003);
            float2 _4114;
            if (draw.sources.x != 0.0)
            {
                _4114 = float2(_4012.x, 1.0 - _4012.y);
            }
            else
            {
                _4114 = _4012;
            }
            float4 _4130 = image.sample(imageSmplr, _4114);
            float _4015 = dot(_4130.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625));
            float2 _4017 = in.input_texcoord + (float2(-1.0, 1.0) / _4003);
            float2 _4132;
            if (draw.sources.x != 0.0)
            {
                _4132 = float2(_4017.x, 1.0 - _4017.y);
            }
            else
            {
                _4132 = _4017;
            }
            float4 _4148 = image.sample(imageSmplr, _4132);
            float _4020 = dot(_4148.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625));
            float2 _4021 = in.input_texcoord + _4005;
            float2 _4150;
            if (draw.sources.x != 0.0)
            {
                _4150 = float2(_4021.x, 1.0 - _4021.y);
            }
            else
            {
                _4150 = _4021;
            }
            float4 _4166 = image.sample(imageSmplr, _4150);
            float _4024 = dot(_4166.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625));
            float _4026 = dot(_2647.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625));
            float _4035 = _4010 + _4015;
            float _4038 = -(_4035 - (_4020 + _4024));
            float _4041 = (_4010 + _4020) - (_4015 + _4024);
            float2 _4054 = fast::clamp(float2(_4038, _4041) * (1.0 / (precise::min(abs(_4038), abs(_4041)) + precise::max(((_4035 + _4020) + _4024) * 0.03125, 0.0078125))), float2(-8.0), float2(8.0)) * _4005;
            float2 _4056 = in.input_texcoord + (_4054 * (-0.1666666567325592041015625));
            float2 _4168;
            if (draw.sources.x != 0.0)
            {
                _4168 = float2(_4056.x, 1.0 - _4056.y);
            }
            else
            {
                _4168 = _4056;
            }
            float4 _4184 = image.sample(imageSmplr, _4168);
            float2 _4059 = in.input_texcoord + (_4054 * 0.166666686534881591796875);
            float2 _4186;
            if (draw.sources.x != 0.0)
            {
                _4186 = float2(_4059.x, 1.0 - _4059.y);
            }
            else
            {
                _4186 = _4059;
            }
            float4 _4202 = image.sample(imageSmplr, _4186);
            float4 _4062 = (_4184 + _4202) * 0.5;
            float2 _4064 = _4054 * 0.5;
            float2 _4065 = in.input_texcoord - _4064;
            float2 _4204;
            if (draw.sources.x != 0.0)
            {
                _4204 = float2(_4065.x, 1.0 - _4065.y);
            }
            else
            {
                _4204 = _4065;
            }
            float4 _4220 = image.sample(imageSmplr, _4204);
            float2 _4067 = in.input_texcoord + _4064;
            float2 _4222;
            if (draw.sources.x != 0.0)
            {
                _4222 = float2(_4067.x, 1.0 - _4067.y);
            }
            else
            {
                _4222 = _4067;
            }
            float4 _4238 = image.sample(imageSmplr, _4222);
            float4 _4071 = (_4062 * 0.5) + ((_4220 + _4238) * 0.25);
            float _4073 = dot(_4071.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625));
            bool _3998;
            if (_4073 < precise::min(_4026, precise::min(precise::min(_4010, _4015), precise::min(_4020, _4024))))
            {
                _3998 = true;
            }
            else
            {
                _3998 = _4073 > precise::max(_4026, precise::max(precise::max(_4010, _4015), precise::max(_4020, _4024)));
            }
            float4 _3999;
            if (_3998)
            {
                _3999 = _4062;
            }
            else
            {
                _3999 = _4071;
            }
            _2666 = _3999;
            break;
        }
        if (draw.g.data[29].x == 7.0)
        {
            if (_2647.w > 0.0)
            {
                _2668 = precise::max(_2647.xyz / float3(_2647.w), float3(0.0));
            }
            else
            {
                _2668 = float3(0.0);
            }
            float _2948 = dot(_2668, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
            float _2951 = _2948 - draw.g.data[29].y;
            float _2954 = fast::clamp(_2951 + draw.g.data[29].z, 0.0, 2.0 * draw.g.data[29].z);
            if (draw.g.data[29].z > 0.0)
            {
                _2669 = (_2954 * _2954) / ((4.0 * draw.g.data[29].z) + 9.9999997473787516355514526367188e-06);
            }
            else
            {
                _2669 = 0.0;
            }
            float _2679;
            if (_2948 > 9.9999997473787516355514526367188e-06)
            {
                _2679 = precise::max(_2669, _2951) / _2948;
            }
            else
            {
                _2679 = 0.0;
            }
            _2666 = float4((_2668 * _2679) * _2647.w, _2647.w);
            break;
        }
        if (draw.g.data[29].x == 8.0)
        {
            float2 _4246;
            if (draw.sources.y != 0.0)
            {
                _4246 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
            }
            else
            {
                _4246 = in.input_texcoord;
            }
            float4 _4267 = maskImage.sample(maskImageSmplr, _4246);
            if (!(draw.flags.w != 0.0))
            {
                float4 _4272 = _4267;
                float3 _4276 = _4272.xyz * _4272.w;
                float4 _6878 = _4272;
                _6878.x = _4276.x;
                _6878.y = _4276.y;
                _6878.z = _4276.z;
                _4267 = _6878;
            }
            float3 _2984 = precise::max(_4267.xyz, float3(0.0)) * draw.g.data[29].y;
            _2666 = float4(_2647.xyz + _2984, precise::max(_2647.w, fast::clamp(precise::max(_2984.x, precise::max(_2984.y, _2984.z)), 0.0, 1.0)));
            break;
        }
        if (draw.g.data[29].x == 9.0)
        {
            float4 _4286;
            do
            {
                bool _4310 = draw.g.data[30].w > 0.5;
                float2 _4312 = float2(uint2(uint2(image.get_width(), image.get_height())));
                int2 _4314 = int2(uint2(uint2(maskImage.get_width(), maskImage.get_height())));
                float2 _4507;
                if (draw.sources.y != 0.0)
                {
                    _4507 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
                }
                else
                {
                    _4507 = in.input_texcoord;
                }
                float _4493 = dot(maskImage.read(uint2(int3(clamp(int2(floor(_4507 * float2(_4314))), int2(0), _4314 - int2(1)), 0).xy), 0).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                float _4475;
                if (_4310)
                {
                    _4475 = draw.g.data[29].w + (_4493 * (draw.g.data[30].x - draw.g.data[29].w));
                }
                else
                {
                    _4475 = (draw.g.data[29].w * draw.g.data[30].x) / precise::max(draw.g.data[30].x - (_4493 * (draw.g.data[30].x - draw.g.data[29].w)), 9.9999999747524270787835121154785e-07);
                }
                float _4525 = _4475 - draw.g.data[29].y;
                float _4528 = fast::clamp(abs(_4525) / draw.g.data[29].z, 0.0, 1.0);
                float _4532 = (_4528 * _4528) * (3.0 - (2.0 * _4528));
                float _4522;
                if (_4525 < 0.0)
                {
                    _4522 = (-_4532) * draw.g.data[30].y;
                }
                else
                {
                    _4522 = _4532 * draw.g.data[30].z;
                }
                float _4317 = abs(_4522);
                float _4318 = precise::max(_4317, draw.g.data[30].y);
                if (_4318 < 0.25)
                {
                    _4286 = _2647;
                    break;
                }
                float _4323 = precise::max(0.00999999977648258209228515625 * _4475, 0.001000000047497451305389404296875);
                int _4287 = 0;
                float4 _4288 = float4(0.0);
                float _4290 = 0.0;
                float _4291 = 0.0;
                float4 _4289 = _2647;
                float _4292 = 1.0;
                float4 _4293;
                float _4294;
                float _4295;
                float4 _4296;
                float _4297;
                float _4541;
                float2 _4573;
                float _4588;
                float2 _4607;
                for (;;)
                {
                    if (!(_4287 < 32))
                    {
                        break;
                    }
                    float _4333 = float(_4287);
                    float _4337 = sqrt((_4333 + 0.5) * 0.03125) * _4318;
                    float _4338 = _4333 * 2.3999631404876708984375;
                    float2 _4346 = fast::clamp(in.input_texcoord + (float2(cos(_4338), sin(_4338)) * (float2(_4337) / _4312)), float2(0.0), float2(1.0));
                    if (draw.sources.y != 0.0)
                    {
                        _4573 = float2(_4346.x, 1.0 - _4346.y);
                    }
                    else
                    {
                        _4573 = _4346;
                    }
                    float _4559 = dot(maskImage.read(uint2(int3(clamp(int2(floor(_4573 * float2(_4314))), int2(0), _4314 - int2(1)), 0).xy), 0).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                    if (_4310)
                    {
                        _4541 = draw.g.data[29].w + (_4559 * (draw.g.data[30].x - draw.g.data[29].w));
                    }
                    else
                    {
                        _4541 = (draw.g.data[29].w * draw.g.data[30].x) / precise::max(draw.g.data[30].x - (_4559 * (draw.g.data[30].x - draw.g.data[29].w)), 9.9999999747524270787835121154785e-07);
                    }
                    float _4591 = _4541 - draw.g.data[29].y;
                    float _4594 = fast::clamp(abs(_4591) / draw.g.data[29].z, 0.0, 1.0);
                    float _4598 = (_4594 * _4594) * (3.0 - (2.0 * _4594));
                    if (_4591 < 0.0)
                    {
                        _4588 = (-_4598) * draw.g.data[30].y;
                    }
                    else
                    {
                        _4588 = _4598 * draw.g.data[30].z;
                    }
                    float _4349 = abs(_4588);
                    if (draw.sources.x != 0.0)
                    {
                        _4607 = float2(_4346.x, 1.0 - _4346.y);
                    }
                    else
                    {
                        _4607 = _4346;
                    }
                    float4 _4631 = image.sample(imageSmplr, _4607);
                    if (!(draw.flags.y != 0.0))
                    {
                        float4 _4636 = _4631;
                        float3 _4640 = _4636.xyz * _4636.w;
                        float4 _6884 = _4636;
                        _6884.x = _4640.x;
                        _6884.y = _4640.y;
                        _6884.z = _4640.z;
                        _4631 = _6884;
                    }
                    if (_4541 < (_4475 - _4323))
                    {
                        if (_4588 < 0.0)
                        {
                            float _4385 = smoothstep(_4337 - 0.5, _4337 + 0.5, _4349);
                            if (_4385 > 0.0)
                            {
                                _4293 = _4288 + (_4631 * _4385);
                                _4294 = _4290 + _4385;
                                _4295 = _4291 + ((_4385 * ((_4318 * _4318) / precise::max(_4349 * _4349, 1.0))) * 0.03125);
                            }
                            else
                            {
                                _4293 = _4288;
                                _4294 = _4290;
                                _4295 = _4291;
                            }
                            _4296 = _4289;
                            _4297 = _4292;
                        }
                        else
                        {
                            float _4373 = smoothstep(_4337 - 0.5, _4337 + 0.5, _4349);
                            _4293 = _4288;
                            _4294 = _4290;
                            _4295 = _4291;
                            _4296 = _4289 + (_4631 * _4373);
                            _4297 = _4292 + _4373;
                        }
                        _4289 = _4296;
                        _4292 = _4297;
                    }
                    else
                    {
                        float _4359 = smoothstep(_4337 - 0.5, _4337 + 0.5, precise::min(_4349, _4317));
                        _4293 = _4288;
                        _4294 = _4290;
                        _4295 = _4291;
                        _4289 += (_4631 * _4359);
                        _4292 += _4359;
                    }
                    _4287++;
                    _4288 = _4293;
                    _4290 = _4294;
                    _4291 = _4295;
                    continue;
                }
                float4 _4424 = _4289 / float4(_4292);
                if (_4290 > 0.0)
                {
                    _4286 = mix(_4424, _4288 / float4(_4290), float4(fast::clamp(_4291, 0.0, 1.0)));
                    break;
                }
                _4286 = _4424;
                break;
            } while(false);
            _2666 = _4286;
            break;
        }
        if (draw.g.data[29].x == 10.0)
        {
            if (draw.g.data[29].z <= 0.0)
            {
                _2667 = true;
            }
            else
            {
                _2667 = _2647.w <= 0.0;
            }
            if (_2667)
            {
                _2666 = _2647;
                break;
            }
            float3 _3018 = fast::clamp(_2647.xyz / float3(_2647.w), float3(0.0), float3(1.0));
            if (draw.g.data[29].w > 0.5)
            {
                float _4651 = _3018.x;
                float _4658;
                if (_4651 <= 0.003130800090730190277099609375)
                {
                    _4658 = 12.9200000762939453125 * _4651;
                }
                else
                {
                    _4658 = (1.05499994754791259765625 * powr(_4651, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _4653 = _3018.y;
                float _4670;
                if (_4653 <= 0.003130800090730190277099609375)
                {
                    _4670 = 12.9200000762939453125 * _4653;
                }
                else
                {
                    _4670 = (1.05499994754791259765625 * powr(_4653, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _4655 = _3018.z;
                float _4682;
                if (_4655 <= 0.003130800090730190277099609375)
                {
                    _4682 = 12.9200000762939453125 * _4655;
                }
                else
                {
                    _4682 = (1.05499994754791259765625 * powr(_4655, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                _2668 = float3(_4658, _4670, _4682);
            }
            else
            {
                _2668 = _3018;
            }
            float _3025 = draw.g.data[29].y - 1.0;
            float _3028 = _2668.z * _3025;
            float _3029 = floor(_3028);
            float _3038 = (0.5 + (_2668.x * _3025)) / (draw.g.data[29].y * draw.g.data[29].y);
            float _3043 = (0.5 + (_2668.y * _3025)) / draw.g.data[29].y;
            float _3045 = (_3029 / draw.g.data[29].y) + _3038;
            float2 _4700;
            if (draw.sources.y != 0.0)
            {
                _4700 = float2(_3045, 1.0 - _3043);
            }
            else
            {
                _4700 = float2(_3045, _3043);
            }
            float4 _4698 = maskImage.sample(maskImageSmplr, _4700);
            float _3050 = (precise::min(_3029 + 1.0, _3025) / draw.g.data[29].y) + _3038;
            float2 _4721;
            if (draw.sources.y != 0.0)
            {
                _4721 = float2(_3050, 1.0 - _3043);
            }
            else
            {
                _4721 = float2(_3050, _3043);
            }
            _2666 = float4(mix(_3018, mix(_4698.xyz, maskImage.sample(maskImageSmplr, _4721).xyz, float3(_3028 - _3029)), float3(draw.g.data[29].z)) * _2647.w, _2647.w);
            break;
        }
        if (draw.g.data[29].x == 11.0)
        {
            if (_2647.w <= 0.0)
            {
                _2666 = _2647;
                break;
            }
            float2 _3069 = (in.input_texcoord - float2(0.5)) * 2.0;
            _3069.x = _3069.x * draw.g.data[29].w;
            _2666 = float4(mix(_2647.xyz / float3(_2647.w), draw.g.data[30].xyz, float3(fast::clamp(smoothstep(1.0 - draw.g.data[29].z, 1.4500000476837158203125, length(_3069)) * draw.g.data[29].y, 0.0, 1.0))) * _2647.w, _2647.w);
            break;
        }
        _2666 = _2647;
        break;
    } while(false);
    c = _2666;
    if (draw.g.data[28].z != 0.0)
    {
        float4 _4749;
        do
        {
            float3 _4755 = float3(in.input_paintcoord, 1.0);
            float2 _4766 = (float2(dot(draw.g.data[25].xyz, _4755), dot(draw.g.data[26].xyz, _4755)) / draw.g.data[24].xy) * draw.g.data[27].xy;
            if (draw.g.data[28].w == 0.0)
            {
                float4 _4825;
                do
                {
                    float2 _4826 = floor(_4766);
                    bool _4827;
                    if (draw.g.data[24].z == 3.0)
                    {
                        if (_4826.x < 0.0)
                        {
                            _4827 = true;
                        }
                        else
                        {
                            _4827 = _4826.x >= draw.g.data[27].x;
                        }
                    }
                    else
                    {
                        _4827 = false;
                    }
                    if (_4827)
                    {
                        _4827 = true;
                    }
                    else
                    {
                        if (draw.g.data[24].w == 3.0)
                        {
                            if (_4826.y < 0.0)
                            {
                                _4827 = true;
                            }
                            else
                            {
                                _4827 = _4826.y >= draw.g.data[27].y;
                            }
                        }
                        else
                        {
                            _4827 = false;
                        }
                    }
                    if (_4827)
                    {
                        _4825 = float4(0.0);
                        break;
                    }
                    float _4961;
                    do
                    {
                        if (draw.g.data[24].z == 1.0)
                        {
                            _4961 = _4826.x - (draw.g.data[27].x * floor(_4826.x / draw.g.data[27].x));
                            break;
                        }
                        if (draw.g.data[24].z == 2.0)
                        {
                            float _4975 = 2.0 * draw.g.data[27].x;
                            float _4979 = _4826.x - (_4975 * floor(_4826.x / _4975));
                            float _4962;
                            if (_4979 < draw.g.data[27].x)
                            {
                                _4962 = _4979;
                            }
                            else
                            {
                                _4962 = (_4975 - 1.0) - _4979;
                            }
                            _4961 = _4962;
                            break;
                        }
                        _4961 = fast::clamp(_4826.x, 0.0, draw.g.data[27].x - 1.0);
                        break;
                    } while(false);
                    float _4993;
                    do
                    {
                        if (draw.g.data[24].w == 1.0)
                        {
                            _4993 = _4826.y - (draw.g.data[27].y * floor(_4826.y / draw.g.data[27].y));
                            break;
                        }
                        if (draw.g.data[24].w == 2.0)
                        {
                            float _5007 = 2.0 * draw.g.data[27].y;
                            float _5011 = _4826.y - (_5007 * floor(_4826.y / _5007));
                            float _4994;
                            if (_5011 < draw.g.data[27].y)
                            {
                                _4994 = _5011;
                            }
                            else
                            {
                                _4994 = (_5007 - 1.0) - _5011;
                            }
                            _4993 = _4994;
                            break;
                        }
                        _4993 = fast::clamp(_4826.y, 0.0, draw.g.data[27].y - 1.0);
                        break;
                    } while(false);
                    _4826 = float2(_4961, _4993) - draw.g.data[27].zw;
                    float2 _4889 = draw.region.zw * draw.g.data[28].xy;
                    bool _5035 = draw.flags.x != 0.0;
                    float2 _4828;
                    if (_5035)
                    {
                        _4828 = _4889.yx;
                    }
                    else
                    {
                        _4828 = _4889;
                    }
                    if (any(_4826 < float2(0.0)))
                    {
                        _4827 = true;
                    }
                    else
                    {
                        _4827 = any(_4826 >= _4828);
                    }
                    if (_4827)
                    {
                        _4825 = float4(0.0);
                        break;
                    }
                    if (_5035)
                    {
                        _4826 = float2((_4889.x - 1.0) - _4826.y, _4826.x);
                    }
                    _4826 += (draw.region.xy * draw.g.data[28].xy);
                    if (draw.sources.x != 0.0)
                    {
                        float2 _4931 = _4826;
                        _4931.y = (draw.g.data[28].y - 1.0) - _4931.y;
                        _4826 = _4931;
                    }
                    float4 _5042 = image.read(uint2(int3(int2(round(_4826)), 0).xy), 0);
                    if (!(draw.flags.y != 0.0))
                    {
                        float4 _5047 = _5042;
                        float3 _5051 = _5047.xyz * _5047.w;
                        float4 _6895 = _5047;
                        _6895.x = _5051.x;
                        _6895.y = _5051.y;
                        _6895.z = _5051.z;
                        _5042 = _6895;
                    }
                    _4825 = _5042;
                    break;
                } while(false);
                _4749 = _4825;
                break;
            }
            float2 _4775 = _4766 - float2(0.5);
            float2 _4776 = floor(_4775);
            float2 _4777 = _4775 - _4776;
            float4 _5061;
            do
            {
                float2 _5062 = _4776;
                bool _5063;
                if (draw.g.data[24].z == 3.0)
                {
                    if (_5062.x < 0.0)
                    {
                        _5063 = true;
                    }
                    else
                    {
                        _5063 = _5062.x >= draw.g.data[27].x;
                    }
                }
                else
                {
                    _5063 = false;
                }
                if (_5063)
                {
                    _5063 = true;
                }
                else
                {
                    if (draw.g.data[24].w == 3.0)
                    {
                        if (_5062.y < 0.0)
                        {
                            _5063 = true;
                        }
                        else
                        {
                            _5063 = _5062.y >= draw.g.data[27].y;
                        }
                    }
                    else
                    {
                        _5063 = false;
                    }
                }
                if (_5063)
                {
                    _5061 = float4(0.0);
                    break;
                }
                float _5197;
                do
                {
                    if (draw.g.data[24].z == 1.0)
                    {
                        _5197 = _5062.x - (draw.g.data[27].x * floor(_5062.x / draw.g.data[27].x));
                        break;
                    }
                    if (draw.g.data[24].z == 2.0)
                    {
                        float _5211 = 2.0 * draw.g.data[27].x;
                        float _5215 = _5062.x - (_5211 * floor(_5062.x / _5211));
                        float _5198;
                        if (_5215 < draw.g.data[27].x)
                        {
                            _5198 = _5215;
                        }
                        else
                        {
                            _5198 = (_5211 - 1.0) - _5215;
                        }
                        _5197 = _5198;
                        break;
                    }
                    _5197 = fast::clamp(_5062.x, 0.0, draw.g.data[27].x - 1.0);
                    break;
                } while(false);
                float _5229;
                do
                {
                    if (draw.g.data[24].w == 1.0)
                    {
                        _5229 = _5062.y - (draw.g.data[27].y * floor(_5062.y / draw.g.data[27].y));
                        break;
                    }
                    if (draw.g.data[24].w == 2.0)
                    {
                        float _5243 = 2.0 * draw.g.data[27].y;
                        float _5247 = _5062.y - (_5243 * floor(_5062.y / _5243));
                        float _5230;
                        if (_5247 < draw.g.data[27].y)
                        {
                            _5230 = _5247;
                        }
                        else
                        {
                            _5230 = (_5243 - 1.0) - _5247;
                        }
                        _5229 = _5230;
                        break;
                    }
                    _5229 = fast::clamp(_5062.y, 0.0, draw.g.data[27].y - 1.0);
                    break;
                } while(false);
                _5062 = float2(_5197, _5229) - draw.g.data[27].zw;
                float2 _5125 = draw.region.zw * draw.g.data[28].xy;
                bool _5271 = draw.flags.x != 0.0;
                float2 _5064;
                if (_5271)
                {
                    _5064 = _5125.yx;
                }
                else
                {
                    _5064 = _5125;
                }
                if (any(_5062 < float2(0.0)))
                {
                    _5063 = true;
                }
                else
                {
                    _5063 = any(_5062 >= _5064);
                }
                if (_5063)
                {
                    _5061 = float4(0.0);
                    break;
                }
                if (_5271)
                {
                    _5062 = float2((_5125.x - 1.0) - _5062.y, _5062.x);
                }
                _5062 += (draw.region.xy * draw.g.data[28].xy);
                if (draw.sources.x != 0.0)
                {
                    float2 _5167 = _5062;
                    _5167.y = (draw.g.data[28].y - 1.0) - _5167.y;
                    _5062 = _5167;
                }
                float4 _5278 = image.read(uint2(int3(int2(round(_5062)), 0).xy), 0);
                if (!(draw.flags.y != 0.0))
                {
                    float4 _5283 = _5278;
                    float3 _5287 = _5283.xyz * _5283.w;
                    float4 _6903 = _5283;
                    _6903.x = _5287.x;
                    _6903.y = _5287.y;
                    _6903.z = _5287.z;
                    _5278 = _6903;
                }
                _5061 = _5278;
                break;
            } while(false);
            float4 _5297;
            do
            {
                float2 _5298 = _4776 + float2(1.0, 0.0);
                bool _5299;
                if (draw.g.data[24].z == 3.0)
                {
                    if (_5298.x < 0.0)
                    {
                        _5299 = true;
                    }
                    else
                    {
                        _5299 = _5298.x >= draw.g.data[27].x;
                    }
                }
                else
                {
                    _5299 = false;
                }
                if (_5299)
                {
                    _5299 = true;
                }
                else
                {
                    if (draw.g.data[24].w == 3.0)
                    {
                        if (_5298.y < 0.0)
                        {
                            _5299 = true;
                        }
                        else
                        {
                            _5299 = _5298.y >= draw.g.data[27].y;
                        }
                    }
                    else
                    {
                        _5299 = false;
                    }
                }
                if (_5299)
                {
                    _5297 = float4(0.0);
                    break;
                }
                float _5433;
                do
                {
                    if (draw.g.data[24].z == 1.0)
                    {
                        _5433 = _5298.x - (draw.g.data[27].x * floor(_5298.x / draw.g.data[27].x));
                        break;
                    }
                    if (draw.g.data[24].z == 2.0)
                    {
                        float _5447 = 2.0 * draw.g.data[27].x;
                        float _5451 = _5298.x - (_5447 * floor(_5298.x / _5447));
                        float _5434;
                        if (_5451 < draw.g.data[27].x)
                        {
                            _5434 = _5451;
                        }
                        else
                        {
                            _5434 = (_5447 - 1.0) - _5451;
                        }
                        _5433 = _5434;
                        break;
                    }
                    _5433 = fast::clamp(_5298.x, 0.0, draw.g.data[27].x - 1.0);
                    break;
                } while(false);
                float _5465;
                do
                {
                    if (draw.g.data[24].w == 1.0)
                    {
                        _5465 = _5298.y - (draw.g.data[27].y * floor(_5298.y / draw.g.data[27].y));
                        break;
                    }
                    if (draw.g.data[24].w == 2.0)
                    {
                        float _5479 = 2.0 * draw.g.data[27].y;
                        float _5483 = _5298.y - (_5479 * floor(_5298.y / _5479));
                        float _5466;
                        if (_5483 < draw.g.data[27].y)
                        {
                            _5466 = _5483;
                        }
                        else
                        {
                            _5466 = (_5479 - 1.0) - _5483;
                        }
                        _5465 = _5466;
                        break;
                    }
                    _5465 = fast::clamp(_5298.y, 0.0, draw.g.data[27].y - 1.0);
                    break;
                } while(false);
                _5298 = float2(_5433, _5465) - draw.g.data[27].zw;
                float2 _5361 = draw.region.zw * draw.g.data[28].xy;
                bool _5507 = draw.flags.x != 0.0;
                float2 _5300;
                if (_5507)
                {
                    _5300 = _5361.yx;
                }
                else
                {
                    _5300 = _5361;
                }
                if (any(_5298 < float2(0.0)))
                {
                    _5299 = true;
                }
                else
                {
                    _5299 = any(_5298 >= _5300);
                }
                if (_5299)
                {
                    _5297 = float4(0.0);
                    break;
                }
                if (_5507)
                {
                    _5298 = float2((_5361.x - 1.0) - _5298.y, _5298.x);
                }
                _5298 += (draw.region.xy * draw.g.data[28].xy);
                if (draw.sources.x != 0.0)
                {
                    float2 _5403 = _5298;
                    _5403.y = (draw.g.data[28].y - 1.0) - _5403.y;
                    _5298 = _5403;
                }
                float4 _5514 = image.read(uint2(int3(int2(round(_5298)), 0).xy), 0);
                if (!(draw.flags.y != 0.0))
                {
                    float4 _5519 = _5514;
                    float3 _5523 = _5519.xyz * _5519.w;
                    float4 _6911 = _5519;
                    _6911.x = _5523.x;
                    _6911.y = _5523.y;
                    _6911.z = _5523.z;
                    _5514 = _6911;
                }
                _5297 = _5514;
                break;
            } while(false);
            float4 _4782 = float4(_4777.x);
            float4 _5533;
            do
            {
                float2 _5534 = _4776 + float2(0.0, 1.0);
                bool _5535;
                if (draw.g.data[24].z == 3.0)
                {
                    if (_5534.x < 0.0)
                    {
                        _5535 = true;
                    }
                    else
                    {
                        _5535 = _5534.x >= draw.g.data[27].x;
                    }
                }
                else
                {
                    _5535 = false;
                }
                if (_5535)
                {
                    _5535 = true;
                }
                else
                {
                    if (draw.g.data[24].w == 3.0)
                    {
                        if (_5534.y < 0.0)
                        {
                            _5535 = true;
                        }
                        else
                        {
                            _5535 = _5534.y >= draw.g.data[27].y;
                        }
                    }
                    else
                    {
                        _5535 = false;
                    }
                }
                if (_5535)
                {
                    _5533 = float4(0.0);
                    break;
                }
                float _5669;
                do
                {
                    if (draw.g.data[24].z == 1.0)
                    {
                        _5669 = _5534.x - (draw.g.data[27].x * floor(_5534.x / draw.g.data[27].x));
                        break;
                    }
                    if (draw.g.data[24].z == 2.0)
                    {
                        float _5683 = 2.0 * draw.g.data[27].x;
                        float _5687 = _5534.x - (_5683 * floor(_5534.x / _5683));
                        float _5670;
                        if (_5687 < draw.g.data[27].x)
                        {
                            _5670 = _5687;
                        }
                        else
                        {
                            _5670 = (_5683 - 1.0) - _5687;
                        }
                        _5669 = _5670;
                        break;
                    }
                    _5669 = fast::clamp(_5534.x, 0.0, draw.g.data[27].x - 1.0);
                    break;
                } while(false);
                float _5701;
                do
                {
                    if (draw.g.data[24].w == 1.0)
                    {
                        _5701 = _5534.y - (draw.g.data[27].y * floor(_5534.y / draw.g.data[27].y));
                        break;
                    }
                    if (draw.g.data[24].w == 2.0)
                    {
                        float _5715 = 2.0 * draw.g.data[27].y;
                        float _5719 = _5534.y - (_5715 * floor(_5534.y / _5715));
                        float _5702;
                        if (_5719 < draw.g.data[27].y)
                        {
                            _5702 = _5719;
                        }
                        else
                        {
                            _5702 = (_5715 - 1.0) - _5719;
                        }
                        _5701 = _5702;
                        break;
                    }
                    _5701 = fast::clamp(_5534.y, 0.0, draw.g.data[27].y - 1.0);
                    break;
                } while(false);
                _5534 = float2(_5669, _5701) - draw.g.data[27].zw;
                float2 _5597 = draw.region.zw * draw.g.data[28].xy;
                bool _5743 = draw.flags.x != 0.0;
                float2 _5536;
                if (_5743)
                {
                    _5536 = _5597.yx;
                }
                else
                {
                    _5536 = _5597;
                }
                if (any(_5534 < float2(0.0)))
                {
                    _5535 = true;
                }
                else
                {
                    _5535 = any(_5534 >= _5536);
                }
                if (_5535)
                {
                    _5533 = float4(0.0);
                    break;
                }
                if (_5743)
                {
                    _5534 = float2((_5597.x - 1.0) - _5534.y, _5534.x);
                }
                _5534 += (draw.region.xy * draw.g.data[28].xy);
                if (draw.sources.x != 0.0)
                {
                    float2 _5639 = _5534;
                    _5639.y = (draw.g.data[28].y - 1.0) - _5639.y;
                    _5534 = _5639;
                }
                float4 _5750 = image.read(uint2(int3(int2(round(_5534)), 0).xy), 0);
                if (!(draw.flags.y != 0.0))
                {
                    float4 _5755 = _5750;
                    float3 _5759 = _5755.xyz * _5755.w;
                    float4 _6919 = _5755;
                    _6919.x = _5759.x;
                    _6919.y = _5759.y;
                    _6919.z = _5759.z;
                    _5750 = _6919;
                }
                _5533 = _5750;
                break;
            } while(false);
            float4 _5769;
            do
            {
                float2 _5770 = _4776 + float2(1.0);
                bool _5771;
                if (draw.g.data[24].z == 3.0)
                {
                    if (_5770.x < 0.0)
                    {
                        _5771 = true;
                    }
                    else
                    {
                        _5771 = _5770.x >= draw.g.data[27].x;
                    }
                }
                else
                {
                    _5771 = false;
                }
                if (_5771)
                {
                    _5771 = true;
                }
                else
                {
                    if (draw.g.data[24].w == 3.0)
                    {
                        if (_5770.y < 0.0)
                        {
                            _5771 = true;
                        }
                        else
                        {
                            _5771 = _5770.y >= draw.g.data[27].y;
                        }
                    }
                    else
                    {
                        _5771 = false;
                    }
                }
                if (_5771)
                {
                    _5769 = float4(0.0);
                    break;
                }
                float _5905;
                do
                {
                    if (draw.g.data[24].z == 1.0)
                    {
                        _5905 = _5770.x - (draw.g.data[27].x * floor(_5770.x / draw.g.data[27].x));
                        break;
                    }
                    if (draw.g.data[24].z == 2.0)
                    {
                        float _5919 = 2.0 * draw.g.data[27].x;
                        float _5923 = _5770.x - (_5919 * floor(_5770.x / _5919));
                        float _5906;
                        if (_5923 < draw.g.data[27].x)
                        {
                            _5906 = _5923;
                        }
                        else
                        {
                            _5906 = (_5919 - 1.0) - _5923;
                        }
                        _5905 = _5906;
                        break;
                    }
                    _5905 = fast::clamp(_5770.x, 0.0, draw.g.data[27].x - 1.0);
                    break;
                } while(false);
                float _5937;
                do
                {
                    if (draw.g.data[24].w == 1.0)
                    {
                        _5937 = _5770.y - (draw.g.data[27].y * floor(_5770.y / draw.g.data[27].y));
                        break;
                    }
                    if (draw.g.data[24].w == 2.0)
                    {
                        float _5951 = 2.0 * draw.g.data[27].y;
                        float _5955 = _5770.y - (_5951 * floor(_5770.y / _5951));
                        float _5938;
                        if (_5955 < draw.g.data[27].y)
                        {
                            _5938 = _5955;
                        }
                        else
                        {
                            _5938 = (_5951 - 1.0) - _5955;
                        }
                        _5937 = _5938;
                        break;
                    }
                    _5937 = fast::clamp(_5770.y, 0.0, draw.g.data[27].y - 1.0);
                    break;
                } while(false);
                _5770 = float2(_5905, _5937) - draw.g.data[27].zw;
                float2 _5833 = draw.region.zw * draw.g.data[28].xy;
                bool _5979 = draw.flags.x != 0.0;
                float2 _5772;
                if (_5979)
                {
                    _5772 = _5833.yx;
                }
                else
                {
                    _5772 = _5833;
                }
                if (any(_5770 < float2(0.0)))
                {
                    _5771 = true;
                }
                else
                {
                    _5771 = any(_5770 >= _5772);
                }
                if (_5771)
                {
                    _5769 = float4(0.0);
                    break;
                }
                if (_5979)
                {
                    _5770 = float2((_5833.x - 1.0) - _5770.y, _5770.x);
                }
                _5770 += (draw.region.xy * draw.g.data[28].xy);
                if (draw.sources.x != 0.0)
                {
                    float2 _5875 = _5770;
                    _5875.y = (draw.g.data[28].y - 1.0) - _5875.y;
                    _5770 = _5875;
                }
                float4 _5986 = image.read(uint2(int3(int2(round(_5770)), 0).xy), 0);
                if (!(draw.flags.y != 0.0))
                {
                    float4 _5991 = _5986;
                    float3 _5995 = _5991.xyz * _5991.w;
                    float4 _6927 = _5991;
                    _6927.x = _5995.x;
                    _6927.y = _5995.y;
                    _6927.z = _5995.z;
                    _5986 = _6927;
                }
                _5769 = _5986;
                break;
            } while(false);
            _4749 = mix(mix(_5061, _5297, _4782), mix(_5533, _5769, _4782), float4(_4777.y));
            break;
        } while(false);
        c = _4749;
    }
    if (draw.g.data[0].x != 0.0)
    {
        _6010 = false;
        float4 _6011;
        do
        {
            float3 _6023 = float3(in.input_paintcoord, 1.0);
            float2 _6028 = float2(dot(draw.g.data[2].xyz, _6023), dot(draw.g.data[3].xyz, _6023));
            float2 _6032 = draw.g.data[1].zw - draw.g.data[1].xy;
            float _6012;
            if (draw.g.data[0].x == 1.0)
            {
                _6012 = dot(_6028 - draw.g.data[1].xy, _6032) / dot(_6032, _6032);
            }
            else
            {
                _6012 = length(_6028 - draw.g.data[1].xy) / draw.g.data[1].z;
            }
            if (draw.g.data[0].x == 3.0)
            {
                float2 _6051 = float2(draw.g.data[2].w, draw.g.data[3].w);
                float2 _6052 = draw.g.data[1].xy - _6051;
                float2 _6053 = _6028 - _6051;
                float _6056 = draw.g.data[1].z - draw.g.data[1].w;
                float _6062 = precise::max(precise::max(length(_6052), length(_6053)), precise::max(draw.g.data[1].w, abs(_6056)));
                float2 _6064 = _6052 / float2(_6062);
                float2 _6066 = _6053 / float2(_6062);
                float _6067 = draw.g.data[1].w / _6062;
                float _6068 = _6056 / _6062;
                float _6071 = dot(_6064, _6064) - (_6068 * _6068);
                float _6074 = dot(_6066, _6064) + (_6067 * _6068);
                float _6075 = (-2.0) * _6074;
                float _6078 = dot(_6066, _6066) - (_6067 * _6067);
                if (abs(_6071) < 9.9999999747524270787835121154785e-07)
                {
                    if (abs(_6075) < 9.9999999747524270787835121154785e-07)
                    {
                        if (abs(_6078) > 9.9999999747524270787835121154785e-07)
                        {
                            _6010 = true;
                            _6011 = float4(0.0);
                            break;
                        }
                        _6012 = 0.0;
                    }
                    else
                    {
                        _6012 = (-_6078) / _6075;
                    }
                    if ((_6067 + (_6012 * _6068)) < 0.0)
                    {
                        _6010 = true;
                        _6011 = float4(0.0);
                        break;
                    }
                }
                else
                {
                    float _6085 = (4.0 * (_6074 * _6074)) - ((4.0 * _6071) * _6078);
                    if (_6085 < 0.0)
                    {
                        _6010 = true;
                        _6011 = float4(0.0);
                        break;
                    }
                    if (_6075 >= 0.0)
                    {
                        _6012 = sqrt(_6085);
                    }
                    else
                    {
                        _6012 = -sqrt(_6085);
                    }
                    float _6096 = _6012;
                    float _6098 = (-0.5) * (_6075 + _6096);
                    float _6099 = _6098 / _6071;
                    if (_6098 == 0.0)
                    {
                        _6012 = _6099;
                    }
                    else
                    {
                        _6012 = _6078 / _6098;
                    }
                    bool _6107 = (_6067 + (_6099 * _6068)) >= 0.0;
                    bool _6111 = (_6067 + (_6012 * _6068)) >= 0.0;
                    bool _6013;
                    if (!_6107)
                    {
                        _6013 = !_6111;
                    }
                    else
                    {
                        _6013 = false;
                    }
                    if (_6013)
                    {
                        _6010 = true;
                        _6011 = float4(0.0);
                        break;
                    }
                    if (_6107)
                    {
                        _6013 = _6111;
                    }
                    else
                    {
                        _6013 = false;
                    }
                    if (_6013)
                    {
                        _6012 = precise::max(_6099, _6012);
                    }
                    else
                    {
                        if (_6107)
                        {
                            _6012 = _6099;
                        }
                    }
                }
            }
            if (draw.g.data[0].y == 1.0)
            {
                _6012 -= floor(_6012);
            }
            if (draw.g.data[0].y == 2.0)
            {
                _6012 = 1.0 - abs((_6012 - (2.0 * floor(_6012 * 0.5))) - 1.0);
            }
            int _6172 = int(draw.g.data[0].z);
            float4 _6263 = draw.g.data[4];
            if (draw.g.data[0].w == 0.0)
            {
                float4 _6268 = _6263;
                float3 _6272 = _6268.xyz * _6268.w;
                float4 _6933 = _6268;
                _6933.x = _6272.x;
                _6933.y = _6272.y;
                _6933.z = _6272.z;
                _6263 = _6933;
            }
            if (draw.g.data[0].w == 2.0)
            {
                float _6302;
                if (_6263.x <= 0.003130800090730190277099609375)
                {
                    _6302 = 12.9200000762939453125 * _6263.x;
                }
                else
                {
                    _6302 = (1.05499994754791259765625 * powr(_6263.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _6314;
                if (_6263.y <= 0.003130800090730190277099609375)
                {
                    _6314 = 12.9200000762939453125 * _6263.y;
                }
                else
                {
                    _6314 = (1.05499994754791259765625 * powr(_6263.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _6326;
                if (_6263.z <= 0.003130800090730190277099609375)
                {
                    _6326 = 12.9200000762939453125 * _6263.z;
                }
                else
                {
                    _6326 = (1.05499994754791259765625 * powr(_6263.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float3 _6301 = float3(_6302, _6314, _6326);
                float4 _6938 = _6263;
                _6938.x = _6301.x;
                _6938.y = _6301.y;
                _6938.z = _6301.z;
                _6263 = _6938;
            }
            if (_6012 < draw.g.data[20].x)
            {
                float4 _6344 = _6263;
                if (draw.g.data[0].w == 2.0)
                {
                    float _6381;
                    if (_6344.x <= 0.040449999272823333740234375)
                    {
                        _6381 = _6344.x * 0.077399380505084991455078125;
                    }
                    else
                    {
                        _6381 = powr((_6344.x + 0.054999999701976776123046875) * 0.947867333889007568359375, 2.400000095367431640625);
                    }
                    float _6393;
                    if (_6344.y <= 0.040449999272823333740234375)
                    {
                        _6393 = _6344.y * 0.077399380505084991455078125;
                    }
                    else
                    {
                        _6393 = powr((_6344.y + 0.054999999701976776123046875) * 0.947867333889007568359375, 2.400000095367431640625);
                    }
                    float _6405;
                    if (_6344.z <= 0.040449999272823333740234375)
                    {
                        _6405 = _6344.z * 0.077399380505084991455078125;
                    }
                    else
                    {
                        _6405 = powr((_6344.z + 0.054999999701976776123046875) * 0.947867333889007568359375, 2.400000095367431640625);
                    }
                    float4 _6944 = _6344;
                    _6944.x = _6381;
                    _6944.y = _6393;
                    _6944.z = _6405;
                    _6344 = _6944;
                }
                if (draw.g.data[0].w != 0.0)
                {
                    float4 _6368 = _6344;
                    float3 _6372 = _6368.xyz * _6368.w;
                    float4 _6951 = _6368;
                    _6951.x = _6372.x;
                    _6951.y = _6372.y;
                    _6951.z = _6372.z;
                    _6344 = _6951;
                }
                _6010 = true;
                _6011 = _6344;
                break;
            }
            float4 _6015 = _6263;
            float _6014 = draw.g.data[20].x;
            int _6016 = 1;
            float _6468;
            float _6480;
            float _6492;
            float _6541;
            float _6553;
            float _6565;
            for (;;)
            {
                if (!(_6016 < 16))
                {
                    break;
                }
                if (_6016 >= _6172)
                {
                    break;
                }
                float4 _6017 = draw.g.data[20 + (_6016 / 4)];
                int _6200 = _6016 - 4 * (_6016 / 4);
                float4 _6429 = draw.g.data[4 + _6016];
                if (draw.g.data[0].w == 0.0)
                {
                    float4 _6434 = _6429;
                    float3 _6438 = _6434.xyz * _6434.w;
                    float4 _6957 = _6434;
                    _6957.x = _6438.x;
                    _6957.y = _6438.y;
                    _6957.z = _6438.z;
                    _6429 = _6957;
                }
                if (draw.g.data[0].w == 2.0)
                {
                    if (_6429.x <= 0.003130800090730190277099609375)
                    {
                        _6468 = 12.9200000762939453125 * _6429.x;
                    }
                    else
                    {
                        _6468 = (1.05499994754791259765625 * powr(_6429.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                    }
                    if (_6429.y <= 0.003130800090730190277099609375)
                    {
                        _6480 = 12.9200000762939453125 * _6429.y;
                    }
                    else
                    {
                        _6480 = (1.05499994754791259765625 * powr(_6429.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                    }
                    if (_6429.z <= 0.003130800090730190277099609375)
                    {
                        _6492 = 12.9200000762939453125 * _6429.z;
                    }
                    else
                    {
                        _6492 = (1.05499994754791259765625 * powr(_6429.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                    }
                    float3 _6467 = float3(_6468, _6480, _6492);
                    float4 _6962 = _6429;
                    _6962.x = _6467.x;
                    _6962.y = _6467.y;
                    _6962.z = _6467.z;
                    _6429 = _6962;
                }
                if (_6012 < _6017[_6200])
                {
                    float4 _6504 = mix(_6015, _6429, float4((_6012 - _6014) / (_6017[_6200] - _6014)));
                    if (draw.g.data[0].w == 2.0)
                    {
                        if (_6504.x <= 0.040449999272823333740234375)
                        {
                            _6541 = _6504.x * 0.077399380505084991455078125;
                        }
                        else
                        {
                            _6541 = powr((_6504.x + 0.054999999701976776123046875) * 0.947867333889007568359375, 2.400000095367431640625);
                        }
                        if (_6504.y <= 0.040449999272823333740234375)
                        {
                            _6553 = _6504.y * 0.077399380505084991455078125;
                        }
                        else
                        {
                            _6553 = powr((_6504.y + 0.054999999701976776123046875) * 0.947867333889007568359375, 2.400000095367431640625);
                        }
                        if (_6504.z <= 0.040449999272823333740234375)
                        {
                            _6565 = _6504.z * 0.077399380505084991455078125;
                        }
                        else
                        {
                            _6565 = powr((_6504.z + 0.054999999701976776123046875) * 0.947867333889007568359375, 2.400000095367431640625);
                        }
                        float4 _6968 = _6504;
                        _6968.x = _6541;
                        _6968.y = _6553;
                        _6968.z = _6565;
                        _6504 = _6968;
                    }
                    if (draw.g.data[0].w != 0.0)
                    {
                        float4 _6528 = _6504;
                        float3 _6532 = _6528.xyz * _6528.w;
                        float4 _6975 = _6528;
                        _6975.x = _6532.x;
                        _6975.y = _6532.y;
                        _6975.z = _6532.z;
                        _6504 = _6975;
                    }
                    _6010 = true;
                    _6011 = _6504;
                    break;
                }
                _6015 = _6429;
                _6014 = _6017[_6200];
                _6016++;
                continue;
            }
            if (_6010)
            {
                break;
            }
            float4 _6577 = _6015;
            if (draw.g.data[0].w == 2.0)
            {
                float _6614;
                if (_6577.x <= 0.040449999272823333740234375)
                {
                    _6614 = _6577.x * 0.077399380505084991455078125;
                }
                else
                {
                    _6614 = powr((_6577.x + 0.054999999701976776123046875) * 0.947867333889007568359375, 2.400000095367431640625);
                }
                float _6626;
                if (_6577.y <= 0.040449999272823333740234375)
                {
                    _6626 = _6577.y * 0.077399380505084991455078125;
                }
                else
                {
                    _6626 = powr((_6577.y + 0.054999999701976776123046875) * 0.947867333889007568359375, 2.400000095367431640625);
                }
                float _6638;
                if (_6577.z <= 0.040449999272823333740234375)
                {
                    _6638 = _6577.z * 0.077399380505084991455078125;
                }
                else
                {
                    _6638 = powr((_6577.z + 0.054999999701976776123046875) * 0.947867333889007568359375, 2.400000095367431640625);
                }
                float4 _6980 = _6577;
                _6980.x = _6614;
                _6980.y = _6626;
                _6980.z = _6638;
                _6577 = _6980;
            }
            if (draw.g.data[0].w != 0.0)
            {
                float4 _6601 = _6577;
                float3 _6605 = _6601.xyz * _6601.w;
                float4 _6987 = _6601;
                _6987.x = _6605.x;
                _6987.y = _6605.y;
                _6987.z = _6605.z;
                _6577 = _6987;
            }
            _6010 = true;
            _6011 = _6577;
            break;
        } while(false);
        c *= _6011;
    }
    float coverage;
    if (draw.flags.z != 0.0)
    {
        float2 _6716;
        if (draw.sources.y != 0.0)
        {
            _6716 = float2(in.input_maskcoord.x, 1.0 - in.input_maskcoord.y);
        }
        else
        {
            _6716 = in.input_maskcoord;
        }
        float4 _6737 = maskImage.sample(maskImageSmplr, _6716);
        if (!(draw.flags.w != 0.0))
        {
            float4 _6742 = _6737;
            float3 _6746 = _6742.xyz * _6742.w;
            float4 _6993 = _6742;
            _6993.x = _6746.x;
            _6993.y = _6746.y;
            _6993.z = _6746.z;
            _6737 = _6993;
        }
        bool _6650;
        if (draw.flags.z == 2.0)
        {
            _6650 = true;
        }
        else
        {
            _6650 = draw.flags.z == 4.0;
        }
        float _6651;
        if (_6650)
        {
            _6651 = dot(_6737.xyz, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
        }
        else
        {
            _6651 = _6737.w;
        }
        if (draw.flags.z == 5.0)
        {
            _6650 = true;
        }
        else
        {
            _6650 = draw.flags.z == 6.0;
        }
        if (_6650)
        {
            float3 _6652;
            if (_6737.w > 0.0)
            {
                _6652 = fast::clamp(_6737.xyz / float3(_6737.w), float3(0.0), float3(1.0));
            }
            else
            {
                _6652 = float3(0.0);
            }
            float _6764;
            if (_6652.x <= 0.003130800090730190277099609375)
            {
                _6764 = 12.9200000762939453125 * _6652.x;
            }
            else
            {
                _6764 = (1.05499994754791259765625 * powr(_6652.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _6776;
            if (_6652.y <= 0.003130800090730190277099609375)
            {
                _6776 = 12.9200000762939453125 * _6652.y;
            }
            else
            {
                _6776 = (1.05499994754791259765625 * powr(_6652.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _6788;
            if (_6652.z <= 0.003130800090730190277099609375)
            {
                _6788 = 12.9200000762939453125 * _6652.z;
            }
            else
            {
                _6788 = (1.05499994754791259765625 * powr(_6652.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            _6651 = dot(float3(_6764, _6776, _6788), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _6737.w;
        }
        if (draw.flags.z == 3.0)
        {
            _6650 = true;
        }
        else
        {
            _6650 = draw.flags.z == 4.0;
        }
        if (_6650)
        {
            _6650 = true;
        }
        else
        {
            _6650 = draw.flags.z == 6.0;
        }
        if (_6650)
        {
            _6651 = 1.0 - _6651;
        }
        coverage = _6651;
    }
    else
    {
        coverage = 1.0;
    }
    float4 _2497 = c;
    float3 _2514 = (_2497.xyz * in.input_lightColor.xyz) + ((float3(_2497.w) - _2497.xyz) * in.input_darkColor);
    float4 _6999 = _2497;
    _6999.x = _2514.x;
    _6999.y = _2514.y;
    _6999.z = _2514.z;
    float4 _2525 = _6999 * in.input_lightColor.w;
    c = _2525;
    float4 color = (_2525 * coverage) * float4(draw.tint.xyz * draw.tint.w, draw.tint.w);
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
        float3 _2560 = fast::clamp(color.xyz / float3(color.w), float3(0.0), float3(1.0));
        float _6802 = _2560.x;
        float _6809;
        if (_6802 <= 0.003130800090730190277099609375)
        {
            _6809 = 12.9200000762939453125 * _6802;
        }
        else
        {
            _6809 = (1.05499994754791259765625 * powr(_6802, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _6804 = _2560.y;
        float _6821;
        if (_6804 <= 0.003130800090730190277099609375)
        {
            _6821 = 12.9200000762939453125 * _6804;
        }
        else
        {
            _6821 = (1.05499994754791259765625 * powr(_6804, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _6806 = _2560.z;
        float _6833;
        if (_6806 <= 0.003130800090730190277099609375)
        {
            _6833 = 12.9200000762939453125 * _6806;
        }
        else
        {
            _6833 = (1.05499994754791259765625 * powr(_6806, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float4 _2564 = color;
        float3 _2566 = float3(_6809, _6821, _6833) * _2564.w;
        float4 _7005 = _2564;
        _7005.x = _2566.x;
        _7005.y = _2566.y;
        _7005.z = _2566.z;
        color = _7005;
    }
    out.entryPointParam_draw2dFragment = color;
    return out;
}

