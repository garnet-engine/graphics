module Garnet::Graphics
  # One tile allocated inside a `LocalShadowAtlas` for a shadowed local light.
  record LocalShadowTile,
    light_index : Int32,
    x : Int32,
    y : Int32,
    size : Int32,
    uv_rect : Tuple(Float32, Float32, Float32, Float32)

  # Subdivided power-of-two quadtree shadow atlas for packing multiple
  # shadowed local spot and point lights into a single shadow atlas target
  # (e.g. `2048x2048` holding 16+ adaptive `512`/`256`/`128` tiles) without
  # breaking existing `garnetLight(...)` / `garnetShadowPCSS(...)` helpers.
  class LocalShadowAtlas
    private class Node
      getter x : Int32
      getter y : Int32
      getter size : Int32
      property? occupied : Bool = false
      property children : StaticArray(Node?, 4) = StaticArray(Node?, 4).new(nil)

      def initialize(@x : Int32, @y : Int32, @size : Int32)
      end

      def has_children? : Bool
        !@children[0].nil?
      end
    end

    getter resolution : Int32
    getter min_tile : Int32
    getter tiles = [] of LocalShadowTile
    @root : Node

    def initialize(@resolution : Int32 = 2048, @min_tile : Int32 = 128)
      unless power_of_two?(@resolution) && power_of_two?(@min_tile) && @min_tile <= @resolution
        raise ArgumentError.new("Atlas resolution and min_tile must be powers of two with min_tile <= resolution")
      end
      @root = Node.new(0, 0, @resolution)
    end

    def clear : Nil
      @tiles.clear
      @root = Node.new(0, 0, @resolution)
    end

    # Allocates a square tile of *requested_size* (rounded up to a power of two
    # clamped to `min_tile..resolution`) for *light_index*. Returns `nil` when
    # the atlas has no free space of that size.
    def allocate(light_index : Int32, requested_size : Int32 = 512) : LocalShadowTile?
      size = next_power_of_two(requested_size).clamp(@min_tile, @resolution)
      if node = find_slot(@root, size)
        inv = 1_f32 / @resolution.to_f32
        rect = {node.x * inv, node.y * inv, node.size * inv, node.size * inv}
        tile = LocalShadowTile.new(light_index, node.x, node.y, node.size, rect)
        @tiles << tile
        return tile
      end
    end

    # Packs a list of `{light_index, desired_size}` requests largest-first for
    # optimal quadtree utilization and returns all allocated tiles.
    def pack(requests : Indexable(Tuple(Int32, Int32))) : Array(LocalShadowTile)
      clear
      sorted = requests.to_a.sort_by { |pair| {-pair[1], pair[0]} }
      sorted.each { |pair| allocate(pair[0], pair[1]) }
      @tiles.dup
    end

    def slot_map : Hash(Int32, Int32)
      map = {} of Int32 => Int32
      @tiles.each_with_index { |tile, idx| map[tile.light_index] = idx }
      map
    end

    private def find_slot(node : Node, size : Int32) : Node?
      return if node.occupied? || node.size < size
      if node.size == size
        return if node.has_children?
        node.occupied = true
        return node
      end
      subdivide(node) unless node.has_children?
      4.times do |idx|
        if child = node.children[idx]
          if found = find_slot(child, size)
            return found
          end
        end
      end
    end

    private def subdivide(node : Node) : Nil
      half = node.size // 2
      node.children = StaticArray[
        Node.new(node.x, node.y, half).as(Node?),
        Node.new(node.x + half, node.y, half).as(Node?),
        Node.new(node.x, node.y + half, half).as(Node?),
        Node.new(node.x + half, node.y + half, half).as(Node?),
      ]
    end

    private def power_of_two?(value : Int32) : Bool
      value > 0 && (value & (value - 1)) == 0
    end

    private def next_power_of_two(value : Int32) : Int32
      result = 1
      while result < value
        result <<= 1
      end
      result
    end
  end
end
