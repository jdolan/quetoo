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

constant spvUnsafeArray<float2, 4> _1066 = spvUnsafeArray<float2, 4>({ float2(1.0, -1.0), float2(1.0), float2(-1.0, 1.0), float2(-1.0) });
constant spvUnsafeArray<float2, 4> _1100 = spvUnsafeArray<float2, 4>({ float2(0.0), float2(1.0, 0.0), float2(1.0), float2(0.0, 1.0) });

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
float3 voxelUvw(thread const float3& position, constant uniformsBlock& _147)
{
    return (position - _147.voxels.mins.xyz) / (_147.voxels.maxs.xyz - _147.voxels.mins.xyz);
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
float3 directionalLightColor(thread const int& i, constant uniformsBlock& _147)
{
    float3 color = (_147.directionalLights[i].color.xyz * _147.directionalLights[i].color.w) * _147.modulate;
    color = mix(float3(dot(color, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), color, float3(_147.saturation));
    float3 param = color;
    return toLinear(param);
}

static inline __attribute__((always_inline))
float3 groundLight(constant uniformsBlock& _147)
{
    float3 light = float3(0.0);
    for (int i = 0; i < _147.numDirectionalLights; i++)
    {
        int param = i;
        light += (directionalLightColor(param, _147) * fast::max(_147.directionalLights[i].direction.z, 0.0));
    }
    return light * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375);
}

static inline __attribute__((always_inline))
float3 hemisphereAmbient(thread const float3& sky, thread const float& up, thread const float3& voxel, constant uniformsBlock& _147, texture3d<float> textureVoxelOcclusion, sampler textureVoxelOcclusionSmplr)
{
    float above = 0.5 + (0.5 * up);
    float3 param = voxel;
    float3 param_1 = voxel;
    float scale = voxelExposure(param, textureVoxelOcclusion, textureVoxelOcclusionSmplr) * (1.0 - (voxelOcclusion(param_1, textureVoxelOcclusion, textureVoxelOcclusionSmplr) * _147.ambientOcclusion));
    float3 param_2 = (powr(float3(2.0) + sky, float3(2.0)) * float3(_147.ambient)) * scale;
    float3 skyLight = toLinear(param_2);
    float3 param_3 = float3(scale);
    float3 ground = groundLight(_147) * toLinear(param_3);
    return (skyLight * mix(0.5, 1.0, above)) + (ground * (1.0 - above));
}

static inline __attribute__((always_inline))
float3 spriteAmbient(thread const float3& position, constant uniformsBlock& _147, texture3d<float> textureVoxelOcclusion, sampler textureVoxelOcclusionSmplr, texturecube<float> textureSky, sampler textureSkySmplr)
{
    float3 param = position;
    float3 param_1 = textureSky.sample(textureSkySmplr, float3(0.0, 0.0, 1.0), level(6.0)).xyz;
    float param_2 = 0.0;
    float3 param_3 = voxelUvw(param, _147);
    return hemisphereAmbient(param_1, param_2, param_3, _147, textureVoxelOcclusion, textureVoxelOcclusionSmplr);
}

static inline __attribute__((always_inline))
float sampleCloudShadow(thread const float3& position, thread const float& strength, constant uniformsBlock& _147, texture2d<float> textureCloudShadows, sampler textureCloudShadowsSmplr)
{
    float2 plane = position.xy + (_147.cloudShadowProjection.xy * (_147.cloudShadowProjection.z - position.z));
    float lit = textureCloudShadows.sample(textureCloudShadowsSmplr, ((plane - _147.cloudShadowMap.xy) * _147.cloudShadowMap.zw), level(0.0)).x;
    float beneath = fast::clamp(1.0 - ((position.z - _147.cloudShadowProjection.z) * _147.cloudShadowProjection.w), 0.0, 1.0);
    return mix(1.0, lit, strength * beneath);
}

static inline __attribute__((always_inline))
float spriteDirectionalShadow(thread const int& index, thread const float3& position, constant uniformsBlock& _147, depth2d_array<float> textureDirectionalShadows, sampler textureDirectionalShadowsSmplr)
{
    for (int c = 0; c < _147.directionalLights[index].cascades; c++)
    {
        float4 clip = _147.directionalLights[index].shadows[c] * float4(position, 1.0);
        float3 coord = float3((clip.x * 0.5) + 0.5, 0.5 - (clip.y * 0.5), clip.z);
        bool _822 = any(coord.xy < float2(0.0));
        bool _831;
        if (!_822)
        {
            _831 = any(coord.xy > float2(1.0));
        }
        else
        {
            _831 = _822;
        }
        if (_831)
        {
            continue;
        }
        float layer = float(_147.directionalLights[index].layer + c);
        float4 _855 = float4(coord.xy, layer, coord.z);
        return textureDirectionalShadows.sample_compare(textureDirectionalShadowsSmplr, _855.xy, uint(rint(_855.z)), _855.w, level(0.0));
    }
    return 1.0;
}

static inline __attribute__((always_inline))
float3 spriteDirectionalLighting(thread const float3& position, constant uniformsBlock& _147, texture2d<float> textureCloudShadows, sampler textureCloudShadowsSmplr, depth2d_array<float> textureDirectionalShadows, sampler textureDirectionalShadowsSmplr)
{
    float3 diffuse = float3(0.0);
    for (int i = 0; i < _147.numDirectionalLights; i++)
    {
        float shadow = 1.0;
        if (_147.directionalLights[i].clouds > 0.0)
        {
            float3 param = position;
            float param_1 = _147.directionalLights[i].clouds;
            shadow = sampleCloudShadow(param, param_1, _147, textureCloudShadows, textureCloudShadowsSmplr);
            if (shadow <= 0.0)
            {
                continue;
            }
        }
        int param_2 = i;
        float3 param_3 = position;
        shadow *= spriteDirectionalShadow(param_2, param_3, _147, textureDirectionalShadows, textureDirectionalShadowsSmplr);
        if (shadow <= 0.0)
        {
            continue;
        }
        int param_4 = i;
        diffuse += (directionalLightColor(param_4, _147) * shadow);
    }
    return diffuse;
}

static inline __attribute__((always_inline))
int3 voxelXyz(thread const float3& position, constant uniformsBlock& _147)
{
    float3 pos = position - _147.voxels.mins.xyz;
    int3 voxel = int3(floor((pos / float3(32.0)) + float3(0.001000000047497451305389404296875)));
    return clamp(voxel, int3(0), int3(_147.voxels.size.xyz) - int3(1));
}

static inline __attribute__((always_inline))
int2 voxelLightData(thread const int3& voxel, constant uniformsBlock& _147, const device voxelLightDataBlock& _478)
{
    int index = (((voxel.z * int(_147.voxels.size.y)) + voxel.y) * int(_147.voxels.size.x)) + voxel.x;
    return int2(_478.voxelLightDataElements[(index * 2) + 0], _478.voxelLightDataElements[(index * 2) + 1]);
}

static inline __attribute__((always_inline))
int voxelLightIndex(thread const int& index, const device voxelLightIndicesBlock& _496)
{
    return _496.voxelLightIndices[index];
}

static inline __attribute__((always_inline))
float3 lightColor(thread const Light& l, constant uniformsBlock& _147)
{
    float3 color = (l.color.xyz * l.color.w) * _147.modulate;
    float luma = dot(color, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
    return mix(float3(luma), color, float3(_147.saturation));
}

static inline __attribute__((always_inline))
float3 linearLightColor(thread const Light& l, thread const float& atten, constant uniformsBlock& _147)
{
    Light param = l;
    float3 param_1 = lightColor(param, _147) * atten;
    return toLinear(param_1);
}

static inline __attribute__((always_inline))
float3 spriteLight(thread const Light& light, thread const float3& position, constant uniformsBlock& _147)
{
    float dist = distance(light.origin.xyz, position);
    float atten = fast::clamp(1.0 - (dist / light.origin.w), 0.0, 1.0);
    Light param = light;
    float param_1 = atten;
    return linearLightColor(param, param_1, _147);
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
float3 spriteLighting(thread const float3& position, constant uniformsBlock& _147, const device voxelLightDataBlock& _478, const device voxelLightIndicesBlock& _496, texture3d<float> textureVoxelOcclusion, sampler textureVoxelOcclusionSmplr, texture2d<float> textureCloudShadows, sampler textureCloudShadowsSmplr, texturecube<float> textureSky, sampler textureSkySmplr, depth2d_array<float> textureDirectionalShadows, sampler textureDirectionalShadowsSmplr, const device bspLightsBlock& _946, const device dynamicLightsBlock& _980, constant spriteLocalsBlock& _987)
{
    float3 param = position;
    float3 param_1 = position;
    float3 diffuse = spriteAmbient(param, _147, textureVoxelOcclusion, textureVoxelOcclusionSmplr, textureSky, textureSkySmplr) + spriteDirectionalLighting(param_1, _147, textureCloudShadows, textureCloudShadowsSmplr, textureDirectionalShadows, textureDirectionalShadowsSmplr);
    float3 param_2 = position;
    int3 param_3 = voxelXyz(param_2, _147);
    int2 data = voxelLightData(param_3, _147, _478);
    Light param_5;
    for (int i = 0; i < data.y; i++)
    {
        int param_4 = data.x + i;
        int _952 = voxelLightIndex(param_4, _496);
        param_5.origin = _946.bspLights[_952].origin;
        param_5.color = _946.bspLights[_952].color;
        param_5.tile = _946.bspLights[_952].tile;
        float3 param_6 = position;
        diffuse += spriteLight(param_5, param_6, _147);
    }
    spvUnsafeArray<uint4, 4> param_7;
    Light param_9;
    for (int j = 0; j < _980.numDynamicLights; j++)
    {
        param_7[0] = _987.activeDynamicLights[0];
        param_7[1] = _987.activeDynamicLights[1];
        param_7[2] = _987.activeDynamicLights[2];
        param_7[3] = _987.activeDynamicLights[3];
        int param_8 = j;
        if (dynamicLightActive(param_7, param_8))
        {
            param_9.origin = _980.dynamicLights[j].origin;
            param_9.color = _980.dynamicLights[j].color;
            param_9.tile = _980.dynamicLights[j].tile;
            float3 param_10 = position;
            diffuse += spriteLight(param_9, param_10, _147);
        }
    }
    float3 param_11 = diffuse;
    return toGamma(param_11);
}

static inline __attribute__((always_inline))
float3 viewOrigin(constant uniformsBlock& _147)
{
    return -(transpose(float3x3(_147.view[0].xyz, _147.view[1].xyz, _147.view[2].xyz)) * _147.view[3].xyz);
}

static inline __attribute__((always_inline))
float fogDensity(thread const float& z, constant uniformsBlock& _147)
{
    return exp((-fast::max(z - _147.fogCeiling, 0.0)) / _147.fogFalloff);
}

static inline __attribute__((always_inline))
float fogColumn(thread const float& low, thread const float& high, constant uniformsBlock& _147)
{
    float beneath = fast::min(high, _147.fogCeiling) - fast::min(low, _147.fogCeiling);
    float param = fast::max(low, _147.fogCeiling);
    float param_1 = fast::max(high, _147.fogCeiling);
    float above = _147.fogFalloff * (fogDensity(param, _147) - fogDensity(param_1, _147));
    return beneath + above;
}

static inline __attribute__((always_inline))
float fogLayer(thread const float3& position, constant uniformsBlock& _147)
{
    float eye = viewOrigin(_147).z;
    float low = fast::min(eye, position.z);
    float high = fast::max(eye, position.z);
    float span = high - low;
    float _367;
    if (span > 1.0)
    {
        float param = low;
        float param_1 = high;
        _367 = fogColumn(param, param_1, _147) / span;
    }
    else
    {
        float param_2 = 0.5 * (low + high);
        _367 = fogDensity(param_2, _147);
    }
    float mean = _367;
    return mix(mean, 1.0, _147.fogAbove);
}

static inline __attribute__((always_inline))
float fogFactor(thread const float& dist, thread const float3& position, constant uniformsBlock& _147)
{
    float3 param = position;
    return (_147.fogColor.w * _147.fogOpacity) * smoothstep(_147.fogParams.x, fast::max(_147.fogParams.y, _147.fogParams.x + 1.0), dist * fogLayer(param, _147));
}

static inline __attribute__((always_inline))
float distanceFactor(thread const float3& eye, thread const float3& position, constant uniformsBlock& _147)
{
    if (_147.fogHorizon.y <= 0.0)
    {
        return 0.0;
    }
    return smoothstep(_147.fogHorizon.x, fast::max(_147.fogHorizon.y, _147.fogHorizon.x + 1.0), distance(eye, position));
}

static inline __attribute__((always_inline))
float edgeFactor(thread const float3& eye, thread const float3& position, constant uniformsBlock& _147)
{
    if (_147.fogParams.w <= 0.0)
    {
        return 0.0;
    }
    float density = 0.0;
    for (int i = 0; i < 16; i++)
    {
        float2 p = mix(eye.xy, position.xy, float2((float(i) + 0.5) / 16.0));
        float2 inside = fast::min(p - _147.fogBounds.xy, _147.fogBounds.zw - p);
        density += (1.0 - smoothstep(0.0, _147.fogParams.w, fast::min(inside.x, inside.y)));
    }
    float depth = (((6.0 * density) / 16.0) * distance(eye.xy, position.xy)) / _147.fogParams.w;
    return 1.0 - exp(-depth);
}

static inline __attribute__((always_inline))
float horizonFactor(thread const float3& position, constant uniformsBlock& _147)
{
    if (_147.fogColor.w <= 0.0)
    {
        return 0.0;
    }
    float3 eye = viewOrigin(_147);
    float3 param = eye;
    float3 param_1 = position;
    float3 param_2 = eye;
    float3 param_3 = position;
    return _147.fogColor.w * fast::max(distanceFactor(param, param_1, _147), edgeFactor(param_2, param_3, _147));
}

vertex main0_out main0(constant uniformsBlock& _147 [[buffer(0)]], constant spriteLocalsBlock& _987 [[buffer(1)]], const device bspLightsBlock& _946 [[buffer(2)]], const device dynamicLightsBlock& _980 [[buffer(3)]], const device voxelLightDataBlock& _478 [[buffer(4)]], const device voxelLightIndicesBlock& _496 [[buffer(5)]], const device spriteInstancesBlock& _1041 [[buffer(6)]], texture3d<float> textureVoxelOcclusion [[texture(0)]], texturecube<float> textureSky [[texture(1)]], depth2d_array<float> textureDirectionalShadows [[texture(2)]], texture2d<float> textureCloudShadows [[texture(3)]], sampler textureVoxelOcclusionSmplr [[sampler(0)]], sampler textureSkySmplr [[sampler(1)]], sampler textureDirectionalShadowsSmplr [[sampler(2)]], sampler textureCloudShadowsSmplr [[sampler(3)]], uint gl_VertexIndex [[vertex_id]])
{
    main0_out out = {};
    uint corner = uint(int(gl_VertexIndex)) & 3u;
    uint _1044 = uint(int(gl_VertexIndex)) >> uint(2);
    SpriteInstance instance;
    instance.center = _1041.spriteInstances[_1044].center;
    instance.a = _1041.spriteInstances[_1044].a;
    instance.b = _1041.spriteInstances[_1044].b;
    instance.texcoords = _1041.spriteInstances[_1044].texcoords;
    instance.nextTexcoords = _1041.spriteInstances[_1044].nextTexcoords;
    instance.color = _1041.spriteInstances[_1044].color;
    float2 signs = _1066[corner];
    float3 position = (instance.center.xyz + (instance.a.xyz * signs.x)) + (instance.b.xyz * signs.y);
    out.outDiffusemap = mix(instance.texcoords.xy, instance.texcoords.zw, _1100[corner]);
    out.outNextDiffusemap = mix(instance.nextTexcoords.xy, instance.nextTexcoords.zw, _1100[corner]);
    out.outColor = instance.color;
    out.outLerp = instance.center.w;
    out.outLighting = instance.a.w;
    out.outSurface = instance.b.w;
    float3 param = position;
    out.outDiffuse = spriteLighting(param, _147, _478, _496, textureVoxelOcclusion, textureVoxelOcclusionSmplr, textureCloudShadows, textureCloudShadowsSmplr, textureSky, textureSkySmplr, textureDirectionalShadows, textureDirectionalShadowsSmplr, _946, _980, _987);
    float4x4 _1145 = _147.projection3D * _147.view;
    float4 _1150 = float4(position, 1.0);
    float4 _1151 = _1145 * _1150;
    out.gl_Position = _1151;
    float param_1 = length((_147.view * float4(position, 1.0)).xyz);
    float3 param_2 = position;
    float3 param_3 = position;
    out.outFog = fast::max(fogFactor(param_1, param_2, _147), horizonFactor(param_3, _147));
    return out;
}

