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

struct voxelLightIndicesBlock
{
    int voxelLightIndices[1];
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

constant spvUnsafeArray<float2, 4> _1049 = spvUnsafeArray<float2, 4>({ float2(1.0, -1.0), float2(1.0), float2(-1.0, 1.0), float2(-1.0) });
constant spvUnsafeArray<float2, 4> _1083 = spvUnsafeArray<float2, 4>({ float2(0.0), float2(1.0, 0.0), float2(1.0), float2(0.0, 1.0) });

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
float3 voxelUvw(thread const float3& position, constant uniformsBlock& _148)
{
    return (position - _148.voxels.mins.xyz) / (_148.voxels.maxs.xyz - _148.voxels.mins.xyz);
}

static inline __attribute__((always_inline))
float voxelExposure(thread const float3& texcoord, texture3d<float> textureVoxelOcclusion, sampler textureVoxelOcclusionSmplr)
{
    return fast::max(0.25, textureVoxelOcclusion.sample(textureVoxelOcclusionSmplr, texcoord, level(0.0)).y);
}

static inline __attribute__((always_inline))
float voxelOcclusion(thread const float3& texcoord, texture3d<float> textureVoxelOcclusion, sampler textureVoxelOcclusionSmplr)
{
    return textureVoxelOcclusion.sample(textureVoxelOcclusionSmplr, texcoord, level(0.0)).x;
}

static inline __attribute__((always_inline))
float3 toLinear(thread const float3& color)
{
    return powr(fast::max(color, float3(0.0)), float3(2.2000000476837158203125));
}

static inline __attribute__((always_inline))
float3 lightColor(thread const float4& light, constant uniformsBlock& _148)
{
    float3 color = (light.xyz * light.w) * _148.modulate;
    return mix(float3(dot(color, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), color, float3(_148.saturation));
}

static inline __attribute__((always_inline))
float3 directionalLightColor(thread const int& i, constant uniformsBlock& _148)
{
    float4 param = _148.directionalLights[i].color;
    float3 param_1 = lightColor(param, _148);
    return toLinear(param_1);
}

static inline __attribute__((always_inline))
float3 groundLight(constant uniformsBlock& _148)
{
    float3 light = float3(0.0);
    for (int i = 0; i < _148.numDirectionalLights; i++)
    {
        int param = i;
        light += (directionalLightColor(param, _148) * fast::max(_148.directionalLights[i].direction.z, 0.0));
    }
    return light * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375);
}

static inline __attribute__((always_inline))
float3 hemisphereAmbient(thread const float3& sky, thread const float& up, thread const float3& voxel, constant uniformsBlock& _148, texture3d<float> textureVoxelOcclusion, sampler textureVoxelOcclusionSmplr)
{
    float above = 0.5 + (0.5 * up);
    float3 param = voxel;
    float3 param_1 = voxel;
    float scale = voxelExposure(param, textureVoxelOcclusion, textureVoxelOcclusionSmplr) * (1.0 - (voxelOcclusion(param_1, textureVoxelOcclusion, textureVoxelOcclusionSmplr) * _148.ambientOcclusion));
    float3 param_2 = (powr(float3(2.0) + sky, float3(2.0)) * float3(_148.ambient)) * scale;
    float3 skyLight = toLinear(param_2);
    float3 param_3 = float3(scale);
    float3 ground = groundLight(_148) * toLinear(param_3);
    return (skyLight * mix(0.5, 1.0, above)) + (ground * (1.0 - above));
}

static inline __attribute__((always_inline))
float3 spriteAmbient(thread const float3& position, constant uniformsBlock& _148, texture3d<float> textureVoxelOcclusion, sampler textureVoxelOcclusionSmplr, texturecube<float> textureSky, sampler textureSkySmplr)
{
    float3 param = position;
    float3 param_1 = textureSky.sample(textureSkySmplr, float3(0.0, 0.0, 1.0), level(6.0)).xyz;
    float param_2 = 0.0;
    float3 param_3 = voxelUvw(param, _148);
    return hemisphereAmbient(param_1, param_2, param_3, _148, textureVoxelOcclusion, textureVoxelOcclusionSmplr);
}

static inline __attribute__((always_inline))
float sampleCloudShadow(thread const float3& position, thread const float& strength, constant uniformsBlock& _148, texture2d<float> textureCloudShadows, sampler textureCloudShadowsSmplr)
{
    float2 plane = position.xy + (_148.cloudShadowProjection.xy * (_148.cloudShadowProjection.z - position.z));
    float lit = textureCloudShadows.sample(textureCloudShadowsSmplr, ((plane - _148.cloudShadowMap.xy) * _148.cloudShadowMap.zw), level(0.0)).x;
    float beneath = fast::clamp(1.0 - ((position.z - _148.cloudShadowProjection.z) * _148.cloudShadowProjection.w), 0.0, 1.0);
    return mix(1.0, lit, strength * beneath);
}

static inline __attribute__((always_inline))
float spriteDirectionalShadow(thread const int& index, thread const float3& position, constant uniformsBlock& _148, depth2d_array<float> textureDirectionalShadows, sampler textureDirectionalShadowsSmplr)
{
    for (int c = 0; c < _148.directionalLights[index].cascades; c++)
    {
        float4 clip = _148.directionalLights[index].shadows[c] * float4(position, 1.0);
        float3 coord = float3((clip.x * 0.5) + 0.5, 0.5 - (clip.y * 0.5), fast::clamp(clip.z, 0.0, 1.0));
        bool _805 = any(coord.xy < float2(0.0));
        bool _814;
        if (!_805)
        {
            _814 = any(coord.xy > float2(1.0));
        }
        else
        {
            _814 = _805;
        }
        if (_814)
        {
            continue;
        }
        float layer = float(_148.directionalLights[index].layer + c);
        float4 _838 = float4(coord.xy, layer, coord.z);
        return textureDirectionalShadows.sample_compare(textureDirectionalShadowsSmplr, _838.xy, uint(rint(_838.z)), _838.w, level(0.0));
    }
    return 1.0;
}

static inline __attribute__((always_inline))
float3 spriteDirectionalLighting(thread const float3& position, constant uniformsBlock& _148, texture2d<float> textureCloudShadows, sampler textureCloudShadowsSmplr, depth2d_array<float> textureDirectionalShadows, sampler textureDirectionalShadowsSmplr)
{
    float3 diffuse = float3(0.0);
    for (int i = 0; i < _148.numDirectionalLights; i++)
    {
        float shadow = 1.0;
        if (_148.directionalLights[i].clouds > 0.0)
        {
            float3 param = position;
            float param_1 = _148.directionalLights[i].clouds;
            shadow = sampleCloudShadow(param, param_1, _148, textureCloudShadows, textureCloudShadowsSmplr);
            if (shadow <= 0.0)
            {
                continue;
            }
        }
        int param_2 = i;
        float3 param_3 = position;
        shadow *= spriteDirectionalShadow(param_2, param_3, _148, textureDirectionalShadows, textureDirectionalShadowsSmplr);
        if (shadow <= 0.0)
        {
            continue;
        }
        int param_4 = i;
        diffuse += (directionalLightColor(param_4, _148) * shadow);
    }
    return diffuse;
}

static inline __attribute__((always_inline))
int3 voxelXyz(thread const float3& position, constant uniformsBlock& _148)
{
    float3 pos = position - _148.voxels.mins.xyz;
    int3 voxel = int3(floor((pos / float3(32.0)) + float3(0.001000000047497451305389404296875)));
    return clamp(voxel, int3(0), int3(_148.voxels.size.xyz) - int3(1));
}

static inline __attribute__((always_inline))
int2 voxelLightData(thread const int3& voxel, constant uniformsBlock& _148, const device voxelLightDataBlock& _479)
{
    int index = (((voxel.z * int(_148.voxels.size.y)) + voxel.y) * int(_148.voxels.size.x)) + voxel.x;
    return int2(_479.voxelLightDataElements[(index * 2) + 0], _479.voxelLightDataElements[(index * 2) + 1]);
}

static inline __attribute__((always_inline))
int voxelLightIndex(thread const int& index, const device voxelLightIndicesBlock& _497)
{
    return _497.voxelLightIndices[index];
}

static inline __attribute__((always_inline))
float3 linearLightColor(thread const Light& l, thread const float& atten, constant uniformsBlock& _148)
{
    float4 param = l.color;
    float3 param_1 = lightColor(param, _148) * atten;
    return toLinear(param_1);
}

static inline __attribute__((always_inline))
float3 spriteLight(thread const Light& light, thread const float3& position, constant uniformsBlock& _148)
{
    float dist = distance(light.origin.xyz, position);
    float atten = fast::clamp(1.0 - (dist / light.origin.w), 0.0, 1.0);
    Light param = light;
    float param_1 = atten;
    return linearLightColor(param, param_1, _148);
}

static inline __attribute__((always_inline))
bool dynamicLightActive(thread const spvUnsafeArray<uint4, 4>& mask, thread const int& j)
{
    return (mask[j >> 7][(j >> 5) & 3] & (1u << uint(j & 31))) != 0u;
}

static inline __attribute__((always_inline))
float3 toGamma(thread const float3& color)
{
    return powr(fast::max(color, float3(0.0)), float3(0.4545454680919647216796875));
}

static inline __attribute__((always_inline))
float3 spriteLighting(thread const float3& position, constant uniformsBlock& _148, const device voxelLightDataBlock& _479, const device voxelLightIndicesBlock& _497, texture3d<float> textureVoxelOcclusion, sampler textureVoxelOcclusionSmplr, texture2d<float> textureCloudShadows, sampler textureCloudShadowsSmplr, texturecube<float> textureSky, sampler textureSkySmplr, depth2d_array<float> textureDirectionalShadows, sampler textureDirectionalShadowsSmplr, const device bspLightsBlock& _929, const device dynamicLightsBlock& _963, constant spriteLocalsBlock& _970)
{
    float3 param = position;
    float3 param_1 = position;
    float3 diffuse = spriteAmbient(param, _148, textureVoxelOcclusion, textureVoxelOcclusionSmplr, textureSky, textureSkySmplr) + spriteDirectionalLighting(param_1, _148, textureCloudShadows, textureCloudShadowsSmplr, textureDirectionalShadows, textureDirectionalShadowsSmplr);
    float3 param_2 = position;
    int3 param_3 = voxelXyz(param_2, _148);
    int2 data = voxelLightData(param_3, _148, _479);
    Light param_5;
    for (int i = 0; i < data.y; i++)
    {
        int param_4 = data.x + i;
        int _935 = voxelLightIndex(param_4, _497);
        param_5.origin = _929.bspLights[_935].origin;
        param_5.color = _929.bspLights[_935].color;
        param_5.tile = _929.bspLights[_935].tile;
        float3 param_6 = position;
        diffuse += spriteLight(param_5, param_6, _148);
    }
    spvUnsafeArray<uint4, 4> param_7;
    Light param_9;
    for (int j = 0; j < _963.numDynamicLights; j++)
    {
        param_7[0] = _970.activeDynamicLights[0];
        param_7[1] = _970.activeDynamicLights[1];
        param_7[2] = _970.activeDynamicLights[2];
        param_7[3] = _970.activeDynamicLights[3];
        int param_8 = j;
        if (dynamicLightActive(param_7, param_8))
        {
            param_9.origin = _963.dynamicLights[j].origin;
            param_9.color = _963.dynamicLights[j].color;
            param_9.tile = _963.dynamicLights[j].tile;
            float3 param_10 = position;
            diffuse += spriteLight(param_9, param_10, _148);
        }
    }
    float3 param_11 = diffuse;
    return toGamma(param_11);
}

static inline __attribute__((always_inline))
float3 viewOrigin(constant uniformsBlock& _148)
{
    return -(transpose(float3x3(_148.view[0].xyz, _148.view[1].xyz, _148.view[2].xyz)) * _148.view[3].xyz);
}

static inline __attribute__((always_inline))
float fogDensity(thread const float& z, constant uniformsBlock& _148)
{
    return exp((-fast::max(z - _148.fogCeiling, 0.0)) / _148.fogFalloff);
}

static inline __attribute__((always_inline))
float fogColumn(thread const float& low, thread const float& high, constant uniformsBlock& _148)
{
    float beneath = fast::min(high, _148.fogCeiling) - fast::min(low, _148.fogCeiling);
    float param = fast::max(low, _148.fogCeiling);
    float param_1 = fast::max(high, _148.fogCeiling);
    float above = _148.fogFalloff * (fogDensity(param, _148) - fogDensity(param_1, _148));
    return beneath + above;
}

static inline __attribute__((always_inline))
float fogLayer(thread const float3& position, constant uniformsBlock& _148)
{
    float eye = viewOrigin(_148).z;
    float low = fast::min(eye, position.z);
    float high = fast::max(eye, position.z);
    float span = high - low;
    float _368;
    if (span > 1.0)
    {
        float param = low;
        float param_1 = high;
        _368 = fogColumn(param, param_1, _148) / span;
    }
    else
    {
        float param_2 = 0.5 * (low + high);
        _368 = fogDensity(param_2, _148);
    }
    float mean = _368;
    return mix(mean, 1.0, _148.fogAbove);
}

static inline __attribute__((always_inline))
float fogFactor(thread const float& dist, thread const float3& position, constant uniformsBlock& _148)
{
    float3 param = position;
    return (_148.fogColor.w * _148.fogOpacity) * smoothstep(_148.fogParams.x, fast::max(_148.fogParams.y, _148.fogParams.x + 1.0), dist * fogLayer(param, _148));
}

static inline __attribute__((always_inline))
float distanceFactor(thread const float3& eye, thread const float3& position, constant uniformsBlock& _148)
{
    if (_148.fogHorizon.y <= 0.0)
    {
        return 0.0;
    }
    return smoothstep(_148.fogHorizon.x, fast::max(_148.fogHorizon.y, _148.fogHorizon.x + 1.0), distance(eye, position));
}

static inline __attribute__((always_inline))
float edgeFactor(thread const float3& eye, thread const float3& position, constant uniformsBlock& _148)
{
    if (_148.fogParams.w <= 0.0)
    {
        return 0.0;
    }
    float density = 0.0;
    for (int i = 0; i < 16; i++)
    {
        float2 p = mix(eye.xy, position.xy, float2((float(i) + 0.5) / 16.0));
        float2 inside = fast::min(p - _148.fogBounds.xy, _148.fogBounds.zw - p);
        density += (1.0 - smoothstep(0.0, _148.fogParams.w, fast::min(inside.x, inside.y)));
    }
    float depth = (((6.0 * density) / 16.0) * distance(eye.xy, position.xy)) / _148.fogParams.w;
    return 1.0 - exp(-depth);
}

static inline __attribute__((always_inline))
float horizonFactor(thread const float3& position, constant uniformsBlock& _148)
{
    if (_148.fogColor.w <= 0.0)
    {
        return 0.0;
    }
    float3 eye = viewOrigin(_148);
    float3 param = eye;
    float3 param_1 = position;
    float3 param_2 = eye;
    float3 param_3 = position;
    return _148.fogColor.w * fast::max(distanceFactor(param, param_1, _148), edgeFactor(param_2, param_3, _148));
}

vertex main0_out main0(constant uniformsBlock& _148 [[buffer(0)]], constant spriteLocalsBlock& _970 [[buffer(1)]], const device bspLightsBlock& _929 [[buffer(2)]], const device dynamicLightsBlock& _963 [[buffer(3)]], const device voxelLightDataBlock& _479 [[buffer(4)]], const device voxelLightIndicesBlock& _497 [[buffer(5)]], const device spriteInstancesBlock& _1024 [[buffer(6)]], texture3d<float> textureVoxelOcclusion [[texture(0)]], texturecube<float> textureSky [[texture(1)]], depth2d_array<float> textureDirectionalShadows [[texture(2)]], texture2d<float> textureCloudShadows [[texture(3)]], sampler textureVoxelOcclusionSmplr [[sampler(0)]], sampler textureSkySmplr [[sampler(1)]], sampler textureDirectionalShadowsSmplr [[sampler(2)]], sampler textureCloudShadowsSmplr [[sampler(3)]], uint gl_VertexIndex [[vertex_id]])
{
    main0_out out = {};
    uint corner = uint(int(gl_VertexIndex)) & 3u;
    uint _1027 = uint(int(gl_VertexIndex)) >> uint(2);
    SpriteInstance instance;
    instance.center = _1024.spriteInstances[_1027].center;
    instance.a = _1024.spriteInstances[_1027].a;
    instance.b = _1024.spriteInstances[_1027].b;
    instance.texcoords = _1024.spriteInstances[_1027].texcoords;
    instance.nextTexcoords = _1024.spriteInstances[_1027].nextTexcoords;
    instance.color = _1024.spriteInstances[_1027].color;
    float2 signs = _1049[corner];
    float3 position = (instance.center.xyz + (instance.a.xyz * signs.x)) + (instance.b.xyz * signs.y);
    out.outDiffusemap = mix(instance.texcoords.xy, instance.texcoords.zw, _1083[corner]);
    out.outNextDiffusemap = mix(instance.nextTexcoords.xy, instance.nextTexcoords.zw, _1083[corner]);
    out.outColor = instance.color;
    out.outLerp = instance.center.w;
    out.outLighting = instance.a.w;
    out.outSurface = instance.b.w;
    float3 param = position;
    out.outDiffuse = spriteLighting(param, _148, _479, _497, textureVoxelOcclusion, textureVoxelOcclusionSmplr, textureCloudShadows, textureCloudShadowsSmplr, textureSky, textureSkySmplr, textureDirectionalShadows, textureDirectionalShadowsSmplr, _929, _963, _970);
    float4x4 _1128 = _148.projection3D * _148.view;
    float4 _1133 = float4(position, 1.0);
    float4 _1134 = _1128 * _1133;
    out.gl_Position = _1134;
    float param_1 = length((_148.view * float4(position, 1.0)).xyz);
    float3 param_2 = position;
    float3 param_3 = position;
    out.outFog = fast::max(fogFactor(param_1, param_2, _148), horizonFactor(param_3, _148));
    return out;
}

