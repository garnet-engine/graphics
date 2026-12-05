require "./shaders/draw2d"
require "./shaders/draw2d_post"

module Garnet::Graphics
  # A compiled entry point of a 2D program (`Shaders::Draw2D` or
  # `Shaders::Draw2DPost`); both have the same fields.
  alias Draw2DEntry = Shaders::Draw2D::Entry | Shaders::Draw2DPost::Entry

  # Either a built-in `Draw2DFragment` stage or a custom `Fragment2D` program.
  alias Draw2DStage = Draw2DFragment | Fragment2D

  # The fragment stages of the 2D pipeline. `Draw` is `draw2dFragment`, the
  # draw path (image, mask, tints, gradient and pattern paints); every other
  # member is one image effect's own stage, from `shaders/draw2d.slang` or,
  # for the post resolves, `shaders/draw2d_post.slang`. Every stage pairs
  # with `Shaders::Draw2D::DRAW2D_VERTEX`, reads the shared
  # `Shaders::Draw2D::Draw2D` block and its own parameter block at
  # `Draw2DUniforms::PARAMS_BINDING` (both packed by `Draw2DUniforms`), and
  # binds the same resources (`Shaders::Draw2D::BINDINGS`), so a renderer
  # keeps one pipeline layout and caches one pipeline or program per stage.
  # `ColorGrade` is the fused tone map, color LUT and vignette the pass
  # planner draws for a run of those effects (`Graphics::ColorGrade`).
  enum Draw2DFragment
    Draw           =  0
    ColorMatrix    =  1
    Blur           =  2
    Blend          =  3
    Displacement   =  4
    ToneMap        =  5
    Antialias      =  6
    BloomThreshold =  7
    BloomComposite =  8
    DepthOfField   =  9
    ColorLUT       = 10
    Vignette       = 11
    SSR            = 12
    TAA            = 13
    Upscale        = 14
    Lighting2D     = 15
    ColorGrade     = 16
    MotionBlur     = 17
    MsdfText       = 18

    # The stage (built-in `Draw2DFragment` or custom `Fragment2D`) that draws
    # *material*.
    def self.stage_for(material : Material) : Draw2DStage
      if pass = material.effect.as?(CanvasShaderPass)
        pass.fragment
      else
        for(material.effect)
      end
    end

    # The stage that draws *material*: its effect's, or `Draw` without one.
    # Raises `ArgumentError` for an effect the 2D pipeline cannot draw.
    def self.for(material : Material) : self
      for(material.effect)
    end

    # The effect classes share names with members, so they are qualified.
    # ameba:disable Metrics/CyclomaticComplexity
    def self.for(effect : ImageEffect?) : self
      case effect
      when Nil                        then Draw
      when Graphics::ColorMatrix      then ColorMatrix
      when Graphics::BlurPass         then Blur
      when Graphics::BlendPass        then Blend
      when Graphics::DisplacementPass then Displacement
      when Graphics::ToneMap          then ToneMap
      when Graphics::Antialias        then Antialias
      when Graphics::BloomExtractPass then BloomThreshold
      when Graphics::BloomCombinePass then BloomComposite
      when Graphics::DepthOfField     then DepthOfField
      when Graphics::ColorLUT         then ColorLUT
      when Graphics::Vignette         then Vignette
      when Graphics::SSRPass          then SSR
      when Graphics::TAAPass          then TAA
      when Graphics::UpscalerPass     then Upscale
      when Graphics::Lighting2DPass   then Lighting2D
      when Graphics::ColorGrade       then ColorGrade
      when Graphics::MotionBlurPass   then MotionBlur
      when Graphics::MsdfTextEffect   then MsdfText
      else
        raise ArgumentError.new("Unsupported material effect #{effect.class}")
      end
    end

    # The stage's compiled fragment shader. It reads the `Draw2D` block and
    # the stage's parameter block (`Draw2DUniforms#params`).
    def shader : Draw2DEntry
      case self
      in Draw           then Shaders::Draw2D::DRAW2D_FRAGMENT
      in ColorMatrix    then Shaders::Draw2D::COLOR_MATRIX_FRAGMENT
      in Blur           then Shaders::Draw2D::BLUR_FRAGMENT
      in Blend          then Shaders::Draw2D::BLEND_FRAGMENT
      in Displacement   then Shaders::Draw2D::DISPLACEMENT_FRAGMENT
      in ToneMap        then Shaders::Draw2D::TONE_MAP_FRAGMENT
      in Antialias      then Shaders::Draw2D::ANTIALIAS_FRAGMENT
      in BloomThreshold then Shaders::Draw2D::BLOOM_THRESHOLD_FRAGMENT
      in BloomComposite then Shaders::Draw2D::BLOOM_COMPOSITE_FRAGMENT
      in DepthOfField   then Shaders::Draw2DPost::DEPTH_OF_FIELD_FRAGMENT
      in ColorLUT       then Shaders::Draw2D::COLOR_LUT_FRAGMENT
      in Vignette       then Shaders::Draw2D::VIGNETTE_FRAGMENT
      in SSR            then Shaders::Draw2DPost::SSR_FRAGMENT
      in TAA            then Shaders::Draw2DPost::TAA_FRAGMENT
      in Upscale        then Shaders::Draw2DPost::UPSCALE_FRAGMENT
      in Lighting2D     then Shaders::Draw2DPost::LIGHTING2D_FRAGMENT
      in ColorGrade     then Shaders::Draw2D::COLOR_GRADE_FRAGMENT
      in MotionBlur     then Shaders::Draw2DPost::MOTION_BLUR_FRAGMENT
      in MsdfText       then Shaders::Draw2D::MSDF_TEXT_FRAGMENT
      end
    end
  end
end
