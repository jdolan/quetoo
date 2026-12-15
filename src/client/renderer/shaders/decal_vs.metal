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

struct DecalInstance
{
    float4 origin;
    float4 normal;
    float4 tangent;
    float4 bitangent;
    float4 texcoords;
    float4 color;
    uint4 params;
};

struct DecalInstance_1
{
    float4 origin;
    float4 normal;
    float4 tangent;
    float4 bitangent;
    float4 texcoords;
    float4 color;
    uint4 params;
};

struct decalInstancesBlock
{
    DecalInstance_1 decalInstances[1];
};

struct localsBlock
{
    float4x4 model;
};

struct main0_out
{
    float3 outModelPosition [[user(locn0)]];
    float3 outModelNormal [[user(locn1)]];
    float2 outTexcoord [[user(locn2)]];
    float4 outColor [[user(locn3)]];
    float outFog [[user(locn4)]];
    float outHorizon [[user(locn5)]];
    float4 gl_Position [[position, invariant]];
};

struct main0_in
{
    float3 inPosition [[attribute(0)]];
    uint inInstance [[attribute(1)]];
};

static inline __attribute__((always_inline))
float fogFactor(thread const float& dist, constant uniformsBlock& _44)
{
    return _44.fogColor.w * smoothstep(_44.fogParams.x, fast::max(_44.fogParams.y, _44.fogParams.x + 1.0), dist);
}

static inline __attribute__((always_inline))
float3 viewOrigin(constant uniformsBlock& _44)
{
    return -(transpose(float3x3(_44.view[0].xyz, _44.view[1].xyz, _44.view[2].xyz)) * _44.view[3].xyz);
}

static inline __attribute__((always_inline))
float distanceFactor(thread const float3& eye, thread const float3& position, constant uniformsBlock& _44)
{
    if (_44.fogHorizon.y <= 0.0)
    {
        return 0.0;
    }
    return smoothstep(_44.fogHorizon.x, fast::max(_44.fogHorizon.y, _44.fogHorizon.x + 1.0), distance(eye, position));
}

static inline __attribute__((always_inline))
float edgeFactor(thread const float3& eye, thread const float3& position, constant uniformsBlock& _44)
{
    if (_44.fogParams.w <= 0.0)
    {
        return 0.0;
    }
    float density = 0.0;
    for (int i = 0; i < 16; i++)
    {
        float2 p = mix(eye.xy, position.xy, float2((float(i) + 0.5) / 16.0));
        float2 inside = fast::min(p - _44.fogBounds.xy, _44.fogBounds.zw - p);
        density += (1.0 - smoothstep(0.0, _44.fogParams.w, fast::min(inside.x, inside.y)));
    }
    float depth = (((6.0 * density) / 16.0) * distance(eye.xy, position.xy)) / _44.fogParams.w;
    return 1.0 - exp(-depth);
}

static inline __attribute__((always_inline))
float horizonFactor(thread const float3& position, constant uniformsBlock& _44)
{
    if (_44.fogColor.w <= 0.0)
    {
        return 0.0;
    }
    float3 eye = viewOrigin(_44);
    float3 param = eye;
    float3 param_1 = position;
    float3 param_2 = eye;
    float3 param_3 = position;
    return _44.fogColor.w * fast::max(distanceFactor(param, param_1, _44), edgeFactor(param_2, param_3, _44));
}

vertex main0_out main0(main0_in in [[stage_in]], constant uniformsBlock& _44 [[buffer(0)]], constant localsBlock& _275 [[buffer(1)]], const device decalInstancesBlock& _223 [[buffer(2)]])
{
    main0_out out = {};
    uint _228 = in.inInstance & 16777215u;
    DecalInstance instance;
    instance.origin = _223.decalInstances[_228].origin;
    instance.normal = _223.decalInstances[_228].normal;
    instance.tangent = _223.decalInstances[_228].tangent;
    instance.bitangent = _223.decalInstances[_228].bitangent;
    instance.texcoords = _223.decalInstances[_228].texcoords;
    instance.color = _223.decalInstances[_228].color;
    instance.params = _223.decalInstances[_228].params;
    uint age = uint(_44.ticks) - instance.params.x;
    uint lifetime = instance.params.y;
    float4 position = float4(in.inPosition, 1.0);
    out.outModelPosition = float3((_275.model * position).xyz);
    out.outModelNormal = fast::normalize(float3((_275.model * float4(instance.normal.xyz, 0.0)).xyz));
    float3 delta = in.inPosition - instance.origin.xyz;
    float2 st = ((float2(dot(delta, instance.tangent.xyz), dot(delta, instance.bitangent.xyz)) / float2(instance.origin.w)) * 0.5) + float2(0.5);
    out.outTexcoord = mix(instance.texcoords.xy, instance.texcoords.zw, st);
    out.outColor = instance.color;
    out.outColor.w *= (1.0 - fast::clamp(float(age) / float(lifetime), 0.0, 1.0));
    float4x4 _359 = _44.projection3D * _44.view;
    float4x4 _362 = _359 * _275.model;
    float4 _364 = _362 * position;
    out.gl_Position = _364;
    float param = length(((_44.view * _275.model) * position).xyz);
    out.outFog = fogFactor(param, _44);
    float3 param_1 = out.outModelPosition;
    out.outHorizon = horizonFactor(param_1, _44);
    if ((in.inInstance >> uint(24)) != instance.params.z)
    {
        out.gl_Position = float4(2.0, 2.0, 2.0, 1.0);
    }
    return out;
}

