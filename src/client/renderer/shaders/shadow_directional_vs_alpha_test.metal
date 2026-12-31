#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

struct _17
{
    float4x4 _m0;
    float4x4 _m1;
    float _m2;
    float _m3;
};

struct main0_out
{
    float2 m_9 [[user(locn0)]];
    float m_14 [[user(locn1)]];
    float4 gl_Position [[position, invariant]];
};

struct main0_in
{
    float3 m_41 [[attribute(0)]];
    float3 m_43 [[attribute(1)]];
    float2 m_11 [[attribute(2)]];
};

vertex main0_out main0(main0_in in [[stage_in]], constant _17& _19 [[buffer(1)]])
{
    main0_out out = {};
    out.m_9 = in.m_11;
    out.m_14 = _19._m3;
    float4x4 _38 = _19._m1 * _19._m0;
    float3 _48 = float3(_19._m2);
    float3 _49 = mix(in.m_41, in.m_43, _48);
    float _51 = _49.x;
    float _52 = _49.y;
    float _53 = _49.z;
    float4 _54 = float4(_51, _52, _53, 1.0);
    float4 _55 = _38 * _54;
    out.gl_Position = _55;
    return out;
}

