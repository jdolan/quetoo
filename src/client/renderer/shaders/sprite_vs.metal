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

constant spvUnsafeArray<float2, 4> _913 = spvUnsafeArray<float2, 4>({ float2(1.0, -1.0), float2(1.0), float2(-1.0, 1.0), float2(-1.0) });
constant spvUnsafeArray<float2, 4> _947 = spvUnsafeArray<float2, 4>({ float2(0.0), float2(1.0, 0.0), float2(1.0), float2(0.0, 1.0) });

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
float3 spriteAmbient(thread const float3& position, constant uniformsBlock& _105, texture3d<float> textureVoxelOcclusion, sampler textureVoxelOcclusionSmplr, texturecube<float> textureSky, sampler textureSkySmplr)
{
    float3 uvw = (position - _105.voxels.mins.xyz) / (_105.voxels.maxs.xyz - _105.voxels.mins.xyz);
    float2 voxel = textureVoxelOcclusion.sample(textureVoxelOcclusionSmplr, uvw, level(0.0)).xy;
    float occlusion = voxel.x;
    float exposure = fast::max(0.25, voxel.y);
    float3 sky = textureSky.sample(textureSkySmplr, float3(0.0, 0.0, 1.0), level(6.0)).xyz;
    return ((powr(float3(2.0) + sky, float3(2.0)) * exposure) * (1.0 - (occlusion * _105.ambientOcclusion))) * float3(_105.ambient);
}

static inline __attribute__((always_inline))
float spriteCloudShadow(thread const float3& position, thread const float& strength, constant uniformsBlock& _105, texture2d<float> textureCloudShadows, sampler textureCloudShadowsSmplr)
{
    float2 plane = position.xy + (_105.cloudShadowProjection.xy * (_105.cloudShadowProjection.z - position.z));
    float lit = textureCloudShadows.sample(textureCloudShadowsSmplr, ((plane - _105.cloudShadowMap.xy) * _105.cloudShadowMap.zw), level(0.0)).x;
    float beneath = fast::clamp(1.0 - ((position.z - _105.cloudShadowProjection.z) * _105.cloudShadowProjection.w), 0.0, 1.0);
    return mix(1.0, lit, strength * beneath);
}

static inline __attribute__((always_inline))
float spriteDirectionalShadow(thread const int& index, thread const float3& position, constant uniformsBlock& _105, depth2d_array<float> textureDirectionalShadows, sampler textureDirectionalShadowsSmplr)
{
    for (int c = 0; c < _105.directionalLights[index].cascades; c++)
    {
        float4 clip = _105.directionalLights[index].shadows[c] * float4(position, 1.0);
        float3 coord = float3((clip.x * 0.5) + 0.5, 0.5 - (clip.y * 0.5), clip.z);
        bool _615 = any(coord.xy < float2(0.0));
        bool _624;
        if (!_615)
        {
            _624 = any(coord.xy > float2(1.0));
        }
        else
        {
            _624 = _615;
        }
        if (_624)
        {
            continue;
        }
        float layer = float(_105.directionalLights[index].layer + c);
        float4 _648 = float4(coord.xy, layer, coord.z);
        return textureDirectionalShadows.sample_compare(textureDirectionalShadowsSmplr, _648.xy, uint(rint(_648.z)), _648.w, level(0.0));
    }
    return 1.0;
}

static inline __attribute__((always_inline))
float3 spriteDirectionalLighting(thread const float3& position, constant uniformsBlock& _105, texture2d<float> textureCloudShadows, sampler textureCloudShadowsSmplr, depth2d_array<float> textureDirectionalShadows, sampler textureDirectionalShadowsSmplr)
{
    float3 diffuse = float3(0.0);
    for (int i = 0; i < _105.numDirectionalLights; i++)
    {
        float shadow = 1.0;
        if (_105.directionalLights[i].clouds > 0.0)
        {
            float3 param = position;
            float param_1 = _105.directionalLights[i].clouds;
            shadow = spriteCloudShadow(param, param_1, _105, textureCloudShadows, textureCloudShadowsSmplr);
            if (shadow <= 0.0)
            {
                continue;
            }
        }
        int param_2 = i;
        float3 param_3 = position;
        shadow *= spriteDirectionalShadow(param_2, param_3, _105, textureDirectionalShadows, textureDirectionalShadowsSmplr);
        if (shadow <= 0.0)
        {
            continue;
        }
        float3 color = (_105.directionalLights[i].color.xyz * _105.directionalLights[i].color.w) * _105.modulate;
        color = mix(float3(dot(color, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), color, float3(_105.saturation));
        diffuse += (color * shadow);
    }
    return diffuse;
}

static inline __attribute__((always_inline))
int3 spriteVoxelXyz(thread const float3& position, constant uniformsBlock& _105)
{
    float3 pos = position - _105.voxels.mins.xyz;
    int3 voxel = int3(floor(pos / float3(32.0)));
    return clamp(voxel, int3(0), int3(_105.voxels.size.xyz) - int3(1));
}

static inline __attribute__((always_inline))
float3 lightColor(thread const Light& l, constant uniformsBlock& _105)
{
    float3 color = (l.color.xyz * l.color.w) * _105.modulate;
    float luma = dot(color, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
    return mix(float3(luma), color, float3(_105.saturation));
}

static inline __attribute__((always_inline))
float3 spriteLight(thread const Light& light, thread const float3& position, constant uniformsBlock& _105)
{
    float dist = distance(light.origin.xyz, position);
    float atten = fast::clamp(1.0 - (dist / light.origin.w), 0.0, 1.0);
    Light param = light;
    return lightColor(param, _105) * atten;
}

static inline __attribute__((always_inline))
bool dynamicLightActive(thread const spvUnsafeArray<uint4, 4>& mask, thread const int& j)
{
    return (mask[j >> 7][(j >> 5) & 3] & (1u << uint(j & 31))) != 0u;
}

static inline __attribute__((always_inline))
float3 spriteLighting(thread const float3& position, constant uniformsBlock& _105, texture3d<float> textureVoxelOcclusion, sampler textureVoxelOcclusionSmplr, texturecube<float> textureSky, sampler textureSkySmplr, texture2d<float> textureCloudShadows, sampler textureCloudShadowsSmplr, depth2d_array<float> textureDirectionalShadows, sampler textureDirectionalShadowsSmplr, const device voxelLightDataBlock& _765, const device bspLightsBlock& _791, const device voxelLightIndicesBlock& _795, const device dynamicLightsBlock& _829, constant spriteLocalsBlock& _836)
{
    float3 param = position;
    float3 param_1 = position;
    float3 diffuse = spriteAmbient(param, _105, textureVoxelOcclusion, textureVoxelOcclusionSmplr, textureSky, textureSkySmplr) + spriteDirectionalLighting(param_1, _105, textureCloudShadows, textureCloudShadowsSmplr, textureDirectionalShadows, textureDirectionalShadowsSmplr);
    float3 param_2 = position;
    int3 voxel = spriteVoxelXyz(param_2, _105);
    int index = (((voxel.z * int(_105.voxels.size.y)) + voxel.y) * int(_105.voxels.size.x)) + voxel.x;
    int2 data = int2(_765.voxelLightDataElements[(index * 2) + 0], _765.voxelLightDataElements[(index * 2) + 1]);
    Light param_3;
    for (int i = 0; i < data.y; i++)
    {
        int _799 = data.x + i;
        param_3.origin = _791.bspLights[_795.voxelLightIndices[_799]].origin;
        param_3.color = _791.bspLights[_795.voxelLightIndices[_799]].color;
        param_3.tile = _791.bspLights[_795.voxelLightIndices[_799]].tile;
        float3 param_4 = position;
        diffuse += spriteLight(param_3, param_4, _105);
    }
    spvUnsafeArray<uint4, 4> param_5;
    Light param_7;
    for (int j = 0; j < _829.numDynamicLights; j++)
    {
        param_5[0] = _836.activeDynamicLights[0];
        param_5[1] = _836.activeDynamicLights[1];
        param_5[2] = _836.activeDynamicLights[2];
        param_5[3] = _836.activeDynamicLights[3];
        int param_6 = j;
        if (dynamicLightActive(param_5, param_6))
        {
            param_7.origin = _829.dynamicLights[j].origin;
            param_7.color = _829.dynamicLights[j].color;
            param_7.tile = _829.dynamicLights[j].tile;
            float3 param_8 = position;
            diffuse += spriteLight(param_7, param_8, _105);
        }
    }
    return diffuse;
}

static inline __attribute__((always_inline))
float3 viewOrigin(constant uniformsBlock& _105)
{
    return -(transpose(float3x3(_105.view[0].xyz, _105.view[1].xyz, _105.view[2].xyz)) * _105.view[3].xyz);
}

static inline __attribute__((always_inline))
float fogDensity(thread const float& z, constant uniformsBlock& _105)
{
    return exp((-fast::max(z - _105.fogCeiling, 0.0)) / _105.fogFalloff);
}

static inline __attribute__((always_inline))
float fogColumn(thread const float& low, thread const float& high, constant uniformsBlock& _105)
{
    float beneath = fast::min(high, _105.fogCeiling) - fast::min(low, _105.fogCeiling);
    float param = fast::max(low, _105.fogCeiling);
    float param_1 = fast::max(high, _105.fogCeiling);
    float above = _105.fogFalloff * (fogDensity(param, _105) - fogDensity(param_1, _105));
    return beneath + above;
}

static inline __attribute__((always_inline))
float fogLayer(thread const float3& position, constant uniformsBlock& _105)
{
    float eye = viewOrigin(_105).z;
    float low = fast::min(eye, position.z);
    float high = fast::max(eye, position.z);
    float span = high - low;
    float _325;
    if (span > 1.0)
    {
        float param = low;
        float param_1 = high;
        _325 = fogColumn(param, param_1, _105) / span;
    }
    else
    {
        float param_2 = 0.5 * (low + high);
        _325 = fogDensity(param_2, _105);
    }
    float mean = _325;
    return mix(mean, 1.0, _105.fogAbove);
}

static inline __attribute__((always_inline))
float fogFactor(thread const float& dist, thread const float3& position, constant uniformsBlock& _105)
{
    float3 param = position;
    return (_105.fogColor.w * _105.fogOpacity) * smoothstep(_105.fogParams.x, fast::max(_105.fogParams.y, _105.fogParams.x + 1.0), dist * fogLayer(param, _105));
}

static inline __attribute__((always_inline))
float distanceFactor(thread const float3& eye, thread const float3& position, constant uniformsBlock& _105)
{
    if (_105.fogHorizon.y <= 0.0)
    {
        return 0.0;
    }
    return smoothstep(_105.fogHorizon.x, fast::max(_105.fogHorizon.y, _105.fogHorizon.x + 1.0), distance(eye, position));
}

static inline __attribute__((always_inline))
float edgeFactor(thread const float3& eye, thread const float3& position, constant uniformsBlock& _105)
{
    if (_105.fogParams.w <= 0.0)
    {
        return 0.0;
    }
    float density = 0.0;
    for (int i = 0; i < 16; i++)
    {
        float2 p = mix(eye.xy, position.xy, float2((float(i) + 0.5) / 16.0));
        float2 inside = fast::min(p - _105.fogBounds.xy, _105.fogBounds.zw - p);
        density += (1.0 - smoothstep(0.0, _105.fogParams.w, fast::min(inside.x, inside.y)));
    }
    float depth = (((6.0 * density) / 16.0) * distance(eye.xy, position.xy)) / _105.fogParams.w;
    return 1.0 - exp(-depth);
}

static inline __attribute__((always_inline))
float horizonFactor(thread const float3& position, constant uniformsBlock& _105)
{
    if (_105.fogColor.w <= 0.0)
    {
        return 0.0;
    }
    float3 eye = viewOrigin(_105);
    float3 param = eye;
    float3 param_1 = position;
    float3 param_2 = eye;
    float3 param_3 = position;
    return _105.fogColor.w * fast::max(distanceFactor(param, param_1, _105), edgeFactor(param_2, param_3, _105));
}

vertex main0_out main0(constant uniformsBlock& _105 [[buffer(0)]], constant spriteLocalsBlock& _836 [[buffer(1)]], const device bspLightsBlock& _791 [[buffer(2)]], const device dynamicLightsBlock& _829 [[buffer(3)]], const device voxelLightDataBlock& _765 [[buffer(4)]], const device voxelLightIndicesBlock& _795 [[buffer(5)]], const device spriteInstancesBlock& _888 [[buffer(6)]], texture3d<float> textureVoxelOcclusion [[texture(0)]], texturecube<float> textureSky [[texture(1)]], depth2d_array<float> textureDirectionalShadows [[texture(2)]], texture2d<float> textureCloudShadows [[texture(3)]], sampler textureVoxelOcclusionSmplr [[sampler(0)]], sampler textureSkySmplr [[sampler(1)]], sampler textureDirectionalShadowsSmplr [[sampler(2)]], sampler textureCloudShadowsSmplr [[sampler(3)]], uint gl_VertexIndex [[vertex_id]])
{
    main0_out out = {};
    uint corner = uint(int(gl_VertexIndex)) & 3u;
    uint _891 = uint(int(gl_VertexIndex)) >> uint(2);
    SpriteInstance instance;
    instance.center = _888.spriteInstances[_891].center;
    instance.a = _888.spriteInstances[_891].a;
    instance.b = _888.spriteInstances[_891].b;
    instance.texcoords = _888.spriteInstances[_891].texcoords;
    instance.nextTexcoords = _888.spriteInstances[_891].nextTexcoords;
    instance.color = _888.spriteInstances[_891].color;
    float2 signs = _913[corner];
    float3 position = (instance.center.xyz + (instance.a.xyz * signs.x)) + (instance.b.xyz * signs.y);
    out.outDiffusemap = mix(instance.texcoords.xy, instance.texcoords.zw, _947[corner]);
    out.outNextDiffusemap = mix(instance.nextTexcoords.xy, instance.nextTexcoords.zw, _947[corner]);
    out.outColor = instance.color;
    out.outLerp = instance.center.w;
    out.outLighting = instance.a.w;
    out.outSurface = instance.b.w;
    float3 param = position;
    out.outDiffuse = spriteLighting(param, _105, textureVoxelOcclusion, textureVoxelOcclusionSmplr, textureSky, textureSkySmplr, textureCloudShadows, textureCloudShadowsSmplr, textureDirectionalShadows, textureDirectionalShadowsSmplr, _765, _791, _795, _829, _836);
    float4x4 _992 = _105.projection3D * _105.view;
    float4 _997 = float4(position, 1.0);
    float4 _998 = _992 * _997;
    out.gl_Position = _998;
    float param_1 = length((_105.view * float4(position, 1.0)).xyz);
    float3 param_2 = position;
    float3 param_3 = position;
    out.outFog = fast::max(fogFactor(param_1, param_2, _105), horizonFactor(param_3, _105));
    return out;
}

