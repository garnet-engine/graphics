require "spirv"
require "./shaders/mesh3d"

module Garnet::Graphics
  # Static fragment program size, measured in the portable Vulkan artifact
  # on every renderer. One scale across scenes, camera positions and devices.
  module ShaderComplexity3D
    UNKNOWN = Garnet::Color.hex(0x9196a0)
    STOPS   = {
      {0, Garnet::Color.hex(0x2945bc)},
      {1000, Garnet::Color.hex(0x1bb9dc)},
      {2000, Garnet::Color.hex(0x4bd493)},
      {3000, Garnet::Color.hex(0xf6d44d)},
      {4000, Garnet::Color.hex(0xff8536)},
      {6000, Garnet::Color.hex(0xec305a)},
    }

    def self.color(count : Int32?) : Garnet::Color
      return UNKNOWN unless count
      low, left = STOPS.first
      STOPS.each do |high, right|
        next if high == low
        return left.lerp(right, (count - low).to_f32 / (high - low)) if count <= high
        low, left = high, right
      end
      left
    end

    # Lazy so normal frames never parse a module. Cache only the integer,
    # scoped to an immutable program, even across render and editor threads.
    class Counter
      @value = Atomic(Int32).new(-1)

      def initialize(@name : String, @bytes : Bytes)
      end

      def count : Int32?
        value = @value.get
        if value < 0
          value = measure(@name, @bytes)
          @value.set(value)
        end
        value if value > 0
      end

      private def measure(name, bytes)
        mod = SPIRV::Module.parse(bytes)
        entry = mod.entry_points.find { |item| item.name == name && item.model.fragment? }
        entry ? mod.instruction_stats(entry).total : 0
      rescue SPIRV::Error | IndexError | OverflowError | ArgumentError
        0
      end
    end

    private STANDARD = Counter.new(Shaders::Mesh3D::MESH3D_FRAGMENT.name, Shaders::Mesh3D::MESH3D_FRAGMENT.spirv)

    def self.standard : Int32?
      STANDARD.count
    end
  end
end
