// Virtual Shadow Map (VSM) GPU page-demand marking compute shader (G13).
// Reconstructs world position from the camera depth buffer, selects the
// virtual shadow clipmap level, and marks the touched 128x128 virtual page
// in `pageDemand` for physical tile allocation.

struct VsmPageParams {
    float4x4 inverseViewProjection;
    float4x4 lightViewProjection;
    float4 cameraPos; // xyz = eye, w = baseClipmapExtent
    uint4 pageMeta;   // x = width, y = height, z = pagesPerSide, w = clipmapLevels
};

[[vk::binding(0, 0)]] ConstantBuffer<VsmPageParams> params;
[[vk::binding(1, 0)]] Sampler2D depthImage;
[[vk::binding(2, 0)]] RWStructuredBuffer<uint> pageDemand;

[shader("compute")]
[numthreads(8, 8, 1)]
void vsmMarkPagesMain(uint3 tid : SV_DispatchThreadID) {
    uint width = params.pageMeta.x;
    uint height = params.pageMeta.y;
    if (tid.x >= width || tid.y >= height) return;

    float depth = depthImage.Load(int3(int(tid.x), int(tid.y), 0)).r;
    if (depth >= 0.9999) return;

    float2 uv = (float2(tid.xy) + 0.5) / float2(float(width), float(height));
    float2 ndc = float2(uv.x * 2.0 - 1.0, 1.0 - uv.y * 2.0);
    float4 worldH = mul(params.inverseViewProjection, float4(ndc, depth, 1.0));
    float3 worldPos = worldH.xyz / max(abs(worldH.w), 1e-6);

    float dist = length(worldPos - params.cameraPos.xyz);
    float baseExtent = max(params.cameraPos.w, 1.0);
    uint maxLevel = max(params.pageMeta.w, 1) - 1;
    uint level = uint(clamp(floor(log2(max(dist / baseExtent, 1.0))), 0.0, float(maxLevel)));

    float4 lightClip = mul(params.lightViewProjection, float4(worldPos, 1.0));
    if (abs(lightClip.w) <= 1e-6) return;
    float2 lightUV = (lightClip.xy / lightClip.w) * 0.5 + 0.5;
    if (lightUV.x < 0.0 || lightUV.x >= 1.0 || lightUV.y < 0.0 || lightUV.y >= 1.0) return;

    uint pagesPerSide = max(params.pageMeta.z, 1);
    uint pageX = min(uint(lightUV.x * float(pagesPerSide)), pagesPerSide - 1);
    uint pageY = min(uint(lightUV.y * float(pagesPerSide)), pagesPerSide - 1);
    uint pageIndex = (level * pagesPerSide + pageY) * pagesPerSide + pageX;
    uint oldVal;
    InterlockedOr(pageDemand[pageIndex], 1, oldVal);
}
