#version 330

struct _Array_std140_matrix_float_4_4_32
{
    mat4 data[32];
};

struct _Array_std140_vector_float_4_23
{
    vec4 data[23];
};

struct _Array_std140_matrix_float_4_4_128
{
    mat4 data[128];
};

struct _Array_std140_vector_float_4_6
{
    vec4 data[6];
};

struct _Array_std140_vector_float_4_8
{
    vec4 data[8];
};

struct _Array_std140_vector_float_4_48
{
    vec4 data[48];
};

struct _Array_std140_vector_float_4_15
{
    vec4 data[15];
};

struct _Array_std140_vector_float_4_2
{
    vec4 data[2];
};

float _1726;

layout(std140) uniform garnet_block2
{
    layout(row_major) mat4 viewProjection;
    layout(row_major) _Array_std140_matrix_float_4_4_32 models;
    vec4 tint;
    vec4 material;
    vec4 attributes;
    vec4 uvU;
    vec4 uvV;
    _Array_std140_vector_float_4_23 environment;
    vec4 options;
    layout(row_major) mat4 shadowView;
    vec4 shadow;
    layout(row_major) _Array_std140_matrix_float_4_4_128 joints;
    vec4 physical;
    vec4 emission;
    vec4 mapFlags;
    _Array_std140_vector_float_4_6 diffuseProbe;
    _Array_std140_vector_float_4_8 spotCones;
    _Array_std140_vector_float_4_48 boundShadow;
    vec4 outline;
    vec4 clipPlane;
    layout(row_major) mat4 inverseViewProjection;
    vec4 sceneDepthParams;
    _Array_std140_vector_float_4_15 cascadeShadow;
    _Array_std140_vector_float_4_2 sceneEnv;
    vec4 lightmap;
    vec4 lightmapRect;
    layout(row_major) mat4 previousViewProjection;
    layout(row_major) mat4 previousModel;
    vec4 probeBoundsMin;
    vec4 probeBoundsMax;
    vec4 probeGrid;
    vec4 clusterParams;
    vec4 reflectionBoundsMin;
    vec4 reflectionBoundsMax;
    vec4 reflectionOrigin;
    _Array_std140_vector_float_4_2 morphWeights;
    vec4 morphParams;
    vec4 clusterGridParams;
    vec4 clusterDepthParams;
    vec4 clusterViewZ;
    vec4 instanceParams;
} draw;

uniform sampler2D garnet_sampler13;

layout(location = 0) in vec3 input_position;
layout(location = 1) in vec2 input_uv;
layout(location = 2) in vec3 input_normal;
layout(location = 3) in vec4 input_jointIndices;
layout(location = 4) in vec4 input_jointWeights;
layout(location = 5) in vec4 input_color;
layout(location = 6) in vec2 input_uv1;
layout(location = 7) in vec2 input_uv2;
layout(location = 8) in vec2 input_uv3;
layout(location = 9) in vec4 input_tangent;
layout(location = 10) in vec4 input_instanceCol0;
layout(location = 11) in vec4 input_instanceCol1;
layout(location = 12) in vec4 input_instanceCol2;
layout(location = 13) in vec4 input_instanceCol3;
out vec3 garnet_varying0;
out vec3 garnet_varying1;
out vec2 garnet_varying2;
out vec4 garnet_varying3;
out vec3 garnet_varying4;
out vec2 garnet_varying5;
out vec2 garnet_varying6;
out vec2 garnet_varying7;
out vec4 garnet_varying8;
out vec4 garnet_varying9;
out vec4 garnet_varying10;

mat4 spvWorkaroundRowMajor(mat4 wrap) { return wrap; }

void main()
{
    vec2 _1683 = input_uv;
    vec4 _1685 = input_jointIndices;
    vec4 _1686 = input_jointWeights;
    vec4 _1687 = input_color;
    vec2 _1688 = input_uv1;
    vec2 _1689 = input_uv2;
    vec2 _1690 = input_uv3;
    vec4 _1691 = input_tangent;
    vec4 _1692 = input_instanceCol0;
    vec4 _1693 = input_instanceCol1;
    vec4 _1694 = input_instanceCol2;
    vec4 _1695 = input_instanceCol3;
    int _1010 = int(draw.morphParams.x + 0.5);
    bool _984;
    vec3 _985;
    vec3 _986;
    vec3 _987;
    if (_1010 > 0)
    {
        int _1017 = max(int(draw.morphParams.y + 0.5), 1);
        int _1022 = max(int(draw.morphParams.z + 0.5), 1);
        int _1027 = max(int(draw.morphParams.w + 0.5), 1);
        int _1029 = gl_VertexID - _1017 * (gl_VertexID / _1017);
        int _1030 = gl_VertexID / _1017;
        bool _1034 = draw.clusterParams.w > 0.5;
        _984 = false;
        int _988 = 0;
        _985 = input_position;
        _986 = input_normal;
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
                vec4 _1066 = texelFetch(garnet_sampler13, ivec2(_1029, _989), 0);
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
                    _987 = _986 + (texelFetch(garnet_sampler13, ivec2(_1029, _992), 0).xyz * _1475);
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
            _987 = normalize(_986);
        }
        else
        {
            _987 = _986;
        }
    }
    else
    {
        _985 = input_position;
        _987 = input_normal;
    }
    vec4 _1132 = vec4(_985, 1.0);
    mat4 _993;
    if (draw.instanceParams.x > 0.5)
    {
        _993 = transpose(mat4(_1692, _1693, _1694, _1695));
    }
    else
    {
        _993 = spvWorkaroundRowMajor(draw.models.data[uint(gl_InstanceID)]);
    }
    mat4 _994;
    if (draw.attributes.w > 0.0)
    {
        ivec4 _1160 = ivec4(_1685);
        int _1164 = _1160.x;
        int _1178 = _1160.y;
        int _1204 = _1160.z;
        int _1230 = _1160.w;
        mat4 _1255 = mat4((((spvWorkaroundRowMajor(draw.joints.data[_1164])[0] * _1686.x) + (spvWorkaroundRowMajor(draw.joints.data[_1178])[0] * _1686.y)) + (spvWorkaroundRowMajor(draw.joints.data[_1204])[0] * _1686.z)) + (spvWorkaroundRowMajor(draw.joints.data[_1230])[0] * _1686.w), (((spvWorkaroundRowMajor(draw.joints.data[_1164])[1] * _1686.x) + (spvWorkaroundRowMajor(draw.joints.data[_1178])[1] * _1686.y)) + (spvWorkaroundRowMajor(draw.joints.data[_1204])[1] * _1686.z)) + (spvWorkaroundRowMajor(draw.joints.data[_1230])[1] * _1686.w), (((spvWorkaroundRowMajor(draw.joints.data[_1164])[2] * _1686.x) + (spvWorkaroundRowMajor(draw.joints.data[_1178])[2] * _1686.y)) + (spvWorkaroundRowMajor(draw.joints.data[_1204])[2] * _1686.z)) + (spvWorkaroundRowMajor(draw.joints.data[_1230])[2] * _1686.w), (((spvWorkaroundRowMajor(draw.joints.data[_1164])[3] * _1686.x) + (spvWorkaroundRowMajor(draw.joints.data[_1178])[3] * _1686.y)) + (spvWorkaroundRowMajor(draw.joints.data[_1204])[3] * _1686.z)) + (spvWorkaroundRowMajor(draw.joints.data[_1230])[3] * _1686.w));
        _993 = _1255 * _993;
        _994 = _1255;
    }
    else
    {
        _994 = mat4(vec4(1.0, 0.0, 0.0, 0.0), vec4(0.0, 1.0, 0.0, 0.0), vec4(0.0, 0.0, 1.0, 0.0), vec4(0.0, 0.0, 0.0, 1.0));
    }
    vec3 _1621 = (_1132 * _993).xyz;
    vec3 _1266 = vec4(_993[0].x, _993[1].x, _993[2].x, _1726).xyz;
    vec3 _1269 = vec4(_993[0].y, _993[1].y, _993[2].y, _1726).xyz;
    vec3 _1272 = vec4(_993[0].z, _993[1].z, _993[2].z, _1726).xyz;
    vec3 _1273 = cross(_1269, _1272);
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
        _986 = (_987 * transpose(mat3(_1273, cross(_1272, _1266), cross(_1266, _1269)))) * _1608;
    }
    else
    {
        _986 = vec3(0.0);
    }
    vec3 _1622 = _986;
    vec4 _1629;
    if (draw.probeGrid.w > 0.5)
    {
        _1629 = vec4((vec4(_1691.xyz, 0.0) * _993).xyz, _1691.w);
    }
    else
    {
        _1629 = vec4(0.0, 0.0, 0.0, 1.0);
    }
    vec2 _995;
    if (draw.attributes.x > 0.0)
    {
        _995 = _1683;
    }
    else
    {
        _995 = vec2(0.0);
    }
    vec2 _1623 = _995;
    if (draw.attributes.x > 1.5)
    {
        _995 = _1688;
    }
    else
    {
        _995 = _1623;
    }
    vec2 _1626 = _995;
    if (draw.attributes.x > 2.5)
    {
        _995 = _1689;
    }
    else
    {
        _995 = _1623;
    }
    vec2 _1627 = _995;
    if (draw.attributes.x > 3.5)
    {
        _995 = _1690;
    }
    else
    {
        _995 = _1623;
    }
    vec2 _1628 = _995;
    vec4 _996;
    if (draw.options.x > 0.0)
    {
        _996 = _1687;
    }
    else
    {
        _996 = vec4(1.0);
    }
    vec4 _1624 = _996;
    vec3 _1625 = _985;
    vec4 _1368 = vec4(_1621, 1.0) * spvWorkaroundRowMajor(draw.viewProjection);
    vec4 _997 = _1368;
    vec4 _1630 = _1368;
    vec4 _1631;
    if (draw.shadow.z == 3.0)
    {
        mat4 _998;
        if (draw.attributes.w > 0.0)
        {
            _998 = _994 * spvWorkaroundRowMajor(draw.previousModel);
        }
        else
        {
            _998 = spvWorkaroundRowMajor(draw.previousModel);
        }
        _1631 = vec4((_1132 * _998).xyz, 1.0) * spvWorkaroundRowMajor(draw.previousViewProjection);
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
        vec4 _1421 = vec4(_1622, 0.0) * spvWorkaroundRowMajor(draw.viewProjection);
        vec2 _1433 = ((_1421.xy * _997.w) - (_997.xy * _1421.w)) / draw.outline.yz;
        float _1434 = length(_1433);
        if (_1434 > 9.9999999600419720025001879548654e-13)
        {
            float _999;
            if (draw.outline.w > 0.0)
            {
                _999 = min(_997.w, draw.outline.w);
            }
            else
            {
                _999 = _997.w;
            }
            vec2 _1464 = _997.xy + (((((_1433 / vec2(_1434)) * draw.outline.x) * length(input_normal)) * draw.outline.yz) * _999);
            vec4 _1722 = _997;
            _1722.x = _1464.x;
            _1722.y = _1464.y;
            _997 = _1722;
        }
    }
    gl_Position = _997;
    garnet_varying0 = _1621;
    garnet_varying1 = _1622;
    garnet_varying2 = _1623;
    garnet_varying3 = _1624;
    garnet_varying4 = _1625;
    garnet_varying5 = _1626;
    garnet_varying6 = _1627;
    garnet_varying7 = _1628;
    garnet_varying8 = _1629;
    garnet_varying9 = _1630;
    garnet_varying10 = _1631;
    gl_Position.z = 2.0 * gl_Position.z - gl_Position.w;
}

