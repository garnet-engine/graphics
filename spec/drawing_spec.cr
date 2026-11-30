require "spec"
require "../src/garnet-graphics"

it "records immutable drawing state and preserves composition boundaries" do
  mesh = G::Drawing.quad
  material = G::Material.new(G::TextureRegion.new(G::Drawing.white))
  saved = nil
  drawing = G::Drawing.record do |canvas|
    saved = canvas
    canvas.save do
      canvas.translate(10_f32, 20_f32)
      canvas.draw_mesh(mesh, material)
    end
    canvas.layer(opacity: 0.5_f32) { canvas.draw_mesh(mesh, material) }
  end
  saved.not_nil!.draw_mesh(mesh, material)
  drawing.size.should eq(2)
  draw = drawing[0].as(G::PrimitiveOp)
  draw.transform.transform(0_f32, 0_f32)[0].should eq(10_f32)
  drawing[1].as(G::LayerOp).opacity.should eq(0.5_f32)
end
