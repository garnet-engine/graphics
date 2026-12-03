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

static float _880;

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
};


static float4 gl_Position;
static int gl_InstanceIndex;
static float3 input_position;
static float2 input_uv;
static float3 input_normal;
static float4 input_jointIndices;
static float4 input_jointWeights;
static float4 input_color;
static float3 entryPointParam_mesh3dVertex_worldPosition;
static float3 entryPointParam_mesh3dVertex_worldNormal;
static float2 entryPointParam_mesh3dVertex_texcoord;
static float4 entryPointParam_mesh3dVertex_vertexColor;
static float3 entryPointParam_mesh3dVertex_objectPosition;

struct SPIRV_Cross_Input
{
    float3 input_position : TEXCOORD0;
    float2 input_uv : TEXCOORD1;
    float3 input_normal : TEXCOORD2;
    float4 input_jointIndices : TEXCOORD3;
    float4 input_jointWeights : TEXCOORD4;
    float4 input_color : TEXCOORD5;
    uint gl_InstanceIndex : SV_InstanceID;
};

struct SPIRV_Cross_Output
{
    float3 entryPointParam_mesh3dVertex_worldPosition : TEXCOORD0;
    float3 entryPointParam_mesh3dVertex_worldNormal : TEXCOORD1;
    float2 entryPointParam_mesh3dVertex_texcoord : TEXCOORD2;
    float4 entryPointParam_mesh3dVertex_vertexColor : TEXCOORD3;
    float3 entryPointParam_mesh3dVertex_objectPosition : TEXCOORD4;
    float4 gl_Position : SV_Position;
};

void vert_main()
{
    uint _33 = uint(gl_InstanceIndex);
    float2 _853 = input_uv;
    float3 _854 = input_normal;
    float4 _855 = input_jointIndices;
    float4 _856 = input_jointWeights;
    float4 _857 = input_color;
    float4x4 _489;
    if (draw_attributes.w > 0.0f)
    {
        int4 _512 = int4(_855);
        int _516 = _512.x;
        int _530 = _512.y;
        int _556 = _512.z;
        int _582 = _512.w;
        _489 = mul(draw_models.data[_33], float4x4((((draw_joints.data[_516][0] * _856.x) + (draw_joints.data[_530][0] * _856.y)) + (draw_joints.data[_556][0] * _856.z)) + (draw_joints.data[_582][0] * _856.w), (((draw_joints.data[_516][1] * _856.x) + (draw_joints.data[_530][1] * _856.y)) + (draw_joints.data[_556][1] * _856.z)) + (draw_joints.data[_582][1] * _856.w), (((draw_joints.data[_516][2] * _856.x) + (draw_joints.data[_530][2] * _856.y)) + (draw_joints.data[_556][2] * _856.z)) + (draw_joints.data[_582][2] * _856.w), (((draw_joints.data[_516][3] * _856.x) + (draw_joints.data[_530][3] * _856.y)) + (draw_joints.data[_556][3] * _856.z)) + (draw_joints.data[_582][3] * _856.w)));
    }
    else
    {
        _489 = draw_models.data[_33];
    }
    float3 _821 = mul(_489, float4(input_position, 1.0f)).xyz;
    float3 _617 = float4(_489[0].x, _489[1].x, _489[2].x, _880).xyz;
    float3 _620 = float4(_489[0].y, _489[1].y, _489[2].y, _880).xyz;
    float3 _623 = float4(_489[0].z, _489[1].z, _489[2].z, _880).xyz;
    float3 _624 = cross(_620, _623);
    float3 _490;
    if (draw_attributes.y > 0.0f)
    {
        float _633 = dot(_617, _624);
        float _808;
        if (_633 > 0.0f)
        {
            _808 = 1.0f;
        }
        else
        {
            if (_633 < 0.0f)
            {
                _808 = -1.0f;
            }
            else
            {
                _808 = 0.0f;
            }
        }
        _490 = mul(transpose(float3x3(_624, cross(_623, _617), cross(_617, _620))), _854) * _808;
    }
    else
    {
        _490 = 0.0f.xxx;
    }
    float3 _822 = _490;
    float2 _491;
    if (draw_attributes.x > 0.0f)
    {
        _491 = _853;
    }
    else
    {
        _491 = 0.0f.xx;
    }
    float2 _823 = _491;
    float4 _492;
    if (draw_options.x > 0.0f)
    {
        _492 = _857;
    }
    else
    {
        _492 = 1.0f.xxxx;
    }
    float4 _824 = _492;
    float3 _825 = input_position;
    float4 _493 = mul(draw_viewProjection, float4(_821, 1.0f));
    bool _494;
    if (draw_outline.x > 0.0f)
    {
        _494 = draw_attributes.y > 0.0f;
    }
    else
    {
        _494 = false;
    }
    if (_494)
    {
        _494 = _493.w > 0.0f;
    }
    else
    {
        _494 = false;
    }
    if (_494)
    {
        float4 _691 = mul(draw_viewProjection, float4(_822, 0.0f));
        float2 _703 = ((_691.xy * _493.w) - (_493.xy * _691.w)) / draw_outline.yz;
        float _704 = length(_703);
        if (_704 > 9.9999999600419720025001879548654e-13f)
        {
            float _495;
            if (draw_outline.w > 0.0f)
            {
                _495 = min(_493.w, draw_outline.w);
            }
            else
            {
                _495 = _493.w;
            }
            float2 _736 = _493.xy + (((((_703 / _704.xx) * draw_outline.x) * length(_854)) * draw_outline.yz) * _495);
            float4 _876 = _493;
            _876.x = _736.x;
            _876.y = _736.y;
            _493 = _876;
        }
    }
    gl_Position = _493;
    entryPointParam_mesh3dVertex_worldPosition = _821;
    entryPointParam_mesh3dVertex_worldNormal = _822;
    entryPointParam_mesh3dVertex_texcoord = _823;
    entryPointParam_mesh3dVertex_vertexColor = _824;
    entryPointParam_mesh3dVertex_objectPosition = _825;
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
    vert_main();
    SPIRV_Cross_Output stage_output;
    stage_output.gl_Position = gl_Position;
    stage_output.entryPointParam_mesh3dVertex_worldPosition = entryPointParam_mesh3dVertex_worldPosition;
    stage_output.entryPointParam_mesh3dVertex_worldNormal = entryPointParam_mesh3dVertex_worldNormal;
    stage_output.entryPointParam_mesh3dVertex_texcoord = entryPointParam_mesh3dVertex_texcoord;
    stage_output.entryPointParam_mesh3dVertex_vertexColor = entryPointParam_mesh3dVertex_vertexColor;
    stage_output.entryPointParam_mesh3dVertex_objectPosition = entryPointParam_mesh3dVertex_objectPosition;
    return stage_output;
}
