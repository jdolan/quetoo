#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

struct _61
{
    float _m0;
};

struct main0_in
{
    float2 m_51 [[user(locn0)]];
    float m_26 [[user(locn1), flat]];
};

fragment void main0(main0_in in [[stage_in]], constant _61& _63 [[buffer(1)]], texture2d_array<float> _48 [[texture(0)]], sampler _48Smplr [[sampler(0)]], float4 gl_FragCoord [[position]])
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
    float3 _56 = float3(in.m_51, 0.0);
    if (_48.sample(_48Smplr, _56.xy, uint(rint(_56.z))).w < _63._m0)
    {
        discard_fragment();
    }
}

