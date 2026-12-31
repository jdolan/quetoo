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

struct _140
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

struct _226
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _230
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

struct _232
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _226 _m5;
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
    _230 _m29[2];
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

struct _595
{
    int _m0[1];
};

struct _612
{
    int _m0[1];
};

struct _924
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _926
{
    int _m0;
    _924 _m1[1];
};

struct _957
{
    int _m0;
    _924 _m1[1];
};

struct _964
{
    float4x4 _m0;
    uint4 _m1[4];
    int _m2;
    int _m3;
};

constant spvUnsafeArray<float, 8> _521 = spvUnsafeArray<float, 8>({ 0.125, 0.25, 0.375, 0.5, 0.625, 0.75, 0.875, 1.0 });

struct main0_out
{
    float3 m_1096_m0 [[user(locn0)]];
    float3 m_1096_m1 [[user(locn1)]];
    float3 m_1096_m2 [[user(locn2)]];
    float3 m_1096_m3 [[user(locn3)]];
    float3 m_1096_m4 [[user(locn4)]];
    float3 m_1096_m5 [[user(locn5)]];
    float2 m_1096_m6 [[user(locn6)]];
    float3 m_1096_m7 [[user(locn7)]];
    float4 m_1096_m8 [[user(locn8)]];
    float3 m_1096_m9 [[user(locn9)]];
    float3 m_1096_m10 [[user(locn10)]];
    float m_1096_m11 [[user(locn11)]];
    float4 gl_Position [[position, invariant]];
};

struct main0_in
{
    float3 m_1017 [[attribute(0)]];
    float4 m_1025 [[attribute(1)]];
    float4 m_1033 [[attribute(2)]];
    float2 m_1153 [[attribute(3)]];
};

vertex main0_out main0(main0_in in [[stage_in]], constant _232& _234 [[buffer(0)]], constant _964& _966 [[buffer(1)]], constant _140& _142 [[buffer(2)]], const device _926& _928 [[buffer(3)]], const device _957& _959 [[buffer(4)]], const device _595& _597 [[buffer(5)]], const device _612& _614 [[buffer(6)]], texture3d<float> _624 [[texture(0)]], texture3d<float> _638 [[texture(1)]], texturecube<float> _808 [[texture(2)]], sampler _624Smplr [[sampler(0)]], sampler _638Smplr [[sampler(1)]], sampler _808Smplr [[sampler(2)]])
{
    main0_out out = {};
    _26 _1096 = {};
    float4x4 _1014 = _234._m2 * _966._m0;
    float4 _1022 = float4(in.m_1017, 1.0);
    float4 _1031 = float4(in.m_1025.xyz, 0.0);
    float4 _1039 = float4(in.m_1033.xyz, 0.0);
    float3 _1049 = cross(in.m_1025.xyz, in.m_1033.xyz) * in.m_1033.w;
    float _1050 = _1049.x;
    float4 _1053 = float4(_1050, _1049.yz, 0.0);
    float3 _1056 = _1022.xyz;
    float3 _2401;
    if ((_142._m14 & 1048576) == 1048576)
    {
        _2401 = _1056 + (_1031.xyz * _142._m22);
    }
    else
    {
        _2401 = _1056;
    }
    _1022.x = _2401.x;
    _1022.y = _2401.y;
    _1022.z = _2401.z;
    _1031.x = in.m_1025.x;
    _1031.y = in.m_1025.y;
    _1031.z = in.m_1025.z;
    _1039.x = in.m_1033.x;
    _1039.y = in.m_1033.y;
    _1039.z = in.m_1033.z;
    _1053.x = _1050;
    _1053.y = _1049.y;
    _1053.z = _1049.z;
    float3 _1104 = float3((_966._m0 * _1022).xyz);
    _1096._m0 = _1104;
    _1096._m1 = fast::normalize(float3((_966._m0 * _1031).xyz));
    _1096._m2 = float3((_1014 * _1022).xyz);
    _1096._m3 = fast::normalize(float3((_1014 * _1031).xyz));
    _1096._m4 = fast::normalize(float3((_1014 * _1039).xyz));
    _1096._m5 = fast::normalize(float3((_1014 * _1053).xyz));
    _1096._m6 = in.m_1153;
    _1096._m7 = (_1104 - _234._m5._m0.xyz) / (_234._m5._m1.xyz - _234._m5._m0.xyz);
    float _2406;
    do
    {
        if ((_142._m7 & 16) == 16)
        {
            _2406 = 0.3300000131130218505859375;
            break;
        }
        _2406 = ((_142._m7 & 32) == 32) ? 0.660000026226043701171875 : 1.0;
        break;
    } while(false);
    _1096._m8 = float4(1.0, 1.0, 1.0, _2406);
    bool _1278 = (_142._m14 & 16384) == 16384;
    bool _1285;
    if (_1278)
    {
        _1285 = (_142._m14 & 6291456) == 0;
    }
    else
    {
        _1285 = _1278;
    }
    float2 _2419;
    if (_1285)
    {
        float3 _1295 = fast::normalize(spvInverse4x4(_1014)[3].xyz - _1022.xyz);
        float3 _1297 = fast::normalize(_1031.xyz);
        float3 _1305 = ((_1297 * 2.0) * dot(_1297, _1295)) - _1295;
        _2419 = float2(0.5 + (_1305.y * 0.5), 0.5 - (_1305.z * 0.5));
    }
    else
    {
        _2419 = _1096._m6;
    }
    float2 _2423;
    if ((_142._m14 & 256) == 256)
    {
        float _1335 = 1.0 + ((sin(((float(_234._m11) * 0.001000000047497451305389404296875) * _142._m2.y) * 3.1415927410125732421875) * _142._m2.x) * 0.5);
        _2423 = float2((_2419.x * _1335) + (_142._m1.x - (_142._m1.x * _1335)), (_2419.y * _1335) + (_142._m1.y - (_142._m1.y * _1335)));
    }
    else
    {
        _2423 = _2419;
    }
    float2 _2424;
    if ((_142._m14 & 128) == 128)
    {
        float _1401 = ((float(_234._m11) * 0.001000000047497451305389404296875) * _142._m17) * 6.283185482025146484375;
        float2 _2421;
        if (_1285)
        {
            _2421 = float2(0.5);
        }
        else
        {
            _2421 = _142._m1;
        }
        float _1415 = cos(_1401);
        float _1417 = sin(_1401);
        _2424 = (float2x2(float2(_1415, -_1417), float2(_1417, _1415)) * (_2423 - _2421)) + _2421;
    }
    else
    {
        _2424 = _2423;
    }
    float2 _2425;
    if ((_142._m14 & 8) == 8)
    {
        float2 _2367 = _2424;
        _2367.x = _2424.x + ((_142._m3.x * float(_234._m11)) * 0.001000000047497451305389404296875);
        _2425 = _2367;
    }
    else
    {
        _2425 = _2424;
    }
    float2 _2426;
    if ((_142._m14 & 16) == 16)
    {
        float2 _2370 = _2425;
        _2370.y = _2425.y + ((_142._m3.y * float(_234._m11)) * 0.001000000047497451305389404296875);
        _2426 = _2370;
    }
    else
    {
        _2426 = _2425;
    }
    float2 _2427;
    if ((_142._m14 & 32) == 32)
    {
        float2 _2373 = _2426;
        _2373.x = _2426.x * _142._m4.x;
        _2427 = _2373;
    }
    else
    {
        _2427 = _2426;
    }
    float2 _2445;
    if ((_142._m14 & 64) == 64)
    {
        float2 _2376 = _2427;
        _2376.y = _2427.y * _142._m4.y;
        _2445 = _2376;
    }
    else
    {
        _2445 = _2427;
    }
    float4 _2428;
    if ((_142._m14 & 4) == 4)
    {
        _2428 = _142._m0;
    }
    else
    {
        _2428 = _1096._m8;
    }
    float4 _2438;
    if ((_142._m14 & 512) == 512)
    {
        float4 _2379 = _2428;
        _2379.w = _2428.w * ((sin((((float(_234._m11) * 0.001000000047497451305389404296875) + _142._m16) * _142._m15) * 3.1415927410125732421875) + 1.0) * 0.5);
        _2438 = _2379;
    }
    else
    {
        _2438 = _2428;
    }
    float4 _2439;
    if ((_142._m14 & 4096) == 4096)
    {
        float4 _2383 = _2438;
        _2383.w = _2438.w * ((fast::clamp(in.m_1017.z, _142._m5.x, _142._m5.y) - _142._m5.x) / (_142._m5.y - _142._m5.x));
        _2439 = _2383;
    }
    else
    {
        _2439 = _2438;
    }
    float4 _2440;
    if ((_142._m14 & 8192) == 8192)
    {
        float4 _2389 = _2439;
        _2389.w = _2439.w * (_521[spvSMod((int(in.m_1017.x) + int(in.m_1017.y)) + int(in.m_1017.z), 8)] * _142._m18);
        _2440 = _2389;
    }
    else
    {
        _2440 = _2439;
    }
    _1096 = _26{ _1096._m0, _1096._m1, _1096._m2, _1096._m3, _1096._m4, _1096._m5, _2445, _1096._m7, _2440, _1096._m9, _1096._m10, _1096._m11 };
    float3 _1695 = fast::normalize(_1096._m1);
    float _1716 = 0.5 * _1695.z;
    float _1726 = fast::max(0.25, _638.sample(_638Smplr, _1096._m7, level(0.0)).y) * (1.0 - (_638.sample(_638Smplr, _1096._m7, level(0.0)).x * _234._m16));
    float3 _2447;
    _2447 = float3(0.0);
    for (int _2446 = 0; _2446 < _234._m27; )
    {
        float3 _1814 = (_234._m29[_2446]._m1.xyz * _234._m29[_2446]._m1.w) * _234._m13;
        _2447 += (powr(fast::max(mix(float3(dot(_1814, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _1814, float3(_234._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_234._m29[_2446]._m0.z, 0.0));
        _2446++;
        continue;
    }
    float3 _2456;
    if (_234._m23 == 0)
    {
        int3 _1855 = clamp(int3(floor(((_1096._m0 - _234._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_234._m5._m3.xyz) - int3(1));
        int _1876 = ((((_1855.z * int(_234._m5._m3.y)) + _1855.y) * int(_234._m5._m3.x)) + _1855.x) * 2;
        int _1882 = _1876 + 1;
        float3 _2457;
        _2457 = float3(0.0);
        float3 _1637;
        for (int _2449 = 0; _2449 < _597._m0[_1882]; _2457 = _1637, _2449++)
        {
            int _1622 = _597._m0[_1876] + _2449;
            float3 _2521;
            do
            {
                float3 _1909 = _928._m1[_614._m0[_1622]]._m0.xyz - _1096._m0;
                float _1918 = fast::clamp(1.0 - (length(_1909) / _928._m1[_614._m0[_1622]]._m0.w), 0.0, 1.0);
                if (_1918 <= 0.0)
                {
                    _2521 = float3(0.0);
                    break;
                }
                float _1928 = dot(_1096._m1, fast::normalize(_1909));
                float _2520;
                if ((_142._m7 & 120) != int(0u))
                {
                    _2520 = abs(_1928);
                }
                else
                {
                    _2520 = fast::max(0.0, _1928);
                }
                float3 _1968 = (_928._m1[_614._m0[_1622]]._m1.xyz * _928._m1[_614._m0[_1622]]._m1.w) * _234._m13;
                _2521 = powr(fast::max(mix(float3(dot(_1968, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _1968, float3(_234._m14)) * _1918, float3(0.0)), float3(2.2000000476837158203125)) * _2520;
                break;
            } while(false);
            _1637 = _2457 + _2521;
        }
        _2456 = _2457;
    }
    else
    {
        _2456 = float3(0.0);
    }
    float3 _2455;
    _2455 = _2456;
    spvUnsafeArray<uint4, 4> _1593;
    float3 _2531;
    for (int _2450 = 0; _2450 < _959._m0; _2455 = _2531, _2450++)
    {
        _1593[0] = _966._m1[0u];
        _1593[1] = _966._m1[1u];
        _1593[2] = _966._m1[2u];
        _1593[3] = _966._m1[3u];
        if ((_1593[_2450 >> 7][(_2450 >> 5) & 3] & (1u << uint(_2450 & 31))) != 0u)
        {
            float3 _2514;
            do
            {
                float3 _2014 = _959._m1[_2450]._m0.xyz - _1096._m0;
                float _2023 = fast::clamp(1.0 - (length(_2014) / _959._m1[_2450]._m0.w), 0.0, 1.0);
                if (_2023 <= 0.0)
                {
                    _2514 = float3(0.0);
                    break;
                }
                float _2033 = dot(_1096._m1, fast::normalize(_2014));
                float _2513;
                if ((_142._m7 & 120) != int(0u))
                {
                    _2513 = abs(_2033);
                }
                else
                {
                    _2513 = fast::max(0.0, _2033);
                }
                float3 _2073 = (_959._m1[_2450]._m1.xyz * _959._m1[_2450]._m1.w) * _234._m13;
                _2514 = powr(fast::max(mix(float3(dot(_2073, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _2073, float3(_234._m14)) * _2023, float3(0.0)), float3(2.2000000476837158203125)) * _2513;
                break;
            } while(false);
            _2531 = _2455 + _2514;
        }
        else
        {
            _2531 = _2455;
        }
    }
    _1096 = _26{ _1096._m0, _1096._m1, _1096._m2, _1096._m3, _1096._m4, _1096._m5, _1096._m6, _1096._m7, _1096._m8, (powr(fast::max((powr(float3(2.0) + _808.sample(_808Smplr, _1695, level(6.0)).xyz, float3(2.0)) * float3(_234._m12)) * _1726, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _1716)) + (((_2447 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_1726), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _1716)), _2455, length(((_624.sample(_624Smplr, _1096._m7, level(0.0)).xyz * 2.0) - float3(1.0)) * _234._m15) };
    float4x4 _1200 = _234._m1 * _1014;
    float4 _1202 = _1200 * _1022;
    out.gl_Position = _1202;
    out.m_1096_m0 = _1096._m0;
    out.m_1096_m1 = _1096._m1;
    out.m_1096_m2 = _1096._m2;
    out.m_1096_m3 = _1096._m3;
    out.m_1096_m4 = _1096._m4;
    out.m_1096_m5 = _1096._m5;
    out.m_1096_m6 = _1096._m6;
    out.m_1096_m7 = _1096._m7;
    out.m_1096_m8 = _1096._m8;
    out.m_1096_m9 = _1096._m9;
    out.m_1096_m10 = _1096._m10;
    out.m_1096_m11 = _1096._m11;
    return out;
}

