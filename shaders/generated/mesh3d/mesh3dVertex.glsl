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

float _1004;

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
out vec3 garnet_varying0;
out vec3 garnet_varying1;
out vec2 garnet_varying2;
out vec4 garnet_varying3;
out vec3 garnet_varying4;
out vec2 garnet_varying5;
out vec2 garnet_varying6;
out vec2 garnet_varying7;

mat4 spvWorkaroundRowMajor(mat4 wrap) { return wrap; }

void main()
{
    uint _39 = uint(gl_InstanceID);
    vec2 _971 = input_uv;
    vec3 _972 = input_normal;
    vec4 _973 = input_jointIndices;
    vec4 _974 = input_jointWeights;
    vec4 _975 = input_color;
    vec2 _976 = input_uv1;
    vec2 _977 = input_uv2;
    vec2 _978 = input_uv3;
    mat4 _559;
    if (draw.attributes.w > 0.0)
    {
        ivec4 _582 = ivec4(_973);
        int _586 = _582.x;
        int _600 = _582.y;
        int _626 = _582.z;
        int _652 = _582.w;
        _559 = mat4((((spvWorkaroundRowMajor(draw.joints.data[_586])[0] * _974.x) + (spvWorkaroundRowMajor(draw.joints.data[_600])[0] * _974.y)) + (spvWorkaroundRowMajor(draw.joints.data[_626])[0] * _974.z)) + (spvWorkaroundRowMajor(draw.joints.data[_652])[0] * _974.w), (((spvWorkaroundRowMajor(draw.joints.data[_586])[1] * _974.x) + (spvWorkaroundRowMajor(draw.joints.data[_600])[1] * _974.y)) + (spvWorkaroundRowMajor(draw.joints.data[_626])[1] * _974.z)) + (spvWorkaroundRowMajor(draw.joints.data[_652])[1] * _974.w), (((spvWorkaroundRowMajor(draw.joints.data[_586])[2] * _974.x) + (spvWorkaroundRowMajor(draw.joints.data[_600])[2] * _974.y)) + (spvWorkaroundRowMajor(draw.joints.data[_626])[2] * _974.z)) + (spvWorkaroundRowMajor(draw.joints.data[_652])[2] * _974.w), (((spvWorkaroundRowMajor(draw.joints.data[_586])[3] * _974.x) + (spvWorkaroundRowMajor(draw.joints.data[_600])[3] * _974.y)) + (spvWorkaroundRowMajor(draw.joints.data[_626])[3] * _974.z)) + (spvWorkaroundRowMajor(draw.joints.data[_652])[3] * _974.w)) * spvWorkaroundRowMajor(draw.models.data[_39]);
    }
    else
    {
        _559 = spvWorkaroundRowMajor(draw.models.data[_39]);
    }
    vec3 _924 = (vec4(input_position, 1.0) * _559).xyz;
    vec3 _687 = vec4(_559[0].x, _559[1].x, _559[2].x, _1004).xyz;
    vec3 _690 = vec4(_559[0].y, _559[1].y, _559[2].y, _1004).xyz;
    vec3 _693 = vec4(_559[0].z, _559[1].z, _559[2].z, _1004).xyz;
    vec3 _694 = cross(_690, _693);
    vec3 _560;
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
        _560 = (_972 * transpose(mat3(_694, cross(_693, _687), cross(_687, _690)))) * _911;
    }
    else
    {
        _560 = vec3(0.0);
    }
    vec3 _925 = _560;
    vec2 _561;
    if (draw.attributes.x > 0.0)
    {
        _561 = _971;
    }
    else
    {
        _561 = vec2(0.0);
    }
    vec2 _926 = _561;
    if (draw.attributes.x > 1.5)
    {
        _561 = _976;
    }
    else
    {
        _561 = _926;
    }
    vec2 _929 = _561;
    if (draw.attributes.x > 2.5)
    {
        _561 = _977;
    }
    else
    {
        _561 = _926;
    }
    vec2 _930 = _561;
    if (draw.attributes.x > 3.5)
    {
        _561 = _978;
    }
    else
    {
        _561 = _926;
    }
    vec2 _931 = _561;
    vec4 _562;
    if (draw.options.x > 0.0)
    {
        _562 = _975;
    }
    else
    {
        _562 = vec4(1.0);
    }
    vec4 _927 = _562;
    vec3 _928 = input_position;
    vec4 _563 = vec4(_924, 1.0) * spvWorkaroundRowMajor(draw.viewProjection);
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
        vec4 _794 = vec4(_925, 0.0) * spvWorkaroundRowMajor(draw.viewProjection);
        vec2 _806 = ((_794.xy * _563.w) - (_563.xy * _794.w)) / draw.outline.yz;
        float _807 = length(_806);
        if (_807 > 9.9999999600419720025001879548654e-13)
        {
            float _565;
            if (draw.outline.w > 0.0)
            {
                _565 = min(_563.w, draw.outline.w);
            }
            else
            {
                _565 = _563.w;
            }
            vec2 _839 = _563.xy + (((((_806 / vec2(_807)) * draw.outline.x) * length(_972)) * draw.outline.yz) * _565);
            vec4 _1000 = _563;
            _1000.x = _839.x;
            _1000.y = _839.y;
            _563 = _1000;
        }
    }
    gl_Position = _563;
    garnet_varying0 = _924;
    garnet_varying1 = _925;
    garnet_varying2 = _926;
    garnet_varying3 = _927;
    garnet_varying4 = _928;
    garnet_varying5 = _929;
    garnet_varying6 = _930;
    garnet_varying7 = _931;
    gl_Position.z = 2.0 * gl_Position.z - gl_Position.w;
}

