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

cbuffer StylizedLitParameters_std140 : register(b9, space0)
{
    float parameters_waterY : packoffset(c0);
    int parameters_wetLine : packoffset(c0.y);
    float parameters_specularStrength : packoffset(c0.z);
    float parameters_worldVariation : packoffset(c0.w);
};

Texture2D<float4> normalMap : register(t4, space0);
SamplerState _normalMap_sampler : register(s4, space0);
Texture2D<float4> base : register(t0, space0);
SamplerState _base_sampler : register(s0, space0);
Texture2D<float4> shadowImage : register(t1, space0);
SamplerState _shadowImage_sampler : register(s1, space0);

static float4 gl_FragCoord;
static bool gl_FrontFacing;
static float3 input_worldPosition;
static float2 input_texcoord;
static float3 input_worldNormal;
static float4 input_vertexColor;
static float4 entryPointParam_stylizedLitFragment;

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
    bool gl_FrontFacing : SV_IsFrontFace;
};

struct SPIRV_Cross_Output
{
    float4 entryPointParam_stylizedLitFragment : SV_Target0;
};

uint2 spvTextureSize(Texture2D<float4> Tex, uint Level, out uint Param)
{
    uint2 ret;
    Tex.GetDimensions(Level, ret.x, ret.y, Param);
    return ret;
}

void frag_main()
{
    bool _3465 = false;
    float3 _2181 = float3(input_texcoord, 1.0f);
    float _2185 = dot(draw_uvU.xyz, _2181);
    float _2189 = dot(draw_uvV.xyz, _2181);
    float2 _2178;
    if (draw_options.y > 0.0f)
    {
        _2178 = float2(_2185, 1.0f - _2189);
    }
    else
    {
        _2178 = float2(_2185, _2189);
    }
    float3 _2203 = ddx(input_worldPosition);
    float3 _2210 = ddy(input_worldPosition);
    float3 _2207 = -_2210;
    float2 _2213 = ddx(_2178);
    float2 _2220 = ddy(_2178);
    float2 _2217 = -_2220;
    if ((dot(draw_clipPlane.xyz, input_worldPosition) + draw_clipPlane.w) < 0.0f)
    {
        discard;
    }
    float3 geomN;
    if (length(input_worldNormal) > 9.9999997473787516355514526367188e-05f)
    {
        geomN = normalize(input_worldNormal);
    }
    else
    {
        geomN = normalize(cross(_2203, _2207));
    }
    if (!gl_FrontFacing)
    {
        geomN = -geomN;
    }
    float3 _301 = normalize(draw_environment.data[2].xyz - input_worldPosition);
    bool hasNormal_1 = abs(draw_mapFlags.y) > 0.5f;
    float nScale;
    if (draw_physical.x > 0.5f)
    {
        nScale = draw_physical.w;
    }
    else
    {
        nScale = 1.0f;
    }
    float pomScale;
    if (draw_physical.x > 0.5f)
    {
        pomScale = clamp(draw_emission.w, 0.0f, 2.0f);
    }
    else
    {
        pomScale = 0.699999988079071044921875f;
    }
    float3 N;
    float3 T;
    float3 B;
    float mapDepth;
    float curLayer;
    int i;
    float2 curUV;
    bool hasNormal;
    if (hasNormal_1)
    {
        float3 _338 = cross(_2207, geomN);
        float3 _340 = cross(geomN, _2203);
        float3 T_1 = (_338 * _2213.x) + (_340 * _2217.x);
        float3 B_1 = (_338 * _2213.y) + (_340 * _2217.y);
        float _353 = max(dot(T_1, T_1), dot(B_1, B_1));
        if (_353 > 1.0000000133514319600180897396058e-10f)
        {
            float _357 = rsqrt(_353);
            float3 T_2 = T_1 * _357;
            float3 B_2 = B_1 * _357;
            float pomDepth = pomScale * 0.01400000043213367462158203125f;
            if (pomDepth > 0.0005000000237487256526947021484375f)
            {
                float2 deltaUV = ((float2(dot(T_2, _301), dot(B_2, _301)) / max(abs(dot(geomN, _301)), 0.449999988079071044921875f).xx) * pomDepth) * 0.16666667163372039794921875f.xx;
                float2 _2238;
                if (draw_mapFlags.y < 0.0f)
                {
                    _2238 = float2(_2178.x, 1.0f - _2178.y);
                }
                else
                {
                    _2238 = _2178;
                }
                mapDepth = 1.0f - normalMap.SampleGrad(_normalMap_sampler, _2238, _2213, _2217).w;
                i = 0;
                curLayer = 0.0f;
                curUV = _2178;
                float2 _2250;
                for (;;)
                {
                    if (!(i < 6))
                    {
                        break;
                    }
                    if (curLayer >= mapDepth)
                    {
                        break;
                    }
                    float2 curUV_1 = curUV - deltaUV;
                    if (draw_mapFlags.y < 0.0f)
                    {
                        _2250 = float2(curUV_1.x, 1.0f - curUV_1.y);
                    }
                    else
                    {
                        _2250 = curUV_1;
                    }
                    mapDepth = 1.0f - normalMap.SampleGrad(_normalMap_sampler, _2250, _2213, _2217).w;
                    i++;
                    curLayer += 0.16666667163372039794921875f;
                    curUV = curUV_1;
                    continue;
                }
                float2 prevUV = curUV + deltaUV;
                float afterD = mapDepth - curLayer;
                float2 _2262;
                if (draw_mapFlags.y < 0.0f)
                {
                    _2262 = float2(prevUV.x, 1.0f - prevUV.y);
                }
                else
                {
                    _2262 = prevUV;
                }
                curUV = lerp(curUV, prevUV, clamp(afterD / max(afterD - (1.16666662693023681640625f - (normalMap.SampleGrad(_normalMap_sampler, _2262, _2213, _2217).w + curLayer)), 9.9999997473787516355514526367188e-05f), 0.0f, 1.0f).xx);
            }
            else
            {
                curUV = _2178;
            }
            float2 _2274;
            if (draw_mapFlags.y < 0.0f)
            {
                _2274 = float2(curUV.x, 1.0f - curUV.y);
            }
            else
            {
                _2274 = curUV;
            }
            float4 _sampled = normalMap.SampleGrad(_normalMap_sampler, _2274, _2213, _2217);
            float curH = _sampled.w;
            float2 _483 = ((_sampled.xy * 2.0f) - 1.0f.xx) * (nScale * 1.5499999523162841796875f);
            hasNormal = hasNormal_1;
            N = normalize(((T_2 * _483.x) + (B_2 * _483.y)) + (geomN * max((_sampled.z * 2.0f) - 1.0f, 0.25f)));
            mapDepth = lerp(0.839999973773956298828125f, 1.03999996185302734375f, curH);
            curLayer = curH;
            T = T_2;
            B = B_2;
        }
        else
        {
            curUV = _2178;
            hasNormal = false;
            N = geomN;
            mapDepth = 1.0f;
            curLayer = 0.5f;
            T = T_1;
            B = B_1;
        }
    }
    else
    {
        curUV = _2178;
        hasNormal = hasNormal_1;
        N = geomN;
        mapDepth = 1.0f;
        curLayer = 0.5f;
        T = float3(1.0f, 0.0f, 0.0f);
        B = float3(0.0f, 0.0f, 1.0f);
    }
    float4 texel = base.SampleGrad(_base_sampler, curUV, _2213, _2217);
    bool isFoliageCard;
    if (draw_attributes.z > 0.0f)
    {
        isFoliageCard = texel.w > 0.0f;
    }
    else
    {
        isFoliageCard = false;
    }
    if (isFoliageCard)
    {
        float4 _553 = texel;
        float3 _558 = _553.xyz / _553.w.xxx;
        float4 _3560 = _553;
        _3560.x = _558.x;
        _3560.y = _558.y;
        _3560.z = _558.z;
        texel = _3560;
    }
    float alpha = (draw_tint.w * texel.w) * input_vertexColor.w;
    if (draw_material.x == 1.0f)
    {
        isFoliageCard = alpha < draw_material.y;
    }
    else
    {
        isFoliageCard = false;
    }
    if (isFoliageCard)
    {
        discard;
    }
    float3 albedo_1 = (texel.xyz * draw_tint.xyz) * input_vertexColor.xyz;
    float3 albedo;
    if (parameters_worldVariation > 0.0f)
    {
        float2 _618 = (input_worldPosition.xz * 0.0900000035762786865234375f) + float2(input_worldPosition.y * 0.14000000059604644775390625f, 3.099999904632568359375f);
        float2 _2288 = floor(_618);
        float2 _2289 = frac(_618);
        float2 _2294 = (_2289 * _2289) * (3.0f.xx - (_2289 * 2.0f));
        float2 _2310 = frac(_2288 * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2315 = _2310 + dot(_2310, _2310 + 45.31999969482421875f.xx).xx;
        float2 _2323 = frac((_2288 + float2(1.0f, 0.0f)) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2328 = _2323 + dot(_2323, _2323 + 45.31999969482421875f.xx).xx;
        float2 _2336 = frac((_2288 + float2(0.0f, 1.0f)) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2341 = _2336 + dot(_2336, _2336 + 45.31999969482421875f.xx).xx;
        float2 _2349 = frac((_2288 + 1.0f.xx) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2354 = _2349 + dot(_2349, _2349 + 45.31999969482421875f.xx).xx;
        float _2302 = _2294.x;
        float2 _674 = (input_worldPosition.xz * 0.3400000035762786865234375f) - float2(input_worldPosition.y * 0.2800000011920928955078125f, 7.30000019073486328125f);
        float2 _2361 = floor(_674);
        float2 _2362 = frac(_674);
        float2 _2367 = (_2362 * _2362) * (3.0f.xx - (_2362 * 2.0f));
        float2 _2383 = frac(_2361 * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2388 = _2383 + dot(_2383, _2383 + 45.31999969482421875f.xx).xx;
        float2 _2396 = frac((_2361 + float2(1.0f, 0.0f)) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2401 = _2396 + dot(_2396, _2396 + 45.31999969482421875f.xx).xx;
        float2 _2409 = frac((_2361 + float2(0.0f, 1.0f)) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2414 = _2409 + dot(_2409, _2409 + 45.31999969482421875f.xx).xx;
        float2 _2422 = frac((_2361 + 1.0f.xx) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2427 = _2422 + dot(_2422, _2422 + 45.31999969482421875f.xx).xx;
        float _2375 = _2367.x;
        albedo = albedo_1 * (1.0f + (((((lerp(lerp(frac(_2315.x * _2315.y), frac(_2328.x * _2328.y), _2302), lerp(frac(_2341.x * _2341.y), frac(_2354.x * _2354.y), _2302), _2294.y) - 0.5f) * 0.64999997615814208984375f) + ((lerp(lerp(frac(_2388.x * _2388.y), frac(_2401.x * _2401.y), _2375), lerp(frac(_2414.x * _2414.y), frac(_2427.x * _2427.y), _2375), _2367.y) - 0.5f) * 0.3499999940395355224609375f)) * parameters_worldVariation) * 1.39999997615814208984375f));
    }
    else
    {
        albedo = albedo_1;
    }
    float rough;
    if (draw_physical.x > 0.5f)
    {
        rough = draw_physical.z;
    }
    else
    {
        rough = 0.7200000286102294921875f;
    }
    if (parameters_wetLine != 0)
    {
        float wet = 1.0f - smoothstep(-0.07999999821186065673828125f, 0.36000001430511474609375f, input_worldPosition.y - parameters_waterY);
        rough = lerp(rough, 0.14000000059604644775390625f, wet);
        albedo *= lerp(1.0f, 0.62000000476837158203125f, wet);
    }
    if (draw_material.x == 1.0f)
    {
        isFoliageCard = !hasNormal;
    }
    else
    {
        isFoliageCard = false;
    }
    if (isFoliageCard)
    {
        N = normalize(lerp(N, float3(0.0f, 1.0f, 0.0f), 0.64999997615814208984375f.xxx));
    }
    int _2446 = int(draw_environment.data[0].w);
    bool shadowed = false;
    float mainSunMask = 0.0f;
    i = 0;
    float3 direct = 0.0f.xxx;
    float3 specTotal = 0.0f.xxx;
    bool _38;
    float microShadow;
    float ndlSun;
    float mainSunMask_1;
    float3 _42;
    bool _43;
    float wrap;
    float3 _2447;
    float _2448;
    float _2515;
    bool _2516;
    int _2517;
    int _2518;
    float _2519;
    float _2520;
    float4x4 _2521;
    bool _2522;
    bool _2523;
    bool _2524;
    float _2525;
    float4x4 _2526;
    float _2922;
    bool _2923;
    float _3125;
    bool _3126;
    float2 _3327;
    float2 _3391;
    for (;;)
    {
        if (!(i < 8))
        {
            break;
        }
        if (i >= _2446)
        {
            break;
        }
        int _2451 = 2 * i;
        int _2452 = 4 + _2451;
        bool _2457 = draw_environment.data[_2452].w > 0.0f;
        if (_2457)
        {
            _2447 = draw_environment.data[_2452].xyz - input_worldPosition;
        }
        else
        {
            _2447 = draw_environment.data[_2452].xyz;
        }
        float _2466 = max(length(_2447), 9.9999999747524270787835121154785e-07f);
        float3 L = _2447 / _2466.xxx;
        if (_2457)
        {
            _2448 = max(1.0f - (_2466 / draw_environment.data[_2452].w), 0.0f);
        }
        else
        {
            _2448 = 1.0f;
        }
        if (dot(draw_spotCones.data[i].xyz, draw_spotCones.data[i].xyz) > 0.0f)
        {
            _2448 *= smoothstep(draw_spotCones.data[i].w, draw_environment.data[5 + _2451].w, dot(-L, draw_spotCones.data[i].xyz));
        }
        float3 rad = (draw_environment.data[5 + _2451].xyz * _2448) * _2448;
        if (!shadowed)
        {
            _38 = draw_environment.data[4 + (2 * i)].w == 0.0f;
        }
        else
        {
            _38 = false;
        }
        if (_38)
        {
            if (isFoliageCard)
            {
                _42 = float3(0.0f, 1.0f, 0.0f);
            }
            else
            {
                _42 = geomN;
            }
            do
            {
                float _2531 = clamp(dot(_42, L), 0.0f, 1.0f);
                float _2533 = frac(52.98291778564453125f * frac(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375f, 0.005837149918079376220703125f)))) * 6.283185482025146484375f;
                if (draw_shadow.w == 4.0f)
                {
                    _2516 = true;
                }
                else
                {
                    _2516 = draw_shadow.w == 5.0f;
                }
                if (_2516)
                {
                    int _2551 = int(draw_cascadeShadow.data[13].x);
                    if (_2551 < 2)
                    {
                        _2515 = 1.0f;
                        break;
                    }
                    float4x4 _2912 = transpose(float4x4(draw_cascadeShadow.data[0], draw_cascadeShadow.data[1], draw_cascadeShadow.data[2], draw_cascadeShadow.data[3]));
                    float4x4 _2916 = transpose(float4x4(draw_cascadeShadow.data[4], draw_cascadeShadow.data[5], draw_cascadeShadow.data[6], draw_cascadeShadow.data[7]));
                    float4x4 _2920 = transpose(float4x4(draw_cascadeShadow.data[8], draw_cascadeShadow.data[9], draw_cascadeShadow.data[10], draw_cascadeShadow.data[11]));
                    float _2582 = 1.0f - _2531;
                    float3 _2586 = input_worldPosition + (_42 * (0.0599999986588954925537109375f + (0.10999999940395355224609375f * _2582)));
                    _2517 = 0;
                    for (;;)
                    {
                        if (!(_2517 < 3))
                        {
                            _2518 = -1;
                            _2519 = 0.0f;
                            break;
                        }
                        if (_2517 >= _2551)
                        {
                            _2518 = -1;
                            _2519 = 0.0f;
                            break;
                        }
                        if (_2517 == 0)
                        {
                            _2521 = _2912;
                        }
                        else
                        {
                            if (_2517 == 1)
                            {
                                _2521 = _2916;
                            }
                            else
                            {
                                _2521 = _2920;
                            }
                        }
                        float4 _2611 = mul(_2521, float4(_2586, 1.0f));
                        float _2613 = _2611.w;
                        float3 _2615 = _2611.xyz / _2613.xxx;
                        if (_2613 > 0.0f)
                        {
                            _2516 = abs(_2615.x) <= 0.9900000095367431640625f;
                        }
                        else
                        {
                            _2516 = false;
                        }
                        if (_2516)
                        {
                            _2522 = abs(_2615.y) <= 0.9900000095367431640625f;
                        }
                        else
                        {
                            _2522 = false;
                        }
                        if (_2522)
                        {
                            _2523 = _2615.z >= 0.0f;
                        }
                        else
                        {
                            _2523 = false;
                        }
                        if (_2523)
                        {
                            _2524 = _2615.z <= 1.0f;
                        }
                        else
                        {
                            _2524 = false;
                        }
                        if (_2524)
                        {
                            _2518 = _2517;
                            _2519 = max(abs(_2615.x), abs(_2615.y));
                            break;
                        }
                        _2517++;
                        continue;
                    }
                    if (_2518 < 0)
                    {
                        _2515 = 1.0f;
                        break;
                    }
                    float _2665 = draw_cascadeShadow.data[14].z / float(_2551);
                    float _2670 = draw_cascadeShadow.data[13].y * (1.0f + (1.35000002384185791015625f * _2582));
                    bool _2674 = _2518 == 0;
                    if (_2674)
                    {
                        _2520 = 1.0f;
                    }
                    else
                    {
                        if (_2518 == 1)
                        {
                            _2520 = 1.85000002384185791015625f;
                        }
                        else
                        {
                            _2520 = 3.0f;
                        }
                    }
                    float _2684 = 0.054999999701976776123046875f + (0.0949999988079071044921875f * _2582);
                    if (_2674)
                    {
                        _2521 = _2912;
                    }
                    else
                    {
                        if (_2518 == 1)
                        {
                            _2521 = _2916;
                        }
                        else
                        {
                            _2521 = _2920;
                        }
                    }
                    float4 _2704 = float4(draw_cascadeShadow.data[14].x + (float(_2518) * _2665), draw_cascadeShadow.data[14].y, _2665, draw_cascadeShadow.data[14].w);
                    float _2706 = _2670 * _2520;
                    do
                    {
                        float4 _2934 = mul(_2521, float4(input_worldPosition + (_42 * (_2684 * _2520)), 1.0f));
                        float _2936 = _2934.w;
                        float3 _2938 = _2934.xyz / _2936.xxx;
                        if (_2936 <= 0.0f)
                        {
                            _2923 = true;
                        }
                        else
                        {
                            float2 _2942 = abs(_2938.xy);
                            _2923 = any(bool2(_2942.x > 0.99500000476837158203125f.xx.x, _2942.y > 0.99500000476837158203125f.xx.y));
                        }
                        if (_2923)
                        {
                            _2923 = true;
                        }
                        else
                        {
                            _2923 = _2938.z < 0.0f;
                        }
                        if (_2923)
                        {
                            _2923 = true;
                        }
                        else
                        {
                            _2923 = _2938.z > 1.0f;
                        }
                        if (_2923)
                        {
                            _2922 = 1.0f;
                            break;
                        }
                        uint _3084_dummy_parameter;
                        uint2 _3084 = spvTextureSize(shadowImage, uint(0), _3084_dummy_parameter);
                        float2 _3091 = float2(float(_3084.x), float(_3084.y));
                        float2 _2964 = _2704.zw * _3091;
                        float2 _2969 = ((_2938.xy * float2(0.5f, -0.5f)) + 0.5f.xx) * _2964;
                        int _2924 = 0;
                        float _2926 = 0.0f;
                        int _2925 = 0;
                        for (;;)
                        {
                            if (!(_2924 < 8))
                            {
                                break;
                            }
                            float _3094 = float(_2924);
                            float _3100 = (_3094 * 2.3999631404876708984375f) + _2533;
                            float2 _2990 = _2704.xy + (clamp(_2969 + ((float2(cos(_3100), sin(_3100)) * sqrt((_3094 + 0.5f) * 0.125f)) * 5.5f), 0.5f.xx, _2964 - 0.5f.xx) / _3091);
                            float _2992 = _2990.y;
                            _2990.y = lerp(_2992, 1.0f - _2992, draw_options.z);
                            float _3107 = dot(shadowImage.SampleLevel(_shadowImage_sampler, _2990, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
                            if (_3107 < (_2938.z - _2706))
                            {
                                _2926 += _3107;
                                _2925++;
                            }
                            _2924++;
                            continue;
                        }
                        if (_2925 == 0)
                        {
                            _2922 = 1.0f;
                            break;
                        }
                        float _3024 = _2938.z;
                        float _3029 = clamp(1.14999997615814208984375f + (max(_3024 - (_2926 / float(_2925)), 0.0f) * (130.0f / _2520)), 1.14999997615814208984375f, 7.5f);
                        _2924 = 0;
                        float _2928 = 0.0f;
                        for (;;)
                        {
                            if (!(_2924 < 16))
                            {
                                break;
                            }
                            float _3110 = float(_2924);
                            float _3116 = (_3110 * 2.3999631404876708984375f) + _2533;
                            float2 _3047 = _2704.xy + (clamp(_2969 + ((float2(cos(_3116), sin(_3116)) * sqrt((_3110 + 0.5f) * 0.0625f)) * _3029), 0.5f.xx, _2964 - 0.5f.xx) / _3091);
                            float _3049 = _3047.y;
                            _3047.y = lerp(_3049, 1.0f - _3049, draw_options.z);
                            if ((_3024 - _2706) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _3047, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                            {
                                _2926 = 1.0f;
                            }
                            else
                            {
                                _2926 = 0.0f;
                            }
                            _2924++;
                            _2928 += _2926;
                            continue;
                        }
                        _2922 = 1.0f - (draw_cascadeShadow.data[13].z * (_2928 * 0.0625f));
                        break;
                    } while(false);
                    if (draw_cascadeShadow.data[12].w > 0.0f)
                    {
                        _2516 = (_2518 + 1) < _2551;
                    }
                    else
                    {
                        _2516 = false;
                    }
                    if (_2516)
                    {
                        float _2725 = smoothstep(1.0f - draw_cascadeShadow.data[12].w, 1.0f, _2519);
                        if (_2725 > 0.0f)
                        {
                            int _2729 = _2518 + 1;
                            bool _2730 = _2729 == 1;
                            if (_2730)
                            {
                                _2525 = 1.85000002384185791015625f;
                            }
                            else
                            {
                                _2525 = 3.0f;
                            }
                            if (_2730)
                            {
                                _2526 = _2916;
                            }
                            else
                            {
                                _2526 = _2920;
                            }
                            float4 _2744 = float4(draw_cascadeShadow.data[14].x + (float(_2729) * _2665), draw_cascadeShadow.data[14].y, _2665, draw_cascadeShadow.data[14].w);
                            float _2746 = _2670 * _2525;
                            do
                            {
                                float4 _3137 = mul(_2526, float4(input_worldPosition + (_42 * (_2684 * _2525)), 1.0f));
                                float _3139 = _3137.w;
                                float3 _3141 = _3137.xyz / _3139.xxx;
                                if (_3139 <= 0.0f)
                                {
                                    _3126 = true;
                                }
                                else
                                {
                                    float2 _3145 = abs(_3141.xy);
                                    _3126 = any(bool2(_3145.x > 0.99500000476837158203125f.xx.x, _3145.y > 0.99500000476837158203125f.xx.y));
                                }
                                if (_3126)
                                {
                                    _3126 = true;
                                }
                                else
                                {
                                    _3126 = _3141.z < 0.0f;
                                }
                                if (_3126)
                                {
                                    _3126 = true;
                                }
                                else
                                {
                                    _3126 = _3141.z > 1.0f;
                                }
                                if (_3126)
                                {
                                    _3125 = 1.0f;
                                    break;
                                }
                                uint _3287_dummy_parameter;
                                uint2 _3287 = spvTextureSize(shadowImage, uint(0), _3287_dummy_parameter);
                                float2 _3294 = float2(float(_3287.x), float(_3287.y));
                                float2 _3167 = _2744.zw * _3294;
                                float2 _3172 = ((_3141.xy * float2(0.5f, -0.5f)) + 0.5f.xx) * _3167;
                                int _3127 = 0;
                                float _3129 = 0.0f;
                                int _3128 = 0;
                                for (;;)
                                {
                                    if (!(_3127 < 8))
                                    {
                                        break;
                                    }
                                    float _3297 = float(_3127);
                                    float _3303 = (_3297 * 2.3999631404876708984375f) + _2533;
                                    float2 _3193 = _2744.xy + (clamp(_3172 + ((float2(cos(_3303), sin(_3303)) * sqrt((_3297 + 0.5f) * 0.125f)) * 5.5f), 0.5f.xx, _3167 - 0.5f.xx) / _3294);
                                    float _3195 = _3193.y;
                                    _3193.y = lerp(_3195, 1.0f - _3195, draw_options.z);
                                    float _3310 = dot(shadowImage.SampleLevel(_shadowImage_sampler, _3193, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
                                    if (_3310 < (_3141.z - _2746))
                                    {
                                        _3129 += _3310;
                                        _3128++;
                                    }
                                    _3127++;
                                    continue;
                                }
                                if (_3128 == 0)
                                {
                                    _3125 = 1.0f;
                                    break;
                                }
                                float _3227 = _3141.z;
                                float _3232 = clamp(1.14999997615814208984375f + (max(_3227 - (_3129 / float(_3128)), 0.0f) * (130.0f / _2525)), 1.14999997615814208984375f, 7.5f);
                                _3127 = 0;
                                float _3131 = 0.0f;
                                for (;;)
                                {
                                    if (!(_3127 < 16))
                                    {
                                        break;
                                    }
                                    float _3313 = float(_3127);
                                    float _3319 = (_3313 * 2.3999631404876708984375f) + _2533;
                                    float2 _3250 = _2744.xy + (clamp(_3172 + ((float2(cos(_3319), sin(_3319)) * sqrt((_3313 + 0.5f) * 0.0625f)) * _3232), 0.5f.xx, _3167 - 0.5f.xx) / _3294);
                                    float _3252 = _3250.y;
                                    _3250.y = lerp(_3252, 1.0f - _3252, draw_options.z);
                                    if ((_3227 - _2746) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _3250, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                                    {
                                        _3129 = 1.0f;
                                    }
                                    else
                                    {
                                        _3129 = 0.0f;
                                    }
                                    _3127++;
                                    _3131 += _3129;
                                    continue;
                                }
                                _3125 = 1.0f - (draw_cascadeShadow.data[13].z * (_3131 * 0.0625f));
                                break;
                            } while(false);
                            _2515 = lerp(_2922, _3125, _2725);
                            break;
                        }
                    }
                    _2515 = _2922;
                    break;
                }
                if (draw_shadow.w == 1.0f)
                {
                    _2516 = true;
                }
                else
                {
                    _2516 = draw_shadow.w == 3.0f;
                }
                if (!_2516)
                {
                    _2515 = 1.0f;
                    break;
                }
                float _2768 = 1.0f - _2531;
                float _2777 = draw_shadow.x * (1.0f + (1.35000002384185791015625f * _2768));
                float4 _2781 = mul(draw_shadowView, float4(input_worldPosition + (_42 * (0.054999999701976776123046875f + (0.0949999988079071044921875f * _2768))), 1.0f));
                float _2783 = _2781.w;
                float3 _2785 = _2781.xyz / _2783.xxx;
                if (_2783 <= 0.0f)
                {
                    _2516 = true;
                }
                else
                {
                    float2 _2789 = abs(_2785.xy);
                    _2516 = any(bool2(_2789.x > 0.99500000476837158203125f.xx.x, _2789.y > 0.99500000476837158203125f.xx.y));
                }
                if (_2516)
                {
                    _2516 = true;
                }
                else
                {
                    _2516 = _2785.z < 0.0f;
                }
                if (_2516)
                {
                    _2516 = true;
                }
                else
                {
                    _2516 = _2785.z > 1.0f;
                }
                if (_2516)
                {
                    _2515 = 1.0f;
                    break;
                }
                float2 _3332 = (_2785.xy * float2(0.5f, -0.5f)) + 0.5f.xx;
                if (draw_options.z > 0.0f)
                {
                    _3327 = float2(_3332.x, 1.0f - _3332.y);
                }
                else
                {
                    _3327 = _3332;
                }
                uint _3351_dummy_parameter;
                uint2 _3351 = spvTextureSize(shadowImage, uint(0), _3351_dummy_parameter);
                float2 _2813 = 1.0f.xx / float2(float(_3351.x), float(_3351.y));
                _2517 = 0;
                _2519 = 0.0f;
                _2518 = 0;
                for (;;)
                {
                    if (!(_2517 < 8))
                    {
                        break;
                    }
                    float _3361 = float(_2517);
                    float _3367 = (_3361 * 2.3999631404876708984375f) + _2533;
                    float _3374 = dot(shadowImage.SampleLevel(_shadowImage_sampler, clamp(_3327 + (((float2(cos(_3367), sin(_3367)) * sqrt((_3361 + 0.5f) * 0.125f)) * 6.5f) * _2813), 0.001000000047497451305389404296875f.xx, 0.999000012874603271484375f.xx), 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
                    if (_3374 < (_2785.z - _2777))
                    {
                        _2519 += _3374;
                        _2518++;
                    }
                    _2517++;
                    continue;
                }
                if (_2518 == 0)
                {
                    _2515 = 1.0f;
                    break;
                }
                float _2852 = _2785.z;
                float _2861 = clamp(1.25f + (max(_2852 - (_2519 / float(_2518)), 0.0f) * 140.0f), 1.25f, 8.5f);
                _2517 = 0;
                _2520 = 0.0f;
                for (;;)
                {
                    if (!(_2517 < 16))
                    {
                        break;
                    }
                    float _3377 = float(_2517);
                    float _3383 = (_3377 * 2.3999631404876708984375f) + _2533;
                    if ((_2852 - _2777) > dot(shadowImage.SampleLevel(_shadowImage_sampler, clamp(_3327 + (((float2(cos(_3383), sin(_3383)) * sqrt((_3377 + 0.5f) * 0.0625f)) * _2861) * _2813), 0.001000000047497451305389404296875f.xx, 0.999000012874603271484375f.xx), 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                    {
                        _2519 = 1.0f;
                    }
                    else
                    {
                        _2519 = 0.0f;
                    }
                    _2517++;
                    _2520 += _2519;
                    continue;
                }
                _2515 = 1.0f - (draw_shadow.y * (_2520 * 0.0625f));
                break;
            } while(false);
            if (hasNormal)
            {
                _43 = pomScale > 0.001000000047497451305389404296875f;
            }
            else
            {
                _43 = false;
            }
            if (_43)
            {
                float2 shUV = curUV + (float2(dot(T, L), dot(B, L)) * (0.008000000379979610443115234375f + (pomScale * 0.007000000216066837310791015625f)));
                if (draw_mapFlags.y < 0.0f)
                {
                    _3391 = float2(shUV.x, 1.0f - shUV.y);
                }
                else
                {
                    _3391 = shUV;
                }
                microShadow = clamp(1.0f - (max(0.0f, (normalMap.SampleGrad(_normalMap_sampler, _3391, _2213, _2217).w - curLayer) - 0.0500000007450580596923828125f) * 0.550000011920928955078125f), 0.7799999713897705078125f, 1.0f);
            }
            else
            {
                microShadow = 1.0f;
            }
            if (isFoliageCard)
            {
                ndlSun = max((dot(N, L) + 0.449999988079071044921875f) * 0.689655125141143798828125f, 0.0f);
            }
            else
            {
                ndlSun = max(dot(N, L), 0.0f);
            }
            float _1869 = ndlSun;
            float _1871 = microShadow;
            microShadow = _2515;
            ndlSun = _1871;
            shadowed = true;
            mainSunMask_1 = clamp((_1869 * _2515) * _1871, 0.0f, 1.0f);
        }
        else
        {
            microShadow = 1.0f;
            ndlSun = 1.0f;
            mainSunMask_1 = mainSunMask;
        }
        float _1888 = max(dot(N, L), 0.0f);
        if (isFoliageCard)
        {
            wrap = max((dot(N, L) + 0.449999988079071044921875f) * 0.689655125141143798828125f, 0.0f);
        }
        else
        {
            wrap = max((dot(N, L) + 0.100000001490116119384765625f) * 0.90909087657928466796875f, 0.0f);
        }
        if (isFoliageCard)
        {
            nScale = wrap;
        }
        else
        {
            nScale = (_1888 * 0.87999999523162841796875f) + (wrap * 0.119999997317790985107421875f);
        }
        mainSunMask = mainSunMask_1;
        i++;
        direct += (((rad * nScale) * microShadow) * ndlSun);
        specTotal += ((((rad * ((pow(max(dot(N, normalize(L + _301)), 0.0f), lerp(64.0f, 10.0f, rough)) * (1.0f - (rough * 0.819999992847442626953125f))) * parameters_specularStrength)) * microShadow) * ndlSun) * step(0.001000000047497451305389404296875f, _1888));
        continue;
    }
    float3 _3415 = input_worldPosition - draw_environment.data[2].xyz;
    float _3419 = length(_3415);
    float _3427 = (draw_environment.data[1].w * _3419) * exp(clamp((-(input_worldPosition.y - draw_environment.data[3].x)) * draw_environment.data[2].w, -20.0f, 20.0f));
    float3 _3430 = _3415 / max(_3419, 9.9999999747524270787835121154785e-07f).xxx;
    _3465 = false;
    float3 _3466;
    do
    {
        if (draw_environment.data[3].y <= 0.0f)
        {
            _3465 = true;
            _3466 = draw_environment.data[1].xyz;
            break;
        }
        int _3467 = 0;
        float3 _3468;
        for (;;)
        {
            bool _3485_ladder_break = false;
            do
            {
                if (!(_3467 < int(draw_environment.data[0].w)))
                {
                    _3485_ladder_break = true;
                    break;
                }
                int _3496 = 2 * _3467;
                int _3497 = 4 + _3496;
                if (draw_environment.data[_3497].w != 0.0f)
                {
                    break;
                }
                if (length(draw_environment.data[22].xyz) > 0.0f)
                {
                    _3468 = draw_environment.data[22].xyz;
                }
                else
                {
                    _3468 = draw_environment.data[_3497].xyz;
                }
                float _3520 = draw_environment.data[3].z * draw_environment.data[3].z;
                _3465 = true;
                _3466 = draw_environment.data[1].xyz + ((draw_environment.data[5 + _3496].xyz * draw_environment.data[3].y) * ((1.0f - _3520) / pow(max((1.0f + _3520) - ((2.0f * draw_environment.data[3].z) * dot(_3430, normalize(_3468))), 9.9999997473787516355514526367188e-05f), 1.5f)));
                _3485_ladder_break = true;
                break;
            } while(false);
            if (_3485_ladder_break)
            {
                break;
            }
            _3467++;
            continue;
        }
        if (_3465)
        {
            break;
        }
        _3465 = true;
        _3466 = draw_environment.data[1].xyz;
        break;
    } while(false);
    float _3456 = (draw_environment.data[20].w * length(input_worldPosition - draw_environment.data[2].xyz)) * exp(clamp((-(input_worldPosition.y - draw_environment.data[21].x)) * draw_environment.data[21].y, -20.0f, 20.0f));
    entryPointParam_stylizedLitFragment = float4(lerp(lerp(((lerp(albedo * float3(0.7799999713897705078125f, 0.89999997615814208984375f, 1.13999998569488525390625f), albedo, smoothstep(0.0f, 0.550000011920928955078125f, mainSunMask).xxx) * ((lerp((draw_environment.data[0].xyz * float3(1.019999980926513671875f, 0.89999997615814208984375f, 0.7400000095367431640625f)) * 0.75f, draw_environment.data[0].xyz * float3(0.819999992847442626953125f, 0.959999978542327880859375f, 1.17999994754791259765625f), ((N.y * 0.5f) + 0.5f).xxx) * mapDepth) + direct)) + specTotal) + draw_emission.xyz, _3466, (1.0f - exp((-_3427) * _3427)).xxx), draw_environment.data[20].xyz, (1.0f - exp((-_3456) * _3456)).xxx) * alpha, alpha);
}

SPIRV_Cross_Output main(SPIRV_Cross_Input stage_input)
{
    gl_FragCoord = stage_input.gl_FragCoord;
    gl_FragCoord.w = 1.0 / gl_FragCoord.w;
    gl_FrontFacing = stage_input.gl_FrontFacing;
    input_worldPosition = stage_input.input_worldPosition;
    input_texcoord = stage_input.input_texcoord;
    input_worldNormal = stage_input.input_worldNormal;
    input_vertexColor = stage_input.input_vertexColor;
    frag_main();
    SPIRV_Cross_Output stage_output;
    stage_output.entryPointParam_stylizedLitFragment = entryPointParam_stylizedLitFragment;
    return stage_output;
}
