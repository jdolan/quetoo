#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

struct _18
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _25
{
    float4 _m0;
    float4 _m1;
    float4 _m2[2];
    int _m3;
    int _m4;
    float _m5;
    float _m6;
    float4x4 _m7[8];
};

struct _27
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _18 _m5;
    float4 _m6;
    float4 _m7;
    float4 _m8;
    float2 _m9;
    int _m10;
    int _m11;
    packed_float3 _m12;
    float _m13;
    float _m14;
    float _m15;
    float _m16;
    float _m17;
    int _m18;
    int _m19;
    float _m20;
    float _m21;
    int _m22;
    int _m23;
    int _m24;
    int _m25;
    int _m26;
    int _m27;
    float2 _m28;
    _25 _m29[2];
    float4 _m30;
    float4 _m31;
    float4 _m32;
    float4 _m33;
    float _m34;
    float _m35;
    float _m36;
    float _m37;
    float4 _m38;
    float4 _m39;
    float4 _m40;
    float4 _m41;
    float4x4 _m42;
    float4 _m43;
};

struct _49
{
    float4 _m0;
};

struct main0_out
{
    float4 m_51_m0 [[user(locn0)]];
    float4 gl_Position [[position]];
};

struct main0_in
{
    float3 m_39 [[attribute(0)]];
    float4 m_53 [[attribute(1)]];
};

vertex main0_out main0(main0_in in [[stage_in]], constant _27& _29 [[buffer(0)]])
{
    main0_out out = {};
    _49 _51 = {};
    out.gl_Position = (_29._m1 * _29._m2) * float4(in.m_39, 1.0);
    _51._m0 = in.m_53;
    out.m_51_m0 = _51._m0;
    return out;
}

