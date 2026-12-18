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

struct DirectionalLight
{
    float4 direction;
    float4 color;
    float4 texels;
    spvUnsafeArray<float4x4, 4> shadows;
};

struct Voxels
{
    float4 mins;
    float4 maxs;
    float4 viewCoordinate;
    float4 size;
};

struct DirectionalLight_1
{
    float4 direction;
    float4 color;
    float4 texels;
    float4x4 shadows[4];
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
    DirectionalLight_1 directionalLights[2];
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
    float4 tintColors[3];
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

struct meshLocalsBlock
{
    uint4 activeDynamicLights[4];
    float dissolve;
};

constant spvUnsafeArray<float2, 16> _1456 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });
constant spvUnsafeArray<float, 8> _2780 = spvUnsafeArray<float, 8>({ 0.125, 0.25, 0.375, 0.5, 0.625, 0.75, 0.875, 1.0 });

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
    float inDissolve [[user(locn12), flat]];
};

static inline __attribute__((always_inline))
float dither(thread const float2& fragCoord)
{
    return fract(52.98291778564453125 * fract(dot(fragCoord, float2(0.067110560834407806396484375, 0.005837149918079376220703125))));
}

static inline __attribute__((always_inline))
float4 sampleMaterialDiffuse(thread const float2& texcoord, texture2d_array<float> textureMaterial, sampler textureMaterialSmplr)
{
    float3 _609 = float3(texcoord, 0.0);
    return textureMaterial.sample(textureMaterialSmplr, _609.xy, uint(rint(_609.z)));
}

static inline __attribute__((always_inline))
float4 sampleMaterialTint(thread const float2& texcoord, texture2d_array<float> textureMaterial, sampler textureMaterialSmplr)
{
    float3 _754 = float3(texcoord, 3.0);
    return textureMaterial.sample(textureMaterialSmplr, _754.xy, uint(rint(_754.z)));
}

static inline __attribute__((always_inline))
int3 voxelXyz(thread const float3& position, constant uniformsBlock& _230)
{
    float3 pos = position - _230.voxels.mins.xyz;
    int3 voxel = int3(floor((pos / float3(32.0)) + float3(0.001000000047497451305389404296875)));
    return clamp(voxel, int3(0), int3(_230.voxels.size.xyz) - int3(1));
}

static inline __attribute__((always_inline))
int2 voxelLightData(thread const int3& voxel, constant uniformsBlock& _230, const device voxelLightDataBlock& _891)
{
    int index = (((voxel.z * int(_230.voxels.size.y)) + voxel.y) * int(_230.voxels.size.x)) + voxel.x;
    return int2(_891.voxelLightDataElements[(index * 2) + 0], _891.voxelLightDataElements[(index * 2) + 1]);
}

static inline __attribute__((always_inline))
float3 voxelHeat(thread const float3& position, constant uniformsBlock& _230, const device voxelLightDataBlock& _891)
{
    float3 param = position;
    int3 param_1 = voxelXyz(param, _230);
    int lights = voxelLightData(param_1, _230, _891).y;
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
float3 voxelHeatTint(thread const float3& position, thread const float3& diffuse, constant uniformsBlock& _230, const device voxelLightDataBlock& _891)
{
    float3 param = position;
    return voxelHeat(param, _230, _891) * (0.5 + dot(diffuse, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
}

static inline __attribute__((always_inline))
float randomAngle(thread const float3& seed)
{
    return fract(sin(dot(seed, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
}

static inline __attribute__((always_inline))
float3 sampleMaterialNormal(thread const float2& texcoord, thread const float3x3& tbn, texture2d_array<float> textureMaterial, sampler textureMaterialSmplr, constant materialBlock& material)
{
    float3 _618 = float3(texcoord, 1.0);
    float3 normalmap = (textureMaterial.sample(textureMaterialSmplr, _618.xy, uint(rint(_618.z))).xyz * 2.0) - float3(1.0);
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
    float3 _649 = float3(texcoord, 2.0);
    float3 _655 = textureMaterial.sample(textureMaterialSmplr, _649.xy, uint(rint(_649.z))).xyz * material.hardness;
    float4 specularmap;
    specularmap.x = _655.x;
    specularmap.y = _655.y;
    specularmap.z = _655.z;
    float3 roughness = float3(float2(material.roughness), 1.0);
    float3 _674 = float3(texcoord, 1.0);
    float3 normalmap0 = ((textureMaterial.sample(textureMaterialSmplr, _674.xy, uint(rint(_674.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * roughness;
    float3 _687 = float3(texcoord, 1.0);
    float3 normalmap1 = ((textureMaterial.sample(textureMaterialSmplr, _687.xy, uint(rint(_687.z)), level(1.0)).xyz * 2.0) - float3(1.0)) * roughness;
    float power = powr(1.0 + material.specularity, 4.0);
    float3 param = normalmap0;
    float param_1 = power;
    float3 param_2 = normalmap1;
    float param_3 = power;
    specularmap.w = power * fast::min(toksvigGloss(param, param_1), toksvigGloss(param_2, param_3));
    return specularmap;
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
}

static inline __attribute__((always_inline))
float sampleDirectionalShadow(thread const int& index, thread const DirectionalLight& light, thread const CommonVertex& v, thread const CommonFragment& f, constant uniformsBlock& _230, depth2d_array<float> textureDirectionalShadows, sampler textureDirectionalShadowsSmplr)
{
    if (light.texels.x <= 0.0)
    {
        return 1.0;
    }
    float2 size = float2(1.0) / float2(int3(textureDirectionalShadows.get_width(), textureDirectionalShadows.get_height(), textureDirectionalShadows.get_array_size()).xy);
    float3 normal = fast::normalize(v.modelNormal);
    float nDotL = abs(dot(normal, fast::normalize(light.direction.xyz)));
    float slope = sqrt(fast::max(1.0 - (nDotL * nDotL), 0.0));
    int numSamples = clamp(_230.shadowSamples * 2, 8, 16);
    float s = f.shadowSinCos.x;
    float k = f.shadowSinCos.y;
    for (int c = 0; c < 4; c++)
    {
        float offset = light.texels[c] * (1.0 + (1.5 * slope));
        float3 position = v.modelPosition + (normal * offset);
        float4 coord = light.shadows[c] * float4(position, 1.0);
        float2 uv = float2((coord.x * 0.5) + 0.5, 0.5 - (coord.y * 0.5));
        float2 margin = size * 3.0;
        bool _2038 = any(uv < margin);
        bool _2048;
        if (!_2038)
        {
            _2048 = any(uv > (float2(1.0) - margin));
        }
        else
        {
            _2048 = _2038;
        }
        if (_2048)
        {
            continue;
        }
        float layer = float((index * 4) + c);
        float lit = 0.0;
        for (int i = 0; i < numSamples; i++)
        {
            float2 rotated = float2((k * _1456[i].x) - (s * _1456[i].y), (s * _1456[i].x) + (k * _1456[i].y));
            float4 _2108 = float4(uv + ((rotated * size) * 1.5), layer, coord.z);
            lit += textureDirectionalShadows.sample_compare(textureDirectionalShadowsSmplr, _2108.xy, uint(rint(_2108.z)), _2108.w);
        }
        return lit / float(numSamples);
    }
    return 1.0;
}

static inline __attribute__((always_inline))
float blinn(thread const float3& lightDir, thread const CommonFragment& f)
{
    return powr(fast::max(0.0, dot(fast::normalize(lightDir + f.viewDir), f.normalSample)), f.specularSample.w);
}

static inline __attribute__((always_inline))
float3 blinnPhong(thread const float3& lightColor, thread const float3& lightDir, thread const CommonFragment& f)
{
    float3 param = lightDir;
    CommonFragment param_1 = f;
    return (lightColor * f.specularSample.xyz) * blinn(param, param_1);
}

static inline __attribute__((always_inline))
void fragmentDirectionalLighting(thread const CommonVertex& v, thread CommonFragment& f, constant uniformsBlock& _230, constant materialBlock& material, depth2d_array<float> textureDirectionalShadows, sampler textureDirectionalShadowsSmplr)
{
    bool isBlend = (material.surface & 112) != int(0u);
    bool isLiquid = (material.surface & 8) != int(0u);
    bool isStage = material.flags != 0;
    DirectionalLight light;
    float _2195;
    for (int i = 0; i < _230.numDirectionalLights; i++)
    {
        light.direction = _230.directionalLights[i].direction;
        light.color = _230.directionalLights[i].color;
        light.texels = _230.directionalLights[i].texels;
        light.shadows[0] = _230.directionalLights[i].shadows[0];
        light.shadows[1] = _230.directionalLights[i].shadows[1];
        light.shadows[2] = _230.directionalLights[i].shadows[2];
        light.shadows[3] = _230.directionalLights[i].shadows[3];
        float3 dir = fast::normalize(_230.view * float4(light.direction.xyz, 0.0)).xyz;
        float lambert = dot(dir, f.normalSample);
        if ((isBlend || isLiquid) || isStage)
        {
            _2195 = abs(lambert);
        }
        else
        {
            _2195 = fast::max(0.0, lambert);
        }
        lambert = _2195;
        if (lambert <= 0.0)
        {
            continue;
        }
        float shadow = 1.0;
        int param = i;
        DirectionalLight param_1 = light;
        CommonVertex param_2 = v;
        CommonFragment param_3 = f;
        shadow = sampleDirectionalShadow(param, param_1, param_2, param_3, _230, textureDirectionalShadows, textureDirectionalShadowsSmplr);
        if (shadow <= 0.0)
        {
            continue;
        }
        float3 color = light.color.xyz * light.color.w;
        f.diffuse += ((color * lambert) * shadow);
        float3 param_4 = color * shadow;
        float3 param_5 = dir;
        CommonFragment param_6 = f;
        f.specular += blinnPhong(param_4, param_5, param_6);
    }
}

static inline __attribute__((always_inline))
float voxelOcclusion(thread const float3& texcoord, texture3d<float> textureVoxelOcclusion, sampler textureVoxelOcclusionSmplr)
{
    return textureVoxelOcclusion.sample(textureVoxelOcclusionSmplr, texcoord).x;
}

static inline __attribute__((always_inline))
float voxelExposure(thread const float3& texcoord, texture3d<float> textureVoxelOcclusion, sampler textureVoxelOcclusionSmplr)
{
    return fast::max(0.25, textureVoxelOcclusion.sample(textureVoxelOcclusionSmplr, texcoord).y);
}

static inline __attribute__((always_inline))
float3 ambientLight(thread const CommonVertex& v, constant uniformsBlock& _230, texturecube<float> textureSky, sampler textureSkySmplr, texture3d<float> textureVoxelOcclusion, sampler textureVoxelOcclusionSmplr)
{
    float3 param = v.voxel;
    float occlusion = voxelOcclusion(param, textureVoxelOcclusion, textureVoxelOcclusionSmplr);
    float3 param_1 = v.voxel;
    float exposure = voxelExposure(param_1, textureVoxelOcclusion, textureVoxelOcclusionSmplr);
    float3 sky = textureSky.sample(textureSkySmplr, fast::normalize(v.modelNormal), level(6.0)).xyz;
    return ((powr(float3(2.0) + sky, float3(2.0)) * exposure) * (1.0 - (occlusion * _230.ambientOcclusion))) * float3(_230.ambient);
}

static inline __attribute__((always_inline))
int voxelLightIndex(thread const int& index, const device voxelLightIndicesBlock& _908)
{
    return _908.voxelLightIndices[index];
}

static inline __attribute__((always_inline))
float3 lightColor(thread const Light& l, constant uniformsBlock& _230)
{
    float3 color = (l.color.xyz * l.color.w) * _230.modulate;
    float luma = dot(color, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
    return mix(float3(luma), color, float3(_230.saturation));
}

static inline __attribute__((always_inline))
void cubemapFaceUv(thread const float3& dir, thread int& face, thread float2& faceUv, thread float& ma)
{
    float3 ad = abs(dir);
    bool _1059 = ad.x >= ad.y;
    bool _1067;
    if (_1059)
    {
        _1067 = ad.x >= ad.z;
    }
    else
    {
        _1067 = _1059;
    }
    float sc;
    float tc;
    if (_1067)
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
        bool _1096 = ad.y >= ad.x;
        bool _1104;
        if (_1096)
        {
            _1104 = ad.y >= ad.z;
        }
        else
        {
            _1104 = _1096;
        }
        if (_1104)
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
float sampleShadowAtlas(thread const Light& light, thread const CommonVertex& v, thread const CommonFragment& f, thread const float& atten, constant uniformsBlock& _230, depth2d<float> textureShadowAtlas0, sampler textureShadowAtlas0Smplr, depth2d<float> textureShadowAtlas1, sampler textureShadowAtlas1Smplr, depth2d<float> textureShadowAtlas2, sampler textureShadowAtlas2Smplr, depth2d<float> textureShadowAtlas3, sampler textureShadowAtlas3Smplr, depth2d<float> textureShadowAtlas4, sampler textureShadowAtlas4Smplr, depth2d<float> textureShadowAtlas5, sampler textureShadowAtlas5Smplr)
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
    int _1378;
    if (importance > 0.300000011920928955078125)
    {
        _1378 = 1;
    }
    else
    {
        _1378 = (importance > 0.100000001490116119384765625) ? 2 : 4;
    }
    int numSamples = max(1, (_230.shadowSamples / _1378));
    float s = f.shadowSinCos.x;
    float c = f.shadowSinCos.y;
    float shadow = 0.0;
    int param_8;
    float2 param_9;
    float param_10;
    for (int i = 0; i < numSamples; i++)
    {
        float2 rotated = float2((c * _1456[i].x) - (s * _1456[i].y), (s * _1456[i].x) + (c * _1456[i].y));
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
void fragmentLight(thread const CommonVertex& v, thread CommonFragment& f, thread const Light& light, constant uniformsBlock& _230, constant materialBlock& material, depth2d<float> textureShadowAtlas0, sampler textureShadowAtlas0Smplr, depth2d<float> textureShadowAtlas1, sampler textureShadowAtlas1Smplr, depth2d<float> textureShadowAtlas2, sampler textureShadowAtlas2Smplr, depth2d<float> textureShadowAtlas3, sampler textureShadowAtlas3Smplr, depth2d<float> textureShadowAtlas4, sampler textureShadowAtlas4Smplr, depth2d<float> textureShadowAtlas5, sampler textureShadowAtlas5Smplr)
{
    float3 dir = light.origin.xyz - v.modelPosition;
    float dist = length(dir);
    float radius = light.origin.w;
    float atten = fast::clamp(1.0 - (dist / radius), 0.0, 1.0);
    if (atten <= 0.0)
    {
        return;
    }
    dir = fast::normalize(_230.view * float4(dir, 0.0)).xyz;
    bool isBlend = (material.surface & 112) != int(0u);
    bool isLiquid = (material.surface & 8) != int(0u);
    bool isStage = material.flags != 0;
    float lambert = dot(dir, f.normalSample);
    float _1757;
    if ((isBlend || isLiquid) || isStage)
    {
        _1757 = abs(lambert);
    }
    else
    {
        _1757 = fast::max(0.0, lambert);
    }
    lambert = _1757;
    if ((atten * lambert) <= 0.0)
    {
        return;
    }
    Light param = light;
    float3 color = lightColor(param, _230) * atten;
    Light param_1 = light;
    CommonVertex param_2 = v;
    CommonFragment param_3 = f;
    float param_4 = atten;
    float shadow = sampleShadowAtlas(param_1, param_2, param_3, param_4, _230, textureShadowAtlas0, textureShadowAtlas0Smplr, textureShadowAtlas1, textureShadowAtlas1Smplr, textureShadowAtlas2, textureShadowAtlas2Smplr, textureShadowAtlas3, textureShadowAtlas3Smplr, textureShadowAtlas4, textureShadowAtlas4Smplr, textureShadowAtlas5, textureShadowAtlas5Smplr);
    if (shadow <= 0.0)
    {
        return;
    }
    f.diffuse += ((color * lambert) * shadow);
    float3 param_5 = color * shadow;
    float3 param_6 = dir;
    CommonFragment param_7 = f;
    f.specular += blinnPhong(param_5, param_6, param_7);
}

static inline __attribute__((always_inline))
bool dynamicLightActive(thread const spvUnsafeArray<uint4, 4>& mask, thread const int& j)
{
    return (mask[j >> 7][(j >> 5) & 3] & (1u << uint(j & 31))) != 0u;
}

static inline __attribute__((always_inline))
float3 voxelCaustics(thread const float3& texcoord, constant uniformsBlock& _230, texture3d<float> textureVoxelCaustics, sampler textureVoxelCausticsSmplr)
{
    float3 encoded = textureVoxelCaustics.sample(textureVoxelCausticsSmplr, texcoord).xyz;
    return ((encoded * 2.0) - float3(1.0)) * _230.caustics;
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
    float3 _485 = hash33(param);
    float3 param_1 = pi + float3(1.0, 0.0, 0.0);
    float3 _493 = hash33(param_1);
    float3 param_2 = pi + float3(0.0, 0.0, 1.0);
    float3 _504 = hash33(param_2);
    float3 param_3 = pi + float3(1.0, 0.0, 1.0);
    float3 _512 = hash33(param_3);
    float3 param_4 = pi + float3(0.0, 1.0, 0.0);
    float3 _526 = hash33(param_4);
    float3 param_5 = pi + float3(1.0, 1.0, 0.0);
    float3 _534 = hash33(param_5);
    float3 param_6 = pi + float3(0.0, 1.0, 1.0);
    float3 _545 = hash33(param_6);
    float3 param_7 = pi + float3(1.0);
    float3 _553 = hash33(param_7);
    return mix(mix(mix(dot(pf - float3(0.0), _485), dot(pf - float3(1.0, 0.0, 0.0), _493), w.x), mix(dot(pf - float3(0.0, 0.0, 1.0), _504), dot(pf - float3(1.0, 0.0, 1.0), _512), w.x), w.z), mix(mix(dot(pf - float3(0.0, 1.0, 0.0), _526), dot(pf - float3(1.0, 1.0, 0.0), _534), w.x), mix(dot(pf - float3(0.0, 1.0, 1.0), _545), dot(pf - float3(1.0), _553), w.x), w.z), w.y);
}

static inline __attribute__((always_inline))
void fragmentCaustics(thread const CommonVertex& v, thread CommonFragment& f, constant uniformsBlock& _230, texture3d<float> textureVoxelCaustics, sampler textureVoxelCausticsSmplr)
{
    float3 param = v.voxel;
    float3 causticsSample = voxelCaustics(param, _230, textureVoxelCaustics, textureVoxelCausticsSmplr);
    float causticsStrength = length(causticsSample);
    if (causticsStrength == 0.0)
    {
        return;
    }
    float3 causticsDir = fast::normalize(float3x3(_230.view[0].xyz, _230.view[1].xyz, _230.view[2].xyz) * causticsSample);
    float facing = dot(v.normal, causticsDir);
    float backface = (facing < (-0.25)) ? 0.25 : 1.0;
    f.caustics = causticsStrength * backface;
    if (f.caustics == 0.0)
    {
        return;
    }
    float3 param_1 = (v.modelPosition * 0.0500000007450580596923828125) + float3((float(_230.ticks) / 1000.0) * 0.5);
    float _noise = noise3d(param_1);
    float thickness = 0.0199999995529651641845703125;
    float glow = 5.0;
    _noise = fast::clamp(powr((1.0 - abs(_noise)) + thickness, glow), 0.0, 1.0);
    float3 light = f.ambient + f.diffuse;
    f.diffuse += fast::max(float3(0.0), (light * f.caustics) * _noise);
}

static inline __attribute__((always_inline))
void fragmentLighting(thread const CommonVertex& v, thread CommonFragment& f, constant uniformsBlock& _230, texturecube<float> textureSky, sampler textureSkySmplr, constant materialBlock& material, const device voxelLightDataBlock& _891, const device voxelLightIndicesBlock& _908, texture3d<float> textureVoxelCaustics, sampler textureVoxelCausticsSmplr, texture3d<float> textureVoxelOcclusion, sampler textureVoxelOcclusionSmplr, depth2d<float> textureShadowAtlas0, sampler textureShadowAtlas0Smplr, depth2d<float> textureShadowAtlas1, sampler textureShadowAtlas1Smplr, depth2d<float> textureShadowAtlas2, sampler textureShadowAtlas2Smplr, depth2d<float> textureShadowAtlas3, sampler textureShadowAtlas3Smplr, depth2d<float> textureShadowAtlas4, sampler textureShadowAtlas4Smplr, depth2d<float> textureShadowAtlas5, sampler textureShadowAtlas5Smplr, const device bspLightsBlock& _1858, const device dynamicLightsBlock& _1888, constant meshLocalsBlock& _1895)
{
    CommonVertex param = v;
    f.ambient = ambientLight(param, _230, textureSky, textureSkySmplr, textureVoxelOcclusion, textureVoxelOcclusionSmplr);
    f.diffuse = float3(0.0);
    f.specular = float3(0.0);
    if (_230.editor == 0)
    {
        float3 param_1 = v.modelPosition;
        int3 voxelCoord = voxelXyz(param_1, _230);
        int3 param_2 = voxelCoord;
        int2 data = voxelLightData(param_2, _230, _891);
        Light param_6;
        for (int i = 0; i < data.y; i++)
        {
            int param_3 = data.x + i;
            int index = voxelLightIndex(param_3, _908);
            CommonVertex param_4 = v;
            CommonFragment param_5 = f;
            param_6.origin = _1858.bspLights[index].origin;
            param_6.color = _1858.bspLights[index].color;
            param_6.tile = _1858.bspLights[index].tile;
            fragmentLight(param_4, param_5, param_6, _230, material, textureShadowAtlas0, textureShadowAtlas0Smplr, textureShadowAtlas1, textureShadowAtlas1Smplr, textureShadowAtlas2, textureShadowAtlas2Smplr, textureShadowAtlas3, textureShadowAtlas3Smplr, textureShadowAtlas4, textureShadowAtlas4Smplr, textureShadowAtlas5, textureShadowAtlas5Smplr);
            f = param_5;
        }
    }
    spvUnsafeArray<uint4, 4> param_7;
    Light param_11;
    for (int j = 0; j < _1888.numDynamicLights; j++)
    {
        param_7[0] = _1895.activeDynamicLights[0];
        param_7[1] = _1895.activeDynamicLights[1];
        param_7[2] = _1895.activeDynamicLights[2];
        param_7[3] = _1895.activeDynamicLights[3];
        int param_8 = j;
        if (dynamicLightActive(param_7, param_8))
        {
            CommonVertex param_9 = v;
            CommonFragment param_10 = f;
            param_11.origin = _1888.dynamicLights[j].origin;
            param_11.color = _1888.dynamicLights[j].color;
            param_11.tile = _1888.dynamicLights[j].tile;
            fragmentLight(param_9, param_10, param_11, _230, material, textureShadowAtlas0, textureShadowAtlas0Smplr, textureShadowAtlas1, textureShadowAtlas1Smplr, textureShadowAtlas2, textureShadowAtlas2Smplr, textureShadowAtlas3, textureShadowAtlas3Smplr, textureShadowAtlas4, textureShadowAtlas4Smplr, textureShadowAtlas5, textureShadowAtlas5Smplr);
            f = param_10;
        }
    }
    CommonVertex param_12 = v;
    CommonFragment param_13 = f;
    fragmentCaustics(param_12, param_13, _230, textureVoxelCaustics, textureVoxelCausticsSmplr);
    f = param_13;
}

static inline __attribute__((always_inline))
void fragmentLightingLod(thread const CommonVertex& v, thread CommonFragment& f, constant uniformsBlock& _230, texturecube<float> textureSky, sampler textureSkySmplr, texture2d_array<float> textureMaterial, sampler textureMaterialSmplr, constant materialBlock& material, const device voxelLightDataBlock& _891, const device voxelLightIndicesBlock& _908, texture3d<float> textureVoxelCaustics, sampler textureVoxelCausticsSmplr, texture3d<float> textureVoxelOcclusion, sampler textureVoxelOcclusionSmplr, depth2d<float> textureShadowAtlas0, sampler textureShadowAtlas0Smplr, depth2d<float> textureShadowAtlas1, sampler textureShadowAtlas1Smplr, depth2d<float> textureShadowAtlas2, sampler textureShadowAtlas2Smplr, depth2d<float> textureShadowAtlas3, sampler textureShadowAtlas3Smplr, depth2d<float> textureShadowAtlas4, sampler textureShadowAtlas4Smplr, depth2d<float> textureShadowAtlas5, sampler textureShadowAtlas5Smplr, const device bspLightsBlock& _1858, const device dynamicLightsBlock& _1888, constant meshLocalsBlock& _1895, depth2d_array<float> textureDirectionalShadows, sampler textureDirectionalShadowsSmplr)
{
    float lightingLod = fast::clamp((f.viewDist - _230.lightingDistance) / 128.0, 0.0, 1.0);
    float3 param = v.modelPosition;
    float angle = randomAngle(param);
    f.shadowSinCos = float2(sin(angle), cos(angle));
    if (lightingLod >= 1.0)
    {
        f.ambient = v.ambient;
        f.diffuse = v.diffuse;
        f.specular = float3(0.0);
        if (_230.numDirectionalLights > 0)
        {
            CommonVertex param_1 = v;
            CommonFragment param_2 = f;
            sampleFragmentMaterial(param_1, param_2, textureMaterial, textureMaterialSmplr, material);
            f = param_2;
            CommonVertex param_3 = v;
            CommonFragment param_4 = f;
            fragmentDirectionalLighting(param_3, param_4, _230, material, textureDirectionalShadows, textureDirectionalShadowsSmplr);
            f = param_4;
        }
        return;
    }
    CommonVertex param_5 = v;
    CommonFragment param_6 = f;
    sampleFragmentMaterial(param_5, param_6, textureMaterial, textureMaterialSmplr, material);
    f = param_6;
    CommonVertex param_7 = v;
    CommonFragment param_8 = f;
    fragmentLighting(param_7, param_8, _230, textureSky, textureSkySmplr, material, _891, _908, textureVoxelCaustics, textureVoxelCausticsSmplr, textureVoxelOcclusion, textureVoxelOcclusionSmplr, textureShadowAtlas0, textureShadowAtlas0Smplr, textureShadowAtlas1, textureShadowAtlas1Smplr, textureShadowAtlas2, textureShadowAtlas2Smplr, textureShadowAtlas3, textureShadowAtlas3Smplr, textureShadowAtlas4, textureShadowAtlas4Smplr, textureShadowAtlas5, textureShadowAtlas5Smplr, _1858, _1888, _1895);
    f = param_8;
    f.ambient = mix(f.ambient, v.ambient, float3(lightingLod));
    f.diffuse = mix(f.diffuse, v.diffuse, float3(lightingLod));
    f.specular *= (1.0 - lightingLod);
    CommonVertex param_9 = v;
    CommonFragment param_10 = f;
    fragmentDirectionalLighting(param_9, param_10, _230, material, textureDirectionalShadows, textureDirectionalShadowsSmplr);
    f = param_10;
}

static inline __attribute__((always_inline))
void meshFragmentLighting(thread const CommonVertex& vertex0, thread CommonFragment& fragment0, constant uniformsBlock& _230, texturecube<float> textureSky, sampler textureSkySmplr, texture2d_array<float> textureMaterial, sampler textureMaterialSmplr, constant materialBlock& material, const device voxelLightDataBlock& _891, const device voxelLightIndicesBlock& _908, texture3d<float> textureVoxelCaustics, sampler textureVoxelCausticsSmplr, texture3d<float> textureVoxelOcclusion, sampler textureVoxelOcclusionSmplr, depth2d<float> textureShadowAtlas0, sampler textureShadowAtlas0Smplr, depth2d<float> textureShadowAtlas1, sampler textureShadowAtlas1Smplr, depth2d<float> textureShadowAtlas2, sampler textureShadowAtlas2Smplr, depth2d<float> textureShadowAtlas3, sampler textureShadowAtlas3Smplr, depth2d<float> textureShadowAtlas4, sampler textureShadowAtlas4Smplr, depth2d<float> textureShadowAtlas5, sampler textureShadowAtlas5Smplr, const device bspLightsBlock& _1858, const device dynamicLightsBlock& _1888, constant meshLocalsBlock& _1895, depth2d_array<float> textureDirectionalShadows, sampler textureDirectionalShadowsSmplr)
{
    CommonVertex param = vertex0;
    CommonFragment param_1 = fragment0;
    fragmentLightingLod(param, param_1, _230, textureSky, textureSkySmplr, textureMaterial, textureMaterialSmplr, material, _891, _908, textureVoxelCaustics, textureVoxelCausticsSmplr, textureVoxelOcclusion, textureVoxelOcclusionSmplr, textureShadowAtlas0, textureShadowAtlas0Smplr, textureShadowAtlas1, textureShadowAtlas1Smplr, textureShadowAtlas2, textureShadowAtlas2Smplr, textureShadowAtlas3, textureShadowAtlas3Smplr, textureShadowAtlas4, textureShadowAtlas4Smplr, textureShadowAtlas5, textureShadowAtlas5Smplr, _1858, _1888, _1895, textureDirectionalShadows, textureDirectionalShadowsSmplr);
    fragment0 = param_1;
}

static inline __attribute__((always_inline))
float fogFactor(thread const float& dist, constant uniformsBlock& _230)
{
    return _230.fogColor.w * smoothstep(_230.fogParams.x, fast::max(_230.fogParams.y, _230.fogParams.x + 1.0), dist);
}

static inline __attribute__((always_inline))
float3 viewOrigin(constant uniformsBlock& _230)
{
    return -(transpose(float3x3(_230.view[0].xyz, _230.view[1].xyz, _230.view[2].xyz)) * _230.view[3].xyz);
}

static inline __attribute__((always_inline))
float3 skyColor(thread const float3& position, constant uniformsBlock& _230, texturecube<float> textureSky, sampler textureSkySmplr)
{
    float3 dir = position - viewOrigin(_230);
    return textureSky.sample(textureSkySmplr, float3(-dir.x, dir.y, dir.z)).xyz;
}

static inline __attribute__((always_inline))
float distanceFactor(thread const float3& eye, thread const float3& position, constant uniformsBlock& _230)
{
    if (_230.fogHorizon.y <= 0.0)
    {
        return 0.0;
    }
    return smoothstep(_230.fogHorizon.x, fast::max(_230.fogHorizon.y, _230.fogHorizon.x + 1.0), distance(eye, position));
}

static inline __attribute__((always_inline))
float edgeFactor(thread const float3& eye, thread const float3& position, constant uniformsBlock& _230)
{
    if (_230.fogParams.w <= 0.0)
    {
        return 0.0;
    }
    float density = 0.0;
    for (int i = 0; i < 16; i++)
    {
        float2 p = mix(eye.xy, position.xy, float2((float(i) + 0.5) / 16.0));
        float2 inside = fast::min(p - _230.fogBounds.xy, _230.fogBounds.zw - p);
        density += (1.0 - smoothstep(0.0, _230.fogParams.w, fast::min(inside.x, inside.y)));
    }
    float depth = (((6.0 * density) / 16.0) * distance(eye.xy, position.xy)) / _230.fogParams.w;
    return 1.0 - exp(-depth);
}

static inline __attribute__((always_inline))
float horizonFactor(thread const float3& position, constant uniformsBlock& _230)
{
    if (_230.fogColor.w <= 0.0)
    {
        return 0.0;
    }
    float3 eye = viewOrigin(_230);
    float3 param = eye;
    float3 param_1 = position;
    float3 param_2 = eye;
    float3 param_3 = position;
    return _230.fogColor.w * fast::max(distanceFactor(param, param_1, _230), edgeFactor(param_2, param_3, _230));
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
void fogMaterialStage(thread float4& color, thread const float& viewDist, thread const float3& modelPosition, constant uniformsBlock& _230, texturecube<float> textureSky, sampler textureSkySmplr, constant materialBlock& material)
{
    float param = viewDist;
    float fog = fogFactor(param, _230);
    float3 param_1 = modelPosition;
    float horizon = horizonFactor(param_1, _230);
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
        float4 _794 = color;
        float3 _801 = mix(_794.xyz, _230.fogColor.xyz, float3(fog));
        color.x = _801.x;
        color.y = _801.y;
        color.z = _801.z;
        float4 _808 = color;
        float3 param_2 = modelPosition;
        float3 _815 = mix(_808.xyz, skyColor(param_2, _230, textureSky, textureSkySmplr), float3(horizon));
        color.x = _815.x;
        color.y = _815.y;
        color.z = _815.z;
    }
    else
    {
        color = mix(float4(float3(material.neutralColor), material.neutralAlpha), color, float4(((1.0 - fog) * (1.0 - horizon)) * fade));
    }
}

fragment main0_out main0(main0_in in [[stage_in]], constant uniformsBlock& _230 [[buffer(0)]], constant meshLocalsBlock& _1895 [[buffer(1)]], constant materialBlock& material [[buffer(2)]], const device bspLightsBlock& _1858 [[buffer(3)]], const device dynamicLightsBlock& _1888 [[buffer(4)]], const device voxelLightDataBlock& _891 [[buffer(5)]], const device voxelLightIndicesBlock& _908 [[buffer(6)]], texture2d_array<float> textureMaterial [[texture(0)]], depth2d<float> textureShadowAtlas0 [[texture(1)]], depth2d<float> textureShadowAtlas1 [[texture(2)]], depth2d<float> textureShadowAtlas2 [[texture(3)]], depth2d<float> textureShadowAtlas3 [[texture(4)]], depth2d<float> textureShadowAtlas4 [[texture(5)]], depth2d<float> textureShadowAtlas5 [[texture(6)]], texture3d<float> textureVoxelCaustics [[texture(7)]], texture3d<float> textureVoxelOcclusion [[texture(8)]], texturecube<float> textureSky [[texture(9)]], texture2d<float> textureStage [[texture(10)]], texture2d<float> textureStageNext [[texture(11)]], depth2d_array<float> textureDirectionalShadows [[texture(12)]], sampler textureMaterialSmplr [[sampler(0)]], sampler textureShadowAtlas0Smplr [[sampler(1)]], sampler textureShadowAtlas1Smplr [[sampler(2)]], sampler textureShadowAtlas2Smplr [[sampler(3)]], sampler textureShadowAtlas3Smplr [[sampler(4)]], sampler textureShadowAtlas4Smplr [[sampler(5)]], sampler textureShadowAtlas5Smplr [[sampler(6)]], sampler textureVoxelCausticsSmplr [[sampler(7)]], sampler textureVoxelOcclusionSmplr [[sampler(8)]], sampler textureSkySmplr [[sampler(9)]], sampler textureStageSmplr [[sampler(10)]], sampler textureStageNextSmplr [[sampler(11)]], sampler textureDirectionalShadowsSmplr [[sampler(12)]], float4 gl_FragCoord [[position]])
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
    bool _2414 = in.inDissolve > 0.0;
    bool _2423;
    CommonFragment fragment0;
    if (_2414)
    {
        float2 param = gl_FragCoord.xy;
        _2423 = dither(param) < in.inDissolve;
    }
    else
    {
        _2423 = _2414;
    }
    if (_2423)
    {
        discard_fragment();
    }
    if (_230.wireframe != 0)
    {
        out.outColor = float4(1.0);
        return out;
    }
    fragment0.viewDir = fast::normalize(-vertex0.position);
    fragment0.viewDist = length(vertex0.position);
    fragment0.parallax = vertex0.diffusemap;
    if (material.flags == 0)
    {
        float2 param_1 = fragment0.parallax;
        fragment0.diffuseSample = sampleMaterialDiffuse(param_1, textureMaterial, textureMaterialSmplr);
        if ((material.surface & 1024) == 1024)
        {
            if (fragment0.diffuseSample.w < material.alphaTest)
            {
                discard_fragment();
            }
        }
        float2 param_2 = fragment0.parallax;
        float4 tintmap = sampleMaterialTint(param_2, textureMaterial, textureMaterialSmplr);
        float4 _2492 = fragment0.diffuseSample;
        float3 _2494 = _2492.xyz * (1.0 - tintmap.w);
        fragment0.diffuseSample.x = _2494.x;
        fragment0.diffuseSample.y = _2494.y;
        fragment0.diffuseSample.z = _2494.z;
        float4 _2511 = fragment0.diffuseSample;
        float3 _2513 = _2511.xyz + ((material.tintColors[0] * tintmap.x).xyz * tintmap.w);
        fragment0.diffuseSample.x = _2513.x;
        fragment0.diffuseSample.y = _2513.y;
        fragment0.diffuseSample.z = _2513.z;
        float4 _2530 = fragment0.diffuseSample;
        float3 _2532 = _2530.xyz + ((material.tintColors[1] * tintmap.y).xyz * tintmap.w);
        fragment0.diffuseSample.x = _2532.x;
        fragment0.diffuseSample.y = _2532.y;
        fragment0.diffuseSample.z = _2532.z;
        float4 _2549 = fragment0.diffuseSample;
        float3 _2551 = _2549.xyz + ((material.tintColors[2] * tintmap.z).xyz * tintmap.w);
        fragment0.diffuseSample.x = _2551.x;
        fragment0.diffuseSample.y = _2551.y;
        fragment0.diffuseSample.z = _2551.z;
        if (_230.drawVoxels == 2)
        {
            float3 param_3 = vertex0.modelPosition;
            float3 param_4 = fragment0.diffuseSample.xyz;
            float3 _2570 = voxelHeatTint(param_3, param_4, _230, _891);
            fragment0.diffuseSample.x = _2570.x;
            fragment0.diffuseSample.y = _2570.y;
            fragment0.diffuseSample.z = _2570.z;
        }
        out.outColor = fragment0.diffuseSample * vertex0.color;
        CommonVertex param_5 = vertex0;
        CommonFragment param_6 = fragment0;
        meshFragmentLighting(param_5, param_6, _230, textureSky, textureSkySmplr, textureMaterial, textureMaterialSmplr, material, _891, _908, textureVoxelCaustics, textureVoxelCausticsSmplr, textureVoxelOcclusion, textureVoxelOcclusionSmplr, textureShadowAtlas0, textureShadowAtlas0Smplr, textureShadowAtlas1, textureShadowAtlas1Smplr, textureShadowAtlas2, textureShadowAtlas2Smplr, textureShadowAtlas3, textureShadowAtlas3Smplr, textureShadowAtlas4, textureShadowAtlas4Smplr, textureShadowAtlas5, textureShadowAtlas5Smplr, _1858, _1888, _1895, textureDirectionalShadows, textureDirectionalShadowsSmplr);
        fragment0 = param_6;
        float4 _2593 = out.outColor;
        float3 _2595 = _2593.xyz * (fragment0.ambient + fragment0.diffuse);
        out.outColor.x = _2595.x;
        out.outColor.y = _2595.y;
        out.outColor.z = _2595.z;
        float4 _2604 = out.outColor;
        float3 _2606 = _2604.xyz + fragment0.specular;
        out.outColor.x = _2606.x;
        out.outColor.y = _2606.y;
        out.outColor.z = _2606.z;
        float4 _2613 = out.outColor;
        float param_7 = fragment0.viewDist;
        float3 _2623 = mix(_2613.xyz, _230.fogColor.xyz, float3(fogFactor(param_7, _230)));
        out.outColor.x = _2623.x;
        out.outColor.y = _2623.y;
        out.outColor.z = _2623.z;
        float4 _2630 = out.outColor;
        float3 param_8 = vertex0.modelPosition;
        float3 param_9 = vertex0.modelPosition;
        float3 _2641 = mix(_2630.xyz, skyColor(param_8, _230, textureSky, textureSkySmplr), float3(horizonFactor(param_9, _230)));
        out.outColor.x = _2641.x;
        out.outColor.y = _2641.y;
        out.outColor.z = _2641.z;
    }
    else
    {
        float2 param_10 = fragment0.parallax;
        fragment0.diffuseSample = sampleMaterialStage(param_10, material, textureStage, textureStageSmplr, textureStageNext, textureStageNextSmplr) * vertex0.color;
        if (_230.drawVoxels == 2)
        {
            float3 param_11 = vertex0.modelPosition;
            float3 param_12 = fragment0.diffuseSample.xyz;
            float3 _2669 = voxelHeatTint(param_11, param_12, _230, _891);
            fragment0.diffuseSample.x = _2669.x;
            fragment0.diffuseSample.y = _2669.y;
            fragment0.diffuseSample.z = _2669.z;
        }
        out.outColor = fragment0.diffuseSample;
        if ((material.flags & 65536) == 65536)
        {
            CommonVertex param_13 = vertex0;
            CommonFragment param_14 = fragment0;
            meshFragmentLighting(param_13, param_14, _230, textureSky, textureSkySmplr, textureMaterial, textureMaterialSmplr, material, _891, _908, textureVoxelCaustics, textureVoxelCausticsSmplr, textureVoxelOcclusion, textureVoxelOcclusionSmplr, textureShadowAtlas0, textureShadowAtlas0Smplr, textureShadowAtlas1, textureShadowAtlas1Smplr, textureShadowAtlas2, textureShadowAtlas2Smplr, textureShadowAtlas3, textureShadowAtlas3Smplr, textureShadowAtlas4, textureShadowAtlas4Smplr, textureShadowAtlas5, textureShadowAtlas5Smplr, _1858, _1888, _1895, textureDirectionalShadows, textureDirectionalShadowsSmplr);
            fragment0 = param_14;
            float4 _2700 = out.outColor;
            float3 _2702 = _2700.xyz * mix(float3(1.0), fragment0.ambient + fragment0.diffuse, float3(material.lighting));
            out.outColor.x = _2702.x;
            out.outColor.y = _2702.y;
            out.outColor.z = _2702.z;
            float4 _2714 = out.outColor;
            float3 _2716 = _2714.xyz + (fragment0.specular * material.lighting);
            out.outColor.x = _2716.x;
            out.outColor.y = _2716.y;
            out.outColor.z = _2716.z;
        }
        if ((material.flags & 262144) == 262144)
        {
            float4 _2737 = out.outColor;
            float3 _2739 = _2737.xyz + (fragment0.diffuseSample.xyz * material.emissive);
            out.outColor.x = _2739.x;
            out.outColor.y = _2739.y;
            out.outColor.z = _2739.z;
        }
        float4 param_15 = out.outColor;
        float param_16 = fragment0.viewDist;
        float3 param_17 = vertex0.modelPosition;
        fogMaterialStage(param_15, param_16, param_17, _230, textureSky, textureSkySmplr, material);
        out.outColor = param_15;
    }
    if (_230.drawVoxels == 1)
    {
        float3 param_18 = vertex0.modelPosition;
        float3 _2764 = voxelHeat(param_18, _230, _891);
        out.outColor.x = _2764.x;
        out.outColor.y = _2764.y;
        out.outColor.z = _2764.z;
    }
    return out;
}

