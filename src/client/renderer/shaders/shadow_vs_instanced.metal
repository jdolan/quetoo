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

struct _247
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _252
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

struct _254
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _247 _m5;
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
    _252 _m29[2];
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
    float4 gl_Position [[position, invariant]];
};

struct main0_in
{
    float3 m_217 [[attribute(0)]];
    float3 m_219 [[attribute(1)]];
    float4 m_156 [[attribute(9)]];
    float4 m_155 [[attribute(10)]];
};

vertex main0_out main0(main0_in in [[stage_in]], constant _254& _256 [[buffer(0)]], constant _173& _175 [[buffer(1)]])
{
    main0_out out = {};
    do
    {
        if (distance(in.m_156.xyz, _175._m2.xyz) > (_175._m2.w + (_175._m4.z * in.m_156.w)))
        {
            out.gl_Position = float4(2.0, 2.0, 2.0, 1.0);
            break;
        }
        float3 _299 = in.m_155.xyz * 0.01745329238474369049072265625;
        float _301 = _299.x;
        float _302 = sin(_301);
        float _305 = cos(_301);
        float _307 = _299.y;
        float _308 = sin(_307);
        float _311 = cos(_307);
        float _313 = _299.z;
        float _314 = sin(_313);
        float _317 = cos(_313);
        float _320 = _305 * _311;
        float _322 = _320 * in.m_156.w;
        float _325 = _305 * _308;
        float _327 = _325 * in.m_156.w;
        float _329 = -_302;
        float _331 = _329 * in.m_156.w;
        float _335 = _314 * _302;
        float _337 = _335 * _311;
        float _340 = _317 * _308;
        float _341 = _337 - _340;
        float _343 = _341 * in.m_156.w;
        float _348 = _335 * _308;
        float _351 = _317 * _311;
        float _352 = _348 + _351;
        float _354 = _352 * in.m_156.w;
        float _357 = _314 * _305;
        float _359 = _357 * in.m_156.w;
        float _363 = _317 * _302;
        float _365 = _363 * _311;
        float _368 = _314 * _308;
        float _369 = _365 + _368;
        float _371 = _369 * in.m_156.w;
        float _376 = _363 * _308;
        float _379 = _314 * _311;
        float _380 = _376 - _379;
        float _382 = _380 * in.m_156.w;
        float _385 = _317 * _305;
        float _387 = _385 * in.m_156.w;
        float4 _410 = float4(_322, _327, _331, 0.0);
        float4 _411 = float4(_343, _354, _359, 0.0);
        float4 _412 = float4(_371, _382, _387, 0.0);
        float4 _413 = float4(in.m_156.xyz, 1.0);
        float4x4 _414 = float4x4(_410, _411, _412, _413);
        float4x4 _213 = _414 * _175._m0;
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
        float4x4 _262 = _256._m4 * _175._m1;
        float _264 = _238.x;
        float _265 = _238.y;
        float _266 = _238.z;
        float4 _267 = float4(_264, _265, _266, 1.0);
        float4 _268 = _262 * _267;
        out.gl_Position = _268;
        break;
    } while(false);
    return out;
}

