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

static float _1726;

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
    float4 draw_reflectionBoundsMin : packoffset(c781);
    float4 draw_reflectionBoundsMax : packoffset(c782);
    float4 draw_reflectionOrigin : packoffset(c783);
    _Array_std140_vector_float_4_2 draw_morphWeights : packoffset(c784);
    float4 draw_morphParams : packoffset(c786);
    float4 draw_clusterGridParams : packoffset(c787);
    float4 draw_clusterDepthParams : packoffset(c788);
    float4 draw_clusterViewZ : packoffset(c789);
    float4 draw_instanceParams : packoffset(c790);
};

Texture2D<float4> morphTargetsImage : register(t13, space0);
SamplerState _morphTargetsImage_sampler : register(s13, space0);

static float4 gl_Position;
static int gl_VertexIndex;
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
static float4 input_instanceCol0;
static float4 input_instanceCol1;
static float4 input_instanceCol2;
static float4 input_instanceCol3;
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
    float4 input_instanceCol0 : TEXCOORD10;
    float4 input_instanceCol1 : TEXCOORD11;
    float4 input_instanceCol2 : TEXCOORD12;
    float4 input_instanceCol3 : TEXCOORD13;
    uint gl_VertexIndex : SV_VertexID;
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
    float2 _1683 = input_uv;
    float4 _1685 = input_jointIndices;
    float4 _1686 = input_jointWeights;
    float4 _1687 = input_color;
    float2 _1688 = input_uv1;
    float2 _1689 = input_uv2;
    float2 _1690 = input_uv3;
    float4 _1691 = input_tangent;
    float4 _1692 = input_instanceCol0;
    float4 _1693 = input_instanceCol1;
    float4 _1694 = input_instanceCol2;
    float4 _1695 = input_instanceCol3;
    int _1010 = int(draw_morphParams.x + 0.5f);
    bool _984;
    float3 _985;
    float3 _986;
    float3 _987;
    if (_1010 > 0)
    {
        int _1017 = max(int(draw_morphParams.y + 0.5f), 1);
        int _1022 = max(int(draw_morphParams.z + 0.5f), 1);
        int _1027 = max(int(draw_morphParams.w + 0.5f), 1);
        int _1029 = gl_VertexIndex - _1017 * (gl_VertexIndex / _1017);
        int _1030 = gl_VertexIndex / _1017;
        bool _1034 = draw_clusterParams.w > 0.5f;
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
                        _1475 = draw_morphWeights.data[0].x;
                        break;
                    }
                    if (_988 == 1)
                    {
                        _1475 = draw_morphWeights.data[0].y;
                        break;
                    }
                    if (_988 == 2)
                    {
                        _1475 = draw_morphWeights.data[0].z;
                        break;
                    }
                    if (_988 == 3)
                    {
                        _1475 = draw_morphWeights.data[0].w;
                        break;
                    }
                    if (_988 == 4)
                    {
                        _1475 = draw_morphWeights.data[1].x;
                        break;
                    }
                    if (_988 == 5)
                    {
                        _1475 = draw_morphWeights.data[1].y;
                        break;
                    }
                    if (_988 == 6)
                    {
                        _1475 = draw_morphWeights.data[1].z;
                        break;
                    }
                    _1475 = draw_morphWeights.data[1].w;
                    break;
                } while(false);
                if (abs(_1475) < 9.9999999747524270787835121154785e-07f)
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
                float4 _1066 = morphTargetsImage.Load(int3(int2(_1029, _989), 0));
                if (draw_attributes.y > 0.0f)
                {
                    _990 = _1066.w > 0.5f;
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
                    _987 = _986 + (morphTargetsImage.Load(int3(int2(_1029, _992), 0)).xyz * _1475);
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
            _984 = dot(_986, _986) > 9.9999999600419720025001879548654e-13f;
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
    float4 _1132 = float4(_985, 1.0f);
    float4x4 _993;
    if (draw_instanceParams.x > 0.5f)
    {
        _993 = transpose(float4x4(_1692, _1693, _1694, _1695));
    }
    else
    {
        _993 = draw_models.data[uint(gl_InstanceIndex)];
    }
    float4x4 _994;
    if (draw_attributes.w > 0.0f)
    {
        int4 _1160 = int4(_1685);
        int _1164 = _1160.x;
        int _1178 = _1160.y;
        int _1204 = _1160.z;
        int _1230 = _1160.w;
        float4x4 _1255 = float4x4((((draw_joints.data[_1164][0] * _1686.x) + (draw_joints.data[_1178][0] * _1686.y)) + (draw_joints.data[_1204][0] * _1686.z)) + (draw_joints.data[_1230][0] * _1686.w), (((draw_joints.data[_1164][1] * _1686.x) + (draw_joints.data[_1178][1] * _1686.y)) + (draw_joints.data[_1204][1] * _1686.z)) + (draw_joints.data[_1230][1] * _1686.w), (((draw_joints.data[_1164][2] * _1686.x) + (draw_joints.data[_1178][2] * _1686.y)) + (draw_joints.data[_1204][2] * _1686.z)) + (draw_joints.data[_1230][2] * _1686.w), (((draw_joints.data[_1164][3] * _1686.x) + (draw_joints.data[_1178][3] * _1686.y)) + (draw_joints.data[_1204][3] * _1686.z)) + (draw_joints.data[_1230][3] * _1686.w));
        _993 = mul(_993, _1255);
        _994 = _1255;
    }
    else
    {
        _994 = float4x4(float4(1.0f, 0.0f, 0.0f, 0.0f), float4(0.0f, 1.0f, 0.0f, 0.0f), float4(0.0f, 0.0f, 1.0f, 0.0f), float4(0.0f, 0.0f, 0.0f, 1.0f));
    }
    float3 _1621 = mul(_993, _1132).xyz;
    float3 _1266 = float4(_993[0].x, _993[1].x, _993[2].x, _1726).xyz;
    float3 _1269 = float4(_993[0].y, _993[1].y, _993[2].y, _1726).xyz;
    float3 _1272 = float4(_993[0].z, _993[1].z, _993[2].z, _1726).xyz;
    float3 _1273 = cross(_1269, _1272);
    if (draw_attributes.y > 0.0f)
    {
        float _1282 = dot(_1266, _1273);
        float _1608;
        if (_1282 > 0.0f)
        {
            _1608 = 1.0f;
        }
        else
        {
            if (_1282 < 0.0f)
            {
                _1608 = -1.0f;
            }
            else
            {
                _1608 = 0.0f;
            }
        }
        _986 = mul(transpose(float3x3(_1273, cross(_1272, _1266), cross(_1266, _1269))), _987) * _1608;
    }
    else
    {
        _986 = 0.0f.xxx;
    }
    float3 _1622 = _986;
    float4 _1629;
    if (draw_probeGrid.w > 0.5f)
    {
        _1629 = float4(mul(_993, float4(_1691.xyz, 0.0f)).xyz, _1691.w);
    }
    else
    {
        _1629 = float4(0.0f, 0.0f, 0.0f, 1.0f);
    }
    float2 _995;
    if (draw_attributes.x > 0.0f)
    {
        _995 = _1683;
    }
    else
    {
        _995 = 0.0f.xx;
    }
    float2 _1623 = _995;
    if (draw_attributes.x > 1.5f)
    {
        _995 = _1688;
    }
    else
    {
        _995 = _1623;
    }
    float2 _1626 = _995;
    if (draw_attributes.x > 2.5f)
    {
        _995 = _1689;
    }
    else
    {
        _995 = _1623;
    }
    float2 _1627 = _995;
    if (draw_attributes.x > 3.5f)
    {
        _995 = _1690;
    }
    else
    {
        _995 = _1623;
    }
    float2 _1628 = _995;
    float4 _996;
    if (draw_options.x > 0.0f)
    {
        _996 = _1687;
    }
    else
    {
        _996 = 1.0f.xxxx;
    }
    float4 _1624 = _996;
    float3 _1625 = _985;
    float4 _1368 = mul(draw_viewProjection, float4(_1621, 1.0f));
    float4 _997 = _1368;
    float4 _1630 = _1368;
    float4 _1631;
    if (draw_shadow.z == 3.0f)
    {
        float4x4 _998;
        if (draw_attributes.w > 0.0f)
        {
            _998 = mul(draw_previousModel, _994);
        }
        else
        {
            _998 = draw_previousModel;
        }
        _1631 = mul(draw_previousViewProjection, float4(mul(_998, _1132).xyz, 1.0f));
    }
    else
    {
        _1631 = _997;
    }
    if (draw_outline.x > 0.0f)
    {
        _984 = draw_attributes.y > 0.0f;
    }
    else
    {
        _984 = false;
    }
    if (_984)
    {
        _984 = _997.w > 0.0f;
    }
    else
    {
        _984 = false;
    }
    if (_984)
    {
        float4 _1421 = mul(draw_viewProjection, float4(_1622, 0.0f));
        float2 _1433 = ((_1421.xy * _997.w) - (_997.xy * _1421.w)) / draw_outline.yz;
        float _1434 = length(_1433);
        if (_1434 > 9.9999999600419720025001879548654e-13f)
        {
            float _999;
            if (draw_outline.w > 0.0f)
            {
                _999 = min(_997.w, draw_outline.w);
            }
            else
            {
                _999 = _997.w;
            }
            float2 _1464 = _997.xy + (((((_1433 / _1434.xx) * draw_outline.x) * length(input_normal)) * draw_outline.yz) * _999);
            float4 _1722 = _997;
            _1722.x = _1464.x;
            _1722.y = _1464.y;
            _997 = _1722;
        }
    }
    gl_Position = _997;
    entryPointParam_mesh3dVertex_worldPosition = _1621;
    entryPointParam_mesh3dVertex_worldNormal = _1622;
    entryPointParam_mesh3dVertex_texcoord = _1623;
    entryPointParam_mesh3dVertex_vertexColor = _1624;
    entryPointParam_mesh3dVertex_objectPosition = _1625;
    entryPointParam_mesh3dVertex_texcoord1 = _1626;
    entryPointParam_mesh3dVertex_texcoord2 = _1627;
    entryPointParam_mesh3dVertex_texcoord3 = _1628;
    entryPointParam_mesh3dVertex_worldTangent = _1629;
    entryPointParam_mesh3dVertex_currClip = _1630;
    entryPointParam_mesh3dVertex_prevClip = _1631;
}

SPIRV_Cross_Output main(SPIRV_Cross_Input stage_input)
{
    gl_VertexIndex = int(stage_input.gl_VertexIndex);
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
    input_instanceCol0 = stage_input.input_instanceCol0;
    input_instanceCol1 = stage_input.input_instanceCol1;
    input_instanceCol2 = stage_input.input_instanceCol2;
    input_instanceCol3 = stage_input.input_instanceCol3;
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
