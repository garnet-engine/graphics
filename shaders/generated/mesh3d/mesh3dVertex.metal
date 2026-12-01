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
};

constant float _880 = {};

struct mesh3dVertex_out
{
    float3 entryPointParam_mesh3dVertex_worldPosition [[user(locn0)]];
    float3 entryPointParam_mesh3dVertex_worldNormal [[user(locn1)]];
    float2 entryPointParam_mesh3dVertex_texcoord [[user(locn2)]];
    float4 entryPointParam_mesh3dVertex_vertexColor [[user(locn3)]];
    float3 entryPointParam_mesh3dVertex_objectPosition [[user(locn4)]];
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
};

vertex mesh3dVertex_out mesh3dVertex(mesh3dVertex_in in [[stage_in]], constant Draw3D_std140& draw [[buffer(2)]], uint gl_InstanceIndex [[instance_id]])
{
    mesh3dVertex_out out = {};
    uint _33 = uint(int(gl_InstanceIndex));
    float2 _853 = in.input_uv;
    float3 _854 = in.input_normal;
    float4 _855 = in.input_jointIndices;
    float4 _856 = in.input_jointWeights;
    float4 _857 = in.input_color;
    float4x4 _489;
    if (draw.attributes.w > 0.0)
    {
        int4 _512 = int4(_855);
        int _516 = _512.x;
        int _530 = _512.y;
        int _556 = _512.z;
        int _582 = _512.w;
        _489 = float4x4((((float4(draw.joints.data[_516][0][0], draw.joints.data[_516][1][0], draw.joints.data[_516][2][0], draw.joints.data[_516][3][0]) * _856.x) + (float4(draw.joints.data[_530][0][0], draw.joints.data[_530][1][0], draw.joints.data[_530][2][0], draw.joints.data[_530][3][0]) * _856.y)) + (float4(draw.joints.data[_556][0][0], draw.joints.data[_556][1][0], draw.joints.data[_556][2][0], draw.joints.data[_556][3][0]) * _856.z)) + (float4(draw.joints.data[_582][0][0], draw.joints.data[_582][1][0], draw.joints.data[_582][2][0], draw.joints.data[_582][3][0]) * _856.w), (((float4(draw.joints.data[_516][0][1], draw.joints.data[_516][1][1], draw.joints.data[_516][2][1], draw.joints.data[_516][3][1]) * _856.x) + (float4(draw.joints.data[_530][0][1], draw.joints.data[_530][1][1], draw.joints.data[_530][2][1], draw.joints.data[_530][3][1]) * _856.y)) + (float4(draw.joints.data[_556][0][1], draw.joints.data[_556][1][1], draw.joints.data[_556][2][1], draw.joints.data[_556][3][1]) * _856.z)) + (float4(draw.joints.data[_582][0][1], draw.joints.data[_582][1][1], draw.joints.data[_582][2][1], draw.joints.data[_582][3][1]) * _856.w), (((float4(draw.joints.data[_516][0][2], draw.joints.data[_516][1][2], draw.joints.data[_516][2][2], draw.joints.data[_516][3][2]) * _856.x) + (float4(draw.joints.data[_530][0][2], draw.joints.data[_530][1][2], draw.joints.data[_530][2][2], draw.joints.data[_530][3][2]) * _856.y)) + (float4(draw.joints.data[_556][0][2], draw.joints.data[_556][1][2], draw.joints.data[_556][2][2], draw.joints.data[_556][3][2]) * _856.z)) + (float4(draw.joints.data[_582][0][2], draw.joints.data[_582][1][2], draw.joints.data[_582][2][2], draw.joints.data[_582][3][2]) * _856.w), (((float4(draw.joints.data[_516][0][3], draw.joints.data[_516][1][3], draw.joints.data[_516][2][3], draw.joints.data[_516][3][3]) * _856.x) + (float4(draw.joints.data[_530][0][3], draw.joints.data[_530][1][3], draw.joints.data[_530][2][3], draw.joints.data[_530][3][3]) * _856.y)) + (float4(draw.joints.data[_556][0][3], draw.joints.data[_556][1][3], draw.joints.data[_556][2][3], draw.joints.data[_556][3][3]) * _856.z)) + (float4(draw.joints.data[_582][0][3], draw.joints.data[_582][1][3], draw.joints.data[_582][2][3], draw.joints.data[_582][3][3]) * _856.w)) * transpose(draw.models.data[_33]);
    }
    else
    {
        _489 = transpose(draw.models.data[_33]);
    }
    float3 _821 = (float4(in.input_position, 1.0) * _489).xyz;
    float3 _617 = float4(_489[0].x, _489[1].x, _489[2].x, _880).xyz;
    float3 _620 = float4(_489[0].y, _489[1].y, _489[2].y, _880).xyz;
    float3 _623 = float4(_489[0].z, _489[1].z, _489[2].z, _880).xyz;
    float3 _624 = cross(_620, _623);
    float3 _490;
    if (draw.attributes.y > 0.0)
    {
        float _633 = dot(_617, _624);
        float _808;
        if (_633 > 0.0)
        {
            _808 = 1.0;
        }
        else
        {
            if (_633 < 0.0)
            {
                _808 = -1.0;
            }
            else
            {
                _808 = 0.0;
            }
        }
        _490 = (_854 * transpose(float3x3(_624, cross(_623, _617), cross(_617, _620)))) * _808;
    }
    else
    {
        _490 = float3(0.0);
    }
    float3 _822 = _490;
    float2 _491;
    if (draw.attributes.x > 0.0)
    {
        _491 = _853;
    }
    else
    {
        _491 = float2(0.0);
    }
    float2 _823 = _491;
    float4 _492;
    if (draw.options.x > 0.0)
    {
        _492 = _857;
    }
    else
    {
        _492 = float4(1.0);
    }
    float4 _824 = _492;
    float3 _825 = in.input_position;
    float4 _493 = draw.viewProjection * float4(_821, 1.0);
    bool _494;
    if (draw.outline.x > 0.0)
    {
        _494 = draw.attributes.y > 0.0;
    }
    else
    {
        _494 = false;
    }
    if (_494)
    {
        _494 = _493.w > 0.0;
    }
    else
    {
        _494 = false;
    }
    if (_494)
    {
        float4 _691 = draw.viewProjection * float4(_822, 0.0);
        float2 _703 = ((_691.xy * _493.w) - (_493.xy * _691.w)) / draw.outline.yz;
        float _704 = length(_703);
        if (_704 > 9.9999999600419720025001879548654e-13)
        {
            float _495;
            if (draw.outline.w > 0.0)
            {
                _495 = precise::min(_493.w, draw.outline.w);
            }
            else
            {
                _495 = _493.w;
            }
            float2 _736 = _493.xy + (((((_703 / float2(_704)) * draw.outline.x) * length(_854)) * draw.outline.yz) * _495);
            float4 _876 = _493;
            _876.x = _736.x;
            _876.y = _736.y;
            _493 = _876;
        }
    }
    out.gl_Position = _493;
    out.entryPointParam_mesh3dVertex_worldPosition = _821;
    out.entryPointParam_mesh3dVertex_worldNormal = _822;
    out.entryPointParam_mesh3dVertex_texcoord = _823;
    out.entryPointParam_mesh3dVertex_vertexColor = _824;
    out.entryPointParam_mesh3dVertex_objectPosition = _825;
    return out;
}

