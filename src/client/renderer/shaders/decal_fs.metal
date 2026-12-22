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
float3 lightToLinear(thread const float3& color)
{
    return powr(fast::max(color, float3(0.0)), float3(2.2000000476837158203125));
}

static inline __attribute__((always_inline))
float3 directionalLightColor(thread const int& i, constant uniformsBlock& _87)
{
    float3 color = (_87.directionalLights[i].color.xyz * _87.directionalLights[i].color.w) * _87.modulate;
    color = mix(float3(dot(color, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), color, float3(_87.saturation));
    float3 param = color;
    return lightToLinear(param);
}

static inline __attribute__((always_inline))
float3 groundLight(constant uniformsBlock& _87)
{
    float3 light = float3(0.0);
    for (int i = 0; i < _87.numDirectionalLights; i++)
    {
        int param = i;
        light += (directionalLightColor(param, _87) * fast::max(_87.directionalLights[i].direction.z, 0.0));
    }
    return light * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375);
}

static inline __attribute__((always_inline))
float3 hemisphereAmbient(thread const float3& sky, thread const float& up, thread const float& scale, constant uniformsBlock& _87)
{
    float above = 0.5 + (0.5 * up);
    float3 param = sky * scale;
    float3 skyLight = lightToLinear(param);
    float3 param_1 = float3(scale);
    float3 ground = groundLight(_87) * lightToLinear(param_1);
    return (skyLight * mix(0.5, 1.0, above)) + (ground * (1.0 - above));
}

static inline __attribute__((always_inline))
int3 decalVoxelXyz(thread const float3& position, constant uniformsBlock& _87)
{
    float3 pos = position - _87.voxels.mins.xyz;
    int3 voxel = int3(floor(pos / float3(32.0)));
    return clamp(voxel, int3(0), int3(_87.voxels.size.xyz) - int3(1));
}

static inline __attribute__((always_inline))
float3 lightColor(thread const Light& l, constant uniformsBlock& _87)
{
    float3 color = (l.color.xyz * l.color.w) * _87.modulate;
    float luma = dot(color, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
    return mix(float3(luma), color, float3(_87.saturation));
}

static inline __attribute__((always_inline))
float3 linearLightColor(thread const Light& l, thread const float& atten, constant uniformsBlock& _87)
{
    Light param = l;
    float3 param_1 = lightColor(param, _87) * atten;
    return lightToLinear(param_1);
}

static inline __attribute__((always_inline))
float3 decalLight(thread const Light& light, thread const float3& normal, constant uniformsBlock& _87, thread float3& inModelPosition)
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
    return linearLightColor(param, param_1, _87) * lambert;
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

fragment main0_out main0(main0_in in [[stage_in]], constant uniformsBlock& _87 [[buffer(0)]], constant decalLocalsBlock& _444 [[buffer(1)]], const device bspLightsBlock& _407 [[buffer(2)]], const device dynamicLightsBlock& _437 [[buffer(3)]], const device voxelLightDataBlock& _369 [[buffer(4)]], const device voxelLightIndicesBlock& _396 [[buffer(5)]], texture2d<float> textureDiffusemap [[texture(0)]], sampler textureDiffusemapSmplr [[sampler(0)]])
{
    main0_out out = {};
    float4 diffuse = textureDiffusemap.sample(textureDiffusemapSmplr, in.inTexcoord);
    float3 normal = fast::normalize(in.inModelNormal);
    float3 param = float3(6.25) * float3(_87.ambient);
    float param_1 = normal.z;
    float param_2 = 1.0;
    float3 light = hemisphereAmbient(param, param_1, param_2, _87);
    float3 param_3 = in.inModelPosition;
    int3 voxel = decalVoxelXyz(param_3, _87);
    int voxelIndex = (((voxel.z * int(_87.voxels.size.y)) + voxel.y) * int(_87.voxels.size.x)) + voxel.x;
    int2 data = int2(_369.voxelLightDataElements[(voxelIndex * 2) + 0], _369.voxelLightDataElements[(voxelIndex * 2) + 1]);
    Light param_4;
    for (int i = 0; i < data.y; i++)
    {
        int index = _396.voxelLightIndices[data.x + i];
        param_4.origin = _407.bspLights[index].origin;
        param_4.color = _407.bspLights[index].color;
        param_4.tile = _407.bspLights[index].tile;
        float3 param_5 = normal;
        light += decalLight(param_4, param_5, _87, in.inModelPosition);
    }
    spvUnsafeArray<uint4, 4> param_6;
    Light param_8;
    for (int j = 0; j < _437.numDynamicLights; j++)
    {
        param_6[0] = _444.activeDynamicLights[0];
        param_6[1] = _444.activeDynamicLights[1];
        param_6[2] = _444.activeDynamicLights[2];
        param_6[3] = _444.activeDynamicLights[3];
        int param_7 = j;
        if (dynamicLightActive(param_6, param_7))
        {
            param_8.origin = _437.dynamicLights[j].origin;
            param_8.color = _437.dynamicLights[j].color;
            param_8.tile = _437.dynamicLights[j].tile;
            float3 param_9 = normal;
            light += decalLight(param_8, param_9, _87, in.inModelPosition);
        }
    }
    out.outColor = diffuse * in.inColor;
    float3 param_10 = light;
    float4 _490 = out.outColor;
    float3 _492 = _490.xyz * lightToGamma(param_10);
    out.outColor.x = _492.x;
    out.outColor.y = _492.y;
    out.outColor.z = _492.z;
    float4 _500 = out.outColor;
    float3 _510 = mix(_500.xyz, _87.fogColor.xyz, float3(in.inFog));
    out.outColor.x = _510.x;
    out.outColor.y = _510.y;
    out.outColor.z = _510.z;
    out.outColor.w *= (1.0 - in.inHorizon);
    return out;
}

