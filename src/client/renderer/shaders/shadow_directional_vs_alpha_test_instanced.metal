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
};

struct localsBlock
{
    float4x4 entityModel;
    float4x4 shadow;
    float lerp;
    float dissolve;
    float4 fade;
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
    float4 inInstanceOrigin [[attribute(9)]];
    float4 inInstanceAngles [[attribute(10)]];
};

static inline __attribute__((always_inline))
float3 viewOrigin(constant uniformsBlock& _42)
{
    return -(transpose(float3x3(_42.view[0].xyz, _42.view[1].xyz, _42.view[2].xyz)) * _42.view[3].xyz);
}

static inline __attribute__((always_inline))
float instanceDissolve(thread const float4& fade, thread const float3& origin, constant uniformsBlock& _42)
{
    if (fade.x <= 0.0)
    {
        return 0.0;
    }
    return fast::clamp((distance(origin, viewOrigin(_42)) - (fade.x - fade.y)) / fade.y, 0.0, 1.0);
}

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

vertex main0_out main0(main0_in in [[stage_in]], constant uniformsBlock& _42 [[buffer(0)]], constant localsBlock& _244 [[buffer(1)]])
{
    main0_out out = {};
    out.outDiffusemap = in.inDiffusemap;
    float4 param = _244.fade;
    float3 param_1 = in.inInstanceOrigin.xyz;
    out.outDissolve = instanceDissolve(param, param_1, _42);
    if (out.outDissolve >= 1.0)
    {
        out.gl_Position = float4(2.0, 2.0, 2.0, 1.0);
        return out;
    }
    float4x4 model = instanceMatrix(in.inInstanceAngles, in.inInstanceOrigin) * _244.entityModel;
    float4x4 _277 = _244.shadow * model;
    float3 _286 = float3(_244.lerp);
    float3 _287 = mix(in.inPosition, in.inNextPosition, _286);
    float _288 = _287.x;
    float _289 = _287.y;
    float _290 = _287.z;
    float4 _291 = float4(_288, _289, _290, 1.0);
    float4 _292 = _277 * _291;
    out.gl_Position = _292;
    return out;
}

