#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

struct SsaoUniforms_std140
{
    float4x4 inverseViewProjection;
    float4 eye;
    float4 settings;
    float4 pixel;
};

struct ssaoFragment_out
{
    float4 entryPointParam_ssaoFragment [[color(0)]];
};

fragment ssaoFragment_out ssaoFragment(constant SsaoUniforms_std140& ssao [[buffer(1)]], texture2d<float> depthImage [[texture(0)]], sampler depthImageSmplr [[sampler(0)]], float4 gl_FragCoord [[position]])
{
    ssaoFragment_out out = {};
    do
    {
        float2 _49 = floor(gl_FragCoord.xy);
        uint2 _477 = uint2(depthImage.get_width(), depthImage.get_height());
        float4 _493 = depthImage.read(uint2(int3(clamp(int2(_49), int2(0), int2(int(_477.x), int(_477.y)) - int2(1)), 0).xy), 0);
        float _495 = _493.x;
        if (_495 >= 1.0)
        {
            out.entryPointParam_ssaoFragment = float4(0.0, 0.0, 0.0, 1.0);
            break;
        }
        float2 _514 = (((_49 + float2(0.5)) * ssao.pixel.xy) * 2.0) - float2(1.0);
        _514.y = _514.y * ssao.pixel.z;
        float4 _520 = ssao.inverseViewProjection * float4(_514, _495, 1.0);
        float3 _524 = _520.xyz / float3(_520.w);
        uint2 _534 = uint2(depthImage.get_width(), depthImage.get_height());
        float4 _550 = depthImage.read(uint2(int3(clamp(int2(_49 + float2(-1.0, 0.0)), int2(0), int2(int(_534.x), int(_534.y)) - int2(1)), 0).xy), 0);
        float _552 = _550.x;
        uint2 _562 = uint2(depthImage.get_width(), depthImage.get_height());
        float4 _578 = depthImage.read(uint2(int3(clamp(int2(_49 + float2(1.0, 0.0)), int2(0), int2(int(_562.x), int(_562.y)) - int2(1)), 0).xy), 0);
        float _580 = _578.x;
        uint2 _590 = uint2(depthImage.get_width(), depthImage.get_height());
        float4 _606 = depthImage.read(uint2(int3(clamp(int2(_49 + float2(0.0, -1.0)), int2(0), int2(int(_590.x), int(_590.y)) - int2(1)), 0).xy), 0);
        float _608 = _606.x;
        uint2 _618 = uint2(depthImage.get_width(), depthImage.get_height());
        float4 _634 = depthImage.read(uint2(int3(clamp(int2(_49 + float2(0.0, 1.0)), int2(0), int2(int(_618.x), int(_618.y)) - int2(1)), 0).xy), 0);
        float _636 = _634.x;
        float3 _638;
        do
        {
            float2 _719 = (((_49 + float2(-0.5, 0.5)) * ssao.pixel.xy) * 2.0) - float2(1.0);
            _719.y = _719.y * ssao.pixel.z;
            float4 _725 = ssao.inverseViewProjection * float4(_719, _552, 1.0);
            float2 _748 = (((_49 + float2(1.5, 0.5)) * ssao.pixel.xy) * 2.0) - float2(1.0);
            _748.y = _748.y * ssao.pixel.z;
            float4 _754 = ssao.inverseViewProjection * float4(_748, _580, 1.0);
            float2 _777 = (((_49 + float2(0.5, -0.5)) * ssao.pixel.xy) * 2.0) - float2(1.0);
            _777.y = _777.y * ssao.pixel.z;
            float4 _783 = ssao.inverseViewProjection * float4(_777, _608, 1.0);
            float2 _806 = (((_49 + float2(0.5, 1.5)) * ssao.pixel.xy) * 2.0) - float2(1.0);
            _806.y = _806.y * ssao.pixel.z;
            float4 _812 = ssao.inverseViewProjection * float4(_806, _636, 1.0);
            float3 _639;
            if (abs(_580 - _495) < abs(_552 - _495))
            {
                _639 = (_754.xyz / float3(_754.w)) - _524;
            }
            else
            {
                _639 = _524 - (_725.xyz / float3(_725.w));
            }
            float3 _640;
            if (abs(_636 - _495) < abs(_608 - _495))
            {
                _640 = (_812.xyz / float3(_812.w)) - _524;
            }
            else
            {
                _640 = _524 - (_783.xyz / float3(_783.w));
            }
            float3 _682 = cross(_639, _640);
            float _683 = dot(_682, _682);
            if (_683 <= 9.9999999600419720025001879548654e-13)
            {
                _638 = fast::normalize(ssao.eye.xyz - _524);
                break;
            }
            float3 _690 = _682 * rsqrt(_683);
            float3 _641;
            if (dot(_690, ssao.eye.xyz - _524) < 0.0)
            {
                _641 = -_690;
            }
            else
            {
                _641 = _690;
            }
            _638 = _641;
            break;
        } while(false);
        float2 _847 = (((_49 + float2(1.5, 0.5)) * ssao.pixel.xy) * 2.0) - float2(1.0);
        _847.y = _847.y * ssao.pixel.z;
        float4 _853 = ssao.inverseViewProjection * float4(_847, _495, 1.0);
        float _828 = fast::clamp(ssao.settings.x / precise::max(length((_853.xyz / float3(_853.w)) - _524), 9.9999997473787516355514526367188e-06), 2.0, 32.0);
        float _863 = fract(52.98291778564453125 * fract(dot(_49, float2(0.067110560834407806396484375, 0.005837149918079376220703125))));
        int count = int(ssao.eye.w);
        int i = 0;
        float occSum = 0.0;
        float maxOcc;
        float maxOcc_1;
        float _922;
        bool _923;
        for (;;)
        {
            if (!(i < 32))
            {
                break;
            }
            if (i >= count)
            {
                break;
            }
            float _315 = float(i);
            float angle = (_315 + _863) * (6.283185482025146484375 / float(count));
            float2 _323 = float2(cos(angle), sin(angle));
            maxOcc = 0.0;
            int s = 1;
            for (;;)
            {
                bool _25_ladder_break = false;
                do
                {
                    if (!(s <= 2))
                    {
                        _25_ladder_break = true;
                        break;
                    }
                    float2 sq = _49 + (_323 * precise::max((_828 * ((float(s) - 0.5) + (0.5 * fract((_863 * 7.13000011444091796875) + (_315 * 0.37000000476837158203125))))) * 0.5, 1.0));
                    uint2 _873 = uint2(depthImage.get_width(), depthImage.get_height());
                    float4 _889 = depthImage.read(uint2(int3(clamp(int2(sq), int2(0), int2(int(_873.x), int(_873.y)) - int2(1)), 0).xy), 0);
                    float _891 = _889.x;
                    if (_891 >= 1.0)
                    {
                        maxOcc_1 = maxOcc;
                        break;
                    }
                    float2 _910 = (((sq + float2(0.5)) * ssao.pixel.xy) * 2.0) - float2(1.0);
                    _910.y = _910.y * ssao.pixel.z;
                    float4 _916 = ssao.inverseViewProjection * float4(_910, _891, 1.0);
                    do
                    {
                        float3 _930 = (_916.xyz / float3(_916.w)) - _524;
                        float _931 = length(_930);
                        if (_931 < 9.9999997473787516355514526367188e-06)
                        {
                            _923 = true;
                        }
                        else
                        {
                            _923 = _931 > (ssao.settings.x * 1.5);
                        }
                        if (_923)
                        {
                            _922 = 0.0;
                            break;
                        }
                        _922 = precise::max((dot(_930, _638) / _931) - ssao.settings.z, 0.0) * (1.0 - smoothstep(ssao.settings.x * 0.5, ssao.settings.x * 1.5, _931));
                        break;
                    } while(false);
                    maxOcc_1 = precise::max(maxOcc, _922);
                    break;
                } while(false);
                if (_25_ladder_break)
                {
                    break;
                }
                maxOcc = maxOcc_1;
                s++;
                continue;
            }
            i++;
            occSum += maxOcc;
            continue;
        }
        float _427 = fast::clamp(((occSum / float(count)) * 2.0) * ssao.settings.y, 0.0, 1.0);
        if (ssao.settings.w > 0.0)
        {
            maxOcc = _427 * (1.0 - smoothstep(0.60000002384185791015625 * ssao.settings.w, ssao.settings.w, length(_524 - ssao.eye.xyz)));
        }
        else
        {
            maxOcc = _427;
        }
        out.entryPointParam_ssaoFragment = float4(maxOcc, 0.0, 0.0, 1.0);
        break;
    } while(false);
    return out;
}

