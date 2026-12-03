struct _Array_std140_matrix_float_4_4_32
{
    column_major float4x4 data[32];
};

struct _Array_std140_vector_float_4_23
{
    float4 data[23];
};

struct _Array_std140_matrix_float_4_4_128
{
    column_major float4x4 data[128];
};

struct _Array_std140_vector_float_4_6
{
    float4 data[6];
};

struct _Array_std140_vector_float_4_8
{
    float4 data[8];
};

struct _Array_std140_vector_float_4_48
{
    float4 data[48];
};

struct _Array_std140_vector_float_4_15
{
    float4 data[15];
};

struct _Array_std140_vector_float_4_2
{
    float4 data[2];
};

cbuffer Draw3D_std140 : register(b2, space0)
{
    column_major float4x4 draw_viewProjection : packoffset(c0);
    _Array_std140_matrix_float_4_4_32 draw_models : packoffset(c4);
    float4 draw_tint : packoffset(c132);
    float4 draw_material : packoffset(c133);
    float4 draw_attributes : packoffset(c134);
    float4 draw_uvU : packoffset(c135);
    float4 draw_uvV : packoffset(c136);
    _Array_std140_vector_float_4_23 draw_environment : packoffset(c137);
    float4 draw_options : packoffset(c160);
    column_major float4x4 draw_shadowView : packoffset(c161);
    float4 draw_shadow : packoffset(c165);
    _Array_std140_matrix_float_4_4_128 draw_joints : packoffset(c166);
    float4 draw_physical : packoffset(c678);
    float4 draw_emission : packoffset(c679);
    float4 draw_mapFlags : packoffset(c680);
    _Array_std140_vector_float_4_6 draw_diffuseProbe : packoffset(c681);
    _Array_std140_vector_float_4_8 draw_spotCones : packoffset(c687);
    _Array_std140_vector_float_4_48 draw_boundShadow : packoffset(c695);
    float4 draw_outline : packoffset(c743);
    float4 draw_clipPlane : packoffset(c744);
    column_major float4x4 draw_inverseViewProjection : packoffset(c745);
    float4 draw_sceneDepthParams : packoffset(c749);
    _Array_std140_vector_float_4_15 draw_cascadeShadow : packoffset(c750);
    _Array_std140_vector_float_4_2 draw_sceneEnv : packoffset(c765);
    float4 draw_uvSets : packoffset(c767);
};

cbuffer FoliageWindParameters_std140 : register(b9, space0)
{
    int parameters_mode : packoffset(c0);
    float parameters_swayAmplitude : packoffset(c0.y);
    float parameters_translucency : packoffset(c0.z);
};

Texture2D<float4> base : register(t0, space0);
SamplerState _base_sampler : register(s0, space0);
Texture2D<float4> shadowImage : register(t1, space0);
SamplerState _shadowImage_sampler : register(s1, space0);

static float4 gl_FragCoord;
static float3 input_worldPosition;
static float2 input_texcoord;
static float4 input_vertexColor;
static float3 input_worldNormal;
static float4 entryPointParam_foliageWindFragment;

struct SPIRV_Cross_Input
{
    float3 input_worldPosition : TEXCOORD0;
    float3 input_worldNormal : TEXCOORD1;
    float2 input_texcoord : TEXCOORD2;
    float4 input_vertexColor : TEXCOORD3;
    float3 garnet_link4 : TEXCOORD4;
    float2 garnet_link5 : TEXCOORD5;
    float2 garnet_link6 : TEXCOORD6;
    float2 garnet_link7 : TEXCOORD7;
    float4 gl_FragCoord : SV_Position;
};

struct SPIRV_Cross_Output
{
    float4 entryPointParam_foliageWindFragment : SV_Target0;
};

uint2 spvTextureSize(Texture2D<float4> Tex, uint Level, out uint Param)
{
    uint2 ret;
    Tex.GetDimensions(Level, ret.x, ret.y, Param);
    return ret;
}

void frag_main()
{
    bool _2780 = false;
    if ((dot(draw_clipPlane.xyz, input_worldPosition) + draw_clipPlane.w) < 0.0f)
    {
        discard;
    }
    float amp = max(parameters_swayAmplitude, 0.0199999995529651641845703125f) * max(draw_sceneEnv.data[0].w, 0.3499999940395355224609375f);
    float2 localUV = input_texcoord;
    bool _174 = parameters_mode < 1;
    float push;
    if (_174)
    {
        float _180 = clamp(1.0f - localUV.y, 0.0f, 1.0f);
        if (draw_sceneEnv.data[1].w > 0.00999999977648258209228515625f)
        {
            float2 delta = input_worldPosition.xz - draw_sceneEnv.data[1].xz;
            push = (float(int(sign(delta.x + 9.9999997473787516355514526367188e-05f))) * (1.0f - smoothstep(0.0f, draw_sceneEnv.data[1].w, length(delta)))) * 0.2199999988079071044921875f;
        }
        else
        {
            push = 0.0f;
        }
        float2 _217 = localUV;
        _217.x = clamp(_217.x + ((((sin((draw_sceneEnv.data[0].x * 2.2000000476837158203125f) + (dot(input_worldPosition.xz, draw_sceneEnv.data[0].yz) * 0.449999988079071044921875f)) * 0.064999997615814208984375f) * amp) + push) * (_180 * _180)), 0.00200000009499490261077880859375f, 0.99800002574920654296875f);
        localUV = _217;
    }
    else
    {
        if (parameters_mode < 2)
        {
            float flutter = ((sin(((draw_sceneEnv.data[0].x * 2.599999904632568359375f) + (input_worldPosition.x * 0.699999988079071044921875f)) + (input_worldPosition.z * 0.5f)) * 0.0320000015199184417724609375f) * amp) * length(localUV - 0.5f.xx);
            localUV = clamp(localUV + float2(flutter, flutter * 0.60000002384185791015625f), 0.00200000009499490261077880859375f.xx, 0.99800002574920654296875f.xx);
        }
        else
        {
            float2 _259 = localUV;
            float _262 = clamp(1.0f - _259.y, 0.0f, 1.0f);
            _259.x = clamp(_259.x + (((sin(((draw_sceneEnv.data[0].x * 1.89999997615814208984375f) + (input_worldPosition.x * 0.60000002384185791015625f)) - (_262 * 3.2000000476837158203125f)) * 0.10999999940395355224609375f) * amp) * _262), 0.00200000009499490261077880859375f, 0.99800002574920654296875f);
            localUV = _259;
        }
    }
    float3 _1732 = float3(localUV, 1.0f);
    float _1736 = dot(draw_uvU.xyz, _1732);
    float _1740 = dot(draw_uvV.xyz, _1732);
    float2 _1729;
    if (draw_options.y > 0.0f)
    {
        _1729 = float2(_1736, 1.0f - _1740);
    }
    else
    {
        _1729 = float2(_1736, _1740);
    }
    float4 texel = base.Sample(_base_sampler, _1729);
    bool shadowed;
    if (draw_attributes.z > 0.0f)
    {
        shadowed = texel.w > 0.0f;
    }
    else
    {
        shadowed = false;
    }
    if (shadowed)
    {
        float4 _342 = texel;
        float3 _347 = _342.xyz / _342.w.xxx;
        float4 _2873 = _342;
        _2873.x = _347.x;
        _2873.y = _347.y;
        _2873.z = _347.z;
        texel = _2873;
    }
    float alpha = (draw_tint.w * texel.w) * input_vertexColor.w;
    if (draw_material.x == 1.0f)
    {
        shadowed = alpha < draw_material.y;
    }
    else
    {
        shadowed = false;
    }
    if (shadowed)
    {
        discard;
    }
    float3 albedo_1 = (texel.xyz * draw_tint.xyz) * input_vertexColor.xyz;
    float3 albedo;
    if (_174)
    {
        albedo = albedo_1 * lerp(0.7200000286102294921875f, 0.959999978542327880859375f, clamp(1.0f - localUV.y, 0.0f, 1.0f));
    }
    else
    {
        albedo = albedo_1;
    }
    float3 _20;
    if (length(input_worldNormal) > 9.9999997473787516355514526367188e-05f)
    {
        _20 = normalize(input_worldNormal);
    }
    else
    {
        _20 = float3(0.0f, 1.0f, 0.0f);
    }
    float3 _430 = normalize(draw_environment.data[2].xyz - input_worldPosition);
    int _1773 = int(draw_environment.data[0].w);
    shadowed = false;
    int i = 0;
    float3 lit = albedo * draw_environment.data[0].xyz;
    bool _27;
    float3 _1774;
    float _1775;
    float _1842;
    bool _1843;
    int _1844;
    int _1845;
    float _1846;
    float _1847;
    float4x4 _1848;
    bool _1849;
    bool _1850;
    bool _1851;
    float _1852;
    float4x4 _1853;
    float _2249;
    bool _2250;
    float _2452;
    bool _2453;
    float2 _2654;
    for (;;)
    {
        if (!(i < 8))
        {
            break;
        }
        if (i >= _1773)
        {
            break;
        }
        int _1778 = 2 * i;
        int _1779 = 4 + _1778;
        bool _1784 = draw_environment.data[_1779].w > 0.0f;
        if (_1784)
        {
            _1774 = draw_environment.data[_1779].xyz - input_worldPosition;
        }
        else
        {
            _1774 = draw_environment.data[_1779].xyz;
        }
        float _1793 = max(length(_1774), 9.9999999747524270787835121154785e-07f);
        float3 L = _1774 / _1793.xxx;
        if (_1784)
        {
            _1775 = max(1.0f - (_1793 / draw_environment.data[_1779].w), 0.0f);
        }
        else
        {
            _1775 = 1.0f;
        }
        if (dot(draw_spotCones.data[i].xyz, draw_spotCones.data[i].xyz) > 0.0f)
        {
            _1775 *= smoothstep(draw_spotCones.data[i].w, draw_environment.data[5 + _1778].w, dot(-L, draw_spotCones.data[i].xyz));
        }
        float3 rad = (draw_environment.data[5 + _1778].xyz * _1775) * _1775;
        if (!shadowed)
        {
            _27 = draw_environment.data[4 + (2 * i)].w == 0.0f;
        }
        else
        {
            _27 = false;
        }
        if (_27)
        {
            do
            {
                float _1858 = clamp(dot(_20, L), 0.0f, 1.0f);
                float _1860 = frac(52.98291778564453125f * frac(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375f, 0.005837149918079376220703125f)))) * 6.283185482025146484375f;
                if (draw_shadow.w == 4.0f)
                {
                    _1843 = true;
                }
                else
                {
                    _1843 = draw_shadow.w == 5.0f;
                }
                if (_1843)
                {
                    int _1878 = int(draw_cascadeShadow.data[13].x);
                    if (_1878 < 2)
                    {
                        _1842 = 1.0f;
                        break;
                    }
                    float4x4 _2239 = transpose(float4x4(draw_cascadeShadow.data[0], draw_cascadeShadow.data[1], draw_cascadeShadow.data[2], draw_cascadeShadow.data[3]));
                    float4x4 _2243 = transpose(float4x4(draw_cascadeShadow.data[4], draw_cascadeShadow.data[5], draw_cascadeShadow.data[6], draw_cascadeShadow.data[7]));
                    float4x4 _2247 = transpose(float4x4(draw_cascadeShadow.data[8], draw_cascadeShadow.data[9], draw_cascadeShadow.data[10], draw_cascadeShadow.data[11]));
                    float _1909 = 1.0f - _1858;
                    float3 _1913 = input_worldPosition + (_20 * (0.0599999986588954925537109375f + (0.10999999940395355224609375f * _1909)));
                    _1844 = 0;
                    for (;;)
                    {
                        if (!(_1844 < 3))
                        {
                            _1845 = -1;
                            _1846 = 0.0f;
                            break;
                        }
                        if (_1844 >= _1878)
                        {
                            _1845 = -1;
                            _1846 = 0.0f;
                            break;
                        }
                        if (_1844 == 0)
                        {
                            _1848 = _2239;
                        }
                        else
                        {
                            if (_1844 == 1)
                            {
                                _1848 = _2243;
                            }
                            else
                            {
                                _1848 = _2247;
                            }
                        }
                        float4 _1938 = mul(_1848, float4(_1913, 1.0f));
                        float _1940 = _1938.w;
                        float3 _1942 = _1938.xyz / _1940.xxx;
                        if (_1940 > 0.0f)
                        {
                            _1843 = abs(_1942.x) <= 0.9900000095367431640625f;
                        }
                        else
                        {
                            _1843 = false;
                        }
                        if (_1843)
                        {
                            _1849 = abs(_1942.y) <= 0.9900000095367431640625f;
                        }
                        else
                        {
                            _1849 = false;
                        }
                        if (_1849)
                        {
                            _1850 = _1942.z >= 0.0f;
                        }
                        else
                        {
                            _1850 = false;
                        }
                        if (_1850)
                        {
                            _1851 = _1942.z <= 1.0f;
                        }
                        else
                        {
                            _1851 = false;
                        }
                        if (_1851)
                        {
                            _1845 = _1844;
                            _1846 = max(abs(_1942.x), abs(_1942.y));
                            break;
                        }
                        _1844++;
                        continue;
                    }
                    if (_1845 < 0)
                    {
                        _1842 = 1.0f;
                        break;
                    }
                    float _1992 = draw_cascadeShadow.data[14].z / float(_1878);
                    float _1997 = draw_cascadeShadow.data[13].y * (1.0f + (1.35000002384185791015625f * _1909));
                    bool _2001 = _1845 == 0;
                    if (_2001)
                    {
                        _1847 = 1.0f;
                    }
                    else
                    {
                        if (_1845 == 1)
                        {
                            _1847 = 1.85000002384185791015625f;
                        }
                        else
                        {
                            _1847 = 3.0f;
                        }
                    }
                    float _2011 = 0.054999999701976776123046875f + (0.0949999988079071044921875f * _1909);
                    if (_2001)
                    {
                        _1848 = _2239;
                    }
                    else
                    {
                        if (_1845 == 1)
                        {
                            _1848 = _2243;
                        }
                        else
                        {
                            _1848 = _2247;
                        }
                    }
                    float4 _2031 = float4(draw_cascadeShadow.data[14].x + (float(_1845) * _1992), draw_cascadeShadow.data[14].y, _1992, draw_cascadeShadow.data[14].w);
                    float _2033 = _1997 * _1847;
                    do
                    {
                        float4 _2261 = mul(_1848, float4(input_worldPosition + (_20 * (_2011 * _1847)), 1.0f));
                        float _2263 = _2261.w;
                        float3 _2265 = _2261.xyz / _2263.xxx;
                        if (_2263 <= 0.0f)
                        {
                            _2250 = true;
                        }
                        else
                        {
                            float2 _2269 = abs(_2265.xy);
                            _2250 = any(bool2(_2269.x > 0.99500000476837158203125f.xx.x, _2269.y > 0.99500000476837158203125f.xx.y));
                        }
                        if (_2250)
                        {
                            _2250 = true;
                        }
                        else
                        {
                            _2250 = _2265.z < 0.0f;
                        }
                        if (_2250)
                        {
                            _2250 = true;
                        }
                        else
                        {
                            _2250 = _2265.z > 1.0f;
                        }
                        if (_2250)
                        {
                            _2249 = 1.0f;
                            break;
                        }
                        uint _2411_dummy_parameter;
                        uint2 _2411 = spvTextureSize(shadowImage, uint(0), _2411_dummy_parameter);
                        float2 _2418 = float2(float(_2411.x), float(_2411.y));
                        float2 _2291 = _2031.zw * _2418;
                        float2 _2296 = ((_2265.xy * float2(0.5f, -0.5f)) + 0.5f.xx) * _2291;
                        int _2251 = 0;
                        float _2253 = 0.0f;
                        int _2252 = 0;
                        for (;;)
                        {
                            if (!(_2251 < 8))
                            {
                                break;
                            }
                            float _2421 = float(_2251);
                            float _2427 = (_2421 * 2.3999631404876708984375f) + _1860;
                            float2 _2317 = _2031.xy + (clamp(_2296 + ((float2(cos(_2427), sin(_2427)) * sqrt((_2421 + 0.5f) * 0.125f)) * 5.5f), 0.5f.xx, _2291 - 0.5f.xx) / _2418);
                            float _2319 = _2317.y;
                            _2317.y = lerp(_2319, 1.0f - _2319, draw_options.z);
                            float _2434 = dot(shadowImage.SampleLevel(_shadowImage_sampler, _2317, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
                            if (_2434 < (_2265.z - _2033))
                            {
                                _2253 += _2434;
                                _2252++;
                            }
                            _2251++;
                            continue;
                        }
                        if (_2252 == 0)
                        {
                            _2249 = 1.0f;
                            break;
                        }
                        float _2351 = _2265.z;
                        float _2356 = clamp(1.14999997615814208984375f + (max(_2351 - (_2253 / float(_2252)), 0.0f) * (130.0f / _1847)), 1.14999997615814208984375f, 7.5f);
                        _2251 = 0;
                        float _2255 = 0.0f;
                        for (;;)
                        {
                            if (!(_2251 < 16))
                            {
                                break;
                            }
                            float _2437 = float(_2251);
                            float _2443 = (_2437 * 2.3999631404876708984375f) + _1860;
                            float2 _2374 = _2031.xy + (clamp(_2296 + ((float2(cos(_2443), sin(_2443)) * sqrt((_2437 + 0.5f) * 0.0625f)) * _2356), 0.5f.xx, _2291 - 0.5f.xx) / _2418);
                            float _2376 = _2374.y;
                            _2374.y = lerp(_2376, 1.0f - _2376, draw_options.z);
                            if ((_2351 - _2033) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _2374, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                            {
                                _2253 = 1.0f;
                            }
                            else
                            {
                                _2253 = 0.0f;
                            }
                            _2251++;
                            _2255 += _2253;
                            continue;
                        }
                        _2249 = 1.0f - (draw_cascadeShadow.data[13].z * (_2255 * 0.0625f));
                        break;
                    } while(false);
                    if (draw_cascadeShadow.data[12].w > 0.0f)
                    {
                        _1843 = (_1845 + 1) < _1878;
                    }
                    else
                    {
                        _1843 = false;
                    }
                    if (_1843)
                    {
                        float _2052 = smoothstep(1.0f - draw_cascadeShadow.data[12].w, 1.0f, _1846);
                        if (_2052 > 0.0f)
                        {
                            int _2056 = _1845 + 1;
                            bool _2057 = _2056 == 1;
                            if (_2057)
                            {
                                _1852 = 1.85000002384185791015625f;
                            }
                            else
                            {
                                _1852 = 3.0f;
                            }
                            if (_2057)
                            {
                                _1853 = _2243;
                            }
                            else
                            {
                                _1853 = _2247;
                            }
                            float4 _2071 = float4(draw_cascadeShadow.data[14].x + (float(_2056) * _1992), draw_cascadeShadow.data[14].y, _1992, draw_cascadeShadow.data[14].w);
                            float _2073 = _1997 * _1852;
                            do
                            {
                                float4 _2464 = mul(_1853, float4(input_worldPosition + (_20 * (_2011 * _1852)), 1.0f));
                                float _2466 = _2464.w;
                                float3 _2468 = _2464.xyz / _2466.xxx;
                                if (_2466 <= 0.0f)
                                {
                                    _2453 = true;
                                }
                                else
                                {
                                    float2 _2472 = abs(_2468.xy);
                                    _2453 = any(bool2(_2472.x > 0.99500000476837158203125f.xx.x, _2472.y > 0.99500000476837158203125f.xx.y));
                                }
                                if (_2453)
                                {
                                    _2453 = true;
                                }
                                else
                                {
                                    _2453 = _2468.z < 0.0f;
                                }
                                if (_2453)
                                {
                                    _2453 = true;
                                }
                                else
                                {
                                    _2453 = _2468.z > 1.0f;
                                }
                                if (_2453)
                                {
                                    _2452 = 1.0f;
                                    break;
                                }
                                uint _2614_dummy_parameter;
                                uint2 _2614 = spvTextureSize(shadowImage, uint(0), _2614_dummy_parameter);
                                float2 _2621 = float2(float(_2614.x), float(_2614.y));
                                float2 _2494 = _2071.zw * _2621;
                                float2 _2499 = ((_2468.xy * float2(0.5f, -0.5f)) + 0.5f.xx) * _2494;
                                int _2454 = 0;
                                float _2456 = 0.0f;
                                int _2455 = 0;
                                for (;;)
                                {
                                    if (!(_2454 < 8))
                                    {
                                        break;
                                    }
                                    float _2624 = float(_2454);
                                    float _2630 = (_2624 * 2.3999631404876708984375f) + _1860;
                                    float2 _2520 = _2071.xy + (clamp(_2499 + ((float2(cos(_2630), sin(_2630)) * sqrt((_2624 + 0.5f) * 0.125f)) * 5.5f), 0.5f.xx, _2494 - 0.5f.xx) / _2621);
                                    float _2522 = _2520.y;
                                    _2520.y = lerp(_2522, 1.0f - _2522, draw_options.z);
                                    float _2637 = dot(shadowImage.SampleLevel(_shadowImage_sampler, _2520, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
                                    if (_2637 < (_2468.z - _2073))
                                    {
                                        _2456 += _2637;
                                        _2455++;
                                    }
                                    _2454++;
                                    continue;
                                }
                                if (_2455 == 0)
                                {
                                    _2452 = 1.0f;
                                    break;
                                }
                                float _2554 = _2468.z;
                                float _2559 = clamp(1.14999997615814208984375f + (max(_2554 - (_2456 / float(_2455)), 0.0f) * (130.0f / _1852)), 1.14999997615814208984375f, 7.5f);
                                _2454 = 0;
                                float _2458 = 0.0f;
                                for (;;)
                                {
                                    if (!(_2454 < 16))
                                    {
                                        break;
                                    }
                                    float _2640 = float(_2454);
                                    float _2646 = (_2640 * 2.3999631404876708984375f) + _1860;
                                    float2 _2577 = _2071.xy + (clamp(_2499 + ((float2(cos(_2646), sin(_2646)) * sqrt((_2640 + 0.5f) * 0.0625f)) * _2559), 0.5f.xx, _2494 - 0.5f.xx) / _2621);
                                    float _2579 = _2577.y;
                                    _2577.y = lerp(_2579, 1.0f - _2579, draw_options.z);
                                    if ((_2554 - _2073) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _2577, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                                    {
                                        _2456 = 1.0f;
                                    }
                                    else
                                    {
                                        _2456 = 0.0f;
                                    }
                                    _2454++;
                                    _2458 += _2456;
                                    continue;
                                }
                                _2452 = 1.0f - (draw_cascadeShadow.data[13].z * (_2458 * 0.0625f));
                                break;
                            } while(false);
                            _1842 = lerp(_2249, _2452, _2052);
                            break;
                        }
                    }
                    _1842 = _2249;
                    break;
                }
                if (draw_shadow.w == 1.0f)
                {
                    _1843 = true;
                }
                else
                {
                    _1843 = draw_shadow.w == 3.0f;
                }
                if (!_1843)
                {
                    _1842 = 1.0f;
                    break;
                }
                float _2095 = 1.0f - _1858;
                float _2104 = draw_shadow.x * (1.0f + (1.35000002384185791015625f * _2095));
                float4 _2108 = mul(draw_shadowView, float4(input_worldPosition + (_20 * (0.054999999701976776123046875f + (0.0949999988079071044921875f * _2095))), 1.0f));
                float _2110 = _2108.w;
                float3 _2112 = _2108.xyz / _2110.xxx;
                if (_2110 <= 0.0f)
                {
                    _1843 = true;
                }
                else
                {
                    float2 _2116 = abs(_2112.xy);
                    _1843 = any(bool2(_2116.x > 0.99500000476837158203125f.xx.x, _2116.y > 0.99500000476837158203125f.xx.y));
                }
                if (_1843)
                {
                    _1843 = true;
                }
                else
                {
                    _1843 = _2112.z < 0.0f;
                }
                if (_1843)
                {
                    _1843 = true;
                }
                else
                {
                    _1843 = _2112.z > 1.0f;
                }
                if (_1843)
                {
                    _1842 = 1.0f;
                    break;
                }
                float2 _2659 = (_2112.xy * float2(0.5f, -0.5f)) + 0.5f.xx;
                if (draw_options.z > 0.0f)
                {
                    _2654 = float2(_2659.x, 1.0f - _2659.y);
                }
                else
                {
                    _2654 = _2659;
                }
                uint _2678_dummy_parameter;
                uint2 _2678 = spvTextureSize(shadowImage, uint(0), _2678_dummy_parameter);
                float2 _2140 = 1.0f.xx / float2(float(_2678.x), float(_2678.y));
                _1844 = 0;
                _1846 = 0.0f;
                _1845 = 0;
                for (;;)
                {
                    if (!(_1844 < 8))
                    {
                        break;
                    }
                    float _2688 = float(_1844);
                    float _2694 = (_2688 * 2.3999631404876708984375f) + _1860;
                    float _2701 = dot(shadowImage.SampleLevel(_shadowImage_sampler, clamp(_2654 + (((float2(cos(_2694), sin(_2694)) * sqrt((_2688 + 0.5f) * 0.125f)) * 6.5f) * _2140), 0.001000000047497451305389404296875f.xx, 0.999000012874603271484375f.xx), 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
                    if (_2701 < (_2112.z - _2104))
                    {
                        _1846 += _2701;
                        _1845++;
                    }
                    _1844++;
                    continue;
                }
                if (_1845 == 0)
                {
                    _1842 = 1.0f;
                    break;
                }
                float _2179 = _2112.z;
                float _2188 = clamp(1.25f + (max(_2179 - (_1846 / float(_1845)), 0.0f) * 140.0f), 1.25f, 8.5f);
                _1844 = 0;
                _1847 = 0.0f;
                for (;;)
                {
                    if (!(_1844 < 16))
                    {
                        break;
                    }
                    float _2704 = float(_1844);
                    float _2710 = (_2704 * 2.3999631404876708984375f) + _1860;
                    if ((_2179 - _2104) > dot(shadowImage.SampleLevel(_shadowImage_sampler, clamp(_2654 + (((float2(cos(_2710), sin(_2710)) * sqrt((_2704 + 0.5f) * 0.0625f)) * _2188) * _2140), 0.001000000047497451305389404296875f.xx, 0.999000012874603271484375f.xx), 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                    {
                        _1846 = 1.0f;
                    }
                    else
                    {
                        _1846 = 0.0f;
                    }
                    _1844++;
                    _1847 += _1846;
                    continue;
                }
                _1842 = 1.0f - (draw_shadow.y * (_1847 * 0.0625f));
                break;
            } while(false);
            push = _1842;
            shadowed = true;
        }
        else
        {
            push = 1.0f;
        }
        i++;
        lit += (((albedo * rad) * (max((dot(_20, L) + 0.3499999940395355224609375f) * 0.740740716457366943359375f, 0.0f) + (pow(clamp(dot(_430, -L), 0.0f, 1.0f), 2.5f) * parameters_translucency))) * push);
        continue;
    }
    float3 _2730 = input_worldPosition - draw_environment.data[2].xyz;
    float _2734 = length(_2730);
    float _2742 = (draw_environment.data[1].w * _2734) * exp(clamp((-(input_worldPosition.y - draw_environment.data[3].x)) * draw_environment.data[2].w, -20.0f, 20.0f));
    float3 _2745 = _2730 / max(_2734, 9.9999999747524270787835121154785e-07f).xxx;
    _2780 = false;
    float3 _2781;
    do
    {
        if (draw_environment.data[3].y <= 0.0f)
        {
            _2780 = true;
            _2781 = draw_environment.data[1].xyz;
            break;
        }
        int _2782 = 0;
        float3 _2783;
        for (;;)
        {
            bool _2800_ladder_break = false;
            do
            {
                if (!(_2782 < int(draw_environment.data[0].w)))
                {
                    _2800_ladder_break = true;
                    break;
                }
                int _2811 = 2 * _2782;
                int _2812 = 4 + _2811;
                if (draw_environment.data[_2812].w != 0.0f)
                {
                    break;
                }
                if (length(draw_environment.data[22].xyz) > 0.0f)
                {
                    _2783 = draw_environment.data[22].xyz;
                }
                else
                {
                    _2783 = draw_environment.data[_2812].xyz;
                }
                float _2835 = draw_environment.data[3].z * draw_environment.data[3].z;
                _2780 = true;
                _2781 = draw_environment.data[1].xyz + ((draw_environment.data[5 + _2811].xyz * draw_environment.data[3].y) * ((1.0f - _2835) / pow(max((1.0f + _2835) - ((2.0f * draw_environment.data[3].z) * dot(_2745, normalize(_2783))), 9.9999997473787516355514526367188e-05f), 1.5f)));
                _2800_ladder_break = true;
                break;
            } while(false);
            if (_2800_ladder_break)
            {
                break;
            }
            _2782++;
            continue;
        }
        if (_2780)
        {
            break;
        }
        _2780 = true;
        _2781 = draw_environment.data[1].xyz;
        break;
    } while(false);
    float _2771 = (draw_environment.data[20].w * length(input_worldPosition - draw_environment.data[2].xyz)) * exp(clamp((-(input_worldPosition.y - draw_environment.data[21].x)) * draw_environment.data[21].y, -20.0f, 20.0f));
    entryPointParam_foliageWindFragment = float4(lerp(lerp(lit, _2781, (1.0f - exp((-_2742) * _2742)).xxx), draw_environment.data[20].xyz, (1.0f - exp((-_2771) * _2771)).xxx) * alpha, alpha);
}

SPIRV_Cross_Output main(SPIRV_Cross_Input stage_input)
{
    gl_FragCoord = stage_input.gl_FragCoord;
    gl_FragCoord.w = 1.0 / gl_FragCoord.w;
    input_worldPosition = stage_input.input_worldPosition;
    input_texcoord = stage_input.input_texcoord;
    input_vertexColor = stage_input.input_vertexColor;
    input_worldNormal = stage_input.input_worldNormal;
    frag_main();
    SPIRV_Cross_Output stage_output;
    stage_output.entryPointParam_foliageWindFragment = entryPointParam_foliageWindFragment;
    return stage_output;
}
