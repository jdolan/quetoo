#pragma clang diagnostic ignored "-Wmissing-prototypes"
#pragma clang diagnostic ignored "-Wmissing-braces"

#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

template<typename T, size_t Num>
struct spvUnsafeArray
{
    T elements[Num ? Num : 1];
    
    thread T& operator [] (size_t pos) thread
    {
        return elements[pos];
    }
    constexpr const thread T& operator [] (size_t pos) const thread
    {
        return elements[pos];
    }
    
    device T& operator [] (size_t pos) device
    {
        return elements[pos];
    }
    constexpr const device T& operator [] (size_t pos) const device
    {
        return elements[pos];
    }
    
    constexpr const constant T& operator [] (size_t pos) const constant
    {
        return elements[pos];
    }
    
    threadgroup T& operator [] (size_t pos) threadgroup
    {
        return elements[pos];
    }
    constexpr const threadgroup T& operator [] (size_t pos) const threadgroup
    {
        return elements[pos];
    }
};

// Implementation of signed integer mod accurate to SPIR-V specification
template<typename Tx, typename Ty>
inline Tx spvSMod(Tx x, Ty y)
{
    Tx remainder = x - y * (x / y);
    return select(Tx(remainder + y), remainder, remainder == 0 || (x >= 0) == (y >= 0));
}

// Returns the determinant of a 2x2 matrix.
static inline __attribute__((always_inline))
float spvDet2x2(float a1, float a2, float b1, float b2)
{
    return a1 * b2 - b1 * a2;
}

// Returns the determinant of a 3x3 matrix.
static inline __attribute__((always_inline))
float spvDet3x3(float a1, float a2, float a3, float b1, float b2, float b3, float c1, float c2, float c3)
{
    return a1 * spvDet2x2(b2, b3, c2, c3) - b1 * spvDet2x2(a2, a3, c2, c3) + c1 * spvDet2x2(a2, a3, b2, b3);
}

// Returns the inverse of a matrix, by using the algorithm of calculating the classical
// adjoint and dividing by the determinant. The contents of the matrix are changed.
static inline __attribute__((always_inline))
float4x4 spvInverse4x4(float4x4 m)
{
    float4x4 adj;	// The adjoint matrix (inverse after dividing by determinant)

    // Create the transpose of the cofactors, as the classical adjoint of the matrix.
    adj[0][0] =  spvDet3x3(m[1][1], m[1][2], m[1][3], m[2][1], m[2][2], m[2][3], m[3][1], m[3][2], m[3][3]);
    adj[0][1] = -spvDet3x3(m[0][1], m[0][2], m[0][3], m[2][1], m[2][2], m[2][3], m[3][1], m[3][2], m[3][3]);
    adj[0][2] =  spvDet3x3(m[0][1], m[0][2], m[0][3], m[1][1], m[1][2], m[1][3], m[3][1], m[3][2], m[3][3]);
    adj[0][3] = -spvDet3x3(m[0][1], m[0][2], m[0][3], m[1][1], m[1][2], m[1][3], m[2][1], m[2][2], m[2][3]);

    adj[1][0] = -spvDet3x3(m[1][0], m[1][2], m[1][3], m[2][0], m[2][2], m[2][3], m[3][0], m[3][2], m[3][3]);
    adj[1][1] =  spvDet3x3(m[0][0], m[0][2], m[0][3], m[2][0], m[2][2], m[2][3], m[3][0], m[3][2], m[3][3]);
    adj[1][2] = -spvDet3x3(m[0][0], m[0][2], m[0][3], m[1][0], m[1][2], m[1][3], m[3][0], m[3][2], m[3][3]);
    adj[1][3] =  spvDet3x3(m[0][0], m[0][2], m[0][3], m[1][0], m[1][2], m[1][3], m[2][0], m[2][2], m[2][3]);

    adj[2][0] =  spvDet3x3(m[1][0], m[1][1], m[1][3], m[2][0], m[2][1], m[2][3], m[3][0], m[3][1], m[3][3]);
    adj[2][1] = -spvDet3x3(m[0][0], m[0][1], m[0][3], m[2][0], m[2][1], m[2][3], m[3][0], m[3][1], m[3][3]);
    adj[2][2] =  spvDet3x3(m[0][0], m[0][1], m[0][3], m[1][0], m[1][1], m[1][3], m[3][0], m[3][1], m[3][3]);
    adj[2][3] = -spvDet3x3(m[0][0], m[0][1], m[0][3], m[1][0], m[1][1], m[1][3], m[2][0], m[2][1], m[2][3]);

    adj[3][0] = -spvDet3x3(m[1][0], m[1][1], m[1][2], m[2][0], m[2][1], m[2][2], m[3][0], m[3][1], m[3][2]);
    adj[3][1] =  spvDet3x3(m[0][0], m[0][1], m[0][2], m[2][0], m[2][1], m[2][2], m[3][0], m[3][1], m[3][2]);
    adj[3][2] = -spvDet3x3(m[0][0], m[0][1], m[0][2], m[1][0], m[1][1], m[1][2], m[3][0], m[3][1], m[3][2]);
    adj[3][3] =  spvDet3x3(m[0][0], m[0][1], m[0][2], m[1][0], m[1][1], m[1][2], m[2][0], m[2][1], m[2][2]);

    // Calculate the determinant as a combination of the cofactors of the first row.
    float det = (adj[0][0] * m[0][0]) + (adj[0][1] * m[1][0]) + (adj[0][2] * m[2][0]) + (adj[0][3] * m[3][0]);

    // Divide the classical adjoint matrix by the determinant.
    // If determinant is zero, matrix is not invertable, so leave it unchanged.
    return (det != 0.0f) ? (adj * (1.0f / det)) : m;
}

struct _26
{
    float3 _m0;
    float3 _m1;
    float3 _m2;
    float3 _m3;
    float3 _m4;
    float3 _m5;
    float2 _m6;
    float3 _m7;
    float4 _m8;
    float3 _m9;
    float3 _m10;
    float _m11;
};

struct _138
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
};

struct _225
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _229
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

struct _231
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _225 _m5;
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
    _229 _m29[2];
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

struct _594
{
    int _m0[1];
};

struct _611
{
    int _m0[1];
};

struct _923
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _925
{
    int _m0;
    _923 _m1[1];
};

struct _956
{
    int _m0;
    _923 _m1[1];
};

struct _963
{
    float4x4 _m0;
    uint4 _m1[4];
    int _m2;
    int _m3;
};

constant spvUnsafeArray<float, 8> _520 = spvUnsafeArray<float, 8>({ 0.125, 0.25, 0.375, 0.5, 0.625, 0.75, 0.875, 1.0 });

struct main0_out
{
    float3 m_1095_m0 [[user(locn0)]];
    float3 m_1095_m1 [[user(locn1)]];
    float3 m_1095_m2 [[user(locn2)]];
    float3 m_1095_m3 [[user(locn3)]];
    float3 m_1095_m4 [[user(locn4)]];
    float3 m_1095_m5 [[user(locn5)]];
    float2 m_1095_m6 [[user(locn6)]];
    float3 m_1095_m7 [[user(locn7)]];
    float4 m_1095_m8 [[user(locn8)]];
    float3 m_1095_m9 [[user(locn9)]];
    float3 m_1095_m10 [[user(locn10)]];
    float m_1095_m11 [[user(locn11)]];
    float4 gl_Position [[position, invariant]];
};

struct main0_in
{
    float3 m_1016 [[attribute(0)]];
    float4 m_1024 [[attribute(1)]];
    float4 m_1032 [[attribute(2)]];
    float2 m_1152 [[attribute(3)]];
};

vertex main0_out main0(main0_in in [[stage_in]], constant _231& _233 [[buffer(0)]], constant _963& _965 [[buffer(1)]], constant _138& _140 [[buffer(2)]], const device _925& _927 [[buffer(3)]], const device _956& _958 [[buffer(4)]], const device _594& _596 [[buffer(5)]], const device _611& _613 [[buffer(6)]], texture3d<float> _623 [[texture(0)]], texture3d<float> _637 [[texture(1)]], texturecube<float> _807 [[texture(2)]], sampler _623Smplr [[sampler(0)]], sampler _637Smplr [[sampler(1)]], sampler _807Smplr [[sampler(2)]])
{
    main0_out out = {};
    _26 _1095 = {};
    float4x4 _1013 = _233._m2 * _965._m0;
    float4 _1021 = float4(in.m_1016, 1.0);
    float4 _1030 = float4(in.m_1024.xyz, 0.0);
    float4 _1038 = float4(in.m_1032.xyz, 0.0);
    float3 _1048 = cross(in.m_1024.xyz, in.m_1032.xyz) * in.m_1032.w;
    float _1049 = _1048.x;
    float4 _1052 = float4(_1049, _1048.yz, 0.0);
    float3 _1055 = _1021.xyz;
    float3 _2400;
    if ((_140._m14 & 1048576) == 1048576)
    {
        _2400 = _1055 + (_1030.xyz * _140._m22);
    }
    else
    {
        _2400 = _1055;
    }
    _1021.x = _2400.x;
    _1021.y = _2400.y;
    _1021.z = _2400.z;
    _1030.x = in.m_1024.x;
    _1030.y = in.m_1024.y;
    _1030.z = in.m_1024.z;
    _1038.x = in.m_1032.x;
    _1038.y = in.m_1032.y;
    _1038.z = in.m_1032.z;
    _1052.x = _1049;
    _1052.y = _1048.y;
    _1052.z = _1048.z;
    float3 _1103 = float3((_965._m0 * _1021).xyz);
    _1095._m0 = _1103;
    _1095._m1 = fast::normalize(float3((_965._m0 * _1030).xyz));
    _1095._m2 = float3((_1013 * _1021).xyz);
    _1095._m3 = fast::normalize(float3((_1013 * _1030).xyz));
    _1095._m4 = fast::normalize(float3((_1013 * _1038).xyz));
    _1095._m5 = fast::normalize(float3((_1013 * _1052).xyz));
    _1095._m6 = in.m_1152;
    _1095._m7 = (_1103 - _233._m5._m0.xyz) / (_233._m5._m1.xyz - _233._m5._m0.xyz);
    float _2405;
    do
    {
        if ((_140._m7 & 16) == 16)
        {
            _2405 = 0.3300000131130218505859375;
            break;
        }
        _2405 = ((_140._m7 & 32) == 32) ? 0.660000026226043701171875 : 1.0;
        break;
    } while(false);
    _1095._m8 = float4(1.0, 1.0, 1.0, _2405);
    bool _1277 = (_140._m14 & 16384) == 16384;
    bool _1284;
    if (_1277)
    {
        _1284 = (_140._m14 & 6291456) == 0;
    }
    else
    {
        _1284 = _1277;
    }
    float2 _2418;
    if (_1284)
    {
        float3 _1294 = fast::normalize(spvInverse4x4(_1013)[3].xyz - _1021.xyz);
        float3 _1296 = fast::normalize(_1030.xyz);
        float3 _1304 = ((_1296 * 2.0) * dot(_1296, _1294)) - _1294;
        _2418 = float2(0.5 + (_1304.y * 0.5), 0.5 - (_1304.z * 0.5));
    }
    else
    {
        _2418 = _1095._m6;
    }
    float2 _2422;
    if ((_140._m14 & 256) == 256)
    {
        float _1334 = 1.0 + ((sin(((float(_233._m11) * 0.001000000047497451305389404296875) * _140._m2.y) * 3.1415927410125732421875) * _140._m2.x) * 0.5);
        _2422 = float2((_2418.x * _1334) + (_140._m1.x - (_140._m1.x * _1334)), (_2418.y * _1334) + (_140._m1.y - (_140._m1.y * _1334)));
    }
    else
    {
        _2422 = _2418;
    }
    float2 _2423;
    if ((_140._m14 & 128) == 128)
    {
        float _1400 = ((float(_233._m11) * 0.001000000047497451305389404296875) * _140._m17) * 6.283185482025146484375;
        float2 _2420;
        if (_1284)
        {
            _2420 = float2(0.5);
        }
        else
        {
            _2420 = _140._m1;
        }
        float _1414 = cos(_1400);
        float _1416 = sin(_1400);
        _2423 = (float2x2(float2(_1414, -_1416), float2(_1416, _1414)) * (_2422 - _2420)) + _2420;
    }
    else
    {
        _2423 = _2422;
    }
    float2 _2424;
    if ((_140._m14 & 8) == 8)
    {
        float2 _2366 = _2423;
        _2366.x = _2423.x + ((_140._m3.x * float(_233._m11)) * 0.001000000047497451305389404296875);
        _2424 = _2366;
    }
    else
    {
        _2424 = _2423;
    }
    float2 _2425;
    if ((_140._m14 & 16) == 16)
    {
        float2 _2369 = _2424;
        _2369.y = _2424.y + ((_140._m3.y * float(_233._m11)) * 0.001000000047497451305389404296875);
        _2425 = _2369;
    }
    else
    {
        _2425 = _2424;
    }
    float2 _2426;
    if ((_140._m14 & 32) == 32)
    {
        float2 _2372 = _2425;
        _2372.x = _2425.x * _140._m4.x;
        _2426 = _2372;
    }
    else
    {
        _2426 = _2425;
    }
    float2 _2444;
    if ((_140._m14 & 64) == 64)
    {
        float2 _2375 = _2426;
        _2375.y = _2426.y * _140._m4.y;
        _2444 = _2375;
    }
    else
    {
        _2444 = _2426;
    }
    float4 _2427;
    if ((_140._m14 & 4) == 4)
    {
        _2427 = _140._m0;
    }
    else
    {
        _2427 = _1095._m8;
    }
    float4 _2437;
    if ((_140._m14 & 512) == 512)
    {
        float4 _2378 = _2427;
        _2378.w = _2427.w * ((sin((((float(_233._m11) * 0.001000000047497451305389404296875) + _140._m16) * _140._m15) * 3.1415927410125732421875) + 1.0) * 0.5);
        _2437 = _2378;
    }
    else
    {
        _2437 = _2427;
    }
    float4 _2438;
    if ((_140._m14 & 4096) == 4096)
    {
        float4 _2382 = _2437;
        _2382.w = _2437.w * ((fast::clamp(in.m_1016.z, _140._m5.x, _140._m5.y) - _140._m5.x) / (_140._m5.y - _140._m5.x));
        _2438 = _2382;
    }
    else
    {
        _2438 = _2437;
    }
    float4 _2439;
    if ((_140._m14 & 8192) == 8192)
    {
        float4 _2388 = _2438;
        _2388.w = _2438.w * (_520[spvSMod((int(in.m_1016.x) + int(in.m_1016.y)) + int(in.m_1016.z), 8)] * _140._m18);
        _2439 = _2388;
    }
    else
    {
        _2439 = _2438;
    }
    _1095 = _26{ _1095._m0, _1095._m1, _1095._m2, _1095._m3, _1095._m4, _1095._m5, _2444, _1095._m7, _2439, _1095._m9, _1095._m10, _1095._m11 };
    float3 _1694 = fast::normalize(_1095._m1);
    float _1715 = 0.5 * _1694.z;
    float _1725 = fast::max(0.25, _637.sample(_637Smplr, _1095._m7, level(0.0)).y) * (1.0 - (_637.sample(_637Smplr, _1095._m7, level(0.0)).x * _233._m16));
    float3 _2446;
    _2446 = float3(0.0);
    for (int _2445 = 0; _2445 < _233._m27; )
    {
        float3 _1813 = (_233._m29[_2445]._m1.xyz * _233._m29[_2445]._m1.w) * _233._m13;
        _2446 += (powr(fast::max(mix(float3(dot(_1813, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _1813, float3(_233._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_233._m29[_2445]._m0.z, 0.0));
        _2445++;
        continue;
    }
    float3 _2455;
    if (_233._m23 == 0)
    {
        int3 _1854 = clamp(int3(floor(((_1095._m0 - _233._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_233._m5._m3.xyz) - int3(1));
        int _1875 = ((((_1854.z * int(_233._m5._m3.y)) + _1854.y) * int(_233._m5._m3.x)) + _1854.x) * 2;
        int _1881 = _1875 + 1;
        float3 _2456;
        _2456 = float3(0.0);
        float3 _1636;
        for (int _2448 = 0; _2448 < _596._m0[_1881]; _2456 = _1636, _2448++)
        {
            int _1621 = _596._m0[_1875] + _2448;
            float3 _2520;
            do
            {
                float3 _1908 = _927._m1[_613._m0[_1621]]._m0.xyz - _1095._m0;
                float _1917 = fast::clamp(1.0 - (length(_1908) / _927._m1[_613._m0[_1621]]._m0.w), 0.0, 1.0);
                if (_1917 <= 0.0)
                {
                    _2520 = float3(0.0);
                    break;
                }
                float _1927 = dot(_1095._m1, fast::normalize(_1908));
                float _2519;
                if ((_140._m7 & 120) != int(0u))
                {
                    _2519 = abs(_1927);
                }
                else
                {
                    _2519 = fast::max(0.0, _1927);
                }
                float3 _1967 = (_927._m1[_613._m0[_1621]]._m1.xyz * _927._m1[_613._m0[_1621]]._m1.w) * _233._m13;
                _2520 = powr(fast::max(mix(float3(dot(_1967, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _1967, float3(_233._m14)) * _1917, float3(0.0)), float3(2.2000000476837158203125)) * _2519;
                break;
            } while(false);
            _1636 = _2456 + _2520;
        }
        _2455 = _2456;
    }
    else
    {
        _2455 = float3(0.0);
    }
    float3 _2454;
    _2454 = _2455;
    spvUnsafeArray<uint4, 4> _1592;
    float3 _2530;
    for (int _2449 = 0; _2449 < _958._m0; _2454 = _2530, _2449++)
    {
        _1592[0] = _965._m1[0u];
        _1592[1] = _965._m1[1u];
        _1592[2] = _965._m1[2u];
        _1592[3] = _965._m1[3u];
        if ((_1592[_2449 >> 7][(_2449 >> 5) & 3] & (1u << uint(_2449 & 31))) != 0u)
        {
            float3 _2513;
            do
            {
                float3 _2013 = _958._m1[_2449]._m0.xyz - _1095._m0;
                float _2022 = fast::clamp(1.0 - (length(_2013) / _958._m1[_2449]._m0.w), 0.0, 1.0);
                if (_2022 <= 0.0)
                {
                    _2513 = float3(0.0);
                    break;
                }
                float _2032 = dot(_1095._m1, fast::normalize(_2013));
                float _2512;
                if ((_140._m7 & 120) != int(0u))
                {
                    _2512 = abs(_2032);
                }
                else
                {
                    _2512 = fast::max(0.0, _2032);
                }
                float3 _2072 = (_958._m1[_2449]._m1.xyz * _958._m1[_2449]._m1.w) * _233._m13;
                _2513 = powr(fast::max(mix(float3(dot(_2072, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _2072, float3(_233._m14)) * _2022, float3(0.0)), float3(2.2000000476837158203125)) * _2512;
                break;
            } while(false);
            _2530 = _2454 + _2513;
        }
        else
        {
            _2530 = _2454;
        }
    }
    _1095 = _26{ _1095._m0, _1095._m1, _1095._m2, _1095._m3, _1095._m4, _1095._m5, _1095._m6, _1095._m7, _1095._m8, (powr(fast::max((powr(float3(2.0) + _807.sample(_807Smplr, _1694, level(6.0)).xyz, float3(2.0)) * float3(_233._m12)) * _1725, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _1715)) + (((_2446 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_1725), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _1715)), _2454, length(((_623.sample(_623Smplr, _1095._m7, level(0.0)).xyz * 2.0) - float3(1.0)) * _233._m15) };
    float4x4 _1199 = _233._m1 * _1013;
    float4 _1201 = _1199 * _1021;
    out.gl_Position = _1201;
    out.m_1095_m0 = _1095._m0;
    out.m_1095_m1 = _1095._m1;
    out.m_1095_m2 = _1095._m2;
    out.m_1095_m3 = _1095._m3;
    out.m_1095_m4 = _1095._m4;
    out.m_1095_m5 = _1095._m5;
    out.m_1095_m6 = _1095._m6;
    out.m_1095_m7 = _1095._m7;
    out.m_1095_m8 = _1095._m8;
    out.m_1095_m9 = _1095._m9;
    out.m_1095_m10 = _1095._m10;
    out.m_1095_m11 = _1095._m11;
    return out;
}

