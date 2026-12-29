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
    float fade;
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
float3 voxelUvw(thread const float3& position, constant uniformsBlock& _139)
{
    return (position - _139.voxels.mins.xyz) / (_139.voxels.maxs.xyz - _139.voxels.mins.xyz);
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
float3 lightColor(thread const float4& light, constant uniformsBlock& _139)
{
    float3 color = (light.xyz * light.w) * _139.modulate;
    return mix(float3(dot(color, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), color, float3(_139.saturation));
}

static inline __attribute__((always_inline))
float3 directionalLightColor(thread const int& i, constant uniformsBlock& _139)
{
    float4 param = _139.directionalLights[i].color;
    float3 param_1 = lightColor(param, _139);
    return toLinear(param_1);
}

static inline __attribute__((always_inline))
float3 groundLight(constant uniformsBlock& _139)
{
    float3 light = float3(0.0);
    for (int i = 0; i < _139.numDirectionalLights; i++)
    {
        int param = i;
        light += (directionalLightColor(param, _139) * fast::max(_139.directionalLights[i].direction.z, 0.0));
    }
    return light * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375);
}

static inline __attribute__((always_inline))
float3 hemisphereAmbient(thread const float3& sky, thread const float& up, thread const float3& voxel, constant uniformsBlock& _139, texture3d<float> textureVoxelOcclusion, sampler textureVoxelOcclusionSmplr)
{
    float above = 0.5 + (0.5 * up);
    float3 param = voxel;
    float3 param_1 = voxel;
    float scale = voxelExposure(param, textureVoxelOcclusion, textureVoxelOcclusionSmplr) * (1.0 - (voxelOcclusion(param_1, textureVoxelOcclusion, textureVoxelOcclusionSmplr) * _139.ambientOcclusion));
    float3 param_2 = (powr(float3(2.0) + sky, float3(2.0)) * float3(_139.ambient)) * scale;
    float3 skyLight = toLinear(param_2);
    float3 param_3 = float3(scale);
    float3 ground = groundLight(_139) * toLinear(param_3);
    return (skyLight * mix(0.5, 1.0, above)) + (ground * (1.0 - above));
}

static inline __attribute__((always_inline))
float sampleCloudShadow(thread const float3& position, thread const float& strength, constant uniformsBlock& _139, texture2d<float> textureCloudShadows, sampler textureCloudShadowsSmplr)
{
    float2 plane = position.xy + (_139.cloudShadowProjection.xy * (_139.cloudShadowProjection.z - position.z));
    float lit = textureCloudShadows.sample(textureCloudShadowsSmplr, ((plane - _139.cloudShadowMap.xy) * _139.cloudShadowMap.zw), level(0.0)).x;
    float beneath = fast::clamp(1.0 - ((position.z - _139.cloudShadowProjection.z) * _139.cloudShadowProjection.w), 0.0, 1.0);
    return mix(1.0, lit, strength * beneath);
}

static inline __attribute__((always_inline))
bool directionalShadowCascade(thread const int& index, thread const int& c, thread const float3& position, thread const float3& normal, thread const float2& size, thread float3& coord, thread float& edge, constant uniformsBlock& _139)
{
    float texel = _139.directionalLights[index].texels[c / 4][spvSMod(c, 4)];
    float4 clip = _139.directionalLights[index].shadows[c] * float4(position + (normal * texel), 1.0);
    coord = float3((clip.x * 0.5) + 0.5, 0.5 - (clip.y * 0.5), clip.z);
    edge = fast::min(fast::min(coord.x, coord.y), fast::min(1.0 - coord.x, 1.0 - coord.y)) - (size.x * 2.0);
    return edge >= 0.0;
}

static inline __attribute__((always_inline))
float sampleDirectionalCascade(thread const int& index, thread const int& c, thread const float3& coord, thread const float2& size, constant uniformsBlock& _139, depth2d_array<float> textureDirectionalShadows, sampler textureDirectionalShadowsSmplr)
{
    float layer = float(_139.directionalLights[index].layer + c);
    float lit = 0.0;
    for (int x = -1; x <= 1; x++)
    {
        for (int y = -1; y <= 1; y++)
        {
            float4 _551 = float4(coord.xy + (float2(float(x), float(y)) * size), layer, coord.z);
            lit += textureDirectionalShadows.sample_compare(textureDirectionalShadowsSmplr, _551.xy, uint(rint(_551.z)), _551.w);
        }
    }
    return lit / 9.0;
}

static inline __attribute__((always_inline))
float sampleDirectionalCascadeFaded(thread const int& index, thread const int& c, thread const float3& coord, thread const float& edge, thread const float2& size, constant uniformsBlock& _139, depth2d_array<float> textureDirectionalShadows, sampler textureDirectionalShadowsSmplr)
{
    int param = index;
    int param_1 = c;
    float3 param_2 = coord;
    float2 param_3 = size;
    float lit = sampleDirectionalCascade(param, param_1, param_2, param_3, _139, textureDirectionalShadows, textureDirectionalShadowsSmplr);
    float fade = _139.directionalLights[index].fade;
    if (((c + 1) == _139.directionalLights[index].cascades) && (fade > 0.0))
    {
        lit = mix(1.0, lit, fast::clamp(edge / fade, 0.0, 1.0));
    }
    return lit;
}

static inline __attribute__((always_inline))
float sampleDirectionalShadow(thread const int& index, thread const float3& position, thread const float3& normal, constant uniformsBlock& _139, depth2d_array<float> textureDirectionalShadows, sampler textureDirectionalShadowsSmplr)
{
    int cascades = _139.directionalLights[index].cascades;
    if (cascades == 0)
    {
        return 1.0;
    }
    float2 size = float2(1.0) / float2(int3(textureDirectionalShadows.get_width(), textureDirectionalShadows.get_height(), textureDirectionalShadows.get_array_size()).xy);
    float3 param_5;
    float param_6;
    float3 param_17;
    float param_18;
    for (int c = 0; c < cascades; c++)
    {
        int param = index;
        int param_1 = c;
        float3 param_2 = position;
        float3 param_3 = normal;
        float2 param_4 = size;
        bool _640 = directionalShadowCascade(param, param_1, param_2, param_3, param_4, param_5, param_6, _139);
        float3 coord = param_5;
        float edge = param_6;
        if (!_640)
        {
            continue;
        }
        int param_7 = index;
        int param_8 = c;
        float3 param_9 = coord;
        float param_10 = edge;
        float2 param_11 = size;
        float lit = sampleDirectionalCascadeFaded(param_7, param_8, param_9, param_10, param_11, _139, textureDirectionalShadows, textureDirectionalShadowsSmplr);
        float blend = edge / 0.100000001490116119384765625;
        bool _664 = blend < 1.0;
        bool _671;
        if (_664)
        {
            _671 = (c + 1) < cascades;
        }
        else
        {
            _671 = _664;
        }
        if (_671)
        {
            int param_12 = index;
            int param_13 = c + 1;
            float3 param_14 = position;
            float3 param_15 = normal;
            float2 param_16 = size;
            bool _689 = directionalShadowCascade(param_12, param_13, param_14, param_15, param_16, param_17, param_18, _139);
            float3 next = param_17;
            float nextEdge = param_18;
            if (_689)
            {
                int param_19 = index;
                int param_20 = c + 1;
                float3 param_21 = next;
                float param_22 = nextEdge;
                float2 param_23 = size;
                lit = mix(sampleDirectionalCascadeFaded(param_19, param_20, param_21, param_22, param_23, _139, textureDirectionalShadows, textureDirectionalShadowsSmplr), lit, blend);
            }
            else
            {
                if (_139.directionalLights[index].fade > 0.0)
                {
                    lit = mix(1.0, lit, blend);
                }
            }
        }
        return lit;
    }
    return 1.0;
}

static inline __attribute__((always_inline))
float3 decalDirectionalLight(thread const float3& normal, constant uniformsBlock& _139, texture2d<float> textureCloudShadows, sampler textureCloudShadowsSmplr, depth2d_array<float> textureDirectionalShadows, sampler textureDirectionalShadowsSmplr, thread float3& inModelPosition)
{
    float3 light = float3(0.0);
    for (int i = 0; i < _139.numDirectionalLights; i++)
    {
        float lambert = fast::max(0.0, dot(_139.directionalLights[i].direction.xyz, normal));
        if (lambert <= 0.0)
        {
            continue;
        }
        float shadow = 1.0;
        if (_139.directionalLights[i].clouds > 0.0)
        {
            float3 param = inModelPosition;
            float param_1 = _139.directionalLights[i].clouds;
            shadow = sampleCloudShadow(param, param_1, _139, textureCloudShadows, textureCloudShadowsSmplr);
            if (shadow <= 0.0)
            {
                continue;
            }
        }
        int param_2 = i;
        float3 param_3 = inModelPosition;
        float3 param_4 = normal;
        shadow *= sampleDirectionalShadow(param_2, param_3, param_4, _139, textureDirectionalShadows, textureDirectionalShadowsSmplr);
        int param_5 = i;
        light += ((directionalLightColor(param_5, _139) * lambert) * shadow);
    }
    return light;
}

static inline __attribute__((always_inline))
int3 voxelXyz(thread const float3& position, constant uniformsBlock& _139)
{
    float3 pos = position - _139.voxels.mins.xyz;
    int3 voxel = int3(floor((pos / float3(32.0)) + float3(0.001000000047497451305389404296875)));
    return clamp(voxel, int3(0), int3(_139.voxels.size.xyz) - int3(1));
}

static inline __attribute__((always_inline))
int2 voxelLightData(thread const int3& voxel, constant uniformsBlock& _139, const device voxelLightDataBlock& _209)
{
    int index = (((voxel.z * int(_139.voxels.size.y)) + voxel.y) * int(_139.voxels.size.x)) + voxel.x;
    return int2(_209.voxelLightDataElements[(index * 2) + 0], _209.voxelLightDataElements[(index * 2) + 1]);
}

static inline __attribute__((always_inline))
int voxelLightIndex(thread const int& index, const device voxelLightIndicesBlock& _228)
{
    return _228.voxelLightIndices[index];
}

static inline __attribute__((always_inline))
float3 linearLightColor(thread const Light& l, thread const float& atten, constant uniformsBlock& _139)
{
    float4 param = l.color;
    float3 param_1 = lightColor(param, _139) * atten;
    return toLinear(param_1);
}

static inline __attribute__((always_inline))
float3 decalLight(thread const Light& light, thread const float3& normal, constant uniformsBlock& _139, thread float3& inModelPosition)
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
    return linearLightColor(param, param_1, _139) * lambert;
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

fragment main0_out main0(main0_in in [[stage_in]], constant uniformsBlock& _139 [[buffer(0)]], constant decalLocalsBlock& _946 [[buffer(1)]], const device bspLightsBlock& _905 [[buffer(2)]], const device dynamicLightsBlock& _939 [[buffer(3)]], const device voxelLightDataBlock& _209 [[buffer(4)]], const device voxelLightIndicesBlock& _228 [[buffer(5)]], texture2d<float> textureDiffusemap [[texture(0)]], texture3d<float> textureVoxelOcclusion [[texture(1)]], texturecube<float> textureSky [[texture(2)]], depth2d_array<float> textureDirectionalShadows [[texture(3)]], texture2d<float> textureCloudShadows [[texture(4)]], sampler textureDiffusemapSmplr [[sampler(0)]], sampler textureVoxelOcclusionSmplr [[sampler(1)]], sampler textureSkySmplr [[sampler(2)]], sampler textureDirectionalShadowsSmplr [[sampler(3)]], sampler textureCloudShadowsSmplr [[sampler(4)]])
{
    main0_out out = {};
    float4 diffuse = textureDiffusemap.sample(textureDiffusemapSmplr, in.inTexcoord);
    float3 normal = fast::normalize(in.inModelNormal);
    float3 param = in.inModelPosition;
    float3 param_1 = textureSky.sample(textureSkySmplr, normal, level(6.0)).xyz;
    float param_2 = normal.z;
    float3 param_3 = voxelUvw(param, _139);
    float3 light = hemisphereAmbient(param_1, param_2, param_3, _139, textureVoxelOcclusion, textureVoxelOcclusionSmplr);
    float3 param_4 = normal;
    light += decalDirectionalLight(param_4, _139, textureCloudShadows, textureCloudShadowsSmplr, textureDirectionalShadows, textureDirectionalShadowsSmplr, in.inModelPosition);
    float3 param_5 = in.inModelPosition;
    int3 param_6 = voxelXyz(param_5, _139);
    int2 data = voxelLightData(param_6, _139, _209);
    Light param_8;
    for (int i = 0; i < data.y; i++)
    {
        int param_7 = data.x + i;
        int _911 = voxelLightIndex(param_7, _228);
        param_8.origin = _905.bspLights[_911].origin;
        param_8.color = _905.bspLights[_911].color;
        param_8.tile = _905.bspLights[_911].tile;
        float3 param_9 = normal;
        light += decalLight(param_8, param_9, _139, in.inModelPosition);
    }
    spvUnsafeArray<uint4, 4> param_10;
    Light param_12;
    for (int j = 0; j < _939.numDynamicLights; j++)
    {
        param_10[0] = _946.activeDynamicLights[0];
        param_10[1] = _946.activeDynamicLights[1];
        param_10[2] = _946.activeDynamicLights[2];
        param_10[3] = _946.activeDynamicLights[3];
        int param_11 = j;
        if (dynamicLightActive(param_10, param_11))
        {
            param_12.origin = _939.dynamicLights[j].origin;
            param_12.color = _939.dynamicLights[j].color;
            param_12.tile = _939.dynamicLights[j].tile;
            float3 param_13 = normal;
            light += decalLight(param_12, param_13, _139, in.inModelPosition);
        }
    }
    out.outColor = diffuse * in.inColor;
    float3 param_14 = light;
    float4 _992 = out.outColor;
    float3 _994 = _992.xyz * toGamma(param_14);
    out.outColor.x = _994.x;
    out.outColor.y = _994.y;
    out.outColor.z = _994.z;
    float4 _1002 = out.outColor;
    float3 _1011 = mix(_1002.xyz, _139.fogColor.xyz, float3(in.inFog));
    out.outColor.x = _1011.x;
    out.outColor.y = _1011.y;
    out.outColor.z = _1011.z;
    out.outColor.w *= (1.0 - in.inHorizon);
    return out;
}

