#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

struct localsBlock
{
    float4x4 model;
    float4x4 shadow;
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
    float4 texels;
    float4x4 shadows[4];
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
    DirectionalLight directionalLights[2];
};

struct main0_out
{
    float2 outDiffusemap [[user(locn0)]];
    float4 gl_Position [[position, invariant]];
};

struct main0_in
{
    float3 inPosition [[attribute(0)]];
    float3 inNextPosition [[attribute(1)]];
    float2 inDiffusemap [[attribute(2)]];
};

vertex main0_out main0(main0_in in [[stage_in]], constant localsBlock& _25 [[buffer(1)]])
{
    main0_out out = {};
    out.outDiffusemap = in.inDiffusemap;
    float4x4 _32 = _25.shadow * _25.model;
    float3 _43 = float3(_25.lerp);
    float3 _44 = mix(in.inPosition, in.inNextPosition, _43);
    float _46 = _44.x;
    float _47 = _44.y;
    float _48 = _44.z;
    float4 _49 = float4(_46, _47, _48, 1.0);
    float4 _50 = _32 * _49;
    out.gl_Position = _50;
    return out;
}

