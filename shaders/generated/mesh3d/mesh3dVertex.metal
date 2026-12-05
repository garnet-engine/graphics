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
};

constant float _1163 = {};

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
    float4 entryPointParam_mesh3dVertex_worldTangent [[user(locn8)]];
    float4 entryPointParam_mesh3dVertex_currClip [[user(locn9)]];
    float4 entryPointParam_mesh3dVertex_prevClip [[user(locn10)]];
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
    float4 input_tangent [[attribute(9)]];
};

vertex mesh3dVertex_out mesh3dVertex(mesh3dVertex_in in [[stage_in]], constant Draw3D_std140& draw [[buffer(2)]], uint gl_InstanceIndex [[instance_id]])
{
    mesh3dVertex_out out = {};
    uint _41 = uint(int(gl_InstanceIndex));
    float2 _1128 = in.input_uv;
    float3 _1129 = in.input_normal;
    float4 _1130 = in.input_jointIndices;
    float4 _1131 = in.input_jointWeights;
    float4 _1132 = in.input_color;
    float2 _1133 = in.input_uv1;
    float2 _1134 = in.input_uv2;
    float2 _1135 = in.input_uv3;
    float4 _1136 = in.input_tangent;
    float4 _664 = float4(in.input_position, 1.0);
    float4x4 _651;
    float4x4 _652;
    if (draw.attributes.w > 0.0)
    {
        int4 _676 = int4(_1130);
        int _680 = _676.x;
        int _694 = _676.y;
        int _720 = _676.z;
        int _746 = _676.w;
        float4x4 _771 = float4x4((((float4(draw.joints.data[_680][0][0], draw.joints.data[_680][1][0], draw.joints.data[_680][2][0], draw.joints.data[_680][3][0]) * _1131.x) + (float4(draw.joints.data[_694][0][0], draw.joints.data[_694][1][0], draw.joints.data[_694][2][0], draw.joints.data[_694][3][0]) * _1131.y)) + (float4(draw.joints.data[_720][0][0], draw.joints.data[_720][1][0], draw.joints.data[_720][2][0], draw.joints.data[_720][3][0]) * _1131.z)) + (float4(draw.joints.data[_746][0][0], draw.joints.data[_746][1][0], draw.joints.data[_746][2][0], draw.joints.data[_746][3][0]) * _1131.w), (((float4(draw.joints.data[_680][0][1], draw.joints.data[_680][1][1], draw.joints.data[_680][2][1], draw.joints.data[_680][3][1]) * _1131.x) + (float4(draw.joints.data[_694][0][1], draw.joints.data[_694][1][1], draw.joints.data[_694][2][1], draw.joints.data[_694][3][1]) * _1131.y)) + (float4(draw.joints.data[_720][0][1], draw.joints.data[_720][1][1], draw.joints.data[_720][2][1], draw.joints.data[_720][3][1]) * _1131.z)) + (float4(draw.joints.data[_746][0][1], draw.joints.data[_746][1][1], draw.joints.data[_746][2][1], draw.joints.data[_746][3][1]) * _1131.w), (((float4(draw.joints.data[_680][0][2], draw.joints.data[_680][1][2], draw.joints.data[_680][2][2], draw.joints.data[_680][3][2]) * _1131.x) + (float4(draw.joints.data[_694][0][2], draw.joints.data[_694][1][2], draw.joints.data[_694][2][2], draw.joints.data[_694][3][2]) * _1131.y)) + (float4(draw.joints.data[_720][0][2], draw.joints.data[_720][1][2], draw.joints.data[_720][2][2], draw.joints.data[_720][3][2]) * _1131.z)) + (float4(draw.joints.data[_746][0][2], draw.joints.data[_746][1][2], draw.joints.data[_746][2][2], draw.joints.data[_746][3][2]) * _1131.w), (((float4(draw.joints.data[_680][0][3], draw.joints.data[_680][1][3], draw.joints.data[_680][2][3], draw.joints.data[_680][3][3]) * _1131.x) + (float4(draw.joints.data[_694][0][3], draw.joints.data[_694][1][3], draw.joints.data[_694][2][3], draw.joints.data[_694][3][3]) * _1131.y)) + (float4(draw.joints.data[_720][0][3], draw.joints.data[_720][1][3], draw.joints.data[_720][2][3], draw.joints.data[_720][3][3]) * _1131.z)) + (float4(draw.joints.data[_746][0][3], draw.joints.data[_746][1][3], draw.joints.data[_746][2][3], draw.joints.data[_746][3][3]) * _1131.w));
        _651 = _771 * transpose(draw.models.data[_41]);
        _652 = _771;
    }
    else
    {
        _651 = transpose(draw.models.data[_41]);
        _652 = float4x4(float4(1.0, 0.0, 0.0, 0.0), float4(0.0, 1.0, 0.0, 0.0), float4(0.0, 0.0, 1.0, 0.0), float4(0.0, 0.0, 0.0, 1.0));
    }
    float3 _1066 = (_664 * _651).xyz;
    float3 _781 = float4(_651[0].x, _651[1].x, _651[2].x, _1163).xyz;
    float3 _784 = float4(_651[0].y, _651[1].y, _651[2].y, _1163).xyz;
    float3 _787 = float4(_651[0].z, _651[1].z, _651[2].z, _1163).xyz;
    float3 _788 = cross(_784, _787);
    float3 _653;
    if (draw.attributes.y > 0.0)
    {
        float _797 = dot(_781, _788);
        float _1053;
        if (_797 > 0.0)
        {
            _1053 = 1.0;
        }
        else
        {
            if (_797 < 0.0)
            {
                _1053 = -1.0;
            }
            else
            {
                _1053 = 0.0;
            }
        }
        _653 = (_1129 * transpose(float3x3(_788, cross(_787, _781), cross(_781, _784)))) * _1053;
    }
    else
    {
        _653 = float3(0.0);
    }
    float3 _1067 = _653;
    float4 _1074;
    if (draw.probeGrid.w > 0.5)
    {
        _1074 = float4((float4(_1136.xyz, 0.0) * _651).xyz, _1136.w);
    }
    else
    {
        _1074 = float4(0.0, 0.0, 0.0, 1.0);
    }
    float2 _654;
    if (draw.attributes.x > 0.0)
    {
        _654 = _1128;
    }
    else
    {
        _654 = float2(0.0);
    }
    float2 _1068 = _654;
    if (draw.attributes.x > 1.5)
    {
        _654 = _1133;
    }
    else
    {
        _654 = _1068;
    }
    float2 _1071 = _654;
    if (draw.attributes.x > 2.5)
    {
        _654 = _1134;
    }
    else
    {
        _654 = _1068;
    }
    float2 _1072 = _654;
    if (draw.attributes.x > 3.5)
    {
        _654 = _1135;
    }
    else
    {
        _654 = _1068;
    }
    float2 _1073 = _654;
    float4 _655;
    if (draw.options.x > 0.0)
    {
        _655 = _1132;
    }
    else
    {
        _655 = float4(1.0);
    }
    float4 _1069 = _655;
    float3 _1070 = in.input_position;
    float4 _883 = draw.viewProjection * float4(_1066, 1.0);
    float4 _656 = _883;
    float4 _1075 = _883;
    float4 _1076;
    if (draw.shadow.z == 3.0)
    {
        float4x4 _657;
        if (draw.attributes.w > 0.0)
        {
            _657 = _652 * transpose(draw.previousModel);
        }
        else
        {
            _657 = transpose(draw.previousModel);
        }
        _1076 = draw.previousViewProjection * float4((_664 * _657).xyz, 1.0);
    }
    else
    {
        _1076 = _656;
    }
    bool _658;
    if (draw.outline.x > 0.0)
    {
        _658 = draw.attributes.y > 0.0;
    }
    else
    {
        _658 = false;
    }
    if (_658)
    {
        _658 = _656.w > 0.0;
    }
    else
    {
        _658 = false;
    }
    if (_658)
    {
        float4 _936 = draw.viewProjection * float4(_1067, 0.0);
        float2 _948 = ((_936.xy * _656.w) - (_656.xy * _936.w)) / draw.outline.yz;
        float _949 = length(_948);
        if (_949 > 9.9999999600419720025001879548654e-13)
        {
            float _659;
            if (draw.outline.w > 0.0)
            {
                _659 = precise::min(_656.w, draw.outline.w);
            }
            else
            {
                _659 = _656.w;
            }
            float2 _981 = _656.xy + (((((_948 / float2(_949)) * draw.outline.x) * length(_1129)) * draw.outline.yz) * _659);
            float4 _1159 = _656;
            _1159.x = _981.x;
            _1159.y = _981.y;
            _656 = _1159;
        }
    }
    out.gl_Position = _656;
    out.entryPointParam_mesh3dVertex_worldPosition = _1066;
    out.entryPointParam_mesh3dVertex_worldNormal = _1067;
    out.entryPointParam_mesh3dVertex_texcoord = _1068;
    out.entryPointParam_mesh3dVertex_vertexColor = _1069;
    out.entryPointParam_mesh3dVertex_objectPosition = _1070;
    out.entryPointParam_mesh3dVertex_texcoord1 = _1071;
    out.entryPointParam_mesh3dVertex_texcoord2 = _1072;
    out.entryPointParam_mesh3dVertex_texcoord3 = _1073;
    out.entryPointParam_mesh3dVertex_worldTangent = _1074;
    out.entryPointParam_mesh3dVertex_currClip = _1075;
    out.entryPointParam_mesh3dVertex_prevClip = _1076;
    return out;
}

