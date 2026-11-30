// Scene lighting interface for custom OpenGL / OpenGL ES 3D fragment programs.
// Concatenate Garnet::Graphics::LIGHTING_GLSL after the #version line, declare
// the `worldPosition` and `worldNormal` inputs you need, and call these helpers.
// The renderer binds these uniforms for every custom program it draws.
uniform vec4 environment[23];
uniform vec4 spotCones[8];
uniform sampler2D shadowImage;
uniform mat4 shadowView;
uniform vec4 shadow;
uniform vec4 clipPlane;
uniform highp sampler2D sceneDepthImage;
uniform mat4 inverseViewProjection;
uniform vec4 sceneDepthParams; // xy = 1 / target size, z = softDepth, w = flipY
uniform vec4 cascadeShadow[15];
uniform float boundShadowFlip;
uniform vec4 sceneEnv[2]; // [0] = (time, wind.x, wind.z, windStrength), [1] = (interactor.xyz, radius)

// Elapsed scene time in seconds from Environment3D#time.
float garnetTime() { return sceneEnv[0].x; }
// Wind vector (xz = direction, y = strength) from Environment3D#wind_direction / #wind_strength.
vec4 garnetWind() { return sceneEnv[0]; }
// World-space foliage/fluid interactor position (xyz) and radius (w).
vec4 garnetInteractor() { return sceneEnv[1]; }

// Interleaved gradient noise (Jorge Jimenez) for stable per-pixel filter rotation.
float garnetInterleavedGradientNoise(vec2 screenPos) {
  return fract(52.9829189 * fract(dot(screenPos, vec2(0.06711056, 0.00583715))));
}

// Golden-angle Vogel disk sample for Poisson-like shadow/blur kernels.
vec2 garnetVogelDiskSample(int index, int sampleCount, float phi) {
  float r = sqrt((float(index) + 0.5) / float(sampleCount));
  float theta = float(index) * 2.39996323 + phi;
  return vec2(cos(theta), sin(theta)) * r;
}

// True when `worldPosition` lies on the clipped side of the frame's ClipPlane3D.
bool garnetClipped(vec3 worldPosition) {
  return dot(clipPlane.xyz, worldPosition) + clipPlane.w < 0.0;
}

// Discards fragments on the clipped side of the frame's ClipPlane3D.
void garnetClip(vec3 worldPosition) {
  if (garnetClipped(worldPosition)) discard;
}

// Raw [0, 1] opaque scene depth at `fragCoord` (for blended draws with reads_scene_depth).
float garnetSceneDepth(vec2 fragCoord) {
  ivec2 extent = textureSize(sceneDepthImage, 0);
  return texelFetch(sceneDepthImage, clamp(ivec2(floor(fragCoord)), ivec2(0), extent - 1), 0).r;
}

// World-space distance from `worldPosition` to the opaque surface behind it along the view ray.
float garnetSceneDepthDistance(vec2 fragCoord, vec3 worldPosition) {
  float d = garnetSceneDepth(fragCoord);
  if (d >= 1.0) return 1e6;
  vec2 ndc = fragCoord * sceneDepthParams.xy * 2.0 - 1.0;
  ndc.y *= sceneDepthParams.w;
  vec4 sceneWorld = inverseViewProjection * vec4(ndc, d, 1.0);
  return length(sceneWorld.xyz / sceneWorld.w - worldPosition);
}

// Smooth [0, 1] feather factor for soft particles, shorelines, and volumetric light shafts.
float garnetSoftFade(vec2 fragCoord, vec3 worldPosition, float fadeDistance) {
  if (fadeDistance <= 0.0) return 1.0;
  return smoothstep(0.0, fadeDistance, garnetSceneDepthDistance(fragCoord, worldPosition));
}

// Number of active lights, at most 8.
int garnetLightCount() { return int(environment[0].w); }
// Ambient light color, already scaled.
vec3 garnetAmbient() { return environment[0].rgb; }
// World-space camera position.
vec3 garnetEyePosition() { return environment[2].xyz; }
// True for a directional light.
bool garnetDirectional(int index) { return environment[4 + 2*index].w == 0.0; }

// Unit direction from the surface toward light `index` and its incoming radiance,
// including range falloff and spot cones but not shadowing.
void garnetLight(int index, vec3 worldPosition, out vec3 direction, out vec3 radiance) {
  vec4 source = environment[4 + 2*index];
  vec3 toLight = source.w > 0.0 ? source.xyz - worldPosition : source.xyz;
  float distance = max(length(toLight), 1e-6);
  direction = toLight / distance;
  float gain = source.w > 0.0 ? max(1.0 - distance / source.w, 0.0) : 1.0;
  vec4 beam = spotCones[index];
  if (dot(beam.xyz, beam.xyz) > 0.0)
    gain *= smoothstep(beam.w, environment[5 + 2*index].w, dot(-direction, beam.xyz));
  radiance = environment[5 + 2*index].rgb * gain * gain;
}

// Visibility in 0..1 from the frame's directional ShadowView3D. Returns 1 outside
// the shadow map or when the frame has no directional shadow. Apply it to the
// first directional light, which is the one the shadow view represents.
float garnetShadowVisibility(vec3 worldPosition) {
  if (!(shadow.w == 1.0 || shadow.w == 3.0)) return 1.0;
  vec4 projected = shadowView * vec4(worldPosition, 1.0);
  vec3 q = projected.xyz / projected.w;
  if (projected.w <= 0.0 || any(greaterThan(abs(q.xy), vec2(1.0))) || q.z < 0.0 || q.z > 1.0) return 1.0;
  vec2 uv = q.xy * 0.5 + 0.5;
  vec2 texel = 1.0 / vec2(textureSize(shadowImage, 0));
  int radius = shadow.w == 3.0 ? 1 : 0;
  float blocked = 0.0;
  for (int y = -radius; y <= radius; y++)
    for (int x = -radius; x <= radius; x++) {
      float depth = dot(texture(shadowImage, uv + vec2(x, y) * texel).rgb, vec3(1.0, 1.0/255.0, 1.0/65025.0));
      blocked += q.z - shadow.x > depth ? 1.0 : 0.0;
    }
  return 1.0 - shadow.y * blocked / (radius == 1 ? 9.0 : 1.0);
}

float garnetDecodeShadowDepth(vec3 enc) {
  return dot(enc, vec3(1.0, 1.0 / 255.0, 1.0 / 65025.0));
}

float garnetTilePCSS(vec3 biasedPos, mat4 vp, vec4 tileRect, float depthBias, float strength, float phi, float penumbraScale) {
  vec4 proj = vp * vec4(biasedPos, 1.0);
  vec3 q = proj.xyz / proj.w;
  if (proj.w <= 0.0 || any(greaterThan(abs(q.xy), vec2(0.995))) || q.z < 0.0 || q.z > 1.0) return 1.0;

  vec2 atlasSize = vec2(textureSize(shadowImage, 0));
  vec2 tilePx = tileRect.zw * atlasSize;
  vec2 localUV = q.xy * vec2(0.5, -0.5) + 0.5;
  vec2 basePx = localUV * tilePx;

  float blockerSum = 0.0;
  int blockers = 0;
  float searchRadius = 5.5;
  for (int i = 0; i < 8; i++) {
    vec2 at = clamp(basePx + garnetVogelDiskSample(i, 8, phi) * searchRadius, vec2(0.5), tilePx - 0.5);
    vec2 uv = tileRect.xy + at / atlasSize;
    uv.y = mix(uv.y, 1.0 - uv.y, boundShadowFlip);
    float d = garnetDecodeShadowDepth(texture(shadowImage, uv).rgb);
    if (d < q.z - depthBias) {
      blockerSum += d;
      blockers++;
    }
  }
  if (blockers == 0) return 1.0;

  float avgBlocker = blockerSum / float(blockers);
  float blockerDist = max(q.z - avgBlocker, 0.0);
  float filterRadius = clamp(1.15 + blockerDist * penumbraScale, 1.15, 7.5);

  float occluded = 0.0;
  for (int i = 0; i < 16; i++) {
    vec2 at = clamp(basePx + garnetVogelDiskSample(i, 16, phi) * filterRadius, vec2(0.5), tilePx - 0.5);
    vec2 uv = tileRect.xy + at / atlasSize;
    uv.y = mix(uv.y, 1.0 - uv.y, boundShadowFlip);
    float d = garnetDecodeShadowDepth(texture(shadowImage, uv).rgb);
    occluded += (q.z - depthBias > d) ? 1.0 : 0.0;
  }
  return 1.0 - strength * (occluded / 16.0);
}

// Variable-penumbra 16-tap Vogel-disk PCSS visibility supporting both 2-3 split
// CascadedShadow3D and single directional ShadowView3D maps.
float garnetShadowPCSS(vec3 worldPos, vec3 geomN, vec3 sunDir, vec2 screenPos) {
  float ndlGeom = clamp(dot(geomN, sunDir), 0.0, 1.0);
  float phi = garnetInterleavedGradientNoise(screenPos) * 6.2831853;
  if (shadow.w == 4.0 || shadow.w == 5.0) {
    int count = int(cascadeShadow[13].x);
    if (count < 2) return 1.0;
    mat4 v0 = mat4(cascadeShadow[0], cascadeShadow[1], cascadeShadow[2], cascadeShadow[3]);
    mat4 v1 = mat4(cascadeShadow[4], cascadeShadow[5], cascadeShadow[6], cascadeShadow[7]);
    mat4 v2 = mat4(cascadeShadow[8], cascadeShadow[9], cascadeShadow[10], cascadeShadow[11]);
    vec3 biasedBase = worldPos + geomN * (0.060 + 0.110 * (1.0 - ndlGeom));
    int chosen = -1;
    float edge = 0.0;
    for (int i = 0; i < 3; i++) {
      if (i >= count) break;
      mat4 vp = i == 0 ? v0 : (i == 1 ? v1 : v2);
      vec4 clip = vp * vec4(biasedBase, 1.0);
      vec3 q = clip.xyz / clip.w;
      if (clip.w > 0.0 && abs(q.x) <= 0.99 && abs(q.y) <= 0.99 && q.z >= 0.0 && q.z <= 1.0) {
        chosen = i;
        edge = max(abs(q.x), abs(q.y));
        break;
      }
    }
    if (chosen < 0) return 1.0;
    vec4 rect = cascadeShadow[14];
    float tileW = rect.z / float(count);
    float baseBias = cascadeShadow[13].y * (1.0 + 1.35 * (1.0 - ndlGeom));
    float strength = cascadeShadow[13].z;
    float cScale0 = chosen == 0 ? 1.0 : (chosen == 1 ? 1.85 : 3.0);
    vec3 b0 = worldPos + geomN * ((0.055 + 0.095 * (1.0 - ndlGeom)) * cScale0);
    mat4 vp0 = chosen == 0 ? v0 : (chosen == 1 ? v1 : v2);
    vec4 r0 = vec4(rect.x + float(chosen) * tileW, rect.y, tileW, rect.w);
    float vis0 = garnetTilePCSS(b0, vp0, r0, baseBias * cScale0, strength, phi, 130.0 / cScale0);
    float blendWidth = cascadeShadow[12].w;
    if (blendWidth > 0.0 && chosen + 1 < count) {
      float factor = smoothstep(1.0 - blendWidth, 1.0, edge);
      if (factor > 0.0) {
        int next = chosen + 1;
        float cScale1 = next == 1 ? 1.85 : 3.0;
        vec3 b1 = worldPos + geomN * ((0.055 + 0.095 * (1.0 - ndlGeom)) * cScale1);
        mat4 vp1 = next == 1 ? v1 : v2;
        vec4 r1 = vec4(rect.x + float(next) * tileW, rect.y, tileW, rect.w);
        float vis1 = garnetTilePCSS(b1, vp1, r1, baseBias * cScale1, strength, phi, 130.0 / cScale1);
        return mix(vis0, vis1, factor);
      }
    }
    return vis0;
  }
  if (!(shadow.w == 1.0 || shadow.w == 3.0)) return 1.0;
  vec3 biasedPos = worldPos + geomN * (0.055 + 0.095 * (1.0 - ndlGeom));
  float depthBias = shadow.x * (1.0 + 1.35 * (1.0 - ndlGeom));
  vec4 proj = shadowView * vec4(biasedPos, 1.0);
  vec3 q = proj.xyz / proj.w;
  if (proj.w <= 0.0 || any(greaterThan(abs(q.xy), vec2(0.995))) || q.z < 0.0 || q.z > 1.0) return 1.0;
  vec2 uv = q.xy * 0.5 + 0.5;
  vec2 texel = 1.0 / vec2(textureSize(shadowImage, 0));
  float blockerSum = 0.0;
  int blockers = 0;
  for (int i = 0; i < 8; i++) {
    vec2 off = garnetVogelDiskSample(i, 8, phi) * 6.5 * texel;
    float d = garnetDecodeShadowDepth(texture(shadowImage, clamp(uv + off, vec2(0.001), vec2(0.999))).rgb);
    if (d < q.z - depthBias) { blockerSum += d; blockers++; }
  }
  if (blockers == 0) return 1.0;
  float filterRadius = clamp(1.25 + max(q.z - blockerSum / float(blockers), 0.0) * 140.0, 1.25, 8.5);
  float occluded = 0.0;
  for (int i = 0; i < 16; i++) {
    vec2 off = garnetVogelDiskSample(i, 16, phi) * filterRadius * texel;
    float d = garnetDecodeShadowDepth(texture(shadowImage, clamp(uv + off, vec2(0.001), vec2(0.999))).rgb);
    occluded += (q.z - depthBias > d) ? 1.0 : 0.0;
  }
  return 1.0 - shadow.y * (occluded / 16.0);
}

// The distance fog's colour seen along `view` (unit, from the eye): its
// own colour plus the first directional light scattered toward the eye
// (Henyey-Greenstein phase, scaled so even scattering is 1), from the sun's
// direction in environment[22] when one is set.
vec3 garnetFogColor(vec3 view) {
  vec3 color = environment[1].rgb;
  if (environment[3].y <= 0.0) return color;
  for (int i = 0; i < int(environment[0].w); i++) {
    vec4 source = environment[4 + 2*i];
    if (source.w != 0.0) continue;
    float g = environment[3].z;
    float c = dot(view, normalize(length(environment[22].xyz) > 0.0 ? environment[22].xyz : source.xyz));
    float phase = (1.0 - g*g) / pow(max(1.0 + g*g - 2.0*g*c, 1e-4), 1.5);
    return color + environment[5 + 2*i].rgb * environment[3].y * phase;
  }
  return color;
}

// Applies the environment's distance and ground fog.
vec3 garnetFog(vec3 rgb, vec3 worldPosition) {
  float height = worldPosition.y - environment[3].x;
  vec3 offset = worldPosition - environment[2].xyz;
  float fog = environment[1].w * length(offset) *
      exp(clamp(-height * environment[2].w, -20.0, 20.0));
  rgb = mix(rgb, garnetFogColor(offset / max(length(offset), 1e-6)), 1.0 - exp(-fog * fog));
  float local = environment[20].w * length(worldPosition - environment[2].xyz) *
      exp(clamp(-(worldPosition.y - environment[21].x) * environment[21].y, -20.0, 20.0));
  return mix(rgb, environment[20].rgb, 1.0 - exp(-local * local));
}
