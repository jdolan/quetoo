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

struct decalLocalsBlock
{
    uint4 activeDynamicLights[4];
};

struct main0_out
{
    float4 outColor [[color(0)]];
};

struct main0_in
{
    float3 inModelPosition [[user(locn0)]];
    float3 inModelNormal [[user(locn1)]];
    float2 inTexcoord [[user(locn2)]];
    float4 inColor [[user(locn3)]];
    float inFog [[user(locn4)]];
    float inHorizon [[user(locn5)]];
};

static inline __attribute__((always_inline))
float3 voxelUvw(thread const float3& position, constant uniformsBlock& _98)
{
    return (position - _98.voxels.mins.xyz) / (_98.voxels.maxs.xyz - _98.voxels.mins.xyz);
}

static inline __attribute__((always_inline))
float voxelExposure(thread const float3& texcoord, texture3d<float> textureVoxelOcclusion, sampler textureVoxelOcclusionSmplr)
{
    return fast::max(0.25, textureVoxelOcclusion.sample(textureVoxelOcclusionSmplr, texcoord).y);
}

static inline __attribute__((always_inline))
float voxelOcclusion(thread const float3& texcoord, texture3d<float> textureVoxelOcclusion, sampler textureVoxelOcclusionSmplr)
{
    return textureVoxelOcclusion.sample(textureVoxelOcclusionSmplr, texcoord).x;
}

static inline __attribute__((always_inline))
float3 toLinear(thread const float3& color)
{
    return powr(fast::max(color, float3(0.0)), float3(2.2000000476837158203125));
}

static inline __attribute__((always_inline))
float3 directionalLightColor(thread const int& i, constant uniformsBlock& _98)
{
    float3 color = (_98.directionalLights[i].color.xyz * _98.directionalLights[i].color.w) * _98.modulate;
    color = mix(float3(dot(color, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), color, float3(_98.saturation));
    float3 param = color;
    return toLinear(param);
}

static inline __attribute__((always_inline))
float3 groundLight(constant uniformsBlock& _98)
{
    float3 light = float3(0.0);
    for (int i = 0; i < _98.numDirectionalLights; i++)
    {
        int param = i;
        light += (directionalLightColor(param, _98) * fast::max(_98.directionalLights[i].direction.z, 0.0));
    }
    return light * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375);
}

static inline __attribute__((always_inline))
float3 hemisphereAmbient(thread const float3& sky, thread const float& up, thread const float3& voxel, constant uniformsBlock& _98, texture3d<float> textureVoxelOcclusion, sampler textureVoxelOcclusionSmplr)
{
    float above = 0.5 + (0.5 * up);
    float3 param = voxel;
    float3 param_1 = voxel;
    float scale = voxelExposure(param, textureVoxelOcclusion, textureVoxelOcclusionSmplr) * (1.0 - (voxelOcclusion(param_1, textureVoxelOcclusion, textureVoxelOcclusionSmplr) * _98.ambientOcclusion));
    float3 param_2 = (powr(float3(2.0) + sky, float3(2.0)) * float3(_98.ambient)) * scale;
    float3 skyLight = toLinear(param_2);
    float3 param_3 = float3(scale);
    float3 ground = groundLight(_98) * toLinear(param_3);
    return (skyLight * mix(0.5, 1.0, above)) + (ground * (1.0 - above));
}

static inline __attribute__((always_inline))
int3 voxelXyz(thread const float3& position, constant uniformsBlock& _98)
{
    float3 pos = position - _98.voxels.mins.xyz;
    int3 voxel = int3(floor((pos / float3(32.0)) + float3(0.001000000047497451305389404296875)));
    return clamp(voxel, int3(0), int3(_98.voxels.size.xyz) - int3(1));
}

static inline __attribute__((always_inline))
int2 voxelLightData(thread const int3& voxel, constant uniformsBlock& _98, const device voxelLightDataBlock& _168)
{
    int index = (((voxel.z * int(_98.voxels.size.y)) + voxel.y) * int(_98.voxels.size.x)) + voxel.x;
    return int2(_168.voxelLightDataElements[(index * 2) + 0], _168.voxelLightDataElements[(index * 2) + 1]);
}

static inline __attribute__((always_inline))
int voxelLightIndex(thread const int& index, const device voxelLightIndicesBlock& _187)
{
    return _187.voxelLightIndices[index];
}

static inline __attribute__((always_inline))
float3 lightColor(thread const Light& l, constant uniformsBlock& _98)
{
    float3 color = (l.color.xyz * l.color.w) * _98.modulate;
    float luma = dot(color, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
    return mix(float3(luma), color, float3(_98.saturation));
}

static inline __attribute__((always_inline))
float3 linearLightColor(thread const Light& l, thread const float& atten, constant uniformsBlock& _98)
{
    Light param = l;
    float3 param_1 = lightColor(param, _98) * atten;
    return toLinear(param_1);
}

static inline __attribute__((always_inline))
float3 decalLight(thread const Light& light, thread const float3& normal, constant uniformsBlock& _98, thread float3& inModelPosition)
{
    float3 dir = light.origin.xyz - inModelPosition;
    float dist = length(dir);
    float radius = light.origin.w;
    float atten = fast::clamp(1.0 - (dist / radius), 0.0, 1.0);
    if (atten <= 0.0)
    {
        return float3(0.0);
    }
    float lambert = fast::max(0.0, dot(normal, dir / float3(dist)));
    Light param = light;
    float param_1 = atten;
    return linearLightColor(param, param_1, _98) * lambert;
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

fragment main0_out main0(main0_in in [[stage_in]], constant uniformsBlock& _98 [[buffer(0)]], constant decalLocalsBlock& _531 [[buffer(1)]], const device bspLightsBlock& _489 [[buffer(2)]], const device dynamicLightsBlock& _524 [[buffer(3)]], const device voxelLightDataBlock& _168 [[buffer(4)]], const device voxelLightIndicesBlock& _187 [[buffer(5)]], texture2d<float> textureDiffusemap [[texture(0)]], texture3d<float> textureVoxelOcclusion [[texture(1)]], texturecube<float> textureSky [[texture(2)]], sampler textureDiffusemapSmplr [[sampler(0)]], sampler textureVoxelOcclusionSmplr [[sampler(1)]], sampler textureSkySmplr [[sampler(2)]])
{
    main0_out out = {};
    float4 diffuse = textureDiffusemap.sample(textureDiffusemapSmplr, in.inTexcoord);
    float3 normal = fast::normalize(in.inModelNormal);
    float3 param = in.inModelPosition;
    float3 param_1 = textureSky.sample(textureSkySmplr, normal, level(6.0)).xyz;
    float param_2 = normal.z;
    float3 param_3 = voxelUvw(param, _98);
    float3 light = hemisphereAmbient(param_1, param_2, param_3, _98, textureVoxelOcclusion, textureVoxelOcclusionSmplr);
    float3 param_4 = in.inModelPosition;
    int3 param_5 = voxelXyz(param_4, _98);
    int2 data = voxelLightData(param_5, _98, _168);
    Light param_7;
    for (int i = 0; i < data.y; i++)
    {
        int param_6 = data.x + i;
        int _495 = voxelLightIndex(param_6, _187);
        param_7.origin = _489.bspLights[_495].origin;
        param_7.color = _489.bspLights[_495].color;
        param_7.tile = _489.bspLights[_495].tile;
        float3 param_8 = normal;
        light += decalLight(param_7, param_8, _98, in.inModelPosition);
    }
    spvUnsafeArray<uint4, 4> param_9;
    Light param_11;
    for (int j = 0; j < _524.numDynamicLights; j++)
    {
        param_9[0] = _531.activeDynamicLights[0];
        param_9[1] = _531.activeDynamicLights[1];
        param_9[2] = _531.activeDynamicLights[2];
        param_9[3] = _531.activeDynamicLights[3];
        int param_10 = j;
        if (dynamicLightActive(param_9, param_10))
        {
            param_11.origin = _524.dynamicLights[j].origin;
            param_11.color = _524.dynamicLights[j].color;
            param_11.tile = _524.dynamicLights[j].tile;
            float3 param_12 = normal;
            light += decalLight(param_11, param_12, _98, in.inModelPosition);
        }
    }
    out.outColor = diffuse * in.inColor;
    float3 param_13 = light;
    float4 _577 = out.outColor;
    float3 _579 = _577.xyz * toGamma(param_13);
    out.outColor.x = _579.x;
    out.outColor.y = _579.y;
    out.outColor.z = _579.z;
    float4 _587 = out.outColor;
    float3 _597 = mix(_587.xyz, _98.fogColor.xyz, float3(in.inFog));
    out.outColor.x = _597.x;
    out.outColor.y = _597.y;
    out.outColor.z = _597.z;
    out.outColor.w *= (1.0 - in.inHorizon);
    return out;
}

