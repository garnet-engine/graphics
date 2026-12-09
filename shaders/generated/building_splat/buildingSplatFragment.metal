#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

struct _Array_std140_matrix_float_4_4_32
{
    float4x4 data[32];
};

struct _Array_std140_vector_float_4_23
{
    float4 data[23];
};

struct _Array_std140_matrix_float_4_4_128
{
    float4x4 data[128];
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

struct Draw3D_std140
{
    float4x4 viewProjection;
    _Array_std140_matrix_float_4_4_32 models;
    float4 tint;
    float4 material;
    float4 attributes;
    float4 uvU;
    float4 uvV;
    _Array_std140_vector_float_4_23 environment;
    float4 options;
    float4x4 shadowView;
    float4 shadow;
    _Array_std140_matrix_float_4_4_128 joints;
    float4 physical;
    float4 emission;
    float4 mapFlags;
    _Array_std140_vector_float_4_6 diffuseProbe;
    _Array_std140_vector_float_4_8 spotCones;
    _Array_std140_vector_float_4_48 boundShadow;
    float4 outline;
    float4 clipPlane;
    float4x4 inverseViewProjection;
    float4 sceneDepthParams;
    _Array_std140_vector_float_4_15 cascadeShadow;
    _Array_std140_vector_float_4_2 sceneEnv;
    float4 lightmap;
    float4 lightmapRect;
    float4x4 previousViewProjection;
    float4x4 previousModel;
    float4 probeBoundsMin;
    float4 probeBoundsMax;
    float4 probeGrid;
    float4 clusterParams;
    float4 reflectionBoundsMin;
    float4 reflectionBoundsMax;
    float4 reflectionOrigin;
    _Array_std140_vector_float_4_2 morphWeights;
    float4 morphParams;
    float4 clusterGridParams;
    float4 clusterDepthParams;
    float4 clusterViewZ;
    float4 instanceParams;
};

struct BuildingSplatParameters_std140
{
    float tileScale;
    float heightBlend;
    float worldVariation;
    float specularStrength;
    float waterY;
    int wetLine;
};

struct buildingSplatFragment_out
{
    float4 entryPointParam_buildingSplatFragment [[color(0)]];
};

struct buildingSplatFragment_in
{
    float3 input_worldPosition [[user(locn0)]];
    float3 input_worldNormal [[user(locn1)]];
    float2 input_texcoord [[user(locn2)]];
    float4 input_vertexColor [[user(locn3)]];
    float2 input_texcoord1 [[user(locn5)]];
    float2 input_texcoord2 [[user(locn6)]];
    float2 input_texcoord3 [[user(locn7)]];
};

fragment buildingSplatFragment_out buildingSplatFragment(buildingSplatFragment_in in [[stage_in]], constant Draw3D_std140& draw [[buffer(2)]], constant BuildingSplatParameters_std140& parameters [[buffer(9)]], texture2d<float> base [[texture(0)]], texture2d<float> shadowImage [[texture(1)]], texture2d<float> metallicRoughnessMap [[texture(3)]], texture2d<float> normalMap [[texture(4)]], texture2d<float> lightmapImage [[texture(10)]], texture2d<float> probeVolumeImage [[texture(11)]], sampler baseSmplr [[sampler(0)]], sampler shadowImageSmplr [[sampler(1)]], sampler metallicRoughnessMapSmplr [[sampler(3)]], sampler normalMapSmplr [[sampler(4)]], sampler lightmapImageSmplr [[sampler(10)]], sampler probeVolumeImageSmplr [[sampler(11)]], bool gl_FrontFacing [[front_facing]], float4 gl_FragCoord [[position]])
{
    bool _5048 = false;
    buildingSplatFragment_out out = {};
    float3 _2547 = float3(in.input_texcoord, 1.0);
    float _2551 = dot(draw.uvU.xyz, _2547);
    float _2555 = dot(draw.uvV.xyz, _2547);
    float2 _2544;
    if (draw.options.y > 0.0)
    {
        _2544 = float2(_2551, 1.0 - _2555);
    }
    else
    {
        _2544 = float2(_2551, _2555);
    }
    float3 _2569 = dfdx(in.input_worldPosition);
    float3 _2576 = dfdy(in.input_worldPosition);
    float3 _2573 = -_2576;
    float2 _2579 = dfdx(_2544);
    float2 _2586 = dfdy(_2544);
    float2 _2583 = -_2586;
    if ((dot(draw.clipPlane.xyz, in.input_worldPosition) + draw.clipPlane.w) < 0.0)
    {
        discard_fragment();
    }
    float3 geomN;
    if (length(in.input_worldNormal) > 9.9999997473787516355514526367188e-05)
    {
        geomN = fast::normalize(in.input_worldNormal);
    }
    else
    {
        geomN = fast::normalize(cross(_2569, _2573));
    }
    if (!gl_FrontFacing)
    {
        geomN = -geomN;
    }
    float _256 = precise::max(parameters.tileScale, 0.0500000007450580596923828125);
    float2 _2605 = (float2(0.0199999995529651641845703125) + (fract(_2544 * _256) * 0.959999978542327880859375)) * 0.5;
    float2 _2616 = float2(0.5, 0.0) + ((float2(0.0199999995529651641845703125) + (fract(_2544 * _256) * 0.959999978542327880859375)) * 0.5);
    float2 _2626 = float2(0.0, 0.5) + ((float2(0.0199999995529651641845703125) + (fract(_2544 * _256) * 0.959999978542327880859375)) * 0.5);
    float2 _2636 = float2(0.5) + ((float2(0.0199999995529651641845703125) + (fract(_2544 * _256) * 0.959999978542327880859375)) * 0.5);
    float _284 = _256 * 0.4799999892711639404296875;
    float2 qduv1 = _2579 * _284;
    float2 qduv2 = _2583 * _284;
    bool hasNormal = abs(draw.mapFlags.y) > 0.5;
    float4 n0;
    float4 n1;
    float4 n2;
    float4 n3;
    if (hasNormal)
    {
        float2 _2637;
        if (draw.mapFlags.y < 0.0)
        {
            _2637 = float2(_2605.x, 1.0 - _2605.y);
        }
        else
        {
            _2637 = _2605;
        }
        float2 _2649;
        if (draw.mapFlags.y < 0.0)
        {
            _2649 = float2(_2616.x, 1.0 - _2616.y);
        }
        else
        {
            _2649 = _2616;
        }
        float2 _2661;
        if (draw.mapFlags.y < 0.0)
        {
            _2661 = float2(_2626.x, 1.0 - _2626.y);
        }
        else
        {
            _2661 = _2626;
        }
        float2 _2673;
        if (draw.mapFlags.y < 0.0)
        {
            _2673 = float2(_2636.x, 1.0 - _2636.y);
        }
        else
        {
            _2673 = _2636;
        }
        n0 = normalMap.sample(normalMapSmplr, _2637, gradient2d(qduv1, qduv2));
        n1 = normalMap.sample(normalMapSmplr, _2649, gradient2d(qduv1, qduv2));
        n2 = normalMap.sample(normalMapSmplr, _2661, gradient2d(qduv1, qduv2));
        n3 = normalMap.sample(normalMapSmplr, _2673, gradient2d(qduv1, qduv2));
    }
    else
    {
        n0 = float4(0.5, 0.5, 1.0, 0.5);
        n1 = float4(0.5, 0.5, 1.0, 0.5);
        n2 = float4(0.5, 0.5, 1.0, 0.5);
        n3 = float4(0.5, 0.5, 1.0, 0.5);
    }
    float4 _367 = precise::max(in.input_vertexColor, float4(0.0));
    float rawSum = ((_367.x + _367.y) + _367.z) + _367.w;
    float4 w;
    if (rawSum > 9.9999997473787516355514526367188e-05)
    {
        w = _367 / float4(rawSum);
    }
    else
    {
        w = float4(1.0, 0.0, 0.0, 0.0);
    }
    float _388 = fast::clamp(parameters.heightBlend, 0.0, 1.0);
    bool shadowed;
    if (_388 > 0.001000000047497451305389404296875)
    {
        shadowed = hasNormal;
    }
    else
    {
        shadowed = false;
    }
    if (shadowed)
    {
        float4 _409 = step(float4(0.001000000047497451305389404296875), w);
        float4 score = (w + (float4(n0.w, n1.w, n2.w, n3.w) * (0.449999988079071044921875 * _388))) * _409;
        float4 bw = precise::max(score - float4(precise::max(precise::max(score.x, score.y), precise::max(score.z, score.w)) - mix(0.550000011920928955078125, 0.07999999821186065673828125, _388)), float4(0.0)) * _409;
        float bsum = ((bw.x + bw.y) + bw.z) + bw.w;
        if (bsum > 9.9999997473787516355514526367188e-05)
        {
            w = bw / float4(bsum);
        }
    }
    float3 albedo_1 = ((((base.sample(baseSmplr, _2605, gradient2d(qduv1, qduv2)).xyz * w.x) + (base.sample(baseSmplr, _2616, gradient2d(qduv1, qduv2)).xyz * w.y)) + (base.sample(baseSmplr, _2626, gradient2d(qduv1, qduv2)).xyz * w.z)) + (base.sample(baseSmplr, _2636, gradient2d(qduv1, qduv2)).xyz * w.w)) * draw.tint.xyz;
    float3 albedo;
    if (parameters.worldVariation > 0.0)
    {
        float2 _477 = (in.input_worldPosition.xz * 0.10999999940395355224609375) + float2(in.input_worldPosition.y * 0.17000000178813934326171875, 2.2999999523162841796875);
        float2 _2687 = floor(_477);
        float2 _2688 = fract(_477);
        float2 _2693 = (_2688 * _2688) * (float2(3.0) - (_2688 * 2.0));
        float2 _2709 = fract(_2687 * float2(123.339996337890625, 456.209991455078125));
        float2 _2714 = _2709 + float2(dot(_2709, _2709 + float2(45.31999969482421875)));
        float2 _2722 = fract((_2687 + float2(1.0, 0.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _2727 = _2722 + float2(dot(_2722, _2722 + float2(45.31999969482421875)));
        float2 _2735 = fract((_2687 + float2(0.0, 1.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _2740 = _2735 + float2(dot(_2735, _2735 + float2(45.31999969482421875)));
        float2 _2748 = fract((_2687 + float2(1.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _2753 = _2748 + float2(dot(_2748, _2748 + float2(45.31999969482421875)));
        float _2701 = _2693.x;
        float2 _534 = (in.input_worldPosition.xz * 0.37000000476837158203125) - float2(in.input_worldPosition.y * 0.310000002384185791015625, 6.69999980926513671875);
        float2 _2760 = floor(_534);
        float2 _2761 = fract(_534);
        float2 _2766 = (_2761 * _2761) * (float2(3.0) - (_2761 * 2.0));
        float2 _2782 = fract(_2760 * float2(123.339996337890625, 456.209991455078125));
        float2 _2787 = _2782 + float2(dot(_2782, _2782 + float2(45.31999969482421875)));
        float2 _2795 = fract((_2760 + float2(1.0, 0.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _2800 = _2795 + float2(dot(_2795, _2795 + float2(45.31999969482421875)));
        float2 _2808 = fract((_2760 + float2(0.0, 1.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _2813 = _2808 + float2(dot(_2808, _2808 + float2(45.31999969482421875)));
        float2 _2821 = fract((_2760 + float2(1.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _2826 = _2821 + float2(dot(_2821, _2821 + float2(45.31999969482421875)));
        float _2774 = _2766.x;
        albedo = albedo_1 * (1.0 + (((((mix(mix(fract(_2714.x * _2714.y), fract(_2727.x * _2727.y), _2701), mix(fract(_2740.x * _2740.y), fract(_2753.x * _2753.y), _2701), _2693.y) - 0.5) * 0.64999997615814208984375) + ((mix(mix(fract(_2787.x * _2787.y), fract(_2800.x * _2800.y), _2774), mix(fract(_2813.x * _2813.y), fract(_2826.x * _2826.y), _2774), _2766.y) - 0.5) * 0.3499999940395355224609375)) * parameters.worldVariation) * 1.14999997615814208984375));
    }
    else
    {
        albedo = albedo_1;
    }
    float3 N;
    float nScale;
    if (hasNormal)
    {
        float3 _554 = cross(_2573, geomN);
        float3 _556 = cross(geomN, _2569);
        float3 T = (_554 * _2579.x) + (_556 * _2583.x);
        float3 B = (_554 * _2579.y) + (_556 * _2583.y);
        float _569 = precise::max(dot(T, T), dot(B, B));
        if (_569 > 1.0000000133514319600180897396058e-10)
        {
            float _573 = rsqrt(_569);
            float4 nm = (((n0 * w.x) + (n1 * w.y)) + (n2 * w.z)) + (n3 * w.w);
            if (draw.physical.x > 0.5)
            {
                nScale = draw.physical.w;
            }
            else
            {
                nScale = 1.0;
            }
            float2 _606 = ((nm.xy * 2.0) - float2(1.0)) * (nScale * 1.4500000476837158203125);
            N = fast::normalize((((T * _573) * _606.x) + ((B * _573) * _606.y)) + (geomN * precise::max((nm.z * 2.0) - 1.0, 0.25)));
            nScale = mix(0.839999973773956298828125, 1.0299999713897705078125, nm.w);
        }
        else
        {
            N = geomN;
            nScale = 1.0;
        }
    }
    else
    {
        N = geomN;
        nScale = 1.0;
    }
    float rough;
    if (draw.physical.x > 0.5)
    {
        rough = draw.physical.z;
    }
    else
    {
        rough = 0.7799999713897705078125;
    }
    float metal;
    if (draw.physical.x > 0.5)
    {
        metal = draw.physical.y;
    }
    else
    {
        metal = 0.0;
    }
    if (abs(draw.mapFlags.x) > 0.5)
    {
        float3 orm = (((metallicRoughnessMap.sample(metallicRoughnessMapSmplr, _2605, gradient2d(qduv1, qduv2)).xyz * w.x) + (metallicRoughnessMap.sample(metallicRoughnessMapSmplr, _2616, gradient2d(qduv1, qduv2)).xyz * w.y)) + (metallicRoughnessMap.sample(metallicRoughnessMapSmplr, _2626, gradient2d(qduv1, qduv2)).xyz * w.z)) + (metallicRoughnessMap.sample(metallicRoughnessMapSmplr, _2636, gradient2d(qduv1, qduv2)).xyz * w.w);
        rough = fast::clamp(orm.y * rough, 0.119999997317790985107421875, 0.980000019073486328125);
        metal = fast::clamp(orm.z, 0.0, 1.0);
        nScale *= mix(0.699999988079071044921875, 1.0, orm.x);
    }
    if (parameters.wetLine != 0)
    {
        float wet = 1.0 - smoothstep(-0.07999999821186065673828125, 0.4199999868869781494140625, in.input_worldPosition.y - parameters.waterY);
        rough = mix(rough, 0.1599999964237213134765625, wet);
        albedo *= mix(1.0, 0.62000000476837158203125, wet);
    }
    float3 _745 = fast::normalize(draw.environment.data[2].xyz - in.input_worldPosition);
    float3 _5132 = in.input_worldPosition;
    float3 _5133 = in.input_worldNormal;
    float2 _5134 = in.input_texcoord;
    float2 _5136 = in.input_texcoord1;
    float2 _5137 = in.input_texcoord2;
    float2 _5138 = in.input_texcoord3;
    float3 _2839;
    do
    {
        if (draw.lightmap.x != 0.0)
        {
            float _2926 = abs(draw.lightmap.x) - 1.0;
            float2 _2928;
            do
            {
                if (_2926 > 2.5)
                {
                    _2928 = _5138;
                    break;
                }
                if (_2926 > 1.5)
                {
                    _2928 = _5137;
                    break;
                }
                if (_2926 > 0.5)
                {
                    _2928 = _5136;
                    break;
                }
                _2928 = _5134;
                break;
            } while(false);
            float2 _2912 = (_2928 * draw.lightmapRect.xy) + draw.lightmapRect.zw;
            float2 _2951;
            if (draw.lightmap.x < 0.0)
            {
                _2951 = float2(_2912.x, 1.0 - _2912.y);
            }
            else
            {
                _2951 = _2912;
            }
            _2839 = lightmapImage.sample(lightmapImageSmplr, _2951).xyz * draw.lightmap.y;
            break;
        }
        float3 _2840;
        if (dot(_5133, _5133) > 0.0)
        {
            _2840 = fast::normalize(_5133);
        }
        else
        {
            _2840 = float3(0.0, 1.0, 0.0);
        }
        if (draw.probeBoundsMin.w > 0.5)
        {
            int _2987 = max(int(draw.probeGrid.x + 0.5), 1);
            int _2991 = max(int(draw.probeGrid.y + 0.5), 1);
            int _3000 = max(int(draw.probeBoundsMax.w + 0.5), 1) - 1;
            int _3002 = _2987 - 1;
            int _3004 = _2991 - 1;
            float3 _3007 = fast::clamp((_5132 - draw.probeBoundsMin.xyz) / precise::max(draw.probeBoundsMax.xyz - draw.probeBoundsMin.xyz, float3(9.9999997473787516355514526367188e-06)), float3(0.0), float3(1.0)) * float3(float(_3000), float(_3002), float(_3004));
            int _3011 = clamp(int(floor(_3007.x)), 0, _3000);
            int _3015 = clamp(int(floor(_3007.y)), 0, _3002);
            int _3019 = clamp(int(floor(_3007.z)), 0, _3004);
            int _3021 = min((_3011 + 1), _3000);
            int _3023 = min((_3015 + 1), _3002);
            int _3025 = min((_3019 + 1), _3004);
            float3 _3030 = _3007 - float3(float(_3011), float(_3015), float(_3019));
            int _3056 = (_3019 * _2987) + _3015;
            int _3052;
            if (draw.probeGrid.z > 0.5)
            {
                _3052 = ((_2987 * _2991) - 1) - _3056;
            }
            else
            {
                _3052 = _3056;
            }
            int _3064 = _3011 * 7;
            float4 _3069 = probeVolumeImage.read(uint2(int2(_3064, _3052)), 0);
            float4 _3076 = probeVolumeImage.read(uint2(int2(_3064 + 1, _3052)), 0);
            float4 _3083 = probeVolumeImage.read(uint2(int2(_3064 + 2, _3052)), 0);
            float4 _3090 = probeVolumeImage.read(uint2(int2(_3064 + 3, _3052)), 0);
            float4 _3097 = probeVolumeImage.read(uint2(int2(_3064 + 4, _3052)), 0);
            float4 _3104 = probeVolumeImage.read(uint2(int2(_3064 + 5, _3052)), 0);
            float _3140 = 1.09254801273345947265625 * _2840.x;
            float3 _3170 = precise::max(((((((((_3069.xyz * 0.2820949852466583251953125) + (float3(_3069.w, _3076.xy) * (0.48860299587249755859375 * _2840.y))) + (float3(_3076.zw, _3083.x) * (0.48860299587249755859375 * _2840.z))) + (_3083.yzw * (0.48860299587249755859375 * _2840.x))) + (_3090.xyz * (_3140 * _2840.y))) + (float3(_3090.w, _3097.xy) * ((1.09254801273345947265625 * _2840.y) * _2840.z))) + (float3(_3097.zw, _3104.x) * (0.3153919875621795654296875 * (((3.0 * _2840.z) * _2840.z) - 1.0)))) + (_3104.yzw * (_3140 * _2840.z))) + (probeVolumeImage.read(uint2(int2(_3064 + 6, _3052)), 0).xyz * (0.546274006366729736328125 * ((_2840.x * _2840.x) - (_2840.y * _2840.y)))), float3(0.0));
            int _3175 = (_3019 * _2987) + _3015;
            int _3171;
            if (draw.probeGrid.z > 0.5)
            {
                _3171 = ((_2987 * _2991) - 1) - _3175;
            }
            else
            {
                _3171 = _3175;
            }
            int _3183 = _3021 * 7;
            float4 _3188 = probeVolumeImage.read(uint2(int2(_3183, _3171)), 0);
            float4 _3195 = probeVolumeImage.read(uint2(int2(_3183 + 1, _3171)), 0);
            float4 _3202 = probeVolumeImage.read(uint2(int2(_3183 + 2, _3171)), 0);
            float4 _3209 = probeVolumeImage.read(uint2(int2(_3183 + 3, _3171)), 0);
            float4 _3216 = probeVolumeImage.read(uint2(int2(_3183 + 4, _3171)), 0);
            float4 _3223 = probeVolumeImage.read(uint2(int2(_3183 + 5, _3171)), 0);
            float _3259 = 1.09254801273345947265625 * _2840.x;
            float3 _3289 = precise::max(((((((((_3188.xyz * 0.2820949852466583251953125) + (float3(_3188.w, _3195.xy) * (0.48860299587249755859375 * _2840.y))) + (float3(_3195.zw, _3202.x) * (0.48860299587249755859375 * _2840.z))) + (_3202.yzw * (0.48860299587249755859375 * _2840.x))) + (_3209.xyz * (_3259 * _2840.y))) + (float3(_3209.w, _3216.xy) * ((1.09254801273345947265625 * _2840.y) * _2840.z))) + (float3(_3216.zw, _3223.x) * (0.3153919875621795654296875 * (((3.0 * _2840.z) * _2840.z) - 1.0)))) + (_3223.yzw * (_3259 * _2840.z))) + (probeVolumeImage.read(uint2(int2(_3183 + 6, _3171)), 0).xyz * (0.546274006366729736328125 * ((_2840.x * _2840.x) - (_2840.y * _2840.y)))), float3(0.0));
            int _3294 = (_3019 * _2987) + _3023;
            int _3290;
            if (draw.probeGrid.z > 0.5)
            {
                _3290 = ((_2987 * _2991) - 1) - _3294;
            }
            else
            {
                _3290 = _3294;
            }
            int _3302 = _3011 * 7;
            float4 _3307 = probeVolumeImage.read(uint2(int2(_3302, _3290)), 0);
            float4 _3314 = probeVolumeImage.read(uint2(int2(_3302 + 1, _3290)), 0);
            float4 _3321 = probeVolumeImage.read(uint2(int2(_3302 + 2, _3290)), 0);
            float4 _3328 = probeVolumeImage.read(uint2(int2(_3302 + 3, _3290)), 0);
            float4 _3335 = probeVolumeImage.read(uint2(int2(_3302 + 4, _3290)), 0);
            float4 _3342 = probeVolumeImage.read(uint2(int2(_3302 + 5, _3290)), 0);
            float _3378 = 1.09254801273345947265625 * _2840.x;
            float3 _3408 = precise::max(((((((((_3307.xyz * 0.2820949852466583251953125) + (float3(_3307.w, _3314.xy) * (0.48860299587249755859375 * _2840.y))) + (float3(_3314.zw, _3321.x) * (0.48860299587249755859375 * _2840.z))) + (_3321.yzw * (0.48860299587249755859375 * _2840.x))) + (_3328.xyz * (_3378 * _2840.y))) + (float3(_3328.w, _3335.xy) * ((1.09254801273345947265625 * _2840.y) * _2840.z))) + (float3(_3335.zw, _3342.x) * (0.3153919875621795654296875 * (((3.0 * _2840.z) * _2840.z) - 1.0)))) + (_3342.yzw * (_3378 * _2840.z))) + (probeVolumeImage.read(uint2(int2(_3302 + 6, _3290)), 0).xyz * (0.546274006366729736328125 * ((_2840.x * _2840.x) - (_2840.y * _2840.y)))), float3(0.0));
            int _3413 = (_3019 * _2987) + _3023;
            int _3409;
            if (draw.probeGrid.z > 0.5)
            {
                _3409 = ((_2987 * _2991) - 1) - _3413;
            }
            else
            {
                _3409 = _3413;
            }
            int _3421 = _3021 * 7;
            float4 _3426 = probeVolumeImage.read(uint2(int2(_3421, _3409)), 0);
            float4 _3433 = probeVolumeImage.read(uint2(int2(_3421 + 1, _3409)), 0);
            float4 _3440 = probeVolumeImage.read(uint2(int2(_3421 + 2, _3409)), 0);
            float4 _3447 = probeVolumeImage.read(uint2(int2(_3421 + 3, _3409)), 0);
            float4 _3454 = probeVolumeImage.read(uint2(int2(_3421 + 4, _3409)), 0);
            float4 _3461 = probeVolumeImage.read(uint2(int2(_3421 + 5, _3409)), 0);
            float _3497 = 1.09254801273345947265625 * _2840.x;
            float3 _3527 = precise::max(((((((((_3426.xyz * 0.2820949852466583251953125) + (float3(_3426.w, _3433.xy) * (0.48860299587249755859375 * _2840.y))) + (float3(_3433.zw, _3440.x) * (0.48860299587249755859375 * _2840.z))) + (_3440.yzw * (0.48860299587249755859375 * _2840.x))) + (_3447.xyz * (_3497 * _2840.y))) + (float3(_3447.w, _3454.xy) * ((1.09254801273345947265625 * _2840.y) * _2840.z))) + (float3(_3454.zw, _3461.x) * (0.3153919875621795654296875 * (((3.0 * _2840.z) * _2840.z) - 1.0)))) + (_3461.yzw * (_3497 * _2840.z))) + (probeVolumeImage.read(uint2(int2(_3421 + 6, _3409)), 0).xyz * (0.546274006366729736328125 * ((_2840.x * _2840.x) - (_2840.y * _2840.y)))), float3(0.0));
            int _3532 = (_3025 * _2987) + _3015;
            int _3528;
            if (draw.probeGrid.z > 0.5)
            {
                _3528 = ((_2987 * _2991) - 1) - _3532;
            }
            else
            {
                _3528 = _3532;
            }
            int _3540 = _3011 * 7;
            float4 _3545 = probeVolumeImage.read(uint2(int2(_3540, _3528)), 0);
            float4 _3552 = probeVolumeImage.read(uint2(int2(_3540 + 1, _3528)), 0);
            float4 _3559 = probeVolumeImage.read(uint2(int2(_3540 + 2, _3528)), 0);
            float4 _3566 = probeVolumeImage.read(uint2(int2(_3540 + 3, _3528)), 0);
            float4 _3573 = probeVolumeImage.read(uint2(int2(_3540 + 4, _3528)), 0);
            float4 _3580 = probeVolumeImage.read(uint2(int2(_3540 + 5, _3528)), 0);
            float _3616 = 1.09254801273345947265625 * _2840.x;
            float3 _3646 = precise::max(((((((((_3545.xyz * 0.2820949852466583251953125) + (float3(_3545.w, _3552.xy) * (0.48860299587249755859375 * _2840.y))) + (float3(_3552.zw, _3559.x) * (0.48860299587249755859375 * _2840.z))) + (_3559.yzw * (0.48860299587249755859375 * _2840.x))) + (_3566.xyz * (_3616 * _2840.y))) + (float3(_3566.w, _3573.xy) * ((1.09254801273345947265625 * _2840.y) * _2840.z))) + (float3(_3573.zw, _3580.x) * (0.3153919875621795654296875 * (((3.0 * _2840.z) * _2840.z) - 1.0)))) + (_3580.yzw * (_3616 * _2840.z))) + (probeVolumeImage.read(uint2(int2(_3540 + 6, _3528)), 0).xyz * (0.546274006366729736328125 * ((_2840.x * _2840.x) - (_2840.y * _2840.y)))), float3(0.0));
            int _3651 = (_3025 * _2987) + _3015;
            int _3647;
            if (draw.probeGrid.z > 0.5)
            {
                _3647 = ((_2987 * _2991) - 1) - _3651;
            }
            else
            {
                _3647 = _3651;
            }
            int _3659 = _3021 * 7;
            float4 _3664 = probeVolumeImage.read(uint2(int2(_3659, _3647)), 0);
            float4 _3671 = probeVolumeImage.read(uint2(int2(_3659 + 1, _3647)), 0);
            float4 _3678 = probeVolumeImage.read(uint2(int2(_3659 + 2, _3647)), 0);
            float4 _3685 = probeVolumeImage.read(uint2(int2(_3659 + 3, _3647)), 0);
            float4 _3692 = probeVolumeImage.read(uint2(int2(_3659 + 4, _3647)), 0);
            float4 _3699 = probeVolumeImage.read(uint2(int2(_3659 + 5, _3647)), 0);
            float _3735 = 1.09254801273345947265625 * _2840.x;
            float3 _3765 = precise::max(((((((((_3664.xyz * 0.2820949852466583251953125) + (float3(_3664.w, _3671.xy) * (0.48860299587249755859375 * _2840.y))) + (float3(_3671.zw, _3678.x) * (0.48860299587249755859375 * _2840.z))) + (_3678.yzw * (0.48860299587249755859375 * _2840.x))) + (_3685.xyz * (_3735 * _2840.y))) + (float3(_3685.w, _3692.xy) * ((1.09254801273345947265625 * _2840.y) * _2840.z))) + (float3(_3692.zw, _3699.x) * (0.3153919875621795654296875 * (((3.0 * _2840.z) * _2840.z) - 1.0)))) + (_3699.yzw * (_3735 * _2840.z))) + (probeVolumeImage.read(uint2(int2(_3659 + 6, _3647)), 0).xyz * (0.546274006366729736328125 * ((_2840.x * _2840.x) - (_2840.y * _2840.y)))), float3(0.0));
            int _3770 = (_3025 * _2987) + _3023;
            int _3766;
            if (draw.probeGrid.z > 0.5)
            {
                _3766 = ((_2987 * _2991) - 1) - _3770;
            }
            else
            {
                _3766 = _3770;
            }
            int _3778 = _3011 * 7;
            float4 _3783 = probeVolumeImage.read(uint2(int2(_3778, _3766)), 0);
            float4 _3790 = probeVolumeImage.read(uint2(int2(_3778 + 1, _3766)), 0);
            float4 _3797 = probeVolumeImage.read(uint2(int2(_3778 + 2, _3766)), 0);
            float4 _3804 = probeVolumeImage.read(uint2(int2(_3778 + 3, _3766)), 0);
            float4 _3811 = probeVolumeImage.read(uint2(int2(_3778 + 4, _3766)), 0);
            float4 _3818 = probeVolumeImage.read(uint2(int2(_3778 + 5, _3766)), 0);
            float _3854 = 1.09254801273345947265625 * _2840.x;
            float3 _3884 = precise::max(((((((((_3783.xyz * 0.2820949852466583251953125) + (float3(_3783.w, _3790.xy) * (0.48860299587249755859375 * _2840.y))) + (float3(_3790.zw, _3797.x) * (0.48860299587249755859375 * _2840.z))) + (_3797.yzw * (0.48860299587249755859375 * _2840.x))) + (_3804.xyz * (_3854 * _2840.y))) + (float3(_3804.w, _3811.xy) * ((1.09254801273345947265625 * _2840.y) * _2840.z))) + (float3(_3811.zw, _3818.x) * (0.3153919875621795654296875 * (((3.0 * _2840.z) * _2840.z) - 1.0)))) + (_3818.yzw * (_3854 * _2840.z))) + (probeVolumeImage.read(uint2(int2(_3778 + 6, _3766)), 0).xyz * (0.546274006366729736328125 * ((_2840.x * _2840.x) - (_2840.y * _2840.y)))), float3(0.0));
            int _3889 = (_3025 * _2987) + _3023;
            int _3885;
            if (draw.probeGrid.z > 0.5)
            {
                _3885 = ((_2987 * _2991) - 1) - _3889;
            }
            else
            {
                _3885 = _3889;
            }
            int _3897 = _3021 * 7;
            float4 _3902 = probeVolumeImage.read(uint2(int2(_3897, _3885)), 0);
            float4 _3909 = probeVolumeImage.read(uint2(int2(_3897 + 1, _3885)), 0);
            float4 _3916 = probeVolumeImage.read(uint2(int2(_3897 + 2, _3885)), 0);
            float4 _3923 = probeVolumeImage.read(uint2(int2(_3897 + 3, _3885)), 0);
            float4 _3930 = probeVolumeImage.read(uint2(int2(_3897 + 4, _3885)), 0);
            float4 _3937 = probeVolumeImage.read(uint2(int2(_3897 + 5, _3885)), 0);
            float _3973 = 1.09254801273345947265625 * _2840.x;
            float3 _4003 = precise::max(((((((((_3902.xyz * 0.2820949852466583251953125) + (float3(_3902.w, _3909.xy) * (0.48860299587249755859375 * _2840.y))) + (float3(_3909.zw, _3916.x) * (0.48860299587249755859375 * _2840.z))) + (_3916.yzw * (0.48860299587249755859375 * _2840.x))) + (_3923.xyz * (_3973 * _2840.y))) + (float3(_3923.w, _3930.xy) * ((1.09254801273345947265625 * _2840.y) * _2840.z))) + (float3(_3930.zw, _3937.x) * (0.3153919875621795654296875 * (((3.0 * _2840.z) * _2840.z) - 1.0)))) + (_3937.yzw * (_3973 * _2840.z))) + (probeVolumeImage.read(uint2(int2(_3897 + 6, _3885)), 0).xyz * (0.546274006366729736328125 * ((_2840.x * _2840.x) - (_2840.y * _2840.y)))), float3(0.0));
            float3 _3040 = float3(_3030.x);
            float3 _3046 = float3(_3030.y);
            _2839 = mix(mix(mix(_3170, _3289, _3040), mix(_3408, _3527, _3040), _3046), mix(mix(_3646, _3765, _3040), mix(_3884, _4003, _3040), _3046), float3(_3030.z));
            break;
        }
        float3 _4007 = _2840 * _2840;
        float3 _4004;
        if (_2840.x >= 0.0)
        {
            _4004 = draw.diffuseProbe.data[0].xyz;
        }
        else
        {
            _4004 = draw.diffuseProbe.data[1].xyz;
        }
        float3 _4014 = _4004;
        if (_2840.y >= 0.0)
        {
            _4004 = draw.diffuseProbe.data[2].xyz;
        }
        else
        {
            _4004 = draw.diffuseProbe.data[3].xyz;
        }
        float3 _4022 = _4004;
        if (_2840.z >= 0.0)
        {
            _4004 = draw.diffuseProbe.data[4].xyz;
        }
        else
        {
            _4004 = draw.diffuseProbe.data[5].xyz;
        }
        _2839 = draw.environment.data[0].xyz + (((_4014 * _4007.x) + (_4022 * _4007.y)) + (_4004 * _4007.z));
        break;
    } while(false);
    int _4041 = int(draw.environment.data[0].w);
    float3 diffuseTint = albedo * (1.0 - (metal * 0.85000002384185791015625));
    float3 _1250 = mix(float3(1.0), albedo, float3(metal));
    shadowed = false;
    float mainSunMask = 0.0;
    int i = 0;
    float3 direct = float3(0.0);
    float3 specTotal = float3(0.0);
    bool _37;
    float vis;
    float mainSunMask_1;
    float3 _4042;
    float _4043;
    float _4110;
    bool _4111;
    int _4112;
    int _4113;
    float _4114;
    float _4115;
    float4x4 _4116;
    bool _4117;
    bool _4118;
    bool _4119;
    float _4120;
    float4x4 _4121;
    float _4517;
    bool _4518;
    float _4720;
    bool _4721;
    float2 _4922;
    for (;;)
    {
        if (!(i < 8))
        {
            break;
        }
        if (i >= _4041)
        {
            break;
        }
        int _4046 = 2 * i;
        int _4047 = 4 + _4046;
        bool _4052 = draw.environment.data[_4047].w > 0.0;
        if (_4052)
        {
            _4042 = draw.environment.data[_4047].xyz - in.input_worldPosition;
        }
        else
        {
            _4042 = draw.environment.data[_4047].xyz;
        }
        float _4061 = precise::max(length(_4042), 9.9999999747524270787835121154785e-07);
        float3 L = _4042 / float3(_4061);
        if (_4052)
        {
            _4043 = precise::max(1.0 - (_4061 / draw.environment.data[_4047].w), 0.0);
        }
        else
        {
            _4043 = 1.0;
        }
        if (dot(draw.spotCones.data[i].xyz, draw.spotCones.data[i].xyz) > 0.0)
        {
            _4043 *= smoothstep(draw.spotCones.data[i].w, draw.environment.data[5 + _4046].w, dot(-L, draw.spotCones.data[i].xyz));
        }
        float3 rad = (draw.environment.data[5 + _4046].xyz * _4043) * _4043;
        if (!shadowed)
        {
            _37 = draw.environment.data[4 + (2 * i)].w == 0.0;
        }
        else
        {
            _37 = false;
        }
        if (_37)
        {
            do
            {
                float _4126 = fast::clamp(dot(geomN, L), 0.0, 1.0);
                float _4128 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                if (draw.shadow.w == 4.0)
                {
                    _4111 = true;
                }
                else
                {
                    _4111 = draw.shadow.w == 5.0;
                }
                if (_4111)
                {
                    int _4146 = int(draw.cascadeShadow.data[13].x);
                    if (_4146 < 2)
                    {
                        _4110 = 1.0;
                        break;
                    }
                    float4x4 _4507 = transpose(float4x4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                    float4x4 _4511 = transpose(float4x4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                    float4x4 _4515 = transpose(float4x4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                    float _4177 = 1.0 - _4126;
                    float3 _4181 = in.input_worldPosition + (geomN * (0.0599999986588954925537109375 + (0.10999999940395355224609375 * _4177)));
                    _4112 = 0;
                    for (;;)
                    {
                        if (!(_4112 < 3))
                        {
                            _4113 = -1;
                            _4114 = 0.0;
                            break;
                        }
                        if (_4112 >= _4146)
                        {
                            _4113 = -1;
                            _4114 = 0.0;
                            break;
                        }
                        if (_4112 == 0)
                        {
                            _4116 = _4507;
                        }
                        else
                        {
                            if (_4112 == 1)
                            {
                                _4116 = _4511;
                            }
                            else
                            {
                                _4116 = _4515;
                            }
                        }
                        float4 _4206 = float4(_4181, 1.0) * _4116;
                        float _4208 = _4206.w;
                        float3 _4210 = _4206.xyz / float3(_4208);
                        if (_4208 > 0.0)
                        {
                            _4111 = abs(_4210.x) <= 0.9900000095367431640625;
                        }
                        else
                        {
                            _4111 = false;
                        }
                        if (_4111)
                        {
                            _4117 = abs(_4210.y) <= 0.9900000095367431640625;
                        }
                        else
                        {
                            _4117 = false;
                        }
                        if (_4117)
                        {
                            _4118 = _4210.z >= 0.0;
                        }
                        else
                        {
                            _4118 = false;
                        }
                        if (_4118)
                        {
                            _4119 = _4210.z <= 1.0;
                        }
                        else
                        {
                            _4119 = false;
                        }
                        if (_4119)
                        {
                            _4113 = _4112;
                            _4114 = precise::max(abs(_4210.x), abs(_4210.y));
                            break;
                        }
                        _4112++;
                        continue;
                    }
                    if (_4113 < 0)
                    {
                        _4110 = 1.0;
                        break;
                    }
                    float _4260 = draw.cascadeShadow.data[14].z / float(_4146);
                    float _4265 = draw.cascadeShadow.data[13].y * (1.0 + (1.35000002384185791015625 * _4177));
                    bool _4269 = _4113 == 0;
                    if (_4269)
                    {
                        _4115 = 1.0;
                    }
                    else
                    {
                        if (_4113 == 1)
                        {
                            _4115 = 1.85000002384185791015625;
                        }
                        else
                        {
                            _4115 = 3.0;
                        }
                    }
                    float _4279 = 0.054999999701976776123046875 + (0.0949999988079071044921875 * _4177);
                    if (_4269)
                    {
                        _4116 = _4507;
                    }
                    else
                    {
                        if (_4113 == 1)
                        {
                            _4116 = _4511;
                        }
                        else
                        {
                            _4116 = _4515;
                        }
                    }
                    float4 _4299 = float4(draw.cascadeShadow.data[14].x + (float(_4113) * _4260), draw.cascadeShadow.data[14].y, _4260, draw.cascadeShadow.data[14].w);
                    float _4301 = _4265 * _4115;
                    do
                    {
                        float4 _4529 = float4(in.input_worldPosition + (geomN * (_4279 * _4115)), 1.0) * _4116;
                        float _4531 = _4529.w;
                        float3 _4533 = _4529.xyz / float3(_4531);
                        if (_4531 <= 0.0)
                        {
                            _4518 = true;
                        }
                        else
                        {
                            _4518 = any(abs(_4533.xy) > float2(0.99500000476837158203125));
                        }
                        if (_4518)
                        {
                            _4518 = true;
                        }
                        else
                        {
                            _4518 = _4533.z < 0.0;
                        }
                        if (_4518)
                        {
                            _4518 = true;
                        }
                        else
                        {
                            _4518 = _4533.z > 1.0;
                        }
                        if (_4518)
                        {
                            _4517 = 1.0;
                            break;
                        }
                        uint2 _4679 = uint2(shadowImage.get_width(), shadowImage.get_height());
                        float2 _4686 = float2(float(_4679.x), float(_4679.y));
                        float2 _4559 = _4299.zw * _4686;
                        float2 _4564 = ((_4533.xy * float2(0.5, -0.5)) + float2(0.5)) * _4559;
                        int _4519 = 0;
                        float _4521 = 0.0;
                        int _4520 = 0;
                        for (;;)
                        {
                            if (!(_4519 < 8))
                            {
                                break;
                            }
                            float _4689 = float(_4519);
                            float _4695 = (_4689 * 2.3999631404876708984375) + _4128;
                            float2 _4585 = _4299.xy + (fast::clamp(_4564 + ((float2(cos(_4695), sin(_4695)) * sqrt((_4689 + 0.5) * 0.125)) * 5.5), float2(0.5), _4559 - float2(0.5)) / _4686);
                            float _4587 = _4585.y;
                            _4585.y = mix(_4587, 1.0 - _4587, draw.options.z);
                            float _4702 = dot(shadowImage.sample(shadowImageSmplr, _4585, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                            if (_4702 < (_4533.z - _4301))
                            {
                                _4521 += _4702;
                                _4520++;
                            }
                            _4519++;
                            continue;
                        }
                        if (_4520 == 0)
                        {
                            _4517 = 1.0;
                            break;
                        }
                        float _4619 = _4533.z;
                        float _4624 = fast::clamp(1.14999997615814208984375 + (precise::max(_4619 - (_4521 / float(_4520)), 0.0) * (130.0 / _4115)), 1.14999997615814208984375, 7.5);
                        _4519 = 0;
                        float _4523 = 0.0;
                        for (;;)
                        {
                            if (!(_4519 < 16))
                            {
                                break;
                            }
                            float _4705 = float(_4519);
                            float _4711 = (_4705 * 2.3999631404876708984375) + _4128;
                            float2 _4642 = _4299.xy + (fast::clamp(_4564 + ((float2(cos(_4711), sin(_4711)) * sqrt((_4705 + 0.5) * 0.0625)) * _4624), float2(0.5), _4559 - float2(0.5)) / _4686);
                            float _4644 = _4642.y;
                            _4642.y = mix(_4644, 1.0 - _4644, draw.options.z);
                            if ((_4619 - _4301) > dot(shadowImage.sample(shadowImageSmplr, _4642, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                            {
                                _4521 = 1.0;
                            }
                            else
                            {
                                _4521 = 0.0;
                            }
                            _4519++;
                            _4523 += _4521;
                            continue;
                        }
                        _4517 = 1.0 - (draw.cascadeShadow.data[13].z * (_4523 * 0.0625));
                        break;
                    } while(false);
                    if (draw.cascadeShadow.data[12].w > 0.0)
                    {
                        _4111 = (_4113 + 1) < _4146;
                    }
                    else
                    {
                        _4111 = false;
                    }
                    if (_4111)
                    {
                        float _4320 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _4114);
                        if (_4320 > 0.0)
                        {
                            int _4324 = _4113 + 1;
                            bool _4325 = _4324 == 1;
                            if (_4325)
                            {
                                _4120 = 1.85000002384185791015625;
                            }
                            else
                            {
                                _4120 = 3.0;
                            }
                            if (_4325)
                            {
                                _4121 = _4511;
                            }
                            else
                            {
                                _4121 = _4515;
                            }
                            float4 _4339 = float4(draw.cascadeShadow.data[14].x + (float(_4324) * _4260), draw.cascadeShadow.data[14].y, _4260, draw.cascadeShadow.data[14].w);
                            float _4341 = _4265 * _4120;
                            do
                            {
                                float4 _4732 = float4(in.input_worldPosition + (geomN * (_4279 * _4120)), 1.0) * _4121;
                                float _4734 = _4732.w;
                                float3 _4736 = _4732.xyz / float3(_4734);
                                if (_4734 <= 0.0)
                                {
                                    _4721 = true;
                                }
                                else
                                {
                                    _4721 = any(abs(_4736.xy) > float2(0.99500000476837158203125));
                                }
                                if (_4721)
                                {
                                    _4721 = true;
                                }
                                else
                                {
                                    _4721 = _4736.z < 0.0;
                                }
                                if (_4721)
                                {
                                    _4721 = true;
                                }
                                else
                                {
                                    _4721 = _4736.z > 1.0;
                                }
                                if (_4721)
                                {
                                    _4720 = 1.0;
                                    break;
                                }
                                uint2 _4882 = uint2(shadowImage.get_width(), shadowImage.get_height());
                                float2 _4889 = float2(float(_4882.x), float(_4882.y));
                                float2 _4762 = _4339.zw * _4889;
                                float2 _4767 = ((_4736.xy * float2(0.5, -0.5)) + float2(0.5)) * _4762;
                                int _4722 = 0;
                                float _4724 = 0.0;
                                int _4723 = 0;
                                for (;;)
                                {
                                    if (!(_4722 < 8))
                                    {
                                        break;
                                    }
                                    float _4892 = float(_4722);
                                    float _4898 = (_4892 * 2.3999631404876708984375) + _4128;
                                    float2 _4788 = _4339.xy + (fast::clamp(_4767 + ((float2(cos(_4898), sin(_4898)) * sqrt((_4892 + 0.5) * 0.125)) * 5.5), float2(0.5), _4762 - float2(0.5)) / _4889);
                                    float _4790 = _4788.y;
                                    _4788.y = mix(_4790, 1.0 - _4790, draw.options.z);
                                    float _4905 = dot(shadowImage.sample(shadowImageSmplr, _4788, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                                    if (_4905 < (_4736.z - _4341))
                                    {
                                        _4724 += _4905;
                                        _4723++;
                                    }
                                    _4722++;
                                    continue;
                                }
                                if (_4723 == 0)
                                {
                                    _4720 = 1.0;
                                    break;
                                }
                                float _4822 = _4736.z;
                                float _4827 = fast::clamp(1.14999997615814208984375 + (precise::max(_4822 - (_4724 / float(_4723)), 0.0) * (130.0 / _4120)), 1.14999997615814208984375, 7.5);
                                _4722 = 0;
                                float _4726 = 0.0;
                                for (;;)
                                {
                                    if (!(_4722 < 16))
                                    {
                                        break;
                                    }
                                    float _4908 = float(_4722);
                                    float _4914 = (_4908 * 2.3999631404876708984375) + _4128;
                                    float2 _4845 = _4339.xy + (fast::clamp(_4767 + ((float2(cos(_4914), sin(_4914)) * sqrt((_4908 + 0.5) * 0.0625)) * _4827), float2(0.5), _4762 - float2(0.5)) / _4889);
                                    float _4847 = _4845.y;
                                    _4845.y = mix(_4847, 1.0 - _4847, draw.options.z);
                                    if ((_4822 - _4341) > dot(shadowImage.sample(shadowImageSmplr, _4845, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                    {
                                        _4724 = 1.0;
                                    }
                                    else
                                    {
                                        _4724 = 0.0;
                                    }
                                    _4722++;
                                    _4726 += _4724;
                                    continue;
                                }
                                _4720 = 1.0 - (draw.cascadeShadow.data[13].z * (_4726 * 0.0625));
                                break;
                            } while(false);
                            _4110 = mix(_4517, _4720, _4320);
                            break;
                        }
                    }
                    _4110 = _4517;
                    break;
                }
                if (draw.shadow.w == 1.0)
                {
                    _4111 = true;
                }
                else
                {
                    _4111 = draw.shadow.w == 3.0;
                }
                if (!_4111)
                {
                    _4110 = 1.0;
                    break;
                }
                float _4363 = 1.0 - _4126;
                float _4372 = draw.shadow.x * (1.0 + (1.35000002384185791015625 * _4363));
                float4 _4376 = draw.shadowView * float4(in.input_worldPosition + (geomN * (0.054999999701976776123046875 + (0.0949999988079071044921875 * _4363))), 1.0);
                float _4378 = _4376.w;
                float3 _4380 = _4376.xyz / float3(_4378);
                if (_4378 <= 0.0)
                {
                    _4111 = true;
                }
                else
                {
                    _4111 = any(abs(_4380.xy) > float2(0.99500000476837158203125));
                }
                if (_4111)
                {
                    _4111 = true;
                }
                else
                {
                    _4111 = _4380.z < 0.0;
                }
                if (_4111)
                {
                    _4111 = true;
                }
                else
                {
                    _4111 = _4380.z > 1.0;
                }
                if (_4111)
                {
                    _4110 = 1.0;
                    break;
                }
                float2 _4927 = (_4380.xy * float2(0.5, -0.5)) + float2(0.5);
                if (draw.options.z > 0.0)
                {
                    _4922 = float2(_4927.x, 1.0 - _4927.y);
                }
                else
                {
                    _4922 = _4927;
                }
                uint2 _4946 = uint2(shadowImage.get_width(), shadowImage.get_height());
                float2 _4408 = float2(1.0) / float2(float(_4946.x), float(_4946.y));
                _4112 = 0;
                _4114 = 0.0;
                _4113 = 0;
                for (;;)
                {
                    if (!(_4112 < 8))
                    {
                        break;
                    }
                    float _4956 = float(_4112);
                    float _4962 = (_4956 * 2.3999631404876708984375) + _4128;
                    float _4969 = dot(shadowImage.sample(shadowImageSmplr, fast::clamp(_4922 + (((float2(cos(_4962), sin(_4962)) * sqrt((_4956 + 0.5) * 0.125)) * 6.5) * _4408), float2(0.001000000047497451305389404296875), float2(0.999000012874603271484375)), level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                    if (_4969 < (_4380.z - _4372))
                    {
                        _4114 += _4969;
                        _4113++;
                    }
                    _4112++;
                    continue;
                }
                if (_4113 == 0)
                {
                    _4110 = 1.0;
                    break;
                }
                float _4447 = _4380.z;
                float _4456 = fast::clamp(1.25 + (precise::max(_4447 - (_4114 / float(_4113)), 0.0) * 140.0), 1.25, 8.5);
                _4112 = 0;
                _4115 = 0.0;
                for (;;)
                {
                    if (!(_4112 < 16))
                    {
                        break;
                    }
                    float _4972 = float(_4112);
                    float _4978 = (_4972 * 2.3999631404876708984375) + _4128;
                    if ((_4447 - _4372) > dot(shadowImage.sample(shadowImageSmplr, fast::clamp(_4922 + (((float2(cos(_4978), sin(_4978)) * sqrt((_4972 + 0.5) * 0.0625)) * _4456) * _4408), float2(0.001000000047497451305389404296875), float2(0.999000012874603271484375)), level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                    {
                        _4114 = 1.0;
                    }
                    else
                    {
                        _4114 = 0.0;
                    }
                    _4112++;
                    _4115 += _4114;
                    continue;
                }
                _4110 = 1.0 - (draw.shadow.y * (_4115 * 0.0625));
                break;
            } while(false);
            vis = _4110;
            shadowed = true;
            mainSunMask_1 = fast::clamp((precise::max(dot(N, L), 0.0) * _4110) * nScale, 0.0, 1.0);
        }
        else
        {
            vis = 1.0;
            mainSunMask_1 = mainSunMask;
        }
        float _2284 = precise::max(dot(N, L), 0.0);
        mainSunMask = mainSunMask_1;
        i++;
        direct += (((rad * _2284) * vis) * nScale);
        specTotal += ((((rad * _1250) * (((powr(precise::max(dot(N, fast::normalize(L + _745)), 0.0), mix(72.0, 12.0, rough)) * (1.0 - (rough * 0.819999992847442626953125))) * 0.3400000035762786865234375) * parameters.specularStrength)) * vis) * step(0.001000000047497451305389404296875, _2284));
        continue;
    }
    float3 _4998 = in.input_worldPosition - draw.environment.data[2].xyz;
    float _5002 = length(_4998);
    float _5010 = (draw.environment.data[1].w * _5002) * exp(fast::clamp((-(in.input_worldPosition.y - draw.environment.data[3].x)) * draw.environment.data[2].w, -20.0, 20.0));
    float3 _5013 = _4998 / float3(precise::max(_5002, 9.9999999747524270787835121154785e-07));
    _5048 = false;
    float3 _5049;
    do
    {
        if (draw.environment.data[3].y <= 0.0)
        {
            _5048 = true;
            _5049 = draw.environment.data[1].xyz;
            break;
        }
        int _5050 = 0;
        float3 _5051;
        for (;;)
        {
            bool _5068_ladder_break = false;
            do
            {
                if (!(_5050 < int(draw.environment.data[0].w)))
                {
                    _5068_ladder_break = true;
                    break;
                }
                int _5079 = 2 * _5050;
                int _5080 = 4 + _5079;
                if (draw.environment.data[_5080].w != 0.0)
                {
                    break;
                }
                if (length(draw.environment.data[22].xyz) > 0.0)
                {
                    _5051 = draw.environment.data[22].xyz;
                }
                else
                {
                    _5051 = draw.environment.data[_5080].xyz;
                }
                float _5103 = draw.environment.data[3].z * draw.environment.data[3].z;
                _5048 = true;
                _5049 = draw.environment.data[1].xyz + ((draw.environment.data[5 + _5079].xyz * draw.environment.data[3].y) * ((1.0 - _5103) / powr(precise::max((1.0 + _5103) - ((2.0 * draw.environment.data[3].z) * dot(_5013, fast::normalize(_5051))), 9.9999997473787516355514526367188e-05), 1.5)));
                _5068_ladder_break = true;
                break;
            } while(false);
            if (_5068_ladder_break)
            {
                break;
            }
            _5050++;
            continue;
        }
        if (_5048)
        {
            break;
        }
        _5048 = true;
        _5049 = draw.environment.data[1].xyz;
        break;
    } while(false);
    float _5039 = (draw.environment.data[20].w * length(in.input_worldPosition - draw.environment.data[2].xyz)) * exp(fast::clamp((-(in.input_worldPosition.y - draw.environment.data[21].x)) * draw.environment.data[21].y, -20.0, 20.0));
    out.entryPointParam_buildingSplatFragment = float4(mix(mix((mix(diffuseTint * float3(0.819999992847442626953125, 0.910000026226043701171875, 1.10000002384185791015625), diffuseTint, float3(smoothstep(0.0, 0.5, mainSunMask))) * ((mix((_2839 * float3(1.03999996185302734375, 0.920000016689300537109375, 0.7599999904632568359375)) * 0.7799999713897705078125, _2839 * float3(0.839999973773956298828125, 0.959999978542327880859375, 1.15999996662139892578125), float3((N.y * 0.5) + 0.5)) * nScale) + direct)) + specTotal, _5049, float3(1.0 - exp((-_5010) * _5010))), draw.environment.data[20].xyz, float3(1.0 - exp((-_5039) * _5039))), 1.0);
    return out;
}

