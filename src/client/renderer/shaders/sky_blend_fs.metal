#pragma clang diagnostic ignored "-Wmissing-prototypes"

#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

struct blendBlock
{
    float4 weights;
    float4 yaws;
    int4 face;
};

struct main0_out
{
    float4 outColor [[color(0)]];
};

static inline __attribute__((always_inline))
float3 faceDirection(thread const int& index, thread const float2& st)
{
    switch (index)
    {
        case 0:
        {
            return float3(1.0, -st.y, -st.x);
        }
        case 1:
        {
            return float3(-1.0, -st.y, st.x);
        }
        case 2:
        {
            return float3(st.x, 1.0, st.y);
        }
        case 3:
        {
            return float3(st.x, -1.0, -st.y);
        }
        case 4:
        {
            return float3(st.x, -st.y, 1.0);
        }
        default:
        {
            return float3(-st.x, -st.y, -1.0);
        }
    }
}

static inline __attribute__((always_inline))
float3 turn(thread const float3& dir, thread const float& yaw)
{
    float c = cos(yaw);
    float s = sin(yaw);
    return float3((c * dir.x) - (s * dir.y), (s * dir.x) + (c * dir.y), dir.z);
}

fragment main0_out main0(constant blendBlock& _121 [[buffer(0)]], texturecube<float> textureDay [[texture(0)]], texturecube<float> textureGolden [[texture(1)]], texturecube<float> textureNight [[texture(2)]], sampler textureDaySmplr [[sampler(0)]], sampler textureGoldenSmplr [[sampler(1)]], sampler textureNightSmplr [[sampler(2)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    float2 st = ((gl_FragCoord.xy / float2(float(_121.face.y))) * 2.0) - float2(1.0);
    int param = _121.face.x;
    float2 param_1 = st;
    float3 dir = faceDirection(param, param_1);
    float3 color = float3(0.0);
    if (_121.weights.x > 0.0)
    {
        float3 param_2 = dir;
        float param_3 = _121.yaws.x;
        color += (textureDay.sample(textureDaySmplr, turn(param_2, param_3), level(0.0)).xyz * _121.weights.x);
    }
    if (_121.weights.y > 0.0)
    {
        float3 param_4 = dir;
        float param_5 = _121.yaws.y;
        color += (textureGolden.sample(textureGoldenSmplr, turn(param_4, param_5), level(0.0)).xyz * _121.weights.y);
    }
    if (_121.weights.z > 0.0)
    {
        float3 param_6 = dir;
        float param_7 = _121.yaws.z;
        color += (textureNight.sample(textureNightSmplr, turn(param_6, param_7), level(0.0)).xyz * _121.weights.z);
    }
    out.outColor = float4(color, 1.0);
    return out;
}

