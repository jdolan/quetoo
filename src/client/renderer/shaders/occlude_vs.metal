#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

struct _29
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _35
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

struct _37
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _29 _m5;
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
    _35 _m29[2];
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

struct main0_out
{
    float4 gl_Position [[position, invariant]];
};

struct main0_in
{
    float3 m_15 [[attribute(0)]];
    float3 m_11 [[attribute(1)]];
    float3 m_13 [[attribute(2)]];
};

vertex main0_out main0(main0_in in [[stage_in]], constant _37& _39 [[buffer(0)]])
{
    main0_out out = {};
    float3 _17 = mix(in.m_11, in.m_13, in.m_15);
    float4x4 _47 = _39._m1 * _39._m2;
    float _50 = _17.x;
    float _51 = _17.y;
    float _52 = _17.z;
    float4 _53 = float4(_50, _51, _52, 1.0);
    float4 _54 = _47 * _53;
    out.gl_Position = _54;
    return out;
}

