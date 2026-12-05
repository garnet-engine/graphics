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

static float _1163;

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
    column_major float4x4 draw_previousViewProjection : packoffset(c769);
    column_major float4x4 draw_previousModel : packoffset(c773);
    float4 draw_probeBoundsMin : packoffset(c777);
    float4 draw_probeBoundsMax : packoffset(c778);
    float4 draw_probeGrid : packoffset(c779);
    float4 draw_clusterParams : packoffset(c780);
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
static float4 input_tangent;
static float3 entryPointParam_mesh3dVertex_worldPosition;
static float3 entryPointParam_mesh3dVertex_worldNormal;
static float2 entryPointParam_mesh3dVertex_texcoord;
static float4 entryPointParam_mesh3dVertex_vertexColor;
static float3 entryPointParam_mesh3dVertex_objectPosition;
static float2 entryPointParam_mesh3dVertex_texcoord1;
static float2 entryPointParam_mesh3dVertex_texcoord2;
static float2 entryPointParam_mesh3dVertex_texcoord3;
static float4 entryPointParam_mesh3dVertex_worldTangent;
static float4 entryPointParam_mesh3dVertex_currClip;
static float4 entryPointParam_mesh3dVertex_prevClip;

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
    float4 input_tangent : TEXCOORD9;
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
    float4 entryPointParam_mesh3dVertex_worldTangent : TEXCOORD8;
    float4 entryPointParam_mesh3dVertex_currClip : TEXCOORD9;
    float4 entryPointParam_mesh3dVertex_prevClip : TEXCOORD10;
    float4 gl_Position : SV_Position;
};

void vert_main()
{
    uint _41 = uint(gl_InstanceIndex);
    float2 _1128 = input_uv;
    float3 _1129 = input_normal;
    float4 _1130 = input_jointIndices;
    float4 _1131 = input_jointWeights;
    float4 _1132 = input_color;
    float2 _1133 = input_uv1;
    float2 _1134 = input_uv2;
    float2 _1135 = input_uv3;
    float4 _1136 = input_tangent;
    float4 _664 = float4(input_position, 1.0f);
    float4x4 _651;
    float4x4 _652;
    if (draw_attributes.w > 0.0f)
    {
        int4 _676 = int4(_1130);
        int _680 = _676.x;
        int _694 = _676.y;
        int _720 = _676.z;
        int _746 = _676.w;
        float4x4 _771 = float4x4((((draw_joints.data[_680][0] * _1131.x) + (draw_joints.data[_694][0] * _1131.y)) + (draw_joints.data[_720][0] * _1131.z)) + (draw_joints.data[_746][0] * _1131.w), (((draw_joints.data[_680][1] * _1131.x) + (draw_joints.data[_694][1] * _1131.y)) + (draw_joints.data[_720][1] * _1131.z)) + (draw_joints.data[_746][1] * _1131.w), (((draw_joints.data[_680][2] * _1131.x) + (draw_joints.data[_694][2] * _1131.y)) + (draw_joints.data[_720][2] * _1131.z)) + (draw_joints.data[_746][2] * _1131.w), (((draw_joints.data[_680][3] * _1131.x) + (draw_joints.data[_694][3] * _1131.y)) + (draw_joints.data[_720][3] * _1131.z)) + (draw_joints.data[_746][3] * _1131.w));
        _651 = mul(draw_models.data[_41], _771);
        _652 = _771;
    }
    else
    {
        _651 = draw_models.data[_41];
        _652 = float4x4(float4(1.0f, 0.0f, 0.0f, 0.0f), float4(0.0f, 1.0f, 0.0f, 0.0f), float4(0.0f, 0.0f, 1.0f, 0.0f), float4(0.0f, 0.0f, 0.0f, 1.0f));
    }
    float3 _1066 = mul(_651, _664).xyz;
    float3 _781 = float4(_651[0].x, _651[1].x, _651[2].x, _1163).xyz;
    float3 _784 = float4(_651[0].y, _651[1].y, _651[2].y, _1163).xyz;
    float3 _787 = float4(_651[0].z, _651[1].z, _651[2].z, _1163).xyz;
    float3 _788 = cross(_784, _787);
    float3 _653;
    if (draw_attributes.y > 0.0f)
    {
        float _797 = dot(_781, _788);
        float _1053;
        if (_797 > 0.0f)
        {
            _1053 = 1.0f;
        }
        else
        {
            if (_797 < 0.0f)
            {
                _1053 = -1.0f;
            }
            else
            {
                _1053 = 0.0f;
            }
        }
        _653 = mul(transpose(float3x3(_788, cross(_787, _781), cross(_781, _784))), _1129) * _1053;
    }
    else
    {
        _653 = 0.0f.xxx;
    }
    float3 _1067 = _653;
    float4 _1074;
    if (draw_probeGrid.w > 0.5f)
    {
        _1074 = float4(mul(_651, float4(_1136.xyz, 0.0f)).xyz, _1136.w);
    }
    else
    {
        _1074 = float4(0.0f, 0.0f, 0.0f, 1.0f);
    }
    float2 _654;
    if (draw_attributes.x > 0.0f)
    {
        _654 = _1128;
    }
    else
    {
        _654 = 0.0f.xx;
    }
    float2 _1068 = _654;
    if (draw_attributes.x > 1.5f)
    {
        _654 = _1133;
    }
    else
    {
        _654 = _1068;
    }
    float2 _1071 = _654;
    if (draw_attributes.x > 2.5f)
    {
        _654 = _1134;
    }
    else
    {
        _654 = _1068;
    }
    float2 _1072 = _654;
    if (draw_attributes.x > 3.5f)
    {
        _654 = _1135;
    }
    else
    {
        _654 = _1068;
    }
    float2 _1073 = _654;
    float4 _655;
    if (draw_options.x > 0.0f)
    {
        _655 = _1132;
    }
    else
    {
        _655 = 1.0f.xxxx;
    }
    float4 _1069 = _655;
    float3 _1070 = input_position;
    float4 _883 = mul(draw_viewProjection, float4(_1066, 1.0f));
    float4 _656 = _883;
    float4 _1075 = _883;
    float4 _1076;
    if (draw_shadow.z == 3.0f)
    {
        float4x4 _657;
        if (draw_attributes.w > 0.0f)
        {
            _657 = mul(draw_previousModel, _652);
        }
        else
        {
            _657 = draw_previousModel;
        }
        _1076 = mul(draw_previousViewProjection, float4(mul(_657, _664).xyz, 1.0f));
    }
    else
    {
        _1076 = _656;
    }
    bool _658;
    if (draw_outline.x > 0.0f)
    {
        _658 = draw_attributes.y > 0.0f;
    }
    else
    {
        _658 = false;
    }
    if (_658)
    {
        _658 = _656.w > 0.0f;
    }
    else
    {
        _658 = false;
    }
    if (_658)
    {
        float4 _936 = mul(draw_viewProjection, float4(_1067, 0.0f));
        float2 _948 = ((_936.xy * _656.w) - (_656.xy * _936.w)) / draw_outline.yz;
        float _949 = length(_948);
        if (_949 > 9.9999999600419720025001879548654e-13f)
        {
            float _659;
            if (draw_outline.w > 0.0f)
            {
                _659 = min(_656.w, draw_outline.w);
            }
            else
            {
                _659 = _656.w;
            }
            float2 _981 = _656.xy + (((((_948 / _949.xx) * draw_outline.x) * length(_1129)) * draw_outline.yz) * _659);
            float4 _1159 = _656;
            _1159.x = _981.x;
            _1159.y = _981.y;
            _656 = _1159;
        }
    }
    gl_Position = _656;
    entryPointParam_mesh3dVertex_worldPosition = _1066;
    entryPointParam_mesh3dVertex_worldNormal = _1067;
    entryPointParam_mesh3dVertex_texcoord = _1068;
    entryPointParam_mesh3dVertex_vertexColor = _1069;
    entryPointParam_mesh3dVertex_objectPosition = _1070;
    entryPointParam_mesh3dVertex_texcoord1 = _1071;
    entryPointParam_mesh3dVertex_texcoord2 = _1072;
    entryPointParam_mesh3dVertex_texcoord3 = _1073;
    entryPointParam_mesh3dVertex_worldTangent = _1074;
    entryPointParam_mesh3dVertex_currClip = _1075;
    entryPointParam_mesh3dVertex_prevClip = _1076;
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
    input_tangent = stage_input.input_tangent;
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
    stage_output.entryPointParam_mesh3dVertex_worldTangent = entryPointParam_mesh3dVertex_worldTangent;
    stage_output.entryPointParam_mesh3dVertex_currClip = entryPointParam_mesh3dVertex_currClip;
    stage_output.entryPointParam_mesh3dVertex_prevClip = entryPointParam_mesh3dVertex_prevClip;
    return stage_output;
}
