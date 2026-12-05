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
};

constant float _1655 = {};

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

vertex mesh3dVertex_out mesh3dVertex(mesh3dVertex_in in [[stage_in]], constant Draw3D_std140& draw [[buffer(2)]], texture2d<float> morphTargetsImage [[texture(13)]], sampler morphTargetsImageSmplr [[sampler(13)]], uint gl_InstanceIndex [[instance_id]], uint gl_VertexIndex [[vertex_id]])
{
    mesh3dVertex_out out = {};
    uint _41 = uint(int(gl_InstanceIndex));
    float2 _1620 = in.input_uv;
    float4 _1622 = in.input_jointIndices;
    float4 _1623 = in.input_jointWeights;
    float4 _1624 = in.input_color;
    float2 _1625 = in.input_uv1;
    float2 _1626 = in.input_uv2;
    float2 _1627 = in.input_uv3;
    float4 _1628 = in.input_tangent;
    int _968 = int(draw.morphParams.x + 0.5);
    bool _942;
    float3 _943;
    float3 _944;
    float3 _945;
    if (_968 > 0)
    {
        int _975 = max(int(draw.morphParams.y + 0.5), 1);
        int _980 = max(int(draw.morphParams.z + 0.5), 1);
        int _985 = max(int(draw.morphParams.w + 0.5), 1);
        int _987 = int(gl_VertexIndex) - _975 * (int(gl_VertexIndex) / _975);
        int _988 = int(gl_VertexIndex) / _975;
        bool _992 = draw.clusterParams.w > 0.5;
        _942 = false;
        int _946 = 0;
        _943 = in.input_position;
        _944 = in.input_normal;
        int _947;
        bool _948;
        bool _949;
        int _950;
        float _1416;
        for (;;)
        {
            bool _995_ladder_break = false;
            do
            {
                if (!(_946 < 8))
                {
                    _995_ladder_break = true;
                    break;
                }
                if (_946 >= _968)
                {
                    _995_ladder_break = true;
                    break;
                }
                do
                {
                    if (_946 == 0)
                    {
                        _1416 = draw.morphWeights.data[0].x;
                        break;
                    }
                    if (_946 == 1)
                    {
                        _1416 = draw.morphWeights.data[0].y;
                        break;
                    }
                    if (_946 == 2)
                    {
                        _1416 = draw.morphWeights.data[0].z;
                        break;
                    }
                    if (_946 == 3)
                    {
                        _1416 = draw.morphWeights.data[0].w;
                        break;
                    }
                    if (_946 == 4)
                    {
                        _1416 = draw.morphWeights.data[1].x;
                        break;
                    }
                    if (_946 == 5)
                    {
                        _1416 = draw.morphWeights.data[1].y;
                        break;
                    }
                    if (_946 == 6)
                    {
                        _1416 = draw.morphWeights.data[1].z;
                        break;
                    }
                    _1416 = draw.morphWeights.data[1].w;
                    break;
                } while(false);
                if (abs(_1416) < 9.9999999747524270787835121154785e-07)
                {
                    _945 = _944;
                    break;
                }
                int _1012 = _946 * 2;
                int _1014 = (_1012 * _980) + _988;
                if (_992)
                {
                    _947 = (_985 - 1) - _1014;
                }
                else
                {
                    _947 = _1014;
                }
                float4 _1024 = morphTargetsImage.read(uint2(int2(_987, _947)), 0);
                if (draw.attributes.y > 0.0)
                {
                    _948 = _1024.w > 0.5;
                }
                else
                {
                    _948 = false;
                }
                if (_948)
                {
                    int _1043 = ((_1012 + 1) * _980) + _988;
                    if (_992)
                    {
                        _950 = (_985 - 1) - _1043;
                    }
                    else
                    {
                        _950 = _1043;
                    }
                    _949 = true;
                    _945 = _944 + (morphTargetsImage.read(uint2(int2(_987, _950)), 0).xyz * _1416);
                }
                else
                {
                    _949 = _942;
                    _945 = _944;
                }
                _942 = _949;
                _943 += (_1024.xyz * _1416);
                break;
            } while(false);
            if (_995_ladder_break)
            {
                break;
            }
            _946++;
            _944 = _945;
            continue;
        }
        if (_942)
        {
            _942 = dot(_944, _944) > 9.9999999600419720025001879548654e-13;
        }
        else
        {
            _942 = false;
        }
        if (_942)
        {
            _945 = fast::normalize(_944);
        }
        else
        {
            _945 = _944;
        }
    }
    else
    {
        _943 = in.input_position;
        _945 = in.input_normal;
    }
    float4 _1090 = float4(_943, 1.0);
    float4x4 _951;
    float4x4 _952;
    if (draw.attributes.w > 0.0)
    {
        int4 _1102 = int4(_1622);
        int _1106 = _1102.x;
        int _1120 = _1102.y;
        int _1146 = _1102.z;
        int _1172 = _1102.w;
        float4x4 _1197 = float4x4((((float4(draw.joints.data[_1106][0][0], draw.joints.data[_1106][1][0], draw.joints.data[_1106][2][0], draw.joints.data[_1106][3][0]) * _1623.x) + (float4(draw.joints.data[_1120][0][0], draw.joints.data[_1120][1][0], draw.joints.data[_1120][2][0], draw.joints.data[_1120][3][0]) * _1623.y)) + (float4(draw.joints.data[_1146][0][0], draw.joints.data[_1146][1][0], draw.joints.data[_1146][2][0], draw.joints.data[_1146][3][0]) * _1623.z)) + (float4(draw.joints.data[_1172][0][0], draw.joints.data[_1172][1][0], draw.joints.data[_1172][2][0], draw.joints.data[_1172][3][0]) * _1623.w), (((float4(draw.joints.data[_1106][0][1], draw.joints.data[_1106][1][1], draw.joints.data[_1106][2][1], draw.joints.data[_1106][3][1]) * _1623.x) + (float4(draw.joints.data[_1120][0][1], draw.joints.data[_1120][1][1], draw.joints.data[_1120][2][1], draw.joints.data[_1120][3][1]) * _1623.y)) + (float4(draw.joints.data[_1146][0][1], draw.joints.data[_1146][1][1], draw.joints.data[_1146][2][1], draw.joints.data[_1146][3][1]) * _1623.z)) + (float4(draw.joints.data[_1172][0][1], draw.joints.data[_1172][1][1], draw.joints.data[_1172][2][1], draw.joints.data[_1172][3][1]) * _1623.w), (((float4(draw.joints.data[_1106][0][2], draw.joints.data[_1106][1][2], draw.joints.data[_1106][2][2], draw.joints.data[_1106][3][2]) * _1623.x) + (float4(draw.joints.data[_1120][0][2], draw.joints.data[_1120][1][2], draw.joints.data[_1120][2][2], draw.joints.data[_1120][3][2]) * _1623.y)) + (float4(draw.joints.data[_1146][0][2], draw.joints.data[_1146][1][2], draw.joints.data[_1146][2][2], draw.joints.data[_1146][3][2]) * _1623.z)) + (float4(draw.joints.data[_1172][0][2], draw.joints.data[_1172][1][2], draw.joints.data[_1172][2][2], draw.joints.data[_1172][3][2]) * _1623.w), (((float4(draw.joints.data[_1106][0][3], draw.joints.data[_1106][1][3], draw.joints.data[_1106][2][3], draw.joints.data[_1106][3][3]) * _1623.x) + (float4(draw.joints.data[_1120][0][3], draw.joints.data[_1120][1][3], draw.joints.data[_1120][2][3], draw.joints.data[_1120][3][3]) * _1623.y)) + (float4(draw.joints.data[_1146][0][3], draw.joints.data[_1146][1][3], draw.joints.data[_1146][2][3], draw.joints.data[_1146][3][3]) * _1623.z)) + (float4(draw.joints.data[_1172][0][3], draw.joints.data[_1172][1][3], draw.joints.data[_1172][2][3], draw.joints.data[_1172][3][3]) * _1623.w));
        _951 = _1197 * transpose(draw.models.data[_41]);
        _952 = _1197;
    }
    else
    {
        _951 = transpose(draw.models.data[_41]);
        _952 = float4x4(float4(1.0, 0.0, 0.0, 0.0), float4(0.0, 1.0, 0.0, 0.0), float4(0.0, 0.0, 1.0, 0.0), float4(0.0, 0.0, 0.0, 1.0));
    }
    float3 _1558 = (_1090 * _951).xyz;
    float3 _1207 = float4(_951[0].x, _951[1].x, _951[2].x, _1655).xyz;
    float3 _1210 = float4(_951[0].y, _951[1].y, _951[2].y, _1655).xyz;
    float3 _1213 = float4(_951[0].z, _951[1].z, _951[2].z, _1655).xyz;
    float3 _1214 = cross(_1210, _1213);
    if (draw.attributes.y > 0.0)
    {
        float _1223 = dot(_1207, _1214);
        float _1545;
        if (_1223 > 0.0)
        {
            _1545 = 1.0;
        }
        else
        {
            if (_1223 < 0.0)
            {
                _1545 = -1.0;
            }
            else
            {
                _1545 = 0.0;
            }
        }
        _944 = (_945 * transpose(float3x3(_1214, cross(_1213, _1207), cross(_1207, _1210)))) * _1545;
    }
    else
    {
        _944 = float3(0.0);
    }
    float3 _1559 = _944;
    float4 _1566;
    if (draw.probeGrid.w > 0.5)
    {
        _1566 = float4((float4(_1628.xyz, 0.0) * _951).xyz, _1628.w);
    }
    else
    {
        _1566 = float4(0.0, 0.0, 0.0, 1.0);
    }
    float2 _953;
    if (draw.attributes.x > 0.0)
    {
        _953 = _1620;
    }
    else
    {
        _953 = float2(0.0);
    }
    float2 _1560 = _953;
    if (draw.attributes.x > 1.5)
    {
        _953 = _1625;
    }
    else
    {
        _953 = _1560;
    }
    float2 _1563 = _953;
    if (draw.attributes.x > 2.5)
    {
        _953 = _1626;
    }
    else
    {
        _953 = _1560;
    }
    float2 _1564 = _953;
    if (draw.attributes.x > 3.5)
    {
        _953 = _1627;
    }
    else
    {
        _953 = _1560;
    }
    float2 _1565 = _953;
    float4 _954;
    if (draw.options.x > 0.0)
    {
        _954 = _1624;
    }
    else
    {
        _954 = float4(1.0);
    }
    float4 _1561 = _954;
    float3 _1562 = _943;
    float4 _1309 = draw.viewProjection * float4(_1558, 1.0);
    float4 _955 = _1309;
    float4 _1567 = _1309;
    float4 _1568;
    if (draw.shadow.z == 3.0)
    {
        float4x4 _956;
        if (draw.attributes.w > 0.0)
        {
            _956 = _952 * transpose(draw.previousModel);
        }
        else
        {
            _956 = transpose(draw.previousModel);
        }
        _1568 = draw.previousViewProjection * float4((_1090 * _956).xyz, 1.0);
    }
    else
    {
        _1568 = _955;
    }
    if (draw.outline.x > 0.0)
    {
        _942 = draw.attributes.y > 0.0;
    }
    else
    {
        _942 = false;
    }
    if (_942)
    {
        _942 = _955.w > 0.0;
    }
    else
    {
        _942 = false;
    }
    if (_942)
    {
        float4 _1362 = draw.viewProjection * float4(_1559, 0.0);
        float2 _1374 = ((_1362.xy * _955.w) - (_955.xy * _1362.w)) / draw.outline.yz;
        float _1375 = length(_1374);
        if (_1375 > 9.9999999600419720025001879548654e-13)
        {
            float _957;
            if (draw.outline.w > 0.0)
            {
                _957 = precise::min(_955.w, draw.outline.w);
            }
            else
            {
                _957 = _955.w;
            }
            float2 _1405 = _955.xy + (((((_1374 / float2(_1375)) * draw.outline.x) * length(in.input_normal)) * draw.outline.yz) * _957);
            float4 _1651 = _955;
            _1651.x = _1405.x;
            _1651.y = _1405.y;
            _955 = _1651;
        }
    }
    out.gl_Position = _955;
    out.entryPointParam_mesh3dVertex_worldPosition = _1558;
    out.entryPointParam_mesh3dVertex_worldNormal = _1559;
    out.entryPointParam_mesh3dVertex_texcoord = _1560;
    out.entryPointParam_mesh3dVertex_vertexColor = _1561;
    out.entryPointParam_mesh3dVertex_objectPosition = _1562;
    out.entryPointParam_mesh3dVertex_texcoord1 = _1563;
    out.entryPointParam_mesh3dVertex_texcoord2 = _1564;
    out.entryPointParam_mesh3dVertex_texcoord3 = _1565;
    out.entryPointParam_mesh3dVertex_worldTangent = _1566;
    out.entryPointParam_mesh3dVertex_currClip = _1567;
    out.entryPointParam_mesh3dVertex_prevClip = _1568;
    return out;
}

