module Garnet::Graphics
  module DynamicTextures(Source)
    # Copies the current pixels of a dynamic texture on its renderer's owner
    # thread. Use the returned texture in retained drawings that must survive
    # later uploads. Both handles remain local to this renderer.
    def pin_texture(texture : Texture) : Texture
      native = dynamic_native(texture)
      self.texture(copy_dynamic(native))
    end

    private def dynamic_native(texture)
      source = texture.resource.source.as?(Source) || raise ArgumentError.new("Expected a dynamic texture")
      check_native(source.native)
      source.native
    end
  end
end
