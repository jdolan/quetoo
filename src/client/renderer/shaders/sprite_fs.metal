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
float calcDepth(thread const float& z, constant uniformsBlock& _31)
{
    return (_31.depthRange.x * _31.depthRange.y) / ((z * (_31.depthRange.y - _31.depthRange.x)) + _31.depthRange.x);
}

static inline __attribute__((always_inline))
float soften(constant uniformsBlock& _31, texture2d<float> textureDepthAttachment, sampler textureDepthAttachmentSmplr, thread float4& gl_FragCoord)
{
    float4 depthSample = textureDepthAttachment.sample(textureDepthAttachmentSmplr, (gl_FragCoord.xy / float2(_31.viewport.zw)));
    float param = depthSample.x;
    float param_1 = gl_FragCoord.z;
    return smoothstep(0.0, 9.3999996185302734375, calcDepth(param, _31) - calcDepth(param_1, _31));
}

fragment main0_out main0(main0_in in [[stage_in]], constant uniformsBlock& _31 [[buffer(0)]], texture2d<float> textureDiffusemap [[texture(0)]], texture2d<float> textureNextDiffusemap [[texture(1)]], texture2d<float> textureDepthAttachment [[texture(2)]], sampler textureDiffusemapSmplr [[sampler(0)]], sampler textureNextDiffusemapSmplr [[sampler(1)]], sampler textureDepthAttachmentSmplr [[sampler(2)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    float3 textureColor = mix(textureDiffusemap.sample(textureDiffusemapSmplr, in.inDiffusemap).xyz, textureNextDiffusemap.sample(textureNextDiffusemapSmplr, in.inNextDiffusemap).xyz, float3(in.inLerp));
    float3 color = in.inColor.xyz;
    if (in.inLighting > 0.0)
    {
        color = mix(color, color * in.inDiffuse, float3(in.inLighting));
    }
    bool _133 = _31.viewType == 3;
    bool _141;
    if (!_133)
    {
        _141 = in.inSurface > 0.5;
    }
    else
    {
        _141 = _133;
    }
    float _142;
    if (_141)
    {
        _142 = 1.0;
    }
    else
    {
        _142 = soften(_31, textureDepthAttachment, textureDepthAttachmentSmplr, gl_FragCoord);
    }
    float softness = _142;
    out.outColor = float4((textureColor * color) * softness, 1.0);
    float4 _163 = out.outColor;
    float3 _165 = _163.xyz * (1.0 - in.inFog);
    out.outColor.x = _165.x;
    out.outColor.y = _165.y;
    out.outColor.z = _165.z;
    return out;
}

