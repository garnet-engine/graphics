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
    bool _4916 = false;
    buildingSplatFragment_out out = {};
    float3 _2468 = float3(in.input_texcoord, 1.0);
    float _2472 = dot(draw.uvU.xyz, _2468);
    float _2476 = dot(draw.uvV.xyz, _2468);
    float2 _2465;
    if (draw.options.y > 0.0)
    {
        _2465 = float2(_2472, 1.0 - _2476);
    }
    else
    {
        _2465 = float2(_2472, _2476);
    }
    float3 _2490 = dfdx(in.input_worldPosition);
    float3 _2497 = dfdy(in.input_worldPosition);
    float3 _2494 = -_2497;
    float2 _2500 = dfdx(_2465);
    float2 _2507 = dfdy(_2465);
    float2 _2504 = -_2507;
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
        geomN = fast::normalize(cross(_2490, _2494));
    }
    if (!gl_FrontFacing)
    {
        geomN = -geomN;
    }
    float _256 = precise::max(parameters.tileScale, 0.0500000007450580596923828125);
    float2 _2526 = (float2(0.0199999995529651641845703125) + (fract(_2465 * _256) * 0.959999978542327880859375)) * 0.5;
    float2 _2537 = float2(0.5, 0.0) + ((float2(0.0199999995529651641845703125) + (fract(_2465 * _256) * 0.959999978542327880859375)) * 0.5);
    float2 _2547 = float2(0.0, 0.5) + ((float2(0.0199999995529651641845703125) + (fract(_2465 * _256) * 0.959999978542327880859375)) * 0.5);
    float2 _2557 = float2(0.5) + ((float2(0.0199999995529651641845703125) + (fract(_2465 * _256) * 0.959999978542327880859375)) * 0.5);
    float _284 = _256 * 0.4799999892711639404296875;
    float2 qduv1 = _2500 * _284;
    float2 qduv2 = _2504 * _284;
    bool hasNormal = abs(draw.mapFlags.y) > 0.5;
    float4 n0;
    float4 n1;
    float4 n2;
    float4 n3;
    if (hasNormal)
    {
        float2 _2558;
        if (draw.mapFlags.y < 0.0)
        {
            _2558 = float2(_2526.x, 1.0 - _2526.y);
        }
        else
        {
            _2558 = _2526;
        }
        float2 _2570;
        if (draw.mapFlags.y < 0.0)
        {
            _2570 = float2(_2537.x, 1.0 - _2537.y);
        }
        else
        {
            _2570 = _2537;
        }
        float2 _2582;
        if (draw.mapFlags.y < 0.0)
        {
            _2582 = float2(_2547.x, 1.0 - _2547.y);
        }
        else
        {
            _2582 = _2547;
        }
        float2 _2594;
        if (draw.mapFlags.y < 0.0)
        {
            _2594 = float2(_2557.x, 1.0 - _2557.y);
        }
        else
        {
            _2594 = _2557;
        }
        n0 = normalMap.sample(normalMapSmplr, _2558, gradient2d(qduv1, qduv2));
        n1 = normalMap.sample(normalMapSmplr, _2570, gradient2d(qduv1, qduv2));
        n2 = normalMap.sample(normalMapSmplr, _2582, gradient2d(qduv1, qduv2));
        n3 = normalMap.sample(normalMapSmplr, _2594, gradient2d(qduv1, qduv2));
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
    float3 albedo_1 = ((((base.sample(baseSmplr, _2526, gradient2d(qduv1, qduv2)).xyz * w.x) + (base.sample(baseSmplr, _2537, gradient2d(qduv1, qduv2)).xyz * w.y)) + (base.sample(baseSmplr, _2547, gradient2d(qduv1, qduv2)).xyz * w.z)) + (base.sample(baseSmplr, _2557, gradient2d(qduv1, qduv2)).xyz * w.w)) * draw.tint.xyz;
    float3 albedo;
    if (parameters.worldVariation > 0.0)
    {
        float2 _477 = (in.input_worldPosition.xz * 0.10999999940395355224609375) + float2(in.input_worldPosition.y * 0.17000000178813934326171875, 2.2999999523162841796875);
        float2 _2608 = floor(_477);
        float2 _2609 = fract(_477);
        float2 _2614 = (_2609 * _2609) * (float2(3.0) - (_2609 * 2.0));
        float2 _2630 = fract(_2608 * float2(123.339996337890625, 456.209991455078125));
        float2 _2635 = _2630 + float2(dot(_2630, _2630 + float2(45.31999969482421875)));
        float2 _2643 = fract((_2608 + float2(1.0, 0.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _2648 = _2643 + float2(dot(_2643, _2643 + float2(45.31999969482421875)));
        float2 _2656 = fract((_2608 + float2(0.0, 1.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _2661 = _2656 + float2(dot(_2656, _2656 + float2(45.31999969482421875)));
        float2 _2669 = fract((_2608 + float2(1.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _2674 = _2669 + float2(dot(_2669, _2669 + float2(45.31999969482421875)));
        float _2622 = _2614.x;
        float2 _534 = (in.input_worldPosition.xz * 0.37000000476837158203125) - float2(in.input_worldPosition.y * 0.310000002384185791015625, 6.69999980926513671875);
        float2 _2681 = floor(_534);
        float2 _2682 = fract(_534);
        float2 _2687 = (_2682 * _2682) * (float2(3.0) - (_2682 * 2.0));
        float2 _2703 = fract(_2681 * float2(123.339996337890625, 456.209991455078125));
        float2 _2708 = _2703 + float2(dot(_2703, _2703 + float2(45.31999969482421875)));
        float2 _2716 = fract((_2681 + float2(1.0, 0.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _2721 = _2716 + float2(dot(_2716, _2716 + float2(45.31999969482421875)));
        float2 _2729 = fract((_2681 + float2(0.0, 1.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _2734 = _2729 + float2(dot(_2729, _2729 + float2(45.31999969482421875)));
        float2 _2742 = fract((_2681 + float2(1.0)) * float2(123.339996337890625, 456.209991455078125));
        float2 _2747 = _2742 + float2(dot(_2742, _2742 + float2(45.31999969482421875)));
        float _2695 = _2687.x;
        albedo = albedo_1 * (1.0 + (((((mix(mix(fract(_2635.x * _2635.y), fract(_2648.x * _2648.y), _2622), mix(fract(_2661.x * _2661.y), fract(_2674.x * _2674.y), _2622), _2614.y) - 0.5) * 0.64999997615814208984375) + ((mix(mix(fract(_2708.x * _2708.y), fract(_2721.x * _2721.y), _2695), mix(fract(_2734.x * _2734.y), fract(_2747.x * _2747.y), _2695), _2687.y) - 0.5) * 0.3499999940395355224609375)) * parameters.worldVariation) * 1.14999997615814208984375));
    }
    else
    {
        albedo = albedo_1;
    }
    float3 N;
    float nScale;
    if (hasNormal)
    {
        float3 _554 = cross(_2494, geomN);
        float3 _556 = cross(geomN, _2490);
        float3 T = (_554 * _2500.x) + (_556 * _2504.x);
        float3 B = (_554 * _2500.y) + (_556 * _2504.y);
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
        float3 orm = (((metallicRoughnessMap.sample(metallicRoughnessMapSmplr, _2526, gradient2d(qduv1, qduv2)).xyz * w.x) + (metallicRoughnessMap.sample(metallicRoughnessMapSmplr, _2537, gradient2d(qduv1, qduv2)).xyz * w.y)) + (metallicRoughnessMap.sample(metallicRoughnessMapSmplr, _2547, gradient2d(qduv1, qduv2)).xyz * w.z)) + (metallicRoughnessMap.sample(metallicRoughnessMapSmplr, _2557, gradient2d(qduv1, qduv2)).xyz * w.w);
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
    float3 _5000 = in.input_worldPosition;
    float3 _5001 = in.input_worldNormal;
    float2 _5002 = in.input_texcoord;
    float2 _5004 = in.input_texcoord1;
    float2 _5005 = in.input_texcoord2;
    float2 _5006 = in.input_texcoord3;
    float3 _2760;
    do
    {
        if (draw.lightmap.x != 0.0)
        {
            float _2824 = abs(draw.lightmap.x) - 1.0;
            float2 _2826;
            do
            {
                if (_2824 > 2.5)
                {
                    _2826 = _5006;
                    break;
                }
                if (_2824 > 1.5)
                {
                    _2826 = _5005;
                    break;
                }
                if (_2824 > 0.5)
                {
                    _2826 = _5004;
                    break;
                }
                _2826 = _5002;
                break;
            } while(false);
            float2 _2810 = (_2826 * draw.lightmapRect.xy) + draw.lightmapRect.zw;
            float2 _2849;
            if (draw.lightmap.x < 0.0)
            {
                _2849 = float2(_2810.x, 1.0 - _2810.y);
            }
            else
            {
                _2849 = _2810;
            }
            _2760 = lightmapImage.sample(lightmapImageSmplr, _2849).xyz * draw.lightmap.y;
            break;
        }
        if (draw.probeBoundsMin.w > 0.5)
        {
            float3 _2761;
            if (dot(_5001, _5001) > 0.0)
            {
                _2761 = fast::normalize(_5001);
            }
            else
            {
                _2761 = float3(0.0, 1.0, 0.0);
            }
            int _2885 = max(int(draw.probeGrid.x + 0.5), 1);
            int _2889 = max(int(draw.probeGrid.y + 0.5), 1);
            int _2898 = max(int(draw.probeBoundsMax.w + 0.5), 1) - 1;
            int _2900 = _2885 - 1;
            int _2902 = _2889 - 1;
            float3 _2905 = fast::clamp((_5000 - draw.probeBoundsMin.xyz) / precise::max(draw.probeBoundsMax.xyz - draw.probeBoundsMin.xyz, float3(9.9999997473787516355514526367188e-06)), float3(0.0), float3(1.0)) * float3(float(_2898), float(_2900), float(_2902));
            int _2909 = clamp(int(floor(_2905.x)), 0, _2898);
            int _2913 = clamp(int(floor(_2905.y)), 0, _2900);
            int _2917 = clamp(int(floor(_2905.z)), 0, _2902);
            int _2919 = min((_2909 + 1), _2898);
            int _2921 = min((_2913 + 1), _2900);
            int _2923 = min((_2917 + 1), _2902);
            float3 _2928 = _2905 - float3(float(_2909), float(_2913), float(_2917));
            int _2954 = (_2917 * _2885) + _2913;
            int _2950;
            if (draw.probeGrid.z > 0.5)
            {
                _2950 = ((_2885 * _2889) - 1) - _2954;
            }
            else
            {
                _2950 = _2954;
            }
            int _2962 = _2909 * 7;
            float4 _2967 = probeVolumeImage.read(uint2(int2(_2962, _2950)), 0);
            float4 _2974 = probeVolumeImage.read(uint2(int2(_2962 + 1, _2950)), 0);
            float4 _2981 = probeVolumeImage.read(uint2(int2(_2962 + 2, _2950)), 0);
            float4 _2988 = probeVolumeImage.read(uint2(int2(_2962 + 3, _2950)), 0);
            float4 _2995 = probeVolumeImage.read(uint2(int2(_2962 + 4, _2950)), 0);
            float4 _3002 = probeVolumeImage.read(uint2(int2(_2962 + 5, _2950)), 0);
            float _3038 = 1.09254801273345947265625 * _2761.x;
            float3 _3068 = precise::max(((((((((_2967.xyz * 0.2820949852466583251953125) + (float3(_2967.w, _2974.xy) * (0.48860299587249755859375 * _2761.y))) + (float3(_2974.zw, _2981.x) * (0.48860299587249755859375 * _2761.z))) + (_2981.yzw * (0.48860299587249755859375 * _2761.x))) + (_2988.xyz * (_3038 * _2761.y))) + (float3(_2988.w, _2995.xy) * ((1.09254801273345947265625 * _2761.y) * _2761.z))) + (float3(_2995.zw, _3002.x) * (0.3153919875621795654296875 * (((3.0 * _2761.z) * _2761.z) - 1.0)))) + (_3002.yzw * (_3038 * _2761.z))) + (probeVolumeImage.read(uint2(int2(_2962 + 6, _2950)), 0).xyz * (0.546274006366729736328125 * ((_2761.x * _2761.x) - (_2761.y * _2761.y)))), float3(0.0));
            int _3073 = (_2917 * _2885) + _2913;
            int _3069;
            if (draw.probeGrid.z > 0.5)
            {
                _3069 = ((_2885 * _2889) - 1) - _3073;
            }
            else
            {
                _3069 = _3073;
            }
            int _3081 = _2919 * 7;
            float4 _3086 = probeVolumeImage.read(uint2(int2(_3081, _3069)), 0);
            float4 _3093 = probeVolumeImage.read(uint2(int2(_3081 + 1, _3069)), 0);
            float4 _3100 = probeVolumeImage.read(uint2(int2(_3081 + 2, _3069)), 0);
            float4 _3107 = probeVolumeImage.read(uint2(int2(_3081 + 3, _3069)), 0);
            float4 _3114 = probeVolumeImage.read(uint2(int2(_3081 + 4, _3069)), 0);
            float4 _3121 = probeVolumeImage.read(uint2(int2(_3081 + 5, _3069)), 0);
            float _3157 = 1.09254801273345947265625 * _2761.x;
            float3 _3187 = precise::max(((((((((_3086.xyz * 0.2820949852466583251953125) + (float3(_3086.w, _3093.xy) * (0.48860299587249755859375 * _2761.y))) + (float3(_3093.zw, _3100.x) * (0.48860299587249755859375 * _2761.z))) + (_3100.yzw * (0.48860299587249755859375 * _2761.x))) + (_3107.xyz * (_3157 * _2761.y))) + (float3(_3107.w, _3114.xy) * ((1.09254801273345947265625 * _2761.y) * _2761.z))) + (float3(_3114.zw, _3121.x) * (0.3153919875621795654296875 * (((3.0 * _2761.z) * _2761.z) - 1.0)))) + (_3121.yzw * (_3157 * _2761.z))) + (probeVolumeImage.read(uint2(int2(_3081 + 6, _3069)), 0).xyz * (0.546274006366729736328125 * ((_2761.x * _2761.x) - (_2761.y * _2761.y)))), float3(0.0));
            int _3192 = (_2917 * _2885) + _2921;
            int _3188;
            if (draw.probeGrid.z > 0.5)
            {
                _3188 = ((_2885 * _2889) - 1) - _3192;
            }
            else
            {
                _3188 = _3192;
            }
            int _3200 = _2909 * 7;
            float4 _3205 = probeVolumeImage.read(uint2(int2(_3200, _3188)), 0);
            float4 _3212 = probeVolumeImage.read(uint2(int2(_3200 + 1, _3188)), 0);
            float4 _3219 = probeVolumeImage.read(uint2(int2(_3200 + 2, _3188)), 0);
            float4 _3226 = probeVolumeImage.read(uint2(int2(_3200 + 3, _3188)), 0);
            float4 _3233 = probeVolumeImage.read(uint2(int2(_3200 + 4, _3188)), 0);
            float4 _3240 = probeVolumeImage.read(uint2(int2(_3200 + 5, _3188)), 0);
            float _3276 = 1.09254801273345947265625 * _2761.x;
            float3 _3306 = precise::max(((((((((_3205.xyz * 0.2820949852466583251953125) + (float3(_3205.w, _3212.xy) * (0.48860299587249755859375 * _2761.y))) + (float3(_3212.zw, _3219.x) * (0.48860299587249755859375 * _2761.z))) + (_3219.yzw * (0.48860299587249755859375 * _2761.x))) + (_3226.xyz * (_3276 * _2761.y))) + (float3(_3226.w, _3233.xy) * ((1.09254801273345947265625 * _2761.y) * _2761.z))) + (float3(_3233.zw, _3240.x) * (0.3153919875621795654296875 * (((3.0 * _2761.z) * _2761.z) - 1.0)))) + (_3240.yzw * (_3276 * _2761.z))) + (probeVolumeImage.read(uint2(int2(_3200 + 6, _3188)), 0).xyz * (0.546274006366729736328125 * ((_2761.x * _2761.x) - (_2761.y * _2761.y)))), float3(0.0));
            int _3311 = (_2917 * _2885) + _2921;
            int _3307;
            if (draw.probeGrid.z > 0.5)
            {
                _3307 = ((_2885 * _2889) - 1) - _3311;
            }
            else
            {
                _3307 = _3311;
            }
            int _3319 = _2919 * 7;
            float4 _3324 = probeVolumeImage.read(uint2(int2(_3319, _3307)), 0);
            float4 _3331 = probeVolumeImage.read(uint2(int2(_3319 + 1, _3307)), 0);
            float4 _3338 = probeVolumeImage.read(uint2(int2(_3319 + 2, _3307)), 0);
            float4 _3345 = probeVolumeImage.read(uint2(int2(_3319 + 3, _3307)), 0);
            float4 _3352 = probeVolumeImage.read(uint2(int2(_3319 + 4, _3307)), 0);
            float4 _3359 = probeVolumeImage.read(uint2(int2(_3319 + 5, _3307)), 0);
            float _3395 = 1.09254801273345947265625 * _2761.x;
            float3 _3425 = precise::max(((((((((_3324.xyz * 0.2820949852466583251953125) + (float3(_3324.w, _3331.xy) * (0.48860299587249755859375 * _2761.y))) + (float3(_3331.zw, _3338.x) * (0.48860299587249755859375 * _2761.z))) + (_3338.yzw * (0.48860299587249755859375 * _2761.x))) + (_3345.xyz * (_3395 * _2761.y))) + (float3(_3345.w, _3352.xy) * ((1.09254801273345947265625 * _2761.y) * _2761.z))) + (float3(_3352.zw, _3359.x) * (0.3153919875621795654296875 * (((3.0 * _2761.z) * _2761.z) - 1.0)))) + (_3359.yzw * (_3395 * _2761.z))) + (probeVolumeImage.read(uint2(int2(_3319 + 6, _3307)), 0).xyz * (0.546274006366729736328125 * ((_2761.x * _2761.x) - (_2761.y * _2761.y)))), float3(0.0));
            int _3430 = (_2923 * _2885) + _2913;
            int _3426;
            if (draw.probeGrid.z > 0.5)
            {
                _3426 = ((_2885 * _2889) - 1) - _3430;
            }
            else
            {
                _3426 = _3430;
            }
            int _3438 = _2909 * 7;
            float4 _3443 = probeVolumeImage.read(uint2(int2(_3438, _3426)), 0);
            float4 _3450 = probeVolumeImage.read(uint2(int2(_3438 + 1, _3426)), 0);
            float4 _3457 = probeVolumeImage.read(uint2(int2(_3438 + 2, _3426)), 0);
            float4 _3464 = probeVolumeImage.read(uint2(int2(_3438 + 3, _3426)), 0);
            float4 _3471 = probeVolumeImage.read(uint2(int2(_3438 + 4, _3426)), 0);
            float4 _3478 = probeVolumeImage.read(uint2(int2(_3438 + 5, _3426)), 0);
            float _3514 = 1.09254801273345947265625 * _2761.x;
            float3 _3544 = precise::max(((((((((_3443.xyz * 0.2820949852466583251953125) + (float3(_3443.w, _3450.xy) * (0.48860299587249755859375 * _2761.y))) + (float3(_3450.zw, _3457.x) * (0.48860299587249755859375 * _2761.z))) + (_3457.yzw * (0.48860299587249755859375 * _2761.x))) + (_3464.xyz * (_3514 * _2761.y))) + (float3(_3464.w, _3471.xy) * ((1.09254801273345947265625 * _2761.y) * _2761.z))) + (float3(_3471.zw, _3478.x) * (0.3153919875621795654296875 * (((3.0 * _2761.z) * _2761.z) - 1.0)))) + (_3478.yzw * (_3514 * _2761.z))) + (probeVolumeImage.read(uint2(int2(_3438 + 6, _3426)), 0).xyz * (0.546274006366729736328125 * ((_2761.x * _2761.x) - (_2761.y * _2761.y)))), float3(0.0));
            int _3549 = (_2923 * _2885) + _2913;
            int _3545;
            if (draw.probeGrid.z > 0.5)
            {
                _3545 = ((_2885 * _2889) - 1) - _3549;
            }
            else
            {
                _3545 = _3549;
            }
            int _3557 = _2919 * 7;
            float4 _3562 = probeVolumeImage.read(uint2(int2(_3557, _3545)), 0);
            float4 _3569 = probeVolumeImage.read(uint2(int2(_3557 + 1, _3545)), 0);
            float4 _3576 = probeVolumeImage.read(uint2(int2(_3557 + 2, _3545)), 0);
            float4 _3583 = probeVolumeImage.read(uint2(int2(_3557 + 3, _3545)), 0);
            float4 _3590 = probeVolumeImage.read(uint2(int2(_3557 + 4, _3545)), 0);
            float4 _3597 = probeVolumeImage.read(uint2(int2(_3557 + 5, _3545)), 0);
            float _3633 = 1.09254801273345947265625 * _2761.x;
            float3 _3663 = precise::max(((((((((_3562.xyz * 0.2820949852466583251953125) + (float3(_3562.w, _3569.xy) * (0.48860299587249755859375 * _2761.y))) + (float3(_3569.zw, _3576.x) * (0.48860299587249755859375 * _2761.z))) + (_3576.yzw * (0.48860299587249755859375 * _2761.x))) + (_3583.xyz * (_3633 * _2761.y))) + (float3(_3583.w, _3590.xy) * ((1.09254801273345947265625 * _2761.y) * _2761.z))) + (float3(_3590.zw, _3597.x) * (0.3153919875621795654296875 * (((3.0 * _2761.z) * _2761.z) - 1.0)))) + (_3597.yzw * (_3633 * _2761.z))) + (probeVolumeImage.read(uint2(int2(_3557 + 6, _3545)), 0).xyz * (0.546274006366729736328125 * ((_2761.x * _2761.x) - (_2761.y * _2761.y)))), float3(0.0));
            int _3668 = (_2923 * _2885) + _2921;
            int _3664;
            if (draw.probeGrid.z > 0.5)
            {
                _3664 = ((_2885 * _2889) - 1) - _3668;
            }
            else
            {
                _3664 = _3668;
            }
            int _3676 = _2909 * 7;
            float4 _3681 = probeVolumeImage.read(uint2(int2(_3676, _3664)), 0);
            float4 _3688 = probeVolumeImage.read(uint2(int2(_3676 + 1, _3664)), 0);
            float4 _3695 = probeVolumeImage.read(uint2(int2(_3676 + 2, _3664)), 0);
            float4 _3702 = probeVolumeImage.read(uint2(int2(_3676 + 3, _3664)), 0);
            float4 _3709 = probeVolumeImage.read(uint2(int2(_3676 + 4, _3664)), 0);
            float4 _3716 = probeVolumeImage.read(uint2(int2(_3676 + 5, _3664)), 0);
            float _3752 = 1.09254801273345947265625 * _2761.x;
            float3 _3782 = precise::max(((((((((_3681.xyz * 0.2820949852466583251953125) + (float3(_3681.w, _3688.xy) * (0.48860299587249755859375 * _2761.y))) + (float3(_3688.zw, _3695.x) * (0.48860299587249755859375 * _2761.z))) + (_3695.yzw * (0.48860299587249755859375 * _2761.x))) + (_3702.xyz * (_3752 * _2761.y))) + (float3(_3702.w, _3709.xy) * ((1.09254801273345947265625 * _2761.y) * _2761.z))) + (float3(_3709.zw, _3716.x) * (0.3153919875621795654296875 * (((3.0 * _2761.z) * _2761.z) - 1.0)))) + (_3716.yzw * (_3752 * _2761.z))) + (probeVolumeImage.read(uint2(int2(_3676 + 6, _3664)), 0).xyz * (0.546274006366729736328125 * ((_2761.x * _2761.x) - (_2761.y * _2761.y)))), float3(0.0));
            int _3787 = (_2923 * _2885) + _2921;
            int _3783;
            if (draw.probeGrid.z > 0.5)
            {
                _3783 = ((_2885 * _2889) - 1) - _3787;
            }
            else
            {
                _3783 = _3787;
            }
            int _3795 = _2919 * 7;
            float4 _3800 = probeVolumeImage.read(uint2(int2(_3795, _3783)), 0);
            float4 _3807 = probeVolumeImage.read(uint2(int2(_3795 + 1, _3783)), 0);
            float4 _3814 = probeVolumeImage.read(uint2(int2(_3795 + 2, _3783)), 0);
            float4 _3821 = probeVolumeImage.read(uint2(int2(_3795 + 3, _3783)), 0);
            float4 _3828 = probeVolumeImage.read(uint2(int2(_3795 + 4, _3783)), 0);
            float4 _3835 = probeVolumeImage.read(uint2(int2(_3795 + 5, _3783)), 0);
            float _3871 = 1.09254801273345947265625 * _2761.x;
            float3 _3901 = precise::max(((((((((_3800.xyz * 0.2820949852466583251953125) + (float3(_3800.w, _3807.xy) * (0.48860299587249755859375 * _2761.y))) + (float3(_3807.zw, _3814.x) * (0.48860299587249755859375 * _2761.z))) + (_3814.yzw * (0.48860299587249755859375 * _2761.x))) + (_3821.xyz * (_3871 * _2761.y))) + (float3(_3821.w, _3828.xy) * ((1.09254801273345947265625 * _2761.y) * _2761.z))) + (float3(_3828.zw, _3835.x) * (0.3153919875621795654296875 * (((3.0 * _2761.z) * _2761.z) - 1.0)))) + (_3835.yzw * (_3871 * _2761.z))) + (probeVolumeImage.read(uint2(int2(_3795 + 6, _3783)), 0).xyz * (0.546274006366729736328125 * ((_2761.x * _2761.x) - (_2761.y * _2761.y)))), float3(0.0));
            float3 _2938 = float3(_2928.x);
            float3 _2944 = float3(_2928.y);
            _2760 = mix(mix(mix(_3068, _3187, _2938), mix(_3306, _3425, _2938), _2944), mix(mix(_3544, _3663, _2938), mix(_3782, _3901, _2938), _2944), float3(_2928.z));
            break;
        }
        _2760 = draw.environment.data[0].xyz;
        break;
    } while(false);
    int _3909 = int(draw.environment.data[0].w);
    float3 diffuseTint = albedo * (1.0 - (metal * 0.85000002384185791015625));
    float3 _1171 = mix(float3(1.0), albedo, float3(metal));
    shadowed = false;
    float mainSunMask = 0.0;
    int i = 0;
    float3 direct = float3(0.0);
    float3 specTotal = float3(0.0);
    bool _37;
    float vis;
    float mainSunMask_1;
    float3 _3910;
    float _3911;
    float _3978;
    bool _3979;
    int _3980;
    int _3981;
    float _3982;
    float _3983;
    float4x4 _3984;
    bool _3985;
    bool _3986;
    bool _3987;
    float _3988;
    float4x4 _3989;
    float _4385;
    bool _4386;
    float _4588;
    bool _4589;
    float2 _4790;
    for (;;)
    {
        if (!(i < 8))
        {
            break;
        }
        if (i >= _3909)
        {
            break;
        }
        int _3914 = 2 * i;
        int _3915 = 4 + _3914;
        bool _3920 = draw.environment.data[_3915].w > 0.0;
        if (_3920)
        {
            _3910 = draw.environment.data[_3915].xyz - in.input_worldPosition;
        }
        else
        {
            _3910 = draw.environment.data[_3915].xyz;
        }
        float _3929 = precise::max(length(_3910), 9.9999999747524270787835121154785e-07);
        float3 L = _3910 / float3(_3929);
        if (_3920)
        {
            _3911 = precise::max(1.0 - (_3929 / draw.environment.data[_3915].w), 0.0);
        }
        else
        {
            _3911 = 1.0;
        }
        if (dot(draw.spotCones.data[i].xyz, draw.spotCones.data[i].xyz) > 0.0)
        {
            _3911 *= smoothstep(draw.spotCones.data[i].w, draw.environment.data[5 + _3914].w, dot(-L, draw.spotCones.data[i].xyz));
        }
        float3 rad = (draw.environment.data[5 + _3914].xyz * _3911) * _3911;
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
                float _3994 = fast::clamp(dot(geomN, L), 0.0, 1.0);
                float _3996 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                if (draw.shadow.w == 4.0)
                {
                    _3979 = true;
                }
                else
                {
                    _3979 = draw.shadow.w == 5.0;
                }
                if (_3979)
                {
                    int _4014 = int(draw.cascadeShadow.data[13].x);
                    if (_4014 < 2)
                    {
                        _3978 = 1.0;
                        break;
                    }
                    float4x4 _4375 = transpose(float4x4(draw.cascadeShadow.data[0], draw.cascadeShadow.data[1], draw.cascadeShadow.data[2], draw.cascadeShadow.data[3]));
                    float4x4 _4379 = transpose(float4x4(draw.cascadeShadow.data[4], draw.cascadeShadow.data[5], draw.cascadeShadow.data[6], draw.cascadeShadow.data[7]));
                    float4x4 _4383 = transpose(float4x4(draw.cascadeShadow.data[8], draw.cascadeShadow.data[9], draw.cascadeShadow.data[10], draw.cascadeShadow.data[11]));
                    float _4045 = 1.0 - _3994;
                    float3 _4049 = in.input_worldPosition + (geomN * (0.0599999986588954925537109375 + (0.10999999940395355224609375 * _4045)));
                    _3980 = 0;
                    for (;;)
                    {
                        if (!(_3980 < 3))
                        {
                            _3981 = -1;
                            _3982 = 0.0;
                            break;
                        }
                        if (_3980 >= _4014)
                        {
                            _3981 = -1;
                            _3982 = 0.0;
                            break;
                        }
                        if (_3980 == 0)
                        {
                            _3984 = _4375;
                        }
                        else
                        {
                            if (_3980 == 1)
                            {
                                _3984 = _4379;
                            }
                            else
                            {
                                _3984 = _4383;
                            }
                        }
                        float4 _4074 = float4(_4049, 1.0) * _3984;
                        float _4076 = _4074.w;
                        float3 _4078 = _4074.xyz / float3(_4076);
                        if (_4076 > 0.0)
                        {
                            _3979 = abs(_4078.x) <= 0.9900000095367431640625;
                        }
                        else
                        {
                            _3979 = false;
                        }
                        if (_3979)
                        {
                            _3985 = abs(_4078.y) <= 0.9900000095367431640625;
                        }
                        else
                        {
                            _3985 = false;
                        }
                        if (_3985)
                        {
                            _3986 = _4078.z >= 0.0;
                        }
                        else
                        {
                            _3986 = false;
                        }
                        if (_3986)
                        {
                            _3987 = _4078.z <= 1.0;
                        }
                        else
                        {
                            _3987 = false;
                        }
                        if (_3987)
                        {
                            _3981 = _3980;
                            _3982 = precise::max(abs(_4078.x), abs(_4078.y));
                            break;
                        }
                        _3980++;
                        continue;
                    }
                    if (_3981 < 0)
                    {
                        _3978 = 1.0;
                        break;
                    }
                    float _4128 = draw.cascadeShadow.data[14].z / float(_4014);
                    float _4133 = draw.cascadeShadow.data[13].y * (1.0 + (1.35000002384185791015625 * _4045));
                    bool _4137 = _3981 == 0;
                    if (_4137)
                    {
                        _3983 = 1.0;
                    }
                    else
                    {
                        if (_3981 == 1)
                        {
                            _3983 = 1.85000002384185791015625;
                        }
                        else
                        {
                            _3983 = 3.0;
                        }
                    }
                    float _4147 = 0.054999999701976776123046875 + (0.0949999988079071044921875 * _4045);
                    if (_4137)
                    {
                        _3984 = _4375;
                    }
                    else
                    {
                        if (_3981 == 1)
                        {
                            _3984 = _4379;
                        }
                        else
                        {
                            _3984 = _4383;
                        }
                    }
                    float4 _4167 = float4(draw.cascadeShadow.data[14].x + (float(_3981) * _4128), draw.cascadeShadow.data[14].y, _4128, draw.cascadeShadow.data[14].w);
                    float _4169 = _4133 * _3983;
                    do
                    {
                        float4 _4397 = float4(in.input_worldPosition + (geomN * (_4147 * _3983)), 1.0) * _3984;
                        float _4399 = _4397.w;
                        float3 _4401 = _4397.xyz / float3(_4399);
                        if (_4399 <= 0.0)
                        {
                            _4386 = true;
                        }
                        else
                        {
                            _4386 = any(abs(_4401.xy) > float2(0.99500000476837158203125));
                        }
                        if (_4386)
                        {
                            _4386 = true;
                        }
                        else
                        {
                            _4386 = _4401.z < 0.0;
                        }
                        if (_4386)
                        {
                            _4386 = true;
                        }
                        else
                        {
                            _4386 = _4401.z > 1.0;
                        }
                        if (_4386)
                        {
                            _4385 = 1.0;
                            break;
                        }
                        uint2 _4547 = uint2(shadowImage.get_width(), shadowImage.get_height());
                        float2 _4554 = float2(float(_4547.x), float(_4547.y));
                        float2 _4427 = _4167.zw * _4554;
                        float2 _4432 = ((_4401.xy * float2(0.5, -0.5)) + float2(0.5)) * _4427;
                        int _4387 = 0;
                        float _4389 = 0.0;
                        int _4388 = 0;
                        for (;;)
                        {
                            if (!(_4387 < 8))
                            {
                                break;
                            }
                            float _4557 = float(_4387);
                            float _4563 = (_4557 * 2.3999631404876708984375) + _3996;
                            float2 _4453 = _4167.xy + (fast::clamp(_4432 + ((float2(cos(_4563), sin(_4563)) * sqrt((_4557 + 0.5) * 0.125)) * 5.5), float2(0.5), _4427 - float2(0.5)) / _4554);
                            float _4455 = _4453.y;
                            _4453.y = mix(_4455, 1.0 - _4455, draw.options.z);
                            float _4570 = dot(shadowImage.sample(shadowImageSmplr, _4453, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                            if (_4570 < (_4401.z - _4169))
                            {
                                _4389 += _4570;
                                _4388++;
                            }
                            _4387++;
                            continue;
                        }
                        if (_4388 == 0)
                        {
                            _4385 = 1.0;
                            break;
                        }
                        float _4487 = _4401.z;
                        float _4492 = fast::clamp(1.14999997615814208984375 + (precise::max(_4487 - (_4389 / float(_4388)), 0.0) * (130.0 / _3983)), 1.14999997615814208984375, 7.5);
                        _4387 = 0;
                        float _4391 = 0.0;
                        for (;;)
                        {
                            if (!(_4387 < 16))
                            {
                                break;
                            }
                            float _4573 = float(_4387);
                            float _4579 = (_4573 * 2.3999631404876708984375) + _3996;
                            float2 _4510 = _4167.xy + (fast::clamp(_4432 + ((float2(cos(_4579), sin(_4579)) * sqrt((_4573 + 0.5) * 0.0625)) * _4492), float2(0.5), _4427 - float2(0.5)) / _4554);
                            float _4512 = _4510.y;
                            _4510.y = mix(_4512, 1.0 - _4512, draw.options.z);
                            if ((_4487 - _4169) > dot(shadowImage.sample(shadowImageSmplr, _4510, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                            {
                                _4389 = 1.0;
                            }
                            else
                            {
                                _4389 = 0.0;
                            }
                            _4387++;
                            _4391 += _4389;
                            continue;
                        }
                        _4385 = 1.0 - (draw.cascadeShadow.data[13].z * (_4391 * 0.0625));
                        break;
                    } while(false);
                    if (draw.cascadeShadow.data[12].w > 0.0)
                    {
                        _3979 = (_3981 + 1) < _4014;
                    }
                    else
                    {
                        _3979 = false;
                    }
                    if (_3979)
                    {
                        float _4188 = smoothstep(1.0 - draw.cascadeShadow.data[12].w, 1.0, _3982);
                        if (_4188 > 0.0)
                        {
                            int _4192 = _3981 + 1;
                            bool _4193 = _4192 == 1;
                            if (_4193)
                            {
                                _3988 = 1.85000002384185791015625;
                            }
                            else
                            {
                                _3988 = 3.0;
                            }
                            if (_4193)
                            {
                                _3989 = _4379;
                            }
                            else
                            {
                                _3989 = _4383;
                            }
                            float4 _4207 = float4(draw.cascadeShadow.data[14].x + (float(_4192) * _4128), draw.cascadeShadow.data[14].y, _4128, draw.cascadeShadow.data[14].w);
                            float _4209 = _4133 * _3988;
                            do
                            {
                                float4 _4600 = float4(in.input_worldPosition + (geomN * (_4147 * _3988)), 1.0) * _3989;
                                float _4602 = _4600.w;
                                float3 _4604 = _4600.xyz / float3(_4602);
                                if (_4602 <= 0.0)
                                {
                                    _4589 = true;
                                }
                                else
                                {
                                    _4589 = any(abs(_4604.xy) > float2(0.99500000476837158203125));
                                }
                                if (_4589)
                                {
                                    _4589 = true;
                                }
                                else
                                {
                                    _4589 = _4604.z < 0.0;
                                }
                                if (_4589)
                                {
                                    _4589 = true;
                                }
                                else
                                {
                                    _4589 = _4604.z > 1.0;
                                }
                                if (_4589)
                                {
                                    _4588 = 1.0;
                                    break;
                                }
                                uint2 _4750 = uint2(shadowImage.get_width(), shadowImage.get_height());
                                float2 _4757 = float2(float(_4750.x), float(_4750.y));
                                float2 _4630 = _4207.zw * _4757;
                                float2 _4635 = ((_4604.xy * float2(0.5, -0.5)) + float2(0.5)) * _4630;
                                int _4590 = 0;
                                float _4592 = 0.0;
                                int _4591 = 0;
                                for (;;)
                                {
                                    if (!(_4590 < 8))
                                    {
                                        break;
                                    }
                                    float _4760 = float(_4590);
                                    float _4766 = (_4760 * 2.3999631404876708984375) + _3996;
                                    float2 _4656 = _4207.xy + (fast::clamp(_4635 + ((float2(cos(_4766), sin(_4766)) * sqrt((_4760 + 0.5) * 0.125)) * 5.5), float2(0.5), _4630 - float2(0.5)) / _4757);
                                    float _4658 = _4656.y;
                                    _4656.y = mix(_4658, 1.0 - _4658, draw.options.z);
                                    float _4773 = dot(shadowImage.sample(shadowImageSmplr, _4656, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                                    if (_4773 < (_4604.z - _4209))
                                    {
                                        _4592 += _4773;
                                        _4591++;
                                    }
                                    _4590++;
                                    continue;
                                }
                                if (_4591 == 0)
                                {
                                    _4588 = 1.0;
                                    break;
                                }
                                float _4690 = _4604.z;
                                float _4695 = fast::clamp(1.14999997615814208984375 + (precise::max(_4690 - (_4592 / float(_4591)), 0.0) * (130.0 / _3988)), 1.14999997615814208984375, 7.5);
                                _4590 = 0;
                                float _4594 = 0.0;
                                for (;;)
                                {
                                    if (!(_4590 < 16))
                                    {
                                        break;
                                    }
                                    float _4776 = float(_4590);
                                    float _4782 = (_4776 * 2.3999631404876708984375) + _3996;
                                    float2 _4713 = _4207.xy + (fast::clamp(_4635 + ((float2(cos(_4782), sin(_4782)) * sqrt((_4776 + 0.5) * 0.0625)) * _4695), float2(0.5), _4630 - float2(0.5)) / _4757);
                                    float _4715 = _4713.y;
                                    _4713.y = mix(_4715, 1.0 - _4715, draw.options.z);
                                    if ((_4690 - _4209) > dot(shadowImage.sample(shadowImageSmplr, _4713, level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                                    {
                                        _4592 = 1.0;
                                    }
                                    else
                                    {
                                        _4592 = 0.0;
                                    }
                                    _4590++;
                                    _4594 += _4592;
                                    continue;
                                }
                                _4588 = 1.0 - (draw.cascadeShadow.data[13].z * (_4594 * 0.0625));
                                break;
                            } while(false);
                            _3978 = mix(_4385, _4588, _4188);
                            break;
                        }
                    }
                    _3978 = _4385;
                    break;
                }
                if (draw.shadow.w == 1.0)
                {
                    _3979 = true;
                }
                else
                {
                    _3979 = draw.shadow.w == 3.0;
                }
                if (!_3979)
                {
                    _3978 = 1.0;
                    break;
                }
                float _4231 = 1.0 - _3994;
                float _4240 = draw.shadow.x * (1.0 + (1.35000002384185791015625 * _4231));
                float4 _4244 = draw.shadowView * float4(in.input_worldPosition + (geomN * (0.054999999701976776123046875 + (0.0949999988079071044921875 * _4231))), 1.0);
                float _4246 = _4244.w;
                float3 _4248 = _4244.xyz / float3(_4246);
                if (_4246 <= 0.0)
                {
                    _3979 = true;
                }
                else
                {
                    _3979 = any(abs(_4248.xy) > float2(0.99500000476837158203125));
                }
                if (_3979)
                {
                    _3979 = true;
                }
                else
                {
                    _3979 = _4248.z < 0.0;
                }
                if (_3979)
                {
                    _3979 = true;
                }
                else
                {
                    _3979 = _4248.z > 1.0;
                }
                if (_3979)
                {
                    _3978 = 1.0;
                    break;
                }
                float2 _4795 = (_4248.xy * float2(0.5, -0.5)) + float2(0.5);
                if (draw.options.z > 0.0)
                {
                    _4790 = float2(_4795.x, 1.0 - _4795.y);
                }
                else
                {
                    _4790 = _4795;
                }
                uint2 _4814 = uint2(shadowImage.get_width(), shadowImage.get_height());
                float2 _4276 = float2(1.0) / float2(float(_4814.x), float(_4814.y));
                _3980 = 0;
                _3982 = 0.0;
                _3981 = 0;
                for (;;)
                {
                    if (!(_3980 < 8))
                    {
                        break;
                    }
                    float _4824 = float(_3980);
                    float _4830 = (_4824 * 2.3999631404876708984375) + _3996;
                    float _4837 = dot(shadowImage.sample(shadowImageSmplr, fast::clamp(_4790 + (((float2(cos(_4830), sin(_4830)) * sqrt((_4824 + 0.5) * 0.125)) * 6.5) * _4276), float2(0.001000000047497451305389404296875), float2(0.999000012874603271484375)), level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05));
                    if (_4837 < (_4248.z - _4240))
                    {
                        _3982 += _4837;
                        _3981++;
                    }
                    _3980++;
                    continue;
                }
                if (_3981 == 0)
                {
                    _3978 = 1.0;
                    break;
                }
                float _4315 = _4248.z;
                float _4324 = fast::clamp(1.25 + (precise::max(_4315 - (_3982 / float(_3981)), 0.0) * 140.0), 1.25, 8.5);
                _3980 = 0;
                _3983 = 0.0;
                for (;;)
                {
                    if (!(_3980 < 16))
                    {
                        break;
                    }
                    float _4840 = float(_3980);
                    float _4846 = (_4840 * 2.3999631404876708984375) + _3996;
                    if ((_4315 - _4240) > dot(shadowImage.sample(shadowImageSmplr, fast::clamp(_4790 + (((float2(cos(_4846), sin(_4846)) * sqrt((_4840 + 0.5) * 0.0625)) * _4324) * _4276), float2(0.001000000047497451305389404296875), float2(0.999000012874603271484375)), level(0.0)).xyz, float3(1.0, 0.0039215688593685626983642578125, 1.5378700481960549950599670410156e-05)))
                    {
                        _3982 = 1.0;
                    }
                    else
                    {
                        _3982 = 0.0;
                    }
                    _3980++;
                    _3983 += _3982;
                    continue;
                }
                _3978 = 1.0 - (draw.shadow.y * (_3983 * 0.0625));
                break;
            } while(false);
            vis = _3978;
            shadowed = true;
            mainSunMask_1 = fast::clamp((precise::max(dot(N, L), 0.0) * _3978) * nScale, 0.0, 1.0);
        }
        else
        {
            vis = 1.0;
            mainSunMask_1 = mainSunMask;
        }
        float _2205 = precise::max(dot(N, L), 0.0);
        mainSunMask = mainSunMask_1;
        i++;
        direct += (((rad * _2205) * vis) * nScale);
        specTotal += ((((rad * _1171) * (((powr(precise::max(dot(N, fast::normalize(L + _745)), 0.0), mix(72.0, 12.0, rough)) * (1.0 - (rough * 0.819999992847442626953125))) * 0.3400000035762786865234375) * parameters.specularStrength)) * vis) * step(0.001000000047497451305389404296875, _2205));
        continue;
    }
    float3 _4866 = in.input_worldPosition - draw.environment.data[2].xyz;
    float _4870 = length(_4866);
    float _4878 = (draw.environment.data[1].w * _4870) * exp(fast::clamp((-(in.input_worldPosition.y - draw.environment.data[3].x)) * draw.environment.data[2].w, -20.0, 20.0));
    float3 _4881 = _4866 / float3(precise::max(_4870, 9.9999999747524270787835121154785e-07));
    _4916 = false;
    float3 _4917;
    do
    {
        if (draw.environment.data[3].y <= 0.0)
        {
            _4916 = true;
            _4917 = draw.environment.data[1].xyz;
            break;
        }
        int _4918 = 0;
        float3 _4919;
        for (;;)
        {
            bool _4936_ladder_break = false;
            do
            {
                if (!(_4918 < int(draw.environment.data[0].w)))
                {
                    _4936_ladder_break = true;
                    break;
                }
                int _4947 = 2 * _4918;
                int _4948 = 4 + _4947;
                if (draw.environment.data[_4948].w != 0.0)
                {
                    break;
                }
                if (length(draw.environment.data[22].xyz) > 0.0)
                {
                    _4919 = draw.environment.data[22].xyz;
                }
                else
                {
                    _4919 = draw.environment.data[_4948].xyz;
                }
                float _4971 = draw.environment.data[3].z * draw.environment.data[3].z;
                _4916 = true;
                _4917 = draw.environment.data[1].xyz + ((draw.environment.data[5 + _4947].xyz * draw.environment.data[3].y) * ((1.0 - _4971) / powr(precise::max((1.0 + _4971) - ((2.0 * draw.environment.data[3].z) * dot(_4881, fast::normalize(_4919))), 9.9999997473787516355514526367188e-05), 1.5)));
                _4936_ladder_break = true;
                break;
            } while(false);
            if (_4936_ladder_break)
            {
                break;
            }
            _4918++;
            continue;
        }
        if (_4916)
        {
            break;
        }
        _4916 = true;
        _4917 = draw.environment.data[1].xyz;
        break;
    } while(false);
    float _4907 = (draw.environment.data[20].w * length(in.input_worldPosition - draw.environment.data[2].xyz)) * exp(fast::clamp((-(in.input_worldPosition.y - draw.environment.data[21].x)) * draw.environment.data[21].y, -20.0, 20.0));
    out.entryPointParam_buildingSplatFragment = float4(mix(mix((mix(diffuseTint * float3(0.819999992847442626953125, 0.910000026226043701171875, 1.10000002384185791015625), diffuseTint, float3(smoothstep(0.0, 0.5, mainSunMask))) * ((mix((_2760 * float3(1.03999996185302734375, 0.920000016689300537109375, 0.7599999904632568359375)) * 0.7799999713897705078125, _2760 * float3(0.839999973773956298828125, 0.959999978542327880859375, 1.15999996662139892578125), float3((N.y * 0.5) + 0.5)) * nScale) + direct)) + specTotal, _4917, float3(1.0 - exp((-_4878) * _4878))), draw.environment.data[20].xyz, float3(1.0 - exp((-_4907) * _4907))), 1.0);
    return out;
}

