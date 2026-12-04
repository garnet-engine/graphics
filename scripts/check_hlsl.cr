# Compiles every embedded HLSL entry point with the Windows SDK's `fxc.exe`
# at shader model 5.1, as Garnet's Direct3D 12 renderer does with
# `D3DCompile`, then checks that each fragment stage links with the vertex
# stage it is drawn with: every pixel shader input that the vertex stage
# feeds must sit in the same register, with a component mask inside the
# vertex output's. Every entry point must also stay within `MAX_SLOTS`
# instruction slots (see below). Exits non-zero on any failure.
#
#     crystal run scripts/check_hlsl.cr [-- <generated dir>]
#
# A fragment pairs with the vertex entry point of its own program whose name
# matches (`presentFragment` with `presentVertex`), else the program's first
# one, or, when its program has none, with the vertex stage `PROGRAM_VERTICES`
# names (`draw2dVertex` for `draw2d_post` and `draw2d_legacy`) or `mesh3dVertex` (the
# `Materials3D` programs).
#
# Set `FXC` to an `fxc.exe` path, or put one on PATH (a Visual Studio developer
# prompt does); otherwise the newest Windows 10/11 SDK's x64 `fxc.exe` is used.
require "json"
require "file_utils"

PROFILES = {"vertex" => "vs_5_1", "fragment" => "ps_5_1", "compute" => "cs_5_1"}
# Pixel shader inputs the rasterizer generates rather than the vertex stage.
GENERATED      = {"FFACE", "PRIMID", "SAMPLE", "COVERAGE"}
DEFAULT_VERTEX = "mesh3dVertex"
# Vertex stages of programs that have only fragment stages.
PROGRAM_VERTICES = {"draw2d_post" => "draw2dVertex", "draw2d_legacy" => "draw2dVertex"}
# The most instruction slots fxc may report for one entry point. WARP, the
# software rasterizer the Direct3D 12 renderer and engine CI run on, returns
# scrambled colours from pixel shaders past roughly 5000 slots: draw2dFragment
# broke at 5470 and 5859 slots, after working at 4962. Keep clear of that edge.
# A loop that samples with implicit gradients (`Sample`) is unrolled by fxc,
# so gathers inside loops should sample a fixed level (`SampleLevel`).
MAX_SLOTS = 4096

# One row of an fxc signature table.
record SignatureElement, name : String, index : Int32, mask : String, register : Int32, system_value : String do
  def to_s(io : IO) : Nil
    io << name << index << " (" << mask << " in register " << register << ")"
  end
end

def fxc_path : String
  if path = ENV["FXC"]?
    return path
  end
  if path = Process.find_executable("fxc")
    return path
  end
  kits = ENV.fetch("ProgramFiles(x86)", "C:/Program Files (x86)")
  pattern = Path[kits, "Windows Kits", "10", "bin", "*", "x64", "fxc.exe"].to_posix.to_s
  candidates = Dir.glob(pattern).sort_by { |candidate| File.basename(File.dirname(File.dirname(candidate))).split(".").map { |part| part.to_i? || 0 } }
  candidates.last? || abort "fxc.exe not found: install the Windows SDK, put fxc on PATH or set FXC"
end

# The instruction slots an fxc listing reports, or nil when it reports none.
def instruction_slots(listing : String) : Int32?
  listing.match(/Approximately (\d+) instruction slots used/).try(&.[1].to_i)
end

# The rows of the "Input signature" or "Output signature" table in an fxc listing.
def signature(listing : String, title : String) : Array(SignatureElement)
  lines = listing.lines
  start = lines.index(&.starts_with?("// #{title} signature:")) || return [] of SignatureElement
  lines[(start + 1)..].skip_while { |line| !line.starts_with?("// ----") }.skip(1)
    .take_while { |line| line.starts_with?("// ") && line.size > 3 }
    .map do |line|
      columns = line.lchop("//").split
      SignatureElement.new(columns[0], columns[1].to_i, columns[2], columns[3].to_i, columns[4])
    end
end

# The problems linking *fragment* inputs to *vertex* outputs.
def link_errors(vertex : Array(SignatureElement), fragment : Array(SignatureElement)) : Array(String)
  fragment.reject { |input| GENERATED.includes?(input.system_value) }.compact_map do |input|
    output = vertex.find { |candidate| candidate.name.compare(input.name, case_insensitive: true) == 0 && candidate.index == input.index }
    if output.nil?
      "#{input} has no vertex output"
    elsif output.register != input.register || !input.mask.chars.all? { |component| output.mask.includes?(component) }
      "#{input} does not match vertex output #{output}"
    end
  end
end

dir = ARGV.first? || File.join(__DIR__, "..", "shaders", "generated")
fxc = fxc_path
listing_dir = File.tempname("garnet-hlsl")
Dir.mkdir_p(listing_dir)
failures = 0
outputs = {} of String => Array(SignatureElement)
inputs = [] of {String, String, String?, Array(SignatureElement)}
computes = 0
begin
  Dir.glob(File.join(dir, "*", "*.json").gsub('\\', '/')).sort.each do |manifest_path|
    manifest = JSON.parse(File.read(manifest_path))
    program_dir = File.dirname(manifest_path)
    entries = manifest["entries"].as_a.map { |entry| {entry["name"].as_s, entry["stage"].as_s} }
    vertices = entries.select(&.[1].==("vertex")).map(&.[0])
    entries.each do |name, stage|
      # `presentFragment` pairs with `presentVertex`; otherwise the program's first vertex.
      own_vertex = vertices.find(&.==(name.sub(/Fragment\z/, "Vertex"))) || vertices.first? || PROGRAM_VERTICES[manifest["program"].as_s]?
      profile = PROFILES[stage]? || abort "#{manifest_path}: no HLSL profile for stage #{stage}"
      source = File.join(program_dir, "#{name}.hlsl")
      listing_path = File.join(listing_dir, "#{name}.asm")
      output = IO::Memory.new
      status = Process.run(fxc, ["/nologo", "/T", profile, "/E", "main", "/O3", "/Fo", File::NULL, "/Fc", listing_path, source],
        output: output, error: output)
      if status.success?
        listing = File.read(listing_path)
        slots = instruction_slots(listing)
        if slots && slots > MAX_SLOTS
          failures += 1
          puts "FAIL #{profile} #{source}: #{slots} instruction slots, over the #{MAX_SLOTS} budget"
        else
          puts "ok   #{profile} #{source} (#{slots || "?"} slots)"
        end
        case stage
        when "vertex"
          outputs[name] = signature(listing, "Output")
        when "fragment"
          inputs << {name, source, own_vertex, signature(listing, "Input")}
        else
          computes += 1
        end
      else
        failures += 1
        puts "FAIL #{profile} #{source}"
        puts output.to_s
      end
    end
  end
  abort "no HLSL entry points under #{dir}" if outputs.empty? && inputs.empty? && computes == 0
  inputs.each do |name, source, own_vertex, signature|
    vertex_name = own_vertex || DEFAULT_VERTEX
    vertex = outputs[vertex_name]? || abort "#{source}: its vertex stage #{vertex_name} did not compile"
    errors = link_errors(vertex, signature)
    if errors.empty?
      puts "ok   link #{vertex_name} -> #{name}"
    else
      failures += 1
      puts "FAIL link #{vertex_name} -> #{name}"
      errors.each { |error| puts "  #{error}" }
    end
  end
ensure
  FileUtils.rm_rf(listing_dir) if Dir.exists?(listing_dir)
end
checked = outputs.size + inputs.size + computes
abort "#{failures} HLSL checks failed (#{checked} entry points)" if failures > 0
puts "#{checked} HLSL entry points compile at shader model 5.1 within #{MAX_SLOTS} instruction slots, and every fragment links with its vertex stage"
