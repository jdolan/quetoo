#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

struct main0_out
{
    float gl_FragDepth [[depth(any)]];
};

struct main0_in
{
    float3 m_11 [[user(locn0)]];
    float m_15 [[user(locn1), flat]];
};

fragment main0_out main0(main0_in in [[stage_in]])
{
    main0_out out = {};
    float _17 = length(in.m_11) / in.m_15;
    out.gl_FragDepth = fast::min(_17 + fast::clamp(_17 * 0.07999999821186065673828125, 1.0 / in.m_15, 8.0 / in.m_15), 1.0);
    return out;
}

