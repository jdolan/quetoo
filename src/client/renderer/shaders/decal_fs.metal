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

template <typename T>
static inline depth2d<T> spvDepthCast(texture2d<T> t)
{
    return reinterpret_cast<thread const depth2d<T> &>(t);
}

template <typename T>
static inline depth2d_array<T> spvDepthCast(texture2d_array<T> t)
{
    return reinterpret_cast<thread const depth2d_array<T> &>(t);
}

template <typename T>
static inline depthcube<T> spvDepthCast(texturecube<T> t)
{
    return reinterpret_cast<thread const depthcube<T> &>(t);
}

template <typename T>
static inline depthcube_array<T> spvDepthCast(texturecube_array<T> t)
{
    return reinterpret_cast<thread const depthcube_array<T> &>(t);
}

struct _130
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _135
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

struct _137
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _130 _m5;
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
    _135 _m29[2];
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

struct _207
{
    int _m0[1];
};

struct _226
{
    int _m0[1];
};

struct _901
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _903
{
    int _m0;
    _901 _m1[1];
};

struct _937
{
    int _m0;
    _901 _m1[1];
};

struct _944
{
    uint4 _m0[4];
};

constant float _2070 = {};

struct main0_out
{
    float4 m_983 [[color(0)]];
};

struct main0_in
{
    float3 m_746 [[user(locn0)]];
    float3 m_857 [[user(locn1)]];
    float2 m_853 [[user(locn2)]];
    float4 m_986 [[user(locn3)]];
    float m_1008 [[user(locn4)]];
    float m_1018 [[user(locn5)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _137& _139 [[buffer(0)]], constant _944& _946 [[buffer(1)]], const device _903& _905 [[buffer(2)]], const device _937& _939 [[buffer(3)]], const device _207& _209 [[buffer(4)]], const device _226& _228 [[buffer(5)]], texture2d<float> _850 [[texture(0)]], texture3d<float> _237 [[texture(1)]], texturecube<float> _864 [[texture(2)]], texture2d_array<float> _534 [[texture(3)]], texture2d<float> _416 [[texture(4)]], sampler _850Smplr [[sampler(0)]], sampler _237Smplr [[sampler(1)]], sampler _864Smplr [[sampler(2)]], sampler _534Smplr [[sampler(3)]], sampler _416Smplr [[sampler(4)]])
{
    main0_out out = {};
    float4 _855 = _850.sample(_850Smplr, in.m_853);
    float3 _859 = fast::normalize(in.m_857);
    float3 _1046 = in.m_746 - _139._m5._m0.xyz;
    float _1067 = fma(0.5, _859.z, 0.5);
    float4 _1104 = _237.sample(_237Smplr, (_1046 / (_139._m5._m1.xyz - _139._m5._m0.xyz)));
    float _1076 = fast::max(0.25, _1104.y) * fma(-_1104.x, _139._m16, 1.0);
    float3 _2024;
    _2024 = float3(0.0);
    for (int _2023 = 0; _2023 < _139._m27; )
    {
        float3 _1164 = (_139._m29[_2023]._m1.xyz * _139._m29[_2023]._m1.w) * _139._m13;
        _2024 += (powr(fast::max(mix(float3(dot(_1164, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _1164, float3(_139._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_139._m29[_2023]._m0.z, 0.0));
        _2023++;
        continue;
    }
    float3 _2026;
    _2026 = float3(0.0);
    float3 _2113;
    float _2132;
    float _2068;
    for (int _2025 = 0; _2025 < _139._m27; _2068 = _2132, _2026 = _2113, _2025++)
    {
        float _1208 = fast::max(0.0, dot(_139._m29[_2025]._m0.xyz, _859));
        if (_1208 <= 0.0)
        {
            _2132 = _2068;
            _2113 = _2026;
            continue;
        }
        float _2072;
        if (_139._m29[_2025]._m5 > 0.0)
        {
            float _1290 = mix(1.0, _416.sample(_416Smplr, (((in.m_746.xy + (_139._m41.xy * (_139._m41.z - in.m_746.z))) - _139._m40.xy) * _139._m40.zw), level(0.0)).x, _139._m29[_2025]._m5 * fast::clamp(fma(-(in.m_746.z - _139._m41.z), _139._m41.w, 1.0), 0.0, 1.0));
            if (_1290 <= 0.0)
            {
                _2132 = _2068;
                _2113 = _2026;
                continue;
            }
            _2072 = _1290;
        }
        else
        {
            _2072 = 1.0;
        }
        float _2064;
        do
        {
            if (_139._m29[_2025]._m3 == 0)
            {
                _2064 = 1.0;
                break;
            }
            float2 _1342 = float2(1.0) / float2(int3(_534.get_width(), _534.get_height(), _534.get_array_size()).xy);
            bool _2056;
            float _2065;
            int _2040 = 0;
            for (;;)
            {
                if (_2040 < _139._m29[_2025]._m3)
                {
                    int _1425 = _2040 / 4;
                    int _1427 = spvSMod(_2040, 4);
                    float4 _1443 = _139._m29[_2025]._m7[_2040] * float4(in.m_746 + (_859 * _139._m29[_2025]._m2[_1425][_1427]), 1.0);
                    float _1447 = fma(_1443.x, 0.5, 0.5);
                    float _1451 = fma(-_1443.y, 0.5, 0.5);
                    float _1453 = _1443.z;
                    float3 _1454 = float3(_1447, _1451, _1453);
                    float _2143 = -_1342.x;
                    float _1471 = fma(_2143, 2.0, fast::min(fast::min(_1447, _1451), fast::min(1.0 - _1447, 1.0 - _1451)));
                    if (!(_1471 >= 0.0))
                    {
                        _2040++;
                        continue;
                    }
                    float _1519 = float(_139._m29[_2025]._m4 + _2040);
                    int _2041;
                    float _2042;
                    _2042 = 0.0;
                    _2041 = -1;
                    float _2063;
                    for (; _2041 <= 1; _2042 = _2063, _2041++)
                    {
                        _2063 = _2042;
                        for (int _2061 = -1; _2061 <= 1; )
                        {
                            float4 _1546 = float4(fma(float2(float(_2041), float(_2061)), _1342, _1454.xy), _1519, _1453);
                            _2063 += spvDepthCast(_534).sample_compare(_534Smplr, _1546.xy, uint(rint(_1546.z)), _1453);
                            _2061++;
                            continue;
                        }
                    }
                    float _1560 = _2042 * 0.111111111938953399658203125;
                    int _1491 = _2040 + 1;
                    bool _1497 = _139._m29[_2025]._m6 > 0.0;
                    float _2043;
                    if ((_1491 == _139._m29[_2025]._m3) && _1497)
                    {
                        _2043 = mix(1.0, _1560, fast::clamp(_1471 / _139._m29[_2025]._m6, 0.0, 1.0));
                    }
                    else
                    {
                        _2043 = _1560;
                    }
                    float _1367 = _1471 * 10.0;
                    bool _1369 = _1367 < 1.0;
                    bool _1376;
                    if (_1369)
                    {
                        _1376 = _1491 < _139._m29[_2025]._m3;
                    }
                    else
                    {
                        _1376 = _1369;
                    }
                    float _2053;
                    if (_1376)
                    {
                        float4 _1585 = _139._m29[_2025]._m7[_1491] * float4(in.m_746 + (_859 * _139._m29[_2025]._m2[_1491 / 4][spvSMod(_1491, 4)]), 1.0);
                        float _1589 = fma(_1585.x, 0.5, 0.5);
                        float _1593 = fma(-_1585.y, 0.5, 0.5);
                        float _1595 = _1585.z;
                        float3 _1596 = float3(_1589, _1593, _1595);
                        float _1613 = fma(_2143, 2.0, fast::min(fast::min(_1589, _1593), fast::min(1.0 - _1589, 1.0 - _1593)));
                        float _2054;
                        if (_1613 >= 0.0)
                        {
                            float _1661 = float(_139._m29[_2025]._m4 + _1491);
                            int _2048;
                            float _2049;
                            _2049 = 0.0;
                            _2048 = -1;
                            float _2060;
                            for (; _2048 <= 1; _2049 = _2060, _2048++)
                            {
                                _2060 = _2049;
                                for (int _2058 = -1; _2058 <= 1; )
                                {
                                    float4 _1688 = float4(fma(float2(float(_2048), float(_2058)), _1342, _1596.xy), _1661, _1595);
                                    _2060 += spvDepthCast(_534).sample_compare(_534Smplr, _1688.xy, uint(rint(_1688.z)), _1595);
                                    _2058++;
                                    continue;
                                }
                            }
                            float _1702 = _2049 * 0.111111111938953399658203125;
                            float _2050;
                            if (((_2040 + 2) == _139._m29[_2025]._m3) && _1497)
                            {
                                _2050 = mix(1.0, _1702, fast::clamp(_1613 / _139._m29[_2025]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _2050 = _1702;
                            }
                            _2054 = mix(_2050, _2043, _1367);
                        }
                        else
                        {
                            float _2055;
                            if (_1497)
                            {
                                _2055 = mix(1.0, _2043, _1367);
                            }
                            else
                            {
                                _2055 = _2043;
                            }
                            _2054 = _2055;
                        }
                        _2053 = _2054;
                    }
                    else
                    {
                        _2053 = _2043;
                    }
                    _2065 = _2053;
                    _2056 = true;
                    break;
                }
                else
                {
                    _2065 = _2068;
                    _2056 = false;
                    break;
                }
            }
            if (_2056)
            {
                _2064 = _2065;
                break;
            }
            _2064 = 1.0;
            break;
        } while(false);
        float3 _1722 = (_139._m29[_2025]._m1.xyz * _139._m29[_2025]._m1.w) * _139._m13;
        _2132 = _2064;
        _2113 = _2026 + ((powr(fast::max(mix(float3(dot(_1722, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _1722, float3(_139._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _1208) * (_2072 * _2064));
    }
    int3 _1758 = clamp(int3(floor(fma(_1046, float3(0.03125), float3(0.001000000047497451305389404296875)))), int3(0), int3(_139._m5._m3.xyz) - int3(1));
    int _1779 = ((((_1758.z * int(_139._m5._m3.y)) + _1758.y) * int(_139._m5._m3.x)) + _1758.x) * 2;
    int _1785 = _1779 + 1;
    float3 _2031;
    _2031 = ((powr(fast::max((powr(float3(2.0) + _864.sample(_864Smplr, _859, level(6.0)).xyz, float3(2.0)) * float3(_139._m12)) * _1076, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, _1067)) + (((_2024 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_1076), float3(0.0)), float3(2.2000000476837158203125))) * (1.0 - _1067))) + _2026;
    float3 _926;
    for (int _2028 = 0; _2028 < _209._m0[_1785]; _2031 = _926, _2028++)
    {
        int _909 = _209._m0[_1779] + _2028;
        float3 _2036;
        do
        {
            float3 _1810 = _905._m1[_228._m0[_909]]._m0.xyz - in.m_746;
            float _1812 = length(_1810);
            float _1819 = fast::clamp(1.0 - (_1812 / _905._m1[_228._m0[_909]]._m0.w), 0.0, 1.0);
            if (_1819 <= 0.0)
            {
                _2036 = float3(0.0);
                break;
            }
            float3 _1858 = (_905._m1[_228._m0[_909]]._m1.xyz * _905._m1[_228._m0[_909]]._m1.w) * _139._m13;
            _2036 = powr(fast::max(mix(float3(dot(_1858, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _1858, float3(_139._m14)) * _1819, float3(0.0)), float3(2.2000000476837158203125)) * fast::max(0.0, dot(_859, _1810 / float3(_1812)));
            break;
        } while(false);
        _926 = _2031 + _2036;
    }
    float3 _2030;
    _2030 = _2031;
    spvUnsafeArray<uint4, 4> _947;
    float3 _2129;
    for (int _2029 = 0; _2029 < _939._m0; _2030 = _2129, _2029++)
    {
        _947[0] = _946._m0[0];
        _947[1] = _946._m0[1];
        _947[2] = _946._m0[2];
        _947[3] = _946._m0[3];
        if ((_947[_2029 >> 7][(_2029 >> 5) & 3] & (1u << uint(_2029 & 31))) != 0u)
        {
            float3 _2032;
            do
            {
                float3 _1902 = _939._m1[_2029]._m0.xyz - in.m_746;
                float _1904 = length(_1902);
                float _1911 = fast::clamp(1.0 - (_1904 / _939._m1[_2029]._m0.w), 0.0, 1.0);
                if (_1911 <= 0.0)
                {
                    _2032 = float3(0.0);
                    break;
                }
                float3 _1950 = (_939._m1[_2029]._m1.xyz * _939._m1[_2029]._m1.w) * _139._m13;
                _2032 = powr(fast::max(mix(float3(dot(_1950, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _1950, float3(_139._m14)) * _1911, float3(0.0)), float3(2.2000000476837158203125)) * fast::max(0.0, dot(_859, _1902 / float3(_1904)));
                break;
            } while(false);
            _2129 = _2030 + _2032;
        }
        else
        {
            _2129 = _2030;
        }
    }
    out.m_983 = _855 * in.m_986;
    float4 _992 = out.m_983;
    float3 _994 = _992.xyz * powr(fast::max(_2030, float3(0.0)), float3(0.4545454680919647216796875));
    out.m_983.x = _994.x;
    out.m_983.y = _994.y;
    out.m_983.z = _994.z;
    float4 _1002 = out.m_983;
    float3 _1011 = mix(_1002.xyz, _139._m6.xyz, float3(in.m_1008));
    out.m_983.x = _1011.x;
    out.m_983.y = _1011.y;
    out.m_983.z = _1011.z;
    out.m_983.w *= (1.0 - in.m_1018);
    return out;
}

