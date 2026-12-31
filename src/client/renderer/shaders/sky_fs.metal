#pragma clang diagnostic ignored "-Wmissing-prototypes"
#pragma clang diagnostic ignored "-Wmissing-braces"

#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

template<typename T, size_t Num>
struct spvUnsafeArray
{
    T elements[Num ? Num : 1];
    
    thread T& operator [] (size_t pos) thread
    {
        return elements[pos];
    }
    constexpr const thread T& operator [] (size_t pos) const thread
    {
        return elements[pos];
    }
    
    device T& operator [] (size_t pos) device
    {
        return elements[pos];
    }
    constexpr const device T& operator [] (size_t pos) const device
    {
        return elements[pos];
    }
    
    constexpr const constant T& operator [] (size_t pos) const constant
    {
        return elements[pos];
    }
    
    threadgroup T& operator [] (size_t pos) threadgroup
    {
        return elements[pos];
    }
    constexpr const threadgroup T& operator [] (size_t pos) const threadgroup
    {
        return elements[pos];
    }
};

struct Voxels
{
    float4 mins;
    float4 maxs;
    float4 viewCoordinate;
    float4 size;
};

struct DirectionalLight
{
    float4 direction;
    float4 color;
    float4 texels[2];
    int cascades;
    int layer;
    float clouds;
    float fade;
    float4x4 shadows[8];
};

struct uniformsBlock
{
    int4 viewport;
    float4x4 projection3D;
    float4x4 view;
    float4x4 skyProjection;
    float4x4 lightProjection;
    Voxels voxels;
    float4 fogColor;
    float4 fogParams;
    float4 fogBounds;
    float2 depthRange;
    int viewType;
    int ticks;
    packed_float3 ambient;
    float modulate;
    float saturation;
    float caustics;
    float ambientOcclusion;
    float lightingDistance;
    int shadowSamples;
    int parallaxShadow;
    float parallaxSamples;
    float parallaxShadowSamples;
    int parallaxRefineSteps;
    int editor;
    int developer;
    int wireframe;
    int drawVoxels;
    int numDirectionalLights;
    float2 fogHorizon;
    DirectionalLight directionalLights[2];
    float4 skyTint;
    float4 sunDirection;
    float4 sunColor;
    float4 sunGlow;
    float fogOpacity;
    float fogCeiling;
    float fogAbove;
    float fogFalloff;
    float4 moonDirection;
    float4 moonColor;
    float4 cloudShadowMap;
    float4 cloudShadowProjection;
};

struct materialBlock
{
    float4 color;
    float2 stOrigin;
    float2 stretch;
    float2 scroll;
    float2 scale;
    float2 terrain;
    float2 warp;
    int surface;
    float alphaTest;
    float roughness;
    float hardness;
    float specularity;
    float parallax;
    float parallaxPlane;
    int flags;
    float pulse;
    float drift;
    float rotate;
    float dirtmap;
    float lighting;
    float emissive;
    float lerp;
    float shell;
    float envmap;
    float fadeNear;
    float fadeFar;
    float neutralColor;
    float neutralAlpha;
    float detailX;
    float detailY;
    float detailScale;
};

constant spvUnsafeArray<float, 8> _864 = spvUnsafeArray<float, 8>({ 0.125, 0.25, 0.375, 0.5, 0.625, 0.75, 0.875, 1.0 });

struct main0_out
{
    float4 outColor [[color(0)]];
};

struct main0_in
{
    float3 cubemapCoord [[user(locn0)]];
    float4 stageColor [[user(locn1)]];
};

static inline __attribute__((always_inline))
float3 skyLight(thread const float3& color, thread const float3& dir, constant uniformsBlock& _65)
{
    float c = fast::max(dot(dir, _65.sunDirection.xyz), 0.0);
    float horizon = 1.0 - abs(dir.z);
    float c4 = ((c * c) * c) * c;
    float c64 = powr(c, 64.0);
    return (color * _65.skyTint.xyz) + (_65.sunGlow.xyz * (((c4 * horizon) * horizon) + (0.5 * c64)));
}

static inline __attribute__((always_inline))
float3 moonLight(thread const float3& dir, constant uniformsBlock& _65)
{
    float c = dot(dir, _65.moonDirection.xyz);
    float sinRadius = sqrt(fast::max(1.0 - (_65.moonDirection.w * _65.moonDirection.w), 9.9999999392252902907785028219223e-09));
    float edge = _65.moonDirection.w - ((sinRadius * sinRadius) * 0.20000000298023223876953125);
    if (c < edge)
    {
        return float3(0.0);
    }
    float3 point = (dir - (_65.moonDirection.xyz * c)) / float3(sinRadius);
    float r = length(point);
    float3 normal = point - (_65.moonDirection.xyz * sqrt(fast::max(1.0 - (r * r), 0.0)));
    float limb = 1.0 - smoothstep(0.89999997615814208984375, 1.0499999523162841796875, r);
    float lit = smoothstep(-0.039999999105930328369140625, 0.039999999105930328369140625, dot(normal, _65.sunDirection.xyz));
    float3 up = float3(0.0, 0.0, 1.0) - (_65.moonDirection.xyz * _65.moonDirection.z);
    float3 _384;
    if (length(up) > 9.9999997473787516355514526367188e-05)
    {
        _384 = fast::normalize(up);
    }
    else
    {
        _384 = float3(1.0, 0.0, 0.0);
    }
    up = _384;
    float3 right = cross(_65.moonDirection.xyz, up);
    float2 p = float2(dot(point, right), dot(point, up));
    float seas = 0.0;
    seas += (1.0 - smoothstep(0.100000001490116119384765625, 0.300000011920928955078125, distance(p, float2(-0.25, 0.300000011920928955078125))));
    seas += (1.0 - smoothstep(0.119999997317790985107421875, 0.319999992847442626953125, distance(p, float2(0.0500000007450580596923828125, 0.1500000059604644775390625))));
    seas += (1.0 - smoothstep(0.07999999821186065673828125, 0.25, distance(p, float2(-0.3499999940395355224609375, -0.1500000059604644775390625))));
    seas += (0.699999988079071044921875 * (1.0 - smoothstep(0.0599999986588954925537109375, 0.20000000298023223876953125, distance(p, float2(0.300000011920928955078125, 0.3499999940395355224609375)))));
    seas += (0.5 * (1.0 - smoothstep(0.100000001490116119384765625, 0.300000011920928955078125, distance(p, float2(0.100000001490116119384765625, -0.3499999940395355224609375)))));
    float albedo = 1.0 - (0.300000011920928955078125 * fast::min(seas, 1.0));
    return ((_65.moonColor.xyz * albedo) * limb) * (lit + 0.02500000037252902984619140625);
}

static inline __attribute__((always_inline))
float3 moonHalo(thread const float& c, constant uniformsBlock& _65)
{
    float beyond = acos(fast::clamp(c, -1.0, 1.0)) - acos(_65.moonDirection.w);
    if (beyond <= 0.0)
    {
        return float3(0.0);
    }
    float near = exp((-beyond) / 0.01600000075995922088623046875);
    float far = exp((-beyond) / 0.100000001490116119384765625);
    return (_65.moonColor.xyz * _65.moonColor.w) * ((0.5 * near) + (0.1500000059604644775390625 * far));
}

static inline __attribute__((always_inline))
float3 viewOrigin(constant uniformsBlock& _65)
{
    return -(transpose(float3x3(_65.view[0].xyz, _65.view[1].xyz, _65.view[2].xyz)) * _65.view[3].xyz);
}

static inline __attribute__((always_inline))
float fogDensity(thread const float& z, constant uniformsBlock& _65)
{
    return exp((-fast::max(z - _65.fogCeiling, 0.0)) / _65.fogFalloff);
}

static inline __attribute__((always_inline))
float hazeFactor(thread const float3& dir, constant uniformsBlock& _65)
{
    if (_65.fogParams.z <= 0.0)
    {
        return 0.0;
    }
    float3 d = fast::normalize(dir);
    float layer = 1.0;
    if (d.z > 0.0)
    {
        float eye = viewOrigin(_65).z;
        float param = fast::max(eye, _65.fogCeiling);
        float column = fast::max(_65.fogCeiling - eye, 0.0) + (_65.fogFalloff * fogDensity(param, _65));
        layer = fast::clamp(column / (d.z * _65.fogParams.y), 0.0, 1.0);
    }
    layer = mix(layer, 1.0, _65.fogAbove);
    return ((_65.fogColor.w * _65.fogOpacity) * (1.0 - smoothstep(0.0, _65.fogParams.z, d.z))) * layer;
}

static inline __attribute__((always_inline))
float skyFogFactor(thread const float3& dir, constant uniformsBlock& _65)
{
    float3 param = dir;
    return fast::max(hazeFactor(param, _65), _65.fogColor.w * _65.skyTint.w);
}

static inline __attribute__((always_inline))
float2 directionToAzimuthalEquidistant(thread const float3& direction)
{
    float theta = acos(fast::clamp(direction.z, -1.0, 1.0));
    float phi = precise::atan2(direction.y, direction.x);
    float r = theta / 3.1415927410125732421875;
    return float2(0.5) + ((float2(cos(phi), sin(phi)) * r) * 0.5);
}

static inline __attribute__((always_inline))
float2 transformStageUv(thread float2& uv, constant uniformsBlock& _65, constant materialBlock& material)
{
    if ((material.flags & 128) == 128)
    {
        float2 center = uv - float2(0.5);
        float theta = ((float(_65.ticks) * 0.001000000047497451305389404296875) * material.rotate) * 6.283185482025146484375;
        center = float2x2(float2(cos(theta), -sin(theta)), float2(sin(theta), cos(theta))) * center;
        uv = center + float2(0.5);
    }
    if ((material.flags & 8) == 8)
    {
        uv.x += ((material.scroll.x * float(_65.ticks)) * 0.001000000047497451305389404296875);
    }
    if ((material.flags & 16) == 16)
    {
        uv.y += ((material.scroll.y * float(_65.ticks)) * 0.001000000047497451305389404296875);
    }
    if ((material.flags & 96) != 0)
    {
        float2 center_1 = uv - float2(0.5);
        float _610;
        if ((material.flags & 32) == 32)
        {
            _610 = material.scale.x;
        }
        else
        {
            _610 = 1.0;
        }
        float _623;
        if ((material.flags & 64) == 64)
        {
            _623 = material.scale.y;
        }
        else
        {
            _623 = 1.0;
        }
        center_1 /= float2(_610, _623);
        uv = center_1 + float2(0.5);
    }
    return uv;
}

static inline __attribute__((always_inline))
float4 sampleMaterialStage(thread const float2& texcoord, constant materialBlock& material, texture2d<float> textureStage, sampler textureStageSmplr, texture2d<float> textureStageNext, sampler textureStageNextSmplr)
{
    if ((material.flags & 2048) == 2048)
    {
        return mix(textureStage.sample(textureStageSmplr, texcoord), textureStageNext.sample(textureStageNextSmplr, texcoord), float4(material.lerp));
    }
    return textureStage.sample(textureStageSmplr, texcoord);
}

fragment main0_out main0(main0_in in [[stage_in]], constant uniformsBlock& _65 [[buffer(0)]], constant materialBlock& material [[buffer(1)]], texturecube<float> textureSky [[texture(9)]], texture2d<float> textureStage [[texture(10)]], texture2d<float> textureStageNext [[texture(11)]], sampler textureSkySmplr [[sampler(9)]], sampler textureStageSmplr [[sampler(10)]], sampler textureStageNextSmplr [[sampler(11)]])
{
    main0_out out = {};
    if (_65.wireframe != 0)
    {
        out.outColor = float4(1.0);
        return out;
    }
    if (material.flags == 0)
    {
        out.outColor = textureSky.sample(textureSkySmplr, fast::normalize(in.cubemapCoord));
        float3 dir = fast::normalize(in.cubemapCoord) * float3(-1.0, 1.0, 1.0);
        float3 param = out.outColor.xyz;
        float3 param_1 = dir;
        float3 _674 = skyLight(param, param_1, _65);
        out.outColor.x = _674.x;
        out.outColor.y = _674.y;
        out.outColor.z = _674.z;
        float level0 = fast::clamp((dir.z / fast::max(fwidth(dir.z), 9.9999999747524270787835121154785e-07)) + 0.5, 0.0, 1.0);
        float c = dot(dir, _65.sunDirection.xyz);
        float limb = (1.0 - _65.sunDirection.w) * 0.1500000059604644775390625;
        float disc = smoothstep(_65.sunDirection.w - limb, _65.sunDirection.w + limb, c);
        float4 _729 = out.outColor;
        float3 _731 = _729.xyz + ((_65.sunColor.xyz * (disc + (0.0199999995529651641845703125 * powr(fast::max(c, 0.0), 4096.0)))) * level0);
        out.outColor.x = _731.x;
        out.outColor.y = _731.y;
        out.outColor.z = _731.z;
        if (((_65.moonColor.x + _65.moonColor.y) + _65.moonColor.z) > 0.0)
        {
            float3 param_2 = dir;
            float4 _754 = out.outColor;
            float3 _756 = _754.xyz + (moonLight(param_2, _65) * level0);
            out.outColor.x = _756.x;
            out.outColor.y = _756.y;
            out.outColor.z = _756.z;
            if (_65.moonColor.w > 0.0)
            {
                float param_3 = dot(dir, _65.moonDirection.xyz);
                float4 _777 = out.outColor;
                float3 _779 = _777.xyz + (moonHalo(param_3, _65) * level0);
                out.outColor.x = _779.x;
                out.outColor.y = _779.y;
                out.outColor.z = _779.z;
            }
        }
        float4 _786 = out.outColor;
        float3 param_4 = in.cubemapCoord;
        float3 _795 = mix(_786.xyz, _65.fogColor.xyz, float3(skyFogFactor(param_4, _65)));
        out.outColor.x = _795.x;
        out.outColor.y = _795.y;
        out.outColor.z = _795.z;
    }
    else
    {
        float3 param_5 = fast::normalize(in.cubemapCoord);
        float2 st = directionToAzimuthalEquidistant(param_5);
        float2 param_6 = st;
        float2 _810 = transformStageUv(param_6, _65, material);
        st = _810;
        float2 param_7 = st;
        out.outColor = sampleMaterialStage(param_7, material, textureStage, textureStageSmplr, textureStageNext, textureStageNextSmplr) * in.stageColor;
        float3 param_8 = in.cubemapCoord;
        float haze = hazeFactor(param_8, _65);
        if (material.neutralColor < 0.0)
        {
            float4 _828 = out.outColor;
            float3 _835 = mix(_828.xyz, _65.fogColor.xyz, float3(haze));
            out.outColor.x = _835.x;
            out.outColor.y = _835.y;
            out.outColor.z = _835.z;
        }
        else
        {
            out.outColor = mix(float4(float3(material.neutralColor), material.neutralAlpha), out.outColor, float4(1.0 - haze));
        }
    }
    return out;
}

