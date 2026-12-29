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
    float outDissolve [[user(locn1)]];
    float4 gl_Position [[position, invariant]];
};

struct main0_in
{
    float3 inPosition [[attribute(0)]];
    float3 inNextPosition [[attribute(1)]];
};

vertex main0_out main0(main0_in in [[stage_in]], constant localsBlock& _13 [[buffer(1)]])
{
    main0_out out = {};
    out.outDissolve = _13.dissolve;
    float4x4 _32 = _13.shadow * _13.model;
    float3 _42 = float3(_13.lerp);
    float3 _43 = mix(in.inPosition, in.inNextPosition, _42);
    float _45 = _43.x;
    float _46 = _43.y;
    float _47 = _43.z;
    float4 _48 = float4(_45, _46, _47, 1.0);
    float4 _49 = _32 * _48;
    out.gl_Position = _49;
    return out;
}

