#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

struct _26
{
    float _m0;
};

struct main0_out
{
    float gl_FragDepth [[depth(any)]];
};

struct main0_in
{
    float3 m_42 [[user(locn0)]];
    float m_46 [[user(locn1), flat]];
    float2 m_14 [[user(locn2)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _26& _28 [[buffer(1)]], texture2d_array<float> _10 [[texture(0)]], sampler _10Smplr [[sampler(0)]])
{
    main0_out out = {};
    float3 _20 = float3(in.m_14, 0.0);
    if (_10.sample(_10Smplr, _20.xy, uint(rint(_20.z))).w < _28._m0)
    {
        discard_fragment();
    }
    float _48 = length(in.m_42) / in.m_46;
    out.gl_FragDepth = fast::min(_48 + fast::clamp(_48 * 0.07999999821186065673828125, 1.0 / in.m_46, 8.0 / in.m_46), 1.0);
    return out;
}

