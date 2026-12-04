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
Texture2D<float4> lightmapImage : register(t10, space0);
SamplerState _lightmapImage_sampler : register(s10, space0);
Texture2D<float4> shadowImage : register(t1, space0);
SamplerState _shadowImage_sampler : register(s1, space0);

static float4 gl_FragCoord;
static bool gl_FrontFacing;
static float3 input_worldPosition;
static float2 input_texcoord;
static float3 input_worldNormal;
static float4 input_vertexColor;
static float2 input_texcoord1;
static float2 input_texcoord2;
static float2 input_texcoord3;
static float4 entryPointParam_stylizedLitFragment;

struct SPIRV_Cross_Input
{
    float3 input_worldPosition : TEXCOORD0;
    float3 input_worldNormal : TEXCOORD1;
    float2 input_texcoord : TEXCOORD2;
    float4 input_vertexColor : TEXCOORD3;
    float3 garnet_link4 : TEXCOORD4;
    float2 input_texcoord1 : TEXCOORD5;
    float2 input_texcoord2 : TEXCOORD6;
    float2 input_texcoord3 : TEXCOORD7;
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
    bool _3653 = false;
    float3 _2292 = float3(input_texcoord, 1.0f);
    float _2296 = dot(draw_uvU.xyz, _2292);
    float _2300 = dot(draw_uvV.xyz, _2292);
    float2 _2289;
    if (draw_options.y > 0.0f)
    {
        _2289 = float2(_2296, 1.0f - _2300);
    }
    else
    {
        _2289 = float2(_2296, _2300);
    }
    float3 _2314 = ddx(input_worldPosition);
    float3 _2321 = ddy(input_worldPosition);
    float3 _2318 = -_2321;
    float2 _2324 = ddx(_2289);
    float2 _2331 = ddy(_2289);
    float2 _2328 = -_2331;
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
        geomN = normalize(cross(_2314, _2318));
    }
    if (!gl_FrontFacing)
    {
        geomN = -geomN;
    }
    float3 _304 = normalize(draw_environment.data[2].xyz - input_worldPosition);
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
        float3 _341 = cross(_2318, geomN);
        float3 _343 = cross(geomN, _2314);
        float3 T_1 = (_341 * _2324.x) + (_343 * _2328.x);
        float3 B_1 = (_341 * _2324.y) + (_343 * _2328.y);
        float _356 = max(dot(T_1, T_1), dot(B_1, B_1));
        if (_356 > 1.0000000133514319600180897396058e-10f)
        {
            float _360 = rsqrt(_356);
            float3 T_2 = T_1 * _360;
            float3 B_2 = B_1 * _360;
            float pomDepth = pomScale * 0.01400000043213367462158203125f;
            if (pomDepth > 0.0005000000237487256526947021484375f)
            {
                float2 deltaUV = ((float2(dot(T_2, _304), dot(B_2, _304)) / max(abs(dot(geomN, _304)), 0.449999988079071044921875f).xx) * pomDepth) * 0.16666667163372039794921875f.xx;
                float2 _2349;
                if (draw_mapFlags.y < 0.0f)
                {
                    _2349 = float2(_2289.x, 1.0f - _2289.y);
                }
                else
                {
                    _2349 = _2289;
                }
                mapDepth = 1.0f - normalMap.SampleGrad(_normalMap_sampler, _2349, _2324, _2328).w;
                i = 0;
                curLayer = 0.0f;
                curUV = _2289;
                float2 _2361;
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
                        _2361 = float2(curUV_1.x, 1.0f - curUV_1.y);
                    }
                    else
                    {
                        _2361 = curUV_1;
                    }
                    mapDepth = 1.0f - normalMap.SampleGrad(_normalMap_sampler, _2361, _2324, _2328).w;
                    i++;
                    curLayer += 0.16666667163372039794921875f;
                    curUV = curUV_1;
                    continue;
                }
                float2 prevUV = curUV + deltaUV;
                float afterD = mapDepth - curLayer;
                float2 _2373;
                if (draw_mapFlags.y < 0.0f)
                {
                    _2373 = float2(prevUV.x, 1.0f - prevUV.y);
                }
                else
                {
                    _2373 = prevUV;
                }
                curUV = lerp(curUV, prevUV, clamp(afterD / max(afterD - (1.16666662693023681640625f - (normalMap.SampleGrad(_normalMap_sampler, _2373, _2324, _2328).w + curLayer)), 9.9999997473787516355514526367188e-05f), 0.0f, 1.0f).xx);
            }
            else
            {
                curUV = _2289;
            }
            float2 _2385;
            if (draw_mapFlags.y < 0.0f)
            {
                _2385 = float2(curUV.x, 1.0f - curUV.y);
            }
            else
            {
                _2385 = curUV;
            }
            float4 _sampled = normalMap.SampleGrad(_normalMap_sampler, _2385, _2324, _2328);
            float curH = _sampled.w;
            float2 _486 = ((_sampled.xy * 2.0f) - 1.0f.xx) * (nScale * 1.5499999523162841796875f);
            hasNormal = hasNormal_1;
            N = normalize(((T_2 * _486.x) + (B_2 * _486.y)) + (geomN * max((_sampled.z * 2.0f) - 1.0f, 0.25f)));
            mapDepth = lerp(0.839999973773956298828125f, 1.03999996185302734375f, curH);
            curLayer = curH;
            T = T_2;
            B = B_2;
        }
        else
        {
            curUV = _2289;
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
        curUV = _2289;
        hasNormal = hasNormal_1;
        N = geomN;
        mapDepth = 1.0f;
        curLayer = 0.5f;
        T = float3(1.0f, 0.0f, 0.0f);
        B = float3(0.0f, 0.0f, 1.0f);
    }
    float4 texel = base.SampleGrad(_base_sampler, curUV, _2324, _2328);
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
        float4 _556 = texel;
        float3 _561 = _556.xyz / _556.w.xxx;
        float4 _3758 = _556;
        _3758.x = _561.x;
        _3758.y = _561.y;
        _3758.z = _561.z;
        texel = _3758;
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
        float2 _621 = (input_worldPosition.xz * 0.0900000035762786865234375f) + float2(input_worldPosition.y * 0.14000000059604644775390625f, 3.099999904632568359375f);
        float2 _2399 = floor(_621);
        float2 _2400 = frac(_621);
        float2 _2405 = (_2400 * _2400) * (3.0f.xx - (_2400 * 2.0f));
        float2 _2421 = frac(_2399 * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2426 = _2421 + dot(_2421, _2421 + 45.31999969482421875f.xx).xx;
        float2 _2434 = frac((_2399 + float2(1.0f, 0.0f)) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2439 = _2434 + dot(_2434, _2434 + 45.31999969482421875f.xx).xx;
        float2 _2447 = frac((_2399 + float2(0.0f, 1.0f)) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2452 = _2447 + dot(_2447, _2447 + 45.31999969482421875f.xx).xx;
        float2 _2460 = frac((_2399 + 1.0f.xx) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2465 = _2460 + dot(_2460, _2460 + 45.31999969482421875f.xx).xx;
        float _2413 = _2405.x;
        float2 _677 = (input_worldPosition.xz * 0.3400000035762786865234375f) - float2(input_worldPosition.y * 0.2800000011920928955078125f, 7.30000019073486328125f);
        float2 _2472 = floor(_677);
        float2 _2473 = frac(_677);
        float2 _2478 = (_2473 * _2473) * (3.0f.xx - (_2473 * 2.0f));
        float2 _2494 = frac(_2472 * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2499 = _2494 + dot(_2494, _2494 + 45.31999969482421875f.xx).xx;
        float2 _2507 = frac((_2472 + float2(1.0f, 0.0f)) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2512 = _2507 + dot(_2507, _2507 + 45.31999969482421875f.xx).xx;
        float2 _2520 = frac((_2472 + float2(0.0f, 1.0f)) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2525 = _2520 + dot(_2520, _2520 + 45.31999969482421875f.xx).xx;
        float2 _2533 = frac((_2472 + 1.0f.xx) * float2(123.339996337890625f, 456.209991455078125f));
        float2 _2538 = _2533 + dot(_2533, _2533 + 45.31999969482421875f.xx).xx;
        float _2486 = _2478.x;
        albedo = albedo_1 * (1.0f + (((((lerp(lerp(frac(_2426.x * _2426.y), frac(_2439.x * _2439.y), _2413), lerp(frac(_2452.x * _2452.y), frac(_2465.x * _2465.y), _2413), _2405.y) - 0.5f) * 0.64999997615814208984375f) + ((lerp(lerp(frac(_2499.x * _2499.y), frac(_2512.x * _2512.y), _2486), lerp(frac(_2525.x * _2525.y), frac(_2538.x * _2538.y), _2486), _2478.y) - 0.5f) * 0.3499999940395355224609375f)) * parameters_worldVariation) * 1.39999997615814208984375f));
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
    float2 _3738 = input_texcoord;
    float2 _3739 = input_texcoord1;
    float2 _3740 = input_texcoord2;
    float2 _3741 = input_texcoord3;
    float3 _2543;
    if (draw_lightmap.x != 0.0f)
    {
        float _2590 = abs(draw_lightmap.x) - 1.0f;
        float2 _2592;
        do
        {
            if (_2590 > 2.5f)
            {
                _2592 = _3741;
                break;
            }
            if (_2590 > 1.5f)
            {
                _2592 = _3740;
                break;
            }
            if (_2590 > 0.5f)
            {
                _2592 = _3739;
                break;
            }
            _2592 = _3738;
            break;
        } while(false);
        float2 _2576 = (_2592 * draw_lightmapRect.xy) + draw_lightmapRect.zw;
        float2 _2615;
        if (draw_lightmap.x < 0.0f)
        {
            _2615 = float2(_2576.x, 1.0f - _2576.y);
        }
        else
        {
            _2615 = _2576;
        }
        _2543 = lightmapImage.Sample(_lightmapImage_sampler, _2615).xyz * draw_lightmap.y;
    }
    else
    {
        _2543 = draw_environment.data[0].xyz;
    }
    int _2634 = int(draw_environment.data[0].w);
    bool shadowed = false;
    float mainSunMask = 0.0f;
    i = 0;
    float3 direct = 0.0f.xxx;
    float3 specTotal = 0.0f.xxx;
    bool _41;
    float microShadow;
    float ndlSun;
    float mainSunMask_1;
    float3 _45;
    bool _46;
    float wrap;
    float3 _2635;
    float _2636;
    float _2703;
    bool _2704;
    int _2705;
    int _2706;
    float _2707;
    float _2708;
    float4x4 _2709;
    bool _2710;
    bool _2711;
    bool _2712;
    float _2713;
    float4x4 _2714;
    float _3110;
    bool _3111;
    float _3313;
    bool _3314;
    float2 _3515;
    float2 _3579;
    for (;;)
    {
        if (!(i < 8))
        {
            break;
        }
        if (i >= _2634)
        {
            break;
        }
        int _2639 = 2 * i;
        int _2640 = 4 + _2639;
        bool _2645 = draw_environment.data[_2640].w > 0.0f;
        if (_2645)
        {
            _2635 = draw_environment.data[_2640].xyz - input_worldPosition;
        }
        else
        {
            _2635 = draw_environment.data[_2640].xyz;
        }
        float _2654 = max(length(_2635), 9.9999999747524270787835121154785e-07f);
        float3 L = _2635 / _2654.xxx;
        if (_2645)
        {
            _2636 = max(1.0f - (_2654 / draw_environment.data[_2640].w), 0.0f);
        }
        else
        {
            _2636 = 1.0f;
        }
        if (dot(draw_spotCones.data[i].xyz, draw_spotCones.data[i].xyz) > 0.0f)
        {
            _2636 *= smoothstep(draw_spotCones.data[i].w, draw_environment.data[5 + _2639].w, dot(-L, draw_spotCones.data[i].xyz));
        }
        float3 rad = (draw_environment.data[5 + _2639].xyz * _2636) * _2636;
        if (!shadowed)
        {
            _41 = draw_environment.data[4 + (2 * i)].w == 0.0f;
        }
        else
        {
            _41 = false;
        }
        if (_41)
        {
            if (isFoliageCard)
            {
                _45 = float3(0.0f, 1.0f, 0.0f);
            }
            else
            {
                _45 = geomN;
            }
            do
            {
                float _2719 = clamp(dot(_45, L), 0.0f, 1.0f);
                float _2721 = frac(52.98291778564453125f * frac(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375f, 0.005837149918079376220703125f)))) * 6.283185482025146484375f;
                if (draw_shadow.w == 4.0f)
                {
                    _2704 = true;
                }
                else
                {
                    _2704 = draw_shadow.w == 5.0f;
                }
                if (_2704)
                {
                    int _2739 = int(draw_cascadeShadow.data[13].x);
                    if (_2739 < 2)
                    {
                        _2703 = 1.0f;
                        break;
                    }
                    float4x4 _3100 = transpose(float4x4(draw_cascadeShadow.data[0], draw_cascadeShadow.data[1], draw_cascadeShadow.data[2], draw_cascadeShadow.data[3]));
                    float4x4 _3104 = transpose(float4x4(draw_cascadeShadow.data[4], draw_cascadeShadow.data[5], draw_cascadeShadow.data[6], draw_cascadeShadow.data[7]));
                    float4x4 _3108 = transpose(float4x4(draw_cascadeShadow.data[8], draw_cascadeShadow.data[9], draw_cascadeShadow.data[10], draw_cascadeShadow.data[11]));
                    float _2770 = 1.0f - _2719;
                    float3 _2774 = input_worldPosition + (_45 * (0.0599999986588954925537109375f + (0.10999999940395355224609375f * _2770)));
                    _2705 = 0;
                    for (;;)
                    {
                        if (!(_2705 < 3))
                        {
                            _2706 = -1;
                            _2707 = 0.0f;
                            break;
                        }
                        if (_2705 >= _2739)
                        {
                            _2706 = -1;
                            _2707 = 0.0f;
                            break;
                        }
                        if (_2705 == 0)
                        {
                            _2709 = _3100;
                        }
                        else
                        {
                            if (_2705 == 1)
                            {
                                _2709 = _3104;
                            }
                            else
                            {
                                _2709 = _3108;
                            }
                        }
                        float4 _2799 = mul(_2709, float4(_2774, 1.0f));
                        float _2801 = _2799.w;
                        float3 _2803 = _2799.xyz / _2801.xxx;
                        if (_2801 > 0.0f)
                        {
                            _2704 = abs(_2803.x) <= 0.9900000095367431640625f;
                        }
                        else
                        {
                            _2704 = false;
                        }
                        if (_2704)
                        {
                            _2710 = abs(_2803.y) <= 0.9900000095367431640625f;
                        }
                        else
                        {
                            _2710 = false;
                        }
                        if (_2710)
                        {
                            _2711 = _2803.z >= 0.0f;
                        }
                        else
                        {
                            _2711 = false;
                        }
                        if (_2711)
                        {
                            _2712 = _2803.z <= 1.0f;
                        }
                        else
                        {
                            _2712 = false;
                        }
                        if (_2712)
                        {
                            _2706 = _2705;
                            _2707 = max(abs(_2803.x), abs(_2803.y));
                            break;
                        }
                        _2705++;
                        continue;
                    }
                    if (_2706 < 0)
                    {
                        _2703 = 1.0f;
                        break;
                    }
                    float _2853 = draw_cascadeShadow.data[14].z / float(_2739);
                    float _2858 = draw_cascadeShadow.data[13].y * (1.0f + (1.35000002384185791015625f * _2770));
                    bool _2862 = _2706 == 0;
                    if (_2862)
                    {
                        _2708 = 1.0f;
                    }
                    else
                    {
                        if (_2706 == 1)
                        {
                            _2708 = 1.85000002384185791015625f;
                        }
                        else
                        {
                            _2708 = 3.0f;
                        }
                    }
                    float _2872 = 0.054999999701976776123046875f + (0.0949999988079071044921875f * _2770);
                    if (_2862)
                    {
                        _2709 = _3100;
                    }
                    else
                    {
                        if (_2706 == 1)
                        {
                            _2709 = _3104;
                        }
                        else
                        {
                            _2709 = _3108;
                        }
                    }
                    float4 _2892 = float4(draw_cascadeShadow.data[14].x + (float(_2706) * _2853), draw_cascadeShadow.data[14].y, _2853, draw_cascadeShadow.data[14].w);
                    float _2894 = _2858 * _2708;
                    do
                    {
                        float4 _3122 = mul(_2709, float4(input_worldPosition + (_45 * (_2872 * _2708)), 1.0f));
                        float _3124 = _3122.w;
                        float3 _3126 = _3122.xyz / _3124.xxx;
                        if (_3124 <= 0.0f)
                        {
                            _3111 = true;
                        }
                        else
                        {
                            float2 _3130 = abs(_3126.xy);
                            _3111 = any(bool2(_3130.x > 0.99500000476837158203125f.xx.x, _3130.y > 0.99500000476837158203125f.xx.y));
                        }
                        if (_3111)
                        {
                            _3111 = true;
                        }
                        else
                        {
                            _3111 = _3126.z < 0.0f;
                        }
                        if (_3111)
                        {
                            _3111 = true;
                        }
                        else
                        {
                            _3111 = _3126.z > 1.0f;
                        }
                        if (_3111)
                        {
                            _3110 = 1.0f;
                            break;
                        }
                        uint _3272_dummy_parameter;
                        uint2 _3272 = spvTextureSize(shadowImage, uint(0), _3272_dummy_parameter);
                        float2 _3279 = float2(float(_3272.x), float(_3272.y));
                        float2 _3152 = _2892.zw * _3279;
                        float2 _3157 = ((_3126.xy * float2(0.5f, -0.5f)) + 0.5f.xx) * _3152;
                        int _3112 = 0;
                        float _3114 = 0.0f;
                        int _3113 = 0;
                        for (;;)
                        {
                            if (!(_3112 < 8))
                            {
                                break;
                            }
                            float _3282 = float(_3112);
                            float _3288 = (_3282 * 2.3999631404876708984375f) + _2721;
                            float2 _3178 = _2892.xy + (clamp(_3157 + ((float2(cos(_3288), sin(_3288)) * sqrt((_3282 + 0.5f) * 0.125f)) * 5.5f), 0.5f.xx, _3152 - 0.5f.xx) / _3279);
                            float _3180 = _3178.y;
                            _3178.y = lerp(_3180, 1.0f - _3180, draw_options.z);
                            float _3295 = dot(shadowImage.SampleLevel(_shadowImage_sampler, _3178, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
                            if (_3295 < (_3126.z - _2894))
                            {
                                _3114 += _3295;
                                _3113++;
                            }
                            _3112++;
                            continue;
                        }
                        if (_3113 == 0)
                        {
                            _3110 = 1.0f;
                            break;
                        }
                        float _3212 = _3126.z;
                        float _3217 = clamp(1.14999997615814208984375f + (max(_3212 - (_3114 / float(_3113)), 0.0f) * (130.0f / _2708)), 1.14999997615814208984375f, 7.5f);
                        _3112 = 0;
                        float _3116 = 0.0f;
                        for (;;)
                        {
                            if (!(_3112 < 16))
                            {
                                break;
                            }
                            float _3298 = float(_3112);
                            float _3304 = (_3298 * 2.3999631404876708984375f) + _2721;
                            float2 _3235 = _2892.xy + (clamp(_3157 + ((float2(cos(_3304), sin(_3304)) * sqrt((_3298 + 0.5f) * 0.0625f)) * _3217), 0.5f.xx, _3152 - 0.5f.xx) / _3279);
                            float _3237 = _3235.y;
                            _3235.y = lerp(_3237, 1.0f - _3237, draw_options.z);
                            if ((_3212 - _2894) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _3235, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                            {
                                _3114 = 1.0f;
                            }
                            else
                            {
                                _3114 = 0.0f;
                            }
                            _3112++;
                            _3116 += _3114;
                            continue;
                        }
                        _3110 = 1.0f - (draw_cascadeShadow.data[13].z * (_3116 * 0.0625f));
                        break;
                    } while(false);
                    if (draw_cascadeShadow.data[12].w > 0.0f)
                    {
                        _2704 = (_2706 + 1) < _2739;
                    }
                    else
                    {
                        _2704 = false;
                    }
                    if (_2704)
                    {
                        float _2913 = smoothstep(1.0f - draw_cascadeShadow.data[12].w, 1.0f, _2707);
                        if (_2913 > 0.0f)
                        {
                            int _2917 = _2706 + 1;
                            bool _2918 = _2917 == 1;
                            if (_2918)
                            {
                                _2713 = 1.85000002384185791015625f;
                            }
                            else
                            {
                                _2713 = 3.0f;
                            }
                            if (_2918)
                            {
                                _2714 = _3104;
                            }
                            else
                            {
                                _2714 = _3108;
                            }
                            float4 _2932 = float4(draw_cascadeShadow.data[14].x + (float(_2917) * _2853), draw_cascadeShadow.data[14].y, _2853, draw_cascadeShadow.data[14].w);
                            float _2934 = _2858 * _2713;
                            do
                            {
                                float4 _3325 = mul(_2714, float4(input_worldPosition + (_45 * (_2872 * _2713)), 1.0f));
                                float _3327 = _3325.w;
                                float3 _3329 = _3325.xyz / _3327.xxx;
                                if (_3327 <= 0.0f)
                                {
                                    _3314 = true;
                                }
                                else
                                {
                                    float2 _3333 = abs(_3329.xy);
                                    _3314 = any(bool2(_3333.x > 0.99500000476837158203125f.xx.x, _3333.y > 0.99500000476837158203125f.xx.y));
                                }
                                if (_3314)
                                {
                                    _3314 = true;
                                }
                                else
                                {
                                    _3314 = _3329.z < 0.0f;
                                }
                                if (_3314)
                                {
                                    _3314 = true;
                                }
                                else
                                {
                                    _3314 = _3329.z > 1.0f;
                                }
                                if (_3314)
                                {
                                    _3313 = 1.0f;
                                    break;
                                }
                                uint _3475_dummy_parameter;
                                uint2 _3475 = spvTextureSize(shadowImage, uint(0), _3475_dummy_parameter);
                                float2 _3482 = float2(float(_3475.x), float(_3475.y));
                                float2 _3355 = _2932.zw * _3482;
                                float2 _3360 = ((_3329.xy * float2(0.5f, -0.5f)) + 0.5f.xx) * _3355;
                                int _3315 = 0;
                                float _3317 = 0.0f;
                                int _3316 = 0;
                                for (;;)
                                {
                                    if (!(_3315 < 8))
                                    {
                                        break;
                                    }
                                    float _3485 = float(_3315);
                                    float _3491 = (_3485 * 2.3999631404876708984375f) + _2721;
                                    float2 _3381 = _2932.xy + (clamp(_3360 + ((float2(cos(_3491), sin(_3491)) * sqrt((_3485 + 0.5f) * 0.125f)) * 5.5f), 0.5f.xx, _3355 - 0.5f.xx) / _3482);
                                    float _3383 = _3381.y;
                                    _3381.y = lerp(_3383, 1.0f - _3383, draw_options.z);
                                    float _3498 = dot(shadowImage.SampleLevel(_shadowImage_sampler, _3381, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
                                    if (_3498 < (_3329.z - _2934))
                                    {
                                        _3317 += _3498;
                                        _3316++;
                                    }
                                    _3315++;
                                    continue;
                                }
                                if (_3316 == 0)
                                {
                                    _3313 = 1.0f;
                                    break;
                                }
                                float _3415 = _3329.z;
                                float _3420 = clamp(1.14999997615814208984375f + (max(_3415 - (_3317 / float(_3316)), 0.0f) * (130.0f / _2713)), 1.14999997615814208984375f, 7.5f);
                                _3315 = 0;
                                float _3319 = 0.0f;
                                for (;;)
                                {
                                    if (!(_3315 < 16))
                                    {
                                        break;
                                    }
                                    float _3501 = float(_3315);
                                    float _3507 = (_3501 * 2.3999631404876708984375f) + _2721;
                                    float2 _3438 = _2932.xy + (clamp(_3360 + ((float2(cos(_3507), sin(_3507)) * sqrt((_3501 + 0.5f) * 0.0625f)) * _3420), 0.5f.xx, _3355 - 0.5f.xx) / _3482);
                                    float _3440 = _3438.y;
                                    _3438.y = lerp(_3440, 1.0f - _3440, draw_options.z);
                                    if ((_3415 - _2934) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _3438, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                                    {
                                        _3317 = 1.0f;
                                    }
                                    else
                                    {
                                        _3317 = 0.0f;
                                    }
                                    _3315++;
                                    _3319 += _3317;
                                    continue;
                                }
                                _3313 = 1.0f - (draw_cascadeShadow.data[13].z * (_3319 * 0.0625f));
                                break;
                            } while(false);
                            _2703 = lerp(_3110, _3313, _2913);
                            break;
                        }
                    }
                    _2703 = _3110;
                    break;
                }
                if (draw_shadow.w == 1.0f)
                {
                    _2704 = true;
                }
                else
                {
                    _2704 = draw_shadow.w == 3.0f;
                }
                if (!_2704)
                {
                    _2703 = 1.0f;
                    break;
                }
                float _2956 = 1.0f - _2719;
                float _2965 = draw_shadow.x * (1.0f + (1.35000002384185791015625f * _2956));
                float4 _2969 = mul(draw_shadowView, float4(input_worldPosition + (_45 * (0.054999999701976776123046875f + (0.0949999988079071044921875f * _2956))), 1.0f));
                float _2971 = _2969.w;
                float3 _2973 = _2969.xyz / _2971.xxx;
                if (_2971 <= 0.0f)
                {
                    _2704 = true;
                }
                else
                {
                    float2 _2977 = abs(_2973.xy);
                    _2704 = any(bool2(_2977.x > 0.99500000476837158203125f.xx.x, _2977.y > 0.99500000476837158203125f.xx.y));
                }
                if (_2704)
                {
                    _2704 = true;
                }
                else
                {
                    _2704 = _2973.z < 0.0f;
                }
                if (_2704)
                {
                    _2704 = true;
                }
                else
                {
                    _2704 = _2973.z > 1.0f;
                }
                if (_2704)
                {
                    _2703 = 1.0f;
                    break;
                }
                float2 _3520 = (_2973.xy * float2(0.5f, -0.5f)) + 0.5f.xx;
                if (draw_options.z > 0.0f)
                {
                    _3515 = float2(_3520.x, 1.0f - _3520.y);
                }
                else
                {
                    _3515 = _3520;
                }
                uint _3539_dummy_parameter;
                uint2 _3539 = spvTextureSize(shadowImage, uint(0), _3539_dummy_parameter);
                float2 _3001 = 1.0f.xx / float2(float(_3539.x), float(_3539.y));
                _2705 = 0;
                _2707 = 0.0f;
                _2706 = 0;
                for (;;)
                {
                    if (!(_2705 < 8))
                    {
                        break;
                    }
                    float _3549 = float(_2705);
                    float _3555 = (_3549 * 2.3999631404876708984375f) + _2721;
                    float _3562 = dot(shadowImage.SampleLevel(_shadowImage_sampler, clamp(_3515 + (((float2(cos(_3555), sin(_3555)) * sqrt((_3549 + 0.5f) * 0.125f)) * 6.5f) * _3001), 0.001000000047497451305389404296875f.xx, 0.999000012874603271484375f.xx), 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
                    if (_3562 < (_2973.z - _2965))
                    {
                        _2707 += _3562;
                        _2706++;
                    }
                    _2705++;
                    continue;
                }
                if (_2706 == 0)
                {
                    _2703 = 1.0f;
                    break;
                }
                float _3040 = _2973.z;
                float _3049 = clamp(1.25f + (max(_3040 - (_2707 / float(_2706)), 0.0f) * 140.0f), 1.25f, 8.5f);
                _2705 = 0;
                _2708 = 0.0f;
                for (;;)
                {
                    if (!(_2705 < 16))
                    {
                        break;
                    }
                    float _3565 = float(_2705);
                    float _3571 = (_3565 * 2.3999631404876708984375f) + _2721;
                    if ((_3040 - _2965) > dot(shadowImage.SampleLevel(_shadowImage_sampler, clamp(_3515 + (((float2(cos(_3571), sin(_3571)) * sqrt((_3565 + 0.5f) * 0.0625f)) * _3049) * _3001), 0.001000000047497451305389404296875f.xx, 0.999000012874603271484375f.xx), 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                    {
                        _2707 = 1.0f;
                    }
                    else
                    {
                        _2707 = 0.0f;
                    }
                    _2705++;
                    _2708 += _2707;
                    continue;
                }
                _2703 = 1.0f - (draw_shadow.y * (_2708 * 0.0625f));
                break;
            } while(false);
            if (hasNormal)
            {
                _46 = pomScale > 0.001000000047497451305389404296875f;
            }
            else
            {
                _46 = false;
            }
            if (_46)
            {
                float2 shUV = curUV + (float2(dot(T, L), dot(B, L)) * (0.008000000379979610443115234375f + (pomScale * 0.007000000216066837310791015625f)));
                if (draw_mapFlags.y < 0.0f)
                {
                    _3579 = float2(shUV.x, 1.0f - shUV.y);
                }
                else
                {
                    _3579 = shUV;
                }
                microShadow = clamp(1.0f - (max(0.0f, (normalMap.SampleGrad(_normalMap_sampler, _3579, _2324, _2328).w - curLayer) - 0.0500000007450580596923828125f) * 0.550000011920928955078125f), 0.7799999713897705078125f, 1.0f);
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
            float _1976 = ndlSun;
            float _1978 = microShadow;
            microShadow = _2703;
            ndlSun = _1978;
            shadowed = true;
            mainSunMask_1 = clamp((_1976 * _2703) * _1978, 0.0f, 1.0f);
        }
        else
        {
            microShadow = 1.0f;
            ndlSun = 1.0f;
            mainSunMask_1 = mainSunMask;
        }
        float _1995 = max(dot(N, L), 0.0f);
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
            nScale = (_1995 * 0.87999999523162841796875f) + (wrap * 0.119999997317790985107421875f);
        }
        mainSunMask = mainSunMask_1;
        i++;
        direct += (((rad * nScale) * microShadow) * ndlSun);
        specTotal += ((((rad * ((pow(max(dot(N, normalize(L + _304)), 0.0f), lerp(64.0f, 10.0f, rough)) * (1.0f - (rough * 0.819999992847442626953125f))) * parameters_specularStrength)) * microShadow) * ndlSun) * step(0.001000000047497451305389404296875f, _1995));
        continue;
    }
    float3 _3603 = input_worldPosition - draw_environment.data[2].xyz;
    float _3607 = length(_3603);
    float _3615 = (draw_environment.data[1].w * _3607) * exp(clamp((-(input_worldPosition.y - draw_environment.data[3].x)) * draw_environment.data[2].w, -20.0f, 20.0f));
    float3 _3618 = _3603 / max(_3607, 9.9999999747524270787835121154785e-07f).xxx;
    _3653 = false;
    float3 _3654;
    do
    {
        if (draw_environment.data[3].y <= 0.0f)
        {
            _3653 = true;
            _3654 = draw_environment.data[1].xyz;
            break;
        }
        int _3655 = 0;
        float3 _3656;
        for (;;)
        {
            bool _3673_ladder_break = false;
            do
            {
                if (!(_3655 < int(draw_environment.data[0].w)))
                {
                    _3673_ladder_break = true;
                    break;
                }
                int _3684 = 2 * _3655;
                int _3685 = 4 + _3684;
                if (draw_environment.data[_3685].w != 0.0f)
                {
                    break;
                }
                if (length(draw_environment.data[22].xyz) > 0.0f)
                {
                    _3656 = draw_environment.data[22].xyz;
                }
                else
                {
                    _3656 = draw_environment.data[_3685].xyz;
                }
                float _3708 = draw_environment.data[3].z * draw_environment.data[3].z;
                _3653 = true;
                _3654 = draw_environment.data[1].xyz + ((draw_environment.data[5 + _3684].xyz * draw_environment.data[3].y) * ((1.0f - _3708) / pow(max((1.0f + _3708) - ((2.0f * draw_environment.data[3].z) * dot(_3618, normalize(_3656))), 9.9999997473787516355514526367188e-05f), 1.5f)));
                _3673_ladder_break = true;
                break;
            } while(false);
            if (_3673_ladder_break)
            {
                break;
            }
            _3655++;
            continue;
        }
        if (_3653)
        {
            break;
        }
        _3653 = true;
        _3654 = draw_environment.data[1].xyz;
        break;
    } while(false);
    float _3644 = (draw_environment.data[20].w * length(input_worldPosition - draw_environment.data[2].xyz)) * exp(clamp((-(input_worldPosition.y - draw_environment.data[21].x)) * draw_environment.data[21].y, -20.0f, 20.0f));
    entryPointParam_stylizedLitFragment = float4(lerp(lerp(((lerp(albedo * float3(0.7799999713897705078125f, 0.89999997615814208984375f, 1.13999998569488525390625f), albedo, smoothstep(0.0f, 0.550000011920928955078125f, mainSunMask).xxx) * ((lerp((_2543 * float3(1.019999980926513671875f, 0.89999997615814208984375f, 0.7400000095367431640625f)) * 0.75f, _2543 * float3(0.819999992847442626953125f, 0.959999978542327880859375f, 1.17999994754791259765625f), ((N.y * 0.5f) + 0.5f).xxx) * mapDepth) + direct)) + specTotal) + draw_emission.xyz, _3654, (1.0f - exp((-_3615) * _3615)).xxx), draw_environment.data[20].xyz, (1.0f - exp((-_3644) * _3644)).xxx) * alpha, alpha);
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
    input_texcoord1 = stage_input.input_texcoord1;
    input_texcoord2 = stage_input.input_texcoord2;
    input_texcoord3 = stage_input.input_texcoord3;
    frag_main();
    SPIRV_Cross_Output stage_output;
    stage_output.entryPointParam_stylizedLitFragment = entryPointParam_stylizedLitFragment;
    return stage_output;
}
