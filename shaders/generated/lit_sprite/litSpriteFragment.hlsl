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

cbuffer LitSpriteParameters_std140 : register(b9, space0)
{
    float parameters_wrapAmount : packoffset(c0);
    float parameters_rimStrength : packoffset(c0.y);
    float parameters_shadowStrength : packoffset(c0.z);
};

Texture2D<float4> base : register(t0, space0);
SamplerState _base_sampler : register(s0, space0);
Texture2D<float4> lightmapImage : register(t10, space0);
SamplerState _lightmapImage_sampler : register(s10, space0);
Texture2D<float4> probeVolumeImage : register(t11, space0);
SamplerState _probeVolumeImage_sampler : register(s11, space0);
Texture2D<float4> shadowImage : register(t1, space0);
SamplerState _shadowImage_sampler : register(s1, space0);

static float4 gl_FragCoord;
static float3 input_worldPosition;
static float2 input_texcoord;
static float4 input_vertexColor;
static float3 input_worldNormal;
static float2 input_texcoord1;
static float2 input_texcoord2;
static float2 input_texcoord3;
static float4 entryPointParam_litSpriteFragment;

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
    float4 garnet_link8 : TEXCOORD8;
    float4 garnet_link9 : TEXCOORD9;
    float4 garnet_link10 : TEXCOORD10;
    float4 gl_FragCoord : SV_Position;
};

struct SPIRV_Cross_Output
{
    float4 entryPointParam_litSpriteFragment : SV_Target0;
};

uint2 spvTextureSize(Texture2D<float4> Tex, uint Level, out uint Param)
{
    uint2 ret;
    Tex.GetDimensions(Level, ret.x, ret.y, Param);
    return ret;
}

void frag_main()
{
    bool _4156 = false;
    if ((dot(draw_clipPlane.xyz, input_worldPosition) + draw_clipPlane.w) < 0.0f)
    {
        discard;
    }
    float3 _1972 = float3(input_texcoord, 1.0f);
    float _1976 = dot(draw_uvU.xyz, _1972);
    float _1980 = dot(draw_uvV.xyz, _1972);
    float2 _1969;
    if (draw_options.y > 0.0f)
    {
        _1969 = float2(_1976, 1.0f - _1980);
    }
    else
    {
        _1969 = float2(_1976, _1980);
    }
    float4 texel = base.Sample(_base_sampler, _1969);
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
        float4 _169 = texel;
        float3 _174 = _169.xyz / _169.w.xxx;
        float4 _4258 = _169;
        _4258.x = _174.x;
        _4258.y = _174.y;
        _4258.z = _174.z;
        texel = _4258;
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
    float3 albedo = (texel.xyz * draw_tint.xyz) * input_vertexColor.xyz;
    float _225 = smoothstep(0.014999999664723873138427734375f, 0.07999999821186065673828125f, dot(albedo, float3(0.2125999927520751953125f, 0.715200006961822509765625f, 0.072200000286102294921875f)));
    float3 _243 = normalize(draw_environment.data[2].xyz - input_worldPosition);
    float _250 = clamp((input_texcoord.x - 0.5f) * 1.60000002384185791015625f, -0.85000002384185791015625f, 0.85000002384185791015625f);
    float3 _267 = normalize(((_243 * sqrt(max(1.0f - (_250 * _250), 0.1500000059604644775390625f))) + (normalize(cross(float3(0.0f, 1.0f, 0.0f), _243)) * _250)) + float3(0.0f, 0.25f, 0.0f));
    float _274 = max(parameters_wrapAmount, 0.3499999940395355224609375f);
    float3 _4240 = input_worldPosition;
    float3 _4241 = input_worldNormal;
    float2 _4242 = input_texcoord;
    float2 _4244 = input_texcoord1;
    float2 _4245 = input_texcoord2;
    float2 _4246 = input_texcoord3;
    float3 _2000;
    do
    {
        if (draw_lightmap.x != 0.0f)
        {
            float _2064 = abs(draw_lightmap.x) - 1.0f;
            float2 _2066;
            do
            {
                if (_2064 > 2.5f)
                {
                    _2066 = _4246;
                    break;
                }
                if (_2064 > 1.5f)
                {
                    _2066 = _4245;
                    break;
                }
                if (_2064 > 0.5f)
                {
                    _2066 = _4244;
                    break;
                }
                _2066 = _4242;
                break;
            } while(false);
            float2 _2050 = (_2066 * draw_lightmapRect.xy) + draw_lightmapRect.zw;
            float2 _2089;
            if (draw_lightmap.x < 0.0f)
            {
                _2089 = float2(_2050.x, 1.0f - _2050.y);
            }
            else
            {
                _2089 = _2050;
            }
            _2000 = lightmapImage.Sample(_lightmapImage_sampler, _2089).xyz * draw_lightmap.y;
            break;
        }
        if (draw_probeBoundsMin.w > 0.5f)
        {
            float3 _2001;
            if (dot(_4241, _4241) > 0.0f)
            {
                _2001 = normalize(_4241);
            }
            else
            {
                _2001 = float3(0.0f, 1.0f, 0.0f);
            }
            int _2125 = max(int(draw_probeGrid.x + 0.5f), 1);
            int _2129 = max(int(draw_probeGrid.y + 0.5f), 1);
            int _2138 = max(int(draw_probeBoundsMax.w + 0.5f), 1) - 1;
            int _2140 = _2125 - 1;
            int _2142 = _2129 - 1;
            float3 _2145 = clamp((_4240 - draw_probeBoundsMin.xyz) / max(draw_probeBoundsMax.xyz - draw_probeBoundsMin.xyz, 9.9999997473787516355514526367188e-06f.xxx), 0.0f.xxx, 1.0f.xxx) * float3(float(_2138), float(_2140), float(_2142));
            int _2149 = clamp(int(floor(_2145.x)), 0, _2138);
            int _2153 = clamp(int(floor(_2145.y)), 0, _2140);
            int _2157 = clamp(int(floor(_2145.z)), 0, _2142);
            int _2159 = min((_2149 + 1), _2138);
            int _2161 = min((_2153 + 1), _2140);
            int _2163 = min((_2157 + 1), _2142);
            float3 _2168 = _2145 - float3(float(_2149), float(_2153), float(_2157));
            int _2194 = (_2157 * _2125) + _2153;
            int _2190;
            if (draw_probeGrid.z > 0.5f)
            {
                _2190 = ((_2125 * _2129) - 1) - _2194;
            }
            else
            {
                _2190 = _2194;
            }
            int _2202 = _2149 * 7;
            float4 _2207 = probeVolumeImage.Load(int3(int2(_2202, _2190), 0));
            float4 _2214 = probeVolumeImage.Load(int3(int2(_2202 + 1, _2190), 0));
            float4 _2221 = probeVolumeImage.Load(int3(int2(_2202 + 2, _2190), 0));
            float4 _2228 = probeVolumeImage.Load(int3(int2(_2202 + 3, _2190), 0));
            float4 _2235 = probeVolumeImage.Load(int3(int2(_2202 + 4, _2190), 0));
            float4 _2242 = probeVolumeImage.Load(int3(int2(_2202 + 5, _2190), 0));
            float _2278 = 1.09254801273345947265625f * _2001.x;
            float3 _2308 = max(((((((((_2207.xyz * 0.2820949852466583251953125f) + (float3(_2207.w, _2214.xy) * (0.48860299587249755859375f * _2001.y))) + (float3(_2214.zw, _2221.x) * (0.48860299587249755859375f * _2001.z))) + (_2221.yzw * (0.48860299587249755859375f * _2001.x))) + (_2228.xyz * (_2278 * _2001.y))) + (float3(_2228.w, _2235.xy) * ((1.09254801273345947265625f * _2001.y) * _2001.z))) + (float3(_2235.zw, _2242.x) * (0.3153919875621795654296875f * (((3.0f * _2001.z) * _2001.z) - 1.0f)))) + (_2242.yzw * (_2278 * _2001.z))) + (probeVolumeImage.Load(int3(int2(_2202 + 6, _2190), 0)).xyz * (0.546274006366729736328125f * ((_2001.x * _2001.x) - (_2001.y * _2001.y)))), 0.0f.xxx);
            int _2313 = (_2157 * _2125) + _2153;
            int _2309;
            if (draw_probeGrid.z > 0.5f)
            {
                _2309 = ((_2125 * _2129) - 1) - _2313;
            }
            else
            {
                _2309 = _2313;
            }
            int _2321 = _2159 * 7;
            float4 _2326 = probeVolumeImage.Load(int3(int2(_2321, _2309), 0));
            float4 _2333 = probeVolumeImage.Load(int3(int2(_2321 + 1, _2309), 0));
            float4 _2340 = probeVolumeImage.Load(int3(int2(_2321 + 2, _2309), 0));
            float4 _2347 = probeVolumeImage.Load(int3(int2(_2321 + 3, _2309), 0));
            float4 _2354 = probeVolumeImage.Load(int3(int2(_2321 + 4, _2309), 0));
            float4 _2361 = probeVolumeImage.Load(int3(int2(_2321 + 5, _2309), 0));
            float _2397 = 1.09254801273345947265625f * _2001.x;
            float3 _2427 = max(((((((((_2326.xyz * 0.2820949852466583251953125f) + (float3(_2326.w, _2333.xy) * (0.48860299587249755859375f * _2001.y))) + (float3(_2333.zw, _2340.x) * (0.48860299587249755859375f * _2001.z))) + (_2340.yzw * (0.48860299587249755859375f * _2001.x))) + (_2347.xyz * (_2397 * _2001.y))) + (float3(_2347.w, _2354.xy) * ((1.09254801273345947265625f * _2001.y) * _2001.z))) + (float3(_2354.zw, _2361.x) * (0.3153919875621795654296875f * (((3.0f * _2001.z) * _2001.z) - 1.0f)))) + (_2361.yzw * (_2397 * _2001.z))) + (probeVolumeImage.Load(int3(int2(_2321 + 6, _2309), 0)).xyz * (0.546274006366729736328125f * ((_2001.x * _2001.x) - (_2001.y * _2001.y)))), 0.0f.xxx);
            int _2432 = (_2157 * _2125) + _2161;
            int _2428;
            if (draw_probeGrid.z > 0.5f)
            {
                _2428 = ((_2125 * _2129) - 1) - _2432;
            }
            else
            {
                _2428 = _2432;
            }
            int _2440 = _2149 * 7;
            float4 _2445 = probeVolumeImage.Load(int3(int2(_2440, _2428), 0));
            float4 _2452 = probeVolumeImage.Load(int3(int2(_2440 + 1, _2428), 0));
            float4 _2459 = probeVolumeImage.Load(int3(int2(_2440 + 2, _2428), 0));
            float4 _2466 = probeVolumeImage.Load(int3(int2(_2440 + 3, _2428), 0));
            float4 _2473 = probeVolumeImage.Load(int3(int2(_2440 + 4, _2428), 0));
            float4 _2480 = probeVolumeImage.Load(int3(int2(_2440 + 5, _2428), 0));
            float _2516 = 1.09254801273345947265625f * _2001.x;
            float3 _2546 = max(((((((((_2445.xyz * 0.2820949852466583251953125f) + (float3(_2445.w, _2452.xy) * (0.48860299587249755859375f * _2001.y))) + (float3(_2452.zw, _2459.x) * (0.48860299587249755859375f * _2001.z))) + (_2459.yzw * (0.48860299587249755859375f * _2001.x))) + (_2466.xyz * (_2516 * _2001.y))) + (float3(_2466.w, _2473.xy) * ((1.09254801273345947265625f * _2001.y) * _2001.z))) + (float3(_2473.zw, _2480.x) * (0.3153919875621795654296875f * (((3.0f * _2001.z) * _2001.z) - 1.0f)))) + (_2480.yzw * (_2516 * _2001.z))) + (probeVolumeImage.Load(int3(int2(_2440 + 6, _2428), 0)).xyz * (0.546274006366729736328125f * ((_2001.x * _2001.x) - (_2001.y * _2001.y)))), 0.0f.xxx);
            int _2551 = (_2157 * _2125) + _2161;
            int _2547;
            if (draw_probeGrid.z > 0.5f)
            {
                _2547 = ((_2125 * _2129) - 1) - _2551;
            }
            else
            {
                _2547 = _2551;
            }
            int _2559 = _2159 * 7;
            float4 _2564 = probeVolumeImage.Load(int3(int2(_2559, _2547), 0));
            float4 _2571 = probeVolumeImage.Load(int3(int2(_2559 + 1, _2547), 0));
            float4 _2578 = probeVolumeImage.Load(int3(int2(_2559 + 2, _2547), 0));
            float4 _2585 = probeVolumeImage.Load(int3(int2(_2559 + 3, _2547), 0));
            float4 _2592 = probeVolumeImage.Load(int3(int2(_2559 + 4, _2547), 0));
            float4 _2599 = probeVolumeImage.Load(int3(int2(_2559 + 5, _2547), 0));
            float _2635 = 1.09254801273345947265625f * _2001.x;
            float3 _2665 = max(((((((((_2564.xyz * 0.2820949852466583251953125f) + (float3(_2564.w, _2571.xy) * (0.48860299587249755859375f * _2001.y))) + (float3(_2571.zw, _2578.x) * (0.48860299587249755859375f * _2001.z))) + (_2578.yzw * (0.48860299587249755859375f * _2001.x))) + (_2585.xyz * (_2635 * _2001.y))) + (float3(_2585.w, _2592.xy) * ((1.09254801273345947265625f * _2001.y) * _2001.z))) + (float3(_2592.zw, _2599.x) * (0.3153919875621795654296875f * (((3.0f * _2001.z) * _2001.z) - 1.0f)))) + (_2599.yzw * (_2635 * _2001.z))) + (probeVolumeImage.Load(int3(int2(_2559 + 6, _2547), 0)).xyz * (0.546274006366729736328125f * ((_2001.x * _2001.x) - (_2001.y * _2001.y)))), 0.0f.xxx);
            int _2670 = (_2163 * _2125) + _2153;
            int _2666;
            if (draw_probeGrid.z > 0.5f)
            {
                _2666 = ((_2125 * _2129) - 1) - _2670;
            }
            else
            {
                _2666 = _2670;
            }
            int _2678 = _2149 * 7;
            float4 _2683 = probeVolumeImage.Load(int3(int2(_2678, _2666), 0));
            float4 _2690 = probeVolumeImage.Load(int3(int2(_2678 + 1, _2666), 0));
            float4 _2697 = probeVolumeImage.Load(int3(int2(_2678 + 2, _2666), 0));
            float4 _2704 = probeVolumeImage.Load(int3(int2(_2678 + 3, _2666), 0));
            float4 _2711 = probeVolumeImage.Load(int3(int2(_2678 + 4, _2666), 0));
            float4 _2718 = probeVolumeImage.Load(int3(int2(_2678 + 5, _2666), 0));
            float _2754 = 1.09254801273345947265625f * _2001.x;
            float3 _2784 = max(((((((((_2683.xyz * 0.2820949852466583251953125f) + (float3(_2683.w, _2690.xy) * (0.48860299587249755859375f * _2001.y))) + (float3(_2690.zw, _2697.x) * (0.48860299587249755859375f * _2001.z))) + (_2697.yzw * (0.48860299587249755859375f * _2001.x))) + (_2704.xyz * (_2754 * _2001.y))) + (float3(_2704.w, _2711.xy) * ((1.09254801273345947265625f * _2001.y) * _2001.z))) + (float3(_2711.zw, _2718.x) * (0.3153919875621795654296875f * (((3.0f * _2001.z) * _2001.z) - 1.0f)))) + (_2718.yzw * (_2754 * _2001.z))) + (probeVolumeImage.Load(int3(int2(_2678 + 6, _2666), 0)).xyz * (0.546274006366729736328125f * ((_2001.x * _2001.x) - (_2001.y * _2001.y)))), 0.0f.xxx);
            int _2789 = (_2163 * _2125) + _2153;
            int _2785;
            if (draw_probeGrid.z > 0.5f)
            {
                _2785 = ((_2125 * _2129) - 1) - _2789;
            }
            else
            {
                _2785 = _2789;
            }
            int _2797 = _2159 * 7;
            float4 _2802 = probeVolumeImage.Load(int3(int2(_2797, _2785), 0));
            float4 _2809 = probeVolumeImage.Load(int3(int2(_2797 + 1, _2785), 0));
            float4 _2816 = probeVolumeImage.Load(int3(int2(_2797 + 2, _2785), 0));
            float4 _2823 = probeVolumeImage.Load(int3(int2(_2797 + 3, _2785), 0));
            float4 _2830 = probeVolumeImage.Load(int3(int2(_2797 + 4, _2785), 0));
            float4 _2837 = probeVolumeImage.Load(int3(int2(_2797 + 5, _2785), 0));
            float _2873 = 1.09254801273345947265625f * _2001.x;
            float3 _2903 = max(((((((((_2802.xyz * 0.2820949852466583251953125f) + (float3(_2802.w, _2809.xy) * (0.48860299587249755859375f * _2001.y))) + (float3(_2809.zw, _2816.x) * (0.48860299587249755859375f * _2001.z))) + (_2816.yzw * (0.48860299587249755859375f * _2001.x))) + (_2823.xyz * (_2873 * _2001.y))) + (float3(_2823.w, _2830.xy) * ((1.09254801273345947265625f * _2001.y) * _2001.z))) + (float3(_2830.zw, _2837.x) * (0.3153919875621795654296875f * (((3.0f * _2001.z) * _2001.z) - 1.0f)))) + (_2837.yzw * (_2873 * _2001.z))) + (probeVolumeImage.Load(int3(int2(_2797 + 6, _2785), 0)).xyz * (0.546274006366729736328125f * ((_2001.x * _2001.x) - (_2001.y * _2001.y)))), 0.0f.xxx);
            int _2908 = (_2163 * _2125) + _2161;
            int _2904;
            if (draw_probeGrid.z > 0.5f)
            {
                _2904 = ((_2125 * _2129) - 1) - _2908;
            }
            else
            {
                _2904 = _2908;
            }
            int _2916 = _2149 * 7;
            float4 _2921 = probeVolumeImage.Load(int3(int2(_2916, _2904), 0));
            float4 _2928 = probeVolumeImage.Load(int3(int2(_2916 + 1, _2904), 0));
            float4 _2935 = probeVolumeImage.Load(int3(int2(_2916 + 2, _2904), 0));
            float4 _2942 = probeVolumeImage.Load(int3(int2(_2916 + 3, _2904), 0));
            float4 _2949 = probeVolumeImage.Load(int3(int2(_2916 + 4, _2904), 0));
            float4 _2956 = probeVolumeImage.Load(int3(int2(_2916 + 5, _2904), 0));
            float _2992 = 1.09254801273345947265625f * _2001.x;
            float3 _3022 = max(((((((((_2921.xyz * 0.2820949852466583251953125f) + (float3(_2921.w, _2928.xy) * (0.48860299587249755859375f * _2001.y))) + (float3(_2928.zw, _2935.x) * (0.48860299587249755859375f * _2001.z))) + (_2935.yzw * (0.48860299587249755859375f * _2001.x))) + (_2942.xyz * (_2992 * _2001.y))) + (float3(_2942.w, _2949.xy) * ((1.09254801273345947265625f * _2001.y) * _2001.z))) + (float3(_2949.zw, _2956.x) * (0.3153919875621795654296875f * (((3.0f * _2001.z) * _2001.z) - 1.0f)))) + (_2956.yzw * (_2992 * _2001.z))) + (probeVolumeImage.Load(int3(int2(_2916 + 6, _2904), 0)).xyz * (0.546274006366729736328125f * ((_2001.x * _2001.x) - (_2001.y * _2001.y)))), 0.0f.xxx);
            int _3027 = (_2163 * _2125) + _2161;
            int _3023;
            if (draw_probeGrid.z > 0.5f)
            {
                _3023 = ((_2125 * _2129) - 1) - _3027;
            }
            else
            {
                _3023 = _3027;
            }
            int _3035 = _2159 * 7;
            float4 _3040 = probeVolumeImage.Load(int3(int2(_3035, _3023), 0));
            float4 _3047 = probeVolumeImage.Load(int3(int2(_3035 + 1, _3023), 0));
            float4 _3054 = probeVolumeImage.Load(int3(int2(_3035 + 2, _3023), 0));
            float4 _3061 = probeVolumeImage.Load(int3(int2(_3035 + 3, _3023), 0));
            float4 _3068 = probeVolumeImage.Load(int3(int2(_3035 + 4, _3023), 0));
            float4 _3075 = probeVolumeImage.Load(int3(int2(_3035 + 5, _3023), 0));
            float _3111 = 1.09254801273345947265625f * _2001.x;
            float3 _3141 = max(((((((((_3040.xyz * 0.2820949852466583251953125f) + (float3(_3040.w, _3047.xy) * (0.48860299587249755859375f * _2001.y))) + (float3(_3047.zw, _3054.x) * (0.48860299587249755859375f * _2001.z))) + (_3054.yzw * (0.48860299587249755859375f * _2001.x))) + (_3061.xyz * (_3111 * _2001.y))) + (float3(_3061.w, _3068.xy) * ((1.09254801273345947265625f * _2001.y) * _2001.z))) + (float3(_3068.zw, _3075.x) * (0.3153919875621795654296875f * (((3.0f * _2001.z) * _2001.z) - 1.0f)))) + (_3075.yzw * (_3111 * _2001.z))) + (probeVolumeImage.Load(int3(int2(_3035 + 6, _3023), 0)).xyz * (0.546274006366729736328125f * ((_2001.x * _2001.x) - (_2001.y * _2001.y)))), 0.0f.xxx);
            float3 _2178 = _2168.x.xxx;
            float3 _2184 = _2168.y.xxx;
            _2000 = lerp(lerp(lerp(_2308, _2427, _2178), lerp(_2546, _2665, _2178), _2184), lerp(lerp(_2784, _2903, _2178), lerp(_3022, _3141, _2178), _2184), _2168.z.xxx);
            break;
        }
        _2000 = draw_environment.data[0].xyz;
        break;
    } while(false);
    int _3149 = int(draw_environment.data[0].w);
    shadowed = false;
    int i = 0;
    float3 lit = albedo * (_2000 * 1.14999997615814208984375f);
    bool _24;
    float vis;
    float3 _3150;
    float _3151;
    float _3218;
    bool _3219;
    int _3220;
    int _3221;
    float _3222;
    float _3223;
    float4x4 _3224;
    bool _3225;
    bool _3226;
    bool _3227;
    float _3228;
    float4x4 _3229;
    float _3625;
    bool _3626;
    float _3828;
    bool _3829;
    float2 _4030;
    for (;;)
    {
        if (!(i < 8))
        {
            break;
        }
        if (i >= _3149)
        {
            break;
        }
        int _3154 = 2 * i;
        int _3155 = 4 + _3154;
        bool _3160 = draw_environment.data[_3155].w > 0.0f;
        if (_3160)
        {
            _3150 = draw_environment.data[_3155].xyz - input_worldPosition;
        }
        else
        {
            _3150 = draw_environment.data[_3155].xyz;
        }
        float _3169 = max(length(_3150), 9.9999999747524270787835121154785e-07f);
        float3 L = _3150 / _3169.xxx;
        if (_3160)
        {
            _3151 = max(1.0f - (_3169 / draw_environment.data[_3155].w), 0.0f);
        }
        else
        {
            _3151 = 1.0f;
        }
        if (dot(draw_spotCones.data[i].xyz, draw_spotCones.data[i].xyz) > 0.0f)
        {
            _3151 *= smoothstep(draw_spotCones.data[i].w, draw_environment.data[5 + _3154].w, dot(-L, draw_spotCones.data[i].xyz));
        }
        float3 rad = (draw_environment.data[5 + _3154].xyz * _3151) * _3151;
        if (!shadowed)
        {
            _24 = draw_environment.data[4 + (2 * i)].w == 0.0f;
        }
        else
        {
            _24 = false;
        }
        if (_24)
        {
            do
            {
                float _3234 = clamp(L.y, 0.0f, 1.0f);
                float _3236 = frac(52.98291778564453125f * frac(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375f, 0.005837149918079376220703125f)))) * 6.283185482025146484375f;
                if (draw_shadow.w == 4.0f)
                {
                    _3219 = true;
                }
                else
                {
                    _3219 = draw_shadow.w == 5.0f;
                }
                if (_3219)
                {
                    int _3254 = int(draw_cascadeShadow.data[13].x);
                    if (_3254 < 2)
                    {
                        _3218 = 1.0f;
                        break;
                    }
                    float4x4 _3615 = transpose(float4x4(draw_cascadeShadow.data[0], draw_cascadeShadow.data[1], draw_cascadeShadow.data[2], draw_cascadeShadow.data[3]));
                    float4x4 _3619 = transpose(float4x4(draw_cascadeShadow.data[4], draw_cascadeShadow.data[5], draw_cascadeShadow.data[6], draw_cascadeShadow.data[7]));
                    float4x4 _3623 = transpose(float4x4(draw_cascadeShadow.data[8], draw_cascadeShadow.data[9], draw_cascadeShadow.data[10], draw_cascadeShadow.data[11]));
                    float _3285 = 1.0f - _3234;
                    float3 _3289 = input_worldPosition + (float3(0.0f, 1.0f, 0.0f) * (0.0599999986588954925537109375f + (0.10999999940395355224609375f * _3285)));
                    _3220 = 0;
                    for (;;)
                    {
                        if (!(_3220 < 3))
                        {
                            _3221 = -1;
                            _3222 = 0.0f;
                            break;
                        }
                        if (_3220 >= _3254)
                        {
                            _3221 = -1;
                            _3222 = 0.0f;
                            break;
                        }
                        if (_3220 == 0)
                        {
                            _3224 = _3615;
                        }
                        else
                        {
                            if (_3220 == 1)
                            {
                                _3224 = _3619;
                            }
                            else
                            {
                                _3224 = _3623;
                            }
                        }
                        float4 _3314 = mul(_3224, float4(_3289, 1.0f));
                        float _3316 = _3314.w;
                        float3 _3318 = _3314.xyz / _3316.xxx;
                        if (_3316 > 0.0f)
                        {
                            _3219 = abs(_3318.x) <= 0.9900000095367431640625f;
                        }
                        else
                        {
                            _3219 = false;
                        }
                        if (_3219)
                        {
                            _3225 = abs(_3318.y) <= 0.9900000095367431640625f;
                        }
                        else
                        {
                            _3225 = false;
                        }
                        if (_3225)
                        {
                            _3226 = _3318.z >= 0.0f;
                        }
                        else
                        {
                            _3226 = false;
                        }
                        if (_3226)
                        {
                            _3227 = _3318.z <= 1.0f;
                        }
                        else
                        {
                            _3227 = false;
                        }
                        if (_3227)
                        {
                            _3221 = _3220;
                            _3222 = max(abs(_3318.x), abs(_3318.y));
                            break;
                        }
                        _3220++;
                        continue;
                    }
                    if (_3221 < 0)
                    {
                        _3218 = 1.0f;
                        break;
                    }
                    float _3368 = draw_cascadeShadow.data[14].z / float(_3254);
                    float _3373 = draw_cascadeShadow.data[13].y * (1.0f + (1.35000002384185791015625f * _3285));
                    bool _3377 = _3221 == 0;
                    if (_3377)
                    {
                        _3223 = 1.0f;
                    }
                    else
                    {
                        if (_3221 == 1)
                        {
                            _3223 = 1.85000002384185791015625f;
                        }
                        else
                        {
                            _3223 = 3.0f;
                        }
                    }
                    float _3387 = 0.054999999701976776123046875f + (0.0949999988079071044921875f * _3285);
                    if (_3377)
                    {
                        _3224 = _3615;
                    }
                    else
                    {
                        if (_3221 == 1)
                        {
                            _3224 = _3619;
                        }
                        else
                        {
                            _3224 = _3623;
                        }
                    }
                    float4 _3407 = float4(draw_cascadeShadow.data[14].x + (float(_3221) * _3368), draw_cascadeShadow.data[14].y, _3368, draw_cascadeShadow.data[14].w);
                    float _3409 = _3373 * _3223;
                    do
                    {
                        float4 _3637 = mul(_3224, float4(input_worldPosition + (float3(0.0f, 1.0f, 0.0f) * (_3387 * _3223)), 1.0f));
                        float _3639 = _3637.w;
                        float3 _3641 = _3637.xyz / _3639.xxx;
                        if (_3639 <= 0.0f)
                        {
                            _3626 = true;
                        }
                        else
                        {
                            float2 _3645 = abs(_3641.xy);
                            _3626 = any(bool2(_3645.x > 0.99500000476837158203125f.xx.x, _3645.y > 0.99500000476837158203125f.xx.y));
                        }
                        if (_3626)
                        {
                            _3626 = true;
                        }
                        else
                        {
                            _3626 = _3641.z < 0.0f;
                        }
                        if (_3626)
                        {
                            _3626 = true;
                        }
                        else
                        {
                            _3626 = _3641.z > 1.0f;
                        }
                        if (_3626)
                        {
                            _3625 = 1.0f;
                            break;
                        }
                        uint _3787_dummy_parameter;
                        uint2 _3787 = spvTextureSize(shadowImage, uint(0), _3787_dummy_parameter);
                        float2 _3794 = float2(float(_3787.x), float(_3787.y));
                        float2 _3667 = _3407.zw * _3794;
                        float2 _3672 = ((_3641.xy * float2(0.5f, -0.5f)) + 0.5f.xx) * _3667;
                        int _3627 = 0;
                        float _3629 = 0.0f;
                        int _3628 = 0;
                        for (;;)
                        {
                            if (!(_3627 < 8))
                            {
                                break;
                            }
                            float _3797 = float(_3627);
                            float _3803 = (_3797 * 2.3999631404876708984375f) + _3236;
                            float2 _3693 = _3407.xy + (clamp(_3672 + ((float2(cos(_3803), sin(_3803)) * sqrt((_3797 + 0.5f) * 0.125f)) * 5.5f), 0.5f.xx, _3667 - 0.5f.xx) / _3794);
                            float _3695 = _3693.y;
                            _3693.y = lerp(_3695, 1.0f - _3695, draw_options.z);
                            float _3810 = dot(shadowImage.SampleLevel(_shadowImage_sampler, _3693, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
                            if (_3810 < (_3641.z - _3409))
                            {
                                _3629 += _3810;
                                _3628++;
                            }
                            _3627++;
                            continue;
                        }
                        if (_3628 == 0)
                        {
                            _3625 = 1.0f;
                            break;
                        }
                        float _3727 = _3641.z;
                        float _3732 = clamp(1.14999997615814208984375f + (max(_3727 - (_3629 / float(_3628)), 0.0f) * (130.0f / _3223)), 1.14999997615814208984375f, 7.5f);
                        _3627 = 0;
                        float _3631 = 0.0f;
                        for (;;)
                        {
                            if (!(_3627 < 16))
                            {
                                break;
                            }
                            float _3813 = float(_3627);
                            float _3819 = (_3813 * 2.3999631404876708984375f) + _3236;
                            float2 _3750 = _3407.xy + (clamp(_3672 + ((float2(cos(_3819), sin(_3819)) * sqrt((_3813 + 0.5f) * 0.0625f)) * _3732), 0.5f.xx, _3667 - 0.5f.xx) / _3794);
                            float _3752 = _3750.y;
                            _3750.y = lerp(_3752, 1.0f - _3752, draw_options.z);
                            if ((_3727 - _3409) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _3750, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                            {
                                _3629 = 1.0f;
                            }
                            else
                            {
                                _3629 = 0.0f;
                            }
                            _3627++;
                            _3631 += _3629;
                            continue;
                        }
                        _3625 = 1.0f - (draw_cascadeShadow.data[13].z * (_3631 * 0.0625f));
                        break;
                    } while(false);
                    if (draw_cascadeShadow.data[12].w > 0.0f)
                    {
                        _3219 = (_3221 + 1) < _3254;
                    }
                    else
                    {
                        _3219 = false;
                    }
                    if (_3219)
                    {
                        float _3428 = smoothstep(1.0f - draw_cascadeShadow.data[12].w, 1.0f, _3222);
                        if (_3428 > 0.0f)
                        {
                            int _3432 = _3221 + 1;
                            bool _3433 = _3432 == 1;
                            if (_3433)
                            {
                                _3228 = 1.85000002384185791015625f;
                            }
                            else
                            {
                                _3228 = 3.0f;
                            }
                            if (_3433)
                            {
                                _3229 = _3619;
                            }
                            else
                            {
                                _3229 = _3623;
                            }
                            float4 _3447 = float4(draw_cascadeShadow.data[14].x + (float(_3432) * _3368), draw_cascadeShadow.data[14].y, _3368, draw_cascadeShadow.data[14].w);
                            float _3449 = _3373 * _3228;
                            do
                            {
                                float4 _3840 = mul(_3229, float4(input_worldPosition + (float3(0.0f, 1.0f, 0.0f) * (_3387 * _3228)), 1.0f));
                                float _3842 = _3840.w;
                                float3 _3844 = _3840.xyz / _3842.xxx;
                                if (_3842 <= 0.0f)
                                {
                                    _3829 = true;
                                }
                                else
                                {
                                    float2 _3848 = abs(_3844.xy);
                                    _3829 = any(bool2(_3848.x > 0.99500000476837158203125f.xx.x, _3848.y > 0.99500000476837158203125f.xx.y));
                                }
                                if (_3829)
                                {
                                    _3829 = true;
                                }
                                else
                                {
                                    _3829 = _3844.z < 0.0f;
                                }
                                if (_3829)
                                {
                                    _3829 = true;
                                }
                                else
                                {
                                    _3829 = _3844.z > 1.0f;
                                }
                                if (_3829)
                                {
                                    _3828 = 1.0f;
                                    break;
                                }
                                uint _3990_dummy_parameter;
                                uint2 _3990 = spvTextureSize(shadowImage, uint(0), _3990_dummy_parameter);
                                float2 _3997 = float2(float(_3990.x), float(_3990.y));
                                float2 _3870 = _3447.zw * _3997;
                                float2 _3875 = ((_3844.xy * float2(0.5f, -0.5f)) + 0.5f.xx) * _3870;
                                int _3830 = 0;
                                float _3832 = 0.0f;
                                int _3831 = 0;
                                for (;;)
                                {
                                    if (!(_3830 < 8))
                                    {
                                        break;
                                    }
                                    float _4000 = float(_3830);
                                    float _4006 = (_4000 * 2.3999631404876708984375f) + _3236;
                                    float2 _3896 = _3447.xy + (clamp(_3875 + ((float2(cos(_4006), sin(_4006)) * sqrt((_4000 + 0.5f) * 0.125f)) * 5.5f), 0.5f.xx, _3870 - 0.5f.xx) / _3997);
                                    float _3898 = _3896.y;
                                    _3896.y = lerp(_3898, 1.0f - _3898, draw_options.z);
                                    float _4013 = dot(shadowImage.SampleLevel(_shadowImage_sampler, _3896, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
                                    if (_4013 < (_3844.z - _3449))
                                    {
                                        _3832 += _4013;
                                        _3831++;
                                    }
                                    _3830++;
                                    continue;
                                }
                                if (_3831 == 0)
                                {
                                    _3828 = 1.0f;
                                    break;
                                }
                                float _3930 = _3844.z;
                                float _3935 = clamp(1.14999997615814208984375f + (max(_3930 - (_3832 / float(_3831)), 0.0f) * (130.0f / _3228)), 1.14999997615814208984375f, 7.5f);
                                _3830 = 0;
                                float _3834 = 0.0f;
                                for (;;)
                                {
                                    if (!(_3830 < 16))
                                    {
                                        break;
                                    }
                                    float _4016 = float(_3830);
                                    float _4022 = (_4016 * 2.3999631404876708984375f) + _3236;
                                    float2 _3953 = _3447.xy + (clamp(_3875 + ((float2(cos(_4022), sin(_4022)) * sqrt((_4016 + 0.5f) * 0.0625f)) * _3935), 0.5f.xx, _3870 - 0.5f.xx) / _3997);
                                    float _3955 = _3953.y;
                                    _3953.y = lerp(_3955, 1.0f - _3955, draw_options.z);
                                    if ((_3930 - _3449) > dot(shadowImage.SampleLevel(_shadowImage_sampler, _3953, 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                                    {
                                        _3832 = 1.0f;
                                    }
                                    else
                                    {
                                        _3832 = 0.0f;
                                    }
                                    _3830++;
                                    _3834 += _3832;
                                    continue;
                                }
                                _3828 = 1.0f - (draw_cascadeShadow.data[13].z * (_3834 * 0.0625f));
                                break;
                            } while(false);
                            _3218 = lerp(_3625, _3828, _3428);
                            break;
                        }
                    }
                    _3218 = _3625;
                    break;
                }
                if (draw_shadow.w == 1.0f)
                {
                    _3219 = true;
                }
                else
                {
                    _3219 = draw_shadow.w == 3.0f;
                }
                if (!_3219)
                {
                    _3218 = 1.0f;
                    break;
                }
                float _3471 = 1.0f - _3234;
                float _3480 = draw_shadow.x * (1.0f + (1.35000002384185791015625f * _3471));
                float4 _3484 = mul(draw_shadowView, float4(input_worldPosition + (float3(0.0f, 1.0f, 0.0f) * (0.054999999701976776123046875f + (0.0949999988079071044921875f * _3471))), 1.0f));
                float _3486 = _3484.w;
                float3 _3488 = _3484.xyz / _3486.xxx;
                if (_3486 <= 0.0f)
                {
                    _3219 = true;
                }
                else
                {
                    float2 _3492 = abs(_3488.xy);
                    _3219 = any(bool2(_3492.x > 0.99500000476837158203125f.xx.x, _3492.y > 0.99500000476837158203125f.xx.y));
                }
                if (_3219)
                {
                    _3219 = true;
                }
                else
                {
                    _3219 = _3488.z < 0.0f;
                }
                if (_3219)
                {
                    _3219 = true;
                }
                else
                {
                    _3219 = _3488.z > 1.0f;
                }
                if (_3219)
                {
                    _3218 = 1.0f;
                    break;
                }
                float2 _4035 = (_3488.xy * float2(0.5f, -0.5f)) + 0.5f.xx;
                if (draw_options.z > 0.0f)
                {
                    _4030 = float2(_4035.x, 1.0f - _4035.y);
                }
                else
                {
                    _4030 = _4035;
                }
                uint _4054_dummy_parameter;
                uint2 _4054 = spvTextureSize(shadowImage, uint(0), _4054_dummy_parameter);
                float2 _3516 = 1.0f.xx / float2(float(_4054.x), float(_4054.y));
                _3220 = 0;
                _3222 = 0.0f;
                _3221 = 0;
                for (;;)
                {
                    if (!(_3220 < 8))
                    {
                        break;
                    }
                    float _4064 = float(_3220);
                    float _4070 = (_4064 * 2.3999631404876708984375f) + _3236;
                    float _4077 = dot(shadowImage.SampleLevel(_shadowImage_sampler, clamp(_4030 + (((float2(cos(_4070), sin(_4070)) * sqrt((_4064 + 0.5f) * 0.125f)) * 6.5f) * _3516), 0.001000000047497451305389404296875f.xx, 0.999000012874603271484375f.xx), 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f));
                    if (_4077 < (_3488.z - _3480))
                    {
                        _3222 += _4077;
                        _3221++;
                    }
                    _3220++;
                    continue;
                }
                if (_3221 == 0)
                {
                    _3218 = 1.0f;
                    break;
                }
                float _3555 = _3488.z;
                float _3564 = clamp(1.25f + (max(_3555 - (_3222 / float(_3221)), 0.0f) * 140.0f), 1.25f, 8.5f);
                _3220 = 0;
                _3223 = 0.0f;
                for (;;)
                {
                    if (!(_3220 < 16))
                    {
                        break;
                    }
                    float _4080 = float(_3220);
                    float _4086 = (_4080 * 2.3999631404876708984375f) + _3236;
                    if ((_3555 - _3480) > dot(shadowImage.SampleLevel(_shadowImage_sampler, clamp(_4030 + (((float2(cos(_4086), sin(_4086)) * sqrt((_4080 + 0.5f) * 0.0625f)) * _3564) * _3516), 0.001000000047497451305389404296875f.xx, 0.999000012874603271484375f.xx), 0.0f).xyz, float3(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f)))
                    {
                        _3222 = 1.0f;
                    }
                    else
                    {
                        _3222 = 0.0f;
                    }
                    _3220++;
                    _3223 += _3222;
                    continue;
                }
                _3218 = 1.0f - (draw_shadow.y * (_3223 * 0.0625f));
                break;
            } while(false);
            vis = lerp(1.0f, _3218, clamp(parameters_shadowStrength, 0.0f, 1.0f));
            shadowed = true;
        }
        else
        {
            vis = 1.0f;
        }
        i++;
        lit += (((albedo * rad) * (max((dot(_267, L) + _274) / (1.0f + _274), 0.0f) + ((pow(1.0f - max(dot(_267, _243), 0.0f), 2.5f) * parameters_rimStrength) * _225))) * vis);
        continue;
    }
    float3 _4106 = input_worldPosition - draw_environment.data[2].xyz;
    float _4110 = length(_4106);
    float _4118 = (draw_environment.data[1].w * _4110) * exp(clamp((-(input_worldPosition.y - draw_environment.data[3].x)) * draw_environment.data[2].w, -20.0f, 20.0f));
    float3 _4121 = _4106 / max(_4110, 9.9999999747524270787835121154785e-07f).xxx;
    _4156 = false;
    float3 _4157;
    do
    {
        if (draw_environment.data[3].y <= 0.0f)
        {
            _4156 = true;
            _4157 = draw_environment.data[1].xyz;
            break;
        }
        int _4158 = 0;
        float3 _4159;
        for (;;)
        {
            bool _4176_ladder_break = false;
            do
            {
                if (!(_4158 < int(draw_environment.data[0].w)))
                {
                    _4176_ladder_break = true;
                    break;
                }
                int _4187 = 2 * _4158;
                int _4188 = 4 + _4187;
                if (draw_environment.data[_4188].w != 0.0f)
                {
                    break;
                }
                if (length(draw_environment.data[22].xyz) > 0.0f)
                {
                    _4159 = draw_environment.data[22].xyz;
                }
                else
                {
                    _4159 = draw_environment.data[_4188].xyz;
                }
                float _4211 = draw_environment.data[3].z * draw_environment.data[3].z;
                _4156 = true;
                _4157 = draw_environment.data[1].xyz + ((draw_environment.data[5 + _4187].xyz * draw_environment.data[3].y) * ((1.0f - _4211) / pow(max((1.0f + _4211) - ((2.0f * draw_environment.data[3].z) * dot(_4121, normalize(_4159))), 9.9999997473787516355514526367188e-05f), 1.5f)));
                _4176_ladder_break = true;
                break;
            } while(false);
            if (_4176_ladder_break)
            {
                break;
            }
            _4158++;
            continue;
        }
        if (_4156)
        {
            break;
        }
        _4156 = true;
        _4157 = draw_environment.data[1].xyz;
        break;
    } while(false);
    float _4147 = (draw_environment.data[20].w * length(input_worldPosition - draw_environment.data[2].xyz)) * exp(clamp((-(input_worldPosition.y - draw_environment.data[21].x)) * draw_environment.data[21].y, -20.0f, 20.0f));
    entryPointParam_litSpriteFragment = float4(lerp(lerp(lerp(albedo * 0.550000011920928955078125f, lit, _225.xxx), _4157, (1.0f - exp((-_4118) * _4118)).xxx), draw_environment.data[20].xyz, (1.0f - exp((-_4147) * _4147)).xxx) * alpha, alpha);
}

SPIRV_Cross_Output main(SPIRV_Cross_Input stage_input)
{
    gl_FragCoord = stage_input.gl_FragCoord;
    gl_FragCoord.w = 1.0 / gl_FragCoord.w;
    input_worldPosition = stage_input.input_worldPosition;
    input_texcoord = stage_input.input_texcoord;
    input_vertexColor = stage_input.input_vertexColor;
    input_worldNormal = stage_input.input_worldNormal;
    input_texcoord1 = stage_input.input_texcoord1;
    input_texcoord2 = stage_input.input_texcoord2;
    input_texcoord3 = stage_input.input_texcoord3;
    frag_main();
    SPIRV_Cross_Output stage_output;
    stage_output.entryPointParam_litSpriteFragment = entryPointParam_litSpriteFragment;
    return stage_output;
}
