#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

struct _12
{
    float4x4 _m0;
    float4x4 _m1;
    float4 _m2;
    float _m3;
};

struct _68
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _73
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

struct _75
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _68 _m5;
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
    _73 _m29[2];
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
    float3 m_48 [[user(locn0)]];
    float m_51 [[user(locn1)]];
    float2 m_58 [[user(locn2)]];
    float4 gl_Position [[position, invariant]];
};

struct main0_in
{
    float3 m_21 [[attribute(0)]];
    float3 m_23 [[attribute(1)]];
    float2 m_60 [[attribute(2)]];
};

vertex main0_out main0(main0_in in [[stage_in]], constant _75& _77 [[buffer(0)]], constant _12& _14 [[buffer(1)]])
{
    main0_out out = {};
    float3 _29 = float3(_14._m3);
    float3 _30 = mix(in.m_21, in.m_23, _29);
    float _32 = _30.x;
    float _33 = _30.y;
    float _34 = _30.z;
    float4 _35 = float4(_32, _33, _34, 1.0);
    float4 _36 = _14._m0 * _35;
    float _37 = _36.x;
    float _38 = _36.y;
    float _39 = _36.z;
    float3 _40 = float3(_37, _38, _39);
    float3 _46 = _40 - _14._m2.xyz;
    out.m_48 = _46;
    out.m_51 = _14._m2.w;
    out.m_58 = in.m_60;
    float4x4 _84 = _77._m4 * _14._m1;
    float _86 = _46.x;
    float _87 = _46.y;
    float _88 = _46.z;
    float4 _89 = float4(_86, _87, _88, 1.0);
    float4 _90 = _84 * _89;
    out.gl_Position = _90;
    return out;
}

