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
    float4 gl_Position [[position, invariant]];
};

struct main0_in
{
    float3 inPosition [[attribute(0)]];
    float3 inNextPosition [[attribute(1)]];
};

vertex main0_out main0(main0_in in [[stage_in]], constant localsBlock& _19 [[buffer(1)]])
{
    main0_out out = {};
    float4x4 _26 = _19.shadow * _19.model;
    float3 _37 = float3(_19.lerp);
    float3 _38 = mix(in.inPosition, in.inNextPosition, _37);
    float _40 = _38.x;
    float _41 = _38.y;
    float _42 = _38.z;
    float4 _43 = float4(_40, _41, _42, 1.0);
    float4 _44 = _26 * _43;
    out.gl_Position = _44;
    return out;
}

