// Screen-space ink lines from a 3D frame's depth (Graphics::Edges3D), shared
// by the OpenGL, Metal and Vulkan renderers. Pure functions only: each
// backend fetches the depths and calls garnetEdgeLine.
//
// q is the pixel's integer coordinate and pixel the size of one pixel in
// [0, 1]; flipY maps framebuffer rows to NDC (1 when rows grow upwards).
// Depths are in [0, 1] (the view-projection's z / w); 1 is the cleared far plane.
vec3 garnetEdgeWorld(float depth, vec2 q, mat4 inverseViewProjection, vec2 pixel, float flipY) {
    vec2 ndc = (q + 0.5) * pixel * 2.0 - 1.0;
    ndc.y *= flipY;
    vec4 world = inverseViewProjection * vec4(ndc, depth, 1.0);
    return world.xyz / world.w;
}

// Line coverage at pixel q (0 or 1, faded with distance).
// crease and contour hold the depths at -x, +x, -y, +y: crease at
// settings.x pixels away, contour at settings.y pixels away. settings.z is
// the cosine of the crease angle and settings.w the fade distance (0 never
// fades); eye.w is the relative depth step that makes a contour.
//
// Contours mark only the far side of a depth step (an arm over a body, a jaw
// over a neck), so a line hugs the nearer surface's edge like a silhouette.
// Creases mark where the surface folds by more than the crease angle along a
// screen axis: points on one plane along a screen line are collinear in world
// space, so the turn between the two half-steps measures the fold.
float garnetEdgeLine(vec2 q, float depth, vec4 crease, vec4 contour, mat4 inverseViewProjection, vec4 eye,
                     vec2 pixel, float flipY, vec4 settings) {
    vec3 b = garnetEdgeWorld(depth, q, inverseViewProjection, pixel, flipY);
    float db = distance(b, eye.xyz);
    float line = 0.0;
    float nearest = db;
    for (int i = 0; i < 4; i++) {
        vec2 dir = i == 0 ? vec2(-1.0, 0.0) : (i == 1 ? vec2(1.0, 0.0) : (i == 2 ? vec2(0.0, -1.0) : vec2(0.0, 1.0)));
        float dn = contour[i];
        float dm = contour[i ^ 1];
        if (dn >= depth) continue;
        vec3 n = garnetEdgeWorld(dn, q + dir * settings.y, inverseViewProjection, pixel, flipY);
        vec3 predicted = dm < 1.0 && depth < 1.0
            ? 2.0 * b - garnetEdgeWorld(dm, q - dir * settings.y, inverseViewProjection, pixel, flipY) : b;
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
            vec2 dir = j == 0 ? vec2(1.0, 0.0) : vec2(0.0, 1.0);
            vec3 t1 = b - garnetEdgeWorld(da, q - dir * settings.x, inverseViewProjection, pixel, flipY);
            vec3 t2 = garnetEdgeWorld(dc, q + dir * settings.x, inverseViewProjection, pixel, flipY) - b;
            float l1 = length(t1);
            float l2 = length(t2);
            // A step much longer than its partner is a depth jump, left to contours.
            if (max(l1, l2) < 6.0 * min(l1, l2) && dot(t1, t2) < settings.z * l1 * l2) line = 1.0;
        }
    }
    float fade = settings.w > 0.0 ? 1.0 - smoothstep(0.6 * settings.w, settings.w, nearest) : 1.0;
    return line * fade;
}
