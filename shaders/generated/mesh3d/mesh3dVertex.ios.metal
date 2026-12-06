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

constant float _1726 = {};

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
    float4 input_instanceCol0 [[attribute(10)]];
    float4 input_instanceCol1 [[attribute(11)]];
    float4 input_instanceCol2 [[attribute(12)]];
    float4 input_instanceCol3 [[attribute(13)]];
};

vertex mesh3dVertex_out mesh3dVertex(mesh3dVertex_in in [[stage_in]], constant Draw3D_std140& draw [[buffer(2)]], texture2d<float> morphTargetsImage [[texture(13)]], sampler morphTargetsImageSmplr [[sampler(13)]], uint gl_InstanceIndex [[instance_id]], uint gl_VertexIndex [[vertex_id]])
{
    mesh3dVertex_out out = {};
    float2 _1683 = in.input_uv;
    float4 _1685 = in.input_jointIndices;
    float4 _1686 = in.input_jointWeights;
    float4 _1687 = in.input_color;
    float2 _1688 = in.input_uv1;
    float2 _1689 = in.input_uv2;
    float2 _1690 = in.input_uv3;
    float4 _1691 = in.input_tangent;
    float4 _1692 = in.input_instanceCol0;
    float4 _1693 = in.input_instanceCol1;
    float4 _1694 = in.input_instanceCol2;
    float4 _1695 = in.input_instanceCol3;
    int _1010 = int(draw.morphParams.x + 0.5);
    bool _984;
    float3 _985;
    float3 _986;
    float3 _987;
    if (_1010 > 0)
    {
        int _1017 = max(int(draw.morphParams.y + 0.5), 1);
        int _1022 = max(int(draw.morphParams.z + 0.5), 1);
        int _1027 = max(int(draw.morphParams.w + 0.5), 1);
        int _1029 = int(gl_VertexIndex) - _1017 * (int(gl_VertexIndex) / _1017);
        int _1030 = int(gl_VertexIndex) / _1017;
        bool _1034 = draw.clusterParams.w > 0.5;
        _984 = false;
        int _988 = 0;
        _985 = in.input_position;
        _986 = in.input_normal;
        int _989;
        bool _990;
        bool _991;
        int _992;
        float _1475;
        for (;;)
        {
            bool _1037_ladder_break = false;
            do
            {
                if (!(_988 < 8))
                {
                    _1037_ladder_break = true;
                    break;
                }
                if (_988 >= _1010)
                {
                    _1037_ladder_break = true;
                    break;
                }
                do
                {
                    if (_988 == 0)
                    {
                        _1475 = draw.morphWeights.data[0].x;
                        break;
                    }
                    if (_988 == 1)
                    {
                        _1475 = draw.morphWeights.data[0].y;
                        break;
                    }
                    if (_988 == 2)
                    {
                        _1475 = draw.morphWeights.data[0].z;
                        break;
                    }
                    if (_988 == 3)
                    {
                        _1475 = draw.morphWeights.data[0].w;
                        break;
                    }
                    if (_988 == 4)
                    {
                        _1475 = draw.morphWeights.data[1].x;
                        break;
                    }
                    if (_988 == 5)
                    {
                        _1475 = draw.morphWeights.data[1].y;
                        break;
                    }
                    if (_988 == 6)
                    {
                        _1475 = draw.morphWeights.data[1].z;
                        break;
                    }
                    _1475 = draw.morphWeights.data[1].w;
                    break;
                } while(false);
                if (abs(_1475) < 9.9999999747524270787835121154785e-07)
                {
                    _987 = _986;
                    break;
                }
                int _1054 = _988 * 2;
                int _1056 = (_1054 * _1022) + _1030;
                if (_1034)
                {
                    _989 = (_1027 - 1) - _1056;
                }
                else
                {
                    _989 = _1056;
                }
                float4 _1066 = morphTargetsImage.read(uint2(int2(_1029, _989)), 0);
                if (draw.attributes.y > 0.0)
                {
                    _990 = _1066.w > 0.5;
                }
                else
                {
                    _990 = false;
                }
                if (_990)
                {
                    int _1085 = ((_1054 + 1) * _1022) + _1030;
                    if (_1034)
                    {
                        _992 = (_1027 - 1) - _1085;
                    }
                    else
                    {
                        _992 = _1085;
                    }
                    _991 = true;
                    _987 = _986 + (morphTargetsImage.read(uint2(int2(_1029, _992)), 0).xyz * _1475);
                }
                else
                {
                    _991 = _984;
                    _987 = _986;
                }
                _984 = _991;
                _985 += (_1066.xyz * _1475);
                break;
            } while(false);
            if (_1037_ladder_break)
            {
                break;
            }
            _988++;
            _986 = _987;
            continue;
        }
        if (_984)
        {
            _984 = dot(_986, _986) > 9.9999999600419720025001879548654e-13;
        }
        else
        {
            _984 = false;
        }
        if (_984)
        {
            _987 = fast::normalize(_986);
        }
        else
        {
            _987 = _986;
        }
    }
    else
    {
        _985 = in.input_position;
        _987 = in.input_normal;
    }
    float4 _1132 = float4(_985, 1.0);
    float4x4 _993;
    if (draw.instanceParams.x > 0.5)
    {
        _993 = transpose(float4x4(_1692, _1693, _1694, _1695));
    }
    else
    {
        _993 = transpose(draw.models.data[uint(int(gl_InstanceIndex))]);
    }
    float4x4 _994;
    if (draw.attributes.w > 0.0)
    {
        int4 _1160 = int4(_1685);
        int _1164 = _1160.x;
        int _1178 = _1160.y;
        int _1204 = _1160.z;
        int _1230 = _1160.w;
        float4x4 _1255 = float4x4((((float4(draw.joints.data[_1164][0][0], draw.joints.data[_1164][1][0], draw.joints.data[_1164][2][0], draw.joints.data[_1164][3][0]) * _1686.x) + (float4(draw.joints.data[_1178][0][0], draw.joints.data[_1178][1][0], draw.joints.data[_1178][2][0], draw.joints.data[_1178][3][0]) * _1686.y)) + (float4(draw.joints.data[_1204][0][0], draw.joints.data[_1204][1][0], draw.joints.data[_1204][2][0], draw.joints.data[_1204][3][0]) * _1686.z)) + (float4(draw.joints.data[_1230][0][0], draw.joints.data[_1230][1][0], draw.joints.data[_1230][2][0], draw.joints.data[_1230][3][0]) * _1686.w), (((float4(draw.joints.data[_1164][0][1], draw.joints.data[_1164][1][1], draw.joints.data[_1164][2][1], draw.joints.data[_1164][3][1]) * _1686.x) + (float4(draw.joints.data[_1178][0][1], draw.joints.data[_1178][1][1], draw.joints.data[_1178][2][1], draw.joints.data[_1178][3][1]) * _1686.y)) + (float4(draw.joints.data[_1204][0][1], draw.joints.data[_1204][1][1], draw.joints.data[_1204][2][1], draw.joints.data[_1204][3][1]) * _1686.z)) + (float4(draw.joints.data[_1230][0][1], draw.joints.data[_1230][1][1], draw.joints.data[_1230][2][1], draw.joints.data[_1230][3][1]) * _1686.w), (((float4(draw.joints.data[_1164][0][2], draw.joints.data[_1164][1][2], draw.joints.data[_1164][2][2], draw.joints.data[_1164][3][2]) * _1686.x) + (float4(draw.joints.data[_1178][0][2], draw.joints.data[_1178][1][2], draw.joints.data[_1178][2][2], draw.joints.data[_1178][3][2]) * _1686.y)) + (float4(draw.joints.data[_1204][0][2], draw.joints.data[_1204][1][2], draw.joints.data[_1204][2][2], draw.joints.data[_1204][3][2]) * _1686.z)) + (float4(draw.joints.data[_1230][0][2], draw.joints.data[_1230][1][2], draw.joints.data[_1230][2][2], draw.joints.data[_1230][3][2]) * _1686.w), (((float4(draw.joints.data[_1164][0][3], draw.joints.data[_1164][1][3], draw.joints.data[_1164][2][3], draw.joints.data[_1164][3][3]) * _1686.x) + (float4(draw.joints.data[_1178][0][3], draw.joints.data[_1178][1][3], draw.joints.data[_1178][2][3], draw.joints.data[_1178][3][3]) * _1686.y)) + (float4(draw.joints.data[_1204][0][3], draw.joints.data[_1204][1][3], draw.joints.data[_1204][2][3], draw.joints.data[_1204][3][3]) * _1686.z)) + (float4(draw.joints.data[_1230][0][3], draw.joints.data[_1230][1][3], draw.joints.data[_1230][2][3], draw.joints.data[_1230][3][3]) * _1686.w));
        _993 = _1255 * _993;
        _994 = _1255;
    }
    else
    {
        _994 = float4x4(float4(1.0, 0.0, 0.0, 0.0), float4(0.0, 1.0, 0.0, 0.0), float4(0.0, 0.0, 1.0, 0.0), float4(0.0, 0.0, 0.0, 1.0));
    }
    float3 _1621 = (_1132 * _993).xyz;
    float3 _1266 = float4(_993[0].x, _993[1].x, _993[2].x, _1726).xyz;
    float3 _1269 = float4(_993[0].y, _993[1].y, _993[2].y, _1726).xyz;
    float3 _1272 = float4(_993[0].z, _993[1].z, _993[2].z, _1726).xyz;
    float3 _1273 = cross(_1269, _1272);
    if (draw.attributes.y > 0.0)
    {
        float _1282 = dot(_1266, _1273);
        float _1608;
        if (_1282 > 0.0)
        {
            _1608 = 1.0;
        }
        else
        {
            if (_1282 < 0.0)
            {
                _1608 = -1.0;
            }
            else
            {
                _1608 = 0.0;
            }
        }
        _986 = (_987 * transpose(float3x3(_1273, cross(_1272, _1266), cross(_1266, _1269)))) * _1608;
    }
    else
    {
        _986 = float3(0.0);
    }
    float3 _1622 = _986;
    float4 _1629;
    if (draw.probeGrid.w > 0.5)
    {
        _1629 = float4((float4(_1691.xyz, 0.0) * _993).xyz, _1691.w);
    }
    else
    {
        _1629 = float4(0.0, 0.0, 0.0, 1.0);
    }
    float2 _995;
    if (draw.attributes.x > 0.0)
    {
        _995 = _1683;
    }
    else
    {
        _995 = float2(0.0);
    }
    float2 _1623 = _995;
    if (draw.attributes.x > 1.5)
    {
        _995 = _1688;
    }
    else
    {
        _995 = _1623;
    }
    float2 _1626 = _995;
    if (draw.attributes.x > 2.5)
    {
        _995 = _1689;
    }
    else
    {
        _995 = _1623;
    }
    float2 _1627 = _995;
    if (draw.attributes.x > 3.5)
    {
        _995 = _1690;
    }
    else
    {
        _995 = _1623;
    }
    float2 _1628 = _995;
    float4 _996;
    if (draw.options.x > 0.0)
    {
        _996 = _1687;
    }
    else
    {
        _996 = float4(1.0);
    }
    float4 _1624 = _996;
    float3 _1625 = _985;
    float4 _1368 = draw.viewProjection * float4(_1621, 1.0);
    float4 _997 = _1368;
    float4 _1630 = _1368;
    float4 _1631;
    if (draw.shadow.z == 3.0)
    {
        float4x4 _998;
        if (draw.attributes.w > 0.0)
        {
            _998 = _994 * transpose(draw.previousModel);
        }
        else
        {
            _998 = transpose(draw.previousModel);
        }
        _1631 = draw.previousViewProjection * float4((_1132 * _998).xyz, 1.0);
    }
    else
    {
        _1631 = _997;
    }
    if (draw.outline.x > 0.0)
    {
        _984 = draw.attributes.y > 0.0;
    }
    else
    {
        _984 = false;
    }
    if (_984)
    {
        _984 = _997.w > 0.0;
    }
    else
    {
        _984 = false;
    }
    if (_984)
    {
        float4 _1421 = draw.viewProjection * float4(_1622, 0.0);
        float2 _1433 = ((_1421.xy * _997.w) - (_997.xy * _1421.w)) / draw.outline.yz;
        float _1434 = length(_1433);
        if (_1434 > 9.9999999600419720025001879548654e-13)
        {
            float _999;
            if (draw.outline.w > 0.0)
            {
                _999 = precise::min(_997.w, draw.outline.w);
            }
            else
            {
                _999 = _997.w;
            }
            float2 _1464 = _997.xy + (((((_1433 / float2(_1434)) * draw.outline.x) * length(in.input_normal)) * draw.outline.yz) * _999);
            float4 _1722 = _997;
            _1722.x = _1464.x;
            _1722.y = _1464.y;
            _997 = _1722;
        }
    }
    out.gl_Position = _997;
    out.entryPointParam_mesh3dVertex_worldPosition = _1621;
    out.entryPointParam_mesh3dVertex_worldNormal = _1622;
    out.entryPointParam_mesh3dVertex_texcoord = _1623;
    out.entryPointParam_mesh3dVertex_vertexColor = _1624;
    out.entryPointParam_mesh3dVertex_objectPosition = _1625;
    out.entryPointParam_mesh3dVertex_texcoord1 = _1626;
    out.entryPointParam_mesh3dVertex_texcoord2 = _1627;
    out.entryPointParam_mesh3dVertex_texcoord3 = _1628;
    out.entryPointParam_mesh3dVertex_worldTangent = _1629;
    out.entryPointParam_mesh3dVertex_currClip = _1630;
    out.entryPointParam_mesh3dVertex_prevClip = _1631;
    return out;
}

