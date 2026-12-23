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

struct localsBlock
{
    float4x4 entityModel;
    float4x4 shadow;
    float lerp;
    float dissolve;
    float4 fade;
    float4 wind;
    float4 gusts;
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
float3 viewOrigin(constant uniformsBlock& _50)
{
    return -(transpose(float3x3(_50.view[0].xyz, _50.view[1].xyz, _50.view[2].xyz)) * _50.view[3].xyz);
}

static inline __attribute__((always_inline))
float instanceDissolve(thread const float4& fade, thread const float3& origin, constant uniformsBlock& _50)
{
    if (fade.x <= 0.0)
    {
        return 0.0;
    }
    return fast::clamp((distance(origin, viewOrigin(_50)) - (fade.x - fade.y)) / fade.y, 0.0, 1.0);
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

static inline __attribute__((always_inline))
float3 instanceSway(thread const float3& position, thread const float4& wind, thread const float4& gusts, thread const float& rate, constant uniformsBlock& _50, thread float4& inInstanceOrigin)
{
    float height = position.z - inInstanceOrigin.z;
    if ((gusts.w <= 0.0) || (height <= 0.0))
    {
        return float3(0.0);
    }
    float2 origin = inInstanceOrigin.xy;
    float along = (dot(origin, wind.xy) - gusts.y) * gusts.x;
    float across = dot(origin, float2(-wind.y, wind.x)) * gusts.x;
    float age = gusts.z;
    float gust = ((sin((along + (0.300000011920928955078125 * across)) + age) + sin((((0.430000007152557373046875 * along) - (0.699999988079071044921875 * across)) + (0.589999973773956298828125 * age)) + 1.0)) + sin((((1.89999997615814208984375 * along) + (0.20000000298023223876953125 * across)) - (1.60000002384185791015625 * age)) + 2.0)) / 3.0;
    float shiver = sin(((float(_50.ticks) * 0.001000000047497451305389404296875) * rate) + dot(origin, float2(0.709999978542327880859375, 1.12999999523162841796875)));
    float speed = fast::max(wind.z + (wind.w * gust), 0.0) * (1.0 + (0.300000011920928955078125 * shiver));
    float lean = fast::min((((gusts.w * speed) * height) * height) / inInstanceOrigin.w, 0.699999988079071044921875 * height);
    return float3(wind.xy * lean, (((-0.5) * lean) * lean) / height);
}

vertex main0_out main0(main0_in in [[stage_in]], constant uniformsBlock& _50 [[buffer(0)]], constant localsBlock& _399 [[buffer(1)]])
{
    main0_out out = {};
    out.outDiffusemap = in.inDiffusemap;
    float4 param = _399.fade;
    float3 param_1 = in.inInstanceOrigin.xyz;
    out.outDissolve = instanceDissolve(param, param_1, _50);
    if (out.outDissolve >= 1.0)
    {
        out.gl_Position = float4(2.0, 2.0, 2.0, 1.0);
        return out;
    }
    float4x4 model = instanceMatrix(in.inInstanceAngles, in.inInstanceOrigin) * _399.entityModel;
    float4 position = model * float4(mix(in.inPosition, in.inNextPosition, float3(_399.lerp)), 1.0);
    float3 param_2 = position.xyz;
    float4 param_3 = _399.wind;
    float4 param_4 = _399.gusts;
    float param_5 = _399.fade.w;
    float4 _459 = position;
    float3 _461 = _459.xyz + instanceSway(param_2, param_3, param_4, param_5, _50, in.inInstanceOrigin);
    position.x = _461.x;
    position.y = _461.y;
    position.z = _461.z;
    float4 _472 = _399.shadow * position;
    out.gl_Position = _472;
    return out;
}

