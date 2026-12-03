#version 430
layout(local_size_x = 64, local_size_y = 1, local_size_z = 1) in;

struct _Array_std140_vector_float_4_6
{
    vec4 data[6];
};

struct MeshletCluster_std430
{
    vec4 boundSphere;
    vec4 coneAxisCut;
    vec4 coneApexErr;
    uvec4 meshMeta;
};

layout(binding = 0, std140) uniform garnet_block0
{
    _Array_std140_vector_float_4_6 frustumPlanes;
    vec4 cameraPosError;
    vec4 viewportMeta;
} params;

layout(binding = 1, std430) readonly buffer StructuredBuffer
{
    MeshletCluster_std430 _member0[];
} clusters;

layout(binding = 3, std430) buffer RWStructuredBuffer
{
    uint _member0[];
} visibleCounter;

layout(binding = 2, std430) buffer visibleIndices
{
    uint _member0[];
} visibleIndices_1;

void main()
{
    bool _224 = false;
    do
    {
        if (gl_GlobalInvocationID.x >= uint(params.viewportMeta.y + 0.5))
        {
            break;
        }
        vec4 _282 = clusters._member0[gl_GlobalInvocationID.x].coneAxisCut;
        vec4 _283 = clusters._member0[gl_GlobalInvocationID.x].coneApexErr;
        uvec4 _284 = clusters._member0[gl_GlobalInvocationID.x].meshMeta;
        _224 = false;
        bool _225;
        do
        {
            int _226 = 0;
            for (;;)
            {
                if (!(_226 < 6))
                {
                    break;
                }
                if ((dot(params.frustumPlanes.data[_226].xyz, clusters._member0[gl_GlobalInvocationID.x].boundSphere.xyz) + params.frustumPlanes.data[_226].w) < (-clusters._member0[gl_GlobalInvocationID.x].boundSphere.w))
                {
                    _224 = true;
                    _225 = false;
                    break;
                }
                _226++;
                continue;
            }
            if (_224)
            {
                break;
            }
            _224 = true;
            _225 = true;
            break;
        } while(false);
        if (!_225)
        {
            break;
        }
        bool _262;
        do
        {
            if (_282.w >= 1.0)
            {
                _262 = false;
                break;
            }
            vec3 _269 = params.cameraPosError.xyz - _283.xyz;
            float _270 = length(_269);
            if (_270 <= 9.9999997473787516355514526367188e-06)
            {
                _262 = false;
                break;
            }
            _262 = dot(_269 / vec3(_270), _282.xyz) < (-_282.w);
            break;
        } while(false);
        if (_262)
        {
            break;
        }
        bool _14;
        if (((_283.w * params.viewportMeta.x) / max(length(clusters._member0[gl_GlobalInvocationID.x].boundSphere.xyz - params.cameraPosError.xyz) - clusters._member0[gl_GlobalInvocationID.x].boundSphere.w, 0.0500000007450580596923828125)) > params.cameraPosError.w)
        {
            _14 = _284.w > 0u;
        }
        else
        {
            _14 = false;
        }
        if (_14)
        {
            break;
        }
        uint slot = atomicAdd(visibleCounter._member0[0], 1u);
        visibleIndices_1._member0[slot] = gl_GlobalInvocationID.x;
        break;
    } while(false);
}

