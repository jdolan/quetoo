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

struct _160
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _165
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

struct _167
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _160 _m5;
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
    _165 _m29[2];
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

struct _209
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

struct _651
{
    int _m0[1];
};

struct _668
{
    int _m0[1];
};

struct _1500
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _1502
{
    int _m0;
    _1500 _m1[1];
};

struct _1533
{
    int _m0;
    _1500 _m1[1];
};

struct _1540
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _1542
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
    _1540 _m10[4];
    float4 _m11;
};

constant spvUnsafeArray<float, 8> _577 = spvUnsafeArray<float, 8>({ 0.125, 0.25, 0.375, 0.5, 0.625, 0.75, 0.875, 1.0 });

struct main0_out
{
    float3 m_1814_m0 [[user(locn0)]];
    float3 m_1814_m1 [[user(locn1)]];
    float3 m_1814_m2 [[user(locn2)]];
    float3 m_1814_m3 [[user(locn3)]];
    float3 m_1814_m4 [[user(locn4)]];
    float3 m_1814_m5 [[user(locn5)]];
    float2 m_1814_m6 [[user(locn6)]];
    float3 m_1814_m7 [[user(locn7)]];
    float4 m_1814_m8 [[user(locn8)]];
    float3 m_1814_m9 [[user(locn9)]];
    float3 m_1814_m10 [[user(locn10)]];
    float m_1814_m11 [[user(locn11)]];
    float m_1587 [[user(locn12)]];
    float m_1873 [[user(locn13)]];
    float4 gl_Position [[position, invariant]];
};

struct main0_in
{
    float3 m_1629 [[attribute(0)]];
    float3 m_1642 [[attribute(1)]];
    float3 m_1655 [[attribute(2)]];
    float3 m_1668 [[attribute(3)]];
    float2 m_1869 [[attribute(4)]];
    float3 m_1631 [[attribute(5)]];
    float3 m_1644 [[attribute(6)]];
    float3 m_1657 [[attribute(7)]];
    float3 m_1670 [[attribute(8)]];
    float4 m_837 [[attribute(9)]];
    float4 m_836 [[attribute(10)]];
    float4 m_1888 [[attribute(11)]];
    float m_1874 [[attribute(12)]];
};

vertex main0_out main0(main0_in in [[stage_in]], constant _167& _169 [[buffer(0)]], constant _1542& _1544 [[buffer(1)]], constant _209& _211 [[buffer(2)]], const device _1502& _1504 [[buffer(3)]], const device _1533& _1535 [[buffer(4)]], const device _651& _653 [[buffer(5)]], const device _668& _670 [[buffer(6)]], texture3d<float> _680 [[texture(0)]], texture3d<float> _694 [[texture(1)]], texturecube<float> _1384 [[texture(2)]], sampler _680Smplr [[sampler(0)]], sampler _694Smplr [[sampler(1)]], sampler _1384Smplr [[sampler(2)]])
{
    main0_out out = {};
    _29 _1814 = {};
    do
    {
        float _3779;
        do
        {
            if (_1544._m11.x > 0.0)
            {
                float _1969 = distance(in.m_837.xyz, -(transpose(float3x3(_169._m2[0].xyz, _169._m2[1].xyz, _169._m2[2].xyz)) * _169._m2[3].xyz));
                if (_1969 < _1544._m11.x)
                {
                    _3779 = fast::clamp((_1969 - (_1544._m11.x - _1544._m11.y)) / _1544._m11.y, 0.0, 1.0) - 1.0;
                    break;
                }
            }
            float _3778;
            do
            {
                if (_1544._m7.x <= 0.0)
                {
                    _3778 = 0.0;
                    break;
                }
                _3778 = fast::clamp((distance(in.m_837.xyz, -(transpose(float3x3(_169._m2[0].xyz, _169._m2[1].xyz, _169._m2[2].xyz)) * _169._m2[3].xyz)) - (_1544._m7.x - _1544._m7.y)) / _1544._m7.y, 0.0, 1.0);
                break;
            } while(false);
            _3779 = _3778;
            break;
        } while(false);
        out.m_1587 = _3779;
        bool _1599 = out.m_1587 >= 1.0;
        bool _1606;
        if (!_1599)
        {
            _1606 = out.m_1587 <= (-1.0);
        }
        else
        {
            _1606 = _1599;
        }
        if (_1606)
        {
            out.gl_Position = float4(2.0, 2.0, 2.0, 1.0);
            break;
        }
        float3 _2076 = in.m_836.xyz * 0.01745329238474369049072265625;
        float _2078 = _2076.x;
        float _2079 = sin(_2078);
        float _2082 = cos(_2078);
        float _2084 = _2076.y;
        float _2085 = sin(_2084);
        float _2088 = cos(_2084);
        float _2090 = _2076.z;
        float _2091 = sin(_2090);
        float _2094 = cos(_2090);
        float _2097 = _2082 * _2088;
        float _2099 = _2097 * in.m_837.w;
        float _2102 = _2082 * _2085;
        float _2104 = _2102 * in.m_837.w;
        float _2106 = -_2079;
        float _2108 = _2106 * in.m_837.w;
        float _2112 = _2091 * _2079;
        float _2114 = _2112 * _2088;
        float _2117 = _2094 * _2085;
        float _2118 = _2114 - _2117;
        float _2120 = _2118 * in.m_837.w;
        float _2125 = _2112 * _2085;
        float _2128 = _2094 * _2088;
        float _2129 = _2125 + _2128;
        float _2131 = _2129 * in.m_837.w;
        float _2134 = _2091 * _2082;
        float _2136 = _2134 * in.m_837.w;
        float _2140 = _2094 * _2079;
        float _2142 = _2140 * _2088;
        float _2145 = _2091 * _2085;
        float _2146 = _2142 + _2145;
        float _2148 = _2146 * in.m_837.w;
        float _2153 = _2140 * _2085;
        float _2156 = _2091 * _2088;
        float _2157 = _2153 - _2156;
        float _2159 = _2157 * in.m_837.w;
        float _2162 = _2094 * _2082;
        float _2164 = _2162 * in.m_837.w;
        float4 _2187 = float4(_2099, _2104, _2108, 0.0);
        float4 _2188 = float4(_2120, _2131, _2136, 0.0);
        float4 _2189 = float4(_2148, _2159, _2164, 0.0);
        float4 _2190 = float4(in.m_837.xyz, 1.0);
        float4x4 _2191 = float4x4(_2187, _2188, _2189, _2190);
        float4x4 _1621 = _2191 * _1544._m0;
        float4x4 _1626 = _169._m2 * _1621;
        float3 _1635 = float3(_1544._m1);
        float4 _1640 = float4(mix(in.m_1629, in.m_1631, _1635), 1.0);
        float3 _1649 = mix(in.m_1642, in.m_1644, _1635);
        float _1650 = _1649.x;
        float4 _1653 = float4(_1650, _1649.yz, 0.0);
        float3 _1662 = mix(in.m_1655, in.m_1657, _1635);
        float _1663 = _1662.x;
        float4 _1666 = float4(_1663, _1662.yz, 0.0);
        float3 _1675 = mix(in.m_1668, in.m_1670, _1635);
        float _1676 = _1675.x;
        float4 _1679 = float4(_1676, _1675.yz, 0.0);
        float3 _1682 = _1640.xyz;
        float3 _3780;
        if ((_211._m14 & 1048576) == 1048576)
        {
            _3780 = _1682 + (_1653.xyz * _211._m22);
        }
        else
        {
            _3780 = _1682;
        }
        _1640.x = _3780.x;
        _1640.y = _3780.y;
        _1640.z = _3780.z;
        _1653.x = _1650;
        _1653.y = _1649.y;
        _1653.z = _1649.z;
        _1666.x = _1663;
        _1666.y = _1662.y;
        _1666.z = _1662.z;
        _1679.x = _1676;
        _1679.y = _1675.y;
        _1679.z = _1675.z;
        float4 _1724 = _1621 * _1640;
        float3 _1728 = float3(_1724.xyz);
        float3 _3789;
        do
        {
            float _2229 = _1724.z - in.m_837.z;
            if ((_1544._m9.w <= 0.0) || (_2229 <= 0.0))
            {
                _3789 = float3(0.0);
                break;
            }
            float _2249 = (dot(in.m_837.xy, _1544._m8.xy) - _1544._m9.y) * _1544._m9.x;
            float _2260 = dot(in.m_837.xy, float2(-_1544._m8.y, _1544._m8.x)) * _1544._m9.x;
            float _2295 = float(_169._m11);
            float2 _3786;
            _3786 = float2(0.0);
            float2 _4131;
            for (int _3785 = 0; _3785 < 4; _3786 = _4131, _3785++)
            {
                if (_1544._m10[_3785]._m0.w <= 0.0)
                {
                    break;
                }
                float3 _2411 = _1544._m10[_3785]._m1.xyz - _1544._m10[_3785]._m0.xyz;
                float _2424 = fast::clamp(dot(_1728 - _1544._m10[_3785]._m0.xyz, _2411) / fast::max(dot(_2411, _2411), 9.9999997473787516355514526367188e-05), 0.0, 1.0);
                float3 _2433 = _1728 - (_1544._m10[_3785]._m0.xyz + (_2411 * _2424));
                float _2439 = mix(_1544._m10[_3785]._m0.w, _1544._m10[_3785]._m1.w, _2424);
                float _2446 = dot(_2433, _2433) / (_2439 * _2439);
                float _2449 = exp(-_2446);
                float _2454 = fast::max(1.0 - (sqrt(_2446) * 0.3333333432674407958984375), 0.0);
                float2 _2490 = ((((_1544._m10[_3785]._m2.xyz * mix(_1544._m10[_3785]._m3.x, _1544._m10[_3785]._m3.y, _2424)) * _2449) * _2454) - (cross(_1544._m10[_3785]._m2.xyz, _2433) * ((((_1544._m10[_3785]._m2.w * (1.0 - _2449)) / fast::max(_2446, 9.9999997473787516355514526367188e-05)) * _2454) * _2454))).xy;
                _4131 = select(_3786, _2490, bool2(dot(_2490, _2490) > dot(_3786, _3786)));
            }
            float2 _2334 = ((_1544._m8.xy * fast::max(_1544._m8.z + (_1544._m8.w * (((sin((_2249 + (0.300000011920928955078125 * _2260)) + _1544._m9.z) + sin((((0.430000007152557373046875 * _2249) - (0.699999988079071044921875 * _2260)) + (0.589999973773956298828125 * _1544._m9.z)) + 1.0)) + sin((((1.89999997615814208984375 * _2249) + (0.20000000298023223876953125 * _2260)) - (1.60000002384185791015625 * _1544._m9.z)) + 2.0)) * 0.3333333432674407958984375)), 0.0)) * (1.0 + (0.300000011920928955078125 * sin(((_2295 * 0.001000000047497451305389404296875) * _1544._m7.w) + dot(in.m_837.xy, float2(0.709999978542327880859375, 1.12999999523162841796875)))))) + (_3786 * (1.0 + (0.4000000059604644775390625 * sin(((_2295 * 0.0040000001899898052215576171875) * _1544._m7.w) + dot(in.m_837.xy, float2(2.2999999523162841796875, 1.7000000476837158203125))))));
            float _2336 = length(_2334);
            if (_2336 <= 0.0)
            {
                _3789 = float3(0.0);
                break;
            }
            float _2342 = 0.699999988079071044921875 * _2229;
            float _2360 = _2342 * (1.0 - exp((((((-_1544._m9.w) * _2336) * _2229) * _2229) / in.m_837.w) / _2342));
            float2 _2366 = (_2334 / float2(_2336)) * _2360;
            _3789 = float3(_2366, (((-0.5) * _2360) * _2360) / _2229);
            break;
        } while(false);
        float3 _1786 = _1621[0].xyz;
        float3 _1806 = _1640.xyz + ((transpose(float3x3(_1786, _1621[1].xyz, _1621[2].xyz)) * _3789) / float3(dot(_1786, _1786)));
        float4 _3709 = _1640;
        _3709.x = _1806.x;
        _3709.y = _1806.y;
        _3709.z = _1806.z;
        float3 _1821 = float3((_1621 * _3709).xyz);
        _1814._m0 = _1821;
        _1814._m1 = fast::normalize(float3((_1621 * _1653).xyz));
        _1814._m2 = float3((_1626 * _3709).xyz);
        _1814._m3 = fast::normalize(float3((_1626 * _1653).xyz));
        _1814._m4 = fast::normalize(float3((_1626 * _1666).xyz));
        _1814._m5 = fast::normalize(float3((_1626 * _1679).xyz));
        _1814._m6 = in.m_1869;
        out.m_1873 = in.m_1874;
        _1814._m7 = (_1821 - _169._m5._m0.xyz) / (_169._m5._m1.xyz - _169._m5._m0.xyz);
        _1814._m8 = _1544._m5 * in.m_1888;
        float _3806;
        do
        {
            if ((_211._m7 & 16) == 16)
            {
                _3806 = 0.3300000131130218505859375;
                break;
            }
            _3806 = ((_211._m7 & 32) == 32) ? 0.660000026226043701171875 : 1.0;
            break;
        } while(false);
        _1814._m8.w *= _3806;
        bool _2556 = (_211._m14 & 16384) == 16384;
        bool _2563;
        if (_2556)
        {
            _2563 = (_211._m14 & 6291456) == 0;
        }
        else
        {
            _2563 = _2556;
        }
        float2 _3835;
        if (_2563)
        {
            float3 _2573 = fast::normalize(spvInverse4x4(_1626)[3].xyz - _3709.xyz);
            float3 _2575 = fast::normalize(_1653.xyz);
            float3 _2583 = ((_2575 * 2.0) * dot(_2575, _2573)) - _2573;
            _3835 = float2(0.5 + (_2583.y * 0.5), 0.5 - (_2583.z * 0.5));
        }
        else
        {
            _3835 = _1814._m6;
        }
        float2 _3839;
        if ((_211._m14 & 256) == 256)
        {
            float _2613 = 1.0 + ((sin(((float(_169._m11) * 0.001000000047497451305389404296875) * _211._m2.y) * 3.1415927410125732421875) * _211._m2.x) * 0.5);
            _3839 = float2((_3835.x * _2613) + (_211._m1.x - (_211._m1.x * _2613)), (_3835.y * _2613) + (_211._m1.y - (_211._m1.y * _2613)));
        }
        else
        {
            _3839 = _3835;
        }
        float2 _3840;
        if ((_211._m14 & 128) == 128)
        {
            float _2679 = ((float(_169._m11) * 0.001000000047497451305389404296875) * _211._m17) * 6.283185482025146484375;
            float2 _3837;
            if (_2563)
            {
                _3837 = float2(0.5);
            }
            else
            {
                _3837 = _211._m1;
            }
            float _2693 = cos(_2679);
            float _2695 = sin(_2679);
            _3840 = (float2x2(float2(_2693, -_2695), float2(_2695, _2693)) * (_3839 - _3837)) + _3837;
        }
        else
        {
            _3840 = _3839;
        }
        float2 _3841;
        if ((_211._m14 & 8) == 8)
        {
            float2 _3744 = _3840;
            _3744.x = _3840.x + ((_211._m3.x * float(_169._m11)) * 0.001000000047497451305389404296875);
            _3841 = _3744;
        }
        else
        {
            _3841 = _3840;
        }
        float2 _3842;
        if ((_211._m14 & 16) == 16)
        {
            float2 _3747 = _3841;
            _3747.y = _3841.y + ((_211._m3.y * float(_169._m11)) * 0.001000000047497451305389404296875);
            _3842 = _3747;
        }
        else
        {
            _3842 = _3841;
        }
        float2 _3843;
        if ((_211._m14 & 32) == 32)
        {
            float2 _3750 = _3842;
            _3750.x = _3842.x * _211._m4.x;
            _3843 = _3750;
        }
        else
        {
            _3843 = _3842;
        }
        float2 _3861;
        if ((_211._m14 & 64) == 64)
        {
            float2 _3753 = _3843;
            _3753.y = _3843.y * _211._m4.y;
            _3861 = _3753;
        }
        else
        {
            _3861 = _3843;
        }
        float4 _3844;
        if ((_211._m14 & 4) == 4)
        {
            _3844 = _211._m0;
        }
        else
        {
            _3844 = _1814._m8;
        }
        float4 _3854;
        if ((_211._m14 & 512) == 512)
        {
            float4 _3756 = _3844;
            _3756.w = _3844.w * ((sin((((float(_169._m11) * 0.001000000047497451305389404296875) + _211._m16) * _211._m15) * 3.1415927410125732421875) + 1.0) * 0.5);
            _3854 = _3756;
        }
        else
        {
            _3854 = _3844;
        }
        float4 _3855;
        if ((_211._m14 & 4096) == 4096)
        {
            float4 _3760 = _3854;
            _3760.w = _3854.w * ((fast::clamp(in.m_1629.z, _211._m5.x, _211._m5.y) - _211._m5.x) / (_211._m5.y - _211._m5.x));
            _3855 = _3760;
        }
        else
        {
            _3855 = _3854;
        }
        float4 _3856;
        if ((_211._m14 & 8192) == 8192)
        {
            float4 _3766 = _3855;
            _3766.w = _3855.w * (_577[spvSMod((int(in.m_1629.x) + int(in.m_1629.y)) + int(in.m_1629.z), 8)] * _211._m18);
            _3856 = _3766;
        }
        else
        {
            _3856 = _3855;
        }
        _1814 = _29{ _1814._m0, _1814._m1, _1814._m2, _1814._m3, _1814._m4, _1814._m5, _3861, _1814._m7, _3856, _1814._m9, _1814._m10, _1814._m11 };
        float3 _2973 = fast::normalize(_1814._m1);
        float _2994 = 0.5 * _2973.z;
        float _3004 = fast::max(0.25, _694.sample(_694Smplr, _1814._m7, level(0.0)).y) * (1.0 - (_694.sample(_694Smplr, _1814._m7, level(0.0)).x * _169._m16));
        float3 _3863;
        _3863 = float3(0.0);
        for (int _3862 = 0; _3862 < _169._m27; )
        {
            float3 _3092 = (_169._m29[_3862]._m1.xyz * _169._m29[_3862]._m1.w) * _169._m13;
            _3863 += (powr(fast::max(mix(float3(dot(_3092, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _3092, float3(_169._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_169._m29[_3862]._m0.z, 0.0));
            _3862++;
            continue;
        }
        float3 _3872;
        if (_169._m23 == 0)
        {
            int3 _3133 = clamp(int3(floor(((_1814._m0 - _169._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_169._m5._m3.xyz) - int3(1));
            int _3154 = ((((_3133.z * int(_169._m5._m3.y)) + _3133.y) * int(_169._m5._m3.x)) + _3133.x) * 2;
            int _3160 = _3154 + 1;
            float3 _3873;
            _3873 = float3(0.0);
            float3 _2915;
            for (int _3865 = 0; _3865 < _653._m0[_3160]; _3873 = _2915, _3865++)
            {
                int _2900 = _653._m0[_3154] + _3865;
                float3 _3937;
                do
                {
                    float3 _3187 = _1504._m1[_670._m0[_2900]]._m0.xyz - _1814._m0;
                    float _3196 = fast::clamp(1.0 - (length(_3187) / _1504._m1[_670._m0[_2900]]._m0.w), 0.0, 1.0);
                    if (_3196 <= 0.0)
                    {
                        _3937 = float3(0.0);
                        break;
                    }
                    float _3206 = dot(_1814._m1, fast::normalize(_3187));
                    float _3936;
                    if ((_211._m7 & 120) != int(0u))
                    {
                        _3936 = abs(_3206);
                    }
                    else
                    {
                        _3936 = fast::max(0.0, _3206);
                    }
                    float3 _3246 = (_1504._m1[_670._m0[_2900]]._m1.xyz * _1504._m1[_670._m0[_2900]]._m1.w) * _169._m13;
                    _3937 = powr(fast::max(mix(float3(dot(_3246, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _3246, float3(_169._m14)) * _3196, float3(0.0)), float3(2.2000000476837158203125)) * _3936;
                    break;
                } while(false);
                _2915 = _3873 + _3937;
            }
            _3872 = _3873;
        }
        else
        {
            _3872 = float3(0.0);
        }
        float3 _3871;
        _3871 = _3872;
        spvUnsafeArray<uint4, 4> _2871;
        float3 _3948;
        for (int _3866 = 0; _3866 < _1535._m0; _3871 = _3948, _3866++)
        {
            _2871[0] = _1544._m6[0u];
            _2871[1] = _1544._m6[1u];
            _2871[2] = _1544._m6[2u];
            _2871[3] = _1544._m6[3u];
            if ((_2871[_3866 >> 7][(_3866 >> 5) & 3] & (1u << uint(_3866 & 31))) != 0u)
            {
                float3 _3930;
                do
                {
                    float3 _3292 = _1535._m1[_3866]._m0.xyz - _1814._m0;
                    float _3301 = fast::clamp(1.0 - (length(_3292) / _1535._m1[_3866]._m0.w), 0.0, 1.0);
                    if (_3301 <= 0.0)
                    {
                        _3930 = float3(0.0);
                        break;
                    }
                    float _3311 = dot(_1814._m1, fast::normalize(_3292));
                    float _3929;
                    if ((_211._m7 & 120) != int(0u))
                    {
                        _3929 = abs(_3311);
                    }
                    else
                    {
                        _3929 = fast::max(0.0, _3311);
                    }
                    float3 _3351 = (_1535._m1[_3866]._m1.xyz * _1535._m1[_3866]._m1.w) * _169._m13;
                    _3930 = powr(fast::max(mix(float3(dot(_3351, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _3351, float3(_169._m14)) * _3301, float3(0.0)), float3(2.2000000476837158203125)) * _3929;
                    break;
                } while(false);
                _3948 = _3871 + _3930;
            }
            else
            {
                _3948 = _3871;
            }
        }
        _1814 = _29{ _1814._m0, _1814._m1, _1814._m2, _1814._m3, _1814._m4, _1814._m5, _1814._m6, _1814._m7, _1814._m8, (powr(fast::max((powr(float3(2.0) + _1384.sample(_1384Smplr, _2973, level(6.0)).xyz, float3(2.0)) * float3(_169._m12)) * _3004, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _2994)) + (((_3863 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_3004), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _2994)), _3871, length(((_680.sample(_680Smplr, _1814._m7, level(0.0)).xyz * 2.0) - float3(1.0)) * _169._m15) };
        float4x4 _1921 = _169._m1 * _1626;
        float4 _1923 = _1921 * _3709;
        out.gl_Position = _1923;
        break;
    } while(false);
    out.m_1814_m0 = _1814._m0;
    out.m_1814_m1 = _1814._m1;
    out.m_1814_m2 = _1814._m2;
    out.m_1814_m3 = _1814._m3;
    out.m_1814_m4 = _1814._m4;
    out.m_1814_m5 = _1814._m5;
    out.m_1814_m6 = _1814._m6;
    out.m_1814_m7 = _1814._m7;
    out.m_1814_m8 = _1814._m8;
    out.m_1814_m9 = _1814._m9;
    out.m_1814_m10 = _1814._m10;
    out.m_1814_m11 = _1814._m11;
    return out;
}

