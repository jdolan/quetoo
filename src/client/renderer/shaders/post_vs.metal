#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

struct _27
{
    float2 _m0;
};

struct main0_out
{
    float2 m_29_m0 [[user(locn0)]];
    float4 gl_Position [[position]];
};

struct main0_in
{
    float2 m_18 [[attribute(0)]];
    float2 m_30 [[attribute(1)]];
};

vertex main0_out main0(main0_in in [[stage_in]])
{
    main0_out out = {};
    _27 _29 = {};
    out.gl_Position = float4(in.m_18, 0.0, 1.0);
    _29._m0 = in.m_30;
    out.m_29_m0 = _29._m0;
    return out;
}

