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

struct CommonVertex
{
    float3 modelPosition;
    float3 modelNormal;
    float3 position;
    float3 normal;
    float3 tangent;
    float3 bitangent;
    float2 diffusemap;
    float3 voxel;
    float4 color;
    float3 ambient;
    float3 diffuse;
    float caustics;
};

struct CommonFragment
{
    float3 viewDir;
    float viewDist;
    float texLod;
    float3 normal;
    float3 tangent;
    float3 bitangent;
    float3x3 tbn;
    float2 parallax;
    float4 diffuseSample;
    float3 normalSample;
    float4 specularSample;
    float3 ambient;
    float3 diffuse;
    float3 specular;
    float caustics;
    float2 shadowSinCos;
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

struct materialBlock
{
    float4 color;
    float2 stOrigin;
    float2 stretch;
    float2 scroll;
    float2 scale;
    float2 terrain;
    float2 warp;
    int surface;
    float alphaTest;
    float roughness;
    float hardness;
    float specularity;
    float parallax;
    int flags;
    float pulse;
    float drift;
    float rotate;
    float dirtmap;
    float lighting;
    float emissive;
    float lerp;
    float shell;
    float envmap;
    float fadeNear;
    float fadeFar;
    float neutralColor;
    float neutralAlpha;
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

struct bspLocalsBlock
{
    float4x4 model;
    uint4 activeDynamicLights[4];
    int subviewLayer;
    int subviewMirrored;
};

constant spvUnsafeArray<float2, 16> _2182 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });
constant spvUnsafeArray<float, 8> _3910 = spvUnsafeArray<float, 8>({ 0.125, 0.25, 0.375, 0.5, 0.625, 0.75, 0.875, 1.0 });

struct main0_out
{
    float4 outColor [[color(0)]];
    float outDepth [[color(1)]];
};

struct main0_in
{
    float3 vertex0_modelPosition [[user(locn0)]];
    float3 vertex0_modelNormal [[user(locn1)]];
    float3 vertex0_position [[user(locn2)]];
    float3 vertex0_normal [[user(locn3)]];
    float3 vertex0_tangent [[user(locn4)]];
    float3 vertex0_bitangent [[user(locn5)]];
    float2 vertex0_diffusemap [[user(locn6)]];
    float3 vertex0_voxel [[user(locn7)]];
    float4 vertex0_color [[user(locn8)]];
    float3 vertex0_ambient [[user(locn9)]];
    float3 vertex0_diffuse [[user(locn10)]];
    float vertex0_caustics [[user(locn11)]];
};

static inline __attribute__((always_inline))
float linearstep(thread const float& a, thread const float& b, thread const float& t)
{
    return fast::clamp((t - a) / (b - a), 0.0, 1.0);
}

static inline __attribute__((always_inline))
float sampleMaterialHeightmap(thread const float2& texcoord, thread const float& lod, texture2d_array<float> textureMaterial, sampler textureMaterialSmplr)
{
    float3 _1045 = float3(texcoord, 1.0);
    return textureMaterial.sample(textureMaterialSmplr, _1045.xy, uint(rint(_1045.z)), level(lod)).w;
}

static inline __attribute__((always_inline))
float sampleMaterialDisplacement(thread const float2& texcoord, thread const float& lod, texture2d_array<float> textureMaterial, sampler textureMaterialSmplr)
{
    float2 param = texcoord;
    float param_1 = lod;
    return 1.0 - sampleMaterialHeightmap(param, param_1, textureMaterial, textureMaterialSmplr);
}

static inline __attribute__((always_inline))
void parallaxOcclusionMapping(thread const CommonVertex& vertex0, thread CommonFragment& fragment0, constant uniformsBlock& _315, texture2d_array<float> textureMaterial, sampler textureMaterialSmplr, constant materialBlock& material)
{
    fragment0.parallax = vertex0.diffusemap;
    bool _3104 = material.parallax == 0.0;
    bool _3114;
    if (!_3104)
    {
        _3114 = fragment0.viewDist >= (_315.lightingDistance + 128.0);
    }
    else
    {
        _3114 = _3104;
    }
    if (_3114)
    {
        return;
    }
    float3 dir = fast::normalize(fragment0.viewDir * float3x3(float3(vertex0.tangent), float3(vertex0.bitangent), float3(vertex0.normal)));
    float2 offset = ((dir.xy / float2(fast::max(dir.z, 0.100000001490116119384765625))) * material.parallax) * material.parallax;
    float sweep = length(offset) / exp2(fragment0.texLod);
    float param = 0.5;
    float param_1 = 2.0;
    float param_2 = sweep;
    float fade = linearstep(param, param_1, param_2);
    if (fade <= 0.0)
    {
        return;
    }
    offset *= fade;
    sweep *= fade;
    float numSamples = fast::clamp(ceil((sweep * 2.0) * _315.parallaxSamples), 1.0, 64.0 * _315.parallaxSamples);
    float2 texel = float2(1.0) / float2(int3(textureMaterial.get_width(), textureMaterial.get_height(), textureMaterial.get_array_size()).xy);
    float2 delta = (offset * texel) / float2(numSamples);
    float layer = 1.0 / numSamples;
    float2 texcoord = vertex0.diffusemap;
    float depth = 0.0;
    float2 param_3 = texcoord;
    float param_4 = fragment0.texLod;
    float displacement = sampleMaterialDisplacement(param_3, param_4, textureMaterial, textureMaterialSmplr);
    float2 prevTexcoord = texcoord;
    float prevDepth = depth;
    float prevDisplacement = displacement;
    for (int i = 0; (i < int(numSamples)) && (depth < displacement); i++)
    {
        prevTexcoord = texcoord;
        prevDepth = depth;
        prevDisplacement = displacement;
        texcoord -= delta;
        depth += layer;
        float2 param_5 = texcoord;
        float param_6 = fragment0.texLod;
        displacement = sampleMaterialDisplacement(param_5, param_6, textureMaterial, textureMaterialSmplr);
    }
    for (int i_1 = 0; i_1 < _315.parallaxRefineSteps; i_1++)
    {
        float2 midTexcoord = (prevTexcoord + texcoord) * 0.5;
        float midDepth = (prevDepth + depth) * 0.5;
        float2 param_7 = midTexcoord;
        float param_8 = fragment0.texLod;
        float midDisplacement = sampleMaterialDisplacement(param_7, param_8, textureMaterial, textureMaterialSmplr);
        if (midDepth < midDisplacement)
        {
            prevTexcoord = midTexcoord;
            prevDepth = midDepth;
            prevDisplacement = midDisplacement;
        }
        else
        {
            texcoord = midTexcoord;
            depth = midDepth;
            displacement = midDisplacement;
        }
    }
    float above = prevDisplacement - prevDepth;
    float below = displacement - depth;
    fragment0.parallax = mix(prevTexcoord, texcoord, float2(fast::clamp(above / fast::max(above - below, 9.9999997473787516355514526367188e-06), 0.0, 1.0)));
}

static inline __attribute__((always_inline))
float4 sampleMaterialDiffuse(thread const float2& texcoord, texture2d_array<float> textureMaterial, sampler textureMaterialSmplr)
{
    float3 _927 = float3(texcoord, 0.0);
    return textureMaterial.sample(textureMaterialSmplr, _927.xy, uint(rint(_927.z)));
}

static inline __attribute__((always_inline))
int3 voxelXyz(thread const float3& position, constant uniformsBlock& _315)
{
    float3 pos = position - _315.voxels.mins.xyz;
    int3 voxel = int3(floor((pos / float3(32.0)) + float3(0.001000000047497451305389404296875)));
    return clamp(voxel, int3(0), int3(_315.voxels.size.xyz) - int3(1));
}

static inline __attribute__((always_inline))
int2 voxelLightData(thread const int3& voxel, constant uniformsBlock& _315, const device voxelLightDataBlock& _1225)
{
    int index = (((voxel.z * int(_315.voxels.size.y)) + voxel.y) * int(_315.voxels.size.x)) + voxel.x;
    return int2(_1225.voxelLightDataElements[(index * 2) + 0], _1225.voxelLightDataElements[(index * 2) + 1]);
}

static inline __attribute__((always_inline))
float3 voxelHeat(thread const float3& position, constant uniformsBlock& _315, const device voxelLightDataBlock& _1225)
{
    float3 param = position;
    int3 param_1 = voxelXyz(param, _315);
    int lights = voxelLightData(param_1, _315, _1225).y;
    if (lights < 3)
    {
        return float3(0.0, 0.20000000298023223876953125, 1.0);
    }
    else
    {
        if (lights < 6)
        {
            return float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
        }
        else
        {
            if (lights < 9)
            {
                return float3(1.0, 0.60000002384185791015625, 0.0);
            }
        }
    }
    return float3(1.0, 0.100000001490116119384765625, 0.0);
}

static inline __attribute__((always_inline))
float3 voxelHeatTint(thread const float3& position, thread const float3& diffuse, constant uniformsBlock& _315, const device voxelLightDataBlock& _1225)
{
    float3 param = position;
    return voxelHeat(param, _315, _1225) * (0.5 + dot(diffuse, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
}

static inline __attribute__((always_inline))
float3 sampleMaterialNormal(thread const float2& texcoord, thread const float3x3& tbn, texture2d_array<float> textureMaterial, sampler textureMaterialSmplr, constant materialBlock& material)
{
    float3 _936 = float3(texcoord, 1.0);
    float3 normalmap = (textureMaterial.sample(textureMaterialSmplr, _936.xy, uint(rint(_936.z))).xyz * 2.0) - float3(1.0);
    float3 roughness = float3(float2(material.roughness), 1.0);
    return fast::normalize(tbn * (normalmap * roughness));
}

static inline __attribute__((always_inline))
float saturate0(thread const float& x)
{
    return fast::clamp(x, 0.0, 1.0);
}

static inline __attribute__((always_inline))
float toksvigGloss(thread const float3& normal, thread const float& power)
{
    float param = length(normal);
    float lenRcp = 1.0 / saturate0(param);
    return 1.0 / (1.0 + (power * (lenRcp - 1.0)));
}

static inline __attribute__((always_inline))
float4 sampleMaterialSpecular(thread const float2& texcoord, texture2d_array<float> textureMaterial, sampler textureMaterialSmplr, constant materialBlock& material)
{
    float3 _966 = float3(texcoord, 2.0);
    float4 texel = textureMaterial.sample(textureMaterialSmplr, _966.xy, uint(rint(_966.z)));
    float3 _974 = texel.xyz * material.hardness;
    float4 specularmap;
    specularmap.x = _974.x;
    specularmap.y = _974.y;
    specularmap.z = _974.z;
    float3 roughness = float3(float2(material.roughness), 1.0);
    float3 _993 = float3(texcoord, 1.0);
    float3 normalmap0 = ((textureMaterial.sample(textureMaterialSmplr, _993.xy, uint(rint(_993.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * roughness;
    float3 _1006 = float3(texcoord, 1.0);
    float3 normalmap1 = ((textureMaterial.sample(textureMaterialSmplr, _1006.xy, uint(rint(_1006.z)), level(1.0)).xyz * 2.0) - float3(1.0)) * roughness;
    float power = powr(1.0 + (material.specularity * texel.w), 4.0);
    float3 param = normalmap0;
    float param_1 = power;
    float3 param_2 = normalmap1;
    float param_3 = power;
    specularmap.w = power * fast::min(toksvigGloss(param, param_1), toksvigGloss(param_2, param_3));
    return specularmap;
}

static inline __attribute__((always_inline))
float3 toLinear(thread const float3& color)
{
    return powr(fast::max(color, float3(0.0)), float3(2.2000000476837158203125));
}

static inline __attribute__((always_inline))
void sampleFragmentMaterial(thread const CommonVertex& v, thread CommonFragment& f, texture2d_array<float> textureMaterial, sampler textureMaterialSmplr, constant materialBlock& material)
{
    if ((material.flags & 131072) == 131072)
    {
        f.normalSample = fast::normalize(v.normal);
        f.specularSample = float4(f.diffuseSample.xyz, powr(1.0 + material.specularity, 4.0));
    }
    else
    {
        float2 param = f.parallax;
        float3x3 param_1 = float3x3(float3(v.tangent), float3(v.bitangent), float3(v.normal));
        f.normalSample = sampleMaterialNormal(param, param_1, textureMaterial, textureMaterialSmplr, material);
        float2 param_2 = f.parallax;
        f.specularSample = sampleMaterialSpecular(param_2, textureMaterial, textureMaterialSmplr, material);
    }
    float3 param_3 = f.specularSample.xyz;
    float3 _3002 = toLinear(param_3);
    f.specularSample.x = _3002.x;
    f.specularSample.y = _3002.y;
    f.specularSample.z = _3002.z;
}

static inline __attribute__((always_inline))
float sampleCloudShadow(thread const float3& position, thread const float& strength, constant uniformsBlock& _315, texture2d<float> textureCloudShadows, sampler textureCloudShadowsSmplr)
{
    float2 plane = position.xy + (_315.cloudShadowProjection.xy * (_315.cloudShadowProjection.z - position.z));
    float lit = textureCloudShadows.sample(textureCloudShadowsSmplr, ((plane - _315.cloudShadowMap.xy) * _315.cloudShadowMap.zw), level(0.0)).x;
    float beneath = fast::clamp(1.0 - ((position.z - _315.cloudShadowProjection.z) * _315.cloudShadowProjection.w), 0.0, 1.0);
    return mix(1.0, lit, strength * beneath);
}

static inline __attribute__((always_inline))
bool directionalShadowCascade(thread const int& index, thread const int& c, thread const float3& position, thread const float3& normal, thread const float2& size, thread float3& coord, thread float& edge, constant uniformsBlock& _315)
{
    float texel = _315.directionalLights[index].texels[c / 4][spvSMod(c, 4)];
    float4 clip = _315.directionalLights[index].shadows[c] * float4(position + (normal * texel), 1.0);
    coord = float3((clip.x * 0.5) + 0.5, 0.5 - (clip.y * 0.5), clip.z);
    edge = fast::min(fast::min(coord.x, coord.y), fast::min(1.0 - coord.x, 1.0 - coord.y)) - (size.x * 2.0);
    return edge >= 0.0;
}

static inline __attribute__((always_inline))
float sampleDirectionalCascade(thread const int& index, thread const int& c, thread const float3& coord, thread const float2& size, constant uniformsBlock& _315, depth2d_array<float> textureDirectionalShadows, sampler textureDirectionalShadowsSmplr)
{
    float layer = float(_315.directionalLights[index].layer + c);
    float lit = 0.0;
    for (int x = -1; x <= 1; x++)
    {
        for (int y = -1; y <= 1; y++)
        {
            float4 _1626 = float4(coord.xy + (float2(float(x), float(y)) * size), layer, coord.z);
            lit += textureDirectionalShadows.sample_compare(textureDirectionalShadowsSmplr, _1626.xy, uint(rint(_1626.z)), _1626.w);
        }
    }
    return lit / 9.0;
}

static inline __attribute__((always_inline))
float sampleDirectionalShadow(thread const int& index, thread const float3& position, thread const float3& normal, constant uniformsBlock& _315, depth2d_array<float> textureDirectionalShadows, sampler textureDirectionalShadowsSmplr)
{
    int cascades = _315.directionalLights[index].cascades;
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
        bool _1680 = directionalShadowCascade(param, param_1, param_2, param_3, param_4, param_5, param_6, _315);
        float3 coord = param_5;
        float edge = param_6;
        if (!_1680)
        {
            continue;
        }
        int param_7 = index;
        int param_8 = c;
        float3 param_9 = coord;
        float2 param_10 = size;
        float lit = sampleDirectionalCascade(param_7, param_8, param_9, param_10, _315, textureDirectionalShadows, textureDirectionalShadowsSmplr);
        float blend = edge / 0.100000001490116119384765625;
        bool _1701 = blend < 1.0;
        bool _1708;
        if (_1701)
        {
            _1708 = (c + 1) < cascades;
        }
        else
        {
            _1708 = _1701;
        }
        if (_1708)
        {
            int param_11 = index;
            int param_12 = c + 1;
            float3 param_13 = position;
            float3 param_14 = normal;
            float2 param_15 = size;
            bool _1726 = directionalShadowCascade(param_11, param_12, param_13, param_14, param_15, param_16, param_17, _315);
            float3 next = param_16;
            float nextEdge = param_17;
            if (_1726)
            {
                int param_18 = index;
                int param_19 = c + 1;
                float3 param_20 = next;
                float2 param_21 = size;
                lit = mix(sampleDirectionalCascade(param_18, param_19, param_20, param_21, _315, textureDirectionalShadows, textureDirectionalShadowsSmplr), lit, blend);
            }
        }
        return lit;
    }
    return 1.0;
}

static inline __attribute__((always_inline))
float3 lightColor(thread const float4& light, constant uniformsBlock& _315)
{
    float3 color = (light.xyz * light.w) * _315.modulate;
    return mix(float3(dot(color, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), color, float3(_315.saturation));
}

static inline __attribute__((always_inline))
float3 directionalLightColor(thread const int& i, constant uniformsBlock& _315)
{
    float4 param = _315.directionalLights[i].color;
    float3 param_1 = lightColor(param, _315);
    return toLinear(param_1);
}

static inline __attribute__((always_inline))
float blinn(thread const float3& lightDir, thread const CommonFragment& f)
{
    return powr(fast::max(0.0, dot(fast::normalize(lightDir + f.viewDir), f.normalSample)), f.specularSample.w);
}

static inline __attribute__((always_inline))
float3 blinnPhong(thread const float3& lightColor_1, thread const float3& lightDir, thread const CommonFragment& f)
{
    float3 param = lightDir;
    CommonFragment param_1 = f;
    return (lightColor_1 * f.specularSample.xyz) * blinn(param, param_1);
}

static inline __attribute__((always_inline))
void fragmentDirectionalLighting(thread const CommonVertex& v, thread CommonFragment& f, constant uniformsBlock& _315, constant materialBlock& material, texture2d<float> textureCloudShadows, sampler textureCloudShadowsSmplr, depth2d_array<float> textureDirectionalShadows, sampler textureDirectionalShadowsSmplr)
{
    bool isBlend = (material.surface & 112) != int(0u);
    bool isLiquid = (material.surface & 8) != int(0u);
    bool isStage = material.flags != 0;
    float _2865;
    for (int i = 0; i < _315.numDirectionalLights; i++)
    {
        float3 dir = fast::normalize(_315.view * float4(_315.directionalLights[i].direction.xyz, 0.0)).xyz;
        float lambert = dot(dir, f.normalSample);
        if ((isBlend || isLiquid) || isStage)
        {
            _2865 = abs(lambert);
        }
        else
        {
            _2865 = fast::max(0.0, lambert);
        }
        lambert = _2865;
        if (lambert <= 0.0)
        {
            continue;
        }
        float shadow = 1.0;
        if (_315.directionalLights[i].clouds > 0.0)
        {
            float3 param = v.modelPosition;
            float param_1 = _315.directionalLights[i].clouds;
            shadow = sampleCloudShadow(param, param_1, _315, textureCloudShadows, textureCloudShadowsSmplr);
            if (shadow <= 0.0)
            {
                continue;
            }
        }
        int param_2 = i;
        float3 param_3 = v.modelPosition;
        float3 param_4 = fast::normalize(v.modelNormal);
        shadow *= sampleDirectionalShadow(param_2, param_3, param_4, _315, textureDirectionalShadows, textureDirectionalShadowsSmplr);
        if (shadow <= 0.0)
        {
            continue;
        }
        int param_5 = i;
        float3 color = directionalLightColor(param_5, _315);
        f.diffuse += ((color * lambert) * shadow);
        float3 param_6 = color * shadow;
        float3 param_7 = dir;
        CommonFragment param_8 = f;
        f.specular += blinnPhong(param_6, param_7, param_8);
    }
}

static inline __attribute__((always_inline))
float randomAngle(thread const float3& seed)
{
    return fract(sin(dot(seed, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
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
float3 groundLight(constant uniformsBlock& _315)
{
    float3 light = float3(0.0);
    for (int i = 0; i < _315.numDirectionalLights; i++)
    {
        int param = i;
        light += (directionalLightColor(param, _315) * fast::max(_315.directionalLights[i].direction.z, 0.0));
    }
    return light * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375);
}

static inline __attribute__((always_inline))
float3 hemisphereAmbient(thread const float3& sky, thread const float& up, thread const float3& voxel, constant uniformsBlock& _315, texture3d<float> textureVoxelOcclusion, sampler textureVoxelOcclusionSmplr)
{
    float above = 0.5 + (0.5 * up);
    float3 param = voxel;
    float3 param_1 = voxel;
    float scale = voxelExposure(param, textureVoxelOcclusion, textureVoxelOcclusionSmplr) * (1.0 - (voxelOcclusion(param_1, textureVoxelOcclusion, textureVoxelOcclusionSmplr) * _315.ambientOcclusion));
    float3 param_2 = (powr(float3(2.0) + sky, float3(2.0)) * float3(_315.ambient)) * scale;
    float3 skyLight = toLinear(param_2);
    float3 param_3 = float3(scale);
    float3 ground = groundLight(_315) * toLinear(param_3);
    return (skyLight * mix(0.5, 1.0, above)) + (ground * (1.0 - above));
}

static inline __attribute__((always_inline))
float3 ambientLight(thread const CommonVertex& v, constant uniformsBlock& _315, texturecube<float> textureSky, sampler textureSkySmplr, texture3d<float> textureVoxelOcclusion, sampler textureVoxelOcclusionSmplr)
{
    float3 normal = fast::normalize(v.modelNormal);
    float3 param = textureSky.sample(textureSkySmplr, normal, level(6.0)).xyz;
    float param_1 = normal.z;
    float3 param_2 = v.voxel;
    return hemisphereAmbient(param, param_1, param_2, _315, textureVoxelOcclusion, textureVoxelOcclusionSmplr);
}

static inline __attribute__((always_inline))
int voxelLightIndex(thread const int& index, const device voxelLightIndicesBlock& _1242)
{
    return _1242.voxelLightIndices[index];
}

static inline __attribute__((always_inline))
float3 linearLightColor(thread const Light& l, thread const float& atten, constant uniformsBlock& _315)
{
    float4 param = l.color;
    float3 param_1 = lightColor(param, _315) * atten;
    return toLinear(param_1);
}

static inline __attribute__((always_inline))
void cubemapFaceUv(thread const float3& dir, thread int& face, thread float2& faceUv, thread float& ma)
{
    float3 ad = abs(dir);
    bool _1786 = ad.x >= ad.y;
    bool _1794;
    if (_1786)
    {
        _1794 = ad.x >= ad.z;
    }
    else
    {
        _1794 = _1786;
    }
    float sc;
    float tc;
    if (_1794)
    {
        ma = ad.x;
        if (dir.x > 0.0)
        {
            face = 0;
            sc = -dir.z;
            tc = -dir.y;
        }
        else
        {
            face = 1;
            sc = dir.z;
            tc = -dir.y;
        }
    }
    else
    {
        bool _1823 = ad.y >= ad.x;
        bool _1831;
        if (_1823)
        {
            _1831 = ad.y >= ad.z;
        }
        else
        {
            _1831 = _1823;
        }
        if (_1831)
        {
            ma = ad.y;
            if (dir.y > 0.0)
            {
                face = 2;
                sc = dir.x;
                tc = dir.z;
            }
            else
            {
                face = 3;
                sc = dir.x;
                tc = -dir.z;
            }
        }
        else
        {
            ma = ad.z;
            if (dir.z > 0.0)
            {
                face = 4;
                sc = dir.x;
                tc = -dir.y;
            }
            else
            {
                face = 5;
                sc = -dir.x;
                tc = -dir.y;
            }
        }
    }
    faceUv = (float2(sc, tc) / float2(2.0 * ma)) + float2(0.5);
}

static inline __attribute__((always_inline))
void cubemapFaceAxes(thread const int& face, thread float3& sAxis, thread float3& tAxis)
{
    if (face == 0)
    {
        sAxis = float3(0.0, 0.0, -1.0);
        tAxis = float3(0.0, -1.0, 0.0);
    }
    else
    {
        if (face == 1)
        {
            sAxis = float3(0.0, 0.0, 1.0);
            tAxis = float3(0.0, -1.0, 0.0);
        }
        else
        {
            if (face == 2)
            {
                sAxis = float3(1.0, 0.0, 0.0);
                tAxis = float3(0.0, 0.0, 1.0);
            }
            else
            {
                if (face == 3)
                {
                    sAxis = float3(1.0, 0.0, 0.0);
                    tAxis = float3(0.0, 0.0, -1.0);
                }
                else
                {
                    if (face == 4)
                    {
                        sAxis = float3(1.0, 0.0, 0.0);
                        tAxis = float3(0.0, -1.0, 0.0);
                    }
                    else
                    {
                        sAxis = float3(-1.0, 0.0, 0.0);
                        tAxis = float3(0.0, -1.0, 0.0);
                    }
                }
            }
        }
    }
}

static inline __attribute__((always_inline))
float sampleShadowFace(thread const int& face, thread const float3& uvw, depth2d<float> textureShadowAtlas0, sampler textureShadowAtlas0Smplr, depth2d<float> textureShadowAtlas1, sampler textureShadowAtlas1Smplr, depth2d<float> textureShadowAtlas2, sampler textureShadowAtlas2Smplr, depth2d<float> textureShadowAtlas3, sampler textureShadowAtlas3Smplr, depth2d<float> textureShadowAtlas4, sampler textureShadowAtlas4Smplr, depth2d<float> textureShadowAtlas5, sampler textureShadowAtlas5Smplr)
{
    if (face == 0)
    {
        return textureShadowAtlas0.sample_compare(textureShadowAtlas0Smplr, uvw.xy, uvw.z);
    }
    else
    {
        if (face == 1)
        {
            return textureShadowAtlas1.sample_compare(textureShadowAtlas1Smplr, uvw.xy, uvw.z);
        }
        else
        {
            if (face == 2)
            {
                return textureShadowAtlas2.sample_compare(textureShadowAtlas2Smplr, uvw.xy, uvw.z);
            }
            else
            {
                if (face == 3)
                {
                    return textureShadowAtlas3.sample_compare(textureShadowAtlas3Smplr, uvw.xy, uvw.z);
                }
                else
                {
                    if (face == 4)
                    {
                        return textureShadowAtlas4.sample_compare(textureShadowAtlas4Smplr, uvw.xy, uvw.z);
                    }
                    else
                    {
                        return textureShadowAtlas5.sample_compare(textureShadowAtlas5Smplr, uvw.xy, uvw.z);
                    }
                }
            }
        }
    }
}

static inline __attribute__((always_inline))
float sampleShadowAtlas(thread const Light& light, thread const CommonVertex& v, thread const CommonFragment& f, thread const float& atten, constant uniformsBlock& _315, depth2d<float> textureShadowAtlas0, sampler textureShadowAtlas0Smplr, depth2d<float> textureShadowAtlas1, sampler textureShadowAtlas1Smplr, depth2d<float> textureShadowAtlas2, sampler textureShadowAtlas2Smplr, depth2d<float> textureShadowAtlas3, sampler textureShadowAtlas3Smplr, depth2d<float> textureShadowAtlas4, sampler textureShadowAtlas4Smplr, depth2d<float> textureShadowAtlas5, sampler textureShadowAtlas5Smplr)
{
    if (light.tile.x < 0.0)
    {
        return 1.0;
    }
    float2 texSize = float2(int2(textureShadowAtlas0.get_width(), textureShadowAtlas0.get_height()));
    float tilePx = texSize.x / 32.0;
    float2 tileOrigin = light.tile / texSize;
    float tileUv = tilePx / texSize.x;
    float3 lightToFrag = v.modelPosition - light.origin.xyz;
    float distToLight = length(lightToFrag);
    float lightSize = light.origin.w * 3.0;
    float filterRadius = (lightSize * (distToLight / light.origin.w)) * 0.004999999888241291046142578125;
    float nDotL = fast::max(dot(v.modelNormal, fast::normalize(-lightToFrag)), 0.0);
    float3 offsetPosition = v.modelPosition + ((v.modelNormal * filterRadius) * (1.0 - nDotL));
    lightToFrag = offsetPosition - light.origin.xyz;
    distToLight = length(lightToFrag);
    float currentDepth = distToLight / light.origin.w;
    float3 param = lightToFrag;
    int param_1;
    float2 param_2;
    float param_3;
    cubemapFaceUv(param, param_1, param_2, param_3);
    int face = param_1;
    float2 fuv = param_2;
    float ma = param_3;
    int param_4 = face;
    float3 param_5;
    float3 param_6;
    cubemapFaceAxes(param_4, param_5, param_6);
    float3 sAxis = param_5;
    float3 tAxis = param_6;
    float2 halfTexel = float2(0.5) / texSize;
    float2 tileMin = tileOrigin + halfTexel;
    float2 tileMax = (tileOrigin + float2(tileUv)) - halfTexel;
    float importance = atten * fast::clamp(1.0 - (f.viewDist / 2048.0), 0.0, 1.0);
    int _2104;
    if (importance > 0.300000011920928955078125)
    {
        _2104 = 1;
    }
    else
    {
        _2104 = (importance > 0.100000001490116119384765625) ? 2 : 4;
    }
    int numSamples = max(1, (_315.shadowSamples / _2104));
    float s = f.shadowSinCos.x;
    float c = f.shadowSinCos.y;
    float shadow = 0.0;
    int param_8;
    float2 param_9;
    float param_10;
    for (int i = 0; i < numSamples; i++)
    {
        float2 rotated = float2((c * _2182[i].x) - (s * _2182[i].y), (s * _2182[i].x) + (c * _2182[i].y));
        float3 sampleDir = lightToFrag + (((sAxis * rotated.x) - (tAxis * rotated.y)) * filterRadius);
        float3 param_7 = sampleDir;
        cubemapFaceUv(param_7, param_8, param_9, param_10);
        int sampleFace = param_8;
        float2 sampleFuv = param_9;
        float sampleMa = param_10;
        sampleFuv.y = 1.0 - sampleFuv.y;
        float2 atlasUv = tileOrigin + (sampleFuv * float2(tileUv));
        atlasUv = fast::clamp(atlasUv, tileMin, tileMax);
        int param_11 = sampleFace;
        float3 param_12 = float3(atlasUv, currentDepth);
        shadow += sampleShadowFace(param_11, param_12, textureShadowAtlas0, textureShadowAtlas0Smplr, textureShadowAtlas1, textureShadowAtlas1Smplr, textureShadowAtlas2, textureShadowAtlas2Smplr, textureShadowAtlas3, textureShadowAtlas3Smplr, textureShadowAtlas4, textureShadowAtlas4Smplr, textureShadowAtlas5, textureShadowAtlas5Smplr);
    }
    return shadow / float(numSamples);
}

static inline __attribute__((always_inline))
float parallaxSelfShadow(thread const float3& lightDir, thread const CommonVertex& v, thread const CommonFragment& f, constant uniformsBlock& _315, texture2d_array<float> textureMaterial, sampler textureMaterialSmplr, constant materialBlock& material)
{
    float3 dir = fast::normalize(float3(dot(lightDir, v.tangent), dot(lightDir, v.bitangent), dot(lightDir, v.normal)));
    float2 offset = ((dir.xy / float2(fast::max(dir.z, 0.100000001490116119384765625))) * material.parallax) * material.parallax;
    float sweep = length(offset) / exp2(f.texLod);
    float param = 0.5;
    float param_1 = 2.0;
    float param_2 = sweep;
    float fade = linearstep(param, param_1, param_2);
    if (fade <= 0.0)
    {
        return 1.0;
    }
    float2 param_3 = f.parallax;
    float param_4 = f.texLod;
    float height = sampleMaterialHeightmap(param_3, param_4, textureMaterial, textureMaterialSmplr);
    float rise = 1.0 - height;
    offset *= (fade * rise);
    sweep *= (fade * rise);
    float numSamples = fast::clamp(ceil((sweep * 2.0) * _315.parallaxShadowSamples), 1.0, 16.0 * _315.parallaxShadowSamples);
    float2 texel = float2(1.0) / float2(int3(textureMaterial.get_width(), textureMaterial.get_height(), textureMaterial.get_array_size()).xy);
    float3 delta = float3(offset * texel, rise) / float3(numSamples);
    float3 texcoord = float3(f.parallax, height);
    float occlusion = 0.0;
    int i = 0;
    for (;;)
    {
        bool _2521 = i < int(numSamples);
        bool _2527;
        if (_2521)
        {
            _2527 = (occlusion * 32.0) < 1.0;
        }
        else
        {
            _2527 = _2521;
        }
        if (_2527)
        {
            texcoord += delta;
            float2 param_5 = texcoord.xy;
            float param_6 = f.texLod;
            occlusion = fast::max(occlusion, sampleMaterialHeightmap(param_5, param_6, textureMaterial, textureMaterialSmplr) - texcoord.z);
            i++;
            continue;
        }
        else
        {
            break;
        }
    }
    return fast::clamp(1.0 - (occlusion * 32.0), 0.0, 1.0);
}

static inline __attribute__((always_inline))
void fragmentLight(thread const CommonVertex& v, thread CommonFragment& f, thread const Light& light, constant uniformsBlock& _315, texture2d_array<float> textureMaterial, sampler textureMaterialSmplr, constant materialBlock& material, depth2d<float> textureShadowAtlas0, sampler textureShadowAtlas0Smplr, depth2d<float> textureShadowAtlas1, sampler textureShadowAtlas1Smplr, depth2d<float> textureShadowAtlas2, sampler textureShadowAtlas2Smplr, depth2d<float> textureShadowAtlas3, sampler textureShadowAtlas3Smplr, depth2d<float> textureShadowAtlas4, sampler textureShadowAtlas4Smplr, depth2d<float> textureShadowAtlas5, sampler textureShadowAtlas5Smplr)
{
    float3 dir = light.origin.xyz - v.modelPosition;
    float dist = length(dir);
    float radius = light.origin.w;
    float atten = fast::clamp(1.0 - (dist / radius), 0.0, 1.0);
    if (atten <= 0.0)
    {
        return;
    }
    dir = fast::normalize(_315.view * float4(dir, 0.0)).xyz;
    bool isBlend = (material.surface & 112) != int(0u);
    bool isLiquid = (material.surface & 8) != int(0u);
    bool isStage = material.flags != 0;
    float lambert = dot(dir, f.normalSample);
    float _2611;
    if ((isBlend || isLiquid) || isStage)
    {
        _2611 = abs(lambert);
    }
    else
    {
        _2611 = fast::max(0.0, lambert);
    }
    lambert = _2611;
    if ((atten * lambert) <= 0.0)
    {
        return;
    }
    Light param = light;
    float param_1 = atten;
    float3 color = linearLightColor(param, param_1, _315);
    Light param_2 = light;
    CommonVertex param_3 = v;
    CommonFragment param_4 = f;
    float param_5 = atten;
    float shadow = sampleShadowAtlas(param_2, param_3, param_4, param_5, _315, textureShadowAtlas0, textureShadowAtlas0Smplr, textureShadowAtlas1, textureShadowAtlas1Smplr, textureShadowAtlas2, textureShadowAtlas2Smplr, textureShadowAtlas3, textureShadowAtlas3Smplr, textureShadowAtlas4, textureShadowAtlas4Smplr, textureShadowAtlas5, textureShadowAtlas5Smplr);
    if (shadow <= 0.0)
    {
        return;
    }
    bool _2649 = !isStage;
    bool _2656;
    if (_2649)
    {
        _2656 = _315.parallaxShadow != 0;
    }
    else
    {
        _2656 = _2649;
    }
    if (_2656)
    {
        float3 param_6 = dir;
        CommonVertex param_7 = v;
        CommonFragment param_8 = f;
        shadow *= parallaxSelfShadow(param_6, param_7, param_8, _315, textureMaterial, textureMaterialSmplr, material);
        if (shadow <= 0.0)
        {
            return;
        }
    }
    f.diffuse += ((color * lambert) * shadow);
    float3 param_9 = color * shadow;
    float3 param_10 = dir;
    CommonFragment param_11 = f;
    f.specular += blinnPhong(param_9, param_10, param_11);
}

static inline __attribute__((always_inline))
bool dynamicLightActive(thread const spvUnsafeArray<uint4, 4>& mask, thread const int& j)
{
    return (mask[j >> 7][(j >> 5) & 3] & (1u << uint(j & 31))) != 0u;
}

static inline __attribute__((always_inline))
float3 voxelCaustics(thread const float3& texcoord, constant uniformsBlock& _315, texture3d<float> textureVoxelCaustics, sampler textureVoxelCausticsSmplr)
{
    float3 encoded = textureVoxelCaustics.sample(textureVoxelCausticsSmplr, texcoord).xyz;
    return ((encoded * 2.0) - float3(1.0)) * _315.caustics;
}

static inline __attribute__((always_inline))
float3 hash33(thread float3& p)
{
    p = fract(p * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
    p += float3(dot(p, p.yxz + float3(19.1900005340576171875)));
    return float3(-1.0) + (fract(float3((p.x + p.y) * p.z, (p.x + p.z) * p.y, (p.y + p.z) * p.x)) * 2.0);
}

static inline __attribute__((always_inline))
float noise3d(thread const float3& p)
{
    float3 pi = floor(p);
    float3 pf = p - pi;
    float3 w = (pf * pf) * (float3(3.0) - (pf * 2.0));
    float3 param = pi + float3(0.0);
    float3 _788 = hash33(param);
    float3 param_1 = pi + float3(1.0, 0.0, 0.0);
    float3 _796 = hash33(param_1);
    float3 param_2 = pi + float3(0.0, 0.0, 1.0);
    float3 _807 = hash33(param_2);
    float3 param_3 = pi + float3(1.0, 0.0, 1.0);
    float3 _815 = hash33(param_3);
    float3 param_4 = pi + float3(0.0, 1.0, 0.0);
    float3 _829 = hash33(param_4);
    float3 param_5 = pi + float3(1.0, 1.0, 0.0);
    float3 _837 = hash33(param_5);
    float3 param_6 = pi + float3(0.0, 1.0, 1.0);
    float3 _848 = hash33(param_6);
    float3 param_7 = pi + float3(1.0);
    float3 _856 = hash33(param_7);
    return mix(mix(mix(dot(pf - float3(0.0), _788), dot(pf - float3(1.0, 0.0, 0.0), _796), w.x), mix(dot(pf - float3(0.0, 0.0, 1.0), _807), dot(pf - float3(1.0, 0.0, 1.0), _815), w.x), w.z), mix(mix(dot(pf - float3(0.0, 1.0, 0.0), _829), dot(pf - float3(1.0, 1.0, 0.0), _837), w.x), mix(dot(pf - float3(0.0, 1.0, 1.0), _848), dot(pf - float3(1.0), _856), w.x), w.z), w.y);
}

static inline __attribute__((always_inline))
void fragmentCaustics(thread const CommonVertex& v, thread CommonFragment& f, constant uniformsBlock& _315, texture3d<float> textureVoxelCaustics, sampler textureVoxelCausticsSmplr)
{
    float3 param = v.voxel;
    float3 causticsSample = voxelCaustics(param, _315, textureVoxelCaustics, textureVoxelCausticsSmplr);
    float causticsStrength = length(causticsSample);
    if (causticsStrength == 0.0)
    {
        return;
    }
    float3 causticsDir = fast::normalize(float3x3(_315.view[0].xyz, _315.view[1].xyz, _315.view[2].xyz) * causticsSample);
    float facing = dot(v.normal, causticsDir);
    float backface = (facing < (-0.25)) ? 0.25 : 1.0;
    f.caustics = causticsStrength * backface;
    if (f.caustics == 0.0)
    {
        return;
    }
    float3 param_1 = (v.modelPosition * 0.0500000007450580596923828125) + float3((float(_315.ticks) / 1000.0) * 0.5);
    float _noise = noise3d(param_1);
    float thickness = 0.0199999995529651641845703125;
    float glow = 5.0;
    _noise = fast::clamp(powr((1.0 - abs(_noise)) + thickness, glow), 0.0, 1.0);
    float3 light = f.ambient + f.diffuse;
    f.diffuse += fast::max(float3(0.0), (light * f.caustics) * _noise);
}

static inline __attribute__((always_inline))
void fragmentLighting(thread const CommonVertex& v, thread CommonFragment& f, constant uniformsBlock& _315, texturecube<float> textureSky, sampler textureSkySmplr, texture2d_array<float> textureMaterial, sampler textureMaterialSmplr, constant materialBlock& material, const device voxelLightDataBlock& _1225, const device voxelLightIndicesBlock& _1242, texture3d<float> textureVoxelCaustics, sampler textureVoxelCausticsSmplr, texture3d<float> textureVoxelOcclusion, sampler textureVoxelOcclusionSmplr, depth2d<float> textureShadowAtlas0, sampler textureShadowAtlas0Smplr, depth2d<float> textureShadowAtlas1, sampler textureShadowAtlas1Smplr, depth2d<float> textureShadowAtlas2, sampler textureShadowAtlas2Smplr, depth2d<float> textureShadowAtlas3, sampler textureShadowAtlas3Smplr, depth2d<float> textureShadowAtlas4, sampler textureShadowAtlas4Smplr, depth2d<float> textureShadowAtlas5, sampler textureShadowAtlas5Smplr, const device bspLightsBlock& _2737, const device dynamicLightsBlock& _2767, constant bspLocalsBlock& _2774)
{
    CommonVertex param = v;
    f.ambient = ambientLight(param, _315, textureSky, textureSkySmplr, textureVoxelOcclusion, textureVoxelOcclusionSmplr);
    f.diffuse = float3(0.0);
    f.specular = float3(0.0);
    if (_315.editor == 0)
    {
        float3 param_1 = v.modelPosition;
        int3 voxelCoord = voxelXyz(param_1, _315);
        int3 param_2 = voxelCoord;
        int2 data = voxelLightData(param_2, _315, _1225);
        Light param_6;
        for (int i = 0; i < data.y; i++)
        {
            int param_3 = data.x + i;
            int index = voxelLightIndex(param_3, _1242);
            CommonVertex param_4 = v;
            CommonFragment param_5 = f;
            param_6.origin = _2737.bspLights[index].origin;
            param_6.color = _2737.bspLights[index].color;
            param_6.tile = _2737.bspLights[index].tile;
            fragmentLight(param_4, param_5, param_6, _315, textureMaterial, textureMaterialSmplr, material, textureShadowAtlas0, textureShadowAtlas0Smplr, textureShadowAtlas1, textureShadowAtlas1Smplr, textureShadowAtlas2, textureShadowAtlas2Smplr, textureShadowAtlas3, textureShadowAtlas3Smplr, textureShadowAtlas4, textureShadowAtlas4Smplr, textureShadowAtlas5, textureShadowAtlas5Smplr);
            f = param_5;
        }
    }
    spvUnsafeArray<uint4, 4> param_7;
    Light param_11;
    for (int j = 0; j < _2767.numDynamicLights; j++)
    {
        param_7[0] = _2774.activeDynamicLights[0];
        param_7[1] = _2774.activeDynamicLights[1];
        param_7[2] = _2774.activeDynamicLights[2];
        param_7[3] = _2774.activeDynamicLights[3];
        int param_8 = j;
        if (dynamicLightActive(param_7, param_8))
        {
            CommonVertex param_9 = v;
            CommonFragment param_10 = f;
            param_11.origin = _2767.dynamicLights[j].origin;
            param_11.color = _2767.dynamicLights[j].color;
            param_11.tile = _2767.dynamicLights[j].tile;
            fragmentLight(param_9, param_10, param_11, _315, textureMaterial, textureMaterialSmplr, material, textureShadowAtlas0, textureShadowAtlas0Smplr, textureShadowAtlas1, textureShadowAtlas1Smplr, textureShadowAtlas2, textureShadowAtlas2Smplr, textureShadowAtlas3, textureShadowAtlas3Smplr, textureShadowAtlas4, textureShadowAtlas4Smplr, textureShadowAtlas5, textureShadowAtlas5Smplr);
            f = param_10;
        }
    }
    CommonVertex param_12 = v;
    CommonFragment param_13 = f;
    fragmentCaustics(param_12, param_13, _315, textureVoxelCaustics, textureVoxelCausticsSmplr);
    f = param_13;
}

static inline __attribute__((always_inline))
void fragmentLightingLod(thread const CommonVertex& v, thread CommonFragment& f, constant uniformsBlock& _315, texturecube<float> textureSky, sampler textureSkySmplr, texture2d_array<float> textureMaterial, sampler textureMaterialSmplr, constant materialBlock& material, const device voxelLightDataBlock& _1225, const device voxelLightIndicesBlock& _1242, texture3d<float> textureVoxelCaustics, sampler textureVoxelCausticsSmplr, texture3d<float> textureVoxelOcclusion, sampler textureVoxelOcclusionSmplr, texture2d<float> textureCloudShadows, sampler textureCloudShadowsSmplr, depth2d_array<float> textureDirectionalShadows, sampler textureDirectionalShadowsSmplr, depth2d<float> textureShadowAtlas0, sampler textureShadowAtlas0Smplr, depth2d<float> textureShadowAtlas1, sampler textureShadowAtlas1Smplr, depth2d<float> textureShadowAtlas2, sampler textureShadowAtlas2Smplr, depth2d<float> textureShadowAtlas3, sampler textureShadowAtlas3Smplr, depth2d<float> textureShadowAtlas4, sampler textureShadowAtlas4Smplr, depth2d<float> textureShadowAtlas5, sampler textureShadowAtlas5Smplr, const device bspLightsBlock& _2737, const device dynamicLightsBlock& _2767, constant bspLocalsBlock& _2774)
{
    float lightingLod = fast::clamp((f.viewDist - _315.lightingDistance) / 128.0, 0.0, 1.0);
    if (lightingLod >= 1.0)
    {
        f.ambient = v.ambient;
        f.diffuse = v.diffuse;
        f.specular = float3(0.0);
        if (_315.numDirectionalLights > 0)
        {
            CommonVertex param = v;
            CommonFragment param_1 = f;
            sampleFragmentMaterial(param, param_1, textureMaterial, textureMaterialSmplr, material);
            f = param_1;
            CommonVertex param_2 = v;
            CommonFragment param_3 = f;
            fragmentDirectionalLighting(param_2, param_3, _315, material, textureCloudShadows, textureCloudShadowsSmplr, textureDirectionalShadows, textureDirectionalShadowsSmplr);
            f = param_3;
        }
        return;
    }
    CommonVertex param_4 = v;
    CommonFragment param_5 = f;
    sampleFragmentMaterial(param_4, param_5, textureMaterial, textureMaterialSmplr, material);
    f = param_5;
    float3 param_6 = v.modelPosition;
    float angle = randomAngle(param_6);
    f.shadowSinCos = float2(sin(angle), cos(angle));
    CommonVertex param_7 = v;
    CommonFragment param_8 = f;
    fragmentLighting(param_7, param_8, _315, textureSky, textureSkySmplr, textureMaterial, textureMaterialSmplr, material, _1225, _1242, textureVoxelCaustics, textureVoxelCausticsSmplr, textureVoxelOcclusion, textureVoxelOcclusionSmplr, textureShadowAtlas0, textureShadowAtlas0Smplr, textureShadowAtlas1, textureShadowAtlas1Smplr, textureShadowAtlas2, textureShadowAtlas2Smplr, textureShadowAtlas3, textureShadowAtlas3Smplr, textureShadowAtlas4, textureShadowAtlas4Smplr, textureShadowAtlas5, textureShadowAtlas5Smplr, _2737, _2767, _2774);
    f = param_8;
    f.ambient = mix(f.ambient, v.ambient, float3(lightingLod));
    f.diffuse = mix(f.diffuse, v.diffuse, float3(lightingLod));
    f.specular *= (1.0 - lightingLod);
    CommonVertex param_9 = v;
    CommonFragment param_10 = f;
    fragmentDirectionalLighting(param_9, param_10, _315, material, textureCloudShadows, textureCloudShadowsSmplr, textureDirectionalShadows, textureDirectionalShadowsSmplr);
    f = param_10;
}

static inline __attribute__((always_inline))
float3 toGamma(thread const float3& color)
{
    return powr(fast::max(color, float3(0.0)), float3(0.4545454680919647216796875));
}

static inline __attribute__((always_inline))
float3 litColor(thread const float3& color, thread const float3& light, thread const float3& specular)
{
    float3 param = color;
    float3 param_1 = (toLinear(param) * light) + specular;
    return toGamma(param_1);
}

static inline __attribute__((always_inline))
float3 viewOrigin(constant uniformsBlock& _315)
{
    return -(transpose(float3x3(_315.view[0].xyz, _315.view[1].xyz, _315.view[2].xyz)) * _315.view[3].xyz);
}

static inline __attribute__((always_inline))
float fogDensity(thread const float& z, constant uniformsBlock& _315)
{
    return exp((-fast::max(z - _315.fogCeiling, 0.0)) / _315.fogFalloff);
}

static inline __attribute__((always_inline))
float fogColumn(thread const float& low, thread const float& high, constant uniformsBlock& _315)
{
    float beneath = fast::min(high, _315.fogCeiling) - fast::min(low, _315.fogCeiling);
    float param = fast::max(low, _315.fogCeiling);
    float param_1 = fast::max(high, _315.fogCeiling);
    float above = _315.fogFalloff * (fogDensity(param, _315) - fogDensity(param_1, _315));
    return beneath + above;
}

static inline __attribute__((always_inline))
float fogLayer(thread const float3& position, constant uniformsBlock& _315)
{
    float eye = viewOrigin(_315).z;
    float low = fast::min(eye, position.z);
    float high = fast::max(eye, position.z);
    float span = high - low;
    float _533;
    if (span > 1.0)
    {
        float param = low;
        float param_1 = high;
        _533 = fogColumn(param, param_1, _315) / span;
    }
    else
    {
        float param_2 = 0.5 * (low + high);
        _533 = fogDensity(param_2, _315);
    }
    float mean = _533;
    return mix(mean, 1.0, _315.fogAbove);
}

static inline __attribute__((always_inline))
float fogFactor(thread const float& dist, thread const float3& position, constant uniformsBlock& _315)
{
    float3 param = position;
    return (_315.fogColor.w * _315.fogOpacity) * smoothstep(_315.fogParams.x, fast::max(_315.fogParams.y, _315.fogParams.x + 1.0), dist * fogLayer(param, _315));
}

static inline __attribute__((always_inline))
float distanceFactor(thread const float3& eye, thread const float3& position, constant uniformsBlock& _315)
{
    if (_315.fogHorizon.y <= 0.0)
    {
        return 0.0;
    }
    return smoothstep(_315.fogHorizon.x, fast::max(_315.fogHorizon.y, _315.fogHorizon.x + 1.0), distance(eye, position));
}

static inline __attribute__((always_inline))
float edgeFactor(thread const float3& eye, thread const float3& position, constant uniformsBlock& _315)
{
    if (_315.fogParams.w <= 0.0)
    {
        return 0.0;
    }
    float density = 0.0;
    for (int i = 0; i < 16; i++)
    {
        float2 p = mix(eye.xy, position.xy, float2((float(i) + 0.5) / 16.0));
        float2 inside = fast::min(p - _315.fogBounds.xy, _315.fogBounds.zw - p);
        density += (1.0 - smoothstep(0.0, _315.fogParams.w, fast::min(inside.x, inside.y)));
    }
    float depth = (((6.0 * density) / 16.0) * distance(eye.xy, position.xy)) / _315.fogParams.w;
    return 1.0 - exp(-depth);
}

static inline __attribute__((always_inline))
float horizonFactor(thread const float3& position, constant uniformsBlock& _315)
{
    if (_315.fogColor.w <= 0.0)
    {
        return 0.0;
    }
    float3 eye = viewOrigin(_315);
    float3 param = eye;
    float3 param_1 = position;
    float3 param_2 = eye;
    float3 param_3 = position;
    return _315.fogColor.w * fast::max(distanceFactor(param, param_1, _315), edgeFactor(param_2, param_3, _315));
}

static inline __attribute__((always_inline))
float3 skyLight(thread const float3& color, thread const float3& dir, constant uniformsBlock& _315)
{
    float c = fast::max(dot(dir, _315.sunDirection.xyz), 0.0);
    float horizon = 1.0 - abs(dir.z);
    float c4 = ((c * c) * c) * c;
    float c64 = powr(c, 64.0);
    return (color * _315.skyTint.xyz) + (_315.sunGlow.xyz * (((c4 * horizon) * horizon) + (0.5 * c64)));
}

static inline __attribute__((always_inline))
float hazeFactor(thread const float3& dir, constant uniformsBlock& _315)
{
    if (_315.fogParams.z <= 0.0)
    {
        return 0.0;
    }
    float3 d = fast::normalize(dir);
    float layer = 1.0;
    if (d.z > 0.0)
    {
        float eye = viewOrigin(_315).z;
        float param = fast::max(eye, _315.fogCeiling);
        float column = fast::max(_315.fogCeiling - eye, 0.0) + (_315.fogFalloff * fogDensity(param, _315));
        layer = fast::clamp(column / (d.z * _315.fogParams.y), 0.0, 1.0);
    }
    layer = mix(layer, 1.0, _315.fogAbove);
    return ((_315.fogColor.w * _315.fogOpacity) * (1.0 - smoothstep(0.0, _315.fogParams.z, d.z))) * layer;
}

static inline __attribute__((always_inline))
float skyFogFactor(thread const float3& dir, constant uniformsBlock& _315)
{
    float3 param = dir;
    return fast::max(hazeFactor(param, _315), _315.fogColor.w * _315.skyTint.w);
}

static inline __attribute__((always_inline))
float3 skyColor(thread const float3& position, constant uniformsBlock& _315, texturecube<float> textureSky, sampler textureSkySmplr)
{
    float3 dir = fast::normalize(position - viewOrigin(_315));
    float3 param = textureSky.sample(textureSkySmplr, float3(-dir.x, dir.y, dir.z)).xyz;
    float3 param_1 = dir;
    float3 sky = skyLight(param, param_1, _315);
    float3 param_2 = dir;
    return mix(sky, _315.fogColor.xyz, float3(skyFogFactor(param_2, _315)));
}

static inline __attribute__((always_inline))
float4 sampleMaterialStage(thread const float2& texcoord, constant materialBlock& material, texture2d<float> textureStage, sampler textureStageSmplr, texture2d<float> textureStageNext, sampler textureStageNextSmplr)
{
    if ((material.flags & 2048) == 2048)
    {
        return mix(textureStage.sample(textureStageSmplr, texcoord), textureStageNext.sample(textureStageNextSmplr, texcoord), float4(material.lerp));
    }
    return textureStage.sample(textureStageSmplr, texcoord);
}

static inline __attribute__((always_inline))
void fogMaterialStage(thread float4& color, thread const float& viewDist, thread const float3& modelPosition, constant uniformsBlock& _315, texturecube<float> textureSky, sampler textureSkySmplr, constant materialBlock& material)
{
    float param = viewDist;
    float3 param_1 = modelPosition;
    float fog = fogFactor(param, param_1, _315);
    float3 param_2 = modelPosition;
    float horizon = horizonFactor(param_2, _315);
    float fade = 1.0;
    if ((material.flags & 16777216) == 16777216)
    {
        fade = 1.0 - smoothstep(material.fadeNear, material.fadeFar, viewDist);
    }
    if (material.neutralColor < 0.0)
    {
        if (fade < 0.5)
        {
            discard_fragment();
        }
        float4 _1128 = color;
        float3 _1135 = mix(_1128.xyz, _315.fogColor.xyz, float3(fog));
        color.x = _1135.x;
        color.y = _1135.y;
        color.z = _1135.z;
        float4 _1142 = color;
        float3 param_3 = modelPosition;
        float3 _1149 = mix(_1142.xyz, skyColor(param_3, _315, textureSky, textureSkySmplr), float3(horizon));
        color.x = _1149.x;
        color.y = _1149.y;
        color.z = _1149.z;
    }
    else
    {
        color = mix(float4(float3(material.neutralColor), material.neutralAlpha), color, float4(((1.0 - fog) * (1.0 - horizon)) * fade));
    }
}

fragment main0_out main0(main0_in in [[stage_in]], constant uniformsBlock& _315 [[buffer(0)]], constant bspLocalsBlock& _2774 [[buffer(1)]], constant materialBlock& material [[buffer(2)]], const device bspLightsBlock& _2737 [[buffer(3)]], const device dynamicLightsBlock& _2767 [[buffer(4)]], const device voxelLightDataBlock& _1225 [[buffer(5)]], const device voxelLightIndicesBlock& _1242 [[buffer(6)]], texture2d_array<float> textureMaterial [[texture(0)]], depth2d<float> textureShadowAtlas0 [[texture(1)]], depth2d<float> textureShadowAtlas1 [[texture(2)]], depth2d<float> textureShadowAtlas2 [[texture(3)]], depth2d<float> textureShadowAtlas3 [[texture(4)]], depth2d<float> textureShadowAtlas4 [[texture(5)]], depth2d<float> textureShadowAtlas5 [[texture(6)]], texture3d<float> textureVoxelCaustics [[texture(7)]], texture3d<float> textureVoxelOcclusion [[texture(8)]], texturecube<float> textureSky [[texture(9)]], texture2d<float> textureStage [[texture(10)]], texture2d<float> textureStageNext [[texture(11)]], texture2d<float> textureWarp [[texture(12)]], texture2d_array<float> textureSubviews [[texture(13)]], depth2d_array<float> textureDirectionalShadows [[texture(14)]], texture2d<float> textureCloudShadows [[texture(15)]], sampler textureMaterialSmplr [[sampler(0)]], sampler textureShadowAtlas0Smplr [[sampler(1)]], sampler textureShadowAtlas1Smplr [[sampler(2)]], sampler textureShadowAtlas2Smplr [[sampler(3)]], sampler textureShadowAtlas3Smplr [[sampler(4)]], sampler textureShadowAtlas4Smplr [[sampler(5)]], sampler textureShadowAtlas5Smplr [[sampler(6)]], sampler textureVoxelCausticsSmplr [[sampler(7)]], sampler textureVoxelOcclusionSmplr [[sampler(8)]], sampler textureSkySmplr [[sampler(9)]], sampler textureStageSmplr [[sampler(10)]], sampler textureStageNextSmplr [[sampler(11)]], sampler textureWarpSmplr [[sampler(12)]], sampler textureSubviewsSmplr [[sampler(13)]], sampler textureDirectionalShadowsSmplr [[sampler(14)]], sampler textureCloudShadowsSmplr [[sampler(15)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    CommonVertex vertex0 = {};
    vertex0.modelPosition = in.vertex0_modelPosition;
    vertex0.modelNormal = in.vertex0_modelNormal;
    vertex0.position = in.vertex0_position;
    vertex0.normal = in.vertex0_normal;
    vertex0.tangent = in.vertex0_tangent;
    vertex0.bitangent = in.vertex0_bitangent;
    vertex0.diffusemap = in.vertex0_diffusemap;
    vertex0.voxel = in.vertex0_voxel;
    vertex0.color = in.vertex0_color;
    vertex0.ambient = in.vertex0_ambient;
    vertex0.diffuse = in.vertex0_diffuse;
    vertex0.caustics = in.vertex0_caustics;
    out.outDepth = gl_FragCoord.z;
    CommonFragment fragment0;
    if (_315.wireframe != 0)
    {
        out.outColor = float4(1.0);
        return out;
    }
    bool _3338 = material.flags == 0;
    bool _3346;
    if (_3338)
    {
        _3346 = (material.surface & 24576) != 0;
    }
    else
    {
        _3346 = _3338;
    }
    bool _3353;
    if (_3346)
    {
        _3353 = (material.surface & 112) == 0;
    }
    else
    {
        _3353 = _3346;
    }
    bool _3359;
    if (_3353)
    {
        _3359 = _2774.subviewLayer >= 0;
    }
    else
    {
        _3359 = _3353;
    }
    if (_3359)
    {
        float2 st = gl_FragCoord.xy / float2(_315.viewport.zw);
        if (_2774.subviewMirrored != 0)
        {
            st.x = 1.0 - st.x;
        }
        float3 _3388 = float3(st, float(_2774.subviewLayer));
        out.outColor = float4(textureSubviews.sample(textureSubviewsSmplr, _3388.xy, uint(rint(_3388.z))).xyz, 1.0);
        return out;
    }
    fragment0.viewDir = fast::normalize(-vertex0.position);
    fragment0.viewDist = length(vertex0.position);
    float2 _3416;
    _3416.x = textureMaterial.calculate_clamped_lod(textureMaterialSmplr, vertex0.diffusemap);
    _3416.y = textureMaterial.calculate_unclamped_lod(textureMaterialSmplr, vertex0.diffusemap);
    fragment0.texLod = _3416.y;
    CommonVertex param = vertex0;
    CommonFragment param_1 = fragment0;
    parallaxOcclusionMapping(param, param_1, _315, textureMaterial, textureMaterialSmplr, material);
    fragment0 = param_1;
    if (material.flags == 0)
    {
        float2 param_2 = fragment0.parallax;
        fragment0.diffuseSample = sampleMaterialDiffuse(param_2, textureMaterial, textureMaterialSmplr);
        if ((material.surface & 1024) == 1024)
        {
            if (fragment0.diffuseSample.w < material.alphaTest)
            {
                discard_fragment();
            }
        }
        if (_315.drawVoxels == 2)
        {
            float3 param_3 = vertex0.modelPosition;
            float3 param_4 = fragment0.diffuseSample.xyz;
            float3 _3464 = voxelHeatTint(param_3, param_4, _315, _1225);
            fragment0.diffuseSample.x = _3464.x;
            fragment0.diffuseSample.y = _3464.y;
            fragment0.diffuseSample.z = _3464.z;
        }
        out.outColor = fragment0.diffuseSample;
        out.outColor *= vertex0.color;
        CommonVertex param_5 = vertex0;
        CommonFragment param_6 = fragment0;
        fragmentLightingLod(param_5, param_6, _315, textureSky, textureSkySmplr, textureMaterial, textureMaterialSmplr, material, _1225, _1242, textureVoxelCaustics, textureVoxelCausticsSmplr, textureVoxelOcclusion, textureVoxelOcclusionSmplr, textureCloudShadows, textureCloudShadowsSmplr, textureDirectionalShadows, textureDirectionalShadowsSmplr, textureShadowAtlas0, textureShadowAtlas0Smplr, textureShadowAtlas1, textureShadowAtlas1Smplr, textureShadowAtlas2, textureShadowAtlas2Smplr, textureShadowAtlas3, textureShadowAtlas3Smplr, textureShadowAtlas4, textureShadowAtlas4Smplr, textureShadowAtlas5, textureShadowAtlas5Smplr, _2737, _2767, _2774);
        fragment0 = param_6;
        float3 param_7 = out.outColor.xyz;
        float3 param_8 = fragment0.ambient + fragment0.diffuse;
        float3 param_9 = fragment0.specular;
        float3 _3495 = litColor(param_7, param_8, param_9);
        out.outColor.x = _3495.x;
        out.outColor.y = _3495.y;
        out.outColor.z = _3495.z;
        float4 _3502 = out.outColor;
        float param_10 = fragment0.viewDist;
        float3 param_11 = vertex0.modelPosition;
        float3 _3515 = mix(_3502.xyz, _315.fogColor.xyz, float3(fogFactor(param_10, param_11, _315)));
        out.outColor.x = _3515.x;
        out.outColor.y = _3515.y;
        out.outColor.z = _3515.z;
        float3 param_12 = vertex0.modelPosition;
        float horizon = horizonFactor(param_12, _315);
        if (horizon > 0.0)
        {
            float4 _3531 = out.outColor;
            float3 param_13 = vertex0.modelPosition;
            float3 _3539 = mix(_3531.xyz, skyColor(param_13, _315, textureSky, textureSkySmplr), float3(horizon));
            out.outColor.x = _3539.x;
            out.outColor.y = _3539.y;
            out.outColor.z = _3539.z;
        }
    }
    else
    {
        bool _3552 = (material.flags & 6291456) != 0;
        bool _3558;
        if (_3552)
        {
            _3558 = _2774.subviewLayer >= 0;
        }
        else
        {
            _3558 = _3552;
        }
        bool subview = _3558;
        bool _3566;
        if (subview)
        {
            _3566 = _2774.subviewMirrored != 0;
        }
        else
        {
            _3566 = subview;
        }
        bool mirrored = _3566;
        float2 _3569;
        if (subview)
        {
            _3569 = gl_FragCoord.xy / float2(_315.viewport.zw);
        }
        else
        {
            _3569 = fragment0.parallax;
        }
        float2 st_1 = _3569;
        if (mirrored)
        {
            st_1.x = 1.0 - st_1.x;
        }
        bool _3598;
        if (subview)
        {
            _3598 = (material.flags & 16384) == 16384;
        }
        else
        {
            _3598 = subview;
        }
        if (_3598)
        {
            float3 normal = fast::normalize(vertex0.normal);
            float2 param_14 = fragment0.parallax;
            float3x3 param_15 = float3x3(float3(vertex0.tangent), float3(vertex0.bitangent), float3(normal));
            float3 relief = sampleMaterialNormal(param_14, param_15, textureMaterial, textureMaterialSmplr, material);
            float2 offset = (relief - normal).xy * material.envmap;
            offset.y = -offset.y;
            if (mirrored)
            {
                offset.x = -offset.x;
            }
            st_1 += offset;
        }
        if ((material.flags & 32768) == 32768)
        {
            float2 _3660;
            if (subview)
            {
                _3660 = vertex0.diffusemap;
            }
            else
            {
                _3660 = st_1;
            }
            float2 texcoord = _3660;
            float2 offset_1 = (textureWarp.sample(textureWarpSmplr, (texcoord + float2((float(_315.ticks) * material.warp.x) * 0.00012500000593718141317367553710938))).xy - float2(0.5)) * material.warp.y;
            if (subview)
            {
                float2 dx = dfdx(vertex0.diffusemap);
                float2 dy = dfdy(vertex0.diffusemap);
                float det = (dx.x * dy.y) - (dy.x * dx.y);
                if (abs(det) > 9.9999999600419720025001879548654e-13)
                {
                    float2 pixels = float2((dy.y * offset_1.x) - (dy.x * offset_1.y), (dx.x * offset_1.y) - (dx.y * offset_1.x)) / float2(det);
                    if (mirrored)
                    {
                        pixels.x = -pixels.x;
                    }
                    st_1 += (pixels / float2(_315.viewport.zw));
                }
            }
            else
            {
                st_1 += offset_1;
            }
        }
        if (subview)
        {
            float3 _3774 = float3(st_1, float(_2774.subviewLayer));
            fragment0.diffuseSample = float4(textureSubviews.sample(textureSubviewsSmplr, _3774.xy, uint(rint(_3774.z))).xyz, 1.0);
        }
        else
        {
            float2 param_16 = st_1;
            fragment0.diffuseSample = sampleMaterialStage(param_16, material, textureStage, textureStageSmplr, textureStageNext, textureStageNextSmplr);
        }
        fragment0.diffuseSample *= vertex0.color;
        if (_315.drawVoxels == 2)
        {
            float3 param_17 = vertex0.modelPosition;
            float3 param_18 = fragment0.diffuseSample.xyz;
            float3 _3805 = voxelHeatTint(param_17, param_18, _315, _1225);
            fragment0.diffuseSample.x = _3805.x;
            fragment0.diffuseSample.y = _3805.y;
            fragment0.diffuseSample.z = _3805.z;
        }
        out.outColor = fragment0.diffuseSample;
        if ((material.flags & 65536) == 65536)
        {
            CommonVertex param_19 = vertex0;
            CommonFragment param_20 = fragment0;
            fragmentLightingLod(param_19, param_20, _315, textureSky, textureSkySmplr, textureMaterial, textureMaterialSmplr, material, _1225, _1242, textureVoxelCaustics, textureVoxelCausticsSmplr, textureVoxelOcclusion, textureVoxelOcclusionSmplr, textureCloudShadows, textureCloudShadowsSmplr, textureDirectionalShadows, textureDirectionalShadowsSmplr, textureShadowAtlas0, textureShadowAtlas0Smplr, textureShadowAtlas1, textureShadowAtlas1Smplr, textureShadowAtlas2, textureShadowAtlas2Smplr, textureShadowAtlas3, textureShadowAtlas3Smplr, textureShadowAtlas4, textureShadowAtlas4Smplr, textureShadowAtlas5, textureShadowAtlas5Smplr, _2737, _2767, _2774);
            fragment0 = param_20;
            float3 light = mix(float3(1.0), fragment0.ambient + fragment0.diffuse, float3(material.lighting));
            float3 param_21 = out.outColor.xyz;
            float3 param_22 = light;
            float3 param_23 = fragment0.specular * material.lighting;
            float3 _3848 = litColor(param_21, param_22, param_23);
            out.outColor.x = _3848.x;
            out.outColor.y = _3848.y;
            out.outColor.z = _3848.z;
        }
        if ((material.flags & 262144) == 262144)
        {
            float4 _3868 = out.outColor;
            float3 _3870 = _3868.xyz + (fragment0.diffuseSample.xyz * material.emissive);
            out.outColor.x = _3870.x;
            out.outColor.y = _3870.y;
            out.outColor.z = _3870.z;
        }
        float4 param_24 = out.outColor;
        float param_25 = fragment0.viewDist;
        float3 param_26 = vertex0.modelPosition;
        fogMaterialStage(param_24, param_25, param_26, _315, textureSky, textureSkySmplr, material);
        out.outColor = param_24;
    }
    if (_315.drawVoxels == 1)
    {
        float3 param_27 = vertex0.modelPosition;
        float3 _3895 = voxelHeat(param_27, _315, _1225);
        out.outColor.x = _3895.x;
        out.outColor.y = _3895.y;
        out.outColor.z = _3895.z;
    }
    return out;
}

