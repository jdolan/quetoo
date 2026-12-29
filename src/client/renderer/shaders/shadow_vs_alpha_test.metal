#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

struct localsBlock
{
    float4x4 model;
    float4x4 lightView;
    float4 lightOrigin;
    float lerp;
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

struct main0_out
{
    float3 outPosition [[user(locn0)]];
    float outLightRadius [[user(locn1)]];
    float2 outDiffusemap [[user(locn2)]];
    float4 gl_Position [[position, invariant]];
};

struct main0_in
{
    float3 inPosition [[attribute(0)]];
    float3 inNextPosition [[attribute(1)]];
    float2 inDiffusemap [[attribute(2)]];
};

vertex main0_out main0(main0_in in [[stage_in]], constant uniformsBlock& _77 [[buffer(0)]], constant localsBlock& _14 [[buffer(1)]])
{
    main0_out out = {};
    float3 position = float3((_14.model * float4(mix(in.inPosition, in.inNextPosition, float3(_14.lerp)), 1.0)).xyz) - _14.lightOrigin.xyz;
    out.outPosition = position;
    out.outLightRadius = _14.lightOrigin.w;
    out.outDiffusemap = in.inDiffusemap;
    float4x4 _84 = _77.lightProjection * _14.lightView;
    float4 _89 = float4(position, 1.0);
    float4 _90 = _84 * _89;
    out.gl_Position = _90;
    return out;
}

