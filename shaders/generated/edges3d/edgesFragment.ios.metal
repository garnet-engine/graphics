#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

struct EdgeUniforms_std140
{
    float4x4 inverseViewProjection;
    float4 eye;
    float4 settings;
    float4 color;
    float4 pixel;
};

struct edgesFragment_out
{
    float4 entryPointParam_edgesFragment [[color(0)]];
};

fragment edgesFragment_out edgesFragment(constant EdgeUniforms_std140& edges [[buffer(1)]], texture2d<float> depthImage [[texture(0)]], sampler depthImageSmplr [[sampler(0)]], float4 gl_FragCoord [[position]])
{
    edgesFragment_out out = {};
    float2 _14 = floor(gl_FragCoord.xy);
    float2 _28 = float2(1.0, 0.0) * edges.settings.x;
    uint2 _461 = uint2(depthImage.get_width(), depthImage.get_height());
    uint2 _489 = uint2(depthImage.get_width(), depthImage.get_height());
    float2 _82 = float2(0.0, 1.0) * edges.settings.x;
    uint2 _517 = uint2(depthImage.get_width(), depthImage.get_height());
    uint2 _545 = uint2(depthImage.get_width(), depthImage.get_height());
    float2 _89 = float2(1.0, 0.0) * edges.settings.y;
    uint2 _573 = uint2(depthImage.get_width(), depthImage.get_height());
    uint2 _601 = uint2(depthImage.get_width(), depthImage.get_height());
    float2 _94 = float2(0.0, 1.0) * edges.settings.y;
    uint2 _629 = uint2(depthImage.get_width(), depthImage.get_height());
    uint2 _657 = uint2(depthImage.get_width(), depthImage.get_height());
    uint2 _685 = uint2(depthImage.get_width(), depthImage.get_height());
    float4 _701 = depthImage.read(uint2(int3(clamp(int2(_14), int2(0), int2(int(_685.x), int(_685.y)) - int2(1)), 0).xy), 0);
    float _703 = _701.x;
    float4 _704 = float4(depthImage.read(uint2(int3(clamp(int2(_14 - _28), int2(0), int2(int(_461.x), int(_461.y)) - int2(1)), 0).xy), 0).x, depthImage.read(uint2(int3(clamp(int2(_14 + _28), int2(0), int2(int(_489.x), int(_489.y)) - int2(1)), 0).xy), 0).x, depthImage.read(uint2(int3(clamp(int2(_14 - _82), int2(0), int2(int(_517.x), int(_517.y)) - int2(1)), 0).xy), 0).x, depthImage.read(uint2(int3(clamp(int2(_14 + _82), int2(0), int2(int(_545.x), int(_545.y)) - int2(1)), 0).xy), 0).x);
    float4 _705 = float4(depthImage.read(uint2(int3(clamp(int2(_14 - _89), int2(0), int2(int(_573.x), int(_573.y)) - int2(1)), 0).xy), 0).x, depthImage.read(uint2(int3(clamp(int2(_14 + _89), int2(0), int2(int(_601.x), int(_601.y)) - int2(1)), 0).xy), 0).x, depthImage.read(uint2(int3(clamp(int2(_14 - _94), int2(0), int2(int(_629.x), int(_629.y)) - int2(1)), 0).xy), 0).x, depthImage.read(uint2(int3(clamp(int2(_14 + _94), int2(0), int2(int(_657.x), int(_657.y)) - int2(1)), 0).xy), 0).x);
    float2 _902 = (((_14 + float2(0.5)) * edges.pixel.xy) * 2.0) - float2(1.0);
    _902.y = _902.y * edges.pixel.z;
    float4 _908 = edges.inverseViewProjection * float4(_902, _703, 1.0);
    float3 _912 = _908.xyz / float3(_908.w);
    float _724 = distance(_912, edges.eye.xyz);
    float _706 = _724;
    float _707 = 0.0;
    int _708 = 0;
    float _709;
    bool _710;
    bool _711;
    float2 _712;
    float3 _713;
    float _714;
    for (;;)
    {
        bool _727_ladder_break = false;
        do
        {
            if (!(_708 < 4))
            {
                _727_ladder_break = true;
                break;
            }
            if (_708 == 0)
            {
                _712 = float2(-1.0, 0.0);
            }
            else
            {
                if (_708 == 1)
                {
                    _712 = float2(1.0, 0.0);
                }
                else
                {
                    if (_708 == 2)
                    {
                        _712 = float2(0.0, -1.0);
                    }
                    else
                    {
                        _712 = float2(0.0, 1.0);
                    }
                }
            }
            int _751 = _708 ^ 1;
            if (_705[_708] >= _703)
            {
                _709 = _706;
                break;
            }
            float2 _760 = _712 * edges.settings.y;
            float2 _931 = ((((_14 + _760) + float2(0.5)) * edges.pixel.xy) * 2.0) - float2(1.0);
            _931.y = _931.y * edges.pixel.z;
            float4 _937 = edges.inverseViewProjection * float4(_931, _705[_708], 1.0);
            if (_705[_751] < 1.0)
            {
                _710 = _703 < 1.0;
            }
            else
            {
                _710 = false;
            }
            if (_710)
            {
                float2 _960 = ((((_14 - _760) + float2(0.5)) * edges.pixel.xy) * 2.0) - float2(1.0);
                _960.y = _960.y * edges.pixel.z;
                float4 _966 = edges.inverseViewProjection * float4(_960, _705[_751], 1.0);
                _713 = (_912 * 2.0) - (_966.xyz / float3(_966.w));
            }
            else
            {
                _713 = _912;
            }
            float _776 = distance(_937.xyz / float3(_937.w), edges.eye.xyz);
            if (_776 < (distance(_713, edges.eye.xyz) - (edges.eye.w * _724)))
            {
                _711 = _776 < (_724 * (1.0 - edges.eye.w));
            }
            else
            {
                _711 = false;
            }
            if (_711)
            {
                _709 = precise::min(_706, _776);
                _714 = 1.0;
            }
            else
            {
                _709 = _706;
                _714 = _707;
            }
            _707 = _714;
            break;
        } while(false);
        if (_727_ladder_break)
        {
            break;
        }
        _706 = _709;
        _708++;
        continue;
    }
    if (_703 < 1.0)
    {
        int _715 = 0;
        for (;;)
        {
            bool _810_ladder_break = false;
            do
            {
                if (!(_715 < 2))
                {
                    _810_ladder_break = true;
                    break;
                }
                int _816 = 2 * _715;
                int _819 = _816 + 1;
                if (_704[_816] >= 1.0)
                {
                    _710 = true;
                }
                else
                {
                    _710 = _704[_819] >= 1.0;
                }
                if (_710)
                {
                    break;
                }
                if (_715 == 0)
                {
                    _712 = float2(1.0, 0.0);
                }
                else
                {
                    _712 = float2(0.0, 1.0);
                }
                float2 _837 = _712 * edges.settings.x;
                float2 _989 = ((((_14 - _837) + float2(0.5)) * edges.pixel.xy) * 2.0) - float2(1.0);
                _989.y = _989.y * edges.pixel.z;
                float4 _995 = edges.inverseViewProjection * float4(_989, _704[_816], 1.0);
                float3 _840 = _912 - (_995.xyz / float3(_995.w));
                float2 _1018 = ((((_14 + _837) + float2(0.5)) * edges.pixel.xy) * 2.0) - float2(1.0);
                _1018.y = _1018.y * edges.pixel.z;
                float4 _1024 = edges.inverseViewProjection * float4(_1018, _704[_819], 1.0);
                float3 _843 = (_1024.xyz / float3(_1024.w)) - _912;
                float _844 = length(_840);
                float _845 = length(_843);
                if (precise::max(_844, _845) < (6.0 * precise::min(_844, _845)))
                {
                    _711 = dot(_840, _843) < ((edges.settings.z * _844) * _845);
                }
                else
                {
                    _711 = false;
                }
                if (_711)
                {
                    _709 = 1.0;
                }
                else
                {
                    _709 = _707;
                }
                _707 = _709;
                break;
            } while(false);
            if (_810_ladder_break)
            {
                break;
            }
            _715++;
            continue;
        }
    }
    if (edges.settings.w > 0.0)
    {
        _709 = 1.0 - smoothstep(0.60000002384185791015625 * edges.settings.w, edges.settings.w, _706);
    }
    else
    {
        _709 = 1.0;
    }
    float _883 = _707 * _709;
    if (_883 <= 0.0)
    {
        discard_fragment();
    }
    out.entryPointParam_edgesFragment = edges.color * _883;
    return out;
}

