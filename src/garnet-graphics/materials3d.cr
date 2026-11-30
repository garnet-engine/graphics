require "./mesh3d"

module Garnet::Graphics
  # Built-in, data-driven 3D engine materials with dual OpenGL 330 and Metal
  # fragment shaders powered by Garnet's standard lighting, cascaded PCSS
  # shadows, scene depth, planar reflections, and wind/interactor uniforms.
  #
  # Games can use these directly through `SceneData` / `Standard3D` or construct
  # them in Crystal without writing custom shader boilerplate.
  module Materials3D
    enum FoliageMode
      Grass
      Canopy
      Seaweed
    end

    enum FireParticleKind
      Flame
      Spark
      Smoke
      Ember
    end

    private COMMON_GLSL = <<-GLSL
    float g3Hash21(vec2 p) {
      p = fract(p * vec2(123.34, 456.21));
      p += dot(p, p + 45.32);
      return fract(p.x * p.y);
    }
    float g3Noise2D(vec2 p) {
      vec2 i = floor(p);
      vec2 f = fract(p);
      vec2 u = f * f * (3.0 - 2.0 * f);
      float a = g3Hash21(i);
      float b = g3Hash21(i + vec2(1.0, 0.0));
      float c = g3Hash21(i + vec2(0.0, 1.0));
      float d = g3Hash21(i + vec2(1.0, 1.0));
      return mix(mix(a, b, u.x), mix(c, d, u.x), u.y);
    }
    float g3Fbm(vec2 p) {
      float v = 0.0;
      float amp = 0.5;
      for (int i = 0; i < 3; i++) {
        v += amp * g3Noise2D(p);
        p = p * 2.03 + vec2(17.1, 31.7);
        amp *= 0.5;
      }
      return v;
    }
    GLSL

    private COMMON_METAL = <<-MSL
    inline float g3Hash21(float2 p) {
      p = fract(p * float2(123.34f, 456.21f));
      p += dot(p, p + 45.32f);
      return fract(p.x * p.y);
    }
    inline float g3Noise2D(float2 p) {
      float2 i = floor(p);
      float2 f = fract(p);
      float2 u = f * f * (3.0f - 2.0f * f);
      float a = g3Hash21(i);
      float b = g3Hash21(i + float2(1.0f, 0.0f));
      float c = g3Hash21(i + float2(0.0f, 1.0f));
      float d = g3Hash21(i + float2(1.0f, 1.0f));
      return mix(mix(a, b, u.x), mix(c, d, u.x), u.y);
    }
    inline float g3Fbm(float2 p) {
      float v = 0.0f;
      float amp = 0.5f;
      for (int i = 0; i < 3; i++) {
        v += amp * g3Noise2D(p);
        p = p * 2.03f + float2(17.1f, 31.7f);
        amp *= 0.5f;
      }
      return v;
    }
    MSL

    # Stylized PBR-lite lit surface with derivative cotangent TBN, optional
    # 6-layer Parallax Occlusion Mapping, height micro-shadowing, wet shoreline
    # darkening, and 16-tap cascaded PCSS soft shadows.
    #
    # userParameters: (waterY, wetLineEnabled, specularStrength, worldVariation)
    # physical: roughness in physical.z, normal_scale in physical.w, pom_depth in emission.a (occlusion_strength)
    STYLIZED_LIT_PROGRAM = Fragment3D.new(
      glsl: <<-GLSL,
      #version 330 core
      #{LIGHTING_GLSL}
      #{COMMON_GLSL}
      in vec3 worldPosition;
      in vec3 worldNormal;
      in vec2 texcoord;
      in vec4 vertexColor;
      uniform sampler2D base;
      uniform sampler2D normalMap;
      uniform vec4 tint;
      uniform int alphaMode;
      uniform float cutoff;
      uniform bool premultiplied;
      uniform bool bottomUp;
      uniform vec4 uvU;
      uniform vec4 uvV;
      uniform vec4 userParameters;
      uniform vec4 physical;
      uniform vec4 emission;
      uniform vec4 mapFlags;
      out vec4 pixel;

      void main() {
        vec3 p = vec3(texcoord, 1.0);
        vec2 uv = vec2(dot(uvU.xyz, p), dot(uvV.xyz, p));
        if (bottomUp) uv.y = 1.0 - uv.y;
        // Compute screen-space derivatives before any branch or discard (cotangent frame)
        vec3 dp1 = dFdx(worldPosition);
        vec3 dp2 = dFdy(worldPosition);
        vec2 duv1 = dFdx(uv);
        vec2 duv2 = dFdy(uv);
        garnetClip(worldPosition);

        vec3 geomN = length(worldNormal) > 1e-4 ? normalize(worldNormal) : normalize(cross(dp1, dp2));
        if (!gl_FrontFacing) geomN = -geomN;
        vec3 V = normalize(garnetEyePosition() - worldPosition);
        vec3 N = geomN;
        float heightAO = 1.0;
        float curH = 0.5;
        vec3 T = vec3(1.0, 0.0, 0.0);
        vec3 B = vec3(0.0, 0.0, 1.0);
        bool hasNormal = abs(mapFlags.y) > 0.5;
        float nScale = physical.x > 0.5 ? physical.w : 1.0;
        float pomScale = physical.x > 0.5 ? clamp(emission.w, 0.0, 2.0) : 0.7;

        if (hasNormal) {
          // Christian Schuler's scale-invariant cotangent frame
          vec3 dp2perp = cross(dp2, geomN);
          vec3 dp1perp = cross(geomN, dp1);
          T = dp2perp * duv1.x + dp1perp * duv2.x;
          B = dp2perp * duv1.y + dp1perp * duv2.y;
          float maxLen2 = max(dot(T, T), dot(B, B));
          if (maxLen2 > 1e-10) {
            float invMax = inversesqrt(maxLen2);
            T *= invMax;
            B *= invMax;

            float pomDepth = pomScale * 0.014;
            if (pomDepth > 0.0005) {
              vec3 vTS = vec3(dot(T, V), dot(B, V), dot(geomN, V));
              vec2 deltaUV = (vTS.xy / max(abs(vTS.z), 0.45)) * pomDepth / 6.0;
              vec2 curUV = uv;
              float layerDepth = 1.0 / 6.0;
              float curLayer = 0.0;
              vec2 nmCur = mapFlags.y < 0.0 ? vec2(curUV.x, 1.0 - curUV.y) : curUV;
              float mapDepth = 1.0 - textureGrad(normalMap, nmCur, duv1, duv2).a;
              for (int i = 0; i < 6; i++) {
                if (curLayer >= mapDepth) break;
                curUV -= deltaUV;
                nmCur = mapFlags.y < 0.0 ? vec2(curUV.x, 1.0 - curUV.y) : curUV;
                mapDepth = 1.0 - textureGrad(normalMap, nmCur, duv1, duv2).a;
                curLayer += layerDepth;
              }
              vec2 prevUV = curUV + deltaUV;
              vec2 nmPrev = mapFlags.y < 0.0 ? vec2(prevUV.x, 1.0 - prevUV.y) : prevUV;
              float afterD = mapDepth - curLayer;
              float beforeD = (1.0 - textureGrad(normalMap, nmPrev, duv1, duv2).a) - (curLayer - layerDepth);
              float wPom = clamp(afterD / max(afterD - beforeD, 1e-4), 0.0, 1.0);
              uv = mix(curUV, prevUV, wPom);
            }

            vec2 nmUV = mapFlags.y < 0.0 ? vec2(uv.x, 1.0 - uv.y) : uv;
            vec4 nm = textureGrad(normalMap, nmUV, duv1, duv2);
            curH = nm.a;
            vec3 tsN = vec3((nm.xy * 2.0 - 1.0) * (nScale * 1.55), max(nm.z * 2.0 - 1.0, 0.25));
            N = normalize(T * tsN.x + B * tsN.y + geomN * tsN.z);
            heightAO = mix(0.84, 1.04, curH);
          } else {
            hasNormal = false;
          }
        }

        vec4 texel = textureGrad(base, uv, duv1, duv2);
        if (premultiplied && texel.a > 0.0) texel.rgb /= texel.a;
        float alpha = tint.a * texel.a * vertexColor.a;
        if (alphaMode == 1 && alpha < cutoff) discard;

        vec3 albedo = texel.rgb * tint.rgb * vertexColor.rgb;
        if (userParameters.w > 0.0) {
          float macro = g3Noise2D(worldPosition.xz * 0.09 + vec2(worldPosition.y * 0.14, 3.1)) - 0.5;
          float fine = g3Noise2D(worldPosition.xz * 0.34 - vec2(worldPosition.y * 0.28, 7.3)) - 0.5;
          albedo *= 1.0 + (macro * 0.65 + fine * 0.35) * userParameters.w * 1.4;
        }

        // Optional wet shoreline darkening near waterY
        float rough = physical.x > 0.5 ? physical.z : 0.72;
        if (userParameters.y > 0.5) {
          float aboveWater = worldPosition.y - userParameters.x;
          float wet = 1.0 - smoothstep(-0.08, 0.36, aboveWater);
          albedo *= mix(1.0, 0.62, wet);
          rough = mix(rough, 0.14, wet);
        }

        // Soften crossed-quad cutout foliage normals (bushes, ferns, fronds) so orthogonal planes blend smoothly
        bool isFoliageCard = (alphaMode == 1) && !hasNormal;
        if (isFoliageCard) {
          N = normalize(mix(N, vec3(0.0, 1.0, 0.0), 0.65));
        }

        // Hemisphere cool-sky / warm-bounce ambient fill (avoids flat washed-out shade)
        vec3 amb = garnetAmbient();
        vec3 skyFill = amb * vec3(0.82, 0.96, 1.18);
        vec3 groundBounce = amb * vec3(1.02, 0.90, 0.74) * 0.75;
        vec3 hemiAmb = mix(groundBounce, skyFill, N.y * 0.5 + 0.5) * heightAO;

        vec3 direct = vec3(0.0);
        vec3 specTotal = vec3(0.0);
        float mainSunMask = 0.0;
        int count = garnetLightCount();
        bool shadowed = false;
        for (int i = 0; i < 8; i++) {
          if (i >= count) break;
          vec3 L;
          vec3 rad;
          garnetLight(i, worldPosition, L, rad);
          float vis = 1.0;
          float microShadow = 1.0;
          if (!shadowed && garnetDirectional(i)) {
            vis = garnetShadowPCSS(worldPosition, isFoliageCard ? vec3(0.0, 1.0, 0.0) : geomN, L, gl_FragCoord.xy);
            if (hasNormal && pomScale > 0.001) {
              vec2 sunTS = vec2(dot(T, L), dot(B, L));
              vec2 shUV = uv + sunTS * (0.008 + pomScale * 0.007);
              if (mapFlags.y < 0.0) shUV.y = 1.0 - shUV.y;
              float hSun = textureGrad(normalMap, shUV, duv1, duv2).a;
              microShadow = clamp(1.0 - max(0.0, hSun - curH - 0.05) * 0.55, 0.78, 1.0);
            }
            shadowed = true;
            float ndlSun = isFoliageCard ? max((dot(N, L) + 0.45) / 1.45, 0.0) : max(dot(N, L), 0.0);
            mainSunMask = clamp(ndlSun * vis * microShadow, 0.0, 1.0);
          }
          float ndl = max(dot(N, L), 0.0);
          float wrap = isFoliageCard ? max((dot(N, L) + 0.45) / 1.45, 0.0) : max((dot(N, L) + 0.10) / 1.10, 0.0);
          direct += rad * (isFoliageCard ? wrap : (ndl * 0.88 + wrap * 0.12)) * vis * microShadow;
          vec3 H = normalize(L + V);
          float specPow = mix(64.0, 10.0, rough);
          float spec = pow(max(dot(N, H), 0.0), specPow) * (1.0 - rough * 0.82) * userParameters.z;
          specTotal += rad * spec * vis * microShadow * step(0.001, ndl);
        }

        // Cool atmospheric chroma shift inside shadows for painterly warmth-vs-cool contrast
        vec3 shadedAlbedo = mix(albedo * vec3(0.78, 0.90, 1.14), albedo, smoothstep(0.0, 0.55, mainSunMask));
        vec3 lit = shadedAlbedo * (hemiAmb + direct) + specTotal + emission.rgb;
        lit = garnetFog(lit, worldPosition);
        pixel = vec4(lit * alpha, alpha);
      }
      GLSL
      metal: <<-MSL,
      #{COMMON_METAL}
      fragment float4 mesh3d_fragment(Mesh3DVertex input [[stage_in]],
                                      texture2d<float> base [[texture(0)]],
                                      sampler filtering [[sampler(0)]],
                                      texture2d<float> normalMap [[texture(3)]],
                                      sampler normalMapSampler [[sampler(3)]],
                                      constant float4 &material [[buffer(0)]],
                                      constant float2 &surface [[buffer(1)]],
                                      constant float4 *uv_transform [[buffer(2)]],
                                      constant float4 &user_parameters [[buffer(4)]],
                                      constant float4 *physical [[buffer(7)]],
                                      bool front_facing [[front_facing]],
                                      GARNET_LIGHTING_PARAMETERS) {
        float3 p = float3(input.uv, 1.0f);
        float2 uv = float2(dot(uv_transform[0].xyz, p), dot(uv_transform[1].xyz, p));
        // Compute screen-space derivatives before any branch or discard (cotangent frame)
        float3 dp1 = dfdx(input.world_position);
        float3 dp2 = dfdy(input.world_position);
        float2 duv1 = dfdx(uv);
        float2 duv2 = dfdy(uv);
        if (garnetClipped(GARNET_CLIP, input.world_position)) discard_fragment();

        float3 geomN = length(input.normal) > 1e-4f ? normalize(input.normal) : mesh3d_normal(input);
        if (!front_facing) geomN = -geomN;
        float3 V = normalize(garnetEyePosition(garnet_environment) - input.world_position);
        float3 N = geomN;
        float heightAO = 1.0f;
        float curH = 0.5f;
        float3 T = float3(1.0f, 0.0f, 0.0f);
        float3 B = float3(0.0f, 0.0f, 1.0f);
        bool hasNormal = abs(physical[2].y) > 0.5f;
        float nScale = physical[0].x > 0.5f ? physical[0].w : 1.0f;
        float pomScale = physical[0].x > 0.5f ? clamp(physical[1].w, 0.0f, 2.0f) : 0.7f;

        if (hasNormal) {
          // Christian Schuler's scale-invariant cotangent frame
          float3 dp2perp = cross(dp2, geomN);
          float3 dp1perp = cross(geomN, dp1);
          T = dp2perp * duv1.x + dp1perp * duv2.x;
          B = dp2perp * duv1.y + dp1perp * duv2.y;
          float maxLen2 = max(dot(T, T), dot(B, B));
          if (maxLen2 > 1e-10f) {
            float invMax = rsqrt(maxLen2);
            T *= invMax;
            B *= invMax;

            float pomDepth = pomScale * 0.014f;
            if (pomDepth > 0.0005f) {
              float3 vTS = float3(dot(T, V), dot(B, V), dot(geomN, V));
              float2 deltaUV = (vTS.xy / max(abs(vTS.z), 0.45f)) * pomDepth / 6.0f;
              float2 curUV = uv;
              float layerDepth = 1.0f / 6.0f;
              float curLayer = 0.0f;
              float mapDepth = 1.0f - normalMap.sample(normalMapSampler, curUV, gradient2d(duv1, duv2)).a;
              for (int i = 0; i < 6; i++) {
                if (curLayer >= mapDepth) break;
                curUV -= deltaUV;
                mapDepth = 1.0f - normalMap.sample(normalMapSampler, curUV, gradient2d(duv1, duv2)).a;
                curLayer += layerDepth;
              }
              float2 prevUV = curUV + deltaUV;
              float afterD = mapDepth - curLayer;
              float beforeD = (1.0f - normalMap.sample(normalMapSampler, prevUV, gradient2d(duv1, duv2)).a) - (curLayer - layerDepth);
              float wPom = clamp(afterD / max(afterD - beforeD, 1e-4f), 0.0f, 1.0f);
              uv = mix(curUV, prevUV, wPom);
            }

            float4 nm = normalMap.sample(normalMapSampler, uv, gradient2d(duv1, duv2));
            curH = nm.a;
            float3 tsN = float3((nm.xy * 2.0f - 1.0f) * (nScale * 1.55f), max(nm.z * 2.0f - 1.0f, 0.25f));
            N = normalize(T * tsN.x + B * tsN.y + geomN * tsN.z);
            heightAO = mix(0.84f, 1.04f, curH);
          } else {
            hasNormal = false;
          }
        }

        float4 texel = base.sample(filtering, uv, gradient2d(duv1, duv2));
        if (surface.x > 0.5f && texel.a > 0.0f) texel.rgb /= texel.a;
        float alpha = material.x * texel.a * input.vertex_color.a;
        if (material.y == 1.0f && alpha < material.z) discard_fragment();

        float3 albedo = texel.rgb * input.color * input.vertex_color.rgb;
        if (user_parameters.w > 0.0f) {
          float macro = g3Noise2D(input.world_position.xz * 0.09f + float2(input.world_position.y * 0.14f, 3.1f)) - 0.5f;
          float fine = g3Noise2D(input.world_position.xz * 0.34f - float2(input.world_position.y * 0.28f, 7.3f)) - 0.5f;
          albedo *= 1.0f + (macro * 0.65f + fine * 0.35f) * user_parameters.w * 1.4f;
        }

        float rough = physical[0].x > 0.5f ? physical[0].z : 0.72f;
        if (user_parameters.y > 0.5f) {
          float aboveWater = input.world_position.y - user_parameters.x;
          float wet = 1.0f - smoothstep(-0.08f, 0.36f, aboveWater);
          albedo *= mix(1.0f, 0.62f, wet);
          rough = mix(rough, 0.14f, wet);
        }

        bool isFoliageCard = (material.y == 1.0f) && !hasNormal;
        if (isFoliageCard) {
          N = normalize(mix(N, float3(0.0f, 1.0f, 0.0f), 0.65f));
        }

        float3 amb = garnetAmbient(garnet_environment);
        float3 skyFill = amb * float3(0.82f, 0.96f, 1.18f);
        float3 groundBounce = amb * float3(1.02f, 0.90f, 0.74f) * 0.75f;
        float3 hemiAmb = mix(groundBounce, skyFill, N.y * 0.5f + 0.5f) * heightAO;

        float3 direct = float3(0.0f);
        float3 specTotal = float3(0.0f);
        float mainSunMask = 0.0f;
        int count = garnetLightCount(garnet_environment);
        bool shadowed = false;
        for (int i = 0; i < 8; i++) {
          if (i >= count) break;
          float3 L, rad;
          garnetLight(GARNET_LIGHTS, i, input.world_position, L, rad);
          float vis = 1.0f;
          float microShadow = 1.0f;
          if (!shadowed && garnetDirectional(garnet_environment, i)) {
            vis = garnetShadowPCSS(GARNET_SHADOW_CASCADE, input.world_position, isFoliageCard ? float3(0.0f, 1.0f, 0.0f) : geomN, L, input.position.xy);
            if (hasNormal && pomScale > 0.001f) {
              float2 sunTS = float2(dot(T, L), dot(B, L));
              float hSun = normalMap.sample(normalMapSampler, uv + sunTS * (0.008f + pomScale * 0.007f), gradient2d(duv1, duv2)).a;
              microShadow = clamp(1.0f - max(0.0f, hSun - curH - 0.05f) * 0.55f, 0.78f, 1.0f);
            }
            shadowed = true;
            float ndlSun = isFoliageCard ? max((dot(N, L) + 0.45f) / 1.45f, 0.0f) : max(dot(N, L), 0.0f);
            mainSunMask = clamp(ndlSun * vis * microShadow, 0.0f, 1.0f);
          }
          float ndl = max(dot(N, L), 0.0f);
          float wrap = isFoliageCard ? max((dot(N, L) + 0.45f) / 1.45f, 0.0f) : max((dot(N, L) + 0.10f) / 1.10f, 0.0f);
          direct += rad * (isFoliageCard ? wrap : (ndl * 0.88f + wrap * 0.12f)) * vis * microShadow;
          float3 H = normalize(L + V);
          float specPow = mix(64.0f, 10.0f, rough);
          float spec = pow(max(dot(N, H), 0.0f), specPow) * (1.0f - rough * 0.82f) * user_parameters.z;
          specTotal += rad * spec * vis * microShadow * step(0.001f, ndl);
        }

        float3 shadedAlbedo = mix(albedo * float3(0.78f, 0.90f, 1.14f), albedo, smoothstep(0.0f, 0.55f, mainSunMask));
        float3 lit = shadedAlbedo * (hemiAmb + direct) + specTotal + physical[1].rgb;
        lit = garnetFog(garnet_environment, lit, input.world_position);
        return float4(lit * alpha, alpha);
      }
      MSL
    )

    # HD-2D lit cutout sprite shader: cylindrical normal wrap so pixel sprites
    # feel volumetric under sun + point lights while preserving crisp dark ink outlines.
    # userParameters: (wrapAmount, rimStrength, shadowStrength, unused)
    LIT_SPRITE_PROGRAM = Fragment3D.new(
      glsl: <<-GLSL,
      #version 330 core
      #{LIGHTING_GLSL}
      in vec3 worldPosition;
      in vec3 worldNormal;
      in vec2 texcoord;
      in vec4 vertexColor;
      uniform sampler2D base;
      uniform vec4 tint;
      uniform int alphaMode;
      uniform float cutoff;
      uniform bool premultiplied;
      uniform bool bottomUp;
      uniform vec4 uvU;
      uniform vec4 uvV;
      uniform vec4 userParameters;
      out vec4 pixel;

      void main() {
        garnetClip(worldPosition);
        vec3 p = vec3(texcoord, 1.0);
        vec2 uv = vec2(dot(uvU.xyz, p), dot(uvV.xyz, p));
        if (bottomUp) uv.y = 1.0 - uv.y;
        vec4 texel = texture(base, uv);
        if (premultiplied && texel.a > 0.0) texel.rgb /= texel.a;
        float alpha = tint.a * texel.a * vertexColor.a;
        if (alphaMode == 1 && alpha < cutoff) discard;

        vec3 albedo = texel.rgb * tint.rgb * vertexColor.rgb;
        float luma = dot(albedo, vec3(0.2126, 0.7152, 0.0722));
        float outlineMask = smoothstep(0.015, 0.08, luma);

        vec3 V = normalize(garnetEyePosition() - worldPosition);
        float cylX = clamp((texcoord.x - 0.5) * 1.6, -0.85, 0.85);
        vec3 right = normalize(cross(vec3(0.0, 1.0, 0.0), V));
        vec3 N = normalize(V * sqrt(max(1.0 - cylX * cylX, 0.15)) + right * cylX + vec3(0.0, 0.25, 0.0));

        float wrapAmt = max(userParameters.x, 0.35);
        vec3 lit = albedo * (garnetAmbient() * 1.15);
        int count = garnetLightCount();
        bool shadowed = false;
        for (int i = 0; i < 8; i++) {
          if (i >= count) break;
          vec3 L;
          vec3 rad;
          garnetLight(i, worldPosition, L, rad);
          float vis = 1.0;
          if (!shadowed && garnetDirectional(i)) {
            float rawVis = garnetShadowPCSS(worldPosition, vec3(0.0, 1.0, 0.0), L, gl_FragCoord.xy);
            vis = mix(1.0, rawVis, clamp(userParameters.z, 0.0, 1.0));
            shadowed = true;
          }
          float ndl = max((dot(N, L) + wrapAmt) / (1.0 + wrapAmt), 0.0);
          float rim = pow(1.0 - max(dot(N, V), 0.0), 2.5) * userParameters.y * outlineMask;
          lit += albedo * rad * (ndl + rim) * vis;
        }
        lit = mix(albedo * 0.55, lit, outlineMask);
        lit = garnetFog(lit, worldPosition);
        pixel = vec4(lit * alpha, alpha);
      }
      GLSL
      metal: <<-MSL,
      fragment float4 mesh3d_fragment(Mesh3DVertex input [[stage_in]],
                                      texture2d<float> base [[texture(0)]],
                                      sampler filtering [[sampler(0)]],
                                      constant float4 &material [[buffer(0)]],
                                      constant float2 &surface [[buffer(1)]],
                                      constant float4 *uv_transform [[buffer(2)]],
                                      constant float4 &user_parameters [[buffer(4)]],
                                      GARNET_LIGHTING_PARAMETERS) {
        if (garnetClipped(GARNET_CLIP, input.world_position)) discard_fragment();
        float3 p = float3(input.uv, 1.0f);
        float2 uv = float2(dot(uv_transform[0].xyz, p), dot(uv_transform[1].xyz, p));
        float4 texel = base.sample(filtering, uv);
        if (surface.x > 0.5f && texel.a > 0.0f) texel.rgb /= texel.a;
        float alpha = material.x * texel.a * input.vertex_color.a;
        if (material.y == 1.0f && alpha < material.z) discard_fragment();

        float3 albedo = texel.rgb * input.color * input.vertex_color.rgb;
        float luma = dot(albedo, float3(0.2126f, 0.7152f, 0.0722f));
        float outlineMask = smoothstep(0.015f, 0.08f, luma);

        float3 V = normalize(garnetEyePosition(garnet_environment) - input.world_position);
        float cylX = clamp((input.uv.x - 0.5f) * 1.6f, -0.85f, 0.85f);
        float3 right = normalize(cross(float3(0.0f, 1.0f, 0.0f), V));
        float3 N = normalize(V * sqrt(max(1.0f - cylX * cylX, 0.15f)) + right * cylX + float3(0.0f, 0.25f, 0.0f));

        float wrapAmt = max(user_parameters.x, 0.35f);
        float3 lit = albedo * (garnetAmbient(garnet_environment) * 1.15f);
        int count = garnetLightCount(garnet_environment);
        bool shadowed = false;
        for (int i = 0; i < 8; i++) {
          if (i >= count) break;
          float3 L, rad;
          garnetLight(GARNET_LIGHTS, i, input.world_position, L, rad);
          float vis = 1.0f;
          if (!shadowed && garnetDirectional(garnet_environment, i)) {
            float rawVis = garnetShadowPCSS(GARNET_SHADOW_CASCADE, input.world_position, float3(0.0f, 1.0f, 0.0f), L, input.position.xy);
            vis = mix(1.0f, rawVis, clamp(user_parameters.z, 0.0f, 1.0f));
            shadowed = true;
          }
          float ndl = max((dot(N, L) + wrapAmt) / (1.0f + wrapAmt), 0.0f);
          float rim = pow(1.0f - max(dot(N, V), 0.0f), 2.5f) * user_parameters.y * outlineMask;
          lit += albedo * rad * (ndl + rim) * vis;
        }
        lit = mix(albedo * 0.55f, lit, outlineMask);
        lit = garnetFog(garnet_environment, lit, input.world_position);
        return float4(lit * alpha, alpha);
      }
      MSL
    )

    # Data-driven 4-layer splatmap terrain shader.
    # base = 2x2 albedo tile atlas, normalMap = optional 2x2 normal atlas,
    # occlusionMap = RGBA splat weight map sampled by mesh UV [0..1].
    # userParameters: (tileScale, cliffSlopeThreshold, waterY, wetLineEnabled)
    TERRAIN_SPLAT_PROGRAM = Fragment3D.new(
      glsl: <<-GLSL,
      #version 330 core
      #{LIGHTING_GLSL}
      #{COMMON_GLSL}
      in vec3 worldPosition;
      in vec3 worldNormal;
      in vec2 texcoord;
      in vec4 vertexColor;
      uniform sampler2D base;
      uniform sampler2D normalMap;
      uniform sampler2D occlusionMap;
      uniform vec4 tint;
      uniform vec4 userParameters;
      uniform vec4 physical;
      uniform vec4 mapFlags;
      out vec4 pixel;

      vec2 quadUV(vec2 worldXZ, float scale, vec2 quad) {
        vec2 t = fract(worldXZ * scale);
        return quad * 0.5 + (0.015 + t * 0.97) * 0.5;
      }

      vec3 sampleQuadAlbedo(vec2 worldXZ, float scale, vec2 quad) {
        vec2 uv0 = quadUV(worldXZ, scale, quad);
        vec2 rotXZ = vec2(worldXZ.x * 0.78 - worldXZ.y * 0.62, worldXZ.x * 0.62 + worldXZ.y * 0.78) + vec2(3.7, 9.1);
        vec2 uv1 = quadUV(rotXZ, scale * 0.73, quad);
        float blend = g3Noise2D(worldXZ * 0.09);
        return mix(texture(base, uv0).rgb, texture(base, uv1).rgb, blend * 0.45);
      }

      vec4 sampleQuadNormal(vec2 worldXZ, float scale, vec2 quad) {
        vec2 uv0 = quadUV(worldXZ, scale, quad);
        vec2 rotXZ = vec2(worldXZ.x * 0.78 - worldXZ.y * 0.62, worldXZ.x * 0.62 + worldXZ.y * 0.78) + vec2(3.7, 9.1);
        vec2 uv1 = quadUV(rotXZ, scale * 0.73, quad);
        float blend = g3Noise2D(worldXZ * 0.09);
        return mix(texture(normalMap, uv0), texture(normalMap, uv1), blend * 0.45);
      }

      void main() {
        garnetClip(worldPosition);
        vec3 geomN = length(worldNormal) > 1e-4 ? normalize(worldNormal) : vec3(0.0, 1.0, 0.0);
        vec4 s = abs(mapFlags.z) > 0.5 ? texture(occlusionMap, texcoord) : vec4(1.0, 0.0, 0.0, 1.0);
        float slope = 1.0 - clamp(geomN.y, 0.0, 1.0);
        float cliff = smoothstep(userParameters.y, userParameters.y + 0.18, slope);
        float rockW = max(max(0.0, 1.0 - (s.r + s.g + s.b)), cliff);
        vec4 w = vec4(s.r * (1.0 - cliff), s.g * (1.0 - cliff), s.b * (1.0 - cliff), rockW);
        float sum = max(w.r + w.g + w.b + w.a, 1e-4);
        w /= sum;

        float scale = max(userParameters.x, 0.05);
        vec3 c0 = sampleQuadAlbedo(worldPosition.xz, scale, vec2(0.0, 0.0));
        vec3 c1 = sampleQuadAlbedo(worldPosition.xz, scale, vec2(1.0, 0.0));
        vec3 c2 = sampleQuadAlbedo(worldPosition.xz, scale, vec2(0.0, 1.0));
        vec3 c3 = sampleQuadAlbedo(worldPosition.xz, scale, vec2(1.0, 1.0));
        vec3 albedo = (c0 * w.r + c1 * w.g + c2 * w.b + c3 * w.a) * tint.rgb * vertexColor.rgb;

        vec3 N = geomN;
        float microShadow = 1.0;
        if (abs(mapFlags.y) > 0.5) {
          vec4 n0 = sampleQuadNormal(worldPosition.xz, scale, vec2(0.0, 0.0));
          vec4 n1 = sampleQuadNormal(worldPosition.xz, scale, vec2(1.0, 0.0));
          vec4 n2 = sampleQuadNormal(worldPosition.xz, scale, vec2(0.0, 1.0));
          vec4 n3 = sampleQuadNormal(worldPosition.xz, scale, vec2(1.0, 1.0));
          vec4 nm = n0 * w.r + n1 * w.g + n2 * w.b + n3 * w.a;
          vec3 tsN = nm.xyz * 2.0 - 1.0;
          tsN.xy *= physical.w * 1.45;
          vec3 T = normalize(vec3(1.0, -geomN.x / max(geomN.y, 0.2), 0.0));
          vec3 B = normalize(cross(geomN, T));
          N = normalize(T * tsN.x + B * tsN.y + geomN * max(tsN.z, 0.1));
          microShadow = mix(0.74, 1.0, nm.a);
        }

        float macro = 0.92 + 0.16 * g3Fbm(worldPosition.xz * 0.045);
        albedo *= macro;

        float rough = 0.82;
        if (userParameters.w > 0.5) {
          float wet = 1.0 - smoothstep(-0.08, 0.42, worldPosition.y - userParameters.z);
          albedo *= mix(1.0, 0.64, wet);
          rough = mix(rough, 0.16, wet);
        }

        vec3 V = normalize(garnetEyePosition() - worldPosition);
        vec3 amb = garnetAmbient();
        vec3 skyFill = amb * vec3(0.82, 0.96, 1.18);
        vec3 groundBounce = amb * vec3(1.02, 0.90, 0.74) * 0.75;
        vec3 hemiAmb = mix(groundBounce, skyFill, N.y * 0.5 + 0.5) * microShadow;
        vec3 direct = vec3(0.0);
        vec3 specTotal = vec3(0.0);
        float mainSunMask = 0.0;
        int count = garnetLightCount();
        bool shadowed = false;
        for (int i = 0; i < 8; i++) {
          if (i >= count) break;
          vec3 L;
          vec3 rad;
          garnetLight(i, worldPosition, L, rad);
          float vis = 1.0;
          if (!shadowed && garnetDirectional(i)) {
            vis = garnetShadowPCSS(worldPosition, geomN, L, gl_FragCoord.xy);
            shadowed = true;
            mainSunMask = clamp(max(dot(N, L), 0.0) * vis * microShadow, 0.0, 1.0);
          }
          float ndl = max(dot(N, L), 0.0);
          direct += rad * ndl * vis * microShadow;
          vec3 H = normalize(L + V);
          float specPow = mix(64.0, 14.0, rough);
          float spec = pow(max(dot(N, H), 0.0), specPow) * (1.0 - rough * 0.85) * 0.28;
          specTotal += rad * spec * vis * step(0.001, ndl);
        }
        vec3 shadedAlbedo = mix(albedo * vec3(0.78, 0.90, 1.14), albedo, smoothstep(0.0, 0.55, mainSunMask));
        vec3 lit = shadedAlbedo * (hemiAmb + direct) + specTotal;
        lit = garnetFog(lit, worldPosition);
        pixel = vec4(lit, 1.0);
      }
      GLSL
      metal: <<-MSL,
      #{COMMON_METAL}
      inline float2 g3QuadUV(float2 worldXZ, float scale, float2 quad) {
        float2 t = fract(worldXZ * scale);
        return quad * 0.5f + (0.015f + t * 0.97f) * 0.5f;
      }
      inline float3 g3SampleQuadAlbedo(texture2d<float> base, sampler filtering, float2 worldXZ, float scale, float2 quad) {
        float2 uv0 = g3QuadUV(worldXZ, scale, quad);
        float2 rotXZ = float2(worldXZ.x * 0.78f - worldXZ.y * 0.62f, worldXZ.x * 0.62f + worldXZ.y * 0.78f) + float2(3.7f, 9.1f);
        float2 uv1 = g3QuadUV(rotXZ, scale * 0.73f, quad);
        float blend = g3Noise2D(worldXZ * 0.09f);
        return mix(base.sample(filtering, uv0).rgb, base.sample(filtering, uv1).rgb, blend * 0.45f);
      }
      inline float4 g3SampleQuadNormal(texture2d<float> normalMap, sampler normalMapSampler, float2 worldXZ, float scale, float2 quad) {
        float2 uv0 = g3QuadUV(worldXZ, scale, quad);
        float2 rotXZ = float2(worldXZ.x * 0.78f - worldXZ.y * 0.62f, worldXZ.x * 0.62f + worldXZ.y * 0.78f) + float2(3.7f, 9.1f);
        float2 uv1 = g3QuadUV(rotXZ, scale * 0.73f, quad);
        float blend = g3Noise2D(worldXZ * 0.09f);
        return mix(normalMap.sample(normalMapSampler, uv0), normalMap.sample(normalMapSampler, uv1), blend * 0.45f);
      }
      fragment float4 mesh3d_fragment(Mesh3DVertex input [[stage_in]],
                                      texture2d<float> base [[texture(0)]],
                                      sampler filtering [[sampler(0)]],
                                      texture2d<float> normalMap [[texture(3)]],
                                      sampler normalMapSampler [[sampler(3)]],
                                      texture2d<float> occlusionMap [[texture(4)]],
                                      sampler occlusionMapSampler [[sampler(4)]],
                                      constant float4 &material [[buffer(0)]],
                                      constant float4 &user_parameters [[buffer(4)]],
                                      constant float4 *physical [[buffer(7)]],
                                      GARNET_LIGHTING_PARAMETERS) {
        if (garnetClipped(GARNET_CLIP, input.world_position)) discard_fragment();
        float3 geomN = length(input.normal) > 1e-4f ? normalize(input.normal) : float3(0.0f, 1.0f, 0.0f);
        float4 s = abs(physical[2].z) > 0.5f ? occlusionMap.sample(occlusionMapSampler, input.uv) : float4(1.0f, 0.0f, 0.0f, 1.0f);
        float slope = 1.0f - clamp(geomN.y, 0.0f, 1.0f);
        float cliff = smoothstep(user_parameters.y, user_parameters.y + 0.18f, slope);
        float rockW = max(max(0.0f, 1.0f - (s.r + s.g + s.b)), cliff);
        float4 w = float4(s.r * (1.0f - cliff), s.g * (1.0f - cliff), s.b * (1.0f - cliff), rockW);
        w /= max(w.r + w.g + w.b + w.a, 1e-4f);

        float scale = max(user_parameters.x, 0.05f);
        float3 c0 = g3SampleQuadAlbedo(base, filtering, input.world_position.xz, scale, float2(0.0f, 0.0f));
        float3 c1 = g3SampleQuadAlbedo(base, filtering, input.world_position.xz, scale, float2(1.0f, 0.0f));
        float3 c2 = g3SampleQuadAlbedo(base, filtering, input.world_position.xz, scale, float2(0.0f, 1.0f));
        float3 c3 = g3SampleQuadAlbedo(base, filtering, input.world_position.xz, scale, float2(1.0f, 1.0f));
        float3 albedo = (c0 * w.r + c1 * w.g + c2 * w.b + c3 * w.a) * input.color * input.vertex_color.rgb;

        float3 N = geomN;
        float microShadow = 1.0f;
        if (abs(physical[2].y) > 0.5f) {
          float4 n0 = g3SampleQuadNormal(normalMap, normalMapSampler, input.world_position.xz, scale, float2(0.0f, 0.0f));
          float4 n1 = g3SampleQuadNormal(normalMap, normalMapSampler, input.world_position.xz, scale, float2(1.0f, 0.0f));
          float4 n2 = g3SampleQuadNormal(normalMap, normalMapSampler, input.world_position.xz, scale, float2(0.0f, 1.0f));
          float4 n3 = g3SampleQuadNormal(normalMap, normalMapSampler, input.world_position.xz, scale, float2(1.0f, 1.0f));
          float4 nm = n0 * w.r + n1 * w.g + n2 * w.b + n3 * w.a;
          float3 tsN = nm.xyz * 2.0f - 1.0f;
          tsN.xy *= physical[0].w * 1.45f;
          float3 T = normalize(float3(1.0f, -geomN.x / max(geomN.y, 0.2f), 0.0f));
          float3 B = normalize(cross(geomN, T));
          N = normalize(T * tsN.x + B * tsN.y + geomN * max(tsN.z, 0.1f));
          microShadow = mix(0.74f, 1.0f, nm.a);
        }

        albedo *= 0.92f + 0.16f * g3Fbm(input.world_position.xz * 0.045f);
        float rough = 0.82f;
        if (user_parameters.w > 0.5f) {
          float wet = 1.0f - smoothstep(-0.08f, 0.42f, input.world_position.y - user_parameters.z);
          albedo *= mix(1.0f, 0.64f, wet);
          rough = mix(rough, 0.16f, wet);
        }

        float3 V = normalize(garnetEyePosition(garnet_environment) - input.world_position);
        float3 amb = garnetAmbient(garnet_environment);
        float3 skyFill = amb * float3(0.82f, 0.96f, 1.18f);
        float3 groundBounce = amb * float3(1.02f, 0.90f, 0.74f) * 0.75f;
        float3 hemiAmb = mix(groundBounce, skyFill, N.y * 0.5f + 0.5f) * microShadow;
        float3 direct = float3(0.0f);
        float3 specTotal = float3(0.0f);
        float mainSunMask = 0.0f;
        int count = garnetLightCount(garnet_environment);
        bool shadowed = false;
        for (int i = 0; i < 8; i++) {
          if (i >= count) break;
          float3 L, rad;
          garnetLight(GARNET_LIGHTS, i, input.world_position, L, rad);
          float vis = 1.0f;
          if (!shadowed && garnetDirectional(garnet_environment, i)) {
            vis = garnetShadowPCSS(GARNET_SHADOW_CASCADE, input.world_position, geomN, L, input.position.xy);
            shadowed = true;
            mainSunMask = clamp(max(dot(N, L), 0.0f) * vis * microShadow, 0.0f, 1.0f);
          }
          float ndl = max(dot(N, L), 0.0f);
          direct += rad * ndl * vis * microShadow;
          float3 H = normalize(L + V);
          float specPow = mix(64.0f, 14.0f, rough);
          float spec = pow(max(dot(N, H), 0.0f), specPow) * (1.0f - rough * 0.85f) * 0.28f;
          specTotal += rad * spec * vis * step(0.001f, ndl);
        }
        float3 shadedAlbedo = mix(albedo * float3(0.78f, 0.90f, 1.14f), albedo, smoothstep(0.0f, 0.55f, mainSunMask));
        float3 lit = shadedAlbedo * (hemiAmb + direct) + specTotal;
        lit = garnetFog(garnet_environment, lit, input.world_position);
        return float4(lit, 1.0f);
      }
      MSL
    )

    # Volumetric stylized water shader using scene-depth bathymetry, Beer-Lambert
    # absorption, wave-crest SSS, Schlick Fresnel + planar reflection, contact foam,
    # and cascaded PCSS shadows.
    # base = planar reflection texture (auto-bound when receives_planar_reflection: true)
    # color (material tint) = shallow water color; emission.rgb = deep water color
    # userParameters: (waveScale, foamDistance, reflectionStrength, clarity)
    STYLIZED_WATER_PROGRAM = Fragment3D.new(
      glsl: <<-GLSL,
      #version 330 core
      #{LIGHTING_GLSL}
      #{COMMON_GLSL}
      in vec3 worldPosition;
      out vec4 pixel;
      uniform sampler2D base;
      uniform vec4 tint;
      uniform vec4 userParameters;
      uniform vec4 emission;

      void main() {
        garnetClip(worldPosition);
        float t = garnetTime();
        vec2 wp = worldPosition.xz;
        float wScale = max(userParameters.x, 0.2);

        float w1 = sin(wp.x * 0.48 * wScale + wp.y * 0.31 * wScale + t * 1.45);
        float w2 = cos(wp.x * 0.83 * wScale - wp.y * 0.67 * wScale - t * 1.85);
        float w3 = g3Noise2D(wp * 0.42 * wScale + vec2(t * 0.28, -t * 0.21)) * 2.0 - 1.0;
        vec3 N = normalize(vec3((w1 * 0.045 + w3 * 0.04) * wScale, 1.0, (w2 * 0.045 - w3 * 0.035) * wScale));

        vec3 V = normalize(garnetEyePosition() - worldPosition);
        float depth = garnetSceneDepthDistance(gl_FragCoord.xy, worldPosition);
        float clarity = max(userParameters.w, 0.25);
        float absorb = 1.0 - exp(-depth / clarity);

        vec3 shallowCol = tint.rgb;
        vec3 deepCol = length(emission.rgb) > 0.001 ? emission.rgb : tint.rgb * 0.22;
        vec3 waterCol = mix(shallowCol, deepCol, absorb);

        // Caustics in shallow water
        float caustic = pow(g3Noise2D(wp * 0.95 + vec2(t * 0.35, t * 0.22)) * g3Noise2D(wp * 1.3 - vec2(t * 0.28, -t * 0.31)), 1.5);
        waterCol += shallowCol * caustic * (1.0 - absorb) * 1.25;

        // Primary sun lighting + sparkle + crest SSS + cascaded shadows
        vec3 sunDir = normalize(vec3(0.4, 0.8, 0.4));
        vec3 sunRad = vec3(1.0);
        float vis = 1.0;
        int count = garnetLightCount();
        for (int i = 0; i < 8; i++) {
          if (i >= count) break;
          if (garnetDirectional(i)) {
            garnetLight(i, worldPosition, sunDir, sunRad);
            vis = garnetShadowPCSS(worldPosition, vec3(0.0, 1.0, 0.0), sunDir, gl_FragCoord.xy);
            break;
          }
        }
        float ndl = max(dot(N, sunDir), 0.0);
        waterCol *= (garnetAmbient() + sunRad * (0.45 + 0.55 * ndl) * vis);

        // Wave crest subsurface scattering
        float crest = clamp((w1 + w2) * 0.35 + 0.35, 0.0, 1.0);
        float sss = pow(clamp(dot(V, -sunDir + N * 0.45), 0.0, 1.0), 3.0) * crest * vis;
        waterCol += shallowCol * sunRad * sss * 0.45;

        // Fresnel + planar reflection (unpremultiplied, with coastal sky fallback where refl.a == 0)
        float fresnel = 0.04 + 0.96 * pow(1.0 - max(dot(N, V), 0.0), 4.2);
        vec2 reflUV = clamp(gl_FragCoord.xy * sceneDepthParams.xy + N.xz * 0.035, vec2(0.002), vec2(0.998));
        vec4 planarRefl = texture(base, reflUV);
        float reflAlpha = clamp(planarRefl.a, 0.0, 1.0);
        vec3 skyFallback = mix(garnetAmbient() * 1.85, shallowCol * 0.95 + sunRad * 0.35, 0.55);
        vec3 reflRgb = reflAlpha > 0.005 ? (planarRefl.rgb / reflAlpha) : skyFallback;
        vec3 envCol = mix(skyFallback, reflRgb, reflAlpha);
        float reflMix = clamp((mix(0.06, 0.28, reflAlpha) + fresnel * userParameters.z) * smoothstep(0.04, 0.35, depth), 0.0, 0.78);
        vec3 lit = mix(waterCol, envCol, reflMix);

        // Sun specular glints
        vec3 H = normalize(sunDir + V);
        float sparkle = pow(max(dot(N, H), 0.0), 180.0) * vis * 2.4;
        lit += sunRad * sparkle;

        // Depth-feathered shoreline contact foam
        float foamDist = max(userParameters.y, 0.05);
        float foamNoise = g3Noise2D(wp * 1.9 + vec2(t * 0.4, -t * 0.3));
        float foam = (1.0 - smoothstep(0.0, foamDist, depth)) * smoothstep(0.28, 0.65, foamNoise + (1.0 - depth / foamDist) * 0.55);
        lit = mix(lit, vec3(0.96, 0.98, 1.0) * (garnetAmbient() + sunRad * 0.7), clamp(foam, 0.0, 0.92));

        float alpha = clamp(mix(0.32, 0.96, absorb) + foam * 0.65 + fresnel * 0.25, 0.0, 1.0);
        lit = garnetFog(lit, worldPosition);
        pixel = vec4(lit * alpha, alpha);
      }
      GLSL
      metal: <<-MSL,
      #{COMMON_METAL}
      fragment float4 mesh3d_fragment(Mesh3DVertex input [[stage_in]],
                                      texture2d<float> base [[texture(0)]],
                                      sampler filtering [[sampler(0)]],
                                      constant float4 &user_parameters [[buffer(4)]],
                                      constant float4 *physical [[buffer(7)]],
                                      GARNET_LIGHTING_PARAMETERS) {
        if (garnetClipped(GARNET_CLIP, input.world_position)) discard_fragment();
        float t = garnetTime(GARNET_SCENE_ENV);
        float2 wp = input.world_position.xz;
        float wScale = max(user_parameters.x, 0.2f);

        float w1 = sin(wp.x * 0.48f * wScale + wp.y * 0.31f * wScale + t * 1.45f);
        float w2 = cos(wp.x * 0.83f * wScale - wp.y * 0.67f * wScale - t * 1.85f);
        float w3 = g3Noise2D(wp * 0.42f * wScale + float2(t * 0.28f, -t * 0.21f)) * 2.0f - 1.0f;
        float3 N = normalize(float3((w1 * 0.045f + w3 * 0.04f) * wScale, 1.0f, (w2 * 0.045f - w3 * 0.035f) * wScale));

        float3 V = normalize(garnetEyePosition(garnet_environment) - input.world_position);
        float depth = garnetSceneDepthDistance(GARNET_SCENE_DEPTH, input.position.xy, input.world_position);
        float clarity = max(user_parameters.w, 0.25f);
        float absorb = 1.0f - exp(-depth / clarity);

        float3 shallowCol = input.color;
        float3 deepCol = length(physical[1].rgb) > 0.001f ? physical[1].rgb : input.color * 0.22f;
        float3 waterCol = mix(shallowCol, deepCol, absorb);

        float caustic = pow(g3Noise2D(wp * 0.95f + float2(t * 0.35f, t * 0.22f)) * g3Noise2D(wp * 1.3f - float2(t * 0.28f, -t * 0.31f)), 1.5f);
        waterCol += shallowCol * caustic * (1.0f - absorb) * 1.25f;

        float3 sunDir = normalize(float3(0.4f, 0.8f, 0.4f));
        float3 sunRad = float3(1.0f);
        float vis = 1.0f;
        int count = garnetLightCount(garnet_environment);
        for (int i = 0; i < 8; i++) {
          if (i >= count) break;
          if (garnetDirectional(garnet_environment, i)) {
            garnetLight(GARNET_LIGHTS, i, input.world_position, sunDir, sunRad);
            vis = garnetShadowPCSS(GARNET_SHADOW_CASCADE, input.world_position, float3(0.0f, 1.0f, 0.0f), sunDir, input.position.xy);
            break;
          }
        }
        float ndl = max(dot(N, sunDir), 0.0f);
        waterCol *= (garnetAmbient(garnet_environment) + sunRad * (0.45f + 0.55f * ndl) * vis);

        float crest = clamp((w1 + w2) * 0.35f + 0.35f, 0.0f, 1.0f);
        float sss = pow(clamp(dot(V, -sunDir + N * 0.45f), 0.0f, 1.0f), 3.0f) * crest * vis;
        waterCol += shallowCol * sunRad * sss * 0.45f;

        float fresnel = 0.04f + 0.96f * pow(1.0f - max(dot(N, V), 0.0f), 4.2f);
        float2 reflUV = clamp(input.position.xy * garnet_scene_depth_params.xy + N.xz * 0.035f, float2(0.002f), float2(0.998f));
        float4 planarRefl = base.sample(filtering, reflUV);
        float reflAlpha = clamp(planarRefl.a, 0.0f, 1.0f);
        float3 skyFallback = mix(garnetAmbient(garnet_environment) * 1.85f, shallowCol * 0.95f + sunRad * 0.35f, 0.55f);
        float3 reflRgb = reflAlpha > 0.005f ? (planarRefl.rgb / reflAlpha) : skyFallback;
        float3 envCol = mix(skyFallback, reflRgb, reflAlpha);
        float reflMix = clamp((mix(0.06f, 0.28f, reflAlpha) + fresnel * user_parameters.z) * smoothstep(0.04f, 0.35f, depth), 0.0f, 0.78f);
        float3 lit = mix(waterCol, envCol, reflMix);

        float3 H = normalize(sunDir + V);
        float sparkle = pow(max(dot(N, H), 0.0f), 180.0f) * vis * 2.4f;
        lit += sunRad * sparkle;

        float foamDist = max(user_parameters.y, 0.05f);
        float foamNoise = g3Noise2D(wp * 1.9f + float2(t * 0.4f, -t * 0.3f));
        float foam = (1.0f - smoothstep(0.0f, foamDist, depth)) * smoothstep(0.28f, 0.65f, foamNoise + (1.0f - depth / foamDist) * 0.55f);
        lit = mix(lit, float3(0.96f, 0.98f, 1.0f) * (garnetAmbient(garnet_environment) + sunRad * 0.7f), clamp(foam, 0.0f, 0.92f));

        float alpha = clamp(mix(0.32f, 0.96f, absorb) + foam * 0.65f + fresnel * 0.25f, 0.0f, 1.0f);
        lit = garnetFog(garnet_environment, lit, input.world_position);
        return float4(lit * alpha, alpha);
      }
      MSL
    )

    # Wind-animated foliage/grass/seaweed shader driven by Environment3D#time,
    # #wind_direction, #wind_strength, and #interactor (for interactive grass parting).
    # userParameters: (mode: 0=grass 1=canopy 2=seaweed, swayAmplitude, translucency, unused)
    FOLIAGE_WIND_PROGRAM = Fragment3D.new(
      glsl: <<-GLSL,
      #version 330 core
      #{LIGHTING_GLSL}
      in vec3 worldPosition;
      in vec3 worldNormal;
      in vec2 texcoord;
      in vec4 vertexColor;
      uniform sampler2D base;
      uniform vec4 tint;
      uniform int alphaMode;
      uniform float cutoff;
      uniform bool premultiplied;
      uniform bool bottomUp;
      uniform vec4 uvU;
      uniform vec4 uvV;
      uniform vec4 userParameters;
      out vec4 pixel;

      void main() {
        garnetClip(worldPosition);
        float t = garnetTime();
        vec4 wind = garnetWind();
        vec4 inter = garnetInteractor();
        float mode = userParameters.x;
        float amp = max(userParameters.y, 0.02) * max(wind.w, 0.35);

        vec2 localUV = texcoord;
        if (mode < 0.5) {
          // Grass: root-anchored quadratic sway + interactive radial player parting
          float tip = clamp(1.0 - localUV.y, 0.0, 1.0);
          float bend = tip * tip;
          float gust = sin(t * 2.2 + dot(worldPosition.xz, wind.yz) * 0.45) * 0.065 * amp;
          float push = 0.0;
          if (inter.w > 0.01) {
            vec2 delta = worldPosition.xz - inter.xz;
            float dist = length(delta);
            float factor = 1.0 - smoothstep(0.0, inter.w, dist);
            push = sign(delta.x + 1e-4) * factor * 0.22;
          }
          localUV.x = clamp(localUV.x + (gust + push) * bend, 0.002, 0.998);
        } else if (mode < 1.5) {
          // Canopy: soft radial leaf flutter
          vec2 off = localUV - 0.5;
          float r = length(off);
          float flutter = sin(t * 2.6 + worldPosition.x * 0.7 + worldPosition.z * 0.5) * 0.032 * amp * r;
          localUV = clamp(localUV + vec2(flutter, flutter * 0.6), 0.002, 0.998);
        } else {
          // Underwater seaweed: fluid traveling S-wave
          float tip = clamp(1.0 - localUV.y, 0.0, 1.0);
          float sway = sin(t * 1.9 + worldPosition.x * 0.6 - tip * 3.2) * 0.11 * amp * tip;
          localUV.x = clamp(localUV.x + sway, 0.002, 0.998);
        }

        vec3 p = vec3(localUV, 1.0);
        vec2 uv = vec2(dot(uvU.xyz, p), dot(uvV.xyz, p));
        if (bottomUp) uv.y = 1.0 - uv.y;
        vec4 texel = texture(base, uv);
        if (premultiplied && texel.a > 0.0) texel.rgb /= texel.a;
        float alpha = tint.a * texel.a * vertexColor.a;
        if (alphaMode == 1 && alpha < cutoff) discard;

        vec3 albedo = texel.rgb * tint.rgb * vertexColor.rgb;
        if (mode < 0.5) {
          albedo *= mix(0.72, 0.96, clamp(1.0 - localUV.y, 0.0, 1.0));
        }
        vec3 N = length(worldNormal) > 1e-4 ? normalize(worldNormal) : vec3(0.0, 1.0, 0.0);
        vec3 V = normalize(garnetEyePosition() - worldPosition);
        vec3 lit = albedo * garnetAmbient();
        int count = garnetLightCount();
        bool shadowed = false;
        for (int i = 0; i < 8; i++) {
          if (i >= count) break;
          vec3 L;
          vec3 rad;
          garnetLight(i, worldPosition, L, rad);
          float vis = 1.0;
          if (!shadowed && garnetDirectional(i)) {
            vis = garnetShadowPCSS(worldPosition, N, L, gl_FragCoord.xy);
            shadowed = true;
          }
          float ndl = max((dot(N, L) + 0.35) / 1.35, 0.0);
          float back = pow(clamp(dot(V, -L), 0.0, 1.0), 2.5) * userParameters.z;
          lit += albedo * rad * (ndl + back) * vis;
        }
        lit = garnetFog(lit, worldPosition);
        pixel = vec4(lit * alpha, alpha);
      }
      GLSL
      metal: <<-MSL,
      fragment float4 mesh3d_fragment(Mesh3DVertex input [[stage_in]],
                                      texture2d<float> base [[texture(0)]],
                                      sampler filtering [[sampler(0)]],
                                      constant float4 &material [[buffer(0)]],
                                      constant float2 &surface [[buffer(1)]],
                                      constant float4 *uv_transform [[buffer(2)]],
                                      constant float4 &user_parameters [[buffer(4)]],
                                      GARNET_LIGHTING_PARAMETERS) {
        if (garnetClipped(GARNET_CLIP, input.world_position)) discard_fragment();
        float t = garnetTime(GARNET_SCENE_ENV);
        float4 wind = garnetWind(GARNET_SCENE_ENV);
        float4 inter = garnetInteractor(GARNET_SCENE_ENV);
        float mode = user_parameters.x;
        float amp = max(user_parameters.y, 0.02f) * max(wind.w, 0.35f);

        float2 localUV = input.uv;
        if (mode < 0.5f) {
          float tip = clamp(1.0f - localUV.y, 0.0f, 1.0f);
          float bend = tip * tip;
          float gust = sin(t * 2.2f + dot(input.world_position.xz, wind.yz) * 0.45f) * 0.065f * amp;
          float push = 0.0f;
          if (inter.w > 0.01f) {
            float2 delta = input.world_position.xz - inter.xz;
            float dist = length(delta);
            float factor = 1.0f - smoothstep(0.0f, inter.w, dist);
            push = (delta.x >= 0.0f ? 1.0f : -1.0f) * factor * 0.22f;
          }
          localUV.x = clamp(localUV.x + (gust + push) * bend, 0.002f, 0.998f);
        } else if (mode < 1.5f) {
          float2 off = localUV - 0.5f;
          float r = length(off);
          float flutter = sin(t * 2.6f + input.world_position.x * 0.7f + input.world_position.z * 0.5f) * 0.032f * amp * r;
          localUV = clamp(localUV + float2(flutter, flutter * 0.6f), 0.002f, 0.998f);
        } else {
          float tip = clamp(1.0f - localUV.y, 0.0f, 1.0f);
          float sway = sin(t * 1.9f + input.world_position.x * 0.6f - tip * 3.2f) * 0.11f * amp * tip;
          localUV.x = clamp(localUV.x + sway, 0.002f, 0.998f);
        }

        float3 p = float3(localUV, 1.0f);
        float2 uv = float2(dot(uv_transform[0].xyz, p), dot(uv_transform[1].xyz, p));
        float4 texel = base.sample(filtering, uv);
        if (surface.x > 0.5f && texel.a > 0.0f) texel.rgb /= texel.a;
        float alpha = material.x * texel.a * input.vertex_color.a;
        if (material.y == 1.0f && alpha < material.z) discard_fragment();

        float3 albedo = texel.rgb * input.color * input.vertex_color.rgb;
        if (mode < 0.5f) {
          albedo *= mix(0.72f, 0.96f, clamp(1.0f - localUV.y, 0.0f, 1.0f));
        }
        float3 N = length(input.normal) > 1e-4f ? normalize(input.normal) : float3(0.0f, 1.0f, 0.0f);
        float3 V = normalize(garnetEyePosition(garnet_environment) - input.world_position);
        float3 lit = albedo * garnetAmbient(garnet_environment);
        int count = garnetLightCount(garnet_environment);
        bool shadowed = false;
        for (int i = 0; i < 8; i++) {
          if (i >= count) break;
          float3 L, rad;
          garnetLight(GARNET_LIGHTS, i, input.world_position, L, rad);
          float vis = 1.0f;
          if (!shadowed && garnetDirectional(garnet_environment, i)) {
            vis = garnetShadowPCSS(GARNET_SHADOW_CASCADE, input.world_position, N, L, input.position.xy);
            shadowed = true;
          }
          float ndl = max((dot(N, L) + 0.35f) / 1.35f, 0.0f);
          float back = pow(clamp(dot(V, -L), 0.0f, 1.0f), 2.5f) * user_parameters.z;
          lit += albedo * rad * (ndl + back) * vis;
        }
        lit = garnetFog(garnet_environment, lit, input.world_position);
        return float4(lit * alpha, alpha);
      }
      MSL
    )

    # Procedural HDR fire/spark/smoke/ember particle shader with soft scene-depth feathering.
    # userParameters: (kind: 0=flame 1=spark 2=smoke 3=ember, age01, seed, intensity)
    FIRE_PARTICLE_PROGRAM = Fragment3D.new(
      glsl: <<-GLSL,
      #version 330 core
      #{LIGHTING_GLSL}
      #{COMMON_GLSL}
      in vec3 worldPosition;
      in vec2 texcoord;
      uniform vec4 tint;
      uniform vec4 userParameters;
      out vec4 pixel;

      void main() {
        garnetClip(worldPosition);
        float t = garnetTime();
        float kind = userParameters.x;
        float age = clamp(userParameters.y, 0.0, 1.0);
        float seed = userParameters.z;
        float intensity = max(userParameters.w, 0.1);
        float soft = garnetSoftFade(gl_FragCoord.xy, worldPosition, sceneDepthParams.z);
        vec2 q = texcoord * 2.0 - 1.0;

        vec3 col = vec3(0.0);
        float alpha = 0.0;
        if (kind < 0.5) {
          // Blackbody flame tongue
          float wobble = sin(t * 9.5 + q.y * 4.5 + seed * 11.0) * 0.18 * (1.0 - texcoord.y);
          vec2 fp = vec2((q.x + wobble) * mix(1.5, 0.85, texcoord.y), q.y);
          float n = g3Noise2D(vec2(texcoord.x * 3.5 + seed, texcoord.y * 4.5 - t * 4.2));
          float shape = smoothstep(1.0, 0.12, length(fp) + (n - 0.5) * 0.45);
          float life = sin(age * 3.14159) * (1.0 - age * 0.35);
          alpha = shape * life * soft;
          float heat = clamp(shape * (1.15 - age * 0.55), 0.0, 1.0);
          col = mix(vec3(1.4, 0.28, 0.04), vec3(2.8, 1.75, 0.65), heat) * tint.rgb * intensity;
        } else if (kind < 1.5) {
          // Twinkling HDR spark
          float d = length(q);
          float twinkle = 0.6 + 0.4 * sin(t * 22.0 + seed * 37.0);
          alpha = smoothstep(1.0, 0.05, d) * (1.0 - age) * twinkle * soft;
          col = vec3(3.2, 1.85, 0.55) * tint.rgb * intensity;
        } else if (kind < 2.5) {
          // Soft under-lit smoke wisp
          float n = g3Fbm(texcoord * 3.2 + vec2(seed * 4.0, -t * 0.6));
          float d = length(q);
          alpha = smoothstep(1.0, 0.15, d + (n - 0.5) * 0.4) * sin(age * 3.14159) * 0.42 * soft;
          col = mix(vec3(0.28, 0.18, 0.14), vec3(0.22, 0.24, 0.28), age) * tint.rgb * intensity;
        } else {
          // Pulsing ember coal bed
          float pulse = 0.78 + 0.22 * sin(t * 3.2 + seed * 7.0);
          float n = g3Noise2D(texcoord * 6.0 + vec2(seed, t * 0.25));
          alpha = smoothstep(1.0, 0.2, length(q)) * soft;
          col = mix(vec3(0.6, 0.08, 0.02), vec3(2.4, 0.85, 0.18), n * pulse) * tint.rgb * intensity;
        }
        if (alpha <= 0.002) discard;
        pixel = vec4(col * alpha, alpha);
      }
      GLSL
      metal: <<-MSL,
      #{COMMON_METAL}
      fragment float4 mesh3d_fragment(Mesh3DVertex input [[stage_in]],
                                      constant float4 &user_parameters [[buffer(4)]],
                                      GARNET_LIGHTING_PARAMETERS) {
        if (garnetClipped(GARNET_CLIP, input.world_position)) discard_fragment();
        float t = garnetTime(GARNET_SCENE_ENV);
        float kind = user_parameters.x;
        float age = clamp(user_parameters.y, 0.0f, 1.0f);
        float seed = user_parameters.z;
        float intensity = max(user_parameters.w, 0.1f);
        float soft = garnetSoftFade(GARNET_SCENE_DEPTH, input.position.xy, input.world_position, garnet_scene_depth_params.z);
        float2 q = input.uv * 2.0f - 1.0f;

        float3 col = float3(0.0f);
        float alpha = 0.0f;
        if (kind < 0.5f) {
          float wobble = sin(t * 9.5f + q.y * 4.5f + seed * 11.0f) * 0.18f * (1.0f - input.uv.y);
          float2 fp = float2((q.x + wobble) * mix(1.5f, 0.85f, input.uv.y), q.y);
          float n = g3Noise2D(float2(input.uv.x * 3.5f + seed, input.uv.y * 4.5f - t * 4.2f));
          float shape = smoothstep(1.0f, 0.12f, length(fp) + (n - 0.5f) * 0.45f);
          float life = sin(age * 3.14159f) * (1.0f - age * 0.35f);
          alpha = shape * life * soft;
          float heat = clamp(shape * (1.15f - age * 0.55f), 0.0f, 1.0f);
          col = mix(float3(1.4f, 0.28f, 0.04f), float3(2.8f, 1.75f, 0.65f), heat) * input.color * intensity;
        } else if (kind < 1.5f) {
          float d = length(q);
          float twinkle = 0.6f + 0.4f * sin(t * 22.0f + seed * 37.0f);
          alpha = smoothstep(1.0f, 0.05f, d) * (1.0f - age) * twinkle * soft;
          col = float3(3.2f, 1.85f, 0.55f) * input.color * intensity;
        } else if (kind < 2.5f) {
          float n = g3Fbm(input.uv * 3.2f + float2(seed * 4.0f, -t * 0.6f));
          float d = length(q);
          alpha = smoothstep(1.0f, 0.15f, d + (n - 0.5f) * 0.4f) * sin(age * 3.14159f) * 0.42f * soft;
          col = mix(float3(0.28f, 0.18f, 0.14f), float3(0.22f, 0.24f, 0.28f), age) * input.color * intensity;
        } else {
          float pulse = 0.78f + 0.22f * sin(t * 3.2f + seed * 7.0f);
          float n = g3Noise2D(input.uv * 6.0f + float2(seed, t * 0.25f));
          alpha = smoothstep(1.0f, 0.2f, length(q)) * soft;
          col = mix(float3(0.6f, 0.08f, 0.02f), float3(2.4f, 0.85f, 0.18f), n * pulse) * input.color * intensity;
        }
        if (alpha <= 0.002f) discard_fragment();
        return float4(col * alpha, alpha);
      }
      MSL
    )

    # Volumetric sunbeam / god-ray ribbon shader using real additive blending,
    # soft depth feathering, view-angle grazing fade, and parameterized tint.
    # userParameters: (intensity, seed, dustStrength, unused)
    LIGHT_SHAFT_PROGRAM = Fragment3D.new(
      glsl: <<-GLSL,
      #version 330 core
      #{LIGHTING_GLSL}
      #{COMMON_GLSL}
      in vec3 worldPosition;
      in vec3 worldNormal;
      in vec2 texcoord;
      uniform vec4 tint;
      uniform vec4 userParameters;
      out vec4 pixel;

      void main() {
        garnetClip(worldPosition);
        float t = garnetTime();
        float intensity = max(userParameters.x, 0.0);
        float seed = userParameters.y;
        float dustAmt = userParameters.z;

        float lateral = (texcoord.x - 0.5) * 2.0;
        float beam = exp(-lateral * lateral * 3.6);
        float vert = smoothstep(0.0, 0.22, texcoord.y) * smoothstep(1.0, 0.15, texcoord.y);
        float dapple = 0.78 + 0.22 * sin(texcoord.x * 8.5 + t * 0.55 + seed * 5.0);
        float dust = 1.0 + dustAmt * g3Noise2D(vec2(texcoord.x * 4.0 + seed, texcoord.y * 5.0 - t * 0.28));

        vec3 N = length(worldNormal) > 1e-4 ? normalize(worldNormal) : vec3(0.0, 0.0, 1.0);
        vec3 V = normalize(garnetEyePosition() - worldPosition);
        float grazing = smoothstep(0.05, 0.45, abs(dot(N, V)));
        float soft = garnetSoftFade(gl_FragCoord.xy, worldPosition, sceneDepthParams.z);

        float alpha = beam * vert * dapple * dust * grazing * soft * intensity;
        if (alpha <= 0.001) discard;
        pixel = vec4(tint.rgb * alpha, alpha);
      }
      GLSL
      metal: <<-MSL,
      #{COMMON_METAL}
      fragment float4 mesh3d_fragment(Mesh3DVertex input [[stage_in]],
                                      constant float4 &user_parameters [[buffer(4)]],
                                      GARNET_LIGHTING_PARAMETERS) {
        if (garnetClipped(GARNET_CLIP, input.world_position)) discard_fragment();
        float t = garnetTime(GARNET_SCENE_ENV);
        float intensity = max(user_parameters.x, 0.0f);
        float seed = user_parameters.y;
        float dustAmt = user_parameters.z;

        float lateral = (input.uv.x - 0.5f) * 2.0f;
        float beam = exp(-lateral * lateral * 3.6f);
        float vert = smoothstep(0.0f, 0.22f, input.uv.y) * smoothstep(1.0f, 0.15f, input.uv.y);
        float dapple = 0.78f + 0.22f * sin(input.uv.x * 8.5f + t * 0.55f + seed * 5.0f);
        float dust = 1.0f + dustAmt * g3Noise2D(float2(input.uv.x * 4.0f + seed, input.uv.y * 5.0f - t * 0.28f));

        float3 N = length(input.normal) > 1e-4f ? normalize(input.normal) : float3(0.0f, 0.0f, 1.0f);
        float3 V = normalize(garnetEyePosition(garnet_environment) - input.world_position);
        float grazing = smoothstep(0.05f, 0.45f, abs(dot(N, V)));
        float soft = garnetSoftFade(GARNET_SCENE_DEPTH, input.position.xy, input.world_position, garnet_scene_depth_params.z);

        float alpha = beam * vert * dapple * dust * grazing * soft * intensity;
        if (alpha <= 0.001f) discard_fragment();
        return float4(input.color * alpha, alpha);
      }
      MSL
    )

    def self.stylized_lit(texture : Texture? = nil, *,
                          normal_height_map : Texture? = nil,
                          roughness : Number = 0.65_f32,
                          normal_scale : Number = 1_f32,
                          pom_depth : Number = 0_f32,
                          specular_strength : Number = 0.35_f32,
                          world_variation : Number = 0.08_f32,
                          water_y : Float32? = nil,
                          tint : Garnet::Color = Garnet::Color::WHITE,
                          emission : Garnet::Color = Garnet::Color::BLACK,
                          sampler : Sampler3D = Sampler3D.trilinear(Wrap3D::Repeat, Wrap3D::Repeat, anisotropy: 4),
                          alpha : Alpha3D = Alpha3D::Opaque,
                          cutoff : Number = 0.5_f32,
                          double_sided : Bool = true,
                          casts_shadow : Bool = true) : Material3D
      normal_entry = normal_height_map.try { |tex| MaterialMap3D.new(tex, sampler) }
      phys = PhysicalMaterial3D.new(0_f32, roughness, emission,
        normal_map: normal_entry, normal_scale: normal_scale, occlusion_strength: pom_depth.to_f32.clamp(0_f32, 1_f32))
      params = StaticArray[water_y || 0_f32, water_y ? 1_f32 : 0_f32, specular_strength.to_f32, world_variation.to_f32]
      Material3D.new(tint, texture, sampler, alpha, cutoff, false, double_sided,
        program: STYLIZED_LIT_PROGRAM, parameters: params, casts_shadow: casts_shadow, physical: phys)
    end

    def self.lit_sprite(texture : Texture? = nil, *,
                        region : TextureRegion? = nil,
                        tint : Garnet::Color = Garnet::Color::WHITE,
                        cutoff : Number = 0.45_f32,
                        wrap_amount : Number = 0.55_f32,
                        rim_strength : Number = 0.22_f32,
                        shadow_strength : Number = 0.65_f32,
                        casts_shadow : Bool = true,
                        sampler : Sampler3D = Sampler3D.new(filter: :nearest)) : Material3D
      params = StaticArray[wrap_amount.to_f32, rim_strength.to_f32, shadow_strength.to_f32, 0_f32]
      Material3D.new(tint, texture, sampler, Alpha3D::Cutout, cutoff, false, true,
        region: region, program: LIT_SPRITE_PROGRAM, parameters: params, casts_shadow: casts_shadow)
    end

    def self.terrain_splat(atlas : Texture, splat_map : Texture, *,
                           normal_atlas : Texture? = nil,
                           normal_scale : Number = 0.85_f32,
                           tile_scale : Number = 0.22_f32,
                           cliff_slope : Number = 0.28_f32,
                           water_y : Float32? = nil,
                           tint : Garnet::Color = Garnet::Color::WHITE,
                           sampler : Sampler3D = Sampler3D.trilinear(Wrap3D::Clamp, Wrap3D::Clamp, anisotropy: 4)) : Material3D
      splat_entry = MaterialMap3D.new(splat_map, Sampler3D.new(Filter::Linear, Wrap3D::Clamp, Wrap3D::Clamp))
      normal_entry = normal_atlas.try { |tex| MaterialMap3D.new(tex, Sampler3D.trilinear(Wrap3D::Clamp, Wrap3D::Clamp, anisotropy: 4)) }
      phys = PhysicalMaterial3D.new(0_f32, 0.85_f32, normal_map: normal_entry, normal_scale: normal_scale, occlusion_map: splat_entry)
      params = StaticArray[tile_scale.to_f32, cliff_slope.to_f32, water_y || 0_f32, water_y ? 1_f32 : 0_f32]
      Material3D.new(tint, atlas, sampler, Alpha3D::Opaque, 0.5_f32, false, false,
        program: TERRAIN_SPLAT_PROGRAM, parameters: params, casts_shadow: false, physical: phys)
    end

    def self.stylized_water(*,
                            shallow_color : Garnet::Color = Garnet::Color.srgb(0.18_f32, 0.68_f32, 0.64_f32),
                            deep_color : Garnet::Color = Garnet::Color.srgb(0.04_f32, 0.20_f32, 0.34_f32),
                            wave_scale : Number = 1.0_f32,
                            foam_distance : Number = 0.85_f32,
                            reflection_strength : Number = 0.65_f32,
                            clarity : Number = 3.2_f32,
                            reflection_texture : Texture? = nil) : Material3D
      phys = PhysicalMaterial3D.new(0_f32, 0.08_f32, deep_color)
      params = StaticArray[wave_scale.to_f32, foam_distance.to_f32, reflection_strength.to_f32, clarity.to_f32]
      Material3D.new(shallow_color, reflection_texture, Sampler3D.new(Filter::Linear, Wrap3D::Clamp, Wrap3D::Clamp),
        Alpha3D::Blend, 0.5_f32, false, true,
        program: STYLIZED_WATER_PROGRAM, parameters: params, casts_shadow: false, physical: phys,
        reads_scene_depth: true, depth_write: false, receives_planar_reflection: true)
    end

    def self.foliage_wind(texture : Texture, mode : FoliageMode = FoliageMode::Grass, *,
                          sway_amplitude : Number = 1.0_f32,
                          translucency : Number = 0.35_f32,
                          tint : Garnet::Color = Garnet::Color::WHITE,
                          cutoff : Number = 0.45_f32,
                          casts_shadow : Bool = true,
                          sampler : Sampler3D = Sampler3D.trilinear(Wrap3D::Clamp, Wrap3D::Clamp)) : Material3D
      params = StaticArray[mode.value.to_f32, sway_amplitude.to_f32, translucency.to_f32, 0_f32]
      Material3D.new(tint, texture, sampler, Alpha3D::Cutout, cutoff, false, true,
        program: FOLIAGE_WIND_PROGRAM, parameters: params, casts_shadow: casts_shadow)
    end

    def self.fire_particle(kind : FireParticleKind = FireParticleKind::Flame, *,
                           age : Number = 0.3_f32,
                           seed : Number = 0_f32,
                           intensity : Number = 1.0_f32,
                           soft_depth : Number = 0.45_f32,
                           tint : Garnet::Color = Garnet::Color::WHITE) : Material3D
      alpha_mode = kind.smoke? ? Alpha3D::Blend : Alpha3D::Additive
      params = StaticArray[kind.value.to_f32, age.to_f32, seed.to_f32, intensity.to_f32]
      Material3D.new(tint, nil, Sampler3D.new, alpha_mode, 0.5_f32, true, true,
        program: FIRE_PARTICLE_PROGRAM, parameters: params, casts_shadow: false,
        soft_depth: soft_depth, reads_scene_depth: true, depth_write: false)
    end

    def self.light_shaft(*,
                         tint : Garnet::Color = Garnet::Color.srgb(1.0_f32, 0.90_f32, 0.68_f32),
                         intensity : Number = 0.24_f32,
                         seed : Number = 0_f32,
                         dust_strength : Number = 0.35_f32,
                         soft_depth : Number = 1.2_f32) : Material3D
      params = StaticArray[intensity.to_f32, seed.to_f32, dust_strength.to_f32, 0_f32]
      Material3D.new(tint, nil, Sampler3D.new, Alpha3D::Additive, 0.5_f32, true, true,
        program: LIGHT_SHAFT_PROGRAM, parameters: params, casts_shadow: false,
        soft_depth: soft_depth, reads_scene_depth: true, depth_write: false)
    end
  end
end
