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

float _1163;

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
} draw;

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
    vec2 _1128 = input_uv;
    vec3 _1129 = input_normal;
    vec4 _1130 = input_jointIndices;
    vec4 _1131 = input_jointWeights;
    vec4 _1132 = input_color;
    vec2 _1133 = input_uv1;
    vec2 _1134 = input_uv2;
    vec2 _1135 = input_uv3;
    vec4 _1136 = input_tangent;
    vec4 _664 = vec4(input_position, 1.0);
    mat4 _651;
    mat4 _652;
    if (draw.attributes.w > 0.0)
    {
        ivec4 _676 = ivec4(_1130);
        int _680 = _676.x;
        int _694 = _676.y;
        int _720 = _676.z;
        int _746 = _676.w;
        mat4 _771 = mat4((((spvWorkaroundRowMajor(draw.joints.data[_680])[0] * _1131.x) + (spvWorkaroundRowMajor(draw.joints.data[_694])[0] * _1131.y)) + (spvWorkaroundRowMajor(draw.joints.data[_720])[0] * _1131.z)) + (spvWorkaroundRowMajor(draw.joints.data[_746])[0] * _1131.w), (((spvWorkaroundRowMajor(draw.joints.data[_680])[1] * _1131.x) + (spvWorkaroundRowMajor(draw.joints.data[_694])[1] * _1131.y)) + (spvWorkaroundRowMajor(draw.joints.data[_720])[1] * _1131.z)) + (spvWorkaroundRowMajor(draw.joints.data[_746])[1] * _1131.w), (((spvWorkaroundRowMajor(draw.joints.data[_680])[2] * _1131.x) + (spvWorkaroundRowMajor(draw.joints.data[_694])[2] * _1131.y)) + (spvWorkaroundRowMajor(draw.joints.data[_720])[2] * _1131.z)) + (spvWorkaroundRowMajor(draw.joints.data[_746])[2] * _1131.w), (((spvWorkaroundRowMajor(draw.joints.data[_680])[3] * _1131.x) + (spvWorkaroundRowMajor(draw.joints.data[_694])[3] * _1131.y)) + (spvWorkaroundRowMajor(draw.joints.data[_720])[3] * _1131.z)) + (spvWorkaroundRowMajor(draw.joints.data[_746])[3] * _1131.w));
        _651 = _771 * spvWorkaroundRowMajor(draw.models.data[_41]);
        _652 = _771;
    }
    else
    {
        _651 = spvWorkaroundRowMajor(draw.models.data[_41]);
        _652 = mat4(vec4(1.0, 0.0, 0.0, 0.0), vec4(0.0, 1.0, 0.0, 0.0), vec4(0.0, 0.0, 1.0, 0.0), vec4(0.0, 0.0, 0.0, 1.0));
    }
    vec3 _1066 = (_664 * _651).xyz;
    vec3 _781 = vec4(_651[0].x, _651[1].x, _651[2].x, _1163).xyz;
    vec3 _784 = vec4(_651[0].y, _651[1].y, _651[2].y, _1163).xyz;
    vec3 _787 = vec4(_651[0].z, _651[1].z, _651[2].z, _1163).xyz;
    vec3 _788 = cross(_784, _787);
    vec3 _653;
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
        _653 = (_1129 * transpose(mat3(_788, cross(_787, _781), cross(_781, _784)))) * _1053;
    }
    else
    {
        _653 = vec3(0.0);
    }
    vec3 _1067 = _653;
    vec4 _1074;
    if (draw.probeGrid.w > 0.5)
    {
        _1074 = vec4((vec4(_1136.xyz, 0.0) * _651).xyz, _1136.w);
    }
    else
    {
        _1074 = vec4(0.0, 0.0, 0.0, 1.0);
    }
    vec2 _654;
    if (draw.attributes.x > 0.0)
    {
        _654 = _1128;
    }
    else
    {
        _654 = vec2(0.0);
    }
    vec2 _1068 = _654;
    if (draw.attributes.x > 1.5)
    {
        _654 = _1133;
    }
    else
    {
        _654 = _1068;
    }
    vec2 _1071 = _654;
    if (draw.attributes.x > 2.5)
    {
        _654 = _1134;
    }
    else
    {
        _654 = _1068;
    }
    vec2 _1072 = _654;
    if (draw.attributes.x > 3.5)
    {
        _654 = _1135;
    }
    else
    {
        _654 = _1068;
    }
    vec2 _1073 = _654;
    vec4 _655;
    if (draw.options.x > 0.0)
    {
        _655 = _1132;
    }
    else
    {
        _655 = vec4(1.0);
    }
    vec4 _1069 = _655;
    vec3 _1070 = input_position;
    vec4 _883 = vec4(_1066, 1.0) * spvWorkaroundRowMajor(draw.viewProjection);
    vec4 _656 = _883;
    vec4 _1075 = _883;
    vec4 _1076;
    if (draw.shadow.z == 3.0)
    {
        mat4 _657;
        if (draw.attributes.w > 0.0)
        {
            _657 = _652 * spvWorkaroundRowMajor(draw.previousModel);
        }
        else
        {
            _657 = spvWorkaroundRowMajor(draw.previousModel);
        }
        _1076 = vec4((_664 * _657).xyz, 1.0) * spvWorkaroundRowMajor(draw.previousViewProjection);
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
        vec4 _936 = vec4(_1067, 0.0) * spvWorkaroundRowMajor(draw.viewProjection);
        vec2 _948 = ((_936.xy * _656.w) - (_656.xy * _936.w)) / draw.outline.yz;
        float _949 = length(_948);
        if (_949 > 9.9999999600419720025001879548654e-13)
        {
            float _659;
            if (draw.outline.w > 0.0)
            {
                _659 = min(_656.w, draw.outline.w);
            }
            else
            {
                _659 = _656.w;
            }
            vec2 _981 = _656.xy + (((((_948 / vec2(_949)) * draw.outline.x) * length(_1129)) * draw.outline.yz) * _659);
            vec4 _1159 = _656;
            _1159.x = _981.x;
            _1159.y = _981.y;
            _656 = _1159;
        }
    }
    gl_Position = _656;
    garnet_varying0 = _1066;
    garnet_varying1 = _1067;
    garnet_varying2 = _1068;
    garnet_varying3 = _1069;
    garnet_varying4 = _1070;
    garnet_varying5 = _1071;
    garnet_varying6 = _1072;
    garnet_varying7 = _1073;
    garnet_varying8 = _1074;
    garnet_varying9 = _1075;
    garnet_varying10 = _1076;
    gl_Position.z = 2.0 * gl_Position.z - gl_Position.w;
}

