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

struct _210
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

struct _652
{
    int _m0[1];
};

struct _669
{
    int _m0[1];
};

struct _1501
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _1503
{
    int _m0;
    _1501 _m1[1];
};

struct _1534
{
    int _m0;
    _1501 _m1[1];
};

struct _1541
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _1543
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
    _1541 _m10[4];
    float4 _m11;
};

constant spvUnsafeArray<float, 8> _578 = spvUnsafeArray<float, 8>({ 0.125, 0.25, 0.375, 0.5, 0.625, 0.75, 0.875, 1.0 });

struct main0_out
{
    float3 m_1815_m0 [[user(locn0)]];
    float3 m_1815_m1 [[user(locn1)]];
    float3 m_1815_m2 [[user(locn2)]];
    float3 m_1815_m3 [[user(locn3)]];
    float3 m_1815_m4 [[user(locn4)]];
    float3 m_1815_m5 [[user(locn5)]];
    float2 m_1815_m6 [[user(locn6)]];
    float3 m_1815_m7 [[user(locn7)]];
    float4 m_1815_m8 [[user(locn8)]];
    float3 m_1815_m9 [[user(locn9)]];
    float3 m_1815_m10 [[user(locn10)]];
    float m_1815_m11 [[user(locn11)]];
    float m_1588 [[user(locn12)]];
    float m_1874 [[user(locn13)]];
    float4 gl_Position [[position, invariant]];
};

struct main0_in
{
    float3 m_1630 [[attribute(0)]];
    float3 m_1643 [[attribute(1)]];
    float3 m_1656 [[attribute(2)]];
    float3 m_1669 [[attribute(3)]];
    float2 m_1870 [[attribute(4)]];
    float3 m_1632 [[attribute(5)]];
    float3 m_1645 [[attribute(6)]];
    float3 m_1658 [[attribute(7)]];
    float3 m_1671 [[attribute(8)]];
    float4 m_838 [[attribute(9)]];
    float4 m_837 [[attribute(10)]];
    float4 m_1889 [[attribute(11)]];
    float m_1875 [[attribute(12)]];
};

vertex main0_out main0(main0_in in [[stage_in]], constant _167& _169 [[buffer(0)]], constant _1543& _1545 [[buffer(1)]], constant _210& _212 [[buffer(2)]], const device _1503& _1505 [[buffer(3)]], const device _1534& _1536 [[buffer(4)]], const device _652& _654 [[buffer(5)]], const device _669& _671 [[buffer(6)]], texture3d<float> _681 [[texture(0)]], texture3d<float> _695 [[texture(1)]], texturecube<float> _1385 [[texture(2)]], sampler _681Smplr [[sampler(0)]], sampler _695Smplr [[sampler(1)]], sampler _1385Smplr [[sampler(2)]])
{
    main0_out out = {};
    _29 _1815 = {};
    do
    {
        float _3780;
        do
        {
            if (_1545._m11.x > 0.0)
            {
                float _1970 = distance(in.m_838.xyz, -(transpose(float3x3(_169._m2[0].xyz, _169._m2[1].xyz, _169._m2[2].xyz)) * _169._m2[3].xyz));
                if (_1970 < _1545._m11.x)
                {
                    _3780 = fast::clamp((_1970 - (_1545._m11.x - _1545._m11.y)) / _1545._m11.y, 0.0, 1.0) - 1.0;
                    break;
                }
            }
            float _3779;
            do
            {
                if (_1545._m7.x <= 0.0)
                {
                    _3779 = 0.0;
                    break;
                }
                _3779 = fast::clamp((distance(in.m_838.xyz, -(transpose(float3x3(_169._m2[0].xyz, _169._m2[1].xyz, _169._m2[2].xyz)) * _169._m2[3].xyz)) - (_1545._m7.x - _1545._m7.y)) / _1545._m7.y, 0.0, 1.0);
                break;
            } while(false);
            _3780 = _3779;
            break;
        } while(false);
        out.m_1588 = _3780;
        bool _1600 = out.m_1588 >= 1.0;
        bool _1607;
        if (!_1600)
        {
            _1607 = out.m_1588 <= (-1.0);
        }
        else
        {
            _1607 = _1600;
        }
        if (_1607)
        {
            out.gl_Position = float4(2.0, 2.0, 2.0, 1.0);
            break;
        }
        float3 _2077 = in.m_837.xyz * 0.01745329238474369049072265625;
        float _2079 = _2077.x;
        float _2080 = sin(_2079);
        float _2083 = cos(_2079);
        float _2085 = _2077.y;
        float _2086 = sin(_2085);
        float _2089 = cos(_2085);
        float _2091 = _2077.z;
        float _2092 = sin(_2091);
        float _2095 = cos(_2091);
        float _2098 = _2083 * _2089;
        float _2100 = _2098 * in.m_838.w;
        float _2103 = _2083 * _2086;
        float _2105 = _2103 * in.m_838.w;
        float _2107 = -_2080;
        float _2109 = _2107 * in.m_838.w;
        float _2113 = _2092 * _2080;
        float _2115 = _2113 * _2089;
        float _2118 = _2095 * _2086;
        float _2119 = _2115 - _2118;
        float _2121 = _2119 * in.m_838.w;
        float _2126 = _2113 * _2086;
        float _2129 = _2095 * _2089;
        float _2130 = _2126 + _2129;
        float _2132 = _2130 * in.m_838.w;
        float _2135 = _2092 * _2083;
        float _2137 = _2135 * in.m_838.w;
        float _2141 = _2095 * _2080;
        float _2143 = _2141 * _2089;
        float _2146 = _2092 * _2086;
        float _2147 = _2143 + _2146;
        float _2149 = _2147 * in.m_838.w;
        float _2154 = _2141 * _2086;
        float _2157 = _2092 * _2089;
        float _2158 = _2154 - _2157;
        float _2160 = _2158 * in.m_838.w;
        float _2163 = _2095 * _2083;
        float _2165 = _2163 * in.m_838.w;
        float4 _2188 = float4(_2100, _2105, _2109, 0.0);
        float4 _2189 = float4(_2121, _2132, _2137, 0.0);
        float4 _2190 = float4(_2149, _2160, _2165, 0.0);
        float4 _2191 = float4(in.m_838.xyz, 1.0);
        float4x4 _2192 = float4x4(_2188, _2189, _2190, _2191);
        float4x4 _1622 = _2192 * _1545._m0;
        float4x4 _1627 = _169._m2 * _1622;
        float3 _1636 = float3(_1545._m1);
        float4 _1641 = float4(mix(in.m_1630, in.m_1632, _1636), 1.0);
        float3 _1650 = mix(in.m_1643, in.m_1645, _1636);
        float _1651 = _1650.x;
        float4 _1654 = float4(_1651, _1650.yz, 0.0);
        float3 _1663 = mix(in.m_1656, in.m_1658, _1636);
        float _1664 = _1663.x;
        float4 _1667 = float4(_1664, _1663.yz, 0.0);
        float3 _1676 = mix(in.m_1669, in.m_1671, _1636);
        float _1677 = _1676.x;
        float4 _1680 = float4(_1677, _1676.yz, 0.0);
        float3 _1683 = _1641.xyz;
        float3 _3781;
        if ((_212._m14 & 1048576) == 1048576)
        {
            _3781 = _1683 + (_1654.xyz * _212._m22);
        }
        else
        {
            _3781 = _1683;
        }
        _1641.x = _3781.x;
        _1641.y = _3781.y;
        _1641.z = _3781.z;
        _1654.x = _1651;
        _1654.y = _1650.y;
        _1654.z = _1650.z;
        _1667.x = _1664;
        _1667.y = _1663.y;
        _1667.z = _1663.z;
        _1680.x = _1677;
        _1680.y = _1676.y;
        _1680.z = _1676.z;
        float4 _1725 = _1622 * _1641;
        float3 _1729 = float3(_1725.xyz);
        float3 _3790;
        do
        {
            float _2230 = _1725.z - in.m_838.z;
            if ((_1545._m9.w <= 0.0) || (_2230 <= 0.0))
            {
                _3790 = float3(0.0);
                break;
            }
            float _2250 = (dot(in.m_838.xy, _1545._m8.xy) - _1545._m9.y) * _1545._m9.x;
            float _2261 = dot(in.m_838.xy, float2(-_1545._m8.y, _1545._m8.x)) * _1545._m9.x;
            float _2296 = float(_169._m11);
            float2 _3787;
            _3787 = float2(0.0);
            float2 _4132;
            for (int _3786 = 0; _3786 < 4; _3787 = _4132, _3786++)
            {
                if (_1545._m10[_3786]._m0.w <= 0.0)
                {
                    break;
                }
                float3 _2412 = _1545._m10[_3786]._m1.xyz - _1545._m10[_3786]._m0.xyz;
                float _2425 = fast::clamp(dot(_1729 - _1545._m10[_3786]._m0.xyz, _2412) / fast::max(dot(_2412, _2412), 9.9999997473787516355514526367188e-05), 0.0, 1.0);
                float3 _2434 = _1729 - (_1545._m10[_3786]._m0.xyz + (_2412 * _2425));
                float _2440 = mix(_1545._m10[_3786]._m0.w, _1545._m10[_3786]._m1.w, _2425);
                float _2447 = dot(_2434, _2434) / (_2440 * _2440);
                float _2450 = exp(-_2447);
                float _2455 = fast::max(1.0 - (sqrt(_2447) * 0.3333333432674407958984375), 0.0);
                float2 _2491 = ((((_1545._m10[_3786]._m2.xyz * mix(_1545._m10[_3786]._m3.x, _1545._m10[_3786]._m3.y, _2425)) * _2450) * _2455) - (cross(_1545._m10[_3786]._m2.xyz, _2434) * ((((_1545._m10[_3786]._m2.w * (1.0 - _2450)) / fast::max(_2447, 9.9999997473787516355514526367188e-05)) * _2455) * _2455))).xy;
                _4132 = select(_3787, _2491, bool2(dot(_2491, _2491) > dot(_3787, _3787)));
            }
            float2 _2335 = ((_1545._m8.xy * fast::max(_1545._m8.z + (_1545._m8.w * (((sin((_2250 + (0.300000011920928955078125 * _2261)) + _1545._m9.z) + sin((((0.430000007152557373046875 * _2250) - (0.699999988079071044921875 * _2261)) + (0.589999973773956298828125 * _1545._m9.z)) + 1.0)) + sin((((1.89999997615814208984375 * _2250) + (0.20000000298023223876953125 * _2261)) - (1.60000002384185791015625 * _1545._m9.z)) + 2.0)) * 0.3333333432674407958984375)), 0.0)) * (1.0 + (0.300000011920928955078125 * sin(((_2296 * 0.001000000047497451305389404296875) * _1545._m7.w) + dot(in.m_838.xy, float2(0.709999978542327880859375, 1.12999999523162841796875)))))) + (_3787 * (1.0 + (0.4000000059604644775390625 * sin(((_2296 * 0.0040000001899898052215576171875) * _1545._m7.w) + dot(in.m_838.xy, float2(2.2999999523162841796875, 1.7000000476837158203125))))));
            float _2337 = length(_2335);
            if (_2337 <= 0.0)
            {
                _3790 = float3(0.0);
                break;
            }
            float _2343 = 0.699999988079071044921875 * _2230;
            float _2361 = _2343 * (1.0 - exp((((((-_1545._m9.w) * _2337) * _2230) * _2230) / in.m_838.w) / _2343));
            float2 _2367 = (_2335 / float2(_2337)) * _2361;
            _3790 = float3(_2367, (((-0.5) * _2361) * _2361) / _2230);
            break;
        } while(false);
        float3 _1787 = _1622[0].xyz;
        float3 _1807 = _1641.xyz + ((transpose(float3x3(_1787, _1622[1].xyz, _1622[2].xyz)) * _3790) / float3(dot(_1787, _1787)));
        float4 _3710 = _1641;
        _3710.x = _1807.x;
        _3710.y = _1807.y;
        _3710.z = _1807.z;
        float3 _1822 = float3((_1622 * _3710).xyz);
        _1815._m0 = _1822;
        _1815._m1 = fast::normalize(float3((_1622 * _1654).xyz));
        _1815._m2 = float3((_1627 * _3710).xyz);
        _1815._m3 = fast::normalize(float3((_1627 * _1654).xyz));
        _1815._m4 = fast::normalize(float3((_1627 * _1667).xyz));
        _1815._m5 = fast::normalize(float3((_1627 * _1680).xyz));
        _1815._m6 = in.m_1870;
        out.m_1874 = in.m_1875;
        _1815._m7 = (_1822 - _169._m5._m0.xyz) / (_169._m5._m1.xyz - _169._m5._m0.xyz);
        _1815._m8 = _1545._m5 * in.m_1889;
        float _3807;
        do
        {
            if ((_212._m7 & 16) == 16)
            {
                _3807 = 0.3300000131130218505859375;
                break;
            }
            _3807 = ((_212._m7 & 32) == 32) ? 0.660000026226043701171875 : 1.0;
            break;
        } while(false);
        _1815._m8.w *= _3807;
        bool _2557 = (_212._m14 & 16384) == 16384;
        bool _2564;
        if (_2557)
        {
            _2564 = (_212._m14 & 6291456) == 0;
        }
        else
        {
            _2564 = _2557;
        }
        float2 _3836;
        if (_2564)
        {
            float3 _2574 = fast::normalize(spvInverse4x4(_1627)[3].xyz - _3710.xyz);
            float3 _2576 = fast::normalize(_1654.xyz);
            float3 _2584 = ((_2576 * 2.0) * dot(_2576, _2574)) - _2574;
            _3836 = float2(0.5 + (_2584.y * 0.5), 0.5 - (_2584.z * 0.5));
        }
        else
        {
            _3836 = _1815._m6;
        }
        float2 _3840;
        if ((_212._m14 & 256) == 256)
        {
            float _2614 = 1.0 + ((sin(((float(_169._m11) * 0.001000000047497451305389404296875) * _212._m2.y) * 3.1415927410125732421875) * _212._m2.x) * 0.5);
            _3840 = float2((_3836.x * _2614) + (_212._m1.x - (_212._m1.x * _2614)), (_3836.y * _2614) + (_212._m1.y - (_212._m1.y * _2614)));
        }
        else
        {
            _3840 = _3836;
        }
        float2 _3841;
        if ((_212._m14 & 128) == 128)
        {
            float _2680 = ((float(_169._m11) * 0.001000000047497451305389404296875) * _212._m17) * 6.283185482025146484375;
            float2 _3838;
            if (_2564)
            {
                _3838 = float2(0.5);
            }
            else
            {
                _3838 = _212._m1;
            }
            float _2694 = cos(_2680);
            float _2696 = sin(_2680);
            _3841 = (float2x2(float2(_2694, -_2696), float2(_2696, _2694)) * (_3840 - _3838)) + _3838;
        }
        else
        {
            _3841 = _3840;
        }
        float2 _3842;
        if ((_212._m14 & 8) == 8)
        {
            float2 _3745 = _3841;
            _3745.x = _3841.x + ((_212._m3.x * float(_169._m11)) * 0.001000000047497451305389404296875);
            _3842 = _3745;
        }
        else
        {
            _3842 = _3841;
        }
        float2 _3843;
        if ((_212._m14 & 16) == 16)
        {
            float2 _3748 = _3842;
            _3748.y = _3842.y + ((_212._m3.y * float(_169._m11)) * 0.001000000047497451305389404296875);
            _3843 = _3748;
        }
        else
        {
            _3843 = _3842;
        }
        float2 _3844;
        if ((_212._m14 & 32) == 32)
        {
            float2 _3751 = _3843;
            _3751.x = _3843.x * _212._m4.x;
            _3844 = _3751;
        }
        else
        {
            _3844 = _3843;
        }
        float2 _3862;
        if ((_212._m14 & 64) == 64)
        {
            float2 _3754 = _3844;
            _3754.y = _3844.y * _212._m4.y;
            _3862 = _3754;
        }
        else
        {
            _3862 = _3844;
        }
        float4 _3845;
        if ((_212._m14 & 4) == 4)
        {
            _3845 = _212._m0;
        }
        else
        {
            _3845 = _1815._m8;
        }
        float4 _3855;
        if ((_212._m14 & 512) == 512)
        {
            float4 _3757 = _3845;
            _3757.w = _3845.w * ((sin((((float(_169._m11) * 0.001000000047497451305389404296875) + _212._m16) * _212._m15) * 3.1415927410125732421875) + 1.0) * 0.5);
            _3855 = _3757;
        }
        else
        {
            _3855 = _3845;
        }
        float4 _3856;
        if ((_212._m14 & 4096) == 4096)
        {
            float4 _3761 = _3855;
            _3761.w = _3855.w * ((fast::clamp(in.m_1630.z, _212._m5.x, _212._m5.y) - _212._m5.x) / (_212._m5.y - _212._m5.x));
            _3856 = _3761;
        }
        else
        {
            _3856 = _3855;
        }
        float4 _3857;
        if ((_212._m14 & 8192) == 8192)
        {
            float4 _3767 = _3856;
            _3767.w = _3856.w * (_578[spvSMod((int(in.m_1630.x) + int(in.m_1630.y)) + int(in.m_1630.z), 8)] * _212._m18);
            _3857 = _3767;
        }
        else
        {
            _3857 = _3856;
        }
        _1815 = _29{ _1815._m0, _1815._m1, _1815._m2, _1815._m3, _1815._m4, _1815._m5, _3862, _1815._m7, _3857, _1815._m9, _1815._m10, _1815._m11 };
        float3 _2974 = fast::normalize(_1815._m1);
        float _2995 = 0.5 * _2974.z;
        float _3005 = fast::max(0.25, _695.sample(_695Smplr, _1815._m7, level(0.0)).y) * (1.0 - (_695.sample(_695Smplr, _1815._m7, level(0.0)).x * _169._m16));
        float3 _3864;
        _3864 = float3(0.0);
        for (int _3863 = 0; _3863 < _169._m27; )
        {
            float3 _3093 = (_169._m29[_3863]._m1.xyz * _169._m29[_3863]._m1.w) * _169._m13;
            _3864 += (powr(fast::max(mix(float3(dot(_3093, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _3093, float3(_169._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_169._m29[_3863]._m0.z, 0.0));
            _3863++;
            continue;
        }
        float3 _3873;
        if (_169._m23 == 0)
        {
            int3 _3134 = clamp(int3(floor(((_1815._m0 - _169._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_169._m5._m3.xyz) - int3(1));
            int _3155 = ((((_3134.z * int(_169._m5._m3.y)) + _3134.y) * int(_169._m5._m3.x)) + _3134.x) * 2;
            int _3161 = _3155 + 1;
            float3 _3874;
            _3874 = float3(0.0);
            float3 _2916;
            for (int _3866 = 0; _3866 < _654._m0[_3161]; _3874 = _2916, _3866++)
            {
                int _2901 = _654._m0[_3155] + _3866;
                float3 _3938;
                do
                {
                    float3 _3188 = _1505._m1[_671._m0[_2901]]._m0.xyz - _1815._m0;
                    float _3197 = fast::clamp(1.0 - (length(_3188) / _1505._m1[_671._m0[_2901]]._m0.w), 0.0, 1.0);
                    if (_3197 <= 0.0)
                    {
                        _3938 = float3(0.0);
                        break;
                    }
                    float _3207 = dot(_1815._m1, fast::normalize(_3188));
                    float _3937;
                    if ((_212._m7 & 120) != int(0u))
                    {
                        _3937 = abs(_3207);
                    }
                    else
                    {
                        _3937 = fast::max(0.0, _3207);
                    }
                    float3 _3247 = (_1505._m1[_671._m0[_2901]]._m1.xyz * _1505._m1[_671._m0[_2901]]._m1.w) * _169._m13;
                    _3938 = powr(fast::max(mix(float3(dot(_3247, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _3247, float3(_169._m14)) * _3197, float3(0.0)), float3(2.2000000476837158203125)) * _3937;
                    break;
                } while(false);
                _2916 = _3874 + _3938;
            }
            _3873 = _3874;
        }
        else
        {
            _3873 = float3(0.0);
        }
        float3 _3872;
        _3872 = _3873;
        spvUnsafeArray<uint4, 4> _2872;
        float3 _3949;
        for (int _3867 = 0; _3867 < _1536._m0; _3872 = _3949, _3867++)
        {
            _2872[0] = _1545._m6[0u];
            _2872[1] = _1545._m6[1u];
            _2872[2] = _1545._m6[2u];
            _2872[3] = _1545._m6[3u];
            if ((_2872[_3867 >> 7][(_3867 >> 5) & 3] & (1u << uint(_3867 & 31))) != 0u)
            {
                float3 _3931;
                do
                {
                    float3 _3293 = _1536._m1[_3867]._m0.xyz - _1815._m0;
                    float _3302 = fast::clamp(1.0 - (length(_3293) / _1536._m1[_3867]._m0.w), 0.0, 1.0);
                    if (_3302 <= 0.0)
                    {
                        _3931 = float3(0.0);
                        break;
                    }
                    float _3312 = dot(_1815._m1, fast::normalize(_3293));
                    float _3930;
                    if ((_212._m7 & 120) != int(0u))
                    {
                        _3930 = abs(_3312);
                    }
                    else
                    {
                        _3930 = fast::max(0.0, _3312);
                    }
                    float3 _3352 = (_1536._m1[_3867]._m1.xyz * _1536._m1[_3867]._m1.w) * _169._m13;
                    _3931 = powr(fast::max(mix(float3(dot(_3352, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _3352, float3(_169._m14)) * _3302, float3(0.0)), float3(2.2000000476837158203125)) * _3930;
                    break;
                } while(false);
                _3949 = _3872 + _3931;
            }
            else
            {
                _3949 = _3872;
            }
        }
        _1815 = _29{ _1815._m0, _1815._m1, _1815._m2, _1815._m3, _1815._m4, _1815._m5, _1815._m6, _1815._m7, _1815._m8, (powr(fast::max((powr(float3(2.0) + _1385.sample(_1385Smplr, _2974, level(6.0)).xyz, float3(2.0)) * float3(_169._m12)) * _3005, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _2995)) + (((_3864 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_3005), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _2995)), _3872, length(((_681.sample(_681Smplr, _1815._m7, level(0.0)).xyz * 2.0) - float3(1.0)) * _169._m15) };
        float4x4 _1922 = _169._m1 * _1627;
        float4 _1924 = _1922 * _3710;
        out.gl_Position = _1924;
        break;
    } while(false);
    out.m_1815_m0 = _1815._m0;
    out.m_1815_m1 = _1815._m1;
    out.m_1815_m2 = _1815._m2;
    out.m_1815_m3 = _1815._m3;
    out.m_1815_m4 = _1815._m4;
    out.m_1815_m5 = _1815._m5;
    out.m_1815_m6 = _1815._m6;
    out.m_1815_m7 = _1815._m7;
    out.m_1815_m8 = _1815._m8;
    out.m_1815_m9 = _1815._m9;
    out.m_1815_m10 = _1815._m10;
    out.m_1815_m11 = _1815._m11;
    return out;
}

