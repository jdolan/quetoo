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
    float parallaxPlane;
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
    float detailX;
    float detailY;
    float detailScale;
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

constant spvUnsafeArray<float2, 16> _3255 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });
constant spvUnsafeArray<float, 8> _5072 = spvUnsafeArray<float, 8>({ 0.125, 0.25, 0.375, 0.5, 0.625, 0.75, 0.875, 1.0 });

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
float parallaxRelief(thread const CommonFragment& f, constant uniformsBlock& _353)
{
    return 1.0 - fast::clamp((f.viewDist - _353.lightingDistance) / 512.0, 0.0, 1.0);
}

static inline __attribute__((always_inline))
float linearstep(thread const float& a, thread const float& b, thread const float& t)
{
    return fast::clamp((t - a) / (b - a), 0.0, 1.0);
}

static inline __attribute__((always_inline))
float sampleMaterialHeightmap(thread const float2& texcoord, thread const float& lod, texture2d_array<float> textureMaterial, sampler textureMaterialSmplr)
{
    float3 _1132 = float3(texcoord, 1.0);
    return textureMaterial.sample(textureMaterialSmplr, _1132.xy, uint(rint(_1132.z)), level(lod)).w;
}

static inline __attribute__((always_inline))
float sampleMaterialDisplacement(thread const float2& texcoord, thread const float& lod, texture2d_array<float> textureMaterial, sampler textureMaterialSmplr)
{
    float2 param = texcoord;
    float param_1 = lod;
    return 1.0 - sampleMaterialHeightmap(param, param_1, textureMaterial, textureMaterialSmplr);
}

static inline __attribute__((always_inline))
void parallaxOcclusionMapping(thread const CommonVertex& vertex0, thread CommonFragment& fragment0, constant uniformsBlock& _353, texture2d_array<float> textureMaterial, sampler textureMaterialSmplr, constant materialBlock& material)
{
    fragment0.parallax = vertex0.diffusemap;
    if (material.parallax == 0.0)
    {
        return;
    }
    CommonFragment param = fragment0;
    float relief = parallaxRelief(param, _353);
    if (relief <= 0.0)
    {
        return;
    }
    float3 dir = fast::normalize(fragment0.viewDir * float3x3(float3(vertex0.tangent), float3(vertex0.bitangent), float3(vertex0.normal)));
    float2 offset = ((dir.xy / float2(fast::max(dir.z, 0.100000001490116119384765625))) * material.parallax) * material.parallax;
    float sweep = length(offset) / exp2(fragment0.texLod);
    float param_1 = 0.5;
    float param_2 = 2.0;
    float param_3 = sweep;
    float fade = linearstep(param_1, param_2, param_3) * relief;
    if (fade <= 0.0)
    {
        return;
    }
    offset *= fade;
    sweep *= fade;
    float numSamples = fast::clamp(ceil((sweep * 2.0) * _353.parallaxSamples), 1.0, 64.0 * _353.parallaxSamples);
    float2 texel = float2(1.0) / float2(int3(textureMaterial.get_width(), textureMaterial.get_height(), textureMaterial.get_array_size()).xy);
    float2 delta = (offset * texel) / float2(numSamples);
    float layer = 1.0 / numSamples;
    float2 texcoord = vertex0.diffusemap + ((offset * texel) * (1.0 - material.parallaxPlane));
    float depth = 0.0;
    float2 param_4 = texcoord;
    float param_5 = fragment0.texLod;
    float displacement = sampleMaterialDisplacement(param_4, param_5, textureMaterial, textureMaterialSmplr);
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
        float2 param_6 = texcoord;
        float param_7 = fragment0.texLod;
        displacement = sampleMaterialDisplacement(param_6, param_7, textureMaterial, textureMaterialSmplr);
    }
    for (int i_1 = 0; i_1 < _353.parallaxRefineSteps; i_1++)
    {
        float2 midTexcoord = (prevTexcoord + texcoord) * 0.5;
        float midDepth = (prevDepth + depth) * 0.5;
        float2 param_8 = midTexcoord;
        float param_9 = fragment0.texLod;
        float midDisplacement = sampleMaterialDisplacement(param_8, param_9, textureMaterial, textureMaterialSmplr);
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
    float3 _1007 = float3(texcoord, 0.0);
    return textureMaterial.sample(textureMaterialSmplr, _1007.xy, uint(rint(_1007.z)));
}

static inline __attribute__((always_inline))
int3 voxelXyz(thread const float3& position, constant uniformsBlock& _353)
{
    float3 pos = position - _353.voxels.mins.xyz;
    int3 voxel = int3(floor((pos / float3(32.0)) + float3(0.001000000047497451305389404296875)));
    return clamp(voxel, int3(0), int3(_353.voxels.size.xyz) - int3(1));
}

static inline __attribute__((always_inline))
int2 voxelLightData(thread const int3& voxel, constant uniformsBlock& _353, const device voxelLightDataBlock& _2248)
{
    int index = (((voxel.z * int(_353.voxels.size.y)) + voxel.y) * int(_353.voxels.size.x)) + voxel.x;
    return int2(_2248.voxelLightDataElements[(index * 2) + 0], _2248.voxelLightDataElements[(index * 2) + 1]);
}

static inline __attribute__((always_inline))
float3 voxelHeat(thread const float3& position, constant uniformsBlock& _353, const device voxelLightDataBlock& _2248)
{
    float3 param = position;
    int3 param_1 = voxelXyz(param, _353);
    int lights = voxelLightData(param_1, _353, _2248).y;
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
float3 voxelHeatTint(thread const float3& position, thread const float3& diffuse, constant uniformsBlock& _353, const device voxelLightDataBlock& _2248)
{
    float3 param = position;
    return voxelHeat(param, _353, _2248) * (0.5 + dot(diffuse, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
}

static inline __attribute__((always_inline))
float3 sampleMaterialNormal(thread const float2& texcoord, thread const float3x3& tbn, texture2d_array<float> textureMaterial, sampler textureMaterialSmplr, constant materialBlock& material)
{
    float3 _1016 = float3(texcoord, 1.0);
    float3 normalmap = (textureMaterial.sample(textureMaterialSmplr, _1016.xy, uint(rint(_1016.z))).xyz * 2.0) - float3(1.0);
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
    float3 _1046 = float3(texcoord, 2.0);
    float4 texel = textureMaterial.sample(textureMaterialSmplr, _1046.xy, uint(rint(_1046.z)));
    float3 _1054 = texel.xyz * material.hardness;
    float4 specularmap;
    specularmap.x = _1054.x;
    specularmap.y = _1054.y;
    specularmap.z = _1054.z;
    float3 roughness = float3(float2(material.roughness), 1.0);
    float3 _1073 = float3(texcoord, 1.0);
    float3 normalmap0 = ((textureMaterial.sample(textureMaterialSmplr, _1073.xy, uint(rint(_1073.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * roughness;
    float2 _1084;
    _1084.x = textureMaterial.calculate_clamped_lod(textureMaterialSmplr, texcoord);
    _1084.y = textureMaterial.calculate_unclamped_lod(textureMaterialSmplr, texcoord);
    float lod = fast::max(1.0, _1084.x);
    float3 _1092 = float3(texcoord, 1.0);
    float3 normalmap1 = ((textureMaterial.sample(textureMaterialSmplr, _1092.xy, uint(rint(_1092.z)), level(lod)).xyz * 2.0) - float3(1.0)) * roughness;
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
    float3 _4110 = toLinear(param_3);
    f.specularSample.x = _4110.x;
    f.specularSample.y = _4110.y;
    f.specularSample.z = _4110.z;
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
float3 lightColor(thread const float4& light, constant uniformsBlock& _353)
{
    float3 color = (light.xyz * light.w) * _353.modulate;
    return mix(float3(dot(color, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), color, float3(_353.saturation));
}

static inline __attribute__((always_inline))
float3 directionalLightColor(thread const int& i, constant uniformsBlock& _353)
{
    float4 param = _353.directionalLights[i].color;
    float3 param_1 = lightColor(param, _353);
    return toLinear(param_1);
}

static inline __attribute__((always_inline))
float3 groundLight(constant uniformsBlock& _353)
{
    float3 light = float3(0.0);
    for (int i = 0; i < _353.numDirectionalLights; i++)
    {
        int param = i;
        light += (directionalLightColor(param, _353) * fast::max(_353.directionalLights[i].direction.z, 0.0));
    }
    return light * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375);
}

static inline __attribute__((always_inline))
float3 hemisphereAmbient(thread const float3& sky, thread const float& up, thread const float3& voxel, constant uniformsBlock& _353, texture3d<float> textureVoxelOcclusion, sampler textureVoxelOcclusionSmplr)
{
    float above = 0.5 + (0.5 * up);
    float3 param = voxel;
    float3 param_1 = voxel;
    float scale = voxelExposure(param, textureVoxelOcclusion, textureVoxelOcclusionSmplr) * (1.0 - (voxelOcclusion(param_1, textureVoxelOcclusion, textureVoxelOcclusionSmplr) * _353.ambientOcclusion));
    float3 param_2 = (powr(float3(2.0) + sky, float3(2.0)) * float3(_353.ambient)) * scale;
    float3 skyLight = toLinear(param_2);
    float3 param_3 = float3(scale);
    float3 ground = groundLight(_353) * toLinear(param_3);
    return (skyLight * mix(0.5, 1.0, above)) + (ground * (1.0 - above));
}

static inline __attribute__((always_inline))
float3 ambientLight(thread const CommonVertex& v, constant uniformsBlock& _353, texturecube<float> textureSky, sampler textureSkySmplr, texture3d<float> textureVoxelOcclusion, sampler textureVoxelOcclusionSmplr)
{
    float3 normal = fast::normalize(v.modelNormal);
    float3 param = textureSky.sample(textureSkySmplr, normal, level(6.0)).xyz;
    float param_1 = normal.z;
    float3 param_2 = v.voxel;
    return hemisphereAmbient(param, param_1, param_2, _353, textureVoxelOcclusion, textureVoxelOcclusionSmplr);
}

static inline __attribute__((always_inline))
int voxelLightIndex(thread const int& index, const device voxelLightIndicesBlock& _2265)
{
    return _2265.voxelLightIndices[index];
}

static inline __attribute__((always_inline))
float3 linearLightColor(thread const Light& l, thread const float& atten, constant uniformsBlock& _353)
{
    float4 param = l.color;
    float3 param_1 = lightColor(param, _353) * atten;
    return toLinear(param_1);
}

static inline __attribute__((always_inline))
void cubemapFaceUv(thread const float3& dir, thread int& face, thread float2& faceUv, thread float& ma)
{
    float3 ad = abs(dir);
    bool _2861 = ad.x >= ad.y;
    bool _2869;
    if (_2861)
    {
        _2869 = ad.x >= ad.z;
    }
    else
    {
        _2869 = _2861;
    }
    float sc;
    float tc;
    if (_2869)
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
        bool _2898 = ad.y >= ad.x;
        bool _2906;
        if (_2898)
        {
            _2906 = ad.y >= ad.z;
        }
        else
        {
            _2906 = _2898;
        }
        if (_2906)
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
float sampleShadowAtlas(thread const Light& light, thread const CommonVertex& v, thread const CommonFragment& f, thread const float& atten, constant uniformsBlock& _353, depth2d<float> textureShadowAtlas0, sampler textureShadowAtlas0Smplr, depth2d<float> textureShadowAtlas1, sampler textureShadowAtlas1Smplr, depth2d<float> textureShadowAtlas2, sampler textureShadowAtlas2Smplr, depth2d<float> textureShadowAtlas3, sampler textureShadowAtlas3Smplr, depth2d<float> textureShadowAtlas4, sampler textureShadowAtlas4Smplr, depth2d<float> textureShadowAtlas5, sampler textureShadowAtlas5Smplr)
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
    int _3178;
    if (importance > 0.300000011920928955078125)
    {
        _3178 = 1;
    }
    else
    {
        _3178 = (importance > 0.100000001490116119384765625) ? 2 : 4;
    }
    int numSamples = max(1, (_353.shadowSamples / _3178));
    float s = f.shadowSinCos.x;
    float c = f.shadowSinCos.y;
    float shadow = 0.0;
    int param_8;
    float2 param_9;
    float param_10;
    for (int i = 0; i < numSamples; i++)
    {
        float2 rotated = float2((c * _3255[i].x) - (s * _3255[i].y), (s * _3255[i].x) + (c * _3255[i].y));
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
float parallaxSelfShadow(thread const float3& lightDir, thread const CommonVertex& v, thread const CommonFragment& f, constant uniformsBlock& _353, texture2d_array<float> textureMaterial, sampler textureMaterialSmplr, constant materialBlock& material)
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
    float numSamples = fast::clamp(ceil((sweep * 2.0) * _353.parallaxShadowSamples), 1.0, 16.0 * _353.parallaxShadowSamples);
    float2 texel = float2(1.0) / float2(int3(textureMaterial.get_width(), textureMaterial.get_height(), textureMaterial.get_array_size()).xy);
    float3 delta = float3(offset * texel, rise) / float3(numSamples);
    float3 texcoord = float3(f.parallax, height);
    float occlusion = 0.0;
    int i = 0;
    for (;;)
    {
        bool _3590 = i < int(numSamples);
        bool _3596;
        if (_3590)
        {
            _3596 = (occlusion * 32.0) < 1.0;
        }
        else
        {
            _3596 = _3590;
        }
        if (_3596)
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
void fragmentLight(thread const CommonVertex& v, thread CommonFragment& f, thread const Light& light, constant uniformsBlock& _353, texture2d_array<float> textureMaterial, sampler textureMaterialSmplr, constant materialBlock& material, depth2d<float> textureShadowAtlas0, sampler textureShadowAtlas0Smplr, depth2d<float> textureShadowAtlas1, sampler textureShadowAtlas1Smplr, depth2d<float> textureShadowAtlas2, sampler textureShadowAtlas2Smplr, depth2d<float> textureShadowAtlas3, sampler textureShadowAtlas3Smplr, depth2d<float> textureShadowAtlas4, sampler textureShadowAtlas4Smplr, depth2d<float> textureShadowAtlas5, sampler textureShadowAtlas5Smplr)
{
    float3 dir = light.origin.xyz - v.modelPosition;
    float dist = length(dir);
    float radius = light.origin.w;
    float atten = fast::clamp(1.0 - (dist / radius), 0.0, 1.0);
    if (atten <= 0.0)
    {
        return;
    }
    dir = fast::normalize(_353.view * float4(dir, 0.0)).xyz;
    bool isBlend = (material.surface & 112) != int(0u);
    bool isLiquid = (material.surface & 8) != int(0u);
    bool isStage = material.flags != 0;
    float lambert = dot(dir, f.normalSample);
    float _3680;
    if ((isBlend || isLiquid) || isStage)
    {
        _3680 = abs(lambert);
    }
    else
    {
        _3680 = fast::max(0.0, lambert);
    }
    lambert = _3680;
    if ((atten * lambert) <= 0.0)
    {
        return;
    }
    Light param = light;
    float param_1 = atten;
    float3 color = linearLightColor(param, param_1, _353);
    Light param_2 = light;
    CommonVertex param_3 = v;
    CommonFragment param_4 = f;
    float param_5 = atten;
    float shadow = sampleShadowAtlas(param_2, param_3, param_4, param_5, _353, textureShadowAtlas0, textureShadowAtlas0Smplr, textureShadowAtlas1, textureShadowAtlas1Smplr, textureShadowAtlas2, textureShadowAtlas2Smplr, textureShadowAtlas3, textureShadowAtlas3Smplr, textureShadowAtlas4, textureShadowAtlas4Smplr, textureShadowAtlas5, textureShadowAtlas5Smplr);
    if (shadow <= 0.0)
    {
        return;
    }
    bool _3718 = !isStage;
    bool _3725;
    if (_3718)
    {
        _3725 = _353.parallaxShadow != 0;
    }
    else
    {
        _3725 = _3718;
    }
    if (_3725)
    {
        float3 param_6 = dir;
        CommonVertex param_7 = v;
        CommonFragment param_8 = f;
        shadow *= parallaxSelfShadow(param_6, param_7, param_8, _353, textureMaterial, textureMaterialSmplr, material);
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
float3 voxelCaustics(thread const float3& texcoord, constant uniformsBlock& _353, texture3d<float> textureVoxelCaustics, sampler textureVoxelCausticsSmplr)
{
    float3 encoded = textureVoxelCaustics.sample(textureVoxelCausticsSmplr, texcoord).xyz;
    return ((encoded * 2.0) - float3(1.0)) * _353.caustics;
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
    float3 _826 = hash33(param);
    float3 param_1 = pi + float3(1.0, 0.0, 0.0);
    float3 _834 = hash33(param_1);
    float3 param_2 = pi + float3(0.0, 0.0, 1.0);
    float3 _845 = hash33(param_2);
    float3 param_3 = pi + float3(1.0, 0.0, 1.0);
    float3 _853 = hash33(param_3);
    float3 param_4 = pi + float3(0.0, 1.0, 0.0);
    float3 _867 = hash33(param_4);
    float3 param_5 = pi + float3(1.0, 1.0, 0.0);
    float3 _875 = hash33(param_5);
    float3 param_6 = pi + float3(0.0, 1.0, 1.0);
    float3 _886 = hash33(param_6);
    float3 param_7 = pi + float3(1.0);
    float3 _894 = hash33(param_7);
    return mix(mix(mix(dot(pf - float3(0.0), _826), dot(pf - float3(1.0, 0.0, 0.0), _834), w.x), mix(dot(pf - float3(0.0, 0.0, 1.0), _845), dot(pf - float3(1.0, 0.0, 1.0), _853), w.x), w.z), mix(mix(dot(pf - float3(0.0, 1.0, 0.0), _867), dot(pf - float3(1.0, 1.0, 0.0), _875), w.x), mix(dot(pf - float3(0.0, 1.0, 1.0), _886), dot(pf - float3(1.0), _894), w.x), w.z), w.y);
}

static inline __attribute__((always_inline))
void fragmentCaustics(thread const CommonVertex& v, thread CommonFragment& f, constant uniformsBlock& _353, texture3d<float> textureVoxelCaustics, sampler textureVoxelCausticsSmplr)
{
    float3 param = v.voxel;
    float3 causticsSample = voxelCaustics(param, _353, textureVoxelCaustics, textureVoxelCausticsSmplr);
    float causticsStrength = length(causticsSample);
    if (causticsStrength == 0.0)
    {
        return;
    }
    float3 causticsDir = fast::normalize(float3x3(_353.view[0].xyz, _353.view[1].xyz, _353.view[2].xyz) * causticsSample);
    float facing = dot(v.normal, causticsDir);
    float backface = (facing < (-0.25)) ? 0.25 : 1.0;
    f.caustics = causticsStrength * backface;
    if (f.caustics == 0.0)
    {
        return;
    }
    float3 param_1 = (v.modelPosition * 0.0500000007450580596923828125) + float3((float(_353.ticks) / 1000.0) * 0.5);
    float _noise = noise3d(param_1);
    float thickness = 0.0199999995529651641845703125;
    float glow = 5.0;
    _noise = fast::clamp(powr((1.0 - abs(_noise)) + thickness, glow), 0.0, 1.0);
    float3 light = f.ambient + f.diffuse;
    f.diffuse += fast::max(float3(0.0), (light * f.caustics) * _noise);
}

static inline __attribute__((always_inline))
void fragmentLighting(thread const CommonVertex& v, thread CommonFragment& f, constant uniformsBlock& _353, texturecube<float> textureSky, sampler textureSkySmplr, texture2d_array<float> textureMaterial, sampler textureMaterialSmplr, constant materialBlock& material, const device voxelLightDataBlock& _2248, const device voxelLightIndicesBlock& _2265, texture3d<float> textureVoxelCaustics, sampler textureVoxelCausticsSmplr, texture3d<float> textureVoxelOcclusion, sampler textureVoxelOcclusionSmplr, depth2d<float> textureShadowAtlas0, sampler textureShadowAtlas0Smplr, depth2d<float> textureShadowAtlas1, sampler textureShadowAtlas1Smplr, depth2d<float> textureShadowAtlas2, sampler textureShadowAtlas2Smplr, depth2d<float> textureShadowAtlas3, sampler textureShadowAtlas3Smplr, depth2d<float> textureShadowAtlas4, sampler textureShadowAtlas4Smplr, depth2d<float> textureShadowAtlas5, sampler textureShadowAtlas5Smplr, const device bspLightsBlock& _3806, const device dynamicLightsBlock& _3836, constant bspLocalsBlock& _3843)
{
    CommonVertex param = v;
    f.ambient = ambientLight(param, _353, textureSky, textureSkySmplr, textureVoxelOcclusion, textureVoxelOcclusionSmplr);
    f.diffuse = float3(0.0);
    f.specular = float3(0.0);
    if (_353.editor == 0)
    {
        float3 param_1 = v.modelPosition;
        int3 voxelCoord = voxelXyz(param_1, _353);
        int3 param_2 = voxelCoord;
        int2 data = voxelLightData(param_2, _353, _2248);
        Light param_6;
        for (int i = 0; i < data.y; i++)
        {
            int param_3 = data.x + i;
            int index = voxelLightIndex(param_3, _2265);
            CommonVertex param_4 = v;
            CommonFragment param_5 = f;
            param_6.origin = _3806.bspLights[index].origin;
            param_6.color = _3806.bspLights[index].color;
            param_6.tile = _3806.bspLights[index].tile;
            fragmentLight(param_4, param_5, param_6, _353, textureMaterial, textureMaterialSmplr, material, textureShadowAtlas0, textureShadowAtlas0Smplr, textureShadowAtlas1, textureShadowAtlas1Smplr, textureShadowAtlas2, textureShadowAtlas2Smplr, textureShadowAtlas3, textureShadowAtlas3Smplr, textureShadowAtlas4, textureShadowAtlas4Smplr, textureShadowAtlas5, textureShadowAtlas5Smplr);
            f = param_5;
        }
    }
    spvUnsafeArray<uint4, 4> param_7;
    Light param_11;
    for (int j = 0; j < _3836.numDynamicLights; j++)
    {
        param_7[0] = _3843.activeDynamicLights[0];
        param_7[1] = _3843.activeDynamicLights[1];
        param_7[2] = _3843.activeDynamicLights[2];
        param_7[3] = _3843.activeDynamicLights[3];
        int param_8 = j;
        if (dynamicLightActive(param_7, param_8))
        {
            CommonVertex param_9 = v;
            CommonFragment param_10 = f;
            param_11.origin = _3836.dynamicLights[j].origin;
            param_11.color = _3836.dynamicLights[j].color;
            param_11.tile = _3836.dynamicLights[j].tile;
            fragmentLight(param_9, param_10, param_11, _353, textureMaterial, textureMaterialSmplr, material, textureShadowAtlas0, textureShadowAtlas0Smplr, textureShadowAtlas1, textureShadowAtlas1Smplr, textureShadowAtlas2, textureShadowAtlas2Smplr, textureShadowAtlas3, textureShadowAtlas3Smplr, textureShadowAtlas4, textureShadowAtlas4Smplr, textureShadowAtlas5, textureShadowAtlas5Smplr);
            f = param_10;
        }
    }
    CommonVertex param_12 = v;
    CommonFragment param_13 = f;
    fragmentCaustics(param_12, param_13, _353, textureVoxelCaustics, textureVoxelCausticsSmplr);
    f = param_13;
}

static inline __attribute__((always_inline))
float sampleCloudShadow(thread const float3& position, thread const float& strength, constant uniformsBlock& _353, texture2d<float> textureCloudShadows, sampler textureCloudShadowsSmplr)
{
    float2 plane = position.xy + (_353.cloudShadowProjection.xy * (_353.cloudShadowProjection.z - position.z));
    float lit = textureCloudShadows.sample(textureCloudShadowsSmplr, ((plane - _353.cloudShadowMap.xy) * _353.cloudShadowMap.zw), level(0.0)).x;
    float beneath = fast::clamp(1.0 - ((position.z - _353.cloudShadowProjection.z) * _353.cloudShadowProjection.w), 0.0, 1.0);
    return mix(1.0, lit, strength * beneath);
}

static inline __attribute__((always_inline))
bool directionalShadowCascade(thread const int& index, thread const int& c, thread const float3& position, thread const float3& normal, thread const float2& size, thread float3& coord, thread float& edge, constant uniformsBlock& _353)
{
    float texel = _353.directionalLights[index].texels[c / 4][spvSMod(c, 4)];
    float4 clip = _353.directionalLights[index].shadows[c] * float4(position + (normal * texel), 1.0);
    coord = float3((clip.x * 0.5) + 0.5, 0.5 - (clip.y * 0.5), clip.z);
    edge = fast::min(fast::min(coord.x, coord.y), fast::min(1.0 - coord.x, 1.0 - coord.y)) - (size.x * 2.0);
    return edge >= 0.0;
}

static inline __attribute__((always_inline))
float sampleDirectionalCascade(thread const int& index, thread const int& c, thread const float3& coord, thread const float2& size, constant uniformsBlock& _353, depth2d_array<float> textureDirectionalShadows, sampler textureDirectionalShadowsSmplr)
{
    float layer = float(_353.directionalLights[index].layer + c);
    float lit = 0.0;
    for (int x = -1; x <= 1; x++)
    {
        for (int y = -1; y <= 1; y++)
        {
            float4 _2643 = float4(coord.xy + (float2(float(x), float(y)) * size), layer, coord.z);
            lit += textureDirectionalShadows.sample_compare(textureDirectionalShadowsSmplr, _2643.xy, uint(rint(_2643.z)), _2643.w);
        }
    }
    return lit / 9.0;
}

static inline __attribute__((always_inline))
float sampleDirectionalCascadeFaded(thread const int& index, thread const int& c, thread const float3& coord, thread const float& edge, thread const float2& size, constant uniformsBlock& _353, depth2d_array<float> textureDirectionalShadows, sampler textureDirectionalShadowsSmplr)
{
    int param = index;
    int param_1 = c;
    float3 param_2 = coord;
    float2 param_3 = size;
    float lit = sampleDirectionalCascade(param, param_1, param_2, param_3, _353, textureDirectionalShadows, textureDirectionalShadowsSmplr);
    float fade = _353.directionalLights[index].fade;
    if (((c + 1) == _353.directionalLights[index].cascades) && (fade > 0.0))
    {
        lit = mix(1.0, lit, fast::clamp(edge / fade, 0.0, 1.0));
    }
    return lit;
}

static inline __attribute__((always_inline))
float sampleDirectionalShadow(thread const int& index, thread const float3& position, thread const float3& normal, constant uniformsBlock& _353, depth2d_array<float> textureDirectionalShadows, sampler textureDirectionalShadowsSmplr)
{
    int cascades = _353.directionalLights[index].cascades;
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
        bool _2730 = directionalShadowCascade(param, param_1, param_2, param_3, param_4, param_5, param_6, _353);
        float3 coord = param_5;
        float edge = param_6;
        if (!_2730)
        {
            continue;
        }
        int param_7 = index;
        int param_8 = c;
        float3 param_9 = coord;
        float param_10 = edge;
        float2 param_11 = size;
        float lit = sampleDirectionalCascadeFaded(param_7, param_8, param_9, param_10, param_11, _353, textureDirectionalShadows, textureDirectionalShadowsSmplr);
        float blend = edge / 0.100000001490116119384765625;
        bool _2753 = blend < 1.0;
        bool _2760;
        if (_2753)
        {
            _2760 = (c + 1) < cascades;
        }
        else
        {
            _2760 = _2753;
        }
        if (_2760)
        {
            int param_12 = index;
            int param_13 = c + 1;
            float3 param_14 = position;
            float3 param_15 = normal;
            float2 param_16 = size;
            bool _2778 = directionalShadowCascade(param_12, param_13, param_14, param_15, param_16, param_17, param_18, _353);
            float3 next = param_17;
            float nextEdge = param_18;
            if (_2778)
            {
                int param_19 = index;
                int param_20 = c + 1;
                float3 param_21 = next;
                float param_22 = nextEdge;
                float2 param_23 = size;
                lit = mix(sampleDirectionalCascadeFaded(param_19, param_20, param_21, param_22, param_23, _353, textureDirectionalShadows, textureDirectionalShadowsSmplr), lit, blend);
            }
            else
            {
                if (_353.directionalLights[index].fade > 0.0)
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
void fragmentDirectionalLighting(thread const CommonVertex& v, thread CommonFragment& f, constant uniformsBlock& _353, texture2d_array<float> textureMaterial, sampler textureMaterialSmplr, constant materialBlock& material, texture2d<float> textureCloudShadows, sampler textureCloudShadowsSmplr, depth2d_array<float> textureDirectionalShadows, sampler textureDirectionalShadowsSmplr)
{
    bool isBlend = (material.surface & 112) != int(0u);
    bool isLiquid = (material.surface & 8) != int(0u);
    bool isStage = material.flags != 0;
    CommonFragment param = f;
    float relief = parallaxRelief(param, _353);
    float _3938;
    for (int i = 0; i < _353.numDirectionalLights; i++)
    {
        float3 dir = fast::normalize(_353.view * float4(_353.directionalLights[i].direction.xyz, 0.0)).xyz;
        float lambert = dot(dir, f.normalSample);
        if ((isBlend || isLiquid) || isStage)
        {
            _3938 = abs(lambert);
        }
        else
        {
            _3938 = fast::max(0.0, lambert);
        }
        lambert = _3938;
        if (lambert <= 0.0)
        {
            continue;
        }
        float shadow = 1.0;
        if (_353.directionalLights[i].clouds > 0.0)
        {
            float3 param_1 = v.modelPosition;
            float param_2 = _353.directionalLights[i].clouds;
            shadow = sampleCloudShadow(param_1, param_2, _353, textureCloudShadows, textureCloudShadowsSmplr);
            if (shadow <= 0.0)
            {
                continue;
            }
        }
        int param_3 = i;
        float3 param_4 = v.modelPosition;
        float3 param_5 = fast::normalize(v.modelNormal);
        shadow *= sampleDirectionalShadow(param_3, param_4, param_5, _353, textureDirectionalShadows, textureDirectionalShadowsSmplr);
        if (shadow <= 0.0)
        {
            continue;
        }
        bool _3990 = !isStage;
        bool _3996;
        if (_3990)
        {
            _3996 = _353.parallaxShadow != 0;
        }
        else
        {
            _3996 = _3990;
        }
        bool _4002;
        if (_3996)
        {
            _4002 = material.parallax != 0.0;
        }
        else
        {
            _4002 = _3996;
        }
        if (_4002 && (relief > 0.0))
        {
            float3 param_6 = dir;
            CommonVertex param_7 = v;
            CommonFragment param_8 = f;
            shadow *= mix(1.0, parallaxSelfShadow(param_6, param_7, param_8, _353, textureMaterial, textureMaterialSmplr, material), relief);
            if (shadow <= 0.0)
            {
                continue;
            }
        }
        int param_9 = i;
        float3 color = directionalLightColor(param_9, _353);
        f.diffuse += ((color * lambert) * shadow);
        float3 param_10 = color * shadow;
        float3 param_11 = dir;
        CommonFragment param_12 = f;
        f.specular += blinnPhong(param_10, param_11, param_12);
    }
}

static inline __attribute__((always_inline))
void fragmentLightingLod(thread const CommonVertex& v, thread CommonFragment& f, constant uniformsBlock& _353, texturecube<float> textureSky, sampler textureSkySmplr, texture2d_array<float> textureMaterial, sampler textureMaterialSmplr, constant materialBlock& material, const device voxelLightDataBlock& _2248, const device voxelLightIndicesBlock& _2265, texture3d<float> textureVoxelCaustics, sampler textureVoxelCausticsSmplr, texture3d<float> textureVoxelOcclusion, sampler textureVoxelOcclusionSmplr, texture2d<float> textureCloudShadows, sampler textureCloudShadowsSmplr, depth2d_array<float> textureDirectionalShadows, sampler textureDirectionalShadowsSmplr, depth2d<float> textureShadowAtlas0, sampler textureShadowAtlas0Smplr, depth2d<float> textureShadowAtlas1, sampler textureShadowAtlas1Smplr, depth2d<float> textureShadowAtlas2, sampler textureShadowAtlas2Smplr, depth2d<float> textureShadowAtlas3, sampler textureShadowAtlas3Smplr, depth2d<float> textureShadowAtlas4, sampler textureShadowAtlas4Smplr, depth2d<float> textureShadowAtlas5, sampler textureShadowAtlas5Smplr, const device bspLightsBlock& _3806, const device dynamicLightsBlock& _3836, constant bspLocalsBlock& _3843)
{
    float lightingLod = fast::clamp((f.viewDist - _353.lightingDistance) / 128.0, 0.0, 1.0);
    if ((_353.numDirectionalLights > 0) || (lightingLod < 1.0))
    {
        CommonVertex param = v;
        CommonFragment param_1 = f;
        sampleFragmentMaterial(param, param_1, textureMaterial, textureMaterialSmplr, material);
        f = param_1;
    }
    if (lightingLod < 1.0)
    {
        float3 param_2 = v.modelPosition;
        float angle = randomAngle(param_2);
        f.shadowSinCos = float2(sin(angle), cos(angle));
        CommonVertex param_3 = v;
        CommonFragment param_4 = f;
        fragmentLighting(param_3, param_4, _353, textureSky, textureSkySmplr, textureMaterial, textureMaterialSmplr, material, _2248, _2265, textureVoxelCaustics, textureVoxelCausticsSmplr, textureVoxelOcclusion, textureVoxelOcclusionSmplr, textureShadowAtlas0, textureShadowAtlas0Smplr, textureShadowAtlas1, textureShadowAtlas1Smplr, textureShadowAtlas2, textureShadowAtlas2Smplr, textureShadowAtlas3, textureShadowAtlas3Smplr, textureShadowAtlas4, textureShadowAtlas4Smplr, textureShadowAtlas5, textureShadowAtlas5Smplr, _3806, _3836, _3843);
        f = param_4;
        f.ambient = mix(f.ambient, v.ambient, float3(lightingLod));
        f.diffuse = mix(f.diffuse, v.diffuse, float3(lightingLod));
        f.specular *= (1.0 - lightingLod);
    }
    else
    {
        f.ambient = v.ambient;
        f.diffuse = v.diffuse;
        f.specular = float3(0.0);
    }
    CommonVertex param_5 = v;
    CommonFragment param_6 = f;
    fragmentDirectionalLighting(param_5, param_6, _353, textureMaterial, textureMaterialSmplr, material, textureCloudShadows, textureCloudShadowsSmplr, textureDirectionalShadows, textureDirectionalShadowsSmplr);
    f = param_6;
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
float3 viewOrigin(constant uniformsBlock& _353)
{
    return -(transpose(float3x3(_353.view[0].xyz, _353.view[1].xyz, _353.view[2].xyz)) * _353.view[3].xyz);
}

static inline __attribute__((always_inline))
float fogDensity(thread const float& z, constant uniformsBlock& _353)
{
    return exp((-fast::max(z - _353.fogCeiling, 0.0)) / _353.fogFalloff);
}

static inline __attribute__((always_inline))
float fogColumn(thread const float& low, thread const float& high, constant uniformsBlock& _353)
{
    float beneath = fast::min(high, _353.fogCeiling) - fast::min(low, _353.fogCeiling);
    float param = fast::max(low, _353.fogCeiling);
    float param_1 = fast::max(high, _353.fogCeiling);
    float above = _353.fogFalloff * (fogDensity(param, _353) - fogDensity(param_1, _353));
    return beneath + above;
}

static inline __attribute__((always_inline))
float fogLayer(thread const float3& position, constant uniformsBlock& _353)
{
    float eye = viewOrigin(_353).z;
    float low = fast::min(eye, position.z);
    float high = fast::max(eye, position.z);
    float span = high - low;
    float _571;
    if (span > 1.0)
    {
        float param = low;
        float param_1 = high;
        _571 = fogColumn(param, param_1, _353) / span;
    }
    else
    {
        float param_2 = 0.5 * (low + high);
        _571 = fogDensity(param_2, _353);
    }
    float mean = _571;
    return mix(mean, 1.0, _353.fogAbove);
}

static inline __attribute__((always_inline))
float fogFactor(thread const float& dist, thread const float3& position, constant uniformsBlock& _353)
{
    float3 param = position;
    return (_353.fogColor.w * _353.fogOpacity) * smoothstep(_353.fogParams.x, fast::max(_353.fogParams.y, _353.fogParams.x + 1.0), dist * fogLayer(param, _353));
}

static inline __attribute__((always_inline))
float distanceFactor(thread const float3& eye, thread const float3& position, constant uniformsBlock& _353)
{
    if (_353.fogHorizon.y <= 0.0)
    {
        return 0.0;
    }
    return smoothstep(_353.fogHorizon.x, fast::max(_353.fogHorizon.y, _353.fogHorizon.x + 1.0), distance(eye, position));
}

static inline __attribute__((always_inline))
float edgeFactor(thread const float3& eye, thread const float3& position, constant uniformsBlock& _353)
{
    if (_353.fogParams.w <= 0.0)
    {
        return 0.0;
    }
    float density = 0.0;
    for (int i = 0; i < 16; i++)
    {
        float2 p = mix(eye.xy, position.xy, float2((float(i) + 0.5) / 16.0));
        float2 inside = fast::min(p - _353.fogBounds.xy, _353.fogBounds.zw - p);
        density += (1.0 - smoothstep(0.0, _353.fogParams.w, fast::min(inside.x, inside.y)));
    }
    float depth = (((6.0 * density) / 16.0) * distance(eye.xy, position.xy)) / _353.fogParams.w;
    return 1.0 - exp(-depth);
}

static inline __attribute__((always_inline))
float horizonFactor(thread const float3& position, constant uniformsBlock& _353)
{
    if (_353.fogColor.w <= 0.0)
    {
        return 0.0;
    }
    float3 eye = viewOrigin(_353);
    float3 param = eye;
    float3 param_1 = position;
    float3 param_2 = eye;
    float3 param_3 = position;
    return _353.fogColor.w * fast::max(distanceFactor(param, param_1, _353), edgeFactor(param_2, param_3, _353));
}

static inline __attribute__((always_inline))
float3 skyLight(thread const float3& color, thread const float3& dir, constant uniformsBlock& _353)
{
    float c = fast::max(dot(dir, _353.sunDirection.xyz), 0.0);
    float horizon = 1.0 - abs(dir.z);
    float c4 = ((c * c) * c) * c;
    float c64 = powr(c, 64.0);
    return (color * _353.skyTint.xyz) + (_353.sunGlow.xyz * (((c4 * horizon) * horizon) + (0.5 * c64)));
}

static inline __attribute__((always_inline))
float hazeFactor(thread const float3& dir, constant uniformsBlock& _353)
{
    if (_353.fogParams.z <= 0.0)
    {
        return 0.0;
    }
    float3 d = fast::normalize(dir);
    float layer = 1.0;
    if (d.z > 0.0)
    {
        float eye = viewOrigin(_353).z;
        float param = fast::max(eye, _353.fogCeiling);
        float column = fast::max(_353.fogCeiling - eye, 0.0) + (_353.fogFalloff * fogDensity(param, _353));
        layer = fast::clamp(column / (d.z * _353.fogParams.y), 0.0, 1.0);
    }
    layer = mix(layer, 1.0, _353.fogAbove);
    return ((_353.fogColor.w * _353.fogOpacity) * (1.0 - smoothstep(0.0, _353.fogParams.z, d.z))) * layer;
}

static inline __attribute__((always_inline))
float skyFogFactor(thread const float3& dir, constant uniformsBlock& _353)
{
    float3 param = dir;
    return fast::max(hazeFactor(param, _353), _353.fogColor.w * _353.skyTint.w);
}

static inline __attribute__((always_inline))
float3 skyColorToward(thread const float3& dir, constant uniformsBlock& _353, texturecube<float> textureSky, sampler textureSkySmplr)
{
    float3 param = textureSky.sample(textureSkySmplr, float3(-dir.x, dir.y, dir.z)).xyz;
    float3 param_1 = dir;
    float3 sky = skyLight(param, param_1, _353);
    float3 param_2 = dir;
    return mix(sky, _353.fogColor.xyz, float3(skyFogFactor(param_2, _353)));
}

static inline __attribute__((always_inline))
float3 skyColor(thread const float3& position, constant uniformsBlock& _353, texturecube<float> textureSky, sampler textureSkySmplr)
{
    float3 param = fast::normalize(position - viewOrigin(_353));
    return skyColorToward(param, _353, textureSky, textureSkySmplr);
}

static inline __attribute__((always_inline))
float4 skyReflection(thread const float3& position, thread const float3& normal, constant uniformsBlock& _353, texturecube<float> textureSky, sampler textureSkySmplr)
{
    float3 dir = fast::normalize(position - viewOrigin(_353));
    float3 n = faceforward(fast::normalize(normal), dir, normal);
    float c = fast::clamp(1.0 + dot(n, dir), 0.0, 1.0);
    float3 param = reflect(dir, n);
    return float4(skyColorToward(param, _353, textureSky, textureSkySmplr), mix(0.07999999821186065673828125, 1.0, (((c * c) * c) * c) * c));
}

static inline __attribute__((always_inline))
uint detailHash(thread const int2& cell)
{
    uint2 q = (uint2(cell) * uint2(1664525u)) + uint2(1013904223u);
    q.x += (q.y * 1664525u);
    q.y += (q.x * 1664525u);
    q ^= (q >> uint2(16u));
    q.x += (q.y * 1664525u);
    q.y += (q.x * 1664525u);
    q ^= (q >> uint2(16u));
    return q.x ^ q.y;
}

static inline __attribute__((always_inline))
float detailNoise(thread const float2& p)
{
    float2 f = fract(p);
    int2 c = int2(floor(p));
    float2 u = (f * f) * (float2(3.0) - (f * 2.0));
    int2 param = c;
    float a = float(detailHash(param) >> 8u) * 5.9604644775390625e-08;
    int2 param_1 = c + int2(1, 0);
    float b = float(detailHash(param_1) >> 8u) * 5.9604644775390625e-08;
    int2 param_2 = c + int2(0, 1);
    float d = float(detailHash(param_2) >> 8u) * 5.9604644775390625e-08;
    int2 param_3 = c + int2(1);
    float e = float(detailHash(param_3) >> 8u) * 5.9604644775390625e-08;
    return mix(mix(a, b, u.x), mix(d, e, u.x), u.y);
}

static inline __attribute__((always_inline))
float3 detailTile(thread const float2& q, thread const float& row, texture2d<float> textureStage, sampler textureStageSmplr)
{
    float2 dx = dfdx(q);
    float2 dy = dfdy(q);
    float level0 = log2(fast::max(fast::max(length(dx), length(dy)) * 1024.0, 1.0));
    float inset = (0.5 * exp2(level0)) / 1024.0;
    float2 f = fast::clamp(fract(q), float2(inset), float2(1.0 - inset));
    return textureStage.sample(textureStageSmplr, float2(f.x, (f.y + row) * 0.5), gradient2d(dx * float2(1.0, 0.5), dy * float2(1.0, 0.5))).xyz;
}

static inline __attribute__((always_inline))
float4 detailStage(thread const float3& modelPosition, thread const float3& modelNormal, constant materialBlock& material, texture2d<float> textureStage, sampler textureStageSmplr, texture2d<float> textureStageNext, sampler textureStageNextSmplr)
{
    float2 uv = float2(modelPosition.x - material.detailX, material.detailY - modelPosition.y) * material.detailScale;
    float2 p = modelPosition.xy;
    float2 inside = fast::clamp(uv, float2(0.0), float2(1.0));
    float4 filtered = textureStageNext.sample(textureStageNextSmplr, inside);
    float2 param = p * 1.7000000476837158203125;
    float2 param_1 = (p * 0.449999988079071044921875) + float2(17.0);
    float wander = ((detailNoise(param) - 0.5) * 0.5) + ((detailNoise(param_1) - 0.5) * 0.89999997615814208984375);
    float painted = ((filtered.z * 255.0) - 128.0) * 0.25;
    float edge = painted + wander;
    float width = fast::max(fwidth(edge), 0.0199999995529651641845703125);
    float half_width = (filtered.x * 255.0) / 16.0;
    float road = smoothstep(-width, width, edge);
    float2 param_2 = (p * 3.099999904632568359375) + float2(5.0);
    float tufts = detailNoise(param_2);
    float2 param_3 = (p * 0.89999997615814208984375) + float2(9.0);
    float verge = (smoothstep((-2.400000095367431640625) + (1.60000002384185791015625 * tufts), (-0.20000000298023223876953125) + (0.60000002384185791015625 * tufts), edge) * (1.0 - road)) * (0.300000011920928955078125 + (0.699999988079071044921875 * detailNoise(param_3)));
    float2 param_4 = p * 0.23299999535083770751953125;
    float param_5 = 0.0;
    float3 gravel = detailTile(param_4, param_5, textureStage, textureStageSmplr);
    float2 param_6 = (float2(p.y, -p.x) * 0.06170000135898590087890625) + float2(0.310000002384185791015625);
    float param_7 = 0.0;
    float3 broad = detailTile(param_6, param_7, textureStage, textureStageSmplr);
    float light = 0.64999997615814208984375 + (0.699999988079071044921875 * dot(broad, float3(0.333000004291534423828125)));
    float3 color = gravel * light;
    float2 texel = float2(1.0) / float2(int2(textureStageNext.get_width(), textureStageNext.get_height()));
    float rise = textureStageNext.sample(textureStageNextSmplr, (inside + float2(texel.x, 0.0))).z - textureStageNext.sample(textureStageNextSmplr, (inside - float2(texel.x, 0.0))).z;
    float run = textureStageNext.sample(textureStageNextSmplr, (inside - float2(0.0, texel.y))).z - textureStageNext.sample(textureStageNextSmplr, (inside + float2(0.0, texel.y))).z;
    float bearing = floor((filtered.y * 255.0) + 0.5) * 0.012271846644580364227294921875;
    float2 normal = float2(-sin(bearing), cos(bearing));
    float2 param_8 = (p * 0.10999999940395355224609375) + float2(3.0);
    float across = ((half_width - painted) * ((dot(float2(rise, run), normal) > 0.0) ? (-1.0) : 1.0)) - (0.4000000059604644775390625 * (detailNoise(param_8) - 0.5));
    float lane = 1.0 - smoothstep(3.599999904632568359375, 5.0, half_width);
    float rutsLeft = 1.0 - smoothstep(0.0, 0.300000011920928955078125, abs(across + 0.75));
    float rutsRight = 1.0 - smoothstep(0.0, 0.300000011920928955078125, abs(across - 0.75));
    float2 param_9 = (p * 0.070000000298023223876953125) + float2(41.0);
    float use = smoothstep(0.25, 0.64999997615814208984375, detailNoise(param_9));
    float ruts = ((fast::max(rutsLeft, rutsRight) * use) * lane) * road;
    float2 param_10 = (p * 0.800000011920928955078125) + float2(71.0);
    float2 param_11 = (p * 0.12999999523162841796875) + float2(5.0);
    float patches = smoothstep(0.449999988079071044921875, 0.699999988079071044921875, detailNoise(param_10)) * smoothstep(0.300000011920928955078125, 0.60000002384185791015625, detailNoise(param_11));
    float strip = ((((1.0 - smoothstep(0.25, 0.64999997615814208984375, abs(across))) * (1.0 - smoothstep(3.400000095367431640625, 3.7999999523162841796875, half_width))) * lane) * road) * patches;
    color *= (1.0 - (0.12999999523162841796875 * ruts));
    color = mix(color, color * float3(0.7200000286102294921875, 0.800000011920928955078125, 0.5), float3(0.60000002384185791015625 * strip));
    color = mix(color, color * float3(0.7200000286102294921875, 0.800000011920928955078125, 0.5), float3(verge * 0.89999997615814208984375));
    float alpha = fast::max(road * 0.949999988079071044921875, verge * 0.550000011920928955078125);
    alpha *= (((step(0.0, uv.x) * step(uv.x, 1.0)) * step(0.0, uv.y)) * step(uv.y, 1.0));
    float line = (filtered.w * 255.0) * 0.25;
    float2 param_12 = (p * 0.699999988079071044921875) + float2(83.0);
    float lean = (detailNoise(param_12) - 0.5) * 1.60000002384185791015625;
    float foot = (1.0 - smoothstep(1.0 + lean, 3.0 + lean, line)) * (1.0 - step(60.0, line));
    color = mix(color, gravel * float3(0.300000011920928955078125, 0.2700000107288360595703125, 0.189999997615814208984375), float3(foot));
    alpha = fast::max(alpha, foot * 0.4000000059604644775390625);
    float3 n = fast::normalize(modelNormal);
    float2 param_13 = (p * 0.60000002384185791015625) + float2(23.0);
    float2 param_14 = (p * 2.7000000476837158203125) + float2(5.0);
    float2 param_15 = (p * 9.0) + float2(71.0);
    float ragged = fast::clamp((((detailNoise(param_13) - 0.5) * 0.0500000007450580596923828125) + ((detailNoise(param_14) - 0.5) * 0.039999999105930328369140625)) + ((detailNoise(param_15) - 0.5) * 0.02999999932944774627685546875), -0.0350000001490116119384765625, 0.0350000001490116119384765625);
    float steep = smoothstep(0.819999992847442626953125, 0.699999988079071044921875, n.z + ragged);
    float2 side = powr(abs(n.xy), float2(4.0));
    side /= float2((side.x + side.y) + 9.9999997473787516355514526367188e-05);
    float2 along = float2(mix(p.y, p.x, side.x), modelPosition.z);
    float above = smoothstep(0.5, 0.800000011920928955078125, n.z);
    float2 param_16 = float2(p.x, modelPosition.z) * 0.20000000298023223876953125;
    float param_17 = 1.0;
    float2 param_18 = float2(p.y, modelPosition.z) * 0.20000000298023223876953125;
    float param_19 = 1.0;
    float2 param_20 = p * 0.20000000298023223876953125;
    float param_21 = 1.0;
    float3 rockFine = mix(mix(detailTile(param_16, param_17, textureStage, textureStageSmplr), detailTile(param_18, param_19, textureStage, textureStageSmplr), float3(side.x)), detailTile(param_20, param_21, textureStage, textureStageSmplr), float3(above));
    float2 param_22 = (float2(p.x, modelPosition.z) * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
    float param_23 = 1.0;
    float2 param_24 = (float2(p.y, modelPosition.z) * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
    float param_25 = 1.0;
    float2 param_26 = (p * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
    float param_27 = 1.0;
    float3 rockWide = mix(mix(detailTile(param_22, param_23, textureStage, textureStageSmplr), detailTile(param_24, param_25, textureStage, textureStageSmplr), float3(side.x)), detailTile(param_26, param_27, textureStage, textureStageSmplr), float3(above));
    float2 param_28 = (p * 0.3499999940395355224609375) + float2(61.0);
    float2 param_29 = (float2(p.x + p.y, modelPosition.z) * 0.89999997615814208984375) + float2(37.0);
    float patchy = (0.60000002384185791015625 * detailNoise(param_28)) + (0.4000000059604644775390625 * detailNoise(param_29));
    float grain = dot(rockFine, float3(0.333000004291534423828125));
    float3 rock = (float3(0.62000000476837158203125, 0.569999992847442626953125, 0.5) * (0.300000011920928955078125 + (1.5 * grain))) * (0.64999997615814208984375 + (0.699999988079071044921875 * dot(rockWide, float3(0.333000004291534423828125))));
    float2 param_30 = float2(along.x * 0.17000000178813934326171875, modelPosition.z * 0.0500000007450580596923828125) + float2(13.0);
    float warp = 2.0 * detailNoise(param_30);
    float2 param_31 = float2(along.x * 0.300000011920928955078125, 3.0);
    float strata = fract(((modelPosition.z * 0.20000000298023223876953125) + warp) + (0.5 * detailNoise(param_31)));
    float2 param_32 = float2(along.x * 0.3300000131130218505859375, modelPosition.z * 0.2700000107288360595703125) + float2(29.0);
    float broken = smoothstep(0.4000000059604644775390625, 0.62000000476837158203125, detailNoise(param_32));
    float ledge = (((smoothstep(0.0, 0.0500000007450580596923828125, strata) * (1.0 - smoothstep(0.0500000007450580596923828125, 0.119999997317790985107421875, strata))) * 0.550000011920928955078125) + (smoothstep(0.89999997615814208984375, 1.0, strata) * 0.4000000059604644775390625)) * broken;
    float2 param_33 = float2((along.x * 0.800000011920928955078125) + (0.300000011920928955078125 * modelPosition.z), modelPosition.z * 0.3499999940395355224609375) + float2(91.0);
    float c1 = 1.0 - smoothstep(0.0, 0.01200000010430812835693359375, abs(detailNoise(param_33) - 0.5));
    float2 param_34 = float2(along.x * 2.099999904632568359375, modelPosition.z * 1.2999999523162841796875) + float2(47.0);
    float c2 = 1.0 - smoothstep(0.0, 0.017999999225139617919921875, abs(detailNoise(param_34) - 0.5));
    rock *= (1.0 - (0.5 * ledge));
    rock *= (1.0 - (0.550000011920928955078125 * fast::max(c1, 0.60000002384185791015625 * c2)));
    rock *= (0.800000011920928955078125 + (0.4000000059604644775390625 * patchy));
    color = mix(color, rock / fast::max(material.color.xyz, float3(0.0500000007450580596923828125)), float3(steep));
    alpha = fast::max(alpha, smoothstep(0.0500000007450580596923828125, 0.5, steep));
    return float4(color, alpha);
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
void fogMaterialStage(thread float4& color, thread const float& viewDist, thread const float3& modelPosition, constant uniformsBlock& _353, texturecube<float> textureSky, sampler textureSkySmplr, constant materialBlock& material)
{
    float param = viewDist;
    float3 param_1 = modelPosition;
    float fog = fogFactor(param, param_1, _353);
    float3 param_2 = modelPosition;
    float horizon = horizonFactor(param_2, _353);
    float fade = 1.0;
    if ((material.flags & 16777216) == 16777216)
    {
        fade = 1.0 - smoothstep(material.fadeNear, material.fadeFar, viewDist);
    }
    if ((material.flags & 67108864) == 67108864)
    {
        float4 _2106 = color;
        float3 _2113 = mix(_2106.xyz, _353.fogColor.xyz, float3(fog));
        color.x = _2113.x;
        color.y = _2113.y;
        color.z = _2113.z;
        float4 _2120 = color;
        float3 param_3 = modelPosition;
        float3 _2127 = mix(_2120.xyz, skyColor(param_3, _353, textureSky, textureSkySmplr), float3(horizon));
        color.x = _2127.x;
        color.y = _2127.y;
        color.z = _2127.z;
        color.w *= fade;
        return;
    }
    if (material.neutralColor < 0.0)
    {
        if (fade < 0.5)
        {
            discard_fragment();
        }
        float4 _2151 = color;
        float3 _2158 = mix(_2151.xyz, _353.fogColor.xyz, float3(fog));
        color.x = _2158.x;
        color.y = _2158.y;
        color.z = _2158.z;
        float4 _2165 = color;
        float3 param_4 = modelPosition;
        float3 _2172 = mix(_2165.xyz, skyColor(param_4, _353, textureSky, textureSkySmplr), float3(horizon));
        color.x = _2172.x;
        color.y = _2172.y;
        color.z = _2172.z;
    }
    else
    {
        color = mix(float4(float3(material.neutralColor), material.neutralAlpha), color, float4(((1.0 - fog) * (1.0 - horizon)) * fade));
    }
}

fragment main0_out main0(main0_in in [[stage_in]], constant uniformsBlock& _353 [[buffer(0)]], constant bspLocalsBlock& _3843 [[buffer(1)]], constant materialBlock& material [[buffer(2)]], const device bspLightsBlock& _3806 [[buffer(3)]], const device dynamicLightsBlock& _3836 [[buffer(4)]], const device voxelLightDataBlock& _2248 [[buffer(5)]], const device voxelLightIndicesBlock& _2265 [[buffer(6)]], texture2d_array<float> textureMaterial [[texture(0)]], depth2d<float> textureShadowAtlas0 [[texture(1)]], depth2d<float> textureShadowAtlas1 [[texture(2)]], depth2d<float> textureShadowAtlas2 [[texture(3)]], depth2d<float> textureShadowAtlas3 [[texture(4)]], depth2d<float> textureShadowAtlas4 [[texture(5)]], depth2d<float> textureShadowAtlas5 [[texture(6)]], texture3d<float> textureVoxelCaustics [[texture(7)]], texture3d<float> textureVoxelOcclusion [[texture(8)]], texturecube<float> textureSky [[texture(9)]], texture2d<float> textureStage [[texture(10)]], texture2d<float> textureStageNext [[texture(11)]], texture2d<float> textureWarp [[texture(12)]], texture2d_array<float> textureSubviews [[texture(13)]], depth2d_array<float> textureDirectionalShadows [[texture(14)]], texture2d<float> textureCloudShadows [[texture(15)]], sampler textureMaterialSmplr [[sampler(0)]], sampler textureShadowAtlas0Smplr [[sampler(1)]], sampler textureShadowAtlas1Smplr [[sampler(2)]], sampler textureShadowAtlas2Smplr [[sampler(3)]], sampler textureShadowAtlas3Smplr [[sampler(4)]], sampler textureShadowAtlas4Smplr [[sampler(5)]], sampler textureShadowAtlas5Smplr [[sampler(6)]], sampler textureVoxelCausticsSmplr [[sampler(7)]], sampler textureVoxelOcclusionSmplr [[sampler(8)]], sampler textureSkySmplr [[sampler(9)]], sampler textureStageSmplr [[sampler(10)]], sampler textureStageNextSmplr [[sampler(11)]], sampler textureWarpSmplr [[sampler(12)]], sampler textureSubviewsSmplr [[sampler(13)]], sampler textureDirectionalShadowsSmplr [[sampler(14)]], sampler textureCloudShadowsSmplr [[sampler(15)]], float4 gl_FragCoord [[position]])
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
    if (_353.wireframe != 0)
    {
        out.outColor = float4(1.0);
        return out;
    }
    bool _4445 = material.flags == 0;
    bool _4453;
    if (_4445)
    {
        _4453 = (material.surface & 24576) != 0;
    }
    else
    {
        _4453 = _4445;
    }
    bool _4460;
    if (_4453)
    {
        _4460 = (material.surface & 112) == 0;
    }
    else
    {
        _4460 = _4453;
    }
    bool _4466;
    if (_4460)
    {
        _4466 = _3843.subviewLayer >= 0;
    }
    else
    {
        _4466 = _4460;
    }
    if (_4466)
    {
        float2 st = gl_FragCoord.xy / float2(_353.viewport.zw);
        if (_3843.subviewMirrored != 0)
        {
            st.x = 1.0 - st.x;
        }
        float3 _4495 = float3(st, float(_3843.subviewLayer));
        out.outColor = float4(textureSubviews.sample(textureSubviewsSmplr, _4495.xy, uint(rint(_4495.z))).xyz, 1.0);
        return out;
    }
    fragment0.viewDir = fast::normalize(-vertex0.position);
    fragment0.viewDist = length(vertex0.position);
    float2 _4523;
    _4523.x = textureMaterial.calculate_clamped_lod(textureMaterialSmplr, vertex0.diffusemap);
    _4523.y = textureMaterial.calculate_unclamped_lod(textureMaterialSmplr, vertex0.diffusemap);
    fragment0.texLod = _4523.y;
    CommonVertex param = vertex0;
    CommonFragment param_1 = fragment0;
    parallaxOcclusionMapping(param, param_1, _353, textureMaterial, textureMaterialSmplr, material);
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
        if (_353.drawVoxels == 2)
        {
            float3 param_3 = vertex0.modelPosition;
            float3 param_4 = fragment0.diffuseSample.xyz;
            float3 _4571 = voxelHeatTint(param_3, param_4, _353, _2248);
            fragment0.diffuseSample.x = _4571.x;
            fragment0.diffuseSample.y = _4571.y;
            fragment0.diffuseSample.z = _4571.z;
        }
        out.outColor = fragment0.diffuseSample;
        out.outColor *= vertex0.color;
        CommonVertex param_5 = vertex0;
        CommonFragment param_6 = fragment0;
        fragmentLightingLod(param_5, param_6, _353, textureSky, textureSkySmplr, textureMaterial, textureMaterialSmplr, material, _2248, _2265, textureVoxelCaustics, textureVoxelCausticsSmplr, textureVoxelOcclusion, textureVoxelOcclusionSmplr, textureCloudShadows, textureCloudShadowsSmplr, textureDirectionalShadows, textureDirectionalShadowsSmplr, textureShadowAtlas0, textureShadowAtlas0Smplr, textureShadowAtlas1, textureShadowAtlas1Smplr, textureShadowAtlas2, textureShadowAtlas2Smplr, textureShadowAtlas3, textureShadowAtlas3Smplr, textureShadowAtlas4, textureShadowAtlas4Smplr, textureShadowAtlas5, textureShadowAtlas5Smplr, _3806, _3836, _3843);
        fragment0 = param_6;
        float3 param_7 = out.outColor.xyz;
        float3 param_8 = fragment0.ambient + fragment0.diffuse;
        float3 param_9 = fragment0.specular;
        float3 _4602 = litColor(param_7, param_8, param_9);
        out.outColor.x = _4602.x;
        out.outColor.y = _4602.y;
        out.outColor.z = _4602.z;
        float4 _4609 = out.outColor;
        float param_10 = fragment0.viewDist;
        float3 param_11 = vertex0.modelPosition;
        float3 _4622 = mix(_4609.xyz, _353.fogColor.xyz, float3(fogFactor(param_10, param_11, _353)));
        out.outColor.x = _4622.x;
        out.outColor.y = _4622.y;
        out.outColor.z = _4622.z;
        float3 param_12 = vertex0.modelPosition;
        float horizon = horizonFactor(param_12, _353);
        if (horizon > 0.0)
        {
            float4 _4638 = out.outColor;
            float3 param_13 = vertex0.modelPosition;
            float3 _4646 = mix(_4638.xyz, skyColor(param_13, _353, textureSky, textureSkySmplr), float3(horizon));
            out.outColor.x = _4646.x;
            out.outColor.y = _4646.y;
            out.outColor.z = _4646.z;
        }
    }
    else
    {
        bool _4659 = (material.flags & 6291456) != 0;
        bool _4665;
        if (_4659)
        {
            _4665 = _3843.subviewLayer >= 0;
        }
        else
        {
            _4665 = _4659;
        }
        bool subview = _4665;
        bool _4673;
        if (subview)
        {
            _4673 = _3843.subviewMirrored != 0;
        }
        else
        {
            _4673 = subview;
        }
        bool mirrored = _4673;
        float2 _4676;
        if (subview)
        {
            _4676 = gl_FragCoord.xy / float2(_353.viewport.zw);
        }
        else
        {
            _4676 = fragment0.parallax;
        }
        float2 st_1 = _4676;
        if (mirrored)
        {
            st_1.x = 1.0 - st_1.x;
        }
        bool _4705;
        if (subview)
        {
            _4705 = (material.flags & 16384) == 16384;
        }
        else
        {
            _4705 = subview;
        }
        if (_4705)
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
            float2 _4767;
            if (subview)
            {
                _4767 = vertex0.diffusemap;
            }
            else
            {
                _4767 = st_1;
            }
            float2 texcoord = _4767;
            float2 offset_1 = (textureWarp.sample(textureWarpSmplr, (texcoord + float2((float(_353.ticks) * material.warp.x) * 0.00012500000593718141317367553710938))).xy - float2(0.5)) * material.warp.y;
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
                    st_1 += (pixels / float2(_353.viewport.zw));
                }
            }
            else
            {
                st_1 += offset_1;
            }
        }
        if (subview)
        {
            float3 _4881 = float3(st_1, float(_3843.subviewLayer));
            fragment0.diffuseSample = float4(textureSubviews.sample(textureSubviewsSmplr, _4881.xy, uint(rint(_4881.z))).xyz, 1.0);
        }
        else
        {
            if ((material.flags & 33554432) == 33554432)
            {
                float3 param_16 = vertex0.modelPosition;
                float3 param_17 = vertex0.modelNormal;
                fragment0.diffuseSample = skyReflection(param_16, param_17, _353, textureSky, textureSkySmplr);
            }
            else
            {
                if ((material.flags & 67108864) == 67108864)
                {
                    bool _4915 = (material.flags & 16777216) == 16777216;
                    bool _4923;
                    if (_4915)
                    {
                        _4923 = fragment0.viewDist >= material.fadeFar;
                    }
                    else
                    {
                        _4923 = _4915;
                    }
                    if (_4923)
                    {
                        discard_fragment();
                    }
                    float3 param_18 = vertex0.modelPosition;
                    float3 param_19 = vertex0.modelNormal;
                    fragment0.diffuseSample = detailStage(param_18, param_19, material, textureStage, textureStageSmplr, textureStageNext, textureStageNextSmplr);
                    if ((fragment0.diffuseSample.w * vertex0.color.w) < 0.0040000001899898052215576171875)
                    {
                        discard_fragment();
                    }
                }
                else
                {
                    float2 param_20 = st_1;
                    fragment0.diffuseSample = sampleMaterialStage(param_20, material, textureStage, textureStageSmplr, textureStageNext, textureStageNextSmplr);
                }
            }
        }
        fragment0.diffuseSample *= vertex0.color;
        if (_353.drawVoxels == 2)
        {
            float3 param_21 = vertex0.modelPosition;
            float3 param_22 = fragment0.diffuseSample.xyz;
            float3 _4968 = voxelHeatTint(param_21, param_22, _353, _2248);
            fragment0.diffuseSample.x = _4968.x;
            fragment0.diffuseSample.y = _4968.y;
            fragment0.diffuseSample.z = _4968.z;
        }
        out.outColor = fragment0.diffuseSample;
        if ((material.flags & 65536) == 65536)
        {
            CommonVertex param_23 = vertex0;
            CommonFragment param_24 = fragment0;
            fragmentLightingLod(param_23, param_24, _353, textureSky, textureSkySmplr, textureMaterial, textureMaterialSmplr, material, _2248, _2265, textureVoxelCaustics, textureVoxelCausticsSmplr, textureVoxelOcclusion, textureVoxelOcclusionSmplr, textureCloudShadows, textureCloudShadowsSmplr, textureDirectionalShadows, textureDirectionalShadowsSmplr, textureShadowAtlas0, textureShadowAtlas0Smplr, textureShadowAtlas1, textureShadowAtlas1Smplr, textureShadowAtlas2, textureShadowAtlas2Smplr, textureShadowAtlas3, textureShadowAtlas3Smplr, textureShadowAtlas4, textureShadowAtlas4Smplr, textureShadowAtlas5, textureShadowAtlas5Smplr, _3806, _3836, _3843);
            fragment0 = param_24;
            float3 light = mix(float3(1.0), fragment0.ambient + fragment0.diffuse, float3(material.lighting));
            float3 param_25 = out.outColor.xyz;
            float3 param_26 = light;
            float3 param_27 = fragment0.specular * material.lighting;
            float3 _5011 = litColor(param_25, param_26, param_27);
            out.outColor.x = _5011.x;
            out.outColor.y = _5011.y;
            out.outColor.z = _5011.z;
        }
        if ((material.flags & 262144) == 262144)
        {
            float4 _5031 = out.outColor;
            float3 _5033 = _5031.xyz + (fragment0.diffuseSample.xyz * material.emissive);
            out.outColor.x = _5033.x;
            out.outColor.y = _5033.y;
            out.outColor.z = _5033.z;
        }
        float4 param_28 = out.outColor;
        float param_29 = fragment0.viewDist;
        float3 param_30 = vertex0.modelPosition;
        fogMaterialStage(param_28, param_29, param_30, _353, textureSky, textureSkySmplr, material);
        out.outColor = param_28;
    }
    if (_353.drawVoxels == 1)
    {
        float3 param_31 = vertex0.modelPosition;
        float3 _5058 = voxelHeat(param_31, _353, _2248);
        out.outColor.x = _5058.x;
        out.outColor.y = _5058.y;
        out.outColor.z = _5058.z;
    }
    return out;
}

