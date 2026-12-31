#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

struct _24
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _31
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

struct _33
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _24 _m5;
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
    _31 _m29[2];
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

struct _50
{
    float4 _m0;
    float2 _m1;
    float2 _m2;
    float2 _m3;
    float2 _m4;
    float2 _m5;
    float2 _m6;
    int _m7;
    float _m8;
    float _m9;
    float _m10;
    float _m11;
    float _m12;
    float _m13;
    int _m14;
    float _m15;
    float _m16;
    float _m17;
    float _m18;
    float _m19;
    float _m20;
    float _m21;
    float _m22;
    float _m23;
    float _m24;
    float _m25;
    float _m26;
    float _m27;
    float _m28;
    float _m29;
    float _m30;
    int _m31;
    float4 _m32[2];
};

struct main0_out
{
    float3 m_20 [[user(locn0)]];
    float4 m_47 [[user(locn1)]];
    float4 gl_Position [[position, invariant]];
};

struct main0_in
{
    float3 m_12 [[attribute(0)]];
};

vertex main0_out main0(main0_in in [[stage_in]], constant _33& _35 [[buffer(0)]], constant _50& _52 [[buffer(1)]])
{
    main0_out out = {};
    float4 _18 = float4(in.m_12, 1.0);
    out.m_20 = float3((_35._m3 * _18).xyz);
    out.m_47 = float4(1.0);
    if ((_52._m14 & 4) == 4)
    {
        out.m_47 = _52._m0;
    }
    if ((_52._m14 & 512) == 512)
    {
        out.m_47.w *= ((sin((((float(_35._m11) * 0.001000000047497451305389404296875) + _52._m16) * _52._m15) * 3.1415927410125732421875) + 1.0) * 0.5);
    }
    float4x4 _112 = _35._m1 * _35._m2;
    float4 _114 = _112 * _18;
    out.gl_Position = _114;
    return out;
}

