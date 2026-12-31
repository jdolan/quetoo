#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

struct _10
{
    float4 _m0;
};

struct main0_out
{
    float4 m_9 [[color(0)]];
};

struct main0_in
{
    float4 m_12_m0 [[user(locn0)]];
};

fragment main0_out main0(main0_in in [[stage_in]])
{
    main0_out out = {};
    _10 _12 = {};
    _12._m0 = in.m_12_m0;
    out.m_9 = _12._m0;
    return out;
}

