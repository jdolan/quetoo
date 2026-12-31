#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

struct _11
{
    float4x4 _m0;
    float4x4 _m1;
    float _m2;
    float _m3;
};

struct main0_out
{
    float m_8 [[user(locn1)]];
    float4 gl_Position [[position, invariant]];
};

struct main0_in
{
    float3 m_35 [[attribute(0)]];
    float3 m_37 [[attribute(1)]];
};

vertex main0_out main0(main0_in in [[stage_in]], constant _11& _13 [[buffer(1)]])
{
    main0_out out = {};
    out.m_8 = _13._m3;
    float4x4 _32 = _13._m1 * _13._m0;
    float3 _42 = float3(_13._m2);
    float3 _43 = mix(in.m_35, in.m_37, _42);
    float _45 = _43.x;
    float _46 = _43.y;
    float _47 = _43.z;
    float4 _48 = float4(_45, _46, _47, 1.0);
    float4 _49 = _32 * _48;
    out.gl_Position = _49;
    return out;
}

