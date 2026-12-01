// Editor attributes for shader parameter fields. `garnet shaders build`
// carries them into the generated `FIELDS`, and the inspector uses them to
// pick a widget:
//   [Range(min, max)]  a slider between min and max
//   [Label("Text")]    the field's display name
//   [Color]            a colour picker for a float3 or float4
//   [Toggle]           a checkbox for a float that holds 0 or 1
module attributes;

[__AttributeUsage(_AttributeTargets.Var)]
public struct RangeAttribute { public float min; public float max; };

[__AttributeUsage(_AttributeTargets.Var)]
public struct LabelAttribute { public string text; };

[__AttributeUsage(_AttributeTargets.Var)]
public struct ColorAttribute {};

[__AttributeUsage(_AttributeTargets.Var)]
public struct ToggleAttribute {};
