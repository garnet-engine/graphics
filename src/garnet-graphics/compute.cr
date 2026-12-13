require "garnet-math"
require "./render_target"
require "./texture"

module Garnet::Graphics
  # Capability flags exposed by a concrete renderer backend so subsystems
  # (Forward+ lighting, GPU particles, storage instancing) can choose native
  # compute/storage paths on Metal/Vulkan/D3D12 or the Compatibility fallback
  # on OpenGL 3.3 / WebGL2.
  struct RendererFeatures
    getter? compute : Bool
    getter? storage_buffers : Bool
    getter? storage_images : Bool
    getter? ray_tracing : Bool
    getter? mesh_shaders : Bool
    getter max_lights_per_view : Int32
    getter max_instances_per_batch : Int32

    def initialize(*, @compute : Bool = false, @storage_buffers : Bool = false,
                   @storage_images : Bool = false, @ray_tracing : Bool = false,
                   @mesh_shaders : Bool = false, @max_lights_per_view : Int32 = 8,
                   @max_instances_per_batch : Int32 = 32)
      raise ArgumentError.new("max_lights_per_view must be positive") unless @max_lights_per_view > 0
      raise ArgumentError.new("max_instances_per_batch must be positive") unless @max_instances_per_batch > 0
    end

    # OpenGL 3.3 / WebGL2 Compatibility tier (CPU-binned Forward+ fallback).
    def self.compatibility : self
      new(compute: false, storage_buffers: false, storage_images: false,
        max_lights_per_view: 256, max_instances_per_batch: 32)
    end

    # Metal / Vulkan / Direct3D 12 tier with compute shaders and storage buffers.
    def self.modern : self
      new(compute: true, storage_buffers: true, storage_images: true,
        max_lights_per_view: 256, max_instances_per_batch: 4096)
    end
  end

  # GPU structured/byte storage buffer descriptor for compute passes, Forward+
  # light buffers, GPU particle simulation and storage-buffer instancing.
  class StorageBuffer
    getter bytes : Bytes
    getter stride : Int32
    getter? writable : Bool

    def initialize(bytes : Bytes, *, @stride : Int32 = 4, @writable : Bool = false)
      raise ArgumentError.new("StorageBuffer stride must be positive") unless @stride > 0
      raise ArgumentError.new("StorageBuffer size must be a multiple of stride") unless bytes.size % @stride == 0
      @bytes = bytes.dup
    end

    def self.empty(count : Int32, stride : Int32, *, writable : Bool = true) : self
      raise ArgumentError.new("StorageBuffer count must be nonnegative") unless count >= 0
      new(Bytes.new(count * stride), stride: stride, writable: writable)
    end

    def self.from_uint32s(values : Indexable(UInt32), *, writable : Bool = false) : self
      bytes = Bytes.new(values.size * 4)
      values.each_with_index do |val, idx|
        IO::ByteFormat::LittleEndian.encode(val, bytes[idx * 4, 4])
      end
      new(bytes, stride: 4, writable: writable)
    end

    def self.from_floats(values : Indexable(Float32), *, stride : Int32 = 4, writable : Bool = false) : self
      bytes = Bytes.new(values.size * 4)
      values.each_with_index do |val, idx|
        IO::ByteFormat::LittleEndian.encode(val, bytes[idx * 4, 4])
      end
      new(bytes, stride: stride, writable: writable)
    end

    def self.from_matrices(matrices : Indexable(Garnet::Math::Mat4), *, writable : Bool = false) : self
      bytes = Bytes.new(matrices.size * 64)
      matrices.each_with_index do |mat, m_idx|
        base = m_idx * 64
        16.times do |f_idx|
          IO::ByteFormat::LittleEndian.encode(mat.unsafe_fetch(f_idx), bytes[base + f_idx * 4, 4])
        end
      end
      new(bytes, stride: 64, writable: writable)
    end

    def element_count : Int32
      @bytes.size // @stride
    end

    def byte_size : Int32
      @bytes.size
    end
  end

  # Native texture source exposing a compute-written `StorageImage` as a
  # sampleable `Texture` in 2D or 3D materials without CPU readback.
  class StorageImageSource < NativeTextureSource
    getter image : StorageImage

    def initialize(@image : StorageImage)
    end
  end

  # GPU read-write 2D storage image descriptor (`RWTexture2D<float4>`).
  class StorageImage
    getter width : Int32
    getter height : Int32
    getter format : ColorFormat

    def initialize(@width : Int32, @height : Int32, @format : ColorFormat = ColorFormat::RGBA16F)
      raise ArgumentError.new("StorageImage dimensions must be positive") unless @width > 0 && @height > 0
    end

    # Returns a `Texture` view backed directly by this GPU storage image so
    # subsequent 2D or 3D shaders can sample compute outputs zero-copy.
    def to_texture(*, color_space : ColorSpace = ColorSpace::Linear,
                   alpha_mode : AlphaMode = AlphaMode::Straight) : Texture
      info = ImageInfo.new(@width, @height, color_space: color_space, alpha_mode: alpha_mode, format: @format)
      Texture.new(TextureResource.new(info, StorageImageSource.new(self)))
    end
  end

  # Compiled Slang compute shader (`[shader("compute")]`) across Vulkan SPIR-V,
  # Metal (macOS/iOS), Direct3D 12 HLSL (`cs_5_1`), GLSL 430 and ESSL 310.
  class ComputeShader
    getter name : String
    getter spirv : Bytes
    getter metal : String
    getter metal_ios : String
    getter metal_function : String
    getter glsl : String
    getter essl : String
    getter hlsl : String
    getter workgroup_size : Tuple(Int32, Int32, Int32)

    def self.new(entry, *, workgroup_size : Tuple(Int32, Int32, Int32) = {64, 1, 1})
      raise ArgumentError.new("Expected a :compute shader entry, got #{entry.stage}") unless entry.stage == :compute
      new(entry.name, entry.spirv, entry.metal, entry.metal_ios, entry.metal_function,
        entry.glsl, entry.essl, entry.hlsl, workgroup_size)
    end

    def initialize(@name : String, @spirv : Bytes, @metal : String, @metal_ios : String,
                   @metal_function : String, @glsl : String, @essl : String, @hlsl : String,
                   @workgroup_size : Tuple(Int32, Int32, Int32) = {64, 1, 1})
      unless @workgroup_size.all? { |dim| dim > 0 }
        raise ArgumentError.new("Compute workgroup dimensions must be positive")
      end
    end
  end

  # One resource bound to a descriptor slot in a `ComputePass`.
  struct ComputeBinding
    alias Resource = Bytes | StorageBuffer | StorageImage | Texture

    getter binding : Int32
    getter resource : Resource

    def initialize(@binding : Int32, @resource : Resource)
      raise ArgumentError.new("Binding index must be nonnegative") unless @binding >= 0
    end
  end

  # Backend-neutral compute dispatch pass recorded against a `ComputeShader`
  # and its bound uniform/storage resources.
  class ComputePass
    getter shader : ComputeShader
    getter groups_x : Int32
    getter groups_y : Int32
    getter groups_z : Int32
    getter bindings : Array(ComputeBinding)
    getter label : String

    def initialize(@shader : ComputeShader, @groups_x : Int32, @groups_y : Int32 = 1, @groups_z : Int32 = 1,
                   bindings : Enumerable(ComputeBinding) = [] of ComputeBinding,
                   @label : String = @shader.name)
      unless @groups_x > 0 && @groups_y > 0 && @groups_z > 0
        raise ArgumentError.new("Compute dispatch group counts must be positive")
      end
      @bindings = bindings.to_a.dup
    end

    # Computes the number of threadgroups needed to cover *total_items*.
    def self.groups_for(total_items : Int32, group_size : Int32) : Int32
      raise ArgumentError.new("Group size must be positive") unless group_size > 0
      return 1 if total_items <= 0
      (total_items + group_size - 1) // group_size
    end
  end
end
