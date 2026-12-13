module Garnet::Graphics
  enum DirectBlend
    SourceOver
    Additive
    Multiply
    Screen
  end

  enum Filter
    Nearest
    Linear
  end

  # How sampling blends between a texture's mip levels.
  #
  # `None` samples only the full-size level. `Nearest` picks the closest
  # level and `Linear` blends the two closest (trilinear filtering together
  # with linear minification). A mip filter on a texture created without
  # `mipmaps: true` has nothing to blend and samples the full-size level, as
  # `None` does.
  enum MipFilter
    None
    Nearest
    Linear
  end

  # :nodoc:
  # Validates an anisotropy setting shared by `Sampler` and `Sampler3D`.
  def self.check_anisotropy(value : Int32) : Int32
    raise ArgumentError.new("Anisotropy must be in 1..16") unless 1 <= value <= 16
    value
  end

  # Ordinary UV sampling clamps at texture edges.
  # ImagePattern applies its own per-axis addressing within the image tile.
  #
  # *filter* applies to both magnification and minification. *mip* and
  # *anisotropy* (1..16, clamped to what the device supports) only change
  # textures created with `mipmaps: true`, and image patterns always sample
  # their full-size level.
  struct Sampler
    getter filter : Filter
    getter mip : MipFilter
    getter anisotropy : Int32

    def initialize(@filter = Filter::Nearest, *, @mip = MipFilter::None, @anisotropy = 1)
      Graphics.check_anisotropy(anisotropy)
    end

    # Linear filtering blended between mip levels, for minified textures
    # created with `mipmaps: true`.
    def self.trilinear(*, anisotropy : Int32 = 1) : self
      new(Filter::Linear, mip: MipFilter::Linear, anisotropy: anisotropy)
    end
  end

  # Built-in unlit textured material. Custom programs are a subsequent profile.
  struct Material
    getter region : TextureRegion
    getter sampler : Sampler
    getter tint : Garnet::Color
    getter mask : CoverageMask?
    getter gradient : Gradient?
    getter effect : ImageEffect?

    def secondary_texture : Texture?
      mask.try(&.texture) || case pass = effect
      when BlendPass, DisplacementPass then pass.backdrop
      when BloomCombinePass            then pass.bloom
      when DepthOfField                then pass.depth
      when ColorLUT                    then pass.lut
      when ColorGrade                  then pass.lut.try(&.lut) || pass.bloom
      when SSRPass                     then pass.depth
      when TAAPass                     then pass.history
      when MotionBlurPass              then pass.velocity
      when Lighting2DPass              then pass.normal_map
      when CanvasShaderPass            then pass.secondary
      end
    end

    def aux_texture : Texture?
      case pass = effect
      when SSRPass          then pass.normal_roughness
      when TAAPass          then pass.velocity
      when Lighting2DPass   then pass.specular_map
      when CanvasShaderPass then pass.aux
      end
    end

    getter pattern : ImagePattern? = nil

    def initialize(@region : TextureRegion, @sampler = Sampler.new, @tint = Garnet::Color::WHITE, @mask : CoverageMask? = nil, @gradient : Gradient? = nil, @effect : ImageEffect? = nil)
    end

    def initialize(pattern : ImagePattern, @tint = Garnet::Color::WHITE, @mask : CoverageMask? = nil, @gradient : Gradient? = nil, @effect : ImageEffect? = nil)
      @pattern = pattern
      @region = pattern.region
      @sampler = pattern.sampler
    end
  end

  # :nodoc:
  record DrawingScissor, left : Int32, top : Int32, right : Int32, bottom : Int32 do
    def self.from_rectangle(rectangle : RectangleClip, matrix : Garnet::Math::Mat4, target : RenderTarget) : self?
      return unless matrix[0, 1] == 0 && matrix[1, 0] == 0 &&
                    matrix[3, 0] == 0 && matrix[3, 1] == 0 && matrix[3, 3] == 1 &&
                    matrix[0, 0] > 0 && matrix[1, 1] < 0 &&
                    matrix[2, 0] == 0 && matrix[2, 1] == 0 && -1 <= matrix[2, 3] <= 1
      x0, y0 = matrix[0, 3], matrix[1, 3]
      x1 = x0 + matrix[0, 0] * rectangle.width
      y1 = y0 + matrix[1, 1] * rectangle.height
      edges = {(x0 + 1) * target.width * 0.5_f32, (1 - y0) * target.height * 0.5_f32,
               (x1 + 1) * target.width * 0.5_f32, (1 - y1) * target.height * 0.5_f32}
      # At a pixel-center tie, leave edge ownership to triangle rasterization.
      return if edges.any? { |edge| !edge.finite? || (edge - edge.floor - 0.5_f32).abs < 0.01_f32 }
      left, top, right, bottom = edges
      new(left.clamp(0_f32, target.width.to_f32).round.to_i, top.clamp(0_f32, target.height.to_f32).round.to_i,
        right.clamp(0_f32, target.width.to_f32).round.to_i, bottom.clamp(0_f32, target.height.to_f32).round.to_i)
    end

    def intersect(other : self) : self
      self.class.new({left, other.left}.max, {top, other.top}.max, {right, other.right}.min, {bottom, other.bottom}.min)
    end

    def empty? : Bool
      left >= right || top >= bottom
    end
  end

  struct Draw
    property mesh : Mesh
    property material : Material
    property transform : Garnet::Math::Mat4
    property blend : DirectBlend
    # :nodoc:
    property drawing_scissor : DrawingScissor? = nil
    # :nodoc:
    property? transient : Bool = false

    def initialize(@mesh : Mesh, @material : Material, @transform = Garnet::Math::Mat4.identity, @blend = DirectBlend::SourceOver, @transient = false)
    end
  end
end
