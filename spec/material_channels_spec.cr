require "spec"
require "../src/garnet-graphics"

private alias G = Garnet::Graphics

describe G::DebugView3D do
  it "packs distinct channel selectors after the existing shader modes" do
    views = {G::DebugView3D::Roughness, G::DebugView3D::Metallic, G::DebugView3D::UVs,
             G::DebugView3D::Occlusion, G::DebugView3D::Emission}
    views.each_with_index do |view, i|
      view.uniform.should eq((8 + i).to_f32)
    end
  end
end

# Optional workspace checks with a graphical session and local renderer shards.
{% if flag?(:material_gpu) && flag?(:darwin) %}
  require "garnet-renderer-metal"
  require "garnet-renderer-gl"
  require "garnet-platform-glfw"

  private def channel_pixel(renderer, mesh, material, view)
    matrix = Garnet::Math::Mat4
    transform = matrix.identity.translate(-1_f32, 1_f32, -2_f32).scale(2_f32, 2_f32, 1_f32)
    draw = G::Draw3D.new(mesh, transform, material: material)
    frame = G::Frame3D.new([draw], matrix.orthographic(2_f32, 2_f32, 0.1_f32, 10_f32),
      G::RenderTarget.new(16, 16), Garnet::Color::BLACK,
      environment: G::Environment3D.new(Garnet::Color::BLACK), debug_view: view)
    image = renderer.readback(renderer.render(frame))
    offset = image.row_stride * 8 + 8 * 4
    Array(Int32).new(3) { |i| image.pixels[offset + i].to_i }
  end

  private def check_channels(renderer)
    plane = G::Mesh3D::PLANE
    coords = G::Stream(Float32).new([-0.75_f32, 1.75_f32] * 4)
    mesh = G::Mesh3D.new(plane.positions, plane.indices, plane.uvs, extra_uvs: [coords])
    map = G::MaterialMap3D.new(G::Texture.new(G::Image.new(1, 1, Bytes[64, 128, 192, 255], color_space: G::ColorSpace::Linear)))
    physical = G::PhysicalMaterial3D.new(0.5, 0.25, Garnet::Color.new(0.25, 0.5, 1),
      metallic_roughness_map: map, occlusion_map: map, occlusion_strength: 0.5, emissive_map: map)
    material = G::Material3D.new(physical: physical, uv_set: 1)
    {
      G::DebugView3D::Roughness => [32, 32, 32],
      G::DebugView3D::Metallic  => [96, 96, 96],
      G::DebugView3D::UVs       => [64, 191, 51],
      G::DebugView3D::Occlusion => [160, 160, 160],
      G::DebugView3D::Emission  => [16, 64, 192],
    }.each do |view, expected|
      rgb = channel_pixel(renderer, mesh, material, view)
      expected.each_with_index do |value, i|
        rgb[i].should be_close(value, 1), "#{renderer.class} #{view} returned #{rgb}"
      end
    end
    translucent = G::Material3D.new(Garnet::Color.new(1, 1, 1, 0.5), alpha: :blend, physical: physical)
    channel_pixel(renderer, mesh, translucent, G::DebugView3D::Metallic).each { |value| value.should be_close(48, 1) }
    cutout = G::Material3D.new(Garnet::Color.new(1, 1, 1, 0.1), alpha: :cutout, physical: physical)
    channel_pixel(renderer, mesh, cutout, G::DebugView3D::Roughness).should eq([0, 0, 0])
  end

  {% if flag?(:composition_vulkan) %}
    require "garnet-renderer-vulkan"

    it "renders the same material channels on Vulkan" do
      renderer = Garnet::Vulkan::Renderer.new
      begin
        check_channels(renderer)
      ensure
        renderer.close
      end
    end
  {% end %}

  it "shows mapped values without lighting, keeps cutouts and wraps the selected UV set" do
    Garnet::Platform::GLFWHost.open(64, 64, "Material channels", visible: false) do |_host|
      gl = Garnet::OpenGL::Renderer.new
      begin
        check_channels(gl)
        metal = Garnet::Metal::Renderer.new
        begin
          check_channels(metal)
        ensure
          metal.close
        end
      ensure
        gl.close
      end
    end
  end
{% end %}
