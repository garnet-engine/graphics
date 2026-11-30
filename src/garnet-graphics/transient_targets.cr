module Garnet::Graphics
  # Owner-thread scratch storage. Only the pass planner may hold these textures;
  # they are never published as user-visible output versions.
  class TransientTargets
    getter idle_bytes = 0_i64
    getter active_bytes = 0_i64
    getter peak_active_bytes = 0_i64
    getter allocations = 0_u64
    getter reuses = 0_u64
    getter idle_budget : Int64
    getter active_limit : Int64
    @idle = [] of Texture
    @active = [] of Texture

    def initialize(@destroy : Proc(Texture, Nil), @idle_budget = 128_i64*1024*1024, @active_limit = 512_i64*1024*1024)
      raise ArgumentError.new("Invalid transient storage budget") if idle_budget < 0 || active_limit < 0
    end

    def checkpoint : Int32
      @active.size
    end

    def idle_budget=(bytes : Int64)
      raise ArgumentError.new("Invalid transient storage budget") if bytes < 0
      @idle_budget = bytes
      while idle_bytes > bytes
        texture = @idle.shift
        @idle_bytes -= extent(texture)
        @destroy.call(texture)
      end
    end

    def active_limit=(bytes : Int64)
      raise ArgumentError.new("Transient limit is below active storage") if bytes < active_bytes
      @active_limit = bytes
    end

    def acquire(target : RenderTarget, &allocate : -> Texture) : Texture
      size = target.width.to_i64 * target.height * target.format.bytes_per_pixel
      raise TransientBudgetExceeded.new("Scratch targets exceed #{active_limit} byte active limit") if active_bytes + size > active_limit
      index = @idle.index do |texture|
        texture.width == target.width && texture.height == target.height &&
          texture.resource.info.format == target.format
      end
      texture = if index
                  @reuses += 1
                  @idle_bytes -= size
                  @idle.delete_at(index)
                else
                  allocated = allocate.call
                  unless allocated.width == target.width && allocated.height == target.height &&
                         allocated.resource.info.format == target.format
                    @destroy.call(allocated)
                    raise ArgumentError.new("Scratch allocation extent mismatch")
                  end
                  @allocations += 1
                  allocated
                end
      @active << texture
      @active_bytes += size
      @peak_active_bytes = {@peak_active_bytes, @active_bytes}.max
      texture
    end

    def release_since(mark : Int32, keep : Texture? = nil)
      raise ArgumentError.new("Invalid scratch checkpoint") unless 0 <= mark <= @active.size
      retained = nil.as(Texture?)
      while @active.size > mark
        texture = @active.pop
        size = extent(texture)
        if keep && texture.resource.same?(keep.resource)
          retained = texture
          next
        end
        @active_bytes -= size
        if @idle_bytes + size <= idle_budget
          @idle << texture
          @idle_bytes += size
        else
          @destroy.call(texture)
        end
      end
      @active << retained if retained
    end

    def clear
      raise Error.new("Cannot clear active scratch storage") unless @active.empty?
      until @idle.empty?
        texture = @idle.pop
        @idle_bytes -= extent(texture)
        @destroy.call(texture)
      end
    end

    private def extent(texture : Texture) : Int64
      texture.width.to_i64 * texture.height * texture.resource.info.format.bytes_per_pixel
    end
  end
end
