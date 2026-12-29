#pragma clang diagnostic ignored "-Wmissing-prototypes"

#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

struct localsBlock
{
    float4x4 entityModel;
    float4x4 lightView;
    float4 lightOrigin;
    float lerp;
    float4 fade;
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
    float4 inInstanceOrigin [[attribute(9)]];
    float4 inInstanceAngles [[attribute(10)]];
};

static inline __attribute__((always_inline))
float4x4 instanceMatrix(thread const float3& angles, thread const float3& origin, thread const float& scale)
{
    float3 a = angles * 0.01745329238474369049072265625;
    float sp = sin(a.x);
    float cp = cos(a.x);
    float sy = sin(a.y);
    float cy = cos(a.y);
    float sr = sin(a.z);
    float cr = cos(a.z);
    return float4x4(float4(float4((cp * cy) * scale, (cp * sy) * scale, (-sp) * scale, 0.0)), float4(float4((((sr * sp) * cy) - (cr * sy)) * scale, (((sr * sp) * sy) + (cr * cy)) * scale, (sr * cp) * scale, 0.0)), float4(float4((((cr * sp) * cy) + (sr * sy)) * scale, (((cr * sp) * sy) - (sr * cy)) * scale, (cr * cp) * scale, 0.0)), float4(float4(origin, 1.0)));
}

static inline __attribute__((always_inline))
float4x4 instanceMatrix(thread float4& inInstanceAngles, thread float4& inInstanceOrigin)
{
    float3 param = inInstanceAngles.xyz;
    float3 param_1 = inInstanceOrigin.xyz;
    float param_2 = inInstanceOrigin.w;
    return instanceMatrix(param, param_1, param_2);
}

vertex main0_out main0(main0_in in [[stage_in]], constant uniformsBlock& _261 [[buffer(0)]], constant localsBlock& _175 [[buffer(1)]])
{
    main0_out out = {};
    if (distance(in.inInstanceOrigin.xyz, _175.lightOrigin.xyz) > (_175.lightOrigin.w + (_175.fade.z * in.inInstanceOrigin.w)))
    {
        out.gl_Position = float4(2.0, 2.0, 2.0, 1.0);
        return out;
    }
    float4x4 model = instanceMatrix(in.inInstanceAngles, in.inInstanceOrigin) * _175.entityModel;
    float3 position = float3((model * float4(mix(in.inPosition, in.inNextPosition, float3(_175.lerp)), 1.0)).xyz) - _175.lightOrigin.xyz;
    out.outPosition = position;
    out.outLightRadius = _175.lightOrigin.w;
    out.outDiffusemap = in.inDiffusemap;
    float4x4 _267 = _261.lightProjection * _175.lightView;
    float4 _272 = float4(position, 1.0);
    float4 _273 = _267 * _272;
    out.gl_Position = _273;
    return out;
}

