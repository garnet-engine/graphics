struct _Array_std140_matrix_float_4_4_32
{
    column_major float4x4 data[32];
};

struct _Array_std140_vector_float_4_23
{
    float4 data[23];
};

struct _Array_std140_matrix_float_4_4_128
{
    column_major float4x4 data[128];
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

static float _1004;

cbuffer Draw3D_std140 : register(b2, space0)
{
    column_major float4x4 draw_viewProjection : packoffset(c0);
    _Array_std140_matrix_float_4_4_32 draw_models : packoffset(c4);
    float4 draw_tint : packoffset(c132);
    float4 draw_material : packoffset(c133);
    float4 draw_attributes : packoffset(c134);
    float4 draw_uvU : packoffset(c135);
    float4 draw_uvV : packoffset(c136);
    _Array_std140_vector_float_4_23 draw_environment : packoffset(c137);
    float4 draw_options : packoffset(c160);
    column_major float4x4 draw_shadowView : packoffset(c161);
    float4 draw_shadow : packoffset(c165);
    _Array_std140_matrix_float_4_4_128 draw_joints : packoffset(c166);
    float4 draw_physical : packoffset(c678);
    float4 draw_emission : packoffset(c679);
    float4 draw_mapFlags : packoffset(c680);
    _Array_std140_vector_float_4_6 draw_diffuseProbe : packoffset(c681);
    _Array_std140_vector_float_4_8 draw_spotCones : packoffset(c687);
    _Array_std140_vector_float_4_48 draw_boundShadow : packoffset(c695);
    float4 draw_outline : packoffset(c743);
    float4 draw_clipPlane : packoffset(c744);
    column_major float4x4 draw_inverseViewProjection : packoffset(c745);
    float4 draw_sceneDepthParams : packoffset(c749);
    _Array_std140_vector_float_4_15 draw_cascadeShadow : packoffset(c750);
    _Array_std140_vector_float_4_2 draw_sceneEnv : packoffset(c765);
    float4 draw_lightmap : packoffset(c767);
    float4 draw_lightmapRect : packoffset(c768);
};


static float4 gl_Position;
static int gl_InstanceIndex;
static float3 input_position;
static float2 input_uv;
static float3 input_normal;
static float4 input_jointIndices;
static float4 input_jointWeights;
static float4 input_color;
static float2 input_uv1;
static float2 input_uv2;
static float2 input_uv3;
static float3 entryPointParam_mesh3dVertex_worldPosition;
static float3 entryPointParam_mesh3dVertex_worldNormal;
static float2 entryPointParam_mesh3dVertex_texcoord;
static float4 entryPointParam_mesh3dVertex_vertexColor;
static float3 entryPointParam_mesh3dVertex_objectPosition;
static float2 entryPointParam_mesh3dVertex_texcoord1;
static float2 entryPointParam_mesh3dVertex_texcoord2;
static float2 entryPointParam_mesh3dVertex_texcoord3;

struct SPIRV_Cross_Input
{
    float3 input_position : TEXCOORD0;
    float2 input_uv : TEXCOORD1;
    float3 input_normal : TEXCOORD2;
    float4 input_jointIndices : TEXCOORD3;
    float4 input_jointWeights : TEXCOORD4;
    float4 input_color : TEXCOORD5;
    float2 input_uv1 : TEXCOORD6;
    float2 input_uv2 : TEXCOORD7;
    float2 input_uv3 : TEXCOORD8;
    uint gl_InstanceIndex : SV_InstanceID;
};

struct SPIRV_Cross_Output
{
    float3 entryPointParam_mesh3dVertex_worldPosition : TEXCOORD0;
    float3 entryPointParam_mesh3dVertex_worldNormal : TEXCOORD1;
    float2 entryPointParam_mesh3dVertex_texcoord : TEXCOORD2;
    float4 entryPointParam_mesh3dVertex_vertexColor : TEXCOORD3;
    float3 entryPointParam_mesh3dVertex_objectPosition : TEXCOORD4;
    float2 entryPointParam_mesh3dVertex_texcoord1 : TEXCOORD5;
    float2 entryPointParam_mesh3dVertex_texcoord2 : TEXCOORD6;
    float2 entryPointParam_mesh3dVertex_texcoord3 : TEXCOORD7;
    float4 gl_Position : SV_Position;
};

void vert_main()
{
    uint _39 = uint(gl_InstanceIndex);
    float2 _971 = input_uv;
    float3 _972 = input_normal;
    float4 _973 = input_jointIndices;
    float4 _974 = input_jointWeights;
    float4 _975 = input_color;
    float2 _976 = input_uv1;
    float2 _977 = input_uv2;
    float2 _978 = input_uv3;
    float4x4 _559;
    if (draw_attributes.w > 0.0f)
    {
        int4 _582 = int4(_973);
        int _586 = _582.x;
        int _600 = _582.y;
        int _626 = _582.z;
        int _652 = _582.w;
        _559 = mul(draw_models.data[_39], float4x4((((draw_joints.data[_586][0] * _974.x) + (draw_joints.data[_600][0] * _974.y)) + (draw_joints.data[_626][0] * _974.z)) + (draw_joints.data[_652][0] * _974.w), (((draw_joints.data[_586][1] * _974.x) + (draw_joints.data[_600][1] * _974.y)) + (draw_joints.data[_626][1] * _974.z)) + (draw_joints.data[_652][1] * _974.w), (((draw_joints.data[_586][2] * _974.x) + (draw_joints.data[_600][2] * _974.y)) + (draw_joints.data[_626][2] * _974.z)) + (draw_joints.data[_652][2] * _974.w), (((draw_joints.data[_586][3] * _974.x) + (draw_joints.data[_600][3] * _974.y)) + (draw_joints.data[_626][3] * _974.z)) + (draw_joints.data[_652][3] * _974.w)));
    }
    else
    {
        _559 = draw_models.data[_39];
    }
    float3 _924 = mul(_559, float4(input_position, 1.0f)).xyz;
    float3 _687 = float4(_559[0].x, _559[1].x, _559[2].x, _1004).xyz;
    float3 _690 = float4(_559[0].y, _559[1].y, _559[2].y, _1004).xyz;
    float3 _693 = float4(_559[0].z, _559[1].z, _559[2].z, _1004).xyz;
    float3 _694 = cross(_690, _693);
    float3 _560;
    if (draw_attributes.y > 0.0f)
    {
        float _703 = dot(_687, _694);
        float _911;
        if (_703 > 0.0f)
        {
            _911 = 1.0f;
        }
        else
        {
            if (_703 < 0.0f)
            {
                _911 = -1.0f;
            }
            else
            {
                _911 = 0.0f;
            }
        }
        _560 = mul(transpose(float3x3(_694, cross(_693, _687), cross(_687, _690))), _972) * _911;
    }
    else
    {
        _560 = 0.0f.xxx;
    }
    float3 _925 = _560;
    float2 _561;
    if (draw_attributes.x > 0.0f)
    {
        _561 = _971;
    }
    else
    {
        _561 = 0.0f.xx;
    }
    float2 _926 = _561;
    if (draw_attributes.x > 1.5f)
    {
        _561 = _976;
    }
    else
    {
        _561 = _926;
    }
    float2 _929 = _561;
    if (draw_attributes.x > 2.5f)
    {
        _561 = _977;
    }
    else
    {
        _561 = _926;
    }
    float2 _930 = _561;
    if (draw_attributes.x > 3.5f)
    {
        _561 = _978;
    }
    else
    {
        _561 = _926;
    }
    float2 _931 = _561;
    float4 _562;
    if (draw_options.x > 0.0f)
    {
        _562 = _975;
    }
    else
    {
        _562 = 1.0f.xxxx;
    }
    float4 _927 = _562;
    float3 _928 = input_position;
    float4 _563 = mul(draw_viewProjection, float4(_924, 1.0f));
    bool _564;
    if (draw_outline.x > 0.0f)
    {
        _564 = draw_attributes.y > 0.0f;
    }
    else
    {
        _564 = false;
    }
    if (_564)
    {
        _564 = _563.w > 0.0f;
    }
    else
    {
        _564 = false;
    }
    if (_564)
    {
        float4 _794 = mul(draw_viewProjection, float4(_925, 0.0f));
        float2 _806 = ((_794.xy * _563.w) - (_563.xy * _794.w)) / draw_outline.yz;
        float _807 = length(_806);
        if (_807 > 9.9999999600419720025001879548654e-13f)
        {
            float _565;
            if (draw_outline.w > 0.0f)
            {
                _565 = min(_563.w, draw_outline.w);
            }
            else
            {
                _565 = _563.w;
            }
            float2 _839 = _563.xy + (((((_806 / _807.xx) * draw_outline.x) * length(_972)) * draw_outline.yz) * _565);
            float4 _1000 = _563;
            _1000.x = _839.x;
            _1000.y = _839.y;
            _563 = _1000;
        }
    }
    gl_Position = _563;
    entryPointParam_mesh3dVertex_worldPosition = _924;
    entryPointParam_mesh3dVertex_worldNormal = _925;
    entryPointParam_mesh3dVertex_texcoord = _926;
    entryPointParam_mesh3dVertex_vertexColor = _927;
    entryPointParam_mesh3dVertex_objectPosition = _928;
    entryPointParam_mesh3dVertex_texcoord1 = _929;
    entryPointParam_mesh3dVertex_texcoord2 = _930;
    entryPointParam_mesh3dVertex_texcoord3 = _931;
}

SPIRV_Cross_Output main(SPIRV_Cross_Input stage_input)
{
    gl_InstanceIndex = int(stage_input.gl_InstanceIndex);
    input_position = stage_input.input_position;
    input_uv = stage_input.input_uv;
    input_normal = stage_input.input_normal;
    input_jointIndices = stage_input.input_jointIndices;
    input_jointWeights = stage_input.input_jointWeights;
    input_color = stage_input.input_color;
    input_uv1 = stage_input.input_uv1;
    input_uv2 = stage_input.input_uv2;
    input_uv3 = stage_input.input_uv3;
    vert_main();
    SPIRV_Cross_Output stage_output;
    stage_output.gl_Position = gl_Position;
    stage_output.entryPointParam_mesh3dVertex_worldPosition = entryPointParam_mesh3dVertex_worldPosition;
    stage_output.entryPointParam_mesh3dVertex_worldNormal = entryPointParam_mesh3dVertex_worldNormal;
    stage_output.entryPointParam_mesh3dVertex_texcoord = entryPointParam_mesh3dVertex_texcoord;
    stage_output.entryPointParam_mesh3dVertex_vertexColor = entryPointParam_mesh3dVertex_vertexColor;
    stage_output.entryPointParam_mesh3dVertex_objectPosition = entryPointParam_mesh3dVertex_objectPosition;
    stage_output.entryPointParam_mesh3dVertex_texcoord1 = entryPointParam_mesh3dVertex_texcoord1;
    stage_output.entryPointParam_mesh3dVertex_texcoord2 = entryPointParam_mesh3dVertex_texcoord2;
    stage_output.entryPointParam_mesh3dVertex_texcoord3 = entryPointParam_mesh3dVertex_texcoord3;
    return stage_output;
}
