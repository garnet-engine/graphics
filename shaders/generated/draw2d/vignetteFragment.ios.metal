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

struct VignetteParams_std140
{
    packed_float3 color;
    float intensity;
    float smoothness;
    float roundness;
};

struct vignetteFragment_out
{
    float4 entryPointParam_vignetteFragment [[color(0)]];
};

struct vignetteFragment_in
{
    float2 input_texcoord [[user(locn0)]];
    float2 input_maskcoord [[user(locn1)]];
    float4 input_lightColor [[user(locn3)]];
    float3 input_darkColor [[user(locn4)]];
};

fragment vignetteFragment_out vignetteFragment(vignetteFragment_in in [[stage_in]], constant Draw2D_std140& draw [[buffer(2)]], constant VignetteParams_std140& vignette [[buffer(4)]], texture2d<float> image [[texture(0)]], texture2d<float> maskImage [[texture(1)]], sampler imageSmplr [[sampler(0)]], sampler maskImageSmplr [[sampler(1)]])
{
    vignetteFragment_out out = {};
    do
    {
        float2 _506;
        if (draw.sources.x != 0.0)
        {
            _506 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
        }
        else
        {
            _506 = in.input_texcoord;
        }
        float4 _530 = image.sample(imageSmplr, _506);
        if (!(draw.flags.y != 0.0))
        {
            float4 _535 = _530;
            float3 _539 = _535.xyz * _535.w;
            float4 _1125 = _535;
            _1125.x = _539.x;
            _1125.y = _539.y;
            _1125.z = _539.z;
            _530 = _1125;
        }
        if (_530.w <= 0.0)
        {
            float2 _1111 = in.input_maskcoord;
            float4 _1112 = in.input_lightColor;
            float3 _1113 = in.input_darkColor;
            float4 _548 = _530;
            float _549;
            if (draw.flags.z != 0.0)
            {
                float2 _698;
                if (draw.sources.y != 0.0)
                {
                    _698 = float2(_1111.x, 1.0 - _1111.y);
                }
                else
                {
                    _698 = _1111;
                }
                float4 _719 = maskImage.sample(maskImageSmplr, _698);
                if (!(draw.flags.w != 0.0))
                {
                    float4 _724 = _719;
                    float3 _728 = _724.xyz * _724.w;
                    float4 _1131 = _724;
                    _1131.x = _728.x;
                    _1131.y = _728.y;
                    _1131.z = _728.z;
                    _719 = _1131;
                }
                bool _632;
                if (draw.flags.z == 2.0)
                {
                    _632 = true;
                }
                else
                {
                    _632 = draw.flags.z == 4.0;
                }
                float _633;
                if (_632)
                {
                    _633 = dot(_719.xyz, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
                }
                else
                {
                    _633 = _719.w;
                }
                if (draw.flags.z == 5.0)
                {
                    _632 = true;
                }
                else
                {
                    _632 = draw.flags.z == 6.0;
                }
                if (_632)
                {
                    float3 _634;
                    if (_719.w > 0.0)
                    {
                        _634 = fast::clamp(_719.xyz / float3(_719.w), float3(0.0), float3(1.0));
                    }
                    else
                    {
                        _634 = float3(0.0);
                    }
                    float _746;
                    if (_634.x <= 0.003130800090730190277099609375)
                    {
                        _746 = 12.9200000762939453125 * _634.x;
                    }
                    else
                    {
                        _746 = (1.05499994754791259765625 * powr(_634.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                    }
                    float _758;
                    if (_634.y <= 0.003130800090730190277099609375)
                    {
                        _758 = 12.9200000762939453125 * _634.y;
                    }
                    else
                    {
                        _758 = (1.05499994754791259765625 * powr(_634.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                    }
                    float _770;
                    if (_634.z <= 0.003130800090730190277099609375)
                    {
                        _770 = 12.9200000762939453125 * _634.z;
                    }
                    else
                    {
                        _770 = (1.05499994754791259765625 * powr(_634.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                    }
                    _633 = dot(float3(_746, _758, _770), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _719.w;
                }
                if (draw.flags.z == 3.0)
                {
                    _632 = true;
                }
                else
                {
                    _632 = draw.flags.z == 4.0;
                }
                if (_632)
                {
                    _632 = true;
                }
                else
                {
                    _632 = draw.flags.z == 6.0;
                }
                if (_632)
                {
                    _633 = 1.0 - _633;
                }
                _549 = _633;
            }
            else
            {
                _549 = 1.0;
            }
            float4 _564 = _548;
            float3 _579 = (_564.xyz * _1112.xyz) + ((float3(_564.w) - _564.xyz) * _1113);
            float4 _1137 = _564;
            _1137.x = _579.x;
            _1137.y = _579.y;
            _1137.z = _579.z;
            float4 _588 = _1137 * _1112.w;
            _548 = _588;
            float4 _550 = (_588 * _549) * float4(draw.tint.xyz * draw.tint.w, draw.tint.w);
            bool _551;
            if (draw.sources.w != 0.0)
            {
                _551 = _550.w > 0.0;
            }
            else
            {
                _551 = false;
            }
            if (_551)
            {
                float3 _619 = fast::clamp(_550.xyz / float3(_550.w), float3(0.0), float3(1.0));
                float _784 = _619.x;
                float _791;
                if (_784 <= 0.003130800090730190277099609375)
                {
                    _791 = 12.9200000762939453125 * _784;
                }
                else
                {
                    _791 = (1.05499994754791259765625 * powr(_784, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _786 = _619.y;
                float _803;
                if (_786 <= 0.003130800090730190277099609375)
                {
                    _803 = 12.9200000762939453125 * _786;
                }
                else
                {
                    _803 = (1.05499994754791259765625 * powr(_786, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _788 = _619.z;
                float _815;
                if (_788 <= 0.003130800090730190277099609375)
                {
                    _815 = 12.9200000762939453125 * _788;
                }
                else
                {
                    _815 = (1.05499994754791259765625 * powr(_788, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float4 _621 = _550;
                float3 _623 = float3(_791, _803, _815) * _621.w;
                float4 _1143 = _621;
                _1143.x = _623.x;
                _1143.y = _623.y;
                _1143.z = _623.z;
                _550 = _1143;
            }
            out.entryPointParam_vignetteFragment = _550;
            break;
        }
        float2 _450 = (in.input_texcoord - float2(0.5)) * 2.0;
        _450.x = _450.x * vignette.roundness;
        float2 _1117 = in.input_maskcoord;
        float4 _1118 = in.input_lightColor;
        float3 _1119 = in.input_darkColor;
        float4 _827 = float4(mix(_530.xyz / float3(_530.w), float3(vignette.color), float3(fast::clamp(smoothstep(1.0 - vignette.smoothness, 1.4500000476837158203125, length(_450)) * vignette.intensity, 0.0, 1.0))) * _530.w, _530.w);
        float _828;
        if (draw.flags.z != 0.0)
        {
            float2 _977;
            if (draw.sources.y != 0.0)
            {
                _977 = float2(_1117.x, 1.0 - _1117.y);
            }
            else
            {
                _977 = _1117;
            }
            float4 _998 = maskImage.sample(maskImageSmplr, _977);
            if (!(draw.flags.w != 0.0))
            {
                float4 _1003 = _998;
                float3 _1007 = _1003.xyz * _1003.w;
                float4 _1152 = _1003;
                _1152.x = _1007.x;
                _1152.y = _1007.y;
                _1152.z = _1007.z;
                _998 = _1152;
            }
            bool _911;
            if (draw.flags.z == 2.0)
            {
                _911 = true;
            }
            else
            {
                _911 = draw.flags.z == 4.0;
            }
            float _912;
            if (_911)
            {
                _912 = dot(_998.xyz, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
            }
            else
            {
                _912 = _998.w;
            }
            if (draw.flags.z == 5.0)
            {
                _911 = true;
            }
            else
            {
                _911 = draw.flags.z == 6.0;
            }
            if (_911)
            {
                float3 _913;
                if (_998.w > 0.0)
                {
                    _913 = fast::clamp(_998.xyz / float3(_998.w), float3(0.0), float3(1.0));
                }
                else
                {
                    _913 = float3(0.0);
                }
                float _1025;
                if (_913.x <= 0.003130800090730190277099609375)
                {
                    _1025 = 12.9200000762939453125 * _913.x;
                }
                else
                {
                    _1025 = (1.05499994754791259765625 * powr(_913.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _1037;
                if (_913.y <= 0.003130800090730190277099609375)
                {
                    _1037 = 12.9200000762939453125 * _913.y;
                }
                else
                {
                    _1037 = (1.05499994754791259765625 * powr(_913.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _1049;
                if (_913.z <= 0.003130800090730190277099609375)
                {
                    _1049 = 12.9200000762939453125 * _913.z;
                }
                else
                {
                    _1049 = (1.05499994754791259765625 * powr(_913.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                _912 = dot(float3(_1025, _1037, _1049), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _998.w;
            }
            if (draw.flags.z == 3.0)
            {
                _911 = true;
            }
            else
            {
                _911 = draw.flags.z == 4.0;
            }
            if (_911)
            {
                _911 = true;
            }
            else
            {
                _911 = draw.flags.z == 6.0;
            }
            if (_911)
            {
                _912 = 1.0 - _912;
            }
            _828 = _912;
        }
        else
        {
            _828 = 1.0;
        }
        float4 _843 = _827;
        float3 _858 = (_843.xyz * _1118.xyz) + ((float3(_843.w) - _843.xyz) * _1119);
        float4 _1158 = _843;
        _1158.x = _858.x;
        _1158.y = _858.y;
        _1158.z = _858.z;
        float4 _867 = _1158 * _1118.w;
        _827 = _867;
        float4 _829 = (_867 * _828) * float4(draw.tint.xyz * draw.tint.w, draw.tint.w);
        bool _830;
        if (draw.sources.w != 0.0)
        {
            _830 = _829.w > 0.0;
        }
        else
        {
            _830 = false;
        }
        if (_830)
        {
            float3 _898 = fast::clamp(_829.xyz / float3(_829.w), float3(0.0), float3(1.0));
            float _1063 = _898.x;
            float _1070;
            if (_1063 <= 0.003130800090730190277099609375)
            {
                _1070 = 12.9200000762939453125 * _1063;
            }
            else
            {
                _1070 = (1.05499994754791259765625 * powr(_1063, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _1065 = _898.y;
            float _1082;
            if (_1065 <= 0.003130800090730190277099609375)
            {
                _1082 = 12.9200000762939453125 * _1065;
            }
            else
            {
                _1082 = (1.05499994754791259765625 * powr(_1065, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _1067 = _898.z;
            float _1094;
            if (_1067 <= 0.003130800090730190277099609375)
            {
                _1094 = 12.9200000762939453125 * _1067;
            }
            else
            {
                _1094 = (1.05499994754791259765625 * powr(_1067, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float4 _900 = _829;
            float3 _902 = float3(_1070, _1082, _1094) * _900.w;
            float4 _1164 = _900;
            _1164.x = _902.x;
            _1164.y = _902.y;
            _1164.z = _902.z;
            _829 = _1164;
        }
        out.entryPointParam_vignetteFragment = _829;
        break;
    } while(false);
    return out;
}

