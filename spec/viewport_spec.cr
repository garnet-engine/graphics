require "spec"
require "../src/garnet-graphics"

module GraphicsViewportSpec
  alias G = Garnet::Graphics
  alias M = Garnet::Math::Mat4
  alias V = Garnet::Math::Vec3

  it "maps a letterboxed logical rectangle to target pixels and unprojects both camera types" do
    target = G::RenderTarget.new(800, 400)
    rect = Garnet::Math::Rect.new(12_f32, 38_f32, 320_f32, 160_f32)
    [M.perspective(1_f32, 2_f32, 0.1_f32, 50_f32), M.orthographic(8_f32, 4_f32, 0.1_f32, 50_f32)].each do |camera|
      view = G::ViewportProjection.new(rect, target, camera * M.identity.translate(-1_f32, 0_f32, -6_f32))
      view.target_point(172_f32, 118_f32).should eq({400_f32, 200_f32})
      view.target_point(172_f32, 37_f32).should be_nil
      view.target_point(332_f32, 118_f32).should be_nil
      point = V.new(2_f32, -0.4_f32, 1_f32)
      ray = view.ray(*view.project(point).not_nil!)
      hit = ray.on_plane(point, V.new(0_f32, 0_f32, 1_f32)).not_nil!
      3.times { |axis| hit[axis].should be_close(point[axis], 0.0001) }
    end
  end
end

module GraphicsViewportSpec
  it "hits posed vertices beyond the bind-pose bounds" do
    mesh = G::Mesh3D::PLANE
    binding = G::SkinBinding3D.new([0_u32] * 16, [1_f32, 0_f32, 0_f32, 0_f32] * 4)
    pose = G::SkinPose3D.new(binding, [M.identity.translate(3_f32, 0_f32, 0_f32)])
    draw = G::Draw3D.new(mesh, M.identity.scale(2_f32, 1_f32, 1_f32), material: G::Material3D.new, skin: pose)
    ray = G::ViewportRay.new(V.new(7_f32, -0.5_f32, 2_f32), V.new(0_f32, 0_f32, -4_f32))
    ray.hit(draw).should eq(0.5_f32)
    ray.hit(G::Draw3D.new(mesh)).should be_nil
  end
end
