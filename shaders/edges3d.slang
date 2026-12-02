// Screen-space ink lines from a 3D frame's depth (`Graphics::Edges3D`): a
// full-screen triangle that reads the opaque draws' depth and blends
// premultiplied ink over the color target.
//
// Bindings (descriptor set 0; Metal buffer, texture and sampler indices and
// OpenGL texture units and uniform-block bindings equal these):
//   0 opaque depth, 1 EdgeUniforms.
import garnet.screen;

struct EdgeUniforms {
    float4x4 inverseViewProjection;
    float4 eye;      // w: relative depth step for contours
    float4 settings; // crease radius, contour radius, cos crease angle, fade distance
    float4 color;    // premultiplied
    float4 pixel;    // xy: one pixel in [0, 1]; z: flipY
};

[[vk::binding(0, 0)]] Sampler2D depthImage;
[[vk::binding(1, 0)]] ConstantBuffer<EdgeUniforms> edges;

[shader("vertex")]
float4 edgesVertex(uint id : SV_VulkanVertexID) : SV_Position {
    return screenTriangle(id);
}

float depthAt(float2 q) {
    return texelAt(depthImage, q);
}

float3 edgeWorld(float depth, float2 q) {
    return screenWorld(depth, q, edges.inverseViewProjection, edges.pixel.xy, edges.pixel.z);
}

// Line coverage at pixel q (0 or 1, faded with distance). crease and contour
// hold the depths at -x, +x, -y, +y: crease at settings.x pixels away,
// contour at settings.y pixels away.
//
// Contours mark only the far side of a depth step (an arm over a body, a jaw
// over a neck), so a line hugs the nearer surface's edge like a silhouette.
// Creases mark where the surface folds by more than the crease angle along a
// screen axis: points on one plane along a screen line are collinear in world
// space, so the turn between the two half-steps measures the fold.
float edgeLine(float2 q, float depth, float4 crease, float4 contour) {
    float4 eye = edges.eye;
    float4 settings = edges.settings;
    float3 b = edgeWorld(depth, q);
    float db = distance(b, eye.xyz);
    float line = 0.0;
    float nearest = db;
    for (int i = 0; i < 4; i++) {
        float2 dir = i == 0 ? float2(-1.0, 0.0) : (i == 1 ? float2(1.0, 0.0) : (i == 2 ? float2(0.0, -1.0) : float2(0.0, 1.0)));
        float dn = contour[i];
        float dm = contour[i ^ 1];
        if (dn >= depth) continue;
        float3 n = edgeWorld(dn, q + dir * settings.y);
        float3 predicted = dm < 1.0 && depth < 1.0 ? 2.0 * b - edgeWorld(dm, q - dir * settings.y) : b;
        float dnear = distance(n, eye.xyz);
        if (dnear < distance(predicted, eye.xyz) - eye.w * db && dnear < db * (1.0 - eye.w)) {
            line = 1.0;
            nearest = min(nearest, dnear);
        }
    }
    if (depth < 1.0) {
        for (int j = 0; j < 2; j++) {
            float da = crease[2 * j];
            float dc = crease[2 * j + 1];
            if (da >= 1.0 || dc >= 1.0) continue;
            float2 dir = j == 0 ? float2(1.0, 0.0) : float2(0.0, 1.0);
            float3 t1 = b - edgeWorld(da, q - dir * settings.x);
            float3 t2 = edgeWorld(dc, q + dir * settings.x) - b;
            float l1 = length(t1);
            float l2 = length(t2);
            // A step much longer than its partner is a depth jump, left to contours.
            if (max(l1, l2) < 6.0 * min(l1, l2) && dot(t1, t2) < settings.z * l1 * l2) line = 1.0;
        }
    }
    float fade = settings.w > 0.0 ? 1.0 - smoothstep(0.6 * settings.w, settings.w, nearest) : 1.0;
    return line * fade;
}

[shader("fragment")]
float4 edgesFragment(float4 position : SV_Position) : SV_Target {
    float2 q = floor(position.xy);
    float2 x = float2(1.0, 0.0);
    float2 y = float2(0.0, 1.0);
    float c = edges.settings.x;
    float d = edges.settings.y;
    float4 crease = float4(depthAt(q - x * c), depthAt(q + x * c), depthAt(q - y * c), depthAt(q + y * c));
    float4 contour = float4(depthAt(q - x * d), depthAt(q + x * d), depthAt(q - y * d), depthAt(q + y * d));
    float line = edgeLine(q, depthAt(q), crease, contour);
    if (line <= 0.0) discard;
    return edges.color * line;
}
