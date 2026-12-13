module Garnet::Graphics
  # Immutable scalar content descriptor, using little-endian binary storage.
  # Memory construction intentionally retains bytes; from_source can retain only
  # a file/archive descriptor. Each enumeration acquires its own reader.
  class Stream(T)
    include Indexable(T)
    getter source : Content::Source
    getter size : Int32

    def initialize(values : Enumerable(T))
      {% unless T == UInt8 || T == UInt32 || T == Float32 %}
        {% raise "Graphics streams support UInt8, UInt32 and Float32 scalars only" %}
      {% end %}
      if values.is_a?(Stream(T))
        @size = values.size
        @source = values.source
        return
      end
      if IO::ByteFormat::SystemEndian == IO::ByteFormat::LittleEndian && (values.is_a?(Array(T)) || values.is_a?(Slice(T)))
        @size = values.size
        raise ArgumentError.new("Invalid scalar stream extent") if @size.to_i64 * sizeof(T) > Int32::MAX
        @source = Content::MemorySource.new(values.to_unsafe.to_slice(@size).to_unsafe_bytes)
        return
      end
      io = IO::Memory.new
      count = 0
      values.each do |value|
        io.write_bytes(value, IO::ByteFormat::LittleEndian)
        count += 1
      end
      @size = count
      @source = Content::MemorySource.new(io.to_slice)
    end

    protected def initialize(@source : Content::Source, @size : Int32)
      raise ArgumentError.new("Invalid scalar stream extent") unless size >= 0 && size.to_i64 * sizeof(T) <= Int32::MAX
    end

    def self.from_source(source : Content::Source, count : Int32) : self
      {% unless T == UInt8 || T == UInt32 || T == Float32 %}
        {% raise "Graphics streams support UInt8, UInt32 and Float32 scalars only" %}
      {% end %}
      new(source, count)
    end

    def each(& : T ->) : Nil
      source.open do |io|
        if IO::ByteFormat::SystemEndian == IO::ByteFormat::LittleEndian
          # Reads in chunks: validating or uploading a mesh walks every
          # value, and one IO read per scalar dominates that cost.
          buffer = uninitialized StaticArray(T, 1024)
          remaining = size
          while remaining > 0
            count = {remaining, 1024}.min
            io.read_fully(buffer.to_slice[0, count].to_unsafe_bytes)
            count.times { |i| yield buffer.unsafe_fetch(i) }
            remaining -= count
          end
        else
          size.times { yield io.read_bytes(T, IO::ByteFormat::LittleEndian) }
        end
        raise IO::Error.new("Excess scalar stream content") unless io.read_byte.nil?
      end
    end

    def to_a : Array(T)
      if IO::ByteFormat::SystemEndian == IO::ByteFormat::LittleEndian
        return Array(T).build(size) do |data|
          dest = data.to_slice(size).to_unsafe_bytes
          unless (mem = source.as?(Content::MemorySource)) && mem.copy_into(dest)
            source.open do |io|
              io.read_fully(dest)
              raise IO::Error.new("Excess scalar stream content") unless io.read_byte.nil?
            end
          end
          size
        end
      end
      values = Array(T).new(size)
      each { |value| values << value }
      values
    end

    def unsafe_fetch(index : Int) : T
      raise IndexError.new unless 0 <= index < size
      source.open do |io|
        # Works on sequential readers too; bulk consumers should enumerate once.
        index.times { io.read_bytes(T, IO::ByteFormat::LittleEndian) }
        io.read_bytes(T, IO::ByteFormat::LittleEndian)
      end
    end
  end
end
