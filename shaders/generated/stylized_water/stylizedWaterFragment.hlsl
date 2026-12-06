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
    float4 draw_lightmap : packoffset(c767);
    float4 draw_lightmapRect : packoffset(c768);
    column_major float4x4 draw_previousViewProjection : packoffset(c769);
    column_major float4x4 draw_previousModel : packoffset(c773);
    float4 draw_probeBoundsMin : packoffset(c777);
    float4 draw_probeBoundsMax : packoffset(c778);
    float4 draw_probeGrid : packoffset(c779);
    float4 draw_clusterParams : packoffset(c780);
    float4 draw_reflectionBoundsMin : packoffset(c781);
    float4 draw_reflectionBoundsMax : packoffset(c782);
    float4 draw_reflectionOrigin : packoffset(c783);
    _Array_std140_vector_float_4_2 draw_morphWeights : packoffset(c784);
    float4 draw_morphParams : packoffset(c786);
    float4 draw_clusterGridParams : packoffset(c787);
    float4 draw_clusterDepthParams : packoffset(c788);
    float4 draw_clusterViewZ : packoffset(c789);
    float4 draw_instanceParams : packoffset(c790);
};

cbuffer StylizedWaterParameters_std140 : register(b9, space0)
{
    float parameters_waveScale : packoffset(c0);
    float parameters_foamDistance : packoffset(c0.y);
    float parameters_reflectionStrength : packoffset(c0.z);
    float parameters_clarity : packoffset(c0.w);
};

Texture2D<float4> sceneDepthImage : register(t8, space0);
SamplerState _sceneDepthImage_sampler : register(s8, space0);
Texture2D<float4> shadowImage : register(t1, space0);
SamplerState _shadowImage_sampler : register(s1, space0);
Texture2D<float4> base : register(t0, space0);
SamplerState _base_sampler : register(s0, space0);

static float4 gl_FragCoord;
static float3 input_worldPosition;
static float4 entryPointParam_stylizedWaterFragment;

struct SPIRV_Cross_Input
{
    float3 input_worldPosition : TEXCOORD0;
    float3 garnet_link1 : TEXCOORD1;
    float2 garnet_link2 : TEXCOORD2;
    float4 garnet_link3 : TEXCOORD3;
    float3 garnet_link4 : TEXCOORD4;
    float2 garnet_link5 : TEXCOORD5;
    float2 garnet_link6 : TEXCOORD6;
    float2 garnet_link7 : TEXCOORD7;
    float4 garnet_link8 : TEXCOORD8;
    float4 garnet_link9 : TEXCOORD9;
    float4 garnet_link10 : TEXCOORD10;
    float4 gl_FragCoord : SV_Position;
};

struct SPIRV_Cross_Output
{
    float4 entryPointParam_stylizedWaterFragment : SV_Target0;
};

uint2 spvTextureSize(Texture2D<float4> Tex, uint Level, out uint Param)
{
    uint2 ret;
    Tex.GetDimensions(Level, ret.x, ret.y, Param);
    return ret;
}

void frag_main()
{
    bool _3159 = false;
    if ((dot(draw_clipPlane.xyz, input_worldPosition) + draw_clipPlane.w) < 0.0f)
    {
        discard;
    }
    float _112 = max(parameters_waveScale, 0.20000000298023223876953125f);
    float _127 = sin((_112 * ((input_worldPosition.x * 0.4799999892711639404296875f) + (input_worldPosition.z * 0.310000002384185791015625f))) + (draw_sceneEnv.data[0].x * 1.4500000476837158203125f));
    float _138 = cos((_112 * ((input_worldPosition.x * 0.829999983310699462890625f) - (input_worldPosition.z * 0.670000016689300537109375f))) - (draw_sceneEnv.data[0].x * 1.85000002384185791015625f));
    float _142 = draw_sceneEnv.data[0].x * 0.2800000011920928955078125f;
    float2 _148 = ((input_worldPosition.xz * 0.4199999868869781494140625f) * _112) + float2(_142, draw_sceneEnv.data[0].x * (-0.20999999344348907470703125f));
    float2 _1776 = floor(_148);
    float2 _1777 = frac(_148);
    float2 _1782 = (_1777 * _1777) * (3.0f.xx - (_1777 * 2.0f));
    float2 _1798 = frac(_1776 * float2(123.339996337890625f, 456.209991455078125f));
    float2 _1803 = _1798 + dot(_1798, _1798 + 45.31999969482421875f.xx).xx;
    float2 _1811 = frac((_1776 + float2(1.0f, 0.0f)) * float2(123.339996337890625f, 456.209991455078125f));
    float2 _1816 = _1811 + dot(_1811, _1811 + 45.31999969482421875f.xx).xx;
    float2 _1824 = frac((_1776 + float2(0.0f, 1.0f)) * float2(123.339996337890625f, 456.209991455078125f));
    float2 _1829 = _1824 + dot(_1824, _1824 + 45.31999969482421875f.xx).xx;
    float2 _1837 = frac((_1776 + 1.0f.xx) * float2(123.339996337890625f, 456.209991455078125f));
    float2 _1842 = _1837 + dot(_1837, _1837 + 45.31999969482421875f.xx).xx;
    float _1790 = _1782.x;
    float w3 = (lerp(lerp(frac(_1803.x * _1803.y), frac(_1816.x * _1816.y), _1790), lerp(frac(_1829.x * _1829.y), frac(_1842.x * _1842.y), _1790), _1782.y) * 2.0f) - 1.0f;
    float3 _213 = normalize(float3(((_127 * 0.04500000178813934326171875f) + (w3 * 0.039999999105930328369140625f)) * _112, 1.0f, ((_138 * 0.04500000178813934326171875f) - (w3 * 0.0350000001490116119384765625f)) * _112));
    float3 _228 = normalize(draw_environment.data[2].xyz - input_worldPosition);
    float _1855;
    do
    {
        uint _1911_dummy_parameter;
        uint2 _1911 = spvTextureSize(sceneDepthImage, uint(0), _1911_dummy_parameter);
        float4 _1902 = sceneDepthImage.Load(int3(int3(clamp(int2(floor(gl_FragCoord.xy)), int2(0, 0), int2(float2(float(_1911.x), float(_1911.y))) - int2(1, 1)), 0).xy, 0));
        float _1904 = _1902.x;
        if (_1904 >= 1.0f)
        {
            _1855 = 1000000.0f;
            break;
        }
        float2 _1870 = ((gl_FragCoord.xy * draw_sceneDepthParams.xy) * 2.0f) - 1.0f.xx;
        _1870.y = _1870.y * draw_sceneDepthParams.w;
        float4 _1880 = mul(draw_inverseViewProjection, float4(_1870, _1904, 1.0f));
        _1855 = length((_1880.xyz / _1880.w.xxx) - input_worldPosition);
        break;
    } while(false);
    float _330 = exp((-_1855) / max(parameters_clarity, 0.25f));
    float absorb = 1.0f - _330;
    float3 deepCol;
    if (length(draw_emission.xyz) > 0.001000000047497451305389404296875f)
    {
        deepCol = draw_emission.xyz;
    }
    else
    {
        deepCol = draw_tint.xyz * 0.2199999988079071044921875f;
    }
    float2 _362 = (input_worldPosition.xz * 0.949999988079071044921875f) + float2(draw_sceneEnv.data[0].x * 0.3499999940395355224609375f, draw_sceneEnv.data[0].x * 0.2199999988079071044921875f);
    float2 _1921 = floor(_362);
    float2 _1922 = frac(_362);
    float2 _1927 = (_1922 * _1922) * (3.0f.xx - (_1922 * 2.0f));
    float2 _1943 = frac(_1921 * float2(123.339996337890625f, 456.209991455078125f));
    float2 _1948 = _1943 + dot(_1943, _1943 + 45.31999969482421875f.xx).xx;
    float2 _1956 = frac((_1921 + float2(1.0f, 0.0f)) * float2(123.339996337890625f, 456.209991455078125f));
    float2 _1961 = _1956 + dot(_1956, _1956 + 45.31999969482421875f.xx).xx;
    float2 _1969 = frac((_1921 + float2(0.0f, 1.0f)) * float2(123.339996337890625f, 456.209991455078125f));
    float2 _1974 = _1969 + dot(_1969, _1969 + 45.31999969482421875f.xx).xx;
    float2 _1982 = frac((_1921 + 1.0f.xx) * float2(123.339996337890625f, 456.209991455078125f));
    float2 _1987 = _1982 + dot(_1982, _1982 + 45.31999969482421875f.xx).xx;
    float _1935 = _1927.x;
    float2 _368 = (input_worldPosition.xz * 1.2999999523162841796875f) - float2(_142, draw_sceneEnv.data[0].x * (-0.310000002384185791015625f));
    float2 _1994 = floor(_368);
    float2 _1995 = frac(_368);
    float2 _2000 = (_1995 * _1995) * (3.0f.xx - (_1995 * 2.0f));
    float2 _2016 = frac(_1994 * float2(123.339996337890625f, 456.209991455078125f));
    float2 _2021 = _2016 + dot(_2016, _2016 + 45.31999969482421875f.xx).xx;
    float2 _2029 = frac((_1994 + float2(1.0f, 0.0f)) * float2(123.339996337890625f, 456.209991455078125f));
    float2 _2034 = _2029 + dot(_2029, _2029 + 45.31999969482421875f.xx).xx;
    float2 _2042 = frac((_1994 + float2(0.0f, 1.0f)) * float2(123.339996337890625f, 456.209991455078125f));
    float2 _2047 = _2042 + dot(_2042, _2042 + 45.31999969482421875f.xx).xx;
    float2 _2055 = frac((_1994 + 1.0f.xx) * float2(123.339996337890625f, 456.209991455078125f));
    float2 _2060 = _2055 + dot(_2055, _2055 + 45.31999969482421875f.xx).xx;
    float _2008 = _2000.x;
    float3 sunDir = normalize(float3(0.4000000059604644775390625f, 0.800000011920928955078125f, 0.4000000059604644775390625f));
    float3 sunRad = 1.0f.xxx;
    int _2072 = int(draw_environment.data[0].w);
    int i = 0;
    float vis;
    float3 _2083;
    float _2084;
    float _2141;
    bool _2142;
    int _2143;
    int _2144;
    float _2145;
    float _2146;
    float4x4 _2147;
    bool _2148;
    bool _2149;
    bool _2150;
    float _2151;
    float4x4 _2152;
    float _2548;
    bool _2549;
    float _2751;
    bool _2752;
    float2 _2953;
    for (;;)
    {
        if (!(i < 8))
        {
            vis = 1.0f;
            break;
        }
        if (i >= _2072)
        {
            vis = 1.0f;
            break;
        }
        if (draw_environment.data[4 + (2 * i)].w == 0.0f)
        {
            int _2087 = 2 * i;
            int _2088 = 4 + _2087;
            bool _2093 = draw_environment.data[_2088].w > 0.0f;
            if (_2093)
            {
                _2083 = draw_environment.data[_2088].xyz - input_worldPosition;
            }
            else
            {
                _2083 = draw_environment.data[_2088].xyz;
            }
            float _2102 = max(length(_2083), 9.9999999747524270787835121154785e-07f);
            sunDir = _2083 / _2102.xxx;
            if (_2093)
            {
                _2084 = max(1.0f - (_2102 / draw_environment.data[_2088].w), 0.0f);
            }
            else
            {
                _2084 = 1.0f;
            }
            if (dot(draw_spotCones.data[i].xyz, draw_spotCones.data[i].xyz) > 0.0f)
            {
                _2084 *= smoothstep(draw_spotCones.data[i].w, draw_environment.data[5 + _2087].w, dot(-sunDir, draw_spotCones.data[i].xyz));
            }
            sunRad = (draw_environment.data[5 + _2087].xyz * _2084) * _2084;
            do
            {
                float _2157 = clamp(sunDir.y, 0.0f, 1.0f);
                float _2159 = frac(52.98291778564453125f * frac(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375f, 0.005837149918079376220703125f)))) * 6.283185482025146484375f;
                if (draw_shadow.w == 4.0f)
                {
                    _2142 = true;
                }
                else
                {
                    _2142 = draw_shadow.w == 5.0f;
                }
                if (_2142)
                {
                    int _2177 = int(draw_cascadeShadow.data[13].x);
                    if (_2177 < 2)
                    {
                        _2141 = 1.0f;
                        break;
                    }
                    float4x4 _2538 = transpose(float4x4(draw_cascadeShadow.data[0], draw_cascadeShadow.data[1], draw_cascadeShadow.data[2], draw_cascadeShadow.data[3]));
                    float4x4 _2542 = transpose(float4x4(draw_cascadeShadow.data[4], draw_cascadeShadow.data[5], draw_cascadeShadow.data[6], draw_cascadeShadow.data[7]));
                    float4x4 _2546 = transpose(float4x4(draw_cascadeShadow.data[8], draw_cascadeShadow.data[9], draw_cascadeShadow.data[10], draw_cascadeShadow.data[11]));
                    float _2208 = 1.0f - _2157;
                    float3 _2212 = input_worldPosition + (float3(0.0f, 1.0f, 0.0f) * (0.0599999986588954925537109375f + (0.10999999940395355224609375f * _2208)));
                    _2143 = 0;
                    for (;;)
                    {
                        if (!(_2143 < 3))
                        {
                            _2144 = -1;
                            _2145 = 0.0f;
                            break;
                        }
                        if (_2143 >= _2177)
                        {
                            _2144 = -1;
                            _2145 = 0.0f;
                            break;
                        }
                        if (_2143 == 0)
                        {
                            _2147 = _2538;
                        }
                        else
                        {
                            if (_2143 == 1)
                            {
                                _2147 = _2542;
                            }
                            else
                            {
                                _2147 = _2546;
                            }
                        }
                        float4 _2237 = mul(_2147, float4(_2212, 1.0f));
                        float _2239 = _2237.w;
                        float3 _2241 = _2237.xyz / _2239.xxx;
                        if (_2239 > 0.0f)
                        {
                            _2142 = abs(_2241.x) <= 0.9900000095367431640625f;
                        }
                        else
                        {
                            _2142 = false;
                        }
                        if (_2142)
                        {
                            _2148 = abs(_2241.y) <= 0.9900000095367431640625f;
                        }
                        else
                        {
                            _2148 = false;
                        }
                        if (_2148)
                        {
                            _2149 = _2241.z >= 0.0f;
                        }
                        else
                        {
                            _2149 = false;
                        }
                        if (_2149)
                        {
                            _2150 = _2241.z <= 1.0f;
                        }
                        else
                        {
                            _2150 = false;
                        }
                        if (_2150)
                        {
                            _2144 = _2143;
                            _2145 = max(abs(_2241.x), abs(_2241.y));
                            break;
                        }
                        _2143++;
                        continue;
                    }
                    if (_2144 < 0)
                    {
                        _2141 = 1.0f;
                        break;
                    }
                    float _2291 = draw_cascadeShadow.data[14].z / float(_2177);
                    float _2296 = draw_cascadeShadow.data[13].y * (1.0f + (1.35000002384185791015625f * _2208));
                    bool _2300 = _2144 == 0;
                    if (_2300)
                    {
                        _2146 = 1.0f;
                    }
                    else
                    {
                        if (_2144 == 1)
                        {
                            _2146 = 1.85000002384185791015625f;
                        }
                        else
                        {
                            _2146 = 3.0f;
                        }
                    }
                    float _2310 = 0.054999999701976776123046875f + (0.0949999988079071044921875f * _2208);
                    if (_2300)
                    {
                        _2147 = _2538;
                    }
                    else
                    {
                        if (_2144 == 1)
                        {
                            _2147 = _2542;
                        }
                        else
                        {
                            _2147 = _2546;
                        }
                    }
                    float4 _2330 = float4(draw_cascadeShadow.data[14].x + (float(_2144) * _2291), draw_cascadeShadow.data[14].y, _2291, draw_cascadeShadow.data[14].w);
                    float _2332 = _2296 * _2146;
                    do
                    {
                        float4 _2560 = mul(_2147, float4(input_worldPosition + (float3(0.0f, 1.0f, 0.0f) * (_2310 * _2146)), 1.0f));
                        float _2562 = _2560.w;
                        float3 _2564 = _2560.xyz / _2562.xxx;
                        if (_2562 <= 0.0f)
                        {
                            _2549 = true;
                        }
                        else
                        {
                            float2 _2568 = abs(_2564.xy);
                            _2549 = any(bool2(_2568.x > 0.99500000476837158203125f.xx.x, _2568.y > 0.99500000476837158203125f.xx.y));
                        }
                        if (_2549)
                        {
                            _2549 = true;
                        }
                        else
                        {
                            _2549 = _2564.z < 0.0f;
                        }
                        if (_2549)
                        {
                            _2549 = true;
                        }
                        else
                        {
                            _2549 = _2564.z > 1.0f;
                        }
                        if (_2549)
                        {
                            _2548 = 1.0f;
                            break;
                        }
                        uint _2710_dummy_parameter;
                        uint2 _2710 = spvTextureSize(shadowImage, uint(0), _2710_dummy_parameter);
                        float2 _2717 = float2(float(_2710.x), float(_2710.y));
                        float2 _2590 = _2330.zw * _2717;
                        float2 _2595 = ((_2564.xy * float2(0.5f, -0.5f)) + 0.5f.xx) * _2590;
                        int _2550 = 0;
                        float _2552 = 0.0f;
                        int _2551 = 0;
                        for (;;)
                        {
                            if (!(_2550 < 8))
                            {
                                break;
                            }
                            float _2720 = float(_2550);
                            float _2726 = (_2720 * 2.3999631404876708984375f) + _2159;
                            float2 _2616 = _2330.xy + (clamp(_2595 + ((float2(cos(_2726), sin(_2726)) * sqrt((_2720 + 0.5f) * 0.125f)) * 5.5f), 0.5f.xx, _2590 - 0.5f.xx) / _2717);
                            float _2618 = _2616.y;
                            _2616.y = lerp(_2618, 1.0f - _2618, draw_options.z);
                            float _2733 = dot(shadowImage.SampleLevel(_shadowImage_sampler, _2616, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
                            if (_2733 < (_2564.z - _2332))
                            {
                                _2552 += _2733;
                                _2551++;
                            }
                            _2550++;
                            continue;
                        }
                        if (_2551 == 0)
                        {
                            _2548 = 1.0f;
                            break;
                        }
                        float _2650 = _2564.z;
                        float _2655 = clamp(1.14999997615814208984375f + (max(_2650 - (_2552 / float(_2551)), 0.0f) * (130.0f / _2146)), 1.14999997615814208984375f, 7.5f);
                        _2550 = 0;
                        float _2554 = 0.0f;
                        for (;;)
                        {
                            if (!(_2550 < 16))
                            {
                                break;
                            }
                            float _2736 = float(_2550);
                            float _2742 = (_2736 * 2.3999631404876708984375f) + _2159;
                            float2 _2673 = _2330.xy + (clamp(_2595 + ((float2(cos(_2742), sin(_2742)) * sqrt((_2736 + 0.5f) * 0.0625f)) * _2655), 0.5f.xx, _2590 - 0.5f.xx) / _2717);
                            float _2675 = _2673.y;
                            _2673.y = lerp(_2675, 1.0f - _2675, draw_options.z);
                            if ((_2650 - _2332) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _2673, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                            {
                                _2552 = 1.0f;
                            }
                            else
                            {
                                _2552 = 0.0f;
                            }
                            _2550++;
                            _2554 += _2552;
                            continue;
                        }
                        _2548 = 1.0f - (draw_cascadeShadow.data[13].z * (_2554 * 0.0625f));
                        break;
                    } while(false);
                    if (draw_cascadeShadow.data[12].w > 0.0f)
                    {
                        _2142 = (_2144 + 1) < _2177;
                    }
                    else
                    {
                        _2142 = false;
                    }
                    if (_2142)
                    {
                        float _2351 = smoothstep(1.0f - draw_cascadeShadow.data[12].w, 1.0f, _2145);
                        if (_2351 > 0.0f)
                        {
                            int _2355 = _2144 + 1;
                            bool _2356 = _2355 == 1;
                            if (_2356)
                            {
                                _2151 = 1.85000002384185791015625f;
                            }
                            else
                            {
                                _2151 = 3.0f;
                            }
                            if (_2356)
                            {
                                _2152 = _2542;
                            }
                            else
                            {
                                _2152 = _2546;
                            }
                            float4 _2370 = float4(draw_cascadeShadow.data[14].x + (float(_2355) * _2291), draw_cascadeShadow.data[14].y, _2291, draw_cascadeShadow.data[14].w);
                            float _2372 = _2296 * _2151;
                            do
                            {
                                float4 _2763 = mul(_2152, float4(input_worldPosition + (float3(0.0f, 1.0f, 0.0f) * (_2310 * _2151)), 1.0f));
                                float _2765 = _2763.w;
                                float3 _2767 = _2763.xyz / _2765.xxx;
                                if (_2765 <= 0.0f)
                                {
                                    _2752 = true;
                                }
                                else
                                {
                                    float2 _2771 = abs(_2767.xy);
                                    _2752 = any(bool2(_2771.x > 0.99500000476837158203125f.xx.x, _2771.y > 0.99500000476837158203125f.xx.y));
                                }
                                if (_2752)
                                {
                                    _2752 = true;
                                }
                                else
                                {
                                    _2752 = _2767.z < 0.0f;
                                }
                                if (_2752)
                                {
                                    _2752 = true;
                                }
                                else
                                {
                                    _2752 = _2767.z > 1.0f;
                                }
                                if (_2752)
                                {
                                    _2751 = 1.0f;
                                    break;
                                }
                                uint _2913_dummy_parameter;
                                uint2 _2913 = spvTextureSize(shadowImage, uint(0), _2913_dummy_parameter);
                                float2 _2920 = float2(float(_2913.x), float(_2913.y));
                                float2 _2793 = _2370.zw * _2920;
                                float2 _2798 = ((_2767.xy * float2(0.5f, -0.5f)) + 0.5f.xx) * _2793;
                                int _2753 = 0;
                                float _2755 = 0.0f;
                                int _2754 = 0;
                                for (;;)
                                {
                                    if (!(_2753 < 8))
                                    {
                                        break;
                                    }
                                    float _2923 = float(_2753);
                                    float _2929 = (_2923 * 2.3999631404876708984375f) + _2159;
                                    float2 _2819 = _2370.xy + (clamp(_2798 + ((float2(cos(_2929), sin(_2929)) * sqrt((_2923 + 0.5f) * 0.125f)) * 5.5f), 0.5f.xx, _2793 - 0.5f.xx) / _2920);
                                    float _2821 = _2819.y;
                                    _2819.y = lerp(_2821, 1.0f - _2821, draw_options.z);
                                    float _2936 = dot(shadowImage.SampleLevel(_shadowImage_sampler, _2819, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
                                    if (_2936 < (_2767.z - _2372))
                                    {
                                        _2755 += _2936;
                                        _2754++;
                                    }
                                    _2753++;
                                    continue;
                                }
                                if (_2754 == 0)
                                {
                                    _2751 = 1.0f;
                                    break;
                                }
                                float _2853 = _2767.z;
                                float _2858 = clamp(1.14999997615814208984375f + (max(_2853 - (_2755 / float(_2754)), 0.0f) * (130.0f / _2151)), 1.14999997615814208984375f, 7.5f);
                                _2753 = 0;
                                float _2757 = 0.0f;
                                for (;;)
                                {
                                    if (!(_2753 < 16))
                                    {
                                        break;
                                    }
                                    float _2939 = float(_2753);
                                    float _2945 = (_2939 * 2.3999631404876708984375f) + _2159;
                                    float2 _2876 = _2370.xy + (clamp(_2798 + ((float2(cos(_2945), sin(_2945)) * sqrt((_2939 + 0.5f) * 0.0625f)) * _2858), 0.5f.xx, _2793 - 0.5f.xx) / _2920);
                                    float _2878 = _2876.y;
                                    _2876.y = lerp(_2878, 1.0f - _2878, draw_options.z);
                                    if ((_2853 - _2372) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _2876, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                                    {
                                        _2755 = 1.0f;
                                    }
                                    else
                                    {
                                        _2755 = 0.0f;
                                    }
                                    _2753++;
                                    _2757 += _2755;
                                    continue;
                                }
                                _2751 = 1.0f - (draw_cascadeShadow.data[13].z * (_2757 * 0.0625f));
                                break;
                            } while(false);
                            _2141 = lerp(_2548, _2751, _2351);
                            break;
                        }
                    }
                    _2141 = _2548;
                    break;
                }
                if (draw_shadow.w == 1.0f)
                {
                    _2142 = true;
                }
                else
                {
                    _2142 = draw_shadow.w == 3.0f;
                }
                if (!_2142)
                {
                    _2141 = 1.0f;
                    break;
                }
                float _2394 = 1.0f - _2157;
                float _2403 = draw_shadow.x * (1.0f + (1.35000002384185791015625f * _2394));
                float4 _2407 = mul(draw_shadowView, float4(input_worldPosition + (float3(0.0f, 1.0f, 0.0f) * (0.054999999701976776123046875f + (0.0949999988079071044921875f * _2394))), 1.0f));
                float _2409 = _2407.w;
                float3 _2411 = _2407.xyz / _2409.xxx;
                if (_2409 <= 0.0f)
                {
                    _2142 = true;
                }
                else
                {
                    float2 _2415 = abs(_2411.xy);
                    _2142 = any(bool2(_2415.x > 0.99500000476837158203125f.xx.x, _2415.y > 0.99500000476837158203125f.xx.y));
                }
                if (_2142)
                {
                    _2142 = true;
                }
                else
                {
                    _2142 = _2411.z < 0.0f;
                }
                if (_2142)
                {
                    _2142 = true;
                }
                else
                {
                    _2142 = _2411.z > 1.0f;
                }
                if (_2142)
                {
                    _2141 = 1.0f;
                    break;
                }
                float2 _2958 = (_2411.xy * float2(0.5f, -0.5f)) + 0.5f.xx;
                if (draw_options.z > 0.0f)
                {
                    _2953 = float2(_2958.x, 1.0f - _2958.y);
                }
                else
                {
                    _2953 = _2958;
                }
                uint _2977_dummy_parameter;
                uint2 _2977 = spvTextureSize(shadowImage, uint(0), _2977_dummy_parameter);
                float2 _2439 = 1.0f.xx / float2(float(_2977.x), float(_2977.y));
                _2143 = 0;
                _2145 = 0.0f;
                _2144 = 0;
                for (;;)
                {
                    if (!(_2143 < 8))
                    {
                        break;
                    }
                    float _2987 = float(_2143);
                    float _2993 = (_2987 * 2.3999631404876708984375f) + _2159;
                    float _3000 = dot(shadowImage.SampleLevel(_shadowImage_sampler, clamp(_2953 + (((float2(cos(_2993), sin(_2993)) * sqrt((_2987 + 0.5f) * 0.125f)) * 6.5f) * _2439), 0.001000000047497451305389404296875f.xx, 0.999000012874603271484375f.xx), 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
                    if (_3000 < (_2411.z - _2403))
                    {
                        _2145 += _3000;
                        _2144++;
                    }
                    _2143++;
                    continue;
                }
                if (_2144 == 0)
                {
                    _2141 = 1.0f;
                    break;
                }
                float _2478 = _2411.z;
                float _2487 = clamp(1.25f + (max(_2478 - (_2145 / float(_2144)), 0.0f) * 140.0f), 1.25f, 8.5f);
                _2143 = 0;
                _2146 = 0.0f;
                for (;;)
                {
                    if (!(_2143 < 16))
                    {
                        break;
                    }
                    float _3003 = float(_2143);
                    float _3009 = (_3003 * 2.3999631404876708984375f) + _2159;
                    if ((_2478 - _2403) > dot(shadowImage.SampleLevel(_shadowImage_sampler, clamp(_2953 + (((float2(cos(_3009), sin(_3009)) * sqrt((_3003 + 0.5f) * 0.0625f)) * _2487) * _2439), 0.001000000047497451305389404296875f.xx, 0.999000012874603271484375f.xx), 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                    {
                        _2145 = 1.0f;
                    }
                    else
                    {
                        _2145 = 0.0f;
                    }
                    _2143++;
                    _2146 += _2145;
                    continue;
                }
                _2141 = 1.0f - (draw_shadow.y * (_2146 * 0.0625f));
                break;
            } while(false);
            vis = _2141;
            break;
        }
        i++;
        continue;
    }
    float3 waterCol = (lerp(draw_tint.xyz, deepCol, absorb.xxx) + (((draw_tint.xyz * pow(lerp(lerp(frac(_1948.x * _1948.y), frac(_1961.x * _1961.y), _1935), lerp(frac(_1974.x * _1974.y), frac(_1987.x * _1987.y), _1935), _1927.y) * lerp(lerp(frac(_2021.x * _2021.y), frac(_2034.x * _2034.y), _2008), lerp(frac(_2047.x * _2047.y), frac(_2060.x * _2060.y), _2008), _2000.y), 1.5f)) * _330) * 1.25f)) * (draw_environment.data[0].xyz + ((sunRad * (0.449999988079071044921875f + (0.550000011920928955078125f * max(dot(_213, sunDir), 0.0f)))) * vis));
    float fresnel = 0.039999999105930328369140625f + (0.959999978542327880859375f * pow(1.0f - max(dot(_213, _228), 0.0f), 4.19999980926513671875f));
    float4 _sampled = base.Sample(_base_sampler, clamp((gl_FragCoord.xy * draw_sceneDepthParams.xy) + (_213.xz * 0.0350000001490116119384765625f), 0.00200000009499490261077880859375f.xx, 0.99800002574920654296875f.xx));
    float _1478 = clamp(_sampled.w, 0.0f, 1.0f);
    float3 _1484 = lerp(draw_environment.data[0].xyz * 1.85000002384185791015625f, (draw_tint.xyz * 0.949999988079071044921875f) + (sunRad * 0.3499999940395355224609375f), 0.550000011920928955078125f.xxx);
    float3 reflRgb;
    if (_1478 > 0.004999999888241291046142578125f)
    {
        reflRgb = _sampled.xyz / _1478.xxx;
    }
    else
    {
        reflRgb = _1484;
    }
    float _1526 = max(parameters_foamDistance, 0.0500000007450580596923828125f);
    float2 _1534 = (input_worldPosition.xz * 1.89999997615814208984375f) + float2(draw_sceneEnv.data[0].x * 0.4000000059604644775390625f, draw_sceneEnv.data[0].x * (-0.300000011920928955078125f));
    float2 _3026 = floor(_1534);
    float2 _3027 = frac(_1534);
    float2 _3032 = (_3027 * _3027) * (3.0f.xx - (_3027 * 2.0f));
    float2 _3048 = frac(_3026 * float2(123.339996337890625f, 456.209991455078125f));
    float2 _3053 = _3048 + dot(_3048, _3048 + 45.31999969482421875f.xx).xx;
    float2 _3061 = frac((_3026 + float2(1.0f, 0.0f)) * float2(123.339996337890625f, 456.209991455078125f));
    float2 _3066 = _3061 + dot(_3061, _3061 + 45.31999969482421875f.xx).xx;
    float2 _3074 = frac((_3026 + float2(0.0f, 1.0f)) * float2(123.339996337890625f, 456.209991455078125f));
    float2 _3079 = _3074 + dot(_3074, _3074 + 45.31999969482421875f.xx).xx;
    float2 _3087 = frac((_3026 + 1.0f.xx) * float2(123.339996337890625f, 456.209991455078125f));
    float2 _3092 = _3087 + dot(_3087, _3087 + 45.31999969482421875f.xx).xx;
    float _3040 = _3032.x;
    float foam = (1.0f - smoothstep(0.0f, _1526, _1855)) * smoothstep(0.2800000011920928955078125f, 0.64999997615814208984375f, lerp(lerp(frac(_3053.x * _3053.y), frac(_3066.x * _3066.y), _3040), lerp(frac(_3079.x * _3079.y), frac(_3092.x * _3092.y), _3040), _3032.y) + ((1.0f - (_1855 / _1526)) * 0.550000011920928955078125f));
    float _1562 = clamp((lerp(0.319999992847442626953125f, 0.959999978542327880859375f, absorb) + (foam * 0.64999997615814208984375f)) + (fresnel * 0.25f), 0.0f, 1.0f);
    float3 _3109 = input_worldPosition - draw_environment.data[2].xyz;
    float _3113 = length(_3109);
    float _3121 = (draw_environment.data[1].w * _3113) * exp(clamp((-(input_worldPosition.y - draw_environment.data[3].x)) * draw_environment.data[2].w, -20.0f, 20.0f));
    float3 _3124 = _3109 / max(_3113, 9.9999999747524270787835121154785e-07f).xxx;
    _3159 = false;
    float3 _3160;
    do
    {
        if (draw_environment.data[3].y <= 0.0f)
        {
            _3159 = true;
            _3160 = draw_environment.data[1].xyz;
            break;
        }
        int _3161 = 0;
        float3 _3162;
        for (;;)
        {
            bool _3179_ladder_break = false;
            do
            {
                if (!(_3161 < int(draw_environment.data[0].w)))
                {
                    _3179_ladder_break = true;
                    break;
                }
                int _3190 = 2 * _3161;
                int _3191 = 4 + _3190;
                if (draw_environment.data[_3191].w != 0.0f)
                {
                    break;
                }
                if (length(draw_environment.data[22].xyz) > 0.0f)
                {
                    _3162 = draw_environment.data[22].xyz;
                }
                else
                {
                    _3162 = draw_environment.data[_3191].xyz;
                }
                float _3214 = draw_environment.data[3].z * draw_environment.data[3].z;
                _3159 = true;
                _3160 = draw_environment.data[1].xyz + ((draw_environment.data[5 + _3190].xyz * draw_environment.data[3].y) * ((1.0f - _3214) / pow(max((1.0f + _3214) - ((2.0f * draw_environment.data[3].z) * dot(_3124, normalize(_3162))), 9.9999997473787516355514526367188e-05f), 1.5f)));
                _3179_ladder_break = true;
                break;
            } while(false);
            if (_3179_ladder_break)
            {
                break;
            }
            _3161++;
            continue;
        }
        if (_3159)
        {
            break;
        }
        _3159 = true;
        _3160 = draw_environment.data[1].xyz;
        break;
    } while(false);
    float3 _3131 = lerp(lerp(lerp(waterCol + (((draw_tint.xyz * sunRad) * ((pow(clamp(dot(_228, (_213 * 0.449999988079071044921875f) - sunDir), 0.0f, 1.0f), 3.0f) * clamp(((_127 + _138) * 0.3499999940395355224609375f) + 0.3499999940395355224609375f, 0.0f, 1.0f)) * vis)) * 0.449999988079071044921875f), lerp(_1484, reflRgb, _1478.xxx), clamp((lerp(0.0599999986588954925537109375f, 0.2800000011920928955078125f, _1478) + (fresnel * parameters_reflectionStrength)) * smoothstep(0.039999999105930328369140625f, 0.3499999940395355224609375f, _1855), 0.0f, 0.7799999713897705078125f).xxx) + (sunRad * ((pow(max(dot(_213, normalize(sunDir + _228)), 0.0f), 180.0f) * vis) * 2.400000095367431640625f)), float3(0.959999978542327880859375f, 0.980000019073486328125f, 1.0f) * (draw_environment.data[0].xyz + (sunRad * 0.699999988079071044921875f)), clamp(foam, 0.0f, 0.920000016689300537109375f).xxx), _3160, (1.0f - exp((-_3121) * _3121)).xxx);
    float _3150 = (draw_environment.data[20].w * length(input_worldPosition - draw_environment.data[2].xyz)) * exp(clamp((-(input_worldPosition.y - draw_environment.data[21].x)) * draw_environment.data[21].y, -20.0f, 20.0f));
    entryPointParam_stylizedWaterFragment = float4(lerp(_3131, draw_environment.data[20].xyz, (1.0f - exp((-_3150) * _3150)).xxx) * _1562, _1562);
}

SPIRV_Cross_Output main(SPIRV_Cross_Input stage_input)
{
    gl_FragCoord = stage_input.gl_FragCoord;
    gl_FragCoord.w = 1.0 / gl_FragCoord.w;
    input_worldPosition = stage_input.input_worldPosition;
    frag_main();
    SPIRV_Cross_Output stage_output;
    stage_output.entryPointParam_stylizedWaterFragment = entryPointParam_stylizedWaterFragment;
    return stage_output;
}
