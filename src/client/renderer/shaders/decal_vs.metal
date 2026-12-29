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
float3 viewOrigin(constant uniformsBlock& _58)
{
    return -(transpose(float3x3(_58.view[0].xyz, _58.view[1].xyz, _58.view[2].xyz)) * _58.view[3].xyz);
}

static inline __attribute__((always_inline))
float fogDensity(thread const float& z, constant uniformsBlock& _58)
{
    return exp((-fast::max(z - _58.fogCeiling, 0.0)) / _58.fogFalloff);
}

static inline __attribute__((always_inline))
float fogColumn(thread const float& low, thread const float& high, constant uniformsBlock& _58)
{
    float beneath = fast::min(high, _58.fogCeiling) - fast::min(low, _58.fogCeiling);
    float param = fast::max(low, _58.fogCeiling);
    float param_1 = fast::max(high, _58.fogCeiling);
    float above = _58.fogFalloff * (fogDensity(param, _58) - fogDensity(param_1, _58));
    return beneath + above;
}

static inline __attribute__((always_inline))
float fogLayer(thread const float3& position, constant uniformsBlock& _58)
{
    float eye = viewOrigin(_58).z;
    float low = fast::min(eye, position.z);
    float high = fast::max(eye, position.z);
    float span = high - low;
    float _280;
    if (span > 1.0)
    {
        float param = low;
        float param_1 = high;
        _280 = fogColumn(param, param_1, _58) / span;
    }
    else
    {
        float param_2 = 0.5 * (low + high);
        _280 = fogDensity(param_2, _58);
    }
    float mean = _280;
    return mix(mean, 1.0, _58.fogAbove);
}

static inline __attribute__((always_inline))
float fogFactor(thread const float& dist, thread const float3& position, constant uniformsBlock& _58)
{
    float3 param = position;
    return (_58.fogColor.w * _58.fogOpacity) * smoothstep(_58.fogParams.x, fast::max(_58.fogParams.y, _58.fogParams.x + 1.0), dist * fogLayer(param, _58));
}

static inline __attribute__((always_inline))
float distanceFactor(thread const float3& eye, thread const float3& position, constant uniformsBlock& _58)
{
    if (_58.fogHorizon.y <= 0.0)
    {
        return 0.0;
    }
    return smoothstep(_58.fogHorizon.x, fast::max(_58.fogHorizon.y, _58.fogHorizon.x + 1.0), distance(eye, position));
}

static inline __attribute__((always_inline))
float edgeFactor(thread const float3& eye, thread const float3& position, constant uniformsBlock& _58)
{
    if (_58.fogParams.w <= 0.0)
    {
        return 0.0;
    }
    float density = 0.0;
    for (int i = 0; i < 16; i++)
    {
        float2 p = mix(eye.xy, position.xy, float2((float(i) + 0.5) / 16.0));
        float2 inside = fast::min(p - _58.fogBounds.xy, _58.fogBounds.zw - p);
        density += (1.0 - smoothstep(0.0, _58.fogParams.w, fast::min(inside.x, inside.y)));
    }
    float depth = (((6.0 * density) / 16.0) * distance(eye.xy, position.xy)) / _58.fogParams.w;
    return 1.0 - exp(-depth);
}

static inline __attribute__((always_inline))
float horizonFactor(thread const float3& position, constant uniformsBlock& _58)
{
    if (_58.fogColor.w <= 0.0)
    {
        return 0.0;
    }
    float3 eye = viewOrigin(_58);
    float3 param = eye;
    float3 param_1 = position;
    float3 param_2 = eye;
    float3 param_3 = position;
    return _58.fogColor.w * fast::max(distanceFactor(param, param_1, _58), edgeFactor(param_2, param_3, _58));
}

vertex main0_out main0(main0_in in [[stage_in]], constant uniformsBlock& _58 [[buffer(0)]], constant localsBlock& _388 [[buffer(1)]], const device decalInstancesBlock& _336 [[buffer(2)]])
{
    main0_out out = {};
    uint _341 = in.inInstance & 16777215u;
    DecalInstance instance;
    instance.origin = _336.decalInstances[_341].origin;
    instance.normal = _336.decalInstances[_341].normal;
    instance.tangent = _336.decalInstances[_341].tangent;
    instance.bitangent = _336.decalInstances[_341].bitangent;
    instance.texcoords = _336.decalInstances[_341].texcoords;
    instance.color = _336.decalInstances[_341].color;
    instance.params = _336.decalInstances[_341].params;
    uint age = uint(_58.ticks) - instance.params.x;
    uint lifetime = instance.params.y;
    float4 position = float4(in.inPosition, 1.0);
    out.outModelPosition = float3((_388.model * position).xyz);
    out.outModelNormal = fast::normalize(float3((_388.model * float4(instance.normal.xyz, 0.0)).xyz));
    float3 delta = in.inPosition - instance.origin.xyz;
    float2 st = ((float2(dot(delta, instance.tangent.xyz), dot(delta, instance.bitangent.xyz)) / float2(instance.origin.w)) * 0.5) + float2(0.5);
    out.outTexcoord = mix(instance.texcoords.xy, instance.texcoords.zw, st);
    out.outColor = instance.color;
    out.outColor.w *= (1.0 - fast::clamp(float(age) / float(lifetime), 0.0, 1.0));
    float4x4 _472 = _58.projection3D * _58.view;
    float4x4 _475 = _472 * _388.model;
    float4 _477 = _475 * position;
    out.gl_Position = _477;
    float param = length(((_58.view * _388.model) * position).xyz);
    float3 param_1 = out.outModelPosition;
    out.outFog = fogFactor(param, param_1, _58);
    float3 param_2 = out.outModelPosition;
    out.outHorizon = horizonFactor(param_2, _58);
    if ((in.inInstance >> uint(24)) != instance.params.z)
    {
        out.gl_Position = float4(2.0, 2.0, 2.0, 1.0);
    }
    return out;
}

