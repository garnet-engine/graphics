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

struct ssaoBlurFragment_out
{
    float4 entryPointParam_ssaoBlurFragment [[color(0)]];
};

fragment ssaoBlurFragment_out ssaoBlurFragment(constant SsaoUniforms_std140& ssao [[buffer(1)]], texture2d<float> depthImage [[texture(0)]], texture2d<float> aoImage [[texture(2)]], sampler depthImageSmplr [[sampler(0)]], sampler aoImageSmplr [[sampler(2)]], float4 gl_FragCoord [[position]])
{
    ssaoBlurFragment_out out = {};
    float2 _47 = floor(gl_FragCoord.xy);
    uint2 _295 = uint2(depthImage.get_width(), depthImage.get_height());
    float4 _311 = depthImage.read(uint2(int3(clamp(int2(_47), int2(0), int2(int(_295.x), int(_295.y)) - int2(1)), 0).xy), 0);
    float _313 = _311.x;
    if (_313 >= 1.0)
    {
        discard_fragment();
    }
    float2 _333 = (((_47 + float2(0.5)) * ssao.pixel.xy) * 2.0) - float2(1.0);
    _333.y = _333.y * ssao.pixel.z;
    float4 _339 = ssao.inverseViewProjection * float4(_333, _313, 1.0);
    float _159 = length((_339.xyz / float3(_339.w)) - ssao.eye.xyz);
    float _166 = precise::max(ssao.settings.x * 0.3499999940395355224609375, 0.0500000007450580596923828125);
    int dy = -2;
    float sum = 0.0;
    float total = 0.0;
    for (;;)
    {
        if (!(dy <= 2))
        {
            break;
        }
        int dx = -2;
        float sum_1 = sum;
        float total_1 = total;
        for (;;)
        {
            bool _24_ladder_break = false;
            do
            {
                if (!(dx <= 2))
                {
                    _24_ladder_break = true;
                    break;
                }
                float2 nq = _47 + float2(float(dx), float(dy));
                uint2 _353 = uint2(depthImage.get_width(), depthImage.get_height());
                float4 _369 = depthImage.read(uint2(int3(clamp(int2(nq), int2(0), int2(int(_353.x), int(_353.y)) - int2(1)), 0).xy), 0);
                float _371 = _369.x;
                if (_371 >= 1.0)
                {
                    break;
                }
                float2 _390 = (((nq + float2(0.5)) * ssao.pixel.xy) * 2.0) - float2(1.0);
                _390.y = _390.y * ssao.pixel.z;
                float4 _396 = ssao.inverseViewProjection * float4(_390, _371, 1.0);
                float dd = abs(length((_396.xyz / float3(_396.w)) - ssao.eye.xyz) - _159) / _166;
                float _214 = exp(((-0.125) * float((dx * dx) + (dy * dy))) - (dd * dd));
                uint2 _407 = uint2(aoImage.get_width(), aoImage.get_height());
                sum_1 += (aoImage.read(uint2(int3(clamp(int2(nq), int2(0), int2(int(_407.x), int(_407.y)) - int2(1)), 0).xy), 0).x * _214);
                total_1 += _214;
                break;
            } while(false);
            if (_24_ladder_break)
            {
                break;
            }
            dx++;
            continue;
        }
        dy++;
        sum = sum_1;
        total = total_1;
        continue;
    }
    float _276 = fast::clamp(sum / precise::max(total, 9.9999997473787516355514526367188e-06), 0.0, 1.0);
    if (_276 <= 0.001000000047497451305389404296875)
    {
        discard_fragment();
    }
    out.entryPointParam_ssaoBlurFragment = float4(0.0, 0.0, 0.0, _276);
    return out;
}

