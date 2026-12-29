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
    float3 ambient;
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
    float inFog [[user(locn6)]];
};

fragment main0_out main0(main0_in in [[stage_in]], texture2d<float> textureDiffusemap [[texture(0)]], texture2d<float> textureNextDiffusemap [[texture(1)]], sampler textureDiffusemapSmplr [[sampler(0)]], sampler textureNextDiffusemapSmplr [[sampler(1)]])
{
    main0_out out = {};
    float4 texel = mix(textureDiffusemap.sample(textureDiffusemapSmplr, in.inDiffusemap), textureNextDiffusemap.sample(textureNextDiffusemapSmplr, in.inNextDiffusemap), float4(in.inLerp));
    if (((texel.w * in.inColor.w) * (1.0 - in.inFog)) < 0.660000026226043701171875)
    {
        discard_fragment();
    }
    out.outColor = float4(0.0);
    return out;
}

