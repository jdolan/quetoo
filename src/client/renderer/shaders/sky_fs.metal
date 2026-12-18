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
};

constant spvUnsafeArray<float, 8> _493 = spvUnsafeArray<float, 8>({ 0.125, 0.25, 0.375, 0.5, 0.625, 0.75, 0.875, 1.0 });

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
float3 skyLight(thread const float3& color, thread const float3& dir, constant uniformsBlock& _49)
{
    float c = fast::max(dot(dir, _49.sunDirection.xyz), 0.0);
    float horizon = 1.0 - abs(dir.z);
    float c4 = ((c * c) * c) * c;
    float c64 = powr(c, 64.0);
    return (color * _49.skyTint.xyz) + (_49.sunGlow.xyz * (((c4 * horizon) * horizon) + (0.5 * c64)));
}

static inline __attribute__((always_inline))
float hazeFactor(thread const float3& dir, constant uniformsBlock& _49)
{
    if (_49.fogParams.z <= 0.0)
    {
        return 0.0;
    }
    return (_49.fogColor.w * _49.fogOpacity) * (1.0 - smoothstep(0.0, _49.fogParams.z, fast::normalize(dir).z));
}

static inline __attribute__((always_inline))
float skyFogFactor(thread const float3& dir, constant uniformsBlock& _49)
{
    float3 param = dir;
    return fast::max(hazeFactor(param, _49), _49.fogColor.w * _49.skyTint.w);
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
float2 transformStageUv(thread float2& uv, constant uniformsBlock& _49, constant materialBlock& material)
{
    if ((material.flags & 128) == 128)
    {
        float2 center = uv - float2(0.5);
        float theta = ((float(_49.ticks) * 0.001000000047497451305389404296875) * material.rotate) * 6.283185482025146484375;
        center = float2x2(float2(cos(theta), -sin(theta)), float2(sin(theta), cos(theta))) * center;
        uv = center + float2(0.5);
    }
    if ((material.flags & 8) == 8)
    {
        uv.x += ((material.scroll.x * float(_49.ticks)) * 0.001000000047497451305389404296875);
    }
    if ((material.flags & 16) == 16)
    {
        uv.y += ((material.scroll.y * float(_49.ticks)) * 0.001000000047497451305389404296875);
    }
    if ((material.flags & 96) != 0)
    {
        float2 center_1 = uv - float2(0.5);
        float _299;
        if ((material.flags & 32) == 32)
        {
            _299 = material.scale.x;
        }
        else
        {
            _299 = 1.0;
        }
        float _312;
        if ((material.flags & 64) == 64)
        {
            _312 = material.scale.y;
        }
        else
        {
            _312 = 1.0;
        }
        center_1 /= float2(_299, _312);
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

fragment main0_out main0(main0_in in [[stage_in]], constant uniformsBlock& _49 [[buffer(0)]], constant materialBlock& material [[buffer(1)]], texturecube<float> textureSky [[texture(9)]], texture2d<float> textureStage [[texture(10)]], texture2d<float> textureStageNext [[texture(11)]], sampler textureSkySmplr [[sampler(9)]], sampler textureStageSmplr [[sampler(10)]], sampler textureStageNextSmplr [[sampler(11)]])
{
    main0_out out = {};
    if (_49.wireframe != 0)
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
        float3 _363 = skyLight(param, param_1, _49);
        out.outColor.x = _363.x;
        out.outColor.y = _363.y;
        out.outColor.z = _363.z;
        float c = dot(dir, _49.sunDirection.xyz);
        float limb = (1.0 - _49.sunDirection.w) * 0.1500000059604644775390625;
        float disc = smoothstep(_49.sunDirection.w - limb, _49.sunDirection.w + limb, c);
        float4 _406 = out.outColor;
        float3 _408 = _406.xyz + (_49.sunColor.xyz * (disc + (0.0199999995529651641845703125 * powr(fast::max(c, 0.0), 4096.0))));
        out.outColor.x = _408.x;
        out.outColor.y = _408.y;
        out.outColor.z = _408.z;
        float4 _415 = out.outColor;
        float3 param_2 = in.cubemapCoord;
        float3 _424 = mix(_415.xyz, _49.fogColor.xyz, float3(skyFogFactor(param_2, _49)));
        out.outColor.x = _424.x;
        out.outColor.y = _424.y;
        out.outColor.z = _424.z;
    }
    else
    {
        float3 param_3 = fast::normalize(in.cubemapCoord);
        float2 st = directionToAzimuthalEquidistant(param_3);
        float2 param_4 = st;
        float2 _439 = transformStageUv(param_4, _49, material);
        st = _439;
        float2 param_5 = st;
        out.outColor = sampleMaterialStage(param_5, material, textureStage, textureStageSmplr, textureStageNext, textureStageNextSmplr) * in.stageColor;
        float3 param_6 = in.cubemapCoord;
        float haze = hazeFactor(param_6, _49);
        if (material.neutralColor < 0.0)
        {
            float4 _456 = out.outColor;
            float3 _463 = mix(_456.xyz, _49.fogColor.xyz, float3(haze));
            out.outColor.x = _463.x;
            out.outColor.y = _463.y;
            out.outColor.z = _463.z;
        }
        else
        {
            out.outColor = mix(float4(float3(material.neutralColor), material.neutralAlpha), out.outColor, float4(1.0 - haze));
        }
    }
    return out;
}

