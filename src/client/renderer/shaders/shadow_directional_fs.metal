#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

struct main0_in
{
    float m_26 [[user(locn1), flat]];
};

fragment void main0(main0_in in [[stage_in]], float4 gl_FragCoord [[position]])
{
    bool _29 = in.m_26 > 0.0;
    bool _41;
    if (_29)
    {
        _41 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) < in.m_26;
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

