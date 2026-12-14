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

constant spvUnsafeArray<float2, 4> _464 = spvUnsafeArray<float2, 4>({ float2(1.0, -1.0), float2(1.0), float2(-1.0, 1.0), float2(-1.0) });
constant spvUnsafeArray<float2, 4> _499 = spvUnsafeArray<float2, 4>({ float2(0.0), float2(1.0, 0.0), float2(1.0), float2(0.0, 1.0) });

struct main0_out
{
    float2 outDiffusemap [[user(locn0)]];
    float2 outNextDiffusemap [[user(locn1)]];
    float3 outColor [[user(locn2)]];
    float outLerp [[user(locn3)]];
    float outLighting [[user(locn4)]];
    float3 outDiffuse [[user(locn5)]];
    float outFog [[user(locn6)]];
    float4 gl_Position [[position, invariant]];
};

static inline __attribute__((always_inline))
int3 spriteVoxelXyz(thread const float3& position, constant uniformsBlock& _65)
{
    float3 pos = position - _65.voxels.mins.xyz;
    int3 voxel = int3(floor(pos / float3(32.0)));
    return clamp(voxel, int3(0), int3(_65.voxels.size.xyz) - int3(1));
}

static inline __attribute__((always_inline))
float3 lightColor(thread const Light& l, constant uniformsBlock& _65)
{
    float3 color = (l.color.xyz * l.color.w) * _65.modulate;
    float luma = dot(color, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
    return mix(float3(luma), color, float3(_65.saturation));
}

static inline __attribute__((always_inline))
float3 spriteLight(thread const Light& light, thread const float3& position, constant uniformsBlock& _65)
{
    float dist = distance(light.origin.xyz, position);
    float atten = fast::clamp(1.0 - (dist / light.origin.w), 0.0, 1.0);
    Light param = light;
    return lightColor(param, _65) * atten;
}

static inline __attribute__((always_inline))
bool dynamicLightActive(thread const spvUnsafeArray<uint4, 4>& mask, thread const int& j)
{
    return (mask[j >> 7][(j >> 5) & 3] & (1u << uint(j & 31))) != 0u;
}

static inline __attribute__((always_inline))
float3 spriteLighting(thread const float3& position, constant uniformsBlock& _65, const device voxelLightDataBlock& _313, const device bspLightsBlock& _340, const device voxelLightIndicesBlock& _344, const device dynamicLightsBlock& _378, constant spriteLocalsBlock& _385)
{
    float3 diffuse = float3(0.0);
    float3 param = position;
    int3 voxel = spriteVoxelXyz(param, _65);
    int index = (((voxel.z * int(_65.voxels.size.y)) + voxel.y) * int(_65.voxels.size.x)) + voxel.x;
    int2 data = int2(_313.voxelLightDataElements[(index * 2) + 0], _313.voxelLightDataElements[(index * 2) + 1]);
    Light param_1;
    for (int i = 0; i < data.y; i++)
    {
        int _348 = data.x + i;
        param_1.origin = _340.bspLights[_344.voxelLightIndices[_348]].origin;
        param_1.color = _340.bspLights[_344.voxelLightIndices[_348]].color;
        param_1.tile = _340.bspLights[_344.voxelLightIndices[_348]].tile;
        float3 param_2 = position;
        diffuse += spriteLight(param_1, param_2, _65);
    }
    spvUnsafeArray<uint4, 4> param_3;
    Light param_5;
    for (int j = 0; j < _378.numDynamicLights; j++)
    {
        param_3[0] = _385.activeDynamicLights[0];
        param_3[1] = _385.activeDynamicLights[1];
        param_3[2] = _385.activeDynamicLights[2];
        param_3[3] = _385.activeDynamicLights[3];
        int param_4 = j;
        if (dynamicLightActive(param_3, param_4))
        {
            param_5.origin = _378.dynamicLights[j].origin;
            param_5.color = _378.dynamicLights[j].color;
            param_5.tile = _378.dynamicLights[j].tile;
            float3 param_6 = position;
            diffuse += spriteLight(param_5, param_6, _65);
        }
    }
    return diffuse;
}

static inline __attribute__((always_inline))
float fogFactor(thread const float& dist, constant uniformsBlock& _65)
{
    return _65.fogColor.w * smoothstep(_65.fogParams.x, fast::max(_65.fogParams.y, _65.fogParams.x + 1.0), dist);
}

static inline __attribute__((always_inline))
float3 viewOrigin(constant uniformsBlock& _65)
{
    return -(transpose(float3x3(_65.view[0].xyz, _65.view[1].xyz, _65.view[2].xyz)) * _65.view[3].xyz);
}

static inline __attribute__((always_inline))
float horizonFactor(thread const float3& position, constant uniformsBlock& _65)
{
    if (_65.fogParams.w <= 0.0)
    {
        return 0.0;
    }
    float2 eye = viewOrigin(_65).xy;
    float density = 0.0;
    for (int i = 0; i < 16; i++)
    {
        float2 p = mix(eye, position.xy, float2((float(i) + 0.5) / 16.0));
        float2 inside = fast::min(p - _65.fogBounds.xy, _65.fogBounds.zw - p);
        density += (1.0 - smoothstep(0.0, _65.fogParams.w, fast::min(inside.x, inside.y)));
    }
    float depth = (((6.0 * density) / 16.0) * distance(eye, position.xy)) / _65.fogParams.w;
    return _65.fogColor.w * (1.0 - exp(-depth));
}

vertex main0_out main0(constant uniformsBlock& _65 [[buffer(0)]], constant spriteLocalsBlock& _385 [[buffer(1)]], const device bspLightsBlock& _340 [[buffer(2)]], const device dynamicLightsBlock& _378 [[buffer(3)]], const device voxelLightDataBlock& _313 [[buffer(4)]], const device voxelLightIndicesBlock& _344 [[buffer(5)]], const device spriteInstancesBlock& _437 [[buffer(6)]], uint gl_VertexIndex [[vertex_id]])
{
    main0_out out = {};
    uint corner = uint(int(gl_VertexIndex)) & 3u;
    uint _440 = uint(int(gl_VertexIndex)) >> uint(2);
    SpriteInstance instance;
    instance.center = _437.spriteInstances[_440].center;
    instance.a = _437.spriteInstances[_440].a;
    instance.b = _437.spriteInstances[_440].b;
    instance.texcoords = _437.spriteInstances[_440].texcoords;
    instance.nextTexcoords = _437.spriteInstances[_440].nextTexcoords;
    instance.color = _437.spriteInstances[_440].color;
    float2 signs = _464[corner];
    float3 position = (instance.center.xyz + (instance.a.xyz * signs.x)) + (instance.b.xyz * signs.y);
    out.outDiffusemap = mix(instance.texcoords.xy, instance.texcoords.zw, _499[corner]);
    out.outNextDiffusemap = mix(instance.nextTexcoords.xy, instance.nextTexcoords.zw, _499[corner]);
    out.outColor = instance.color.xyz;
    out.outLerp = instance.center.w;
    out.outLighting = instance.a.w;
    float3 param = position;
    out.outDiffuse = spriteLighting(param, _65, _313, _340, _344, _378, _385);
    float4x4 _541 = _65.projection3D * _65.view;
    float4 _546 = float4(position, 1.0);
    float4 _547 = _541 * _546;
    out.gl_Position = _547;
    float param_1 = length((_65.view * float4(position, 1.0)).xyz);
    float3 param_2 = position;
    out.outFog = fast::max(fogFactor(param_1, _65), horizonFactor(param_2, _65));
    return out;
}

