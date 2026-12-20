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

struct Light
{
    float4 origin;
    float4 color;
    float2 tile;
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

struct voxelLightDataBlock
{
    int voxelLightDataElements[1];
};

struct Light_1
{
    float4 origin;
    float4 color;
    float2 tile;
};

struct bspLightsBlock
{
    int numBspLights;
    Light_1 bspLights[1];
};

struct voxelLightIndicesBlock
{
    int voxelLightIndices[1];
};

struct dynamicLightsBlock
{
    int numDynamicLights;
    Light_1 dynamicLights[1];
};

struct spriteLocalsBlock
{
    uint4 activeDynamicLights[4];
};

struct SpriteInstance
{
    float4 center;
    float4 a;
    float4 b;
    float4 texcoords;
    float4 nextTexcoords;
    float4 color;
};

struct SpriteInstance_1
{
    float4 center;
    float4 a;
    float4 b;
    float4 texcoords;
    float4 nextTexcoords;
    float4 color;
};

struct spriteInstancesBlock
{
    SpriteInstance_1 spriteInstances[1];
};

constant spvUnsafeArray<float2, 4> _628 = spvUnsafeArray<float2, 4>({ float2(1.0, -1.0), float2(1.0), float2(-1.0, 1.0), float2(-1.0) });
constant spvUnsafeArray<float2, 4> _663 = spvUnsafeArray<float2, 4>({ float2(0.0), float2(1.0, 0.0), float2(1.0), float2(0.0, 1.0) });

struct main0_out
{
    float2 outDiffusemap [[user(locn0)]];
    float2 outNextDiffusemap [[user(locn1)]];
    float4 outColor [[user(locn2)]];
    float outLerp [[user(locn3)]];
    float outLighting [[user(locn4)]];
    float3 outDiffuse [[user(locn5)]];
    float outFog [[user(locn6)]];
    float outSurface [[user(locn7)]];
    float4 gl_Position [[position, invariant]];
};

static inline __attribute__((always_inline))
int3 spriteVoxelXyz(thread const float3& position, constant uniformsBlock& _89)
{
    float3 pos = position - _89.voxels.mins.xyz;
    int3 voxel = int3(floor(pos / float3(32.0)));
    return clamp(voxel, int3(0), int3(_89.voxels.size.xyz) - int3(1));
}

static inline __attribute__((always_inline))
float3 lightColor(thread const Light& l, constant uniformsBlock& _89)
{
    float3 color = (l.color.xyz * l.color.w) * _89.modulate;
    float luma = dot(color, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
    return mix(float3(luma), color, float3(_89.saturation));
}

static inline __attribute__((always_inline))
float3 spriteLight(thread const Light& light, thread const float3& position, constant uniformsBlock& _89)
{
    float dist = distance(light.origin.xyz, position);
    float atten = fast::clamp(1.0 - (dist / light.origin.w), 0.0, 1.0);
    Light param = light;
    return lightColor(param, _89) * atten;
}

static inline __attribute__((always_inline))
bool dynamicLightActive(thread const spvUnsafeArray<uint4, 4>& mask, thread const int& j)
{
    return (mask[j >> 7][(j >> 5) & 3] & (1u << uint(j & 31))) != 0u;
}

static inline __attribute__((always_inline))
float3 spriteLighting(thread const float3& position, constant uniformsBlock& _89, const device voxelLightDataBlock& _477, const device bspLightsBlock& _504, const device voxelLightIndicesBlock& _508, const device dynamicLightsBlock& _542, constant spriteLocalsBlock& _549)
{
    float3 diffuse = float3(0.0);
    float3 param = position;
    int3 voxel = spriteVoxelXyz(param, _89);
    int index = (((voxel.z * int(_89.voxels.size.y)) + voxel.y) * int(_89.voxels.size.x)) + voxel.x;
    int2 data = int2(_477.voxelLightDataElements[(index * 2) + 0], _477.voxelLightDataElements[(index * 2) + 1]);
    Light param_1;
    for (int i = 0; i < data.y; i++)
    {
        int _512 = data.x + i;
        param_1.origin = _504.bspLights[_508.voxelLightIndices[_512]].origin;
        param_1.color = _504.bspLights[_508.voxelLightIndices[_512]].color;
        param_1.tile = _504.bspLights[_508.voxelLightIndices[_512]].tile;
        float3 param_2 = position;
        diffuse += spriteLight(param_1, param_2, _89);
    }
    spvUnsafeArray<uint4, 4> param_3;
    Light param_5;
    for (int j = 0; j < _542.numDynamicLights; j++)
    {
        param_3[0] = _549.activeDynamicLights[0];
        param_3[1] = _549.activeDynamicLights[1];
        param_3[2] = _549.activeDynamicLights[2];
        param_3[3] = _549.activeDynamicLights[3];
        int param_4 = j;
        if (dynamicLightActive(param_3, param_4))
        {
            param_5.origin = _542.dynamicLights[j].origin;
            param_5.color = _542.dynamicLights[j].color;
            param_5.tile = _542.dynamicLights[j].tile;
            float3 param_6 = position;
            diffuse += spriteLight(param_5, param_6, _89);
        }
    }
    return diffuse;
}

static inline __attribute__((always_inline))
float3 viewOrigin(constant uniformsBlock& _89)
{
    return -(transpose(float3x3(_89.view[0].xyz, _89.view[1].xyz, _89.view[2].xyz)) * _89.view[3].xyz);
}

static inline __attribute__((always_inline))
float fogDensity(thread const float& z, constant uniformsBlock& _89)
{
    return exp((-fast::max(z - _89.fogCeiling, 0.0)) / _89.fogFalloff);
}

static inline __attribute__((always_inline))
float fogColumn(thread const float& low, thread const float& high, constant uniformsBlock& _89)
{
    float beneath = fast::min(high, _89.fogCeiling) - fast::min(low, _89.fogCeiling);
    float param = fast::max(low, _89.fogCeiling);
    float param_1 = fast::max(high, _89.fogCeiling);
    float above = _89.fogFalloff * (fogDensity(param, _89) - fogDensity(param_1, _89));
    return beneath + above;
}

static inline __attribute__((always_inline))
float fogLayer(thread const float3& position, constant uniformsBlock& _89)
{
    float eye = viewOrigin(_89).z;
    float low = fast::min(eye, position.z);
    float high = fast::max(eye, position.z);
    float span = high - low;
    float _309;
    if (span > 1.0)
    {
        float param = low;
        float param_1 = high;
        _309 = fogColumn(param, param_1, _89) / span;
    }
    else
    {
        float param_2 = 0.5 * (low + high);
        _309 = fogDensity(param_2, _89);
    }
    float mean = _309;
    return mix(mean, 1.0, _89.fogAbove);
}

static inline __attribute__((always_inline))
float fogFactor(thread const float& dist, thread const float3& position, constant uniformsBlock& _89)
{
    float3 param = position;
    return (_89.fogColor.w * _89.fogOpacity) * smoothstep(_89.fogParams.x, fast::max(_89.fogParams.y, _89.fogParams.x + 1.0), dist * fogLayer(param, _89));
}

static inline __attribute__((always_inline))
float distanceFactor(thread const float3& eye, thread const float3& position, constant uniformsBlock& _89)
{
    if (_89.fogHorizon.y <= 0.0)
    {
        return 0.0;
    }
    return smoothstep(_89.fogHorizon.x, fast::max(_89.fogHorizon.y, _89.fogHorizon.x + 1.0), distance(eye, position));
}

static inline __attribute__((always_inline))
float edgeFactor(thread const float3& eye, thread const float3& position, constant uniformsBlock& _89)
{
    if (_89.fogParams.w <= 0.0)
    {
        return 0.0;
    }
    float density = 0.0;
    for (int i = 0; i < 16; i++)
    {
        float2 p = mix(eye.xy, position.xy, float2((float(i) + 0.5) / 16.0));
        float2 inside = fast::min(p - _89.fogBounds.xy, _89.fogBounds.zw - p);
        density += (1.0 - smoothstep(0.0, _89.fogParams.w, fast::min(inside.x, inside.y)));
    }
    float depth = (((6.0 * density) / 16.0) * distance(eye.xy, position.xy)) / _89.fogParams.w;
    return 1.0 - exp(-depth);
}

static inline __attribute__((always_inline))
float horizonFactor(thread const float3& position, constant uniformsBlock& _89)
{
    if (_89.fogColor.w <= 0.0)
    {
        return 0.0;
    }
    float3 eye = viewOrigin(_89);
    float3 param = eye;
    float3 param_1 = position;
    float3 param_2 = eye;
    float3 param_3 = position;
    return _89.fogColor.w * fast::max(distanceFactor(param, param_1, _89), edgeFactor(param_2, param_3, _89));
}

vertex main0_out main0(constant uniformsBlock& _89 [[buffer(0)]], constant spriteLocalsBlock& _549 [[buffer(1)]], const device bspLightsBlock& _504 [[buffer(2)]], const device dynamicLightsBlock& _542 [[buffer(3)]], const device voxelLightDataBlock& _477 [[buffer(4)]], const device voxelLightIndicesBlock& _508 [[buffer(5)]], const device spriteInstancesBlock& _601 [[buffer(6)]], uint gl_VertexIndex [[vertex_id]])
{
    main0_out out = {};
    uint corner = uint(int(gl_VertexIndex)) & 3u;
    uint _604 = uint(int(gl_VertexIndex)) >> uint(2);
    SpriteInstance instance;
    instance.center = _601.spriteInstances[_604].center;
    instance.a = _601.spriteInstances[_604].a;
    instance.b = _601.spriteInstances[_604].b;
    instance.texcoords = _601.spriteInstances[_604].texcoords;
    instance.nextTexcoords = _601.spriteInstances[_604].nextTexcoords;
    instance.color = _601.spriteInstances[_604].color;
    float2 signs = _628[corner];
    float3 position = (instance.center.xyz + (instance.a.xyz * signs.x)) + (instance.b.xyz * signs.y);
    out.outDiffusemap = mix(instance.texcoords.xy, instance.texcoords.zw, _663[corner]);
    out.outNextDiffusemap = mix(instance.nextTexcoords.xy, instance.nextTexcoords.zw, _663[corner]);
    out.outColor = instance.color;
    out.outLerp = instance.center.w;
    out.outLighting = instance.a.w;
    out.outSurface = instance.b.w;
    float3 param = position;
    out.outDiffuse = spriteLighting(param, _89, _477, _504, _508, _542, _549);
    float4x4 _708 = _89.projection3D * _89.view;
    float4 _713 = float4(position, 1.0);
    float4 _714 = _708 * _713;
    out.gl_Position = _714;
    float param_1 = length((_89.view * float4(position, 1.0)).xyz);
    float3 param_2 = position;
    float3 param_3 = position;
    out.outFog = fast::max(fogFactor(param_1, param_2, _89), horizonFactor(param_3, _89));
    return out;
}

