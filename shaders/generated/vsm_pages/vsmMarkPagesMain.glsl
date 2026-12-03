#version 430
layout(local_size_x = 8, local_size_y = 8, local_size_z = 1) in;

layout(binding = 0, std140) uniform garnet_block0
{
    layout(row_major) mat4 inverseViewProjection;
    layout(row_major) mat4 lightViewProjection;
    vec4 cameraPos;
    uvec4 pageMeta;
} params;

layout(binding = 2, std430) buffer RWStructuredBuffer
{
    uint _member0[];
} pageDemand;

layout(binding = 1) uniform sampler2D garnet_sampler1;

mat4 spvWorkaroundRowMajor(mat4 wrap) { return wrap; }

void main()
{
    do
    {
        bool _7;
        if (gl_GlobalInvocationID.x >= params.pageMeta.x)
        {
            _7 = true;
        }
        else
        {
            _7 = gl_GlobalInvocationID.y >= params.pageMeta.y;
        }
        if (_7)
        {
            break;
        }
        vec4 _sampled = texelFetch(garnet_sampler1, ivec2(int(gl_GlobalInvocationID.x), int(gl_GlobalInvocationID.y)), 0);
        float depth = _sampled.x;
        if (depth >= 0.99989998340606689453125)
        {
            break;
        }
        vec2 uv = (vec2(gl_GlobalInvocationID.xy) + vec2(0.5)) / vec2(float(params.pageMeta.x), float(params.pageMeta.y));
        vec4 _109 = vec4(vec2((uv.x * 2.0) - 1.0, 1.0 - (uv.y * 2.0)), depth, 1.0) * spvWorkaroundRowMajor(params.inverseViewProjection);
        vec3 worldPos = _109.xyz / vec3(max(abs(_109.w), 9.9999999747524270787835121154785e-07));
        vec4 _146 = vec4(worldPos, 1.0) * spvWorkaroundRowMajor(params.lightViewProjection);
        float _147 = _146.w;
        if (abs(_147) <= 9.9999999747524270787835121154785e-07)
        {
            break;
        }
        vec2 lightUV = ((_146.xy / vec2(_147)) * 0.5) + vec2(0.5);
        float _158 = lightUV.x;
        if (_158 < 0.0)
        {
            _7 = true;
        }
        else
        {
            _7 = _158 >= 1.0;
        }
        if (_7)
        {
            _7 = true;
        }
        else
        {
            _7 = lightUV.y < 0.0;
        }
        if (_7)
        {
            _7 = true;
        }
        else
        {
            _7 = lightUV.y >= 1.0;
        }
        if (_7)
        {
            break;
        }
        uint _187 = max(params.pageMeta.z, 1u);
        float _188 = float(_187);
        uint _191 = _187 - 1u;
        uint _208 = atomicOr(pageDemand._member0[(((uint(clamp(floor(log2(max(length(worldPos - params.cameraPos.xyz) / max(params.cameraPos.w, 1.0), 1.0))), 0.0, float(max(params.pageMeta.w, 1u) - 1u))) * _187) + min(uint(lightUV.y * _188), _191)) * _187) + min(uint(_158 * _188), _191)], 1u);
        break;
    } while(false);
}

