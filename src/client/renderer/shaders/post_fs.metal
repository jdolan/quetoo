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

struct vertexData
{
    float2 texcoord;
};

struct localsBlock
{
    int postStage;
    float bloom;
    float bloomThreshold;
    int tonemap;
    float exposure;
};

constant spvUnsafeArray<float, 3> _128 = spvUnsafeArray<float, 3>({ 0.0, 1.384615421295166015625, 3.23076915740966796875 });
constant spvUnsafeArray<float, 3> _140 = spvUnsafeArray<float, 3>({ 0.2270270287990570068359375, 0.3162162303924560546875, 0.0702702701091766357421875 });

struct main0_out
{
    float4 outColor [[color(0)]];
};

struct main0_in
{
    float2 vertex0_texcoord [[user(locn0)]];
};

static inline __attribute__((always_inline))
void bloomExtract(thread float4& outColor, texture2d<float> textureColorAttachment, sampler textureColorAttachmentSmplr, thread vertexData& vertex0, constant localsBlock& _68)
{
    outColor = float4(fast::max(textureColorAttachment.sample(textureColorAttachmentSmplr, vertex0.texcoord).xyz - float3(_68.bloomThreshold), float3(0.0)), 1.0);
}

static inline __attribute__((always_inline))
void bloomBlur(thread float4& outColor, thread vertexData& vertex0, constant localsBlock& _68, texture2d<float> textureBloomAttachment, sampler textureBloomAttachmentSmplr)
{
    float2 texel = float2(1.0) / float2(int2(textureBloomAttachment.get_width(), textureBloomAttachment.get_height()));
    outColor = textureBloomAttachment.sample(textureBloomAttachmentSmplr, vertex0.texcoord) * 0.2270270287990570068359375;
    if (_68.postStage == 1)
    {
        for (int i = 1; i < 3; i++)
        {
            outColor += (textureBloomAttachment.sample(textureBloomAttachmentSmplr, (vertex0.texcoord + float2(texel.x * _128[i], 0.0))) * _140[i]);
            outColor += (textureBloomAttachment.sample(textureBloomAttachmentSmplr, (vertex0.texcoord - float2(texel.x * _128[i], 0.0))) * _140[i]);
        }
    }
    else
    {
        for (int i_1 = 1; i_1 < 3; i_1++)
        {
            outColor += (textureBloomAttachment.sample(textureBloomAttachmentSmplr, (vertex0.texcoord + float2(0.0, texel.y * _128[i_1]))) * _140[i_1]);
            outColor += (textureBloomAttachment.sample(textureBloomAttachmentSmplr, (vertex0.texcoord - float2(0.0, texel.y * _128[i_1]))) * _140[i_1]);
        }
    }
    outColor.w = 1.0;
}

static inline __attribute__((always_inline))
float3 toLinear(thread const float3& color)
{
    return powr(fast::max(color, float3(0.0)), float3(2.2000000476837158203125));
}

static inline __attribute__((always_inline))
float3 tonemapAgx(thread float3& x)
{
    x = float3x3(float3(0.842479050159454345703125, 0.0423282422125339508056640625, 0.0423756539821624755859375), float3(0.0784336030483245849609375, 0.87846863269805908203125, 0.0784336030483245849609375), float3(0.079223744571208953857421875, 0.07916612923145294189453125, 0.8791429996490478515625)) * x;
    x = fast::clamp(log2(fast::max(x, float3(1.0000000133514319600180897396058e-10))), float3(-12.47393035888671875), float3(4.026069164276123046875));
    x = (x - float3(-12.47393035888671875)) / float3(16.4999980926513671875);
    float3 x2 = x * x;
    float3 x4 = x2 * x2;
    x = (((((((x4 * 15.5) * x2) - ((x4 * 40.1399993896484375) * x)) + (x4 * 31.95999908447265625)) - ((x2 * 6.868000030517578125) * x)) + (x2 * 0.4298000037670135498046875)) + (x * 0.119099996984004974365234375)) - float3(0.002319999970495700836181640625);
    return fast::clamp(float3x3(float3(1.19687902927398681640625, -0.0528968535363674163818359375, -0.0529716350138187408447265625), float3(-0.0980208814144134521484375, 1.1519031524658203125, -0.098043449223041534423828125), float3(-0.099029742181301116943359375, -0.098961174488067626953125, 1.1510736942291259765625)) * x, float3(0.0), float3(1.0));
}

static inline __attribute__((always_inline))
float3 tonemapNeutral(thread float3& color)
{
    float x = fast::min(color.x, fast::min(color.y, color.z));
    float _354;
    if (x < 0.07999999821186065673828125)
    {
        _354 = x - ((6.25 * x) * x);
    }
    else
    {
        _354 = 0.039999999105930328369140625;
    }
    float offset = _354;
    color -= float3(offset);
    float peak = fast::max(color.x, fast::max(color.y, color.z));
    if (peak < 0.7599999904632568359375)
    {
        return color;
    }
    float newPeak = 1.0 - (0.057599999010562896728515625 / ((peak + 0.23999999463558197021484375) - 0.7599999904632568359375));
    color *= (newPeak / peak);
    float g = 1.0 - (1.0 / ((0.1500000059604644775390625 * (peak - newPeak)) + 1.0));
    return mix(color, float3(newPeak), float3(g));
}

static inline __attribute__((always_inline))
float3 tonemapAces(thread const float3& x)
{
    return fast::clamp((x * ((x * 2.5099999904632568359375) + float3(0.02999999932944774627685546875))) / ((x * ((x * 2.4300000667572021484375) + float3(0.589999973773956298828125))) + float3(0.14000000059604644775390625)), float3(0.0), float3(1.0));
}

static inline __attribute__((always_inline))
float3 toGamma(thread const float3& color)
{
    return powr(fast::max(color, float3(0.0)), float3(0.4545454680919647216796875));
}

static inline __attribute__((always_inline))
void composite(thread float4& outColor, texture2d<float> textureColorAttachment, sampler textureColorAttachmentSmplr, thread vertexData& vertex0, constant localsBlock& _68, texture2d<float> textureBloomAttachment, sampler textureBloomAttachmentSmplr)
{
    float3 color = textureColorAttachment.sample(textureColorAttachmentSmplr, vertex0.texcoord).xyz;
    float3 glow = textureBloomAttachment.sample(textureBloomAttachmentSmplr, vertex0.texcoord).xyz;
    color = fast::max(color + (glow * _68.bloom), float3(0.0));
    float scale = exp2(_68.exposure);
    if (_68.tonemap == 0)
    {
        color = fast::clamp(color * powr(scale, 0.4545454680919647216796875), float3(0.0), float3(1.0));
    }
    else
    {
        float3 param = color;
        color = toLinear(param) * scale;
        if (_68.tonemap == 2)
        {
            float3 param_1 = color;
            float3 _467 = tonemapAgx(param_1);
            color = _467;
        }
        else
        {
            float3 _472;
            if (_68.tonemap == 3)
            {
                float3 param_2 = color;
                float3 _477 = tonemapNeutral(param_2);
                _472 = _477;
            }
            else
            {
                float3 param_3 = color;
                _472 = tonemapAces(param_3);
            }
            color = _472;
            float3 param_4 = fast::clamp(color, float3(0.0), float3(1.0));
            color = toGamma(param_4);
        }
    }
    outColor = float4(color, 1.0);
}

fragment main0_out main0(main0_in in [[stage_in]], constant localsBlock& _68 [[buffer(0)]], texture2d<float> textureColorAttachment [[texture(0)]], texture2d<float> textureBloomAttachment [[texture(1)]], sampler textureColorAttachmentSmplr [[sampler(0)]], sampler textureBloomAttachmentSmplr [[sampler(1)]])
{
    main0_out out = {};
    vertexData vertex0 = {};
    vertex0.texcoord = in.vertex0_texcoord;
    if (_68.postStage == 0)
    {
        bloomExtract(out.outColor, textureColorAttachment, textureColorAttachmentSmplr, vertex0, _68);
    }
    else
    {
        bool _503 = _68.postStage == 1;
        bool _510;
        if (!_503)
        {
            _510 = _68.postStage == 2;
        }
        else
        {
            _510 = _503;
        }
        if (_510)
        {
            bloomBlur(out.outColor, vertex0, _68, textureBloomAttachment, textureBloomAttachmentSmplr);
        }
        else
        {
            composite(out.outColor, textureColorAttachment, textureColorAttachmentSmplr, vertex0, _68, textureBloomAttachment, textureBloomAttachmentSmplr);
        }
    }
    return out;
}

