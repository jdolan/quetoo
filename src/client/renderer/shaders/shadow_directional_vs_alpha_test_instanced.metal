#pragma clang diagnostic ignored "-Wmissing-prototypes"
#pragma clang diagnostic ignored "-Wmissing-braces"

#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

template<typename T, size_t Num>
struct spvUnsafeArray
{
    T elements[Num ? Num : 1];
    
    thread T& operator [] (size_t pos) thread
    {
        return elements[pos];
    }
    constexpr const thread T& operator [] (size_t pos) const thread
    {
        return elements[pos];
    }
    
    device T& operator [] (size_t pos) device
    {
        return elements[pos];
    }
    constexpr const device T& operator [] (size_t pos) const device
    {
        return elements[pos];
    }
    
    constexpr const constant T& operator [] (size_t pos) const constant
    {
        return elements[pos];
    }
    
    threadgroup T& operator [] (size_t pos) threadgroup
    {
        return elements[pos];
    }
    constexpr const threadgroup T& operator [] (size_t pos) const threadgroup
    {
        return elements[pos];
    }
};

struct InstanceWake
{
    float4 start;
    float4 end;
    float4 direction;
    float4 speed;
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

struct InstanceWake_1
{
    float4 start;
    float4 end;
    float4 direction;
    float4 speed;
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
    InstanceWake_1 wakes[4];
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
float3 viewOrigin(constant uniformsBlock& _60)
{
    return -(transpose(float3x3(_60.view[0].xyz, _60.view[1].xyz, _60.view[2].xyz)) * _60.view[3].xyz);
}

static inline __attribute__((always_inline))
float instanceDissolve(thread const float4& fade, thread const float3& origin, constant uniformsBlock& _60)
{
    if (fade.x <= 0.0)
    {
        return 0.0;
    }
    return fast::clamp((distance(origin, viewOrigin(_60)) - (fade.x - fade.y)) / fade.y, 0.0, 1.0);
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
float2 instanceWake(thread const float3& point, thread const spvUnsafeArray<InstanceWake, 4>& wakes)
{
    float2 strongest = float2(0.0);
    for (int i = 0; i < 4; i++)
    {
        InstanceWake wake = wakes[i];
        if (wake.start.w <= 0.0)
        {
            break;
        }
        float3 line = wake.end.xyz - wake.start.xyz;
        float along = fast::clamp(dot(point - wake.start.xyz, line) / fast::max(dot(line, line), 9.9999997473787516355514526367188e-05), 0.0, 1.0);
        float3 offset = point - (wake.start.xyz + (line * along));
        float radius = mix(wake.start.w, wake.end.w, along);
        float r2 = dot(offset, offset) / (radius * radius);
        float gauss = exp(-r2);
        float edge = fast::max(1.0 - (sqrt(r2) / 3.0), 0.0);
        float vortex = (((wake.direction.w * (1.0 - gauss)) / fast::max(r2, 9.9999997473787516355514526367188e-05)) * edge) * edge;
        float3 velocity = (((wake.direction.xyz * mix(wake.speed.x, wake.speed.y, along)) * gauss) * edge) - (cross(wake.direction.xyz, offset) * vortex);
        if (dot(velocity.xy, velocity.xy) > dot(strongest, strongest))
        {
            strongest = velocity.xy;
        }
    }
    return strongest;
}

static inline __attribute__((always_inline))
float3 instanceSway(thread const float3& position, thread const float4& wind, thread const float4& gusts, thread const spvUnsafeArray<InstanceWake, 4>& wakes, thread const float& rate, constant uniformsBlock& _60, thread float4& inInstanceOrigin)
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
    float seconds = float(_60.ticks) * 0.001000000047497451305389404296875;
    float shiver = sin((seconds * rate) + dot(origin, float2(0.709999978542327880859375, 1.12999999523162841796875)));
    float beat = sin(((seconds * 4.0) * rate) + dot(origin, float2(2.2999999523162841796875, 1.7000000476837158203125)));
    float3 param = position;
    spvUnsafeArray<InstanceWake, 4> param_1 = wakes;
    float2 velocity = ((wind.xy * fast::max(wind.z + (wind.w * gust), 0.0)) * (1.0 + (0.300000011920928955078125 * shiver))) + (instanceWake(param, param_1) * (1.0 + (0.4000000059604644775390625 * beat)));
    float speed = length(velocity);
    if (speed <= 0.0)
    {
        return float3(0.0);
    }
    float most = 0.699999988079071044921875 * height;
    float lean = most * (1.0 - exp((((((-gusts.w) * speed) * height) * height) / inInstanceOrigin.w) / most));
    return float3((velocity / float2(speed)) * lean, (((-0.5) * lean) * lean) / height);
}

vertex main0_out main0(main0_in in [[stage_in]], constant uniformsBlock& _60 [[buffer(0)]], constant localsBlock& _594 [[buffer(1)]])
{
    main0_out out = {};
    out.outDiffusemap = in.inDiffusemap;
    float4 param = _594.fade;
    float3 param_1 = in.inInstanceOrigin.xyz;
    out.outDissolve = instanceDissolve(param, param_1, _60);
    if (out.outDissolve >= 1.0)
    {
        out.gl_Position = float4(2.0, 2.0, 2.0, 1.0);
        return out;
    }
    float4x4 model = instanceMatrix(in.inInstanceAngles, in.inInstanceOrigin) * _594.entityModel;
    float4 position = model * float4(mix(in.inPosition, in.inNextPosition, float3(_594.lerp)), 1.0);
    float3 param_2 = position.xyz;
    float4 param_3 = _594.wind;
    float4 param_4 = _594.gusts;
    spvUnsafeArray<InstanceWake, 4> param_5;
    param_5[0].start = _594.wakes[0].start;
    param_5[0].end = _594.wakes[0].end;
    param_5[0].direction = _594.wakes[0].direction;
    param_5[0].speed = _594.wakes[0].speed;
    param_5[1].start = _594.wakes[1].start;
    param_5[1].end = _594.wakes[1].end;
    param_5[1].direction = _594.wakes[1].direction;
    param_5[1].speed = _594.wakes[1].speed;
    param_5[2].start = _594.wakes[2].start;
    param_5[2].end = _594.wakes[2].end;
    param_5[2].direction = _594.wakes[2].direction;
    param_5[2].speed = _594.wakes[2].speed;
    param_5[3].start = _594.wakes[3].start;
    param_5[3].end = _594.wakes[3].end;
    param_5[3].direction = _594.wakes[3].direction;
    param_5[3].speed = _594.wakes[3].speed;
    float param_6 = _594.fade.w;
    float4 _697 = position;
    float3 _699 = _697.xyz + instanceSway(param_2, param_3, param_4, param_5, param_6, _60, in.inInstanceOrigin);
    position.x = _699.x;
    position.y = _699.y;
    position.z = _699.z;
    float4 _709 = _594.shadow * position;
    out.gl_Position = _709;
    return out;
}

