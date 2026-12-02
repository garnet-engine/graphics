// Helpers for full-screen passes that read a 3D frame's depth: the
// full-screen triangle, clamped texel reads and world-position
// reconstruction.
//
// Screen-space conventions: q is a pixel's integer coordinate, pixel the size
// of one pixel in [0, 1], and flipY maps framebuffer rows to NDC (1 when rows
// grow upwards, as in OpenGL; -1 on Metal and Vulkan). Depths are in [0, 1]
// (the view-projection's z / w), and 1 is the cleared far plane.
module screen;

// The clip-space corner of a full-screen triangle for vertex *id* (0 to 2).
public float4 screenTriangle(uint id) {
    float2 corner = float2(float((id << 1) & 2), float(id & 2));
    return float4(corner * 2.0 - 1.0, 0.0, 1.0);
}

// The red channel of *image* at pixel q, clamped to its edges.
public float texelAt(Sampler2D image, float2 q) {
    uint width, height;
    image.GetDimensions(width, height);
    int2 limit = int2(width, height) - 1;
    return image.Load(int3(clamp(int2(q), int2(0), limit), 0)).r;
}

// The world position of pixel q at *depth*.
public float3 screenWorld(float depth, float2 q, float4x4 inverseViewProjection, float2 pixel, float flipY) {
    float2 ndc = (q + 0.5) * pixel * 2.0 - 1.0;
    ndc.y *= flipY;
    float4 world = mul(inverseViewProjection, float4(ndc, depth, 1.0));
    return world.xyz / world.w;
}
