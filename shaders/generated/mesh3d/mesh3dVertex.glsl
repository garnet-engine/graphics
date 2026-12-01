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

float _880;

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
} draw;

layout(location = 0) in vec3 input_position;
layout(location = 1) in vec2 input_uv;
layout(location = 2) in vec3 input_normal;
layout(location = 3) in vec4 input_jointIndices;
layout(location = 4) in vec4 input_jointWeights;
layout(location = 5) in vec4 input_color;
out vec3 garnet_varying0;
out vec3 garnet_varying1;
out vec2 garnet_varying2;
out vec4 garnet_varying3;
out vec3 garnet_varying4;

mat4 spvWorkaroundRowMajor(mat4 wrap) { return wrap; }

void main()
{
    uint _33 = uint(gl_InstanceID);
    vec2 _853 = input_uv;
    vec3 _854 = input_normal;
    vec4 _855 = input_jointIndices;
    vec4 _856 = input_jointWeights;
    vec4 _857 = input_color;
    mat4 _489;
    if (draw.attributes.w > 0.0)
    {
        ivec4 _512 = ivec4(_855);
        int _516 = _512.x;
        int _530 = _512.y;
        int _556 = _512.z;
        int _582 = _512.w;
        _489 = mat4((((spvWorkaroundRowMajor(draw.joints.data[_516])[0] * _856.x) + (spvWorkaroundRowMajor(draw.joints.data[_530])[0] * _856.y)) + (spvWorkaroundRowMajor(draw.joints.data[_556])[0] * _856.z)) + (spvWorkaroundRowMajor(draw.joints.data[_582])[0] * _856.w), (((spvWorkaroundRowMajor(draw.joints.data[_516])[1] * _856.x) + (spvWorkaroundRowMajor(draw.joints.data[_530])[1] * _856.y)) + (spvWorkaroundRowMajor(draw.joints.data[_556])[1] * _856.z)) + (spvWorkaroundRowMajor(draw.joints.data[_582])[1] * _856.w), (((spvWorkaroundRowMajor(draw.joints.data[_516])[2] * _856.x) + (spvWorkaroundRowMajor(draw.joints.data[_530])[2] * _856.y)) + (spvWorkaroundRowMajor(draw.joints.data[_556])[2] * _856.z)) + (spvWorkaroundRowMajor(draw.joints.data[_582])[2] * _856.w), (((spvWorkaroundRowMajor(draw.joints.data[_516])[3] * _856.x) + (spvWorkaroundRowMajor(draw.joints.data[_530])[3] * _856.y)) + (spvWorkaroundRowMajor(draw.joints.data[_556])[3] * _856.z)) + (spvWorkaroundRowMajor(draw.joints.data[_582])[3] * _856.w)) * spvWorkaroundRowMajor(draw.models.data[_33]);
    }
    else
    {
        _489 = spvWorkaroundRowMajor(draw.models.data[_33]);
    }
    vec3 _821 = (vec4(input_position, 1.0) * _489).xyz;
    vec3 _617 = vec4(_489[0].x, _489[1].x, _489[2].x, _880).xyz;
    vec3 _620 = vec4(_489[0].y, _489[1].y, _489[2].y, _880).xyz;
    vec3 _623 = vec4(_489[0].z, _489[1].z, _489[2].z, _880).xyz;
    vec3 _624 = cross(_620, _623);
    vec3 _490;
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
        _490 = (_854 * transpose(mat3(_624, cross(_623, _617), cross(_617, _620)))) * _808;
    }
    else
    {
        _490 = vec3(0.0);
    }
    vec3 _822 = _490;
    vec2 _491;
    if (draw.attributes.x > 0.0)
    {
        _491 = _853;
    }
    else
    {
        _491 = vec2(0.0);
    }
    vec2 _823 = _491;
    vec4 _492;
    if (draw.options.x > 0.0)
    {
        _492 = _857;
    }
    else
    {
        _492 = vec4(1.0);
    }
    vec4 _824 = _492;
    vec3 _825 = input_position;
    vec4 _493 = vec4(_821, 1.0) * spvWorkaroundRowMajor(draw.viewProjection);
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
        vec4 _691 = vec4(_822, 0.0) * spvWorkaroundRowMajor(draw.viewProjection);
        vec2 _703 = ((_691.xy * _493.w) - (_493.xy * _691.w)) / draw.outline.yz;
        float _704 = length(_703);
        if (_704 > 9.9999999600419720025001879548654e-13)
        {
            float _495;
            if (draw.outline.w > 0.0)
            {
                _495 = min(_493.w, draw.outline.w);
            }
            else
            {
                _495 = _493.w;
            }
            vec2 _736 = _493.xy + (((((_703 / vec2(_704)) * draw.outline.x) * length(_854)) * draw.outline.yz) * _495);
            vec4 _876 = _493;
            _876.x = _736.x;
            _876.y = _736.y;
            _493 = _876;
        }
    }
    gl_Position = _493;
    garnet_varying0 = _821;
    garnet_varying1 = _822;
    garnet_varying2 = _823;
    garnet_varying3 = _824;
    garnet_varying4 = _825;
    gl_Position.z = 2.0 * gl_Position.z - gl_Position.w;
}

