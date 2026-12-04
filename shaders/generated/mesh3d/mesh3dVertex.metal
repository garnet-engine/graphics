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
};

constant float _1004 = {};

struct mesh3dVertex_out
{
    float3 entryPointParam_mesh3dVertex_worldPosition [[user(locn0)]];
    float3 entryPointParam_mesh3dVertex_worldNormal [[user(locn1)]];
    float2 entryPointParam_mesh3dVertex_texcoord [[user(locn2)]];
    float4 entryPointParam_mesh3dVertex_vertexColor [[user(locn3)]];
    float3 entryPointParam_mesh3dVertex_objectPosition [[user(locn4)]];
    float2 entryPointParam_mesh3dVertex_texcoord1 [[user(locn5)]];
    float2 entryPointParam_mesh3dVertex_texcoord2 [[user(locn6)]];
    float2 entryPointParam_mesh3dVertex_texcoord3 [[user(locn7)]];
    float4 gl_Position [[position]];
};

struct mesh3dVertex_in
{
    float3 input_position [[attribute(0)]];
    float2 input_uv [[attribute(1)]];
    float3 input_normal [[attribute(2)]];
    float4 input_jointIndices [[attribute(3)]];
    float4 input_jointWeights [[attribute(4)]];
    float4 input_color [[attribute(5)]];
    float2 input_uv1 [[attribute(6)]];
    float2 input_uv2 [[attribute(7)]];
    float2 input_uv3 [[attribute(8)]];
};

vertex mesh3dVertex_out mesh3dVertex(mesh3dVertex_in in [[stage_in]], constant Draw3D_std140& draw [[buffer(2)]], uint gl_InstanceIndex [[instance_id]])
{
    mesh3dVertex_out out = {};
    uint _39 = uint(int(gl_InstanceIndex));
    float2 _971 = in.input_uv;
    float3 _972 = in.input_normal;
    float4 _973 = in.input_jointIndices;
    float4 _974 = in.input_jointWeights;
    float4 _975 = in.input_color;
    float2 _976 = in.input_uv1;
    float2 _977 = in.input_uv2;
    float2 _978 = in.input_uv3;
    float4x4 _559;
    if (draw.attributes.w > 0.0)
    {
        int4 _582 = int4(_973);
        int _586 = _582.x;
        int _600 = _582.y;
        int _626 = _582.z;
        int _652 = _582.w;
        _559 = float4x4((((float4(draw.joints.data[_586][0][0], draw.joints.data[_586][1][0], draw.joints.data[_586][2][0], draw.joints.data[_586][3][0]) * _974.x) + (float4(draw.joints.data[_600][0][0], draw.joints.data[_600][1][0], draw.joints.data[_600][2][0], draw.joints.data[_600][3][0]) * _974.y)) + (float4(draw.joints.data[_626][0][0], draw.joints.data[_626][1][0], draw.joints.data[_626][2][0], draw.joints.data[_626][3][0]) * _974.z)) + (float4(draw.joints.data[_652][0][0], draw.joints.data[_652][1][0], draw.joints.data[_652][2][0], draw.joints.data[_652][3][0]) * _974.w), (((float4(draw.joints.data[_586][0][1], draw.joints.data[_586][1][1], draw.joints.data[_586][2][1], draw.joints.data[_586][3][1]) * _974.x) + (float4(draw.joints.data[_600][0][1], draw.joints.data[_600][1][1], draw.joints.data[_600][2][1], draw.joints.data[_600][3][1]) * _974.y)) + (float4(draw.joints.data[_626][0][1], draw.joints.data[_626][1][1], draw.joints.data[_626][2][1], draw.joints.data[_626][3][1]) * _974.z)) + (float4(draw.joints.data[_652][0][1], draw.joints.data[_652][1][1], draw.joints.data[_652][2][1], draw.joints.data[_652][3][1]) * _974.w), (((float4(draw.joints.data[_586][0][2], draw.joints.data[_586][1][2], draw.joints.data[_586][2][2], draw.joints.data[_586][3][2]) * _974.x) + (float4(draw.joints.data[_600][0][2], draw.joints.data[_600][1][2], draw.joints.data[_600][2][2], draw.joints.data[_600][3][2]) * _974.y)) + (float4(draw.joints.data[_626][0][2], draw.joints.data[_626][1][2], draw.joints.data[_626][2][2], draw.joints.data[_626][3][2]) * _974.z)) + (float4(draw.joints.data[_652][0][2], draw.joints.data[_652][1][2], draw.joints.data[_652][2][2], draw.joints.data[_652][3][2]) * _974.w), (((float4(draw.joints.data[_586][0][3], draw.joints.data[_586][1][3], draw.joints.data[_586][2][3], draw.joints.data[_586][3][3]) * _974.x) + (float4(draw.joints.data[_600][0][3], draw.joints.data[_600][1][3], draw.joints.data[_600][2][3], draw.joints.data[_600][3][3]) * _974.y)) + (float4(draw.joints.data[_626][0][3], draw.joints.data[_626][1][3], draw.joints.data[_626][2][3], draw.joints.data[_626][3][3]) * _974.z)) + (float4(draw.joints.data[_652][0][3], draw.joints.data[_652][1][3], draw.joints.data[_652][2][3], draw.joints.data[_652][3][3]) * _974.w)) * transpose(draw.models.data[_39]);
    }
    else
    {
        _559 = transpose(draw.models.data[_39]);
    }
    float3 _924 = (float4(in.input_position, 1.0) * _559).xyz;
    float3 _687 = float4(_559[0].x, _559[1].x, _559[2].x, _1004).xyz;
    float3 _690 = float4(_559[0].y, _559[1].y, _559[2].y, _1004).xyz;
    float3 _693 = float4(_559[0].z, _559[1].z, _559[2].z, _1004).xyz;
    float3 _694 = cross(_690, _693);
    float3 _560;
    if (draw.attributes.y > 0.0)
    {
        float _703 = dot(_687, _694);
        float _911;
        if (_703 > 0.0)
        {
            _911 = 1.0;
        }
        else
        {
            if (_703 < 0.0)
            {
                _911 = -1.0;
            }
            else
            {
                _911 = 0.0;
            }
        }
        _560 = (_972 * transpose(float3x3(_694, cross(_693, _687), cross(_687, _690)))) * _911;
    }
    else
    {
        _560 = float3(0.0);
    }
    float3 _925 = _560;
    float2 _561;
    if (draw.attributes.x > 0.0)
    {
        _561 = _971;
    }
    else
    {
        _561 = float2(0.0);
    }
    float2 _926 = _561;
    if (draw.attributes.x > 1.5)
    {
        _561 = _976;
    }
    else
    {
        _561 = _926;
    }
    float2 _929 = _561;
    if (draw.attributes.x > 2.5)
    {
        _561 = _977;
    }
    else
    {
        _561 = _926;
    }
    float2 _930 = _561;
    if (draw.attributes.x > 3.5)
    {
        _561 = _978;
    }
    else
    {
        _561 = _926;
    }
    float2 _931 = _561;
    float4 _562;
    if (draw.options.x > 0.0)
    {
        _562 = _975;
    }
    else
    {
        _562 = float4(1.0);
    }
    float4 _927 = _562;
    float3 _928 = in.input_position;
    float4 _563 = draw.viewProjection * float4(_924, 1.0);
    bool _564;
    if (draw.outline.x > 0.0)
    {
        _564 = draw.attributes.y > 0.0;
    }
    else
    {
        _564 = false;
    }
    if (_564)
    {
        _564 = _563.w > 0.0;
    }
    else
    {
        _564 = false;
    }
    if (_564)
    {
        float4 _794 = draw.viewProjection * float4(_925, 0.0);
        float2 _806 = ((_794.xy * _563.w) - (_563.xy * _794.w)) / draw.outline.yz;
        float _807 = length(_806);
        if (_807 > 9.9999999600419720025001879548654e-13)
        {
            float _565;
            if (draw.outline.w > 0.0)
            {
                _565 = precise::min(_563.w, draw.outline.w);
            }
            else
            {
                _565 = _563.w;
            }
            float2 _839 = _563.xy + (((((_806 / float2(_807)) * draw.outline.x) * length(_972)) * draw.outline.yz) * _565);
            float4 _1000 = _563;
            _1000.x = _839.x;
            _1000.y = _839.y;
            _563 = _1000;
        }
    }
    out.gl_Position = _563;
    out.entryPointParam_mesh3dVertex_worldPosition = _924;
    out.entryPointParam_mesh3dVertex_worldNormal = _925;
    out.entryPointParam_mesh3dVertex_texcoord = _926;
    out.entryPointParam_mesh3dVertex_vertexColor = _927;
    out.entryPointParam_mesh3dVertex_objectPosition = _928;
    out.entryPointParam_mesh3dVertex_texcoord1 = _929;
    out.entryPointParam_mesh3dVertex_texcoord2 = _930;
    out.entryPointParam_mesh3dVertex_texcoord3 = _931;
    return out;
}

