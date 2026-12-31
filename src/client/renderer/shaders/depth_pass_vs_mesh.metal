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
    float4 _m42;
};

struct _37
{
    float4x4 _m0;
    float _m1;
    float _m2;
    float _m3;
    float _m4;
    float4 _m5;
    uint4 _m6[4];
    float4x4 _m7;
};

struct main0_out
{
    float4 gl_Position [[position, invariant]];
};

struct main0_in
{
    float3 m_45 [[attribute(0)]];
    float3 m_47 [[attribute(5)]];
};

vertex main0_out main0(main0_in in [[stage_in]], constant _27& _29 [[buffer(0)]], constant _37& _39 [[buffer(1)]])
{
    main0_out out = {};
    float4x4 _43 = _29._m1 * _39._m7;
    float3 _52 = float3(_39._m1);
    float3 _53 = mix(in.m_45, in.m_47, _52);
    float _55 = _53.x;
    float _56 = _53.y;
    float _57 = _53.z;
    float4 _58 = float4(_55, _56, _57, 1.0);
    float4 _59 = _43 * _58;
    out.gl_Position = _59;
    return out;
}

