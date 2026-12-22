#pragma clang diagnostic ignored "-Wmissing-prototypes"

#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

struct main0_in
{
    float inDissolve [[user(locn1), flat]];
};

static inline __attribute__((always_inline))
float dither(thread const float2& fragCoord)
{
    return fract(52.98291778564453125 * fract(dot(fragCoord, float2(0.067110560834407806396484375, 0.005837149918079376220703125))));
}

fragment void main0(main0_in in [[stage_in]], float4 gl_FragCoord [[position]])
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
}

