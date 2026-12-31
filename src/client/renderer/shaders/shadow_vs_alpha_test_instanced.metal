#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

struct _173
{
    float4x4 _m0;
    float4x4 _m1;
    float4 _m2;
    float _m3;
    float4 _m4;
};

struct _253
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _257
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

struct _259
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _253 _m5;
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
    _257 _m29[2];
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
    float3 m_240 [[user(locn0)]];
    float m_243 [[user(locn1)]];
    float2 m_248 [[user(locn2)]];
    float4 gl_Position [[position, invariant]];
};

struct main0_in
{
    float3 m_217 [[attribute(0)]];
    float3 m_219 [[attribute(1)]];
    float2 m_250 [[attribute(2)]];
    float4 m_156 [[attribute(9)]];
    float4 m_155 [[attribute(10)]];
};

vertex main0_out main0(main0_in in [[stage_in]], constant _259& _261 [[buffer(0)]], constant _173& _175 [[buffer(1)]])
{
    main0_out out = {};
    do
    {
        if (distance(in.m_156.xyz, _175._m2.xyz) > (_175._m2.w + (_175._m4.z * in.m_156.w)))
        {
            out.gl_Position = float4(2.0, 2.0, 2.0, 1.0);
            break;
        }
        float3 _304 = in.m_155.xyz * 0.01745329238474369049072265625;
        float _306 = _304.x;
        float _307 = sin(_306);
        float _310 = cos(_306);
        float _312 = _304.y;
        float _313 = sin(_312);
        float _316 = cos(_312);
        float _318 = _304.z;
        float _319 = sin(_318);
        float _322 = cos(_318);
        float _325 = _310 * _316;
        float _327 = _325 * in.m_156.w;
        float _330 = _310 * _313;
        float _332 = _330 * in.m_156.w;
        float _334 = -_307;
        float _336 = _334 * in.m_156.w;
        float _340 = _319 * _307;
        float _342 = _340 * _316;
        float _345 = _322 * _313;
        float _346 = _342 - _345;
        float _348 = _346 * in.m_156.w;
        float _353 = _340 * _313;
        float _356 = _322 * _316;
        float _357 = _353 + _356;
        float _359 = _357 * in.m_156.w;
        float _362 = _319 * _310;
        float _364 = _362 * in.m_156.w;
        float _368 = _322 * _307;
        float _370 = _368 * _316;
        float _373 = _319 * _313;
        float _374 = _370 + _373;
        float _376 = _374 * in.m_156.w;
        float _381 = _368 * _313;
        float _384 = _319 * _316;
        float _385 = _381 - _384;
        float _387 = _385 * in.m_156.w;
        float _390 = _322 * _310;
        float _392 = _390 * in.m_156.w;
        float4 _415 = float4(_327, _332, _336, 0.0);
        float4 _416 = float4(_348, _359, _364, 0.0);
        float4 _417 = float4(_376, _387, _392, 0.0);
        float4 _418 = float4(in.m_156.xyz, 1.0);
        float4x4 _419 = float4x4(_415, _416, _417, _418);
        float4x4 _213 = _419 * _175._m0;
        float3 _224 = float3(_175._m3);
        float3 _225 = mix(in.m_217, in.m_219, _224);
        float _226 = _225.x;
        float _227 = _225.y;
        float _228 = _225.z;
        float4 _229 = float4(_226, _227, _228, 1.0);
        float4 _230 = _213 * _229;
        float _231 = _230.x;
        float _232 = _230.y;
        float _233 = _230.z;
        float3 _234 = float3(_231, _232, _233);
        float3 _238 = _234 - _175._m2.xyz;
        out.m_240 = _238;
        out.m_243 = _175._m2.w;
        out.m_248 = in.m_250;
        float4x4 _267 = _261._m4 * _175._m1;
        float _269 = _238.x;
        float _270 = _238.y;
        float _271 = _238.z;
        float4 _272 = float4(_269, _270, _271, 1.0);
        float4 _273 = _267 * _272;
        out.gl_Position = _273;
        break;
    } while(false);
    return out;
}

