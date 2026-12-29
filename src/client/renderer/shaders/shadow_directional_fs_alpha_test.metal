#pragma clang diagnostic ignored "-Wmissing-prototypes"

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

struct main0_in
{
    float2 inDiffusemap [[user(locn0)]];
    float inDissolve [[user(locn1), flat]];
};

static inline __attribute__((always_inline))
float dither(thread const float2& fragCoord)
{
    return fract(52.98291778564453125 * fract(dot(fragCoord, float2(0.067110560834407806396484375, 0.005837149918079376220703125))));
}

fragment void main0(main0_in in [[stage_in]], constant shadowMaterialBlock& _63 [[buffer(1)]], texture2d_array<float> textureMaterial [[texture(0)]], sampler textureMaterialSmplr [[sampler(0)]], float4 gl_FragCoord [[position]])
{
    bool _29 = in.inDissolve > 0.0;
    bool _41;
    if (_29)
    {
        float2 param = gl_FragCoord.xy;
        _41 = dither(param) < in.inDissolve;
    }
    else
    {
        _41 = _29;
    }
    if (_41)
    {
        discard_fragment();
    }
    float3 _56 = float3(in.inDiffusemap, 0.0);
    if (textureMaterial.sample(textureMaterialSmplr, _56.xy, uint(rint(_56.z))).w < _63.alphaTest)
    {
        discard_fragment();
    }
}

