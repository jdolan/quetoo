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

// Returns the determinant of a 2x2 matrix.
static inline __attribute__((always_inline))
float spvDet2x2(float a1, float a2, float b1, float b2)
{
    return a1 * b2 - b1 * a2;
}

// Returns the determinant of a 3x3 matrix.
static inline __attribute__((always_inline))
float spvDet3x3(float a1, float a2, float a3, float b1, float b2, float b3, float c1, float c2, float c3)
{
    return a1 * spvDet2x2(b2, b3, c2, c3) - b1 * spvDet2x2(a2, a3, c2, c3) + c1 * spvDet2x2(a2, a3, b2, b3);
}

// Returns the inverse of a matrix, by using the algorithm of calculating the classical
// adjoint and dividing by the determinant. The contents of the matrix are changed.
static inline __attribute__((always_inline))
float4x4 spvInverse4x4(float4x4 m)
{
    float4x4 adj;	// The adjoint matrix (inverse after dividing by determinant)

    // Create the transpose of the cofactors, as the classical adjoint of the matrix.
    adj[0][0] =  spvDet3x3(m[1][1], m[1][2], m[1][3], m[2][1], m[2][2], m[2][3], m[3][1], m[3][2], m[3][3]);
    adj[0][1] = -spvDet3x3(m[0][1], m[0][2], m[0][3], m[2][1], m[2][2], m[2][3], m[3][1], m[3][2], m[3][3]);
    adj[0][2] =  spvDet3x3(m[0][1], m[0][2], m[0][3], m[1][1], m[1][2], m[1][3], m[3][1], m[3][2], m[3][3]);
    adj[0][3] = -spvDet3x3(m[0][1], m[0][2], m[0][3], m[1][1], m[1][2], m[1][3], m[2][1], m[2][2], m[2][3]);

    adj[1][0] = -spvDet3x3(m[1][0], m[1][2], m[1][3], m[2][0], m[2][2], m[2][3], m[3][0], m[3][2], m[3][3]);
    adj[1][1] =  spvDet3x3(m[0][0], m[0][2], m[0][3], m[2][0], m[2][2], m[2][3], m[3][0], m[3][2], m[3][3]);
    adj[1][2] = -spvDet3x3(m[0][0], m[0][2], m[0][3], m[1][0], m[1][2], m[1][3], m[3][0], m[3][2], m[3][3]);
    adj[1][3] =  spvDet3x3(m[0][0], m[0][2], m[0][3], m[1][0], m[1][2], m[1][3], m[2][0], m[2][2], m[2][3]);

    adj[2][0] =  spvDet3x3(m[1][0], m[1][1], m[1][3], m[2][0], m[2][1], m[2][3], m[3][0], m[3][1], m[3][3]);
    adj[2][1] = -spvDet3x3(m[0][0], m[0][1], m[0][3], m[2][0], m[2][1], m[2][3], m[3][0], m[3][1], m[3][3]);
    adj[2][2] =  spvDet3x3(m[0][0], m[0][1], m[0][3], m[1][0], m[1][1], m[1][3], m[3][0], m[3][1], m[3][3]);
    adj[2][3] = -spvDet3x3(m[0][0], m[0][1], m[0][3], m[1][0], m[1][1], m[1][3], m[2][0], m[2][1], m[2][3]);

    adj[3][0] = -spvDet3x3(m[1][0], m[1][1], m[1][2], m[2][0], m[2][1], m[2][2], m[3][0], m[3][1], m[3][2]);
    adj[3][1] =  spvDet3x3(m[0][0], m[0][1], m[0][2], m[2][0], m[2][1], m[2][2], m[3][0], m[3][1], m[3][2]);
    adj[3][2] = -spvDet3x3(m[0][0], m[0][1], m[0][2], m[1][0], m[1][1], m[1][2], m[3][0], m[3][1], m[3][2]);
    adj[3][3] =  spvDet3x3(m[0][0], m[0][1], m[0][2], m[1][0], m[1][1], m[1][2], m[2][0], m[2][1], m[2][2]);

    // Calculate the determinant as a combination of the cofactors of the first row.
    float det = (adj[0][0] * m[0][0]) + (adj[0][1] * m[1][0]) + (adj[0][2] * m[2][0]) + (adj[0][3] * m[3][0]);

    // Divide the classical adjoint matrix by the determinant.
    // If determinant is zero, matrix is not invertable, so leave it unchanged.
    return (det != 0.0f) ? (adj * (1.0f / det)) : m;
}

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

struct Light
{
    float4 origin;
    float4 color;
    float2 tile;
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

struct localsBlock
{
    float4x4 model;
    float lerp;
    float padding0;
    float padding1;
    float padding2;
    float4 color;
    uint4 activeDynamicLights[4];
    float4x4 viewModel;
};

constant spvUnsafeArray<float, 8> _520 = spvUnsafeArray<float, 8>({ 0.125, 0.25, 0.375, 0.5, 0.625, 0.75, 0.875, 1.0 });

struct main0_out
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
    float outOcclusion [[user(locn13)]];
    float4 gl_Position [[position, invariant]];
};

struct main0_in
{
    float3 inPosition [[attribute(0)]];
    float3 inNormal [[attribute(1)]];
    float3 inTangent [[attribute(2)]];
    float3 inBitangent [[attribute(3)]];
    float2 inDiffusemap [[attribute(4)]];
    float3 inNextPosition [[attribute(5)]];
    float3 inNextNormal [[attribute(6)]];
    float3 inNextTangent [[attribute(7)]];
    float3 inNextBitangent [[attribute(8)]];
    float inOcclusion [[attribute(12)]];
};

static inline __attribute__((always_inline))
void stageTransform(thread float3& position, thread const float3& normal, thread const float3& tangent, thread const float3& bitangent, constant materialBlock& material)
{
    if ((material.flags & 1048576) == 1048576)
    {
        position += (normal * material.shell);
    }
}

static inline __attribute__((always_inline))
float3 voxelUvw(thread const float3& position, constant uniformsBlock& _233)
{
    return (position - _233.voxels.mins.xyz) / (_233.voxels.maxs.xyz - _233.voxels.mins.xyz);
}

static inline __attribute__((always_inline))
float surfaceAlpha(thread const int& surface)
{
    if ((surface & 16) == 16)
    {
        return 0.3300000131130218505859375;
    }
    return ((surface & 32) == 32) ? 0.660000026226043701171875 : 1.0;
}

static inline __attribute__((always_inline))
void stageVertex(thread const float3& inPosition, thread const float3& position, thread const float3& normal, thread const float4x4& viewModel, thread CommonVertex& vertex0, constant materialBlock& material, constant uniformsBlock& _233)
{
    bool _164 = (material.flags & 16384) == 16384;
    bool _173;
    if (_164)
    {
        _173 = (material.flags & 6291456) == 0;
    }
    else
    {
        _173 = _164;
    }
    bool envmap = _173;
    if (envmap)
    {
        float3 eye = spvInverse4x4(viewModel)[3].xyz;
        float3 viewer = fast::normalize(eye - position);
        float3 n = fast::normalize(normal);
        float3 reflected = ((n * 2.0) * dot(n, viewer)) - viewer;
        vertex0.diffusemap = float2(0.5 + (reflected.y * 0.5), 0.5 - (reflected.z * 0.5));
    }
    if ((material.flags & 256) == 256)
    {
        float p = 1.0 + ((sin(((float(_233.ticks) * 0.001000000047497451305389404296875) * material.stretch.y) * 3.1415927410125732421875) * material.stretch.x) * 0.5);
        float2x2 matrix;
        matrix[0].x = p;
        matrix[1].x = 0.0;
        float2 translate;
        translate.x = material.stOrigin.x - (material.stOrigin.x * p);
        matrix[0].y = 0.0;
        matrix[1].y = p;
        translate.y = material.stOrigin.y - (material.stOrigin.y * p);
        vertex0.diffusemap.x = ((vertex0.diffusemap.x * matrix[0].x) + (vertex0.diffusemap.y * matrix[1].x)) + translate.x;
        vertex0.diffusemap.y = ((vertex0.diffusemap.x * matrix[0].y) + (vertex0.diffusemap.y * matrix[1].y)) + translate.y;
    }
    if ((material.flags & 128) == 128)
    {
        float theta = ((float(_233.ticks) * 0.001000000047497451305389404296875) * material.rotate) * 6.283185482025146484375;
        float2 _331;
        if (envmap)
        {
            _331 = float2(0.5);
        }
        else
        {
            _331 = material.stOrigin;
        }
        float2 stOrigin = _331;
        vertex0.diffusemap -= stOrigin;
        vertex0.diffusemap = float2x2(float2(cos(theta), -sin(theta)), float2(sin(theta), cos(theta))) * vertex0.diffusemap;
        vertex0.diffusemap += stOrigin;
    }
    if ((material.flags & 8) == 8)
    {
        vertex0.diffusemap.x += ((material.scroll.x * float(_233.ticks)) * 0.001000000047497451305389404296875);
    }
    if ((material.flags & 16) == 16)
    {
        vertex0.diffusemap.y += ((material.scroll.y * float(_233.ticks)) * 0.001000000047497451305389404296875);
    }
    if ((material.flags & 32) == 32)
    {
        vertex0.diffusemap.x *= material.scale.x;
    }
    if ((material.flags & 64) == 64)
    {
        vertex0.diffusemap.y *= material.scale.y;
    }
    if ((material.flags & 4) == 4)
    {
        vertex0.color = material.color;
    }
    if ((material.flags & 512) == 512)
    {
        vertex0.color.w *= ((sin((((float(_233.ticks) * 0.001000000047497451305389404296875) + material.drift) * material.pulse) * 3.1415927410125732421875) + 1.0) * 0.5);
    }
    if ((material.flags & 4096) == 4096)
    {
        float z = fast::clamp(inPosition.z, material.terrain.x, material.terrain.y);
        vertex0.color.w *= ((z - material.terrain.x) / (material.terrain.y - material.terrain.x));
    }
    if ((material.flags & 8192) == 8192)
    {
        int index = (int(inPosition.x) + int(inPosition.y)) + int(inPosition.z);
        vertex0.color.w *= (_520[spvSMod(index, 8)] * material.dirtmap);
    }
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
float3 lightColor(thread const float4& light, constant uniformsBlock& _233)
{
    float3 color = (light.xyz * light.w) * _233.modulate;
    return mix(float3(dot(color, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), color, float3(_233.saturation));
}

static inline __attribute__((always_inline))
float3 directionalLightColor(thread const int& i, constant uniformsBlock& _233)
{
    float4 param = _233.directionalLights[i].color;
    float3 param_1 = lightColor(param, _233);
    return toLinear(param_1);
}

static inline __attribute__((always_inline))
float3 groundLight(constant uniformsBlock& _233)
{
    float3 light = float3(0.0);
    for (int i = 0; i < _233.numDirectionalLights; i++)
    {
        int param = i;
        light += (directionalLightColor(param, _233) * fast::max(_233.directionalLights[i].direction.z, 0.0));
    }
    return light * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375);
}

static inline __attribute__((always_inline))
float3 hemisphereAmbient(thread const float3& sky, thread const float& up, thread const float3& voxel, constant uniformsBlock& _233, texture3d<float> textureVoxelOcclusion, sampler textureVoxelOcclusionSmplr)
{
    float above = 0.5 + (0.5 * up);
    float3 param = voxel;
    float3 param_1 = voxel;
    float scale = voxelExposure(param, textureVoxelOcclusion, textureVoxelOcclusionSmplr) * (1.0 - (voxelOcclusion(param_1, textureVoxelOcclusion, textureVoxelOcclusionSmplr) * _233.ambientOcclusion));
    float3 param_2 = (powr(float3(2.0) + sky, float3(2.0)) * float3(_233.ambient)) * scale;
    float3 skyLight = toLinear(param_2);
    float3 param_3 = float3(scale);
    float3 ground = groundLight(_233) * toLinear(param_3);
    return (skyLight * mix(0.5, 1.0, above)) + (ground * (1.0 - above));
}

static inline __attribute__((always_inline))
float3 ambientLight(thread const CommonVertex& v, constant uniformsBlock& _233, texture3d<float> textureVoxelOcclusion, sampler textureVoxelOcclusionSmplr, texturecube<float> textureSky, sampler textureSkySmplr)
{
    float3 normal = fast::normalize(v.modelNormal);
    float3 param = textureSky.sample(textureSkySmplr, normal, level(6.0)).xyz;
    float param_1 = normal.z;
    float3 param_2 = v.voxel;
    return hemisphereAmbient(param, param_1, param_2, _233, textureVoxelOcclusion, textureVoxelOcclusionSmplr);
}

static inline __attribute__((always_inline))
int3 voxelXyz(thread const float3& position, constant uniformsBlock& _233)
{
    float3 pos = position - _233.voxels.mins.xyz;
    int3 voxel = int3(floor((pos / float3(32.0)) + float3(0.001000000047497451305389404296875)));
    return clamp(voxel, int3(0), int3(_233.voxels.size.xyz) - int3(1));
}

static inline __attribute__((always_inline))
int2 voxelLightData(thread const int3& voxel, constant uniformsBlock& _233, const device voxelLightDataBlock& _596)
{
    int index = (((voxel.z * int(_233.voxels.size.y)) + voxel.y) * int(_233.voxels.size.x)) + voxel.x;
    return int2(_596.voxelLightDataElements[(index * 2) + 0], _596.voxelLightDataElements[(index * 2) + 1]);
}

static inline __attribute__((always_inline))
int voxelLightIndex(thread const int& index, const device voxelLightIndicesBlock& _613)
{
    return _613.voxelLightIndices[index];
}

static inline __attribute__((always_inline))
float3 linearLightColor(thread const Light& l, thread const float& atten, constant uniformsBlock& _233)
{
    float4 param = l.color;
    float3 param_1 = lightColor(param, _233) * atten;
    return toLinear(param_1);
}

static inline __attribute__((always_inline))
float3 vertexLight(thread const CommonVertex& v, thread const Light& light, constant materialBlock& material, constant uniformsBlock& _233)
{
    float3 lightDir = light.origin.xyz - v.modelPosition;
    float dist = length(lightDir);
    float radius = light.origin.w;
    float atten = fast::clamp(1.0 - (dist / radius), 0.0, 1.0);
    if (atten <= 0.0)
    {
        return float3(0.0);
    }
    lightDir = fast::normalize(lightDir);
    float lambert = dot(v.modelNormal, lightDir);
    float _859;
    if ((material.surface & 120) != int(0u))
    {
        _859 = abs(lambert);
    }
    else
    {
        _859 = fast::max(0.0, lambert);
    }
    lambert = _859;
    Light param = light;
    float param_1 = atten;
    return linearLightColor(param, param_1, _233) * lambert;
}

static inline __attribute__((always_inline))
bool dynamicLightActive(thread const spvUnsafeArray<uint4, 4>& mask, thread const int& j)
{
    return (mask[j >> 7][(j >> 5) & 3] & (1u << uint(j & 31))) != 0u;
}

static inline __attribute__((always_inline))
float3 voxelCaustics(thread const float3& texcoord, constant uniformsBlock& _233, texture3d<float> textureVoxelCaustics, sampler textureVoxelCausticsSmplr)
{
    float3 encoded = textureVoxelCaustics.sample(textureVoxelCausticsSmplr, texcoord, level(0.0)).xyz;
    return ((encoded * 2.0) - float3(1.0)) * _233.caustics;
}

static inline __attribute__((always_inline))
void vertexCaustics(thread CommonVertex& v, constant uniformsBlock& _233, texture3d<float> textureVoxelCaustics, sampler textureVoxelCausticsSmplr)
{
    float3 param = v.voxel;
    v.caustics = length(voxelCaustics(param, _233, textureVoxelCaustics, textureVoxelCausticsSmplr));
}

static inline __attribute__((always_inline))
void vertexLighting(thread CommonVertex& v, constant materialBlock& material, constant uniformsBlock& _233, const device voxelLightDataBlock& _596, const device voxelLightIndicesBlock& _613, texture3d<float> textureVoxelCaustics, sampler textureVoxelCausticsSmplr, texture3d<float> textureVoxelOcclusion, sampler textureVoxelOcclusionSmplr, texturecube<float> textureSky, sampler textureSkySmplr, const device bspLightsBlock& _927, const device dynamicLightsBlock& _958, constant localsBlock& _965)
{
    CommonVertex param = v;
    v.ambient = ambientLight(param, _233, textureVoxelOcclusion, textureVoxelOcclusionSmplr, textureSky, textureSkySmplr);
    v.diffuse = float3(0.0);
    if (_233.editor == 0)
    {
        float3 param_1 = v.modelPosition;
        int3 voxelCoord = voxelXyz(param_1, _233);
        int3 param_2 = voxelCoord;
        int2 data = voxelLightData(param_2, _233, _596);
        Light param_5;
        for (int i = 0; i < data.y; i++)
        {
            int param_3 = data.x + i;
            int index = voxelLightIndex(param_3, _613);
            CommonVertex param_4 = v;
            param_5.origin = _927.bspLights[index].origin;
            param_5.color = _927.bspLights[index].color;
            param_5.tile = _927.bspLights[index].tile;
            v.diffuse += vertexLight(param_4, param_5, material, _233);
        }
    }
    spvUnsafeArray<uint4, 4> param_6;
    Light param_9;
    for (int j = 0; j < _958.numDynamicLights; j++)
    {
        param_6[0] = _965.activeDynamicLights[0];
        param_6[1] = _965.activeDynamicLights[1];
        param_6[2] = _965.activeDynamicLights[2];
        param_6[3] = _965.activeDynamicLights[3];
        int param_7 = j;
        if (dynamicLightActive(param_6, param_7))
        {
            CommonVertex param_8 = v;
            param_9.origin = _958.dynamicLights[j].origin;
            param_9.color = _958.dynamicLights[j].color;
            param_9.tile = _958.dynamicLights[j].tile;
            v.diffuse += vertexLight(param_8, param_9, material, _233);
        }
    }
    CommonVertex param_10 = v;
    vertexCaustics(param_10, _233, textureVoxelCaustics, textureVoxelCausticsSmplr);
    v = param_10;
}

vertex main0_out main0(main0_in in [[stage_in]], constant uniformsBlock& _233 [[buffer(0)]], constant localsBlock& _965 [[buffer(1)]], constant materialBlock& material [[buffer(2)]], const device bspLightsBlock& _927 [[buffer(3)]], const device dynamicLightsBlock& _958 [[buffer(4)]], const device voxelLightDataBlock& _596 [[buffer(5)]], const device voxelLightIndicesBlock& _613 [[buffer(6)]], texture3d<float> textureVoxelCaustics [[texture(0)]], texture3d<float> textureVoxelOcclusion [[texture(1)]], texturecube<float> textureSky [[texture(2)]], sampler textureVoxelCausticsSmplr [[sampler(0)]], sampler textureVoxelOcclusionSmplr [[sampler(1)]], sampler textureSkySmplr [[sampler(2)]])
{
    main0_out out = {};
    CommonVertex vertex0 = {};
    float4 position = float4(mix(in.inPosition, in.inNextPosition, float3(_965.lerp)), 1.0);
    float4 normal = float4(mix(in.inNormal, in.inNextNormal, float3(_965.lerp)), 0.0);
    float4 tangent = float4(mix(in.inTangent, in.inNextTangent, float3(_965.lerp)), 0.0);
    float4 bitangent = float4(mix(in.inBitangent, in.inNextBitangent, float3(_965.lerp)), 0.0);
    float3 param = position.xyz;
    float3 param_1 = normal.xyz;
    float3 param_2 = tangent.xyz;
    float3 param_3 = bitangent.xyz;
    stageTransform(param, param_1, param_2, param_3, material);
    position.x = param.x;
    position.y = param.y;
    position.z = param.z;
    normal.x = param_1.x;
    normal.y = param_1.y;
    normal.z = param_1.z;
    tangent.x = param_2.x;
    tangent.y = param_2.y;
    tangent.z = param_2.z;
    bitangent.x = param_3.x;
    bitangent.y = param_3.y;
    bitangent.z = param_3.z;
    vertex0.modelPosition = float3((_965.model * position).xyz);
    vertex0.modelNormal = fast::normalize(float3((_965.model * normal).xyz));
    vertex0.position = float3((_965.viewModel * position).xyz);
    vertex0.normal = fast::normalize(float3((_965.viewModel * normal).xyz));
    vertex0.tangent = fast::normalize(float3((_965.viewModel * tangent).xyz));
    vertex0.bitangent = fast::normalize(float3((_965.viewModel * bitangent).xyz));
    vertex0.diffusemap = in.inDiffusemap;
    out.outOcclusion = in.inOcclusion;
    float3 param_4 = float3((_965.model * position).xyz);
    vertex0.voxel = voxelUvw(param_4, _233);
    vertex0.color = _965.color;
    int param_5 = material.surface;
    vertex0.color.w *= surfaceAlpha(param_5);
    float3 param_6 = in.inPosition;
    float3 param_7 = position.xyz;
    float3 param_8 = normal.xyz;
    float4x4 param_9 = _965.viewModel;
    CommonVertex param_10 = vertex0;
    stageVertex(param_6, param_7, param_8, param_9, param_10, material, _233);
    vertex0 = param_10;
    CommonVertex param_11 = vertex0;
    vertexLighting(param_11, material, _233, _596, _613, textureVoxelCaustics, textureVoxelCausticsSmplr, textureVoxelOcclusion, textureVoxelOcclusionSmplr, textureSky, textureSkySmplr, _927, _958, _965);
    vertex0 = param_11;
    float4x4 _1223 = _233.projection3D * _965.viewModel;
    float4 _1225 = _1223 * position;
    out.gl_Position = _1225;
    out.vertex0_modelPosition = vertex0.modelPosition;
    out.vertex0_modelNormal = vertex0.modelNormal;
    out.vertex0_position = vertex0.position;
    out.vertex0_normal = vertex0.normal;
    out.vertex0_tangent = vertex0.tangent;
    out.vertex0_bitangent = vertex0.bitangent;
    out.vertex0_diffusemap = vertex0.diffusemap;
    out.vertex0_voxel = vertex0.voxel;
    out.vertex0_color = vertex0.color;
    out.vertex0_ambient = vertex0.ambient;
    out.vertex0_diffuse = vertex0.diffuse;
    out.vertex0_caustics = vertex0.caustics;
    return out;
}

