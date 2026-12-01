module Garnet::Graphics
  # One field of a shader's parameter block, as `garnet shaders build`
  # reflects it from Slang: its name, Slang type (`float`, `float3`,
  # `float4x4`, `int`, `uint`, `bool`), std140 byte offset, array length and
  # user attributes such as `[Range(0, 4)]`, `[Label("Glint")]` or `[Color]`.
  struct ShaderField
    alias Attributes = Hash(String, Array(Float64 | String))

    SCALARS = {"float", "int", "uint", "bool"}

    getter name : String, type : String, offset : Int32, count : Int32?, attributes : Attributes
    # `float`, `int`, `uint` or `bool`.
    getter scalar : String
    # Components per column: 1 for scalars, the vector size, or a matrix's rows.
    getter rows : Int32
    # Matrix columns, or nil for scalars and vectors.
    getter matrix_columns : Int32?

    # Parses *type* without regular expressions, which iOS builds cannot link.
    def initialize(@name, @type, @offset, @count = nil, @attributes = Attributes.new)
      digits = type.each_char.index(&.ascii_number?) || type.size
      @scalar = type[0, digits]
      shape = type[digits..]
      @rows, @matrix_columns = case shape.size
                               when 0 then {1, nil}
                               when 1 then {dimension(shape[0]), nil}
                               when 3
                                 raise ArgumentError.new("Unsupported shader field type #{type}") unless shape[1] == 'x'
                                 {dimension(shape[0]), dimension(shape[2])}
                               else
                                 raise ArgumentError.new("Unsupported shader field type #{type}")
                               end
      raise ArgumentError.new("Unsupported shader field type #{type}") unless SCALARS.includes?(scalar)
      raise ArgumentError.new("Shader field #{name} has a negative offset") if offset < 0
      raise ArgumentError.new("Shader field #{name} has a nonpositive array length") if count.try(&.<=(0))
      if (columns = matrix_columns) && columns != rows
        raise ArgumentError.new("Shader field #{name}: only square matrices are supported")
      end
    end

    private def dimension(char : Char) : Int32
      size = char.to_i? || 0
      raise ArgumentError.new("Unsupported shader field type #{type}") unless 2 <= size <= 4
      size
    end

    # Values in one element: rows × columns.
    def components : Int32
      rows * (matrix_columns || 1)
    end

    # Array elements (1 when not an array).
    def elements : Int32
      count || 1
    end

    # Bytes between array elements in std140: matrices take 16 bytes per
    # column; scalars and vectors take a 16-byte slot each.
    def stride : Int32
      (matrix_columns || 1) * 16
    end

    # Byte offset of component *component* (column-major) of element *element*.
    def byte_offset(element : Int32, component : Int32) : Int32
      raise IndexError.new("#{name} element #{element} outside 0...#{elements}") unless 0 <= element < elements
      raise IndexError.new("#{name} component #{component} outside 0...#{components}") unless 0 <= component < components
      column, row = component.divmod(rows)
      offset + element * stride + column * 16 + row * 4
    end

    # The bytes this field occupies, from its offset.
    def size : Int32
      if count
        stride * elements
      elsif columns = matrix_columns
        columns * 16
      else
        rows * 4
      end
    end
  end

  # The value of a shader's parameter block: the std140 bytes a generated
  # Slang parameter struct packs. Values are immutable, compare by content and
  # can be read and rewritten through the program's `ShaderField`s, which is
  # how the editor edits material parameters without knowing the shader.
  #
  # ```
  # parameters = Shaders::StylizedLit::StylizedLitParameters.new
  # parameters.specular_strength = 0.4_f32
  # Material3D.new(program: Materials3D::STYLIZED_LIT_PROGRAM, parameters: ShaderParameters.new(parameters))
  # ```
  struct ShaderParameters
    alias Value = Float32 | Int32 | UInt32 | Bool

    @bytes : Bytes

    # Copies the packed bytes of *block*, a generated parameter struct (or anything with `#bytes`).
    def initialize(block)
      @bytes = block.bytes.dup
    end

    protected def initialize(*, adopt @bytes : Bytes)
    end

    # Parameters of *size* bytes, all zero.
    def self.zeroed(size : Int32) : self
      raise ArgumentError.new("Shader parameter size must be a positive multiple of 16") unless size > 0 && size % 16 == 0
      new(adopt: Bytes.new(size))
    end

    # A copy of the packed bytes.
    def bytes : Bytes
      @bytes.dup
    end

    def size : Int32
      @bytes.size
    end

    # Calls the block with the packed bytes without copying them; the block must not keep or change them.
    def with_bytes(& : Bytes -> T) : T forall T
      yield @bytes
    end

    def ==(other : ShaderParameters) : Bool
      @bytes == other.@bytes
    end

    def hash(hasher)
      @bytes.each { |byte| hasher = byte.hash(hasher) }
      hasher
    end

    # Every component of *field*, element by element, column by column.
    def values(field : ShaderField) : Array(Value)
      check(field)
      Array(Value).new(field.elements * field.components) do |index|
        element, component = index.divmod(field.components)
        read(field, field.byte_offset(element, component))
      end
    end

    # A copy with *field* set to *values* (all of its components, as `#values` lists them).
    def with(field : ShaderField, values : Enumerable(Value)) : self
      check(field)
      list = values.to_a
      expected = field.elements * field.components
      raise ArgumentError.new("#{field.name} takes #{expected} values, not #{list.size}") unless list.size == expected
      copy = @bytes.dup
      list.each_with_index do |value, index|
        element, component = index.divmod(field.components)
        write(copy, field, field.byte_offset(element, component), value)
      end
      ShaderParameters.new(adopt: copy)
    end

    private def check(field : ShaderField) : Nil
      last = field.byte_offset(field.elements - 1, field.components - 1) + 4
      raise ArgumentError.new("#{field.name} lies outside these #{size}-byte parameters") if last > size
    end

    private def read(field : ShaderField, offset : Int32) : Value
      slice = @bytes[offset, 4]
      case field.scalar
      when "float" then IO::ByteFormat::LittleEndian.decode(Float32, slice)
      when "int"   then IO::ByteFormat::LittleEndian.decode(Int32, slice)
      when "uint"  then IO::ByteFormat::LittleEndian.decode(UInt32, slice)
      else              IO::ByteFormat::LittleEndian.decode(UInt32, slice) != 0
      end
    end

    private def write(bytes : Bytes, field : ShaderField, offset : Int32, value : Value) : Nil
      slice = bytes[offset, 4]
      case {field.scalar, value}
      when {"float", Float32} then IO::ByteFormat::LittleEndian.encode(value.as(Float32), slice)
      when {"int", Int32}     then IO::ByteFormat::LittleEndian.encode(value.as(Int32), slice)
      when {"uint", UInt32}   then IO::ByteFormat::LittleEndian.encode(value.as(UInt32), slice)
      when {"bool", Bool}     then IO::ByteFormat::LittleEndian.encode(value.as(Bool) ? 1_u32 : 0_u32, slice)
      else
        raise ArgumentError.new("#{field.name} holds #{field.scalar} values, not #{value.class}")
      end
      raise ArgumentError.new("#{field.name} values must be finite") if value.is_a?(Float32) && !value.finite?
    end
  end
end
