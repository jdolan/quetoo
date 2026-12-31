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
    float _m1;
    float _m2;
    float _m3;
    float _m4;
    float4 _m5;
    uint4 _m6[4];
    float4x4 _m7;
};

constant spvUnsafeArray<float, 8> _520 = spvUnsafeArray<float, 8>({ 0.125, 0.25, 0.375, 0.5, 0.625, 0.75, 0.875, 1.0 });

struct main0_out
{
    float3 m_1102_m0 [[user(locn0)]];
    float3 m_1102_m1 [[user(locn1)]];
    float3 m_1102_m2 [[user(locn2)]];
    float3 m_1102_m3 [[user(locn3)]];
    float3 m_1102_m4 [[user(locn4)]];
    float3 m_1102_m5 [[user(locn5)]];
    float2 m_1102_m6 [[user(locn6)]];
    float3 m_1102_m7 [[user(locn7)]];
    float4 m_1102_m8 [[user(locn8)]];
    float3 m_1102_m9 [[user(locn9)]];
    float3 m_1102_m10 [[user(locn10)]];
    float m_1102_m11 [[user(locn11)]];
    float m_1169 [[user(locn13)]];
    float4 gl_Position [[position, invariant]];
};

struct main0_in
{
    float3 m_1009 [[attribute(0)]];
    float3 m_1022 [[attribute(1)]];
    float3 m_1035 [[attribute(2)]];
    float3 m_1048 [[attribute(3)]];
    float2 m_1164 [[attribute(4)]];
    float3 m_1011 [[attribute(5)]];
    float3 m_1024 [[attribute(6)]];
    float3 m_1037 [[attribute(7)]];
    float3 m_1050 [[attribute(8)]];
    float m_1171 [[attribute(12)]];
};

vertex main0_out main0(main0_in in [[stage_in]], constant _231& _233 [[buffer(0)]], constant _963& _965 [[buffer(1)]], constant _138& _140 [[buffer(2)]], const device _925& _927 [[buffer(3)]], const device _956& _958 [[buffer(4)]], const device _594& _596 [[buffer(5)]], const device _611& _613 [[buffer(6)]], texture3d<float> _623 [[texture(0)]], texture3d<float> _637 [[texture(1)]], texturecube<float> _807 [[texture(2)]], sampler _623Smplr [[sampler(0)]], sampler _637Smplr [[sampler(1)]], sampler _807Smplr [[sampler(2)]])
{
    main0_out out = {};
    _26 _1102 = {};
    float3 _1015 = float3(_965._m1);
    float4 _1020 = float4(mix(in.m_1009, in.m_1011, _1015), 1.0);
    float3 _1029 = mix(in.m_1022, in.m_1024, _1015);
    float _1030 = _1029.x;
    float4 _1033 = float4(_1030, _1029.yz, 0.0);
    float3 _1042 = mix(in.m_1035, in.m_1037, _1015);
    float _1043 = _1042.x;
    float4 _1046 = float4(_1043, _1042.yz, 0.0);
    float3 _1055 = mix(in.m_1048, in.m_1050, _1015);
    float _1056 = _1055.x;
    float4 _1059 = float4(_1056, _1055.yz, 0.0);
    float3 _1062 = _1020.xyz;
    float3 _2424;
    if ((_140._m14 & 1048576) == 1048576)
    {
        _2424 = _1062 + (_1033.xyz * _140._m22);
    }
    else
    {
        _2424 = _1062;
    }
    _1020.x = _2424.x;
    _1020.y = _2424.y;
    _1020.z = _2424.z;
    _1033.x = _1030;
    _1033.y = _1029.y;
    _1033.z = _1029.z;
    _1046.x = _1043;
    _1046.y = _1042.y;
    _1046.z = _1042.z;
    _1059.x = _1056;
    _1059.y = _1055.y;
    _1059.z = _1055.z;
    float3 _1111 = float3((_965._m0 * _1020).xyz);
    _1102._m0 = _1111;
    _1102._m1 = fast::normalize(float3((_965._m0 * _1033).xyz));
    _1102._m2 = float3((_965._m7 * _1020).xyz);
    _1102._m3 = fast::normalize(float3((_965._m7 * _1033).xyz));
    _1102._m4 = fast::normalize(float3((_965._m7 * _1046).xyz));
    _1102._m5 = fast::normalize(float3((_965._m7 * _1059).xyz));
    _1102._m6 = in.m_1164;
    out.m_1169 = in.m_1171;
    _1102._m7 = (_1111 - _233._m5._m0.xyz) / (_233._m5._m1.xyz - _233._m5._m0.xyz);
    _1102._m8 = _965._m5;
    float _2429;
    do
    {
        if ((_140._m7 & 16) == 16)
        {
            _2429 = 0.3300000131130218505859375;
            break;
        }
        _2429 = ((_140._m7 & 32) == 32) ? 0.660000026226043701171875 : 1.0;
        break;
    } while(false);
    _1102._m8.w *= _2429;
    bool _1301 = (_140._m14 & 16384) == 16384;
    bool _1308;
    if (_1301)
    {
        _1308 = (_140._m14 & 6291456) == 0;
    }
    else
    {
        _1308 = _1301;
    }
    float2 _2442;
    if (_1308)
    {
        float3 _1318 = fast::normalize(spvInverse4x4(_965._m7)[3].xyz - _1020.xyz);
        float3 _1320 = fast::normalize(_1033.xyz);
        float3 _1328 = ((_1320 * 2.0) * dot(_1320, _1318)) - _1318;
        _2442 = float2(0.5 + (_1328.y * 0.5), 0.5 - (_1328.z * 0.5));
    }
    else
    {
        _2442 = _1102._m6;
    }
    float2 _2446;
    if ((_140._m14 & 256) == 256)
    {
        float _1358 = 1.0 + ((sin(((float(_233._m11) * 0.001000000047497451305389404296875) * _140._m2.y) * 3.1415927410125732421875) * _140._m2.x) * 0.5);
        _2446 = float2((_2442.x * _1358) + (_140._m1.x - (_140._m1.x * _1358)), (_2442.y * _1358) + (_140._m1.y - (_140._m1.y * _1358)));
    }
    else
    {
        _2446 = _2442;
    }
    float2 _2447;
    if ((_140._m14 & 128) == 128)
    {
        float _1424 = ((float(_233._m11) * 0.001000000047497451305389404296875) * _140._m17) * 6.283185482025146484375;
        float2 _2444;
        if (_1308)
        {
            _2444 = float2(0.5);
        }
        else
        {
            _2444 = _140._m1;
        }
        float _1438 = cos(_1424);
        float _1440 = sin(_1424);
        _2447 = (float2x2(float2(_1438, -_1440), float2(_1440, _1438)) * (_2446 - _2444)) + _2444;
    }
    else
    {
        _2447 = _2446;
    }
    float2 _2448;
    if ((_140._m14 & 8) == 8)
    {
        float2 _2390 = _2447;
        _2390.x = _2447.x + ((_140._m3.x * float(_233._m11)) * 0.001000000047497451305389404296875);
        _2448 = _2390;
    }
    else
    {
        _2448 = _2447;
    }
    float2 _2449;
    if ((_140._m14 & 16) == 16)
    {
        float2 _2393 = _2448;
        _2393.y = _2448.y + ((_140._m3.y * float(_233._m11)) * 0.001000000047497451305389404296875);
        _2449 = _2393;
    }
    else
    {
        _2449 = _2448;
    }
    float2 _2450;
    if ((_140._m14 & 32) == 32)
    {
        float2 _2396 = _2449;
        _2396.x = _2449.x * _140._m4.x;
        _2450 = _2396;
    }
    else
    {
        _2450 = _2449;
    }
    float2 _2468;
    if ((_140._m14 & 64) == 64)
    {
        float2 _2399 = _2450;
        _2399.y = _2450.y * _140._m4.y;
        _2468 = _2399;
    }
    else
    {
        _2468 = _2450;
    }
    float4 _2451;
    if ((_140._m14 & 4) == 4)
    {
        _2451 = _140._m0;
    }
    else
    {
        _2451 = _1102._m8;
    }
    float4 _2461;
    if ((_140._m14 & 512) == 512)
    {
        float4 _2402 = _2451;
        _2402.w = _2451.w * ((sin((((float(_233._m11) * 0.001000000047497451305389404296875) + _140._m16) * _140._m15) * 3.1415927410125732421875) + 1.0) * 0.5);
        _2461 = _2402;
    }
    else
    {
        _2461 = _2451;
    }
    float4 _2462;
    if ((_140._m14 & 4096) == 4096)
    {
        float4 _2406 = _2461;
        _2406.w = _2461.w * ((fast::clamp(in.m_1009.z, _140._m5.x, _140._m5.y) - _140._m5.x) / (_140._m5.y - _140._m5.x));
        _2462 = _2406;
    }
    else
    {
        _2462 = _2461;
    }
    float4 _2463;
    if ((_140._m14 & 8192) == 8192)
    {
        float4 _2412 = _2462;
        _2412.w = _2462.w * (_520[spvSMod((int(in.m_1009.x) + int(in.m_1009.y)) + int(in.m_1009.z), 8)] * _140._m18);
        _2463 = _2412;
    }
    else
    {
        _2463 = _2462;
    }
    _1102 = _26{ _1102._m0, _1102._m1, _1102._m2, _1102._m3, _1102._m4, _1102._m5, _2468, _1102._m7, _2463, _1102._m9, _1102._m10, _1102._m11 };
    float3 _1718 = fast::normalize(_1102._m1);
    float _1739 = 0.5 * _1718.z;
    float _1749 = fast::max(0.25, _637.sample(_637Smplr, _1102._m7, level(0.0)).y) * (1.0 - (_637.sample(_637Smplr, _1102._m7, level(0.0)).x * _233._m16));
    float3 _2470;
    _2470 = float3(0.0);
    for (int _2469 = 0; _2469 < _233._m27; )
    {
        float3 _1837 = (_233._m29[_2469]._m1.xyz * _233._m29[_2469]._m1.w) * _233._m13;
        _2470 += (powr(fast::max(mix(float3(dot(_1837, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _1837, float3(_233._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_233._m29[_2469]._m0.z, 0.0));
        _2469++;
        continue;
    }
    float3 _2479;
    if (_233._m23 == 0)
    {
        int3 _1878 = clamp(int3(floor(((_1102._m0 - _233._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_233._m5._m3.xyz) - int3(1));
        int _1899 = ((((_1878.z * int(_233._m5._m3.y)) + _1878.y) * int(_233._m5._m3.x)) + _1878.x) * 2;
        int _1905 = _1899 + 1;
        float3 _2480;
        _2480 = float3(0.0);
        float3 _1660;
        for (int _2472 = 0; _2472 < _596._m0[_1905]; _2480 = _1660, _2472++)
        {
            int _1645 = _596._m0[_1899] + _2472;
            float3 _2544;
            do
            {
                float3 _1932 = _927._m1[_613._m0[_1645]]._m0.xyz - _1102._m0;
                float _1941 = fast::clamp(1.0 - (length(_1932) / _927._m1[_613._m0[_1645]]._m0.w), 0.0, 1.0);
                if (_1941 <= 0.0)
                {
                    _2544 = float3(0.0);
                    break;
                }
                float _1951 = dot(_1102._m1, fast::normalize(_1932));
                float _2543;
                if ((_140._m7 & 120) != int(0u))
                {
                    _2543 = abs(_1951);
                }
                else
                {
                    _2543 = fast::max(0.0, _1951);
                }
                float3 _1991 = (_927._m1[_613._m0[_1645]]._m1.xyz * _927._m1[_613._m0[_1645]]._m1.w) * _233._m13;
                _2544 = powr(fast::max(mix(float3(dot(_1991, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _1991, float3(_233._m14)) * _1941, float3(0.0)), float3(2.2000000476837158203125)) * _2543;
                break;
            } while(false);
            _1660 = _2480 + _2544;
        }
        _2479 = _2480;
    }
    else
    {
        _2479 = float3(0.0);
    }
    float3 _2478;
    _2478 = _2479;
    spvUnsafeArray<uint4, 4> _1616;
    float3 _2554;
    for (int _2473 = 0; _2473 < _958._m0; _2478 = _2554, _2473++)
    {
        _1616[0] = _965._m6[0u];
        _1616[1] = _965._m6[1u];
        _1616[2] = _965._m6[2u];
        _1616[3] = _965._m6[3u];
        if ((_1616[_2473 >> 7][(_2473 >> 5) & 3] & (1u << uint(_2473 & 31))) != 0u)
        {
            float3 _2537;
            do
            {
                float3 _2037 = _958._m1[_2473]._m0.xyz - _1102._m0;
                float _2046 = fast::clamp(1.0 - (length(_2037) / _958._m1[_2473]._m0.w), 0.0, 1.0);
                if (_2046 <= 0.0)
                {
                    _2537 = float3(0.0);
                    break;
                }
                float _2056 = dot(_1102._m1, fast::normalize(_2037));
                float _2536;
                if ((_140._m7 & 120) != int(0u))
                {
                    _2536 = abs(_2056);
                }
                else
                {
                    _2536 = fast::max(0.0, _2056);
                }
                float3 _2096 = (_958._m1[_2473]._m1.xyz * _958._m1[_2473]._m1.w) * _233._m13;
                _2537 = powr(fast::max(mix(float3(dot(_2096, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _2096, float3(_233._m14)) * _2046, float3(0.0)), float3(2.2000000476837158203125)) * _2536;
                break;
            } while(false);
            _2554 = _2478 + _2537;
        }
        else
        {
            _2554 = _2478;
        }
    }
    _1102 = _26{ _1102._m0, _1102._m1, _1102._m2, _1102._m3, _1102._m4, _1102._m5, _1102._m6, _1102._m7, _1102._m8, (powr(fast::max((powr(float3(2.0) + _807.sample(_807Smplr, _1718, level(6.0)).xyz, float3(2.0)) * float3(_233._m12)) * _1749, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _1739)) + (((_2470 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_1749), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _1739)), _2478, length(((_623.sample(_623Smplr, _1102._m7, level(0.0)).xyz * 2.0) - float3(1.0)) * _233._m15) };
    float4x4 _1223 = _233._m1 * _965._m7;
    float4 _1225 = _1223 * _1020;
    out.gl_Position = _1225;
    out.m_1102_m0 = _1102._m0;
    out.m_1102_m1 = _1102._m1;
    out.m_1102_m2 = _1102._m2;
    out.m_1102_m3 = _1102._m3;
    out.m_1102_m4 = _1102._m4;
    out.m_1102_m5 = _1102._m5;
    out.m_1102_m6 = _1102._m6;
    out.m_1102_m7 = _1102._m7;
    out.m_1102_m8 = _1102._m8;
    out.m_1102_m9 = _1102._m9;
    out.m_1102_m10 = _1102._m10;
    out.m_1102_m11 = _1102._m11;
    return out;
}

