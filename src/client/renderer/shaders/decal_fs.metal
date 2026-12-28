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

// Implementation of signed integer mod accurate to SPIR-V specification
template<typename Tx, typename Ty>
inline Tx spvSMod(Tx x, Ty y)
{
    Tx remainder = x - y * (x / y);
    return select(Tx(remainder + y), remainder, remainder == 0 || (x >= 0) == (y >= 0));
}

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
float3 voxelUvw(thread const float3& position, constant uniformsBlock& _131)
{
    return (position - _131.voxels.mins.xyz) / (_131.voxels.maxs.xyz - _131.voxels.mins.xyz);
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
float3 lightColor(thread const float4& light, constant uniformsBlock& _131)
{
    float3 color = (light.xyz * light.w) * _131.modulate;
    return mix(float3(dot(color, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), color, float3(_131.saturation));
}

static inline __attribute__((always_inline))
float3 directionalLightColor(thread const int& i, constant uniformsBlock& _131)
{
    float4 param = _131.directionalLights[i].color;
    float3 param_1 = lightColor(param, _131);
    return toLinear(param_1);
}

static inline __attribute__((always_inline))
float3 groundLight(constant uniformsBlock& _131)
{
    float3 light = float3(0.0);
    for (int i = 0; i < _131.numDirectionalLights; i++)
    {
        int param = i;
        light += (directionalLightColor(param, _131) * fast::max(_131.directionalLights[i].direction.z, 0.0));
    }
    return light * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375);
}

static inline __attribute__((always_inline))
float3 hemisphereAmbient(thread const float3& sky, thread const float& up, thread const float3& voxel, constant uniformsBlock& _131, texture3d<float> textureVoxelOcclusion, sampler textureVoxelOcclusionSmplr)
{
    float above = 0.5 + (0.5 * up);
    float3 param = voxel;
    float3 param_1 = voxel;
    float scale = voxelExposure(param, textureVoxelOcclusion, textureVoxelOcclusionSmplr) * (1.0 - (voxelOcclusion(param_1, textureVoxelOcclusion, textureVoxelOcclusionSmplr) * _131.ambientOcclusion));
    float3 param_2 = (powr(float3(2.0) + sky, float3(2.0)) * float3(_131.ambient)) * scale;
    float3 skyLight = toLinear(param_2);
    float3 param_3 = float3(scale);
    float3 ground = groundLight(_131) * toLinear(param_3);
    return (skyLight * mix(0.5, 1.0, above)) + (ground * (1.0 - above));
}

static inline __attribute__((always_inline))
float sampleCloudShadow(thread const float3& position, thread const float& strength, constant uniformsBlock& _131, texture2d<float> textureCloudShadows, sampler textureCloudShadowsSmplr)
{
    float2 plane = position.xy + (_131.cloudShadowProjection.xy * (_131.cloudShadowProjection.z - position.z));
    float lit = textureCloudShadows.sample(textureCloudShadowsSmplr, ((plane - _131.cloudShadowMap.xy) * _131.cloudShadowMap.zw), level(0.0)).x;
    float beneath = fast::clamp(1.0 - ((position.z - _131.cloudShadowProjection.z) * _131.cloudShadowProjection.w), 0.0, 1.0);
    return mix(1.0, lit, strength * beneath);
}

static inline __attribute__((always_inline))
bool directionalShadowCascade(thread const int& index, thread const int& c, thread const float3& position, thread const float3& normal, thread const float2& size, thread float3& coord, thread float& edge, constant uniformsBlock& _131)
{
    float texel = _131.directionalLights[index].texels[c / 4][spvSMod(c, 4)];
    float4 clip = _131.directionalLights[index].shadows[c] * float4(position + (normal * texel), 1.0);
    coord = float3((clip.x * 0.5) + 0.5, 0.5 - (clip.y * 0.5), fast::clamp(clip.z, 0.0, 1.0));
    edge = fast::min(fast::min(coord.x, coord.y), fast::min(1.0 - coord.x, 1.0 - coord.y)) - (size.x * 2.0);
    return edge >= 0.0;
}

static inline __attribute__((always_inline))
float sampleDirectionalCascade(thread const int& index, thread const int& c, thread const float3& coord, thread const float2& size, constant uniformsBlock& _131, depth2d_array<float> textureDirectionalShadows, sampler textureDirectionalShadowsSmplr)
{
    float layer = float(_131.directionalLights[index].layer + c);
    float lit = 0.0;
    for (int x = -1; x <= 1; x++)
    {
        for (int y = -1; y <= 1; y++)
        {
            float4 _544 = float4(coord.xy + (float2(float(x), float(y)) * size), layer, coord.z);
            lit += textureDirectionalShadows.sample_compare(textureDirectionalShadowsSmplr, _544.xy, uint(rint(_544.z)), _544.w);
        }
    }
    return lit / 9.0;
}

static inline __attribute__((always_inline))
float sampleDirectionalShadow(thread const int& index, thread const float3& position, thread const float3& normal, constant uniformsBlock& _131, depth2d_array<float> textureDirectionalShadows, sampler textureDirectionalShadowsSmplr)
{
    int cascades = _131.directionalLights[index].cascades;
    if (cascades == 0)
    {
        return 1.0;
    }
    float2 size = float2(1.0) / float2(int3(textureDirectionalShadows.get_width(), textureDirectionalShadows.get_height(), textureDirectionalShadows.get_array_size()).xy);
    float3 param_5;
    float param_6;
    float3 param_16;
    float param_17;
    for (int c = 0; c < cascades; c++)
    {
        int param = index;
        int param_1 = c;
        float3 param_2 = position;
        float3 param_3 = normal;
        float2 param_4 = size;
        bool _598 = directionalShadowCascade(param, param_1, param_2, param_3, param_4, param_5, param_6, _131);
        float3 coord = param_5;
        float edge = param_6;
        if (!_598)
        {
            continue;
        }
        int param_7 = index;
        int param_8 = c;
        float3 param_9 = coord;
        float2 param_10 = size;
        float lit = sampleDirectionalCascade(param_7, param_8, param_9, param_10, _131, textureDirectionalShadows, textureDirectionalShadowsSmplr);
        float blend = edge / 0.100000001490116119384765625;
        bool _620 = blend < 1.0;
        bool _627;
        if (_620)
        {
            _627 = (c + 1) < cascades;
        }
        else
        {
            _627 = _620;
        }
        if (_627)
        {
            int param_11 = index;
            int param_12 = c + 1;
            float3 param_13 = position;
            float3 param_14 = normal;
            float2 param_15 = size;
            bool _645 = directionalShadowCascade(param_11, param_12, param_13, param_14, param_15, param_16, param_17, _131);
            float3 next = param_16;
            float nextEdge = param_17;
            if (_645)
            {
                int param_18 = index;
                int param_19 = c + 1;
                float3 param_20 = next;
                float2 param_21 = size;
                lit = mix(sampleDirectionalCascade(param_18, param_19, param_20, param_21, _131, textureDirectionalShadows, textureDirectionalShadowsSmplr), lit, blend);
            }
        }
        return lit;
    }
    return 1.0;
}

static inline __attribute__((always_inline))
float3 decalDirectionalLight(thread const float3& normal, constant uniformsBlock& _131, texture2d<float> textureCloudShadows, sampler textureCloudShadowsSmplr, depth2d_array<float> textureDirectionalShadows, sampler textureDirectionalShadowsSmplr, thread float3& inModelPosition)
{
    float3 light = float3(0.0);
    for (int i = 0; i < _131.numDirectionalLights; i++)
    {
        float lambert = fast::max(0.0, dot(_131.directionalLights[i].direction.xyz, normal));
        if (lambert <= 0.0)
        {
            continue;
        }
        float shadow = 1.0;
        if (_131.directionalLights[i].clouds > 0.0)
        {
            float3 param = inModelPosition;
            float param_1 = _131.directionalLights[i].clouds;
            shadow = sampleCloudShadow(param, param_1, _131, textureCloudShadows, textureCloudShadowsSmplr);
            if (shadow <= 0.0)
            {
                continue;
            }
        }
        int param_2 = i;
        float3 param_3 = inModelPosition;
        float3 param_4 = normal;
        shadow *= sampleDirectionalShadow(param_2, param_3, param_4, _131, textureDirectionalShadows, textureDirectionalShadowsSmplr);
        int param_5 = i;
        light += ((directionalLightColor(param_5, _131) * lambert) * shadow);
    }
    return light;
}

static inline __attribute__((always_inline))
int3 voxelXyz(thread const float3& position, constant uniformsBlock& _131)
{
    float3 pos = position - _131.voxels.mins.xyz;
    int3 voxel = int3(floor((pos / float3(32.0)) + float3(0.001000000047497451305389404296875)));
    return clamp(voxel, int3(0), int3(_131.voxels.size.xyz) - int3(1));
}

static inline __attribute__((always_inline))
int2 voxelLightData(thread const int3& voxel, constant uniformsBlock& _131, const device voxelLightDataBlock& _201)
{
    int index = (((voxel.z * int(_131.voxels.size.y)) + voxel.y) * int(_131.voxels.size.x)) + voxel.x;
    return int2(_201.voxelLightDataElements[(index * 2) + 0], _201.voxelLightDataElements[(index * 2) + 1]);
}

static inline __attribute__((always_inline))
int voxelLightIndex(thread const int& index, const device voxelLightIndicesBlock& _220)
{
    return _220.voxelLightIndices[index];
}

static inline __attribute__((always_inline))
float3 linearLightColor(thread const Light& l, thread const float& atten, constant uniformsBlock& _131)
{
    float4 param = l.color;
    float3 param_1 = lightColor(param, _131) * atten;
    return toLinear(param_1);
}

static inline __attribute__((always_inline))
float3 decalLight(thread const Light& light, thread const float3& normal, constant uniformsBlock& _131, thread float3& inModelPosition)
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
    return linearLightColor(param, param_1, _131) * lambert;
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

fragment main0_out main0(main0_in in [[stage_in]], constant uniformsBlock& _131 [[buffer(0)]], constant decalLocalsBlock& _891 [[buffer(1)]], const device bspLightsBlock& _850 [[buffer(2)]], const device dynamicLightsBlock& _884 [[buffer(3)]], const device voxelLightDataBlock& _201 [[buffer(4)]], const device voxelLightIndicesBlock& _220 [[buffer(5)]], texture2d<float> textureDiffusemap [[texture(0)]], texture3d<float> textureVoxelOcclusion [[texture(1)]], texturecube<float> textureSky [[texture(2)]], depth2d_array<float> textureDirectionalShadows [[texture(3)]], texture2d<float> textureCloudShadows [[texture(4)]], sampler textureDiffusemapSmplr [[sampler(0)]], sampler textureVoxelOcclusionSmplr [[sampler(1)]], sampler textureSkySmplr [[sampler(2)]], sampler textureDirectionalShadowsSmplr [[sampler(3)]], sampler textureCloudShadowsSmplr [[sampler(4)]])
{
    main0_out out = {};
    float4 diffuse = textureDiffusemap.sample(textureDiffusemapSmplr, in.inTexcoord);
    float3 normal = fast::normalize(in.inModelNormal);
    float3 param = in.inModelPosition;
    float3 param_1 = textureSky.sample(textureSkySmplr, normal, level(6.0)).xyz;
    float param_2 = normal.z;
    float3 param_3 = voxelUvw(param, _131);
    float3 light = hemisphereAmbient(param_1, param_2, param_3, _131, textureVoxelOcclusion, textureVoxelOcclusionSmplr);
    float3 param_4 = normal;
    light += decalDirectionalLight(param_4, _131, textureCloudShadows, textureCloudShadowsSmplr, textureDirectionalShadows, textureDirectionalShadowsSmplr, in.inModelPosition);
    float3 param_5 = in.inModelPosition;
    int3 param_6 = voxelXyz(param_5, _131);
    int2 data = voxelLightData(param_6, _131, _201);
    Light param_8;
    for (int i = 0; i < data.y; i++)
    {
        int param_7 = data.x + i;
        int _856 = voxelLightIndex(param_7, _220);
        param_8.origin = _850.bspLights[_856].origin;
        param_8.color = _850.bspLights[_856].color;
        param_8.tile = _850.bspLights[_856].tile;
        float3 param_9 = normal;
        light += decalLight(param_8, param_9, _131, in.inModelPosition);
    }
    spvUnsafeArray<uint4, 4> param_10;
    Light param_12;
    for (int j = 0; j < _884.numDynamicLights; j++)
    {
        param_10[0] = _891.activeDynamicLights[0];
        param_10[1] = _891.activeDynamicLights[1];
        param_10[2] = _891.activeDynamicLights[2];
        param_10[3] = _891.activeDynamicLights[3];
        int param_11 = j;
        if (dynamicLightActive(param_10, param_11))
        {
            param_12.origin = _884.dynamicLights[j].origin;
            param_12.color = _884.dynamicLights[j].color;
            param_12.tile = _884.dynamicLights[j].tile;
            float3 param_13 = normal;
            light += decalLight(param_12, param_13, _131, in.inModelPosition);
        }
    }
    out.outColor = diffuse * in.inColor;
    float3 param_14 = light;
    float4 _937 = out.outColor;
    float3 _939 = _937.xyz * toGamma(param_14);
    out.outColor.x = _939.x;
    out.outColor.y = _939.y;
    out.outColor.z = _939.z;
    float4 _947 = out.outColor;
    float3 _956 = mix(_947.xyz, _131.fogColor.xyz, float3(in.inFog));
    out.outColor.x = _956.x;
    out.outColor.y = _956.y;
    out.outColor.z = _956.z;
    out.outColor.w *= (1.0 - in.inHorizon);
    return out;
}

