#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

struct main0_out
{
    float4 m_52 [[color(0)]];
};

struct main0_in
{
    float2 m_17 [[user(locn0)]];
    float2 m_22 [[user(locn1)]];
    float4 m_36 [[user(locn2)]];
    float m_26 [[user(locn3)]];
    float m_41 [[user(locn6)]];
};

fragment main0_out main0(main0_in in [[stage_in]], texture2d<float> _13 [[texture(0)]], texture2d<float> _20 [[texture(1)]], sampler _13Smplr [[sampler(0)]], sampler _20Smplr [[sampler(1)]])
{
    main0_out out = {};
    if (((mix(_13.sample(_13Smplr, in.m_17), _20.sample(_20Smplr, in.m_22), float4(in.m_26)).w * in.m_36.w) * (1.0 - in.m_41)) < 0.660000026226043701171875)
    {
        discard_fragment();
    }
    out.m_52 = float4(0.0);
    return out;
}

