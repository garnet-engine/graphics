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

struct ColorLutParams_std140
{
    float size;
    float intensity;
    float srgbInput;
};

struct colorLutFragment_out
{
    float4 entryPointParam_colorLutFragment [[color(0)]];
};

struct colorLutFragment_in
{
    float2 input_texcoord [[user(locn0)]];
    float2 input_maskcoord [[user(locn1)]];
    float4 input_lightColor [[user(locn3)]];
    float3 input_darkColor [[user(locn4)]];
};

fragment colorLutFragment_out colorLutFragment(colorLutFragment_in in [[stage_in]], constant Draw2D_std140& draw [[buffer(2)]], constant ColorLutParams_std140& colorLut [[buffer(4)]], texture2d<float> image [[texture(0)]], texture2d<float> maskImage [[texture(1)]], sampler imageSmplr [[sampler(0)]], sampler maskImageSmplr [[sampler(1)]])
{
    colorLutFragment_out out = {};
    do
    {
        float2 _543;
        if (draw.sources.x != 0.0)
        {
            _543 = float2(in.input_texcoord.x, 1.0 - in.input_texcoord.y);
        }
        else
        {
            _543 = in.input_texcoord;
        }
        float4 _567 = image.sample(imageSmplr, _543);
        if (!(draw.flags.y != 0.0))
        {
            float4 _572 = _567;
            float3 _576 = _572.xyz * _572.w;
            float4 _1248 = _572;
            _1248.x = _576.x;
            _1248.y = _576.y;
            _1248.z = _576.z;
            _567 = _1248;
        }
        bool _14;
        if (colorLut.intensity <= 0.0)
        {
            _14 = true;
        }
        else
        {
            _14 = _567.w <= 0.0;
        }
        if (_14)
        {
            float2 _1235 = in.input_maskcoord;
            float4 _1236 = in.input_lightColor;
            float3 _1237 = in.input_darkColor;
            float4 _585 = _567;
            float _586;
            if (draw.flags.z != 0.0)
            {
                float2 _735;
                if (draw.sources.y != 0.0)
                {
                    _735 = float2(_1235.x, 1.0 - _1235.y);
                }
                else
                {
                    _735 = _1235;
                }
                float4 _756 = maskImage.sample(maskImageSmplr, _735);
                if (!(draw.flags.w != 0.0))
                {
                    float4 _761 = _756;
                    float3 _765 = _761.xyz * _761.w;
                    float4 _1254 = _761;
                    _1254.x = _765.x;
                    _1254.y = _765.y;
                    _1254.z = _765.z;
                    _756 = _1254;
                }
                bool _669;
                if (draw.flags.z == 2.0)
                {
                    _669 = true;
                }
                else
                {
                    _669 = draw.flags.z == 4.0;
                }
                float _670;
                if (_669)
                {
                    _670 = dot(_756.xyz, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
                }
                else
                {
                    _670 = _756.w;
                }
                if (draw.flags.z == 5.0)
                {
                    _669 = true;
                }
                else
                {
                    _669 = draw.flags.z == 6.0;
                }
                if (_669)
                {
                    float3 _671;
                    if (_756.w > 0.0)
                    {
                        _671 = fast::clamp(_756.xyz / float3(_756.w), float3(0.0), float3(1.0));
                    }
                    else
                    {
                        _671 = float3(0.0);
                    }
                    float _783;
                    if (_671.x <= 0.003130800090730190277099609375)
                    {
                        _783 = 12.9200000762939453125 * _671.x;
                    }
                    else
                    {
                        _783 = (1.05499994754791259765625 * powr(_671.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                    }
                    float _795;
                    if (_671.y <= 0.003130800090730190277099609375)
                    {
                        _795 = 12.9200000762939453125 * _671.y;
                    }
                    else
                    {
                        _795 = (1.05499994754791259765625 * powr(_671.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                    }
                    float _807;
                    if (_671.z <= 0.003130800090730190277099609375)
                    {
                        _807 = 12.9200000762939453125 * _671.z;
                    }
                    else
                    {
                        _807 = (1.05499994754791259765625 * powr(_671.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                    }
                    _670 = dot(float3(_783, _795, _807), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _756.w;
                }
                if (draw.flags.z == 3.0)
                {
                    _669 = true;
                }
                else
                {
                    _669 = draw.flags.z == 4.0;
                }
                if (_669)
                {
                    _669 = true;
                }
                else
                {
                    _669 = draw.flags.z == 6.0;
                }
                if (_669)
                {
                    _670 = 1.0 - _670;
                }
                _586 = _670;
            }
            else
            {
                _586 = 1.0;
            }
            float4 _601 = _585;
            float3 _616 = (_601.xyz * _1236.xyz) + ((float3(_601.w) - _601.xyz) * _1237);
            float4 _1260 = _601;
            _1260.x = _616.x;
            _1260.y = _616.y;
            _1260.z = _616.z;
            float4 _625 = _1260 * _1236.w;
            _585 = _625;
            float4 _587 = (_625 * _586) * float4(draw.tint.xyz * draw.tint.w, draw.tint.w);
            bool _588;
            if (draw.sources.w != 0.0)
            {
                _588 = _587.w > 0.0;
            }
            else
            {
                _588 = false;
            }
            if (_588)
            {
                float3 _656 = fast::clamp(_587.xyz / float3(_587.w), float3(0.0), float3(1.0));
                float _821 = _656.x;
                float _828;
                if (_821 <= 0.003130800090730190277099609375)
                {
                    _828 = 12.9200000762939453125 * _821;
                }
                else
                {
                    _828 = (1.05499994754791259765625 * powr(_821, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _823 = _656.y;
                float _840;
                if (_823 <= 0.003130800090730190277099609375)
                {
                    _840 = 12.9200000762939453125 * _823;
                }
                else
                {
                    _840 = (1.05499994754791259765625 * powr(_823, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _825 = _656.z;
                float _852;
                if (_825 <= 0.003130800090730190277099609375)
                {
                    _852 = 12.9200000762939453125 * _825;
                }
                else
                {
                    _852 = (1.05499994754791259765625 * powr(_825, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float4 _658 = _587;
                float3 _660 = float3(_828, _840, _852) * _658.w;
                float4 _1266 = _658;
                _1266.x = _660.x;
                _1266.y = _660.y;
                _1266.z = _660.z;
                _587 = _1266;
            }
            out.entryPointParam_colorLutFragment = _587;
            break;
        }
        float3 _472 = fast::clamp(_567.xyz / float3(_567.w), float3(0.0), float3(1.0));
        float3 coord;
        if (colorLut.srgbInput > 0.5)
        {
            float _866 = _472.x;
            float _873;
            if (_866 <= 0.003130800090730190277099609375)
            {
                _873 = 12.9200000762939453125 * _866;
            }
            else
            {
                _873 = (1.05499994754791259765625 * powr(_866, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _868 = _472.y;
            float _885;
            if (_868 <= 0.003130800090730190277099609375)
            {
                _885 = 12.9200000762939453125 * _868;
            }
            else
            {
                _885 = (1.05499994754791259765625 * powr(_868, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _870 = _472.z;
            float _897;
            if (_870 <= 0.003130800090730190277099609375)
            {
                _897 = 12.9200000762939453125 * _870;
            }
            else
            {
                _897 = (1.05499994754791259765625 * powr(_870, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            coord = float3(_873, _885, _897);
        }
        else
        {
            coord = _472;
        }
        float maxIdx = colorLut.size - 1.0;
        float blue = coord.z * maxIdx;
        float _489 = floor(blue);
        float uBase = (0.5 + (coord.x * maxIdx)) / (colorLut.size * colorLut.size);
        float v = (0.5 + (coord.y * maxIdx)) / colorLut.size;
        float _505 = (_489 / colorLut.size) + uBase;
        float2 _915;
        if (draw.sources.y != 0.0)
        {
            _915 = float2(_505, 1.0 - v);
        }
        else
        {
            _915 = float2(_505, v);
        }
        float4 _913 = maskImage.sample(maskImageSmplr, _915);
        float _510 = (precise::min(_489 + 1.0, maxIdx) / colorLut.size) + uBase;
        float2 _936;
        if (draw.sources.y != 0.0)
        {
            _936 = float2(_510, 1.0 - v);
        }
        else
        {
            _936 = float2(_510, v);
        }
        float2 _1241 = in.input_maskcoord;
        float4 _1242 = in.input_lightColor;
        float3 _1243 = in.input_darkColor;
        float4 _951 = float4(mix(_472, mix(_913.xyz, maskImage.sample(maskImageSmplr, _936).xyz, float3(blue - _489)), float3(colorLut.intensity)) * _567.w, _567.w);
        float _952;
        if (draw.flags.z != 0.0)
        {
            float2 _1101;
            if (draw.sources.y != 0.0)
            {
                _1101 = float2(_1241.x, 1.0 - _1241.y);
            }
            else
            {
                _1101 = _1241;
            }
            float4 _1122 = maskImage.sample(maskImageSmplr, _1101);
            if (!(draw.flags.w != 0.0))
            {
                float4 _1127 = _1122;
                float3 _1131 = _1127.xyz * _1127.w;
                float4 _1272 = _1127;
                _1272.x = _1131.x;
                _1272.y = _1131.y;
                _1272.z = _1131.z;
                _1122 = _1272;
            }
            bool _1035;
            if (draw.flags.z == 2.0)
            {
                _1035 = true;
            }
            else
            {
                _1035 = draw.flags.z == 4.0;
            }
            float _1036;
            if (_1035)
            {
                _1036 = dot(_1122.xyz, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
            }
            else
            {
                _1036 = _1122.w;
            }
            if (draw.flags.z == 5.0)
            {
                _1035 = true;
            }
            else
            {
                _1035 = draw.flags.z == 6.0;
            }
            if (_1035)
            {
                float3 _1037;
                if (_1122.w > 0.0)
                {
                    _1037 = fast::clamp(_1122.xyz / float3(_1122.w), float3(0.0), float3(1.0));
                }
                else
                {
                    _1037 = float3(0.0);
                }
                float _1149;
                if (_1037.x <= 0.003130800090730190277099609375)
                {
                    _1149 = 12.9200000762939453125 * _1037.x;
                }
                else
                {
                    _1149 = (1.05499994754791259765625 * powr(_1037.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _1161;
                if (_1037.y <= 0.003130800090730190277099609375)
                {
                    _1161 = 12.9200000762939453125 * _1037.y;
                }
                else
                {
                    _1161 = (1.05499994754791259765625 * powr(_1037.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                float _1173;
                if (_1037.z <= 0.003130800090730190277099609375)
                {
                    _1173 = 12.9200000762939453125 * _1037.z;
                }
                else
                {
                    _1173 = (1.05499994754791259765625 * powr(_1037.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
                }
                _1036 = dot(float3(_1149, _1161, _1173), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _1122.w;
            }
            if (draw.flags.z == 3.0)
            {
                _1035 = true;
            }
            else
            {
                _1035 = draw.flags.z == 4.0;
            }
            if (_1035)
            {
                _1035 = true;
            }
            else
            {
                _1035 = draw.flags.z == 6.0;
            }
            if (_1035)
            {
                _1036 = 1.0 - _1036;
            }
            _952 = _1036;
        }
        else
        {
            _952 = 1.0;
        }
        float4 _967 = _951;
        float3 _982 = (_967.xyz * _1242.xyz) + ((float3(_967.w) - _967.xyz) * _1243);
        float4 _1278 = _967;
        _1278.x = _982.x;
        _1278.y = _982.y;
        _1278.z = _982.z;
        float4 _991 = _1278 * _1242.w;
        _951 = _991;
        float4 _953 = (_991 * _952) * float4(draw.tint.xyz * draw.tint.w, draw.tint.w);
        bool _954;
        if (draw.sources.w != 0.0)
        {
            _954 = _953.w > 0.0;
        }
        else
        {
            _954 = false;
        }
        if (_954)
        {
            float3 _1022 = fast::clamp(_953.xyz / float3(_953.w), float3(0.0), float3(1.0));
            float _1187 = _1022.x;
            float _1194;
            if (_1187 <= 0.003130800090730190277099609375)
            {
                _1194 = 12.9200000762939453125 * _1187;
            }
            else
            {
                _1194 = (1.05499994754791259765625 * powr(_1187, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _1189 = _1022.y;
            float _1206;
            if (_1189 <= 0.003130800090730190277099609375)
            {
                _1206 = 12.9200000762939453125 * _1189;
            }
            else
            {
                _1206 = (1.05499994754791259765625 * powr(_1189, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _1191 = _1022.z;
            float _1218;
            if (_1191 <= 0.003130800090730190277099609375)
            {
                _1218 = 12.9200000762939453125 * _1191;
            }
            else
            {
                _1218 = (1.05499994754791259765625 * powr(_1191, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float4 _1024 = _953;
            float3 _1026 = float3(_1194, _1206, _1218) * _1024.w;
            float4 _1284 = _1024;
            _1284.x = _1026.x;
            _1284.y = _1026.y;
            _1284.z = _1026.z;
            _953 = _1284;
        }
        out.entryPointParam_colorLutFragment = _953;
        break;
    } while(false);
    return out;
}

