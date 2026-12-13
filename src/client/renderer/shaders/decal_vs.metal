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
    float4 gl_Position [[position, invariant]];
};

struct main0_in
{
    float3 inPosition [[attribute(0)]];
    uint inInstance [[attribute(1)]];
};

static inline __attribute__((always_inline))
float fogFactor(thread const float& dist, constant uniformsBlock& _27)
{
    return _27.fogColor.w * smoothstep(_27.fogParams.x, fast::max(_27.fogParams.y, _27.fogParams.x + 1.0), dist);
}

vertex main0_out main0(main0_in in [[stage_in]], constant uniformsBlock& _27 [[buffer(0)]], constant localsBlock& _114 [[buffer(1)]], const device decalInstancesBlock& _58 [[buffer(2)]])
{
    main0_out out = {};
    uint _64 = in.inInstance & 16777215u;
    DecalInstance instance;
    instance.origin = _58.decalInstances[_64].origin;
    instance.normal = _58.decalInstances[_64].normal;
    instance.tangent = _58.decalInstances[_64].tangent;
    instance.bitangent = _58.decalInstances[_64].bitangent;
    instance.texcoords = _58.decalInstances[_64].texcoords;
    instance.color = _58.decalInstances[_64].color;
    instance.params = _58.decalInstances[_64].params;
    uint age = uint(_27.ticks) - instance.params.x;
    uint lifetime = instance.params.y;
    float4 position = float4(in.inPosition, 1.0);
    out.outModelPosition = float3((_114.model * position).xyz);
    out.outModelNormal = fast::normalize(float3((_114.model * float4(instance.normal.xyz, 0.0)).xyz));
    float3 delta = in.inPosition - instance.origin.xyz;
    float2 st = ((float2(dot(delta, instance.tangent.xyz), dot(delta, instance.bitangent.xyz)) / float2(instance.origin.w)) * 0.5) + float2(0.5);
    out.outTexcoord = mix(instance.texcoords.xy, instance.texcoords.zw, st);
    out.outColor = instance.color;
    out.outColor.w *= (1.0 - fast::clamp(float(age) / float(lifetime), 0.0, 1.0));
    float4x4 _203 = _27.projection3D * _27.view;
    float4x4 _206 = _203 * _114.model;
    float4 _208 = _206 * position;
    out.gl_Position = _208;
    float param = length(((_27.view * _114.model) * position).xyz);
    out.outFog = fogFactor(param, _27);
    if ((in.inInstance >> uint(24)) != instance.params.z)
    {
        out.gl_Position = float4(2.0, 2.0, 2.0, 1.0);
    }
    return out;
}

