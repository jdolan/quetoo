#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

struct shadowMaterialBlock
{
    float alphaTest;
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
    float2 depthRange;
    int viewType;
    int ticks;
    float3 ambient;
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
    DirectionalLight directionalLights[2];
};

struct main0_in
{
    float2 inDiffusemap [[user(locn0)]];
};

fragment void main0(main0_in in [[stage_in]], constant shadowMaterialBlock& _28 [[buffer(1)]], texture2d_array<float> textureMaterial [[texture(0)]], sampler textureMaterialSmplr [[sampler(0)]])
{
    float3 _20 = float3(in.inDiffusemap, 0.0);
    if (textureMaterial.sample(textureMaterialSmplr, _20.xy, uint(rint(_20.z))).w < _28.alphaTest)
    {
        discard_fragment();
    }
}

