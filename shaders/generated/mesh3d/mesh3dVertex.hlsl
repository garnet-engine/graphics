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

static float _1655;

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
    uint _41 = uint(gl_InstanceIndex);
    float2 _1620 = input_uv;
    float4 _1622 = input_jointIndices;
    float4 _1623 = input_jointWeights;
    float4 _1624 = input_color;
    float2 _1625 = input_uv1;
    float2 _1626 = input_uv2;
    float2 _1627 = input_uv3;
    float4 _1628 = input_tangent;
    int _968 = int(draw_morphParams.x + 0.5f);
    bool _942;
    float3 _943;
    float3 _944;
    float3 _945;
    if (_968 > 0)
    {
        int _975 = max(int(draw_morphParams.y + 0.5f), 1);
        int _980 = max(int(draw_morphParams.z + 0.5f), 1);
        int _985 = max(int(draw_morphParams.w + 0.5f), 1);
        int _987 = gl_VertexIndex - _975 * (gl_VertexIndex / _975);
        int _988 = gl_VertexIndex / _975;
        bool _992 = draw_clusterParams.w > 0.5f;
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
                        _1416 = draw_morphWeights.data[0].x;
                        break;
                    }
                    if (_946 == 1)
                    {
                        _1416 = draw_morphWeights.data[0].y;
                        break;
                    }
                    if (_946 == 2)
                    {
                        _1416 = draw_morphWeights.data[0].z;
                        break;
                    }
                    if (_946 == 3)
                    {
                        _1416 = draw_morphWeights.data[0].w;
                        break;
                    }
                    if (_946 == 4)
                    {
                        _1416 = draw_morphWeights.data[1].x;
                        break;
                    }
                    if (_946 == 5)
                    {
                        _1416 = draw_morphWeights.data[1].y;
                        break;
                    }
                    if (_946 == 6)
                    {
                        _1416 = draw_morphWeights.data[1].z;
                        break;
                    }
                    _1416 = draw_morphWeights.data[1].w;
                    break;
                } while(false);
                if (abs(_1416) < 9.9999999747524270787835121154785e-07f)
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
                float4 _1024 = morphTargetsImage.Load(int3(int2(_987, _947), 0));
                if (draw_attributes.y > 0.0f)
                {
                    _948 = _1024.w > 0.5f;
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
                    _945 = _944 + (morphTargetsImage.Load(int3(int2(_987, _950), 0)).xyz * _1416);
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
            _942 = dot(_944, _944) > 9.9999999600419720025001879548654e-13f;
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
    float4 _1090 = float4(_943, 1.0f);
    float4x4 _951;
    float4x4 _952;
    if (draw_attributes.w > 0.0f)
    {
        int4 _1102 = int4(_1622);
        int _1106 = _1102.x;
        int _1120 = _1102.y;
        int _1146 = _1102.z;
        int _1172 = _1102.w;
        float4x4 _1197 = float4x4((((draw_joints.data[_1106][0] * _1623.x) + (draw_joints.data[_1120][0] * _1623.y)) + (draw_joints.data[_1146][0] * _1623.z)) + (draw_joints.data[_1172][0] * _1623.w), (((draw_joints.data[_1106][1] * _1623.x) + (draw_joints.data[_1120][1] * _1623.y)) + (draw_joints.data[_1146][1] * _1623.z)) + (draw_joints.data[_1172][1] * _1623.w), (((draw_joints.data[_1106][2] * _1623.x) + (draw_joints.data[_1120][2] * _1623.y)) + (draw_joints.data[_1146][2] * _1623.z)) + (draw_joints.data[_1172][2] * _1623.w), (((draw_joints.data[_1106][3] * _1623.x) + (draw_joints.data[_1120][3] * _1623.y)) + (draw_joints.data[_1146][3] * _1623.z)) + (draw_joints.data[_1172][3] * _1623.w));
        _951 = mul(draw_models.data[_41], _1197);
        _952 = _1197;
    }
    else
    {
        _951 = draw_models.data[_41];
        _952 = float4x4(float4(1.0f, 0.0f, 0.0f, 0.0f), float4(0.0f, 1.0f, 0.0f, 0.0f), float4(0.0f, 0.0f, 1.0f, 0.0f), float4(0.0f, 0.0f, 0.0f, 1.0f));
    }
    float3 _1558 = mul(_951, _1090).xyz;
    float3 _1207 = float4(_951[0].x, _951[1].x, _951[2].x, _1655).xyz;
    float3 _1210 = float4(_951[0].y, _951[1].y, _951[2].y, _1655).xyz;
    float3 _1213 = float4(_951[0].z, _951[1].z, _951[2].z, _1655).xyz;
    float3 _1214 = cross(_1210, _1213);
    if (draw_attributes.y > 0.0f)
    {
        float _1223 = dot(_1207, _1214);
        float _1545;
        if (_1223 > 0.0f)
        {
            _1545 = 1.0f;
        }
        else
        {
            if (_1223 < 0.0f)
            {
                _1545 = -1.0f;
            }
            else
            {
                _1545 = 0.0f;
            }
        }
        _944 = mul(transpose(float3x3(_1214, cross(_1213, _1207), cross(_1207, _1210))), _945) * _1545;
    }
    else
    {
        _944 = 0.0f.xxx;
    }
    float3 _1559 = _944;
    float4 _1566;
    if (draw_probeGrid.w > 0.5f)
    {
        _1566 = float4(mul(_951, float4(_1628.xyz, 0.0f)).xyz, _1628.w);
    }
    else
    {
        _1566 = float4(0.0f, 0.0f, 0.0f, 1.0f);
    }
    float2 _953;
    if (draw_attributes.x > 0.0f)
    {
        _953 = _1620;
    }
    else
    {
        _953 = 0.0f.xx;
    }
    float2 _1560 = _953;
    if (draw_attributes.x > 1.5f)
    {
        _953 = _1625;
    }
    else
    {
        _953 = _1560;
    }
    float2 _1563 = _953;
    if (draw_attributes.x > 2.5f)
    {
        _953 = _1626;
    }
    else
    {
        _953 = _1560;
    }
    float2 _1564 = _953;
    if (draw_attributes.x > 3.5f)
    {
        _953 = _1627;
    }
    else
    {
        _953 = _1560;
    }
    float2 _1565 = _953;
    float4 _954;
    if (draw_options.x > 0.0f)
    {
        _954 = _1624;
    }
    else
    {
        _954 = 1.0f.xxxx;
    }
    float4 _1561 = _954;
    float3 _1562 = _943;
    float4 _1309 = mul(draw_viewProjection, float4(_1558, 1.0f));
    float4 _955 = _1309;
    float4 _1567 = _1309;
    float4 _1568;
    if (draw_shadow.z == 3.0f)
    {
        float4x4 _956;
        if (draw_attributes.w > 0.0f)
        {
            _956 = mul(draw_previousModel, _952);
        }
        else
        {
            _956 = draw_previousModel;
        }
        _1568 = mul(draw_previousViewProjection, float4(mul(_956, _1090).xyz, 1.0f));
    }
    else
    {
        _1568 = _955;
    }
    if (draw_outline.x > 0.0f)
    {
        _942 = draw_attributes.y > 0.0f;
    }
    else
    {
        _942 = false;
    }
    if (_942)
    {
        _942 = _955.w > 0.0f;
    }
    else
    {
        _942 = false;
    }
    if (_942)
    {
        float4 _1362 = mul(draw_viewProjection, float4(_1559, 0.0f));
        float2 _1374 = ((_1362.xy * _955.w) - (_955.xy * _1362.w)) / draw_outline.yz;
        float _1375 = length(_1374);
        if (_1375 > 9.9999999600419720025001879548654e-13f)
        {
            float _957;
            if (draw_outline.w > 0.0f)
            {
                _957 = min(_955.w, draw_outline.w);
            }
            else
            {
                _957 = _955.w;
            }
            float2 _1405 = _955.xy + (((((_1374 / _1375.xx) * draw_outline.x) * length(input_normal)) * draw_outline.yz) * _957);
            float4 _1651 = _955;
            _1651.x = _1405.x;
            _1651.y = _1405.y;
            _955 = _1651;
        }
    }
    gl_Position = _955;
    entryPointParam_mesh3dVertex_worldPosition = _1558;
    entryPointParam_mesh3dVertex_worldNormal = _1559;
    entryPointParam_mesh3dVertex_texcoord = _1560;
    entryPointParam_mesh3dVertex_vertexColor = _1561;
    entryPointParam_mesh3dVertex_objectPosition = _1562;
    entryPointParam_mesh3dVertex_texcoord1 = _1563;
    entryPointParam_mesh3dVertex_texcoord2 = _1564;
    entryPointParam_mesh3dVertex_texcoord3 = _1565;
    entryPointParam_mesh3dVertex_worldTangent = _1566;
    entryPointParam_mesh3dVertex_currClip = _1567;
    entryPointParam_mesh3dVertex_prevClip = _1568;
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
