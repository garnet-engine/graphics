module Garnet::Graphics
  # Virtual shadow map page coordinate within a clipmap cascade.
  record VsmPageKey, level : Int32, page_x : Int32, page_y : Int32

  # Physical tile slot inside a `VsmAtlas` backing pool.
  class VsmPhysicalTile
    getter tile_index : Int32
    property page : VsmPageKey? = nil
    property last_used_frame : UInt64 = 0_u64
    property? dirty : Bool = true
    property? static_cached : Bool = false

    def initialize(@tile_index : Int32)
    end
  end

  # Telemetry snapshot for a `VsmAtlas` frame.
  record VsmStats, allocated_tiles : Int32, cache_hits : Int32, cache_misses : Int32,
    evictions : Int32, dirty_tiles : Int32

  # Virtual Shadow Map (VSM) clipmap page table and physical tile pool with
  # demand-driven allocation, static-page caching, dirty-rect invalidation, and LRU eviction.
  class VsmAtlas
    getter virtual_resolution : Int32
    getter page_size : Int32
    getter pages_per_axis : Int32
    getter clipmap_levels : Int32
    getter physical_capacity : Int32
    getter current_frame : UInt64 = 0_u64

    @tiles : Array(VsmPhysicalTile)
    @page_table = {} of VsmPageKey => VsmPhysicalTile
    @frame_hits = 0
    @frame_misses = 0
    @frame_evictions = 0

    def initialize(
      @virtual_resolution : Int32 = 16384,
      @page_size : Int32 = 128,
      @clipmap_levels : Int32 = 4,
      @physical_capacity : Int32 = 256,
    )
      raise ArgumentError.new("virtual_resolution must be a multiple of page_size") unless @page_size > 0 && @virtual_resolution >= @page_size && @virtual_resolution % @page_size == 0
      raise ArgumentError.new("clipmap_levels and physical_capacity must be positive") unless @clipmap_levels > 0 && @physical_capacity > 0
      @pages_per_axis = @virtual_resolution // @page_size
      @tiles = Array(VsmPhysicalTile).new(@physical_capacity) { |idx| VsmPhysicalTile.new(idx) }
    end

    def begin_frame(frame_index : UInt64) : Nil
      @current_frame = frame_index
      @frame_hits = 0
      @frame_misses = 0
      @frame_evictions = 0
    end

    # Requests the physical tile backing virtual page `(level, page_x, page_y)`.
    # Reuses cached tiles on hit; allocates a free tile or evicts the LRU tile on miss.
    def request_page(level : Int32, page_x : Int32, page_y : Int32) : VsmPhysicalTile
      unless (0...@clipmap_levels).includes?(level) && (0...@pages_per_axis).includes?(page_x) && (0...@pages_per_axis).includes?(page_y)
        raise ArgumentError.new("VSM page out of range: (#{level}, #{page_x}, #{page_y})")
      end
      key = VsmPageKey.new(level, page_x, page_y)
      if existing = @page_table[key]?
        existing.last_used_frame = @current_frame
        @frame_hits += 1
        return existing
      end

      @frame_misses += 1
      tile = acquire_tile
      tile.page = key
      tile.last_used_frame = @current_frame
      tile.dirty = true
      tile.static_cached = false
      @page_table[key] = tile
      tile
    end

    # Marks a tile rendered and eligible for static-page reuse on subsequent frames.
    def mark_rendered(tile : VsmPhysicalTile, *, static_cached : Bool = true) : Nil
      tile.dirty = false
      tile.static_cached = static_cached
    end

    # Invalidates any cached pages overlapping `[min_x..max_x] x [min_y..max_y]` on *level*
    # (for moving dynamic casters or changing lights).
    def invalidate_region(level : Int32, min_x : Int32, min_y : Int32, max_x : Int32, max_y : Int32) : Int32
      invalidated = 0
      @page_table.each do |key, tile|
        next unless key.level == level
        next unless min_x <= key.page_x <= max_x && min_y <= key.page_y <= max_y
        tile.dirty = true
        tile.static_cached = false
        invalidated += 1
      end
      invalidated
    end

    def dirty_tiles : Array(VsmPhysicalTile)
      @page_table.values.select(&.dirty?)
    end

    def stats : VsmStats
      VsmStats.new(
        @page_table.size,
        @frame_hits,
        @frame_misses,
        @frame_evictions,
        @page_table.values.count(&.dirty?)
      )
    end

    private def acquire_tile : VsmPhysicalTile
      if free = @tiles.find { |tile| tile.page.nil? }
        return free
      end
      lru = @tiles.min_by(&.last_used_frame)
      if old_key = lru.page
        @page_table.delete(old_key)
      end
      @frame_evictions += 1
      lru
    end
  end
end
