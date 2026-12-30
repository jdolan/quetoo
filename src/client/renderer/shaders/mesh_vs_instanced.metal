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

struct _29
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

struct _154
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _159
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

struct _161
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _154 _m5;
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
    _159 _m29[2];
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
};

struct _203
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
};

struct _645
{
    int _m0[1];
};

struct _662
{
    int _m0[1];
};

struct _1458
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _1460
{
    int _m0;
    _1458 _m1[1];
};

struct _1491
{
    int _m0;
    _1458 _m1[1];
};

struct _1498
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _1500
{
    float4x4 _m0;
    float _m1;
    float _m2;
    float _m3;
    float _m4;
    float4 _m5;
    uint4 _m6[4];
    float4 _m7;
    float4 _m8;
    float4 _m9;
    _1498 _m10[4];
};

constant spvUnsafeArray<float, 8> _571 = spvUnsafeArray<float, 8>({ 0.125, 0.25, 0.375, 0.5, 0.625, 0.75, 0.875, 1.0 });

struct main0_out
{
    float3 m_1762_m0 [[user(locn0)]];
    float3 m_1762_m1 [[user(locn1)]];
    float3 m_1762_m2 [[user(locn2)]];
    float3 m_1762_m3 [[user(locn3)]];
    float3 m_1762_m4 [[user(locn4)]];
    float3 m_1762_m5 [[user(locn5)]];
    float2 m_1762_m6 [[user(locn6)]];
    float3 m_1762_m7 [[user(locn7)]];
    float4 m_1762_m8 [[user(locn8)]];
    float3 m_1762_m9 [[user(locn9)]];
    float3 m_1762_m10 [[user(locn10)]];
    float m_1762_m11 [[user(locn11)]];
    float m_1545 [[user(locn12)]];
    float m_1821 [[user(locn13)]];
    float4 gl_Position [[position, invariant]];
};

struct main0_in
{
    float3 m_1577 [[attribute(0)]];
    float3 m_1590 [[attribute(1)]];
    float3 m_1603 [[attribute(2)]];
    float3 m_1616 [[attribute(3)]];
    float2 m_1817 [[attribute(4)]];
    float3 m_1579 [[attribute(5)]];
    float3 m_1592 [[attribute(6)]];
    float3 m_1605 [[attribute(7)]];
    float3 m_1618 [[attribute(8)]];
    float4 m_831 [[attribute(9)]];
    float4 m_830 [[attribute(10)]];
    float4 m_1836 [[attribute(11)]];
    float m_1822 [[attribute(12)]];
};

vertex main0_out main0(main0_in in [[stage_in]], constant _161& _163 [[buffer(0)]], constant _1500& _1502 [[buffer(1)]], constant _203& _205 [[buffer(2)]], const device _1460& _1462 [[buffer(3)]], const device _1491& _1493 [[buffer(4)]], const device _645& _647 [[buffer(5)]], const device _662& _664 [[buffer(6)]], texture3d<float> _674 [[texture(0)]], texture3d<float> _688 [[texture(1)]], texturecube<float> _1342 [[texture(2)]], sampler _674Smplr [[sampler(0)]], sampler _688Smplr [[sampler(1)]], sampler _1342Smplr [[sampler(2)]])
{
    main0_out out = {};
    _29 _1762 = {};
    do
    {
        float _3659;
        do
        {
            if (_1502._m7.x <= 0.0)
            {
                _3659 = 0.0;
                break;
            }
            _3659 = fast::clamp((distance(in.m_831.xyz, -(transpose(float3x3(_163._m2[0].xyz, _163._m2[1].xyz, _163._m2[2].xyz)) * _163._m2[3].xyz)) - (_1502._m7.x - _1502._m7.y)) / _1502._m7.y, 0.0, 1.0);
            break;
        } while(false);
        out.m_1545 = _3659;
        if (out.m_1545 >= 1.0)
        {
            out.gl_Position = float4(2.0, 2.0, 2.0, 1.0);
            break;
        }
        float3 _1962 = in.m_830.xyz * 0.01745329238474369049072265625;
        float _1964 = _1962.x;
        float _1965 = sin(_1964);
        float _1968 = cos(_1964);
        float _1970 = _1962.y;
        float _1971 = sin(_1970);
        float _1974 = cos(_1970);
        float _1976 = _1962.z;
        float _1977 = sin(_1976);
        float _1980 = cos(_1976);
        float _1983 = _1968 * _1974;
        float _1985 = _1983 * in.m_831.w;
        float _1988 = _1968 * _1971;
        float _1990 = _1988 * in.m_831.w;
        float _1992 = -_1965;
        float _1994 = _1992 * in.m_831.w;
        float _1998 = _1977 * _1965;
        float _2003 = _1980 * _1971;
        float _3882 = -_2003;
        float _2004 = fma(_1998, _1974, _3882);
        float _2006 = _2004 * in.m_831.w;
        float _2014 = _1980 * _1974;
        float _2015 = fma(_1998, _1971, _2014);
        float _2017 = _2015 * in.m_831.w;
        float _2020 = _1977 * _1968;
        float _2022 = _2020 * in.m_831.w;
        float _2026 = _1980 * _1965;
        float _2031 = _1977 * _1971;
        float _2032 = fma(_2026, _1974, _2031);
        float _2034 = _2032 * in.m_831.w;
        float _2042 = _1977 * _1974;
        float _3883 = -_2042;
        float _2043 = fma(_2026, _1971, _3883);
        float _2045 = _2043 * in.m_831.w;
        float _2048 = _1980 * _1968;
        float _2050 = _2048 * in.m_831.w;
        float4 _2073 = float4(_1985, _1990, _1994, 0.0);
        float4 _2074 = float4(_2006, _2017, _2022, 0.0);
        float4 _2075 = float4(_2034, _2045, _2050, 0.0);
        float4 _2076 = float4(in.m_831.xyz, 1.0);
        float4x4 _2077 = float4x4(_2073, _2074, _2075, _2076);
        float4x4 _1569 = _2077 * _1502._m0;
        float4x4 _1574 = _163._m2 * _1569;
        float3 _1583 = float3(_1502._m1);
        float4 _1588 = float4(mix(in.m_1577, in.m_1579, _1583), 1.0);
        float3 _1597 = mix(in.m_1590, in.m_1592, _1583);
        float _1598 = _1597.x;
        float4 _1601 = float4(_1598, _1597.yz, 0.0);
        float3 _1610 = mix(in.m_1603, in.m_1605, _1583);
        float _1611 = _1610.x;
        float4 _1614 = float4(_1611, _1610.yz, 0.0);
        float3 _1623 = mix(in.m_1616, in.m_1618, _1583);
        float _1624 = _1623.x;
        float4 _1627 = float4(_1624, _1623.yz, 0.0);
        float3 _1630 = _1588.xyz;
        float3 _3660;
        if ((_205._m14 & 1048576) == 1048576)
        {
            _3660 = _1630 + (_1601.xyz * _205._m22);
        }
        else
        {
            _3660 = _1630;
        }
        _1588.x = _3660.x;
        _1588.y = _3660.y;
        _1588.z = _3660.z;
        _1601.x = _1598;
        _1601.y = _1597.y;
        _1601.z = _1597.z;
        _1614.x = _1611;
        _1614.y = _1610.y;
        _1614.z = _1610.z;
        _1627.x = _1624;
        _1627.y = _1623.y;
        _1627.z = _1623.z;
        float4 _1672 = _1569 * _1588;
        float3 _1676 = float3(_1672.xyz);
        float3 _3669;
        do
        {
            float _2115 = _1672.z - in.m_831.z;
            if ((_1502._m9.w <= 0.0) || (_2115 <= 0.0))
            {
                _3669 = float3(0.0);
                break;
            }
            float _2132 = dot(in.m_831.xy, _1502._m8.xy) - _1502._m9.y;
            float _2135 = _2132 * _1502._m9.x;
            float _2146 = dot(in.m_831.xy, float2(-_1502._m8.y, _1502._m8.x)) * _1502._m9.x;
            float _2181 = float(_163._m11);
            float2 _3666;
            _3666 = float2(0.0);
            float2 _3904;
            for (int _3665 = 0; _3665 < 4; _3666 = _3904, _3665++)
            {
                if (_1502._m10[_3665]._m0.w <= 0.0)
                {
                    break;
                }
                float3 _2297 = _1502._m10[_3665]._m1.xyz - _1502._m10[_3665]._m0.xyz;
                float _2310 = fast::clamp(dot(_1676 - _1502._m10[_3665]._m0.xyz, _2297) / fast::max(dot(_2297, _2297), 9.9999997473787516355514526367188e-05), 0.0, 1.0);
                float3 _2319 = _1676 - (_1502._m10[_3665]._m0.xyz + (_2297 * _2310));
                float _2325 = mix(_1502._m10[_3665]._m0.w, _1502._m10[_3665]._m1.w, _2310);
                float _2332 = dot(_2319, _2319) / (_2325 * _2325);
                float _2335 = exp(-_2332);
                float _2340 = fast::max(fma(-sqrt(_2332), 0.3333333432674407958984375, 1.0), 0.0);
                float2 _2376 = ((((_1502._m10[_3665]._m2.xyz * mix(_1502._m10[_3665]._m3.x, _1502._m10[_3665]._m3.y, _2310)) * _2335) * _2340) - (cross(_1502._m10[_3665]._m2.xyz, _2319) * ((((_1502._m10[_3665]._m2.w * (1.0 - _2335)) / fast::max(_2332, 9.9999997473787516355514526367188e-05)) * _2340) * _2340))).xy;
                _3904 = select(_3666, _2376, bool2(dot(_2376, _2376) > dot(_3666, _3666)));
            }
            float2 _2220 = ((_1502._m8.xy * fast::max(fma(_1502._m8.w, ((sin(fma(_2132, _1502._m9.x, 0.300000011920928955078125 * _2146) + _1502._m9.z) + sin(fma(0.589999973773956298828125, _1502._m9.z, fma(0.430000007152557373046875, _2135, _2146 * (-0.699999988079071044921875))) + 1.0)) + sin(fma(-1.60000002384185791015625, _1502._m9.z, fma(1.89999997615814208984375, _2135, 0.20000000298023223876953125 * _2146)) + 2.0)) * 0.3333333432674407958984375, _1502._m8.z), 0.0)) * fma(0.300000011920928955078125, sin(fma(_2181 * 0.001000000047497451305389404296875, _1502._m7.w, dot(in.m_831.xy, float2(0.709999978542327880859375, 1.12999999523162841796875)))), 1.0)) + (_3666 * fma(0.4000000059604644775390625, sin(fma(_2181 * 0.0040000001899898052215576171875, _1502._m7.w, dot(in.m_831.xy, float2(2.2999999523162841796875, 1.7000000476837158203125)))), 1.0));
            float _2222 = length(_2220);
            if (_2222 <= 0.0)
            {
                _3669 = float3(0.0);
                break;
            }
            float _2228 = 0.699999988079071044921875 * _2115;
            float _2246 = _2228 * (1.0 - exp((((((-_1502._m9.w) * _2222) * _2115) * _2115) / in.m_831.w) / _2228));
            _3669 = float3((_2220 / float2(_2222)) * _2246, (((-0.5) * _2246) * _2246) / _2115);
            break;
        } while(false);
        float3 _1734 = _1569[0].xyz;
        float3 _1754 = _1588.xyz + ((transpose(float3x3(_1734, _1569[1].xyz, _1569[2].xyz)) * _3669) / float3(dot(_1734, _1734)));
        float4 _3590 = _1588;
        _3590.x = _1754.x;
        _3590.y = _1754.y;
        _3590.z = _1754.z;
        float3 _1769 = float3((_1569 * _3590).xyz);
        _1762._m0 = _1769;
        _1762._m1 = fast::normalize(float3((_1569 * _1601).xyz));
        _1762._m2 = float3((_1574 * _3590).xyz);
        _1762._m3 = fast::normalize(float3((_1574 * _1601).xyz));
        _1762._m4 = fast::normalize(float3((_1574 * _1614).xyz));
        _1762._m5 = fast::normalize(float3((_1574 * _1627).xyz));
        _1762._m6 = in.m_1817;
        out.m_1821 = in.m_1822;
        _1762._m7 = (_1769 - _163._m5._m0.xyz) / (_163._m5._m1.xyz - _163._m5._m0.xyz);
        _1762._m8 = _1502._m5 * in.m_1836;
        float _3686;
        do
        {
            if ((_205._m7 & 16) == 16)
            {
                _3686 = 0.3300000131130218505859375;
                break;
            }
            _3686 = ((_205._m7 & 32) == 32) ? 0.660000026226043701171875 : 1.0;
            break;
        } while(false);
        _1762._m8.w *= _3686;
        bool _2442 = (_205._m14 & 16384) == 16384;
        bool _2449;
        if (_2442)
        {
            _2449 = (_205._m14 & 6291456) == 0;
        }
        else
        {
            _2449 = _2442;
        }
        float2 _3709;
        if (_2449)
        {
            float3 _2459 = fast::normalize(spvInverse4x4(_1574)[3].xyz - _3590.xyz);
            float3 _2461 = fast::normalize(_1601.xyz);
            float3 _2469 = ((_2461 * 2.0) * dot(_2461, _2459)) - _2459;
            _3709 = float2(fma(_2469.y, 0.5, 0.5), fma(-_2469.z, 0.5, 0.5));
        }
        else
        {
            _3709 = _1762._m6;
        }
        float2 _3713;
        if ((_205._m14 & 256) == 256)
        {
            float _2499 = fma(sin(((float(_163._m11) * 0.001000000047497451305389404296875) * _205._m2.y) * 3.1415927410125732421875) * _205._m2.x, 0.5, 1.0);
            _3713 = float2(fma(_3709.x, _2499, fma(-_205._m1.x, _2499, _205._m1.x)), fma(_3709.y, _2499, fma(-_205._m1.y, _2499, _205._m1.y)));
        }
        else
        {
            _3713 = _3709;
        }
        float2 _3714;
        if ((_205._m14 & 128) == 128)
        {
            float _2565 = ((float(_163._m11) * 0.001000000047497451305389404296875) * _205._m17) * 6.283185482025146484375;
            float2 _3711;
            if (_2449)
            {
                _3711 = float2(0.5);
            }
            else
            {
                _3711 = _205._m1;
            }
            float _2579 = cos(_2565);
            float _2581 = sin(_2565);
            _3714 = (float2x2(float2(_2579, -_2581), float2(_2581, _2579)) * (_3713 - _3711)) + _3711;
        }
        else
        {
            _3714 = _3713;
        }
        float2 _3715;
        if ((_205._m14 & 8) == 8)
        {
            float2 _3625 = _3714;
            _3625.x = fma(_205._m3.x * float(_163._m11), 0.001000000047497451305389404296875, _3714.x);
            _3715 = _3625;
        }
        else
        {
            _3715 = _3714;
        }
        float2 _3716;
        if ((_205._m14 & 16) == 16)
        {
            float2 _3628 = _3715;
            _3628.y = fma(_205._m3.y * float(_163._m11), 0.001000000047497451305389404296875, _3715.y);
            _3716 = _3628;
        }
        else
        {
            _3716 = _3715;
        }
        float2 _3717;
        if ((_205._m14 & 32) == 32)
        {
            float2 _3631 = _3716;
            _3631.x = _3716.x * _205._m4.x;
            _3717 = _3631;
        }
        else
        {
            _3717 = _3716;
        }
        float2 _3735;
        if ((_205._m14 & 64) == 64)
        {
            float2 _3634 = _3717;
            _3634.y = _3717.y * _205._m4.y;
            _3735 = _3634;
        }
        else
        {
            _3735 = _3717;
        }
        float4 _3718;
        if ((_205._m14 & 4) == 4)
        {
            _3718 = _205._m0;
        }
        else
        {
            _3718 = _1762._m8;
        }
        float4 _3728;
        if ((_205._m14 & 512) == 512)
        {
            float4 _3637 = _3718;
            _3637.w = _3718.w * ((sin((fma(float(_163._m11), 0.001000000047497451305389404296875, _205._m16) * _205._m15) * 3.1415927410125732421875) + 1.0) * 0.5);
            _3728 = _3637;
        }
        else
        {
            _3728 = _3718;
        }
        float4 _3729;
        if ((_205._m14 & 4096) == 4096)
        {
            float4 _3641 = _3728;
            _3641.w = _3728.w * ((fast::clamp(in.m_1577.z, _205._m5.x, _205._m5.y) - _205._m5.x) / (_205._m5.y - _205._m5.x));
            _3729 = _3641;
        }
        else
        {
            _3729 = _3728;
        }
        float4 _3730;
        if ((_205._m14 & 8192) == 8192)
        {
            float4 _3647 = _3729;
            _3647.w = _3729.w * (_571[spvSMod((int(in.m_1577.x) + int(in.m_1577.y)) + int(in.m_1577.z), 8)] * _205._m18);
            _3730 = _3647;
        }
        else
        {
            _3730 = _3729;
        }
        _1762 = _29{ _1762._m0, _1762._m1, _1762._m2, _1762._m3, _1762._m4, _1762._m5, _3735, _1762._m7, _3730, _1762._m9, _1762._m10, _1762._m11 };
        float3 _2859 = fast::normalize(_1762._m1);
        float _2881 = fma(0.5, _2859.z, 0.5);
        float4 _2918 = _688.sample(_688Smplr, _1762._m7, level(0.0));
        float _2890 = fast::max(0.25, _2918.y) * fma(-_2918.x, _163._m16, 1.0);
        float3 _3737;
        _3737 = float3(0.0);
        for (int _3736 = 0; _3736 < _163._m27; )
        {
            float3 _2978 = (_163._m29[_3736]._m1.xyz * _163._m29[_3736]._m1.w) * _163._m13;
            _3737 += (powr(fast::max(mix(float3(dot(_2978, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _2978, float3(_163._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_163._m29[_3736]._m0.z, 0.0));
            _3736++;
            continue;
        }
        float3 _3746;
        if (_163._m23 == 0)
        {
            int3 _3019 = clamp(int3(floor(fma(_1762._m0 - _163._m5._m0.xyz, float3(0.03125), float3(0.001000000047497451305389404296875)))), int3(0), int3(_163._m5._m3.xyz) - int3(1));
            int _3040 = ((((_3019.z * int(_163._m5._m3.y)) + _3019.y) * int(_163._m5._m3.x)) + _3019.x) * 2;
            int _3046 = _3040 + 1;
            float3 _3747;
            _3747 = float3(0.0);
            float3 _2801;
            for (int _3739 = 0; _3739 < _647._m0[_3046]; _3747 = _2801, _3739++)
            {
                int _2786 = _647._m0[_3040] + _3739;
                float3 _3811;
                do
                {
                    float3 _3073 = _1462._m1[_664._m0[_2786]]._m0.xyz - _1762._m0;
                    float _3082 = fast::clamp(1.0 - (length(_3073) / _1462._m1[_664._m0[_2786]]._m0.w), 0.0, 1.0);
                    if (_3082 <= 0.0)
                    {
                        _3811 = float3(0.0);
                        break;
                    }
                    float _3092 = dot(_1762._m1, fast::normalize(_3073));
                    float _3810;
                    if ((_205._m7 & 120) != int(0u))
                    {
                        _3810 = abs(_3092);
                    }
                    else
                    {
                        _3810 = fast::max(0.0, _3092);
                    }
                    float3 _3132 = (_1462._m1[_664._m0[_2786]]._m1.xyz * _1462._m1[_664._m0[_2786]]._m1.w) * _163._m13;
                    _3811 = powr(fast::max(mix(float3(dot(_3132, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _3132, float3(_163._m14)) * _3082, float3(0.0)), float3(2.2000000476837158203125)) * _3810;
                    break;
                } while(false);
                _2801 = _3747 + _3811;
            }
            _3746 = _3747;
        }
        else
        {
            _3746 = float3(0.0);
        }
        float3 _3745;
        _3745 = _3746;
        spvUnsafeArray<uint4, 4> _2757;
        float3 _3822;
        for (int _3740 = 0; _3740 < _1493._m0; _3745 = _3822, _3740++)
        {
            _2757[0] = _1502._m6[0];
            _2757[1] = _1502._m6[1];
            _2757[2] = _1502._m6[2];
            _2757[3] = _1502._m6[3];
            if ((_2757[_3740 >> 7][(_3740 >> 5) & 3] & (1u << uint(_3740 & 31))) != 0u)
            {
                float3 _3804;
                do
                {
                    float3 _3178 = _1493._m1[_3740]._m0.xyz - _1762._m0;
                    float _3187 = fast::clamp(1.0 - (length(_3178) / _1493._m1[_3740]._m0.w), 0.0, 1.0);
                    if (_3187 <= 0.0)
                    {
                        _3804 = float3(0.0);
                        break;
                    }
                    float _3197 = dot(_1762._m1, fast::normalize(_3178));
                    float _3803;
                    if ((_205._m7 & 120) != int(0u))
                    {
                        _3803 = abs(_3197);
                    }
                    else
                    {
                        _3803 = fast::max(0.0, _3197);
                    }
                    float3 _3237 = (_1493._m1[_3740]._m1.xyz * _1493._m1[_3740]._m1.w) * _163._m13;
                    _3804 = powr(fast::max(mix(float3(dot(_3237, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _3237, float3(_163._m14)) * _3187, float3(0.0)), float3(2.2000000476837158203125)) * _3803;
                    break;
                } while(false);
                _3822 = _3745 + _3804;
            }
            else
            {
                _3822 = _3745;
            }
        }
        _1762 = _29{ _1762._m0, _1762._m1, _1762._m2, _1762._m3, _1762._m4, _1762._m5, _1762._m6, _1762._m7, _1762._m8, (powr(fast::max((powr(float3(2.0) + _1342.sample(_1342Smplr, _2859, level(6.0)).xyz, float3(2.0)) * float3(_163._m12)) * _2890, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, _2881)) + (((_3737 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_2890), float3(0.0)), float3(2.2000000476837158203125))) * (1.0 - _2881)), _3745, length(((_674.sample(_674Smplr, _1762._m7, level(0.0)).xyz * 2.0) - float3(1.0)) * _163._m15) };
        float4x4 _1869 = _163._m1 * _1574;
        float4 _1871 = _1869 * _3590;
        out.gl_Position = _1871;
        break;
    } while(false);
    out.m_1762_m0 = _1762._m0;
    out.m_1762_m1 = _1762._m1;
    out.m_1762_m2 = _1762._m2;
    out.m_1762_m3 = _1762._m3;
    out.m_1762_m4 = _1762._m4;
    out.m_1762_m5 = _1762._m5;
    out.m_1762_m6 = _1762._m6;
    out.m_1762_m7 = _1762._m7;
    out.m_1762_m8 = _1762._m8;
    out.m_1762_m9 = _1762._m9;
    out.m_1762_m10 = _1762._m10;
    out.m_1762_m11 = _1762._m11;
    return out;
}

