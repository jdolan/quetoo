#pragma clang diagnostic ignored "-Wmissing-prototypes"

#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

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

struct main0_out
{
    float4 outColor [[color(0)]];
};

struct main0_in
{
    float2 inDiffusemap [[user(locn0)]];
    float2 inNextDiffusemap [[user(locn1)]];
    float4 inColor [[user(locn2)]];
    float inLerp [[user(locn3)]];
    float inLighting [[user(locn4)]];
    float3 inDiffuse [[user(locn5)]];
    float inFog [[user(locn6)]];
    float inSurface [[user(locn7)]];
};

static inline __attribute__((always_inline))
float calcDepth(thread const float& z, constant uniformsBlock& _32)
{
    float d = (_32.depthRange.x * _32.depthRange.y) / ((z * (_32.depthRange.y - _32.depthRange.x)) + _32.depthRange.x);
    return (2.0 * d) / (d + _32.depthRange.y);
}

static inline __attribute__((always_inline))
float soften(constant uniformsBlock& _32, texture2d<float> textureDepthAttachment, sampler textureDepthAttachmentSmplr, thread float4& gl_FragCoord)
{
    float4 depthSample = textureDepthAttachment.sample(textureDepthAttachmentSmplr, (gl_FragCoord.xy / float2(_32.viewport.zw)));
    float param = depthSample.x;
    float param_1 = gl_FragCoord.z;
    return smoothstep(0.0, 0.001599999959580600261688232421875, fast::clamp(calcDepth(param, _32) - calcDepth(param_1, _32), 0.0, 1.0));
}

fragment main0_out main0(main0_in in [[stage_in]], constant uniformsBlock& _32 [[buffer(0)]], texture2d<float> textureDiffusemap [[texture(0)]], texture2d<float> textureNextDiffusemap [[texture(1)]], texture2d<float> textureDepthAttachment [[texture(2)]], sampler textureDiffusemapSmplr [[sampler(0)]], sampler textureNextDiffusemapSmplr [[sampler(1)]], sampler textureDepthAttachmentSmplr [[sampler(2)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    float3 textureColor = mix(textureDiffusemap.sample(textureDiffusemapSmplr, in.inDiffusemap).xyz, textureNextDiffusemap.sample(textureNextDiffusemapSmplr, in.inNextDiffusemap).xyz, float3(in.inLerp));
    float3 color = in.inColor.xyz;
    if (in.inLighting > 0.0)
    {
        color = mix(color, color * in.inDiffuse, float3(in.inLighting));
    }
    bool _144 = _32.viewType == 3;
    bool _152;
    if (!_144)
    {
        _152 = in.inSurface > 0.5;
    }
    else
    {
        _152 = _144;
    }
    float _153;
    if (_152)
    {
        _153 = 1.0;
    }
    else
    {
        _153 = soften(_32, textureDepthAttachment, textureDepthAttachmentSmplr, gl_FragCoord);
    }
    float softness = _153;
    out.outColor = float4((textureColor * color) * softness, 1.0);
    float4 _173 = out.outColor;
    float3 _175 = _173.xyz * (1.0 - in.inFog);
    out.outColor.x = _175.x;
    out.outColor.y = _175.y;
    out.outColor.z = _175.z;
    return out;
}

