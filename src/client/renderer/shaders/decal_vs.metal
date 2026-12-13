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
float fogFactor(thread const float& dist, thread const float3& position, constant uniformsBlock& _30)
{
    float fog = smoothstep(_30.fogParams.x, fast::max(_30.fogParams.y, _30.fogParams.x + 1.0), dist);
    if (_30.fogParams.w > 0.0)
    {
        float2 inside = fast::min(position.xy - _30.fogBounds.xy, _30.fogBounds.zw - position.xy);
        fog = fast::max(fog, 1.0 - smoothstep(0.0, _30.fogParams.w, fast::min(inside.x, inside.y)));
    }
    return _30.fogColor.w * fog;
}

vertex main0_out main0(main0_in in [[stage_in]], constant uniformsBlock& _30 [[buffer(0)]], constant localsBlock& _153 [[buffer(1)]], const device decalInstancesBlock& _97 [[buffer(2)]])
{
    main0_out out = {};
    uint _103 = in.inInstance & 16777215u;
    DecalInstance instance;
    instance.origin = _97.decalInstances[_103].origin;
    instance.normal = _97.decalInstances[_103].normal;
    instance.tangent = _97.decalInstances[_103].tangent;
    instance.bitangent = _97.decalInstances[_103].bitangent;
    instance.texcoords = _97.decalInstances[_103].texcoords;
    instance.color = _97.decalInstances[_103].color;
    instance.params = _97.decalInstances[_103].params;
    uint age = uint(_30.ticks) - instance.params.x;
    uint lifetime = instance.params.y;
    float4 position = float4(in.inPosition, 1.0);
    out.outModelPosition = float3((_153.model * position).xyz);
    out.outModelNormal = fast::normalize(float3((_153.model * float4(instance.normal.xyz, 0.0)).xyz));
    float3 delta = in.inPosition - instance.origin.xyz;
    float2 st = ((float2(dot(delta, instance.tangent.xyz), dot(delta, instance.bitangent.xyz)) / float2(instance.origin.w)) * 0.5) + float2(0.5);
    out.outTexcoord = mix(instance.texcoords.xy, instance.texcoords.zw, st);
    out.outColor = instance.color;
    out.outColor.w *= (1.0 - fast::clamp(float(age) / float(lifetime), 0.0, 1.0));
    float4x4 _239 = _30.projection3D * _30.view;
    float4x4 _242 = _239 * _153.model;
    float4 _244 = _242 * position;
    out.gl_Position = _244;
    float param = length(((_30.view * _153.model) * position).xyz);
    float3 param_1 = out.outModelPosition;
    out.outFog = fogFactor(param, param_1, _30);
    if ((in.inInstance >> uint(24)) != instance.params.z)
    {
        out.gl_Position = float4(2.0, 2.0, 2.0, 1.0);
    }
    return out;
}

