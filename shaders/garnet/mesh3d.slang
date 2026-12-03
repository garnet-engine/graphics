// The interface every 3D mesh program shares: the per-draw `Draw3D` block,
// the textures bound beside it, the vertex inputs, the varyings and the vertex
// stage. Fragment programs (the built-in `mesh3dFragment` and each material)
// import this module and pair with `mesh3dVertex`.
//
// Bindings (descriptor set 0; Metal buffer, texture and sampler indices and
// OpenGL uniform-block bindings and texture units equal these):
//   0 base texture, 1 shadow atlas, 2 Draw3D, 3-6 physical maps,
//   7 specular environment, 8 opaque scene depth, 9 material parameters.
//
// Screen-space conventions are the same on every backend: `ddyUp` is the
// derivative toward the top of the rendered image, and every texture that a
// renderer stores with its rows bottom-up says so in `Draw3D.options` or
// `Draw3D.mapFlags`.
//
// Shadow atlases and depth images have a single level: read them with
// `SampleLevel(uv, 0.0)`. Their filter loops vary per pixel, where implicit
// derivatives are undefined and Direct3D's compiler rejects them.
module mesh3d;

__exported import garnet.physical;
__exported import garnet.attributes;

// Per-draw state (std140).
public struct Draw3D {
    public float4x4 viewProjection;
    public float4x4 models[32];
    public float4 tint;
    // x = alpha mode (0 opaque, 1 cutout, 2 blend, 3 additive), y = cutoff, z = unlit.
    public float4 material;
    // x = has UV, y = has normal, z = premultiplied base texture, w = skinned.
    public float4 attributes;
    public float4 uvU;
    public float4 uvV;
    public float4 environment[23];
    // x = has vertex colors, y = base texture rows bottom-up, z = shadow atlas rows bottom-up.
    public float4 options;
    public float4x4 shadowView;
    // x = bias, y = strength, z = output (0 color, 1 depth, 2 flat tint), w = shadow mode.
    public float4 shadow;
    public float4x4 joints[128];
    // x = physical, y = metallic, z = roughness, w = normal scale.
    public float4 physical;
    // rgb = emission, w = occlusion strength.
    public float4 emission;
    // One per physical map: 0 = absent, 1 = rows top-down, -1 = rows bottom-up.
    public float4 mapFlags;
    public float4 diffuseProbe[6];
    public float4 spotCones[8];
    public float4 boundShadow[48];
    // Screen-space outline shells: x = width in target pixels, yz = one pixel
    // in NDC, w = view distance beyond which the width thins (0 = never).
    public float4 outline;
    public float4 clipPlane;
    public float4x4 inverseViewProjection;
    // xy = 1 / target size, z = soft depth distance, w = NDC y sign of window coordinates.
    public float4 sceneDepthParams;
    public float4 cascadeShadow[15];
    // [0] = (time, wind.x, wind.z, wind strength), [1] = (interactor.xyz, radius).
    public float4 sceneEnv[2];
};

[[vk::binding(0, 0)]] public Sampler2D base;
[[vk::binding(1, 0)]] public Sampler2D shadowImage;
[[vk::binding(2, 0)]] public ConstantBuffer<Draw3D> draw;
[[vk::binding(3, 0)]] public Sampler2D metallicRoughnessMap;
[[vk::binding(4, 0)]] public Sampler2D normalMap;
[[vk::binding(5, 0)]] public Sampler2D occlusionMap;
[[vk::binding(6, 0)]] public Sampler2D emissiveMap;
[[vk::binding(7, 0)]] public Sampler2D specularImage;
[[vk::binding(8, 0)]] public Sampler2D sceneDepthImage;

public struct VertexInput {
    [[vk::location(0)]] public float3 position : POSITION;
    [[vk::location(1)]] public float2 uv : TEXCOORD0;
    [[vk::location(2)]] public float3 normal : NORMAL;
    [[vk::location(3)]] public float4 jointIndices : BLENDINDICES;
    [[vk::location(4)]] public float4 jointWeights : BLENDWEIGHT;
    [[vk::location(5)]] public float4 color : COLOR;
};

public struct Varyings {
    public float4 position : SV_Position;
    [[vk::location(0)]] public float3 worldPosition : WORLDPOSITION;
    [[vk::location(1)]] public float3 worldNormal : WORLDNORMAL;
    [[vk::location(2)]] public float2 texcoord : TEXCOORD0;
    [[vk::location(3)]] public float4 vertexColor : COLOR;
    // The vertex position in the mesh's own space, before skinning and the
    // model transform, for patterns that stay fixed to an object.
    [[vk::location(4)]] public float3 objectPosition : OBJECTPOSITION;
};

public float2 textureExtent(Sampler2D image) {
    uint width, height;
    image.GetDimensions(width, height);
    return float2(width, height);
}

// The screen-space derivative of *value* toward the top of the rendered image.
public float ddyUp(float value) {
#if GARNET_GL
    return ddy(value);
#else
    return -ddy(value);
#endif
}

public float2 ddyUp(float2 value) {
#if GARNET_GL
    return ddy(value);
#else
    return -ddy(value);
#endif
}

public float3 ddyUp(float3 value) {
#if GARNET_GL
    return ddy(value);
#else
    return -ddy(value);
#endif
}

// A viewer-facing normal of the triangle through *worldPosition*.
public float3 flatNormal(float3 worldPosition) {
    return normalize(cross(ddx(worldPosition), ddyUp(worldPosition)));
}

// The texture coordinate of an image-space *uv* (v down) in a texture whose
// rows are stored bottom-up when *flag* is negative.
public float2 orientedUV(float2 uv, float flag) {
    return flag < 0.0 ? float2(uv.x, 1.0 - uv.y) : uv;
}

// The shadow-atlas coordinate of a shadow-view NDC position.
public float2 shadowAtlasUV(float2 ndc) {
    float2 uv = ndc * float2(0.5, -0.5) + 0.5;
    return draw.options.z > 0.0 ? float2(uv.x, 1.0 - uv.y) : uv;
}

// The vertex stage of every 3D mesh program: instancing, skinning, normals by
// cofactor, vertex colors and screen-space outline shells.
public Varyings meshVertex(VertexInput input, uint instance) {
    Varyings output;
    float4 point = float4(input.position, 1.0);
    float4x4 model = draw.models[instance];
    if (draw.attributes.w > 0.0) {
        int4 i = int4(input.jointIndices);
        float4 w = input.jointWeights;
        model = mul(model, draw.joints[i.x] * w.x + draw.joints[i.y] * w.y +
                           draw.joints[i.z] * w.z + draw.joints[i.w] * w.w);
    }
    output.worldPosition = mul(model, point).xyz;
    float3 b0 = column(model, 0).xyz, b1 = column(model, 1).xyz, b2 = column(model, 2).xyz;
    float3x3 cofactor = fromColumns(cross(b1, b2), cross(b2, b0), cross(b0, b1));
    output.worldNormal = draw.attributes.y > 0.0
        ? signOf(dot(b0, cross(b1, b2))) * mul(cofactor, input.normal)
        : float3(0.0);
    output.texcoord = draw.attributes.x > 0.0 ? input.uv : float2(0.0);
    output.vertexColor = draw.options.x > 0.0 ? input.color : float4(1.0);
    output.objectPosition = input.position;
    float4 clip = mul(draw.viewProjection, float4(output.worldPosition, 1.0));
    // Push outline shells across the screen along the projected normal by a
    // constant pixel width, scaled by the object-space normal's length.
    if (draw.outline.x > 0.0 && draw.attributes.y > 0.0 && clip.w > 0.0) {
        float4 along = mul(draw.viewProjection, float4(output.worldNormal, 0.0));
        float2 screen = (along.xy * clip.w - clip.xy * along.w) / draw.outline.yz;
        float extent = length(screen);
        if (extent > 1e-12)
            clip.xy += screen / extent * draw.outline.x * length(input.normal) * draw.outline.yz *
                (draw.outline.w > 0.0 ? min(clip.w, draw.outline.w) : clip.w);
    }
#if GARNET_VULKAN
    // Vulkan's window y runs down the image.
    clip.y = -clip.y;
#endif
    output.position = clip;
    return output;
}
