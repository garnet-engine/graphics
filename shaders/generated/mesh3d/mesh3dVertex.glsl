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

float _1655;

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
    uint _41 = uint(gl_InstanceID);
    vec2 _1620 = input_uv;
    vec4 _1622 = input_jointIndices;
    vec4 _1623 = input_jointWeights;
    vec4 _1624 = input_color;
    vec2 _1625 = input_uv1;
    vec2 _1626 = input_uv2;
    vec2 _1627 = input_uv3;
    vec4 _1628 = input_tangent;
    int _968 = int(draw.morphParams.x + 0.5);
    bool _942;
    vec3 _943;
    vec3 _944;
    vec3 _945;
    if (_968 > 0)
    {
        int _975 = max(int(draw.morphParams.y + 0.5), 1);
        int _980 = max(int(draw.morphParams.z + 0.5), 1);
        int _985 = max(int(draw.morphParams.w + 0.5), 1);
        int _987 = gl_VertexID - _975 * (gl_VertexID / _975);
        int _988 = gl_VertexID / _975;
        bool _992 = draw.clusterParams.w > 0.5;
        _942 = false;
        int _946 = 0;
        _943 = input_position;
        _944 = input_normal;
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
                vec4 _1024 = texelFetch(garnet_sampler13, ivec2(_987, _947), 0);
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
                    _945 = _944 + (texelFetch(garnet_sampler13, ivec2(_987, _950), 0).xyz * _1416);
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
            _945 = normalize(_944);
        }
        else
        {
            _945 = _944;
        }
    }
    else
    {
        _943 = input_position;
        _945 = input_normal;
    }
    vec4 _1090 = vec4(_943, 1.0);
    mat4 _951;
    mat4 _952;
    if (draw.attributes.w > 0.0)
    {
        ivec4 _1102 = ivec4(_1622);
        int _1106 = _1102.x;
        int _1120 = _1102.y;
        int _1146 = _1102.z;
        int _1172 = _1102.w;
        mat4 _1197 = mat4((((spvWorkaroundRowMajor(draw.joints.data[_1106])[0] * _1623.x) + (spvWorkaroundRowMajor(draw.joints.data[_1120])[0] * _1623.y)) + (spvWorkaroundRowMajor(draw.joints.data[_1146])[0] * _1623.z)) + (spvWorkaroundRowMajor(draw.joints.data[_1172])[0] * _1623.w), (((spvWorkaroundRowMajor(draw.joints.data[_1106])[1] * _1623.x) + (spvWorkaroundRowMajor(draw.joints.data[_1120])[1] * _1623.y)) + (spvWorkaroundRowMajor(draw.joints.data[_1146])[1] * _1623.z)) + (spvWorkaroundRowMajor(draw.joints.data[_1172])[1] * _1623.w), (((spvWorkaroundRowMajor(draw.joints.data[_1106])[2] * _1623.x) + (spvWorkaroundRowMajor(draw.joints.data[_1120])[2] * _1623.y)) + (spvWorkaroundRowMajor(draw.joints.data[_1146])[2] * _1623.z)) + (spvWorkaroundRowMajor(draw.joints.data[_1172])[2] * _1623.w), (((spvWorkaroundRowMajor(draw.joints.data[_1106])[3] * _1623.x) + (spvWorkaroundRowMajor(draw.joints.data[_1120])[3] * _1623.y)) + (spvWorkaroundRowMajor(draw.joints.data[_1146])[3] * _1623.z)) + (spvWorkaroundRowMajor(draw.joints.data[_1172])[3] * _1623.w));
        _951 = _1197 * spvWorkaroundRowMajor(draw.models.data[_41]);
        _952 = _1197;
    }
    else
    {
        _951 = spvWorkaroundRowMajor(draw.models.data[_41]);
        _952 = mat4(vec4(1.0, 0.0, 0.0, 0.0), vec4(0.0, 1.0, 0.0, 0.0), vec4(0.0, 0.0, 1.0, 0.0), vec4(0.0, 0.0, 0.0, 1.0));
    }
    vec3 _1558 = (_1090 * _951).xyz;
    vec3 _1207 = vec4(_951[0].x, _951[1].x, _951[2].x, _1655).xyz;
    vec3 _1210 = vec4(_951[0].y, _951[1].y, _951[2].y, _1655).xyz;
    vec3 _1213 = vec4(_951[0].z, _951[1].z, _951[2].z, _1655).xyz;
    vec3 _1214 = cross(_1210, _1213);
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
        _944 = (_945 * transpose(mat3(_1214, cross(_1213, _1207), cross(_1207, _1210)))) * _1545;
    }
    else
    {
        _944 = vec3(0.0);
    }
    vec3 _1559 = _944;
    vec4 _1566;
    if (draw.probeGrid.w > 0.5)
    {
        _1566 = vec4((vec4(_1628.xyz, 0.0) * _951).xyz, _1628.w);
    }
    else
    {
        _1566 = vec4(0.0, 0.0, 0.0, 1.0);
    }
    vec2 _953;
    if (draw.attributes.x > 0.0)
    {
        _953 = _1620;
    }
    else
    {
        _953 = vec2(0.0);
    }
    vec2 _1560 = _953;
    if (draw.attributes.x > 1.5)
    {
        _953 = _1625;
    }
    else
    {
        _953 = _1560;
    }
    vec2 _1563 = _953;
    if (draw.attributes.x > 2.5)
    {
        _953 = _1626;
    }
    else
    {
        _953 = _1560;
    }
    vec2 _1564 = _953;
    if (draw.attributes.x > 3.5)
    {
        _953 = _1627;
    }
    else
    {
        _953 = _1560;
    }
    vec2 _1565 = _953;
    vec4 _954;
    if (draw.options.x > 0.0)
    {
        _954 = _1624;
    }
    else
    {
        _954 = vec4(1.0);
    }
    vec4 _1561 = _954;
    vec3 _1562 = _943;
    vec4 _1309 = vec4(_1558, 1.0) * spvWorkaroundRowMajor(draw.viewProjection);
    vec4 _955 = _1309;
    vec4 _1567 = _1309;
    vec4 _1568;
    if (draw.shadow.z == 3.0)
    {
        mat4 _956;
        if (draw.attributes.w > 0.0)
        {
            _956 = _952 * spvWorkaroundRowMajor(draw.previousModel);
        }
        else
        {
            _956 = spvWorkaroundRowMajor(draw.previousModel);
        }
        _1568 = vec4((_1090 * _956).xyz, 1.0) * spvWorkaroundRowMajor(draw.previousViewProjection);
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
        vec4 _1362 = vec4(_1559, 0.0) * spvWorkaroundRowMajor(draw.viewProjection);
        vec2 _1374 = ((_1362.xy * _955.w) - (_955.xy * _1362.w)) / draw.outline.yz;
        float _1375 = length(_1374);
        if (_1375 > 9.9999999600419720025001879548654e-13)
        {
            float _957;
            if (draw.outline.w > 0.0)
            {
                _957 = min(_955.w, draw.outline.w);
            }
            else
            {
                _957 = _955.w;
            }
            vec2 _1405 = _955.xy + (((((_1374 / vec2(_1375)) * draw.outline.x) * length(input_normal)) * draw.outline.yz) * _957);
            vec4 _1651 = _955;
            _1651.x = _1405.x;
            _1651.y = _1405.y;
            _955 = _1651;
        }
    }
    gl_Position = _955;
    garnet_varying0 = _1558;
    garnet_varying1 = _1559;
    garnet_varying2 = _1560;
    garnet_varying3 = _1561;
    garnet_varying4 = _1562;
    garnet_varying5 = _1563;
    garnet_varying6 = _1564;
    garnet_varying7 = _1565;
    garnet_varying8 = _1566;
    garnet_varying9 = _1567;
    garnet_varying10 = _1568;
    gl_Position.z = 2.0 * gl_Position.z - gl_Position.w;
}

