#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

struct localsBlock
{
    float4x4 model;
    float4x4 shadow;
    float lerp;
    float dissolve;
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
    float2 outDiffusemap [[user(locn0)]];
    float outDissolve [[user(locn1)]];
    float4 gl_Position [[position, invariant]];
};

struct main0_in
{
    float3 inPosition [[attribute(0)]];
    float3 inNextPosition [[attribute(1)]];
    float2 inDiffusemap [[attribute(2)]];
};

vertex main0_out main0(main0_in in [[stage_in]], constant localsBlock& _19 [[buffer(1)]])
{
    main0_out out = {};
    out.outDiffusemap = in.inDiffusemap;
    out.outDissolve = _19.dissolve;
    float4x4 _38 = _19.shadow * _19.model;
    float3 _48 = float3(_19.lerp);
    float3 _49 = mix(in.inPosition, in.inNextPosition, _48);
    float _51 = _49.x;
    float _52 = _49.y;
    float _53 = _49.z;
    float4 _54 = float4(_51, _52, _53, 1.0);
    float4 _55 = _38 * _54;
    out.gl_Position = _55;
    return out;
}

