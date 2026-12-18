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

constant spvUnsafeArray<float2, 4> _516 = spvUnsafeArray<float2, 4>({ float2(1.0, -1.0), float2(1.0), float2(-1.0, 1.0), float2(-1.0) });
constant spvUnsafeArray<float2, 4> _551 = spvUnsafeArray<float2, 4>({ float2(0.0), float2(1.0, 0.0), float2(1.0), float2(0.0, 1.0) });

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
int3 spriteVoxelXyz(thread const float3& position, constant uniformsBlock& _76)
{
    float3 pos = position - _76.voxels.mins.xyz;
    int3 voxel = int3(floor(pos / float3(32.0)));
    return clamp(voxel, int3(0), int3(_76.voxels.size.xyz) - int3(1));
}

static inline __attribute__((always_inline))
float3 lightColor(thread const Light& l, constant uniformsBlock& _76)
{
    float3 color = (l.color.xyz * l.color.w) * _76.modulate;
    float luma = dot(color, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
    return mix(float3(luma), color, float3(_76.saturation));
}

static inline __attribute__((always_inline))
float3 spriteLight(thread const Light& light, thread const float3& position, constant uniformsBlock& _76)
{
    float dist = distance(light.origin.xyz, position);
    float atten = fast::clamp(1.0 - (dist / light.origin.w), 0.0, 1.0);
    Light param = light;
    return lightColor(param, _76) * atten;
}

static inline __attribute__((always_inline))
bool dynamicLightActive(thread const spvUnsafeArray<uint4, 4>& mask, thread const int& j)
{
    return (mask[j >> 7][(j >> 5) & 3] & (1u << uint(j & 31))) != 0u;
}

static inline __attribute__((always_inline))
float3 spriteLighting(thread const float3& position, constant uniformsBlock& _76, const device voxelLightDataBlock& _365, const device bspLightsBlock& _392, const device voxelLightIndicesBlock& _396, const device dynamicLightsBlock& _430, constant spriteLocalsBlock& _437)
{
    float3 diffuse = float3(0.0);
    float3 param = position;
    int3 voxel = spriteVoxelXyz(param, _76);
    int index = (((voxel.z * int(_76.voxels.size.y)) + voxel.y) * int(_76.voxels.size.x)) + voxel.x;
    int2 data = int2(_365.voxelLightDataElements[(index * 2) + 0], _365.voxelLightDataElements[(index * 2) + 1]);
    Light param_1;
    for (int i = 0; i < data.y; i++)
    {
        int _400 = data.x + i;
        param_1.origin = _392.bspLights[_396.voxelLightIndices[_400]].origin;
        param_1.color = _392.bspLights[_396.voxelLightIndices[_400]].color;
        param_1.tile = _392.bspLights[_396.voxelLightIndices[_400]].tile;
        float3 param_2 = position;
        diffuse += spriteLight(param_1, param_2, _76);
    }
    spvUnsafeArray<uint4, 4> param_3;
    Light param_5;
    for (int j = 0; j < _430.numDynamicLights; j++)
    {
        param_3[0] = _437.activeDynamicLights[0];
        param_3[1] = _437.activeDynamicLights[1];
        param_3[2] = _437.activeDynamicLights[2];
        param_3[3] = _437.activeDynamicLights[3];
        int param_4 = j;
        if (dynamicLightActive(param_3, param_4))
        {
            param_5.origin = _430.dynamicLights[j].origin;
            param_5.color = _430.dynamicLights[j].color;
            param_5.tile = _430.dynamicLights[j].tile;
            float3 param_6 = position;
            diffuse += spriteLight(param_5, param_6, _76);
        }
    }
    return diffuse;
}

static inline __attribute__((always_inline))
float fogFactor(thread const float& dist, constant uniformsBlock& _76)
{
    return _76.fogColor.w * smoothstep(_76.fogParams.x, fast::max(_76.fogParams.y, _76.fogParams.x + 1.0), dist);
}

static inline __attribute__((always_inline))
float3 viewOrigin(constant uniformsBlock& _76)
{
    return -(transpose(float3x3(_76.view[0].xyz, _76.view[1].xyz, _76.view[2].xyz)) * _76.view[3].xyz);
}

static inline __attribute__((always_inline))
float distanceFactor(thread const float3& eye, thread const float3& position, constant uniformsBlock& _76)
{
    if (_76.fogHorizon.y <= 0.0)
    {
        return 0.0;
    }
    return smoothstep(_76.fogHorizon.x, fast::max(_76.fogHorizon.y, _76.fogHorizon.x + 1.0), distance(eye, position));
}

static inline __attribute__((always_inline))
float edgeFactor(thread const float3& eye, thread const float3& position, constant uniformsBlock& _76)
{
    if (_76.fogParams.w <= 0.0)
    {
        return 0.0;
    }
    float density = 0.0;
    for (int i = 0; i < 16; i++)
    {
        float2 p = mix(eye.xy, position.xy, float2((float(i) + 0.5) / 16.0));
        float2 inside = fast::min(p - _76.fogBounds.xy, _76.fogBounds.zw - p);
        density += (1.0 - smoothstep(0.0, _76.fogParams.w, fast::min(inside.x, inside.y)));
    }
    float depth = (((6.0 * density) / 16.0) * distance(eye.xy, position.xy)) / _76.fogParams.w;
    return 1.0 - exp(-depth);
}

static inline __attribute__((always_inline))
float horizonFactor(thread const float3& position, constant uniformsBlock& _76)
{
    if (_76.fogColor.w <= 0.0)
    {
        return 0.0;
    }
    float3 eye = viewOrigin(_76);
    float3 param = eye;
    float3 param_1 = position;
    float3 param_2 = eye;
    float3 param_3 = position;
    return _76.fogColor.w * fast::max(distanceFactor(param, param_1, _76), edgeFactor(param_2, param_3, _76));
}

vertex main0_out main0(constant uniformsBlock& _76 [[buffer(0)]], constant spriteLocalsBlock& _437 [[buffer(1)]], const device bspLightsBlock& _392 [[buffer(2)]], const device dynamicLightsBlock& _430 [[buffer(3)]], const device voxelLightDataBlock& _365 [[buffer(4)]], const device voxelLightIndicesBlock& _396 [[buffer(5)]], const device spriteInstancesBlock& _489 [[buffer(6)]], uint gl_VertexIndex [[vertex_id]])
{
    main0_out out = {};
    uint corner = uint(int(gl_VertexIndex)) & 3u;
    uint _492 = uint(int(gl_VertexIndex)) >> uint(2);
    SpriteInstance instance;
    instance.center = _489.spriteInstances[_492].center;
    instance.a = _489.spriteInstances[_492].a;
    instance.b = _489.spriteInstances[_492].b;
    instance.texcoords = _489.spriteInstances[_492].texcoords;
    instance.nextTexcoords = _489.spriteInstances[_492].nextTexcoords;
    instance.color = _489.spriteInstances[_492].color;
    float2 signs = _516[corner];
    float3 position = (instance.center.xyz + (instance.a.xyz * signs.x)) + (instance.b.xyz * signs.y);
    out.outDiffusemap = mix(instance.texcoords.xy, instance.texcoords.zw, _551[corner]);
    out.outNextDiffusemap = mix(instance.nextTexcoords.xy, instance.nextTexcoords.zw, _551[corner]);
    out.outColor = instance.color;
    out.outLerp = instance.center.w;
    out.outLighting = instance.a.w;
    out.outSurface = instance.b.w;
    float3 param = position;
    out.outDiffuse = spriteLighting(param, _76, _365, _392, _396, _430, _437);
    float4x4 _596 = _76.projection3D * _76.view;
    float4 _601 = float4(position, 1.0);
    float4 _602 = _596 * _601;
    out.gl_Position = _602;
    float param_1 = length((_76.view * float4(position, 1.0)).xyz);
    float3 param_2 = position;
    out.outFog = fast::max(fogFactor(param_1, _76), horizonFactor(param_2, _76));
    return out;
}

