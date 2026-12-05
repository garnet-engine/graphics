#version 330

layout(std140) uniform garnet_block2
{
    layout(row_major) mat4 transform;
    vec4 region;
    vec4 tint;
    vec4 flags;
    vec4 sources;
    vec4 target;
} draw;

layout(std140) uniform garnet_block4
{
    float pxRange;
    float mode;
    float outlineWidth;
    float shadowSoftness;
    vec4 outlineColor;
    vec4 shadowColor;
    vec2 shadowOffset;
    vec2 atlasSize;
} msdfText;

uniform sampler2D garnet_sampler0;
uniform sampler2D garnet_sampler1;

in vec2 garnet_varying0;
in vec2 garnet_varying1;
in vec4 garnet_varying3;
in vec3 garnet_varying4;
layout(location = 0) out vec4 entryPointParam_msdfTextFragment;

void main()
{
    vec2 _573;
    if (draw.sources.x != 0.0)
    {
        _573 = vec2(garnet_varying0.x, 1.0 - garnet_varying0.y);
    }
    else
    {
        _573 = garnet_varying0;
    }
    vec4 _589 = texture(garnet_sampler0, _573);
    bool _7;
    if (msdfText.mode > 0.5)
    {
        _7 = msdfText.mode < 1.5;
    }
    else
    {
        _7 = false;
    }
    float sd;
    if (_7)
    {
        sd = _589.w;
    }
    else
    {
        float _110 = _589.x;
        float _111 = _589.y;
        sd = max(min(_110, _111), min(max(_110, _111), _589.z));
    }
    vec2 _608 = fwidth(garnet_varying0);
    float _605 = max(0.5 * dot(vec2(msdfText.pxRange) / max(msdfText.atlasSize, vec2(1.0)), vec2(1.0) / max(_608, vec2(9.9999999747524270787835121154785e-07))), 1.0);
    vec4 outColor = vec4(draw.tint.xyz * draw.tint.w, draw.tint.w) * clamp(((sd - 0.5) * _605) + 0.5, 0.0, 1.0);
    if (msdfText.outlineWidth > 0.0)
    {
        _7 = msdfText.outlineColor.w > 0.0;
    }
    else
    {
        _7 = false;
    }
    float outerSd;
    if (_7)
    {
        if (msdfText.mode > 1.5)
        {
            outerSd = _589.w;
        }
        else
        {
            outerSd = sd;
        }
        outColor += ((vec4(msdfText.outlineColor.xyz * msdfText.outlineColor.w, msdfText.outlineColor.w) * clamp(((outerSd - clamp(0.5 - msdfText.outlineWidth, 0.0, 0.5)) * _605) + 0.5, 0.0, 1.0)) * (1.0 - outColor.w));
    }
    if (msdfText.shadowColor.w > 0.0)
    {
        vec2 shadowUv = garnet_varying0 - msdfText.shadowOffset;
        vec2 _609;
        if (draw.sources.x != 0.0)
        {
            _609 = vec2(shadowUv.x, 1.0 - shadowUv.y);
        }
        else
        {
            _609 = shadowUv;
        }
        vec4 _625 = texture(garnet_sampler0, _609);
        if (msdfText.mode > 0.5)
        {
            outerSd = _625.w;
        }
        else
        {
            float _237 = _625.x;
            float _238 = _625.y;
            outerSd = max(min(_237, _238), min(max(_237, _238), _625.z));
        }
        outColor += ((vec4(msdfText.shadowColor.xyz * msdfText.shadowColor.w, msdfText.shadowColor.w) * clamp(((outerSd - 0.5) * (_605 / max(1.0, msdfText.shadowSoftness * _605))) + 0.5, 0.0, 1.0)) * (1.0 - outColor.w));
    }
    if (draw.flags.z != 0.0)
    {
        vec2 _693;
        if (draw.sources.y != 0.0)
        {
            _693 = vec2(garnet_varying1.x, 1.0 - garnet_varying1.y);
        }
        else
        {
            _693 = garnet_varying1;
        }
        vec4 _714 = texture(garnet_sampler1, _693);
        if (!(draw.flags.w != 0.0))
        {
            vec4 _719 = _714;
            vec3 _723 = _719.xyz * _719.w;
            vec4 _823 = _719;
            _823.x = _723.x;
            _823.y = _723.y;
            _823.z = _723.z;
            _714 = _823;
        }
        bool _627;
        if (draw.flags.z == 2.0)
        {
            _627 = true;
        }
        else
        {
            _627 = draw.flags.z == 4.0;
        }
        float _628;
        if (_627)
        {
            _628 = dot(_714.xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
        }
        else
        {
            _628 = _714.w;
        }
        if (draw.flags.z == 5.0)
        {
            _627 = true;
        }
        else
        {
            _627 = draw.flags.z == 6.0;
        }
        if (_627)
        {
            vec3 _629;
            if (_714.w > 0.0)
            {
                _629 = clamp(_714.xyz / vec3(_714.w), vec3(0.0), vec3(1.0));
            }
            else
            {
                _629 = vec3(0.0);
            }
            float _741;
            if (_629.x <= 0.003130800090730190277099609375)
            {
                _741 = 12.9200000762939453125 * _629.x;
            }
            else
            {
                _741 = (1.05499994754791259765625 * pow(_629.x, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _753;
            if (_629.y <= 0.003130800090730190277099609375)
            {
                _753 = 12.9200000762939453125 * _629.y;
            }
            else
            {
                _753 = (1.05499994754791259765625 * pow(_629.y, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            float _765;
            if (_629.z <= 0.003130800090730190277099609375)
            {
                _765 = 12.9200000762939453125 * _629.z;
            }
            else
            {
                _765 = (1.05499994754791259765625 * pow(_629.z, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
            }
            _628 = dot(vec3(_741, _753, _765), vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) * _714.w;
        }
        if (draw.flags.z == 3.0)
        {
            _627 = true;
        }
        else
        {
            _627 = draw.flags.z == 4.0;
        }
        if (_627)
        {
            _627 = true;
        }
        else
        {
            _627 = draw.flags.z == 6.0;
        }
        if (_627)
        {
            _628 = 1.0 - _628;
        }
        outerSd = _628;
    }
    else
    {
        outerSd = 1.0;
    }
    vec4 _501 = outColor;
    vec3 _518 = (_501.xyz * garnet_varying3.xyz) + ((vec3(_501.w) - _501.xyz) * garnet_varying4);
    vec4 _829 = _501;
    _829.x = _518.x;
    _829.y = _518.y;
    _829.z = _518.z;
    outColor = _829 * (garnet_varying3.w * outerSd);
    if (draw.sources.w != 0.0)
    {
        _7 = outColor.w > 0.0;
    }
    else
    {
        _7 = false;
    }
    if (_7)
    {
        vec3 _553 = clamp(outColor.xyz / vec3(outColor.w), vec3(0.0), vec3(1.0));
        float _779 = _553.x;
        float _786;
        if (_779 <= 0.003130800090730190277099609375)
        {
            _786 = 12.9200000762939453125 * _779;
        }
        else
        {
            _786 = (1.05499994754791259765625 * pow(_779, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _781 = _553.y;
        float _798;
        if (_781 <= 0.003130800090730190277099609375)
        {
            _798 = 12.9200000762939453125 * _781;
        }
        else
        {
            _798 = (1.05499994754791259765625 * pow(_781, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        float _783 = _553.z;
        float _810;
        if (_783 <= 0.003130800090730190277099609375)
        {
            _810 = 12.9200000762939453125 * _783;
        }
        else
        {
            _810 = (1.05499994754791259765625 * pow(_783, 0.4166666567325592041015625)) - 0.054999999701976776123046875;
        }
        vec4 _557 = outColor;
        vec3 _559 = vec3(_786, _798, _810) * _557.w;
        vec4 _835 = _557;
        _835.x = _559.x;
        _835.y = _559.y;
        _835.z = _559.z;
        outColor = _835;
    }
    entryPointParam_msdfTextFragment = outColor;
}

