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

constant spvUnsafeArray<float2, 4> _1030 = spvUnsafeArray<float2, 4>({ float2(1.0, -1.0), float2(1.0), float2(-1.0, 1.0), float2(-1.0) });
constant spvUnsafeArray<float2, 4> _1064 = spvUnsafeArray<float2, 4>({ float2(0.0), float2(1.0, 0.0), float2(1.0), float2(0.0, 1.0) });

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
float3 lightToLinear(thread const float3& color)
{
    return powr(fast::max(color, float3(0.0)), float3(2.2000000476837158203125));
}

static inline __attribute__((always_inline))
float3 directionalLightColor(thread const int& i, constant uniformsBlock& _128)
{
    float3 color = (_128.directionalLights[i].color.xyz * _128.directionalLights[i].color.w) * _128.modulate;
    color = mix(float3(dot(color, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), color, float3(_128.saturation));
    float3 param = color;
    return lightToLinear(param);
}

static inline __attribute__((always_inline))
float3 groundLight(constant uniformsBlock& _128)
{
    float3 light = float3(0.0);
    for (int i = 0; i < _128.numDirectionalLights; i++)
    {
        int param = i;
        light += (directionalLightColor(param, _128) * fast::max(_128.directionalLights[i].direction.z, 0.0));
    }
    return light * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375);
}

static inline __attribute__((always_inline))
float3 hemisphereAmbient(thread const float3& sky, thread const float& up, thread const float& scale, constant uniformsBlock& _128)
{
    float above = 0.5 + (0.5 * up);
    float3 param = sky * scale;
    float3 skyLight = lightToLinear(param);
    float3 param_1 = float3(scale);
    float3 ground = groundLight(_128) * lightToLinear(param_1);
    return (skyLight * mix(0.5, 1.0, above)) + (ground * (1.0 - above));
}

static inline __attribute__((always_inline))
float3 spriteAmbient(thread const float3& position, constant uniformsBlock& _128, texture3d<float> textureVoxelOcclusion, sampler textureVoxelOcclusionSmplr, texturecube<float> textureSky, sampler textureSkySmplr)
{
    float3 uvw = (position - _128.voxels.mins.xyz) / (_128.voxels.maxs.xyz - _128.voxels.mins.xyz);
    float2 voxel = textureVoxelOcclusion.sample(textureVoxelOcclusionSmplr, uvw, level(0.0)).xy;
    float occlusion = voxel.x;
    float exposure = fast::max(0.25, voxel.y);
    float3 sky = textureSky.sample(textureSkySmplr, float3(0.0, 0.0, 1.0), level(6.0)).xyz;
    float3 param = powr(float3(2.0) + sky, float3(2.0)) * float3(_128.ambient);
    float param_1 = 0.0;
    float param_2 = exposure * (1.0 - (occlusion * _128.ambientOcclusion));
    return hemisphereAmbient(param, param_1, param_2, _128);
}

static inline __attribute__((always_inline))
float spriteCloudShadow(thread const float3& position, thread const float& strength, constant uniformsBlock& _128, texture2d<float> textureCloudShadows, sampler textureCloudShadowsSmplr)
{
    float2 plane = position.xy + (_128.cloudShadowProjection.xy * (_128.cloudShadowProjection.z - position.z));
    float lit = textureCloudShadows.sample(textureCloudShadowsSmplr, ((plane - _128.cloudShadowMap.xy) * _128.cloudShadowMap.zw), level(0.0)).x;
    float beneath = fast::clamp(1.0 - ((position.z - _128.cloudShadowProjection.z) * _128.cloudShadowProjection.w), 0.0, 1.0);
    return mix(1.0, lit, strength * beneath);
}

static inline __attribute__((always_inline))
float spriteDirectionalShadow(thread const int& index, thread const float3& position, constant uniformsBlock& _128, depth2d_array<float> textureDirectionalShadows, sampler textureDirectionalShadowsSmplr)
{
    for (int c = 0; c < _128.directionalLights[index].cascades; c++)
    {
        float4 clip = _128.directionalLights[index].shadows[c] * float4(position, 1.0);
        float3 coord = float3((clip.x * 0.5) + 0.5, 0.5 - (clip.y * 0.5), clip.z);
        bool _750 = any(coord.xy < float2(0.0));
        bool _759;
        if (!_750)
        {
            _759 = any(coord.xy > float2(1.0));
        }
        else
        {
            _759 = _750;
        }
        if (_759)
        {
            continue;
        }
        float layer = float(_128.directionalLights[index].layer + c);
        float4 _783 = float4(coord.xy, layer, coord.z);
        return textureDirectionalShadows.sample_compare(textureDirectionalShadowsSmplr, _783.xy, uint(rint(_783.z)), _783.w, level(0.0));
    }
    return 1.0;
}

static inline __attribute__((always_inline))
float3 spriteDirectionalLighting(thread const float3& position, constant uniformsBlock& _128, texture2d<float> textureCloudShadows, sampler textureCloudShadowsSmplr, depth2d_array<float> textureDirectionalShadows, sampler textureDirectionalShadowsSmplr)
{
    float3 diffuse = float3(0.0);
    for (int i = 0; i < _128.numDirectionalLights; i++)
    {
        float shadow = 1.0;
        if (_128.directionalLights[i].clouds > 0.0)
        {
            float3 param = position;
            float param_1 = _128.directionalLights[i].clouds;
            shadow = spriteCloudShadow(param, param_1, _128, textureCloudShadows, textureCloudShadowsSmplr);
            if (shadow <= 0.0)
            {
                continue;
            }
        }
        int param_2 = i;
        float3 param_3 = position;
        shadow *= spriteDirectionalShadow(param_2, param_3, _128, textureDirectionalShadows, textureDirectionalShadowsSmplr);
        if (shadow <= 0.0)
        {
            continue;
        }
        int param_4 = i;
        diffuse += (directionalLightColor(param_4, _128) * shadow);
    }
    return diffuse;
}

static inline __attribute__((always_inline))
int3 spriteVoxelXyz(thread const float3& position, constant uniformsBlock& _128)
{
    float3 pos = position - _128.voxels.mins.xyz;
    int3 voxel = int3(floor(pos / float3(32.0)));
    return clamp(voxel, int3(0), int3(_128.voxels.size.xyz) - int3(1));
}

static inline __attribute__((always_inline))
float3 lightColor(thread const Light& l, constant uniformsBlock& _128)
{
    float3 color = (l.color.xyz * l.color.w) * _128.modulate;
    float luma = dot(color, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
    return mix(float3(luma), color, float3(_128.saturation));
}

static inline __attribute__((always_inline))
float3 linearLightColor(thread const Light& l, thread const float& atten, constant uniformsBlock& _128)
{
    Light param = l;
    float3 param_1 = lightColor(param, _128) * atten;
    return lightToLinear(param_1);
}

static inline __attribute__((always_inline))
float3 spriteLight(thread const Light& light, thread const float3& position, constant uniformsBlock& _128)
{
    float dist = distance(light.origin.xyz, position);
    float atten = fast::clamp(1.0 - (dist / light.origin.w), 0.0, 1.0);
    Light param = light;
    float param_1 = atten;
    return linearLightColor(param, param_1, _128);
}

static inline __attribute__((always_inline))
bool dynamicLightActive(thread const spvUnsafeArray<uint4, 4>& mask, thread const int& j)
{
    return (mask[j >> 7][(j >> 5) & 3] & (1u << uint(j & 31))) != 0u;
}

static inline __attribute__((always_inline))
float3 lightToGamma(thread const float3& color)
{
    return powr(fast::max(color, float3(0.0)), float3(0.4545454680919647216796875));
}

static inline __attribute__((always_inline))
float3 spriteLighting(thread const float3& position, constant uniformsBlock& _128, texture3d<float> textureVoxelOcclusion, sampler textureVoxelOcclusionSmplr, texturecube<float> textureSky, sampler textureSkySmplr, texture2d<float> textureCloudShadows, sampler textureCloudShadowsSmplr, depth2d_array<float> textureDirectionalShadows, sampler textureDirectionalShadowsSmplr, const device voxelLightDataBlock& _880, const device bspLightsBlock& _906, const device voxelLightIndicesBlock& _910, const device dynamicLightsBlock& _944, constant spriteLocalsBlock& _951)
{
    float3 param = position;
    float3 param_1 = position;
    float3 diffuse = spriteAmbient(param, _128, textureVoxelOcclusion, textureVoxelOcclusionSmplr, textureSky, textureSkySmplr) + spriteDirectionalLighting(param_1, _128, textureCloudShadows, textureCloudShadowsSmplr, textureDirectionalShadows, textureDirectionalShadowsSmplr);
    float3 param_2 = position;
    int3 voxel = spriteVoxelXyz(param_2, _128);
    int index = (((voxel.z * int(_128.voxels.size.y)) + voxel.y) * int(_128.voxels.size.x)) + voxel.x;
    int2 data = int2(_880.voxelLightDataElements[(index * 2) + 0], _880.voxelLightDataElements[(index * 2) + 1]);
    Light param_3;
    for (int i = 0; i < data.y; i++)
    {
        int _914 = data.x + i;
        param_3.origin = _906.bspLights[_910.voxelLightIndices[_914]].origin;
        param_3.color = _906.bspLights[_910.voxelLightIndices[_914]].color;
        param_3.tile = _906.bspLights[_910.voxelLightIndices[_914]].tile;
        float3 param_4 = position;
        diffuse += spriteLight(param_3, param_4, _128);
    }
    spvUnsafeArray<uint4, 4> param_5;
    Light param_7;
    for (int j = 0; j < _944.numDynamicLights; j++)
    {
        param_5[0] = _951.activeDynamicLights[0];
        param_5[1] = _951.activeDynamicLights[1];
        param_5[2] = _951.activeDynamicLights[2];
        param_5[3] = _951.activeDynamicLights[3];
        int param_6 = j;
        if (dynamicLightActive(param_5, param_6))
        {
            param_7.origin = _944.dynamicLights[j].origin;
            param_7.color = _944.dynamicLights[j].color;
            param_7.tile = _944.dynamicLights[j].tile;
            float3 param_8 = position;
            diffuse += spriteLight(param_7, param_8, _128);
        }
    }
    float3 param_9 = diffuse;
    return lightToGamma(param_9);
}

static inline __attribute__((always_inline))
float3 viewOrigin(constant uniformsBlock& _128)
{
    return -(transpose(float3x3(_128.view[0].xyz, _128.view[1].xyz, _128.view[2].xyz)) * _128.view[3].xyz);
}

static inline __attribute__((always_inline))
float fogDensity(thread const float& z, constant uniformsBlock& _128)
{
    return exp((-fast::max(z - _128.fogCeiling, 0.0)) / _128.fogFalloff);
}

static inline __attribute__((always_inline))
float fogColumn(thread const float& low, thread const float& high, constant uniformsBlock& _128)
{
    float beneath = fast::min(high, _128.fogCeiling) - fast::min(low, _128.fogCeiling);
    float param = fast::max(low, _128.fogCeiling);
    float param_1 = fast::max(high, _128.fogCeiling);
    float above = _128.fogFalloff * (fogDensity(param, _128) - fogDensity(param_1, _128));
    return beneath + above;
}

static inline __attribute__((always_inline))
float fogLayer(thread const float3& position, constant uniformsBlock& _128)
{
    float eye = viewOrigin(_128).z;
    float low = fast::min(eye, position.z);
    float high = fast::max(eye, position.z);
    float span = high - low;
    float _348;
    if (span > 1.0)
    {
        float param = low;
        float param_1 = high;
        _348 = fogColumn(param, param_1, _128) / span;
    }
    else
    {
        float param_2 = 0.5 * (low + high);
        _348 = fogDensity(param_2, _128);
    }
    float mean = _348;
    return mix(mean, 1.0, _128.fogAbove);
}

static inline __attribute__((always_inline))
float fogFactor(thread const float& dist, thread const float3& position, constant uniformsBlock& _128)
{
    float3 param = position;
    return (_128.fogColor.w * _128.fogOpacity) * smoothstep(_128.fogParams.x, fast::max(_128.fogParams.y, _128.fogParams.x + 1.0), dist * fogLayer(param, _128));
}

static inline __attribute__((always_inline))
float distanceFactor(thread const float3& eye, thread const float3& position, constant uniformsBlock& _128)
{
    if (_128.fogHorizon.y <= 0.0)
    {
        return 0.0;
    }
    return smoothstep(_128.fogHorizon.x, fast::max(_128.fogHorizon.y, _128.fogHorizon.x + 1.0), distance(eye, position));
}

static inline __attribute__((always_inline))
float edgeFactor(thread const float3& eye, thread const float3& position, constant uniformsBlock& _128)
{
    if (_128.fogParams.w <= 0.0)
    {
        return 0.0;
    }
    float density = 0.0;
    for (int i = 0; i < 16; i++)
    {
        float2 p = mix(eye.xy, position.xy, float2((float(i) + 0.5) / 16.0));
        float2 inside = fast::min(p - _128.fogBounds.xy, _128.fogBounds.zw - p);
        density += (1.0 - smoothstep(0.0, _128.fogParams.w, fast::min(inside.x, inside.y)));
    }
    float depth = (((6.0 * density) / 16.0) * distance(eye.xy, position.xy)) / _128.fogParams.w;
    return 1.0 - exp(-depth);
}

static inline __attribute__((always_inline))
float horizonFactor(thread const float3& position, constant uniformsBlock& _128)
{
    if (_128.fogColor.w <= 0.0)
    {
        return 0.0;
    }
    float3 eye = viewOrigin(_128);
    float3 param = eye;
    float3 param_1 = position;
    float3 param_2 = eye;
    float3 param_3 = position;
    return _128.fogColor.w * fast::max(distanceFactor(param, param_1, _128), edgeFactor(param_2, param_3, _128));
}

vertex main0_out main0(constant uniformsBlock& _128 [[buffer(0)]], constant spriteLocalsBlock& _951 [[buffer(1)]], const device bspLightsBlock& _906 [[buffer(2)]], const device dynamicLightsBlock& _944 [[buffer(3)]], const device voxelLightDataBlock& _880 [[buffer(4)]], const device voxelLightIndicesBlock& _910 [[buffer(5)]], const device spriteInstancesBlock& _1005 [[buffer(6)]], texture3d<float> textureVoxelOcclusion [[texture(0)]], texturecube<float> textureSky [[texture(1)]], depth2d_array<float> textureDirectionalShadows [[texture(2)]], texture2d<float> textureCloudShadows [[texture(3)]], sampler textureVoxelOcclusionSmplr [[sampler(0)]], sampler textureSkySmplr [[sampler(1)]], sampler textureDirectionalShadowsSmplr [[sampler(2)]], sampler textureCloudShadowsSmplr [[sampler(3)]], uint gl_VertexIndex [[vertex_id]])
{
    main0_out out = {};
    uint corner = uint(int(gl_VertexIndex)) & 3u;
    uint _1008 = uint(int(gl_VertexIndex)) >> uint(2);
    SpriteInstance instance;
    instance.center = _1005.spriteInstances[_1008].center;
    instance.a = _1005.spriteInstances[_1008].a;
    instance.b = _1005.spriteInstances[_1008].b;
    instance.texcoords = _1005.spriteInstances[_1008].texcoords;
    instance.nextTexcoords = _1005.spriteInstances[_1008].nextTexcoords;
    instance.color = _1005.spriteInstances[_1008].color;
    float2 signs = _1030[corner];
    float3 position = (instance.center.xyz + (instance.a.xyz * signs.x)) + (instance.b.xyz * signs.y);
    out.outDiffusemap = mix(instance.texcoords.xy, instance.texcoords.zw, _1064[corner]);
    out.outNextDiffusemap = mix(instance.nextTexcoords.xy, instance.nextTexcoords.zw, _1064[corner]);
    out.outColor = instance.color;
    out.outLerp = instance.center.w;
    out.outLighting = instance.a.w;
    out.outSurface = instance.b.w;
    float3 param = position;
    out.outDiffuse = spriteLighting(param, _128, textureVoxelOcclusion, textureVoxelOcclusionSmplr, textureSky, textureSkySmplr, textureCloudShadows, textureCloudShadowsSmplr, textureDirectionalShadows, textureDirectionalShadowsSmplr, _880, _906, _910, _944, _951);
    float4x4 _1109 = _128.projection3D * _128.view;
    float4 _1114 = float4(position, 1.0);
    float4 _1115 = _1109 * _1114;
    out.gl_Position = _1115;
    float param_1 = length((_128.view * float4(position, 1.0)).xyz);
    float3 param_2 = position;
    float3 param_3 = position;
    out.outFog = fast::max(fogFactor(param_1, param_2, _128), horizonFactor(param_3, _128));
    return out;
}

