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
    float _m1;
    float _m2;
    float _m3;
    float _m4;
    float4 _m5;
    uint4 _m6[4];
    float4x4 _m7;
};

constant spvUnsafeArray<float, 8> _521 = spvUnsafeArray<float, 8>({ 0.125, 0.25, 0.375, 0.5, 0.625, 0.75, 0.875, 1.0 });

struct main0_out
{
    float3 m_1103_m0 [[user(locn0)]];
    float3 m_1103_m1 [[user(locn1)]];
    float3 m_1103_m2 [[user(locn2)]];
    float3 m_1103_m3 [[user(locn3)]];
    float3 m_1103_m4 [[user(locn4)]];
    float3 m_1103_m5 [[user(locn5)]];
    float2 m_1103_m6 [[user(locn6)]];
    float3 m_1103_m7 [[user(locn7)]];
    float4 m_1103_m8 [[user(locn8)]];
    float3 m_1103_m9 [[user(locn9)]];
    float3 m_1103_m10 [[user(locn10)]];
    float m_1103_m11 [[user(locn11)]];
    float m_1170 [[user(locn13)]];
    float4 gl_Position [[position, invariant]];
};

struct main0_in
{
    float3 m_1010 [[attribute(0)]];
    float3 m_1023 [[attribute(1)]];
    float3 m_1036 [[attribute(2)]];
    float3 m_1049 [[attribute(3)]];
    float2 m_1165 [[attribute(4)]];
    float3 m_1012 [[attribute(5)]];
    float3 m_1025 [[attribute(6)]];
    float3 m_1038 [[attribute(7)]];
    float3 m_1051 [[attribute(8)]];
    float m_1172 [[attribute(12)]];
};

vertex main0_out main0(main0_in in [[stage_in]], constant _232& _234 [[buffer(0)]], constant _964& _966 [[buffer(1)]], constant _140& _142 [[buffer(2)]], const device _926& _928 [[buffer(3)]], const device _957& _959 [[buffer(4)]], const device _595& _597 [[buffer(5)]], const device _612& _614 [[buffer(6)]], texture3d<float> _624 [[texture(0)]], texture3d<float> _638 [[texture(1)]], texturecube<float> _808 [[texture(2)]], sampler _624Smplr [[sampler(0)]], sampler _638Smplr [[sampler(1)]], sampler _808Smplr [[sampler(2)]])
{
    main0_out out = {};
    _26 _1103 = {};
    float3 _1016 = float3(_966._m1);
    float4 _1021 = float4(mix(in.m_1010, in.m_1012, _1016), 1.0);
    float3 _1030 = mix(in.m_1023, in.m_1025, _1016);
    float _1031 = _1030.x;
    float4 _1034 = float4(_1031, _1030.yz, 0.0);
    float3 _1043 = mix(in.m_1036, in.m_1038, _1016);
    float _1044 = _1043.x;
    float4 _1047 = float4(_1044, _1043.yz, 0.0);
    float3 _1056 = mix(in.m_1049, in.m_1051, _1016);
    float _1057 = _1056.x;
    float4 _1060 = float4(_1057, _1056.yz, 0.0);
    float3 _1063 = _1021.xyz;
    float3 _2425;
    if ((_142._m14 & 1048576) == 1048576)
    {
        _2425 = _1063 + (_1034.xyz * _142._m22);
    }
    else
    {
        _2425 = _1063;
    }
    _1021.x = _2425.x;
    _1021.y = _2425.y;
    _1021.z = _2425.z;
    _1034.x = _1031;
    _1034.y = _1030.y;
    _1034.z = _1030.z;
    _1047.x = _1044;
    _1047.y = _1043.y;
    _1047.z = _1043.z;
    _1060.x = _1057;
    _1060.y = _1056.y;
    _1060.z = _1056.z;
    float3 _1112 = float3((_966._m0 * _1021).xyz);
    _1103._m0 = _1112;
    _1103._m1 = fast::normalize(float3((_966._m0 * _1034).xyz));
    _1103._m2 = float3((_966._m7 * _1021).xyz);
    _1103._m3 = fast::normalize(float3((_966._m7 * _1034).xyz));
    _1103._m4 = fast::normalize(float3((_966._m7 * _1047).xyz));
    _1103._m5 = fast::normalize(float3((_966._m7 * _1060).xyz));
    _1103._m6 = in.m_1165;
    out.m_1170 = in.m_1172;
    _1103._m7 = (_1112 - _234._m5._m0.xyz) / (_234._m5._m1.xyz - _234._m5._m0.xyz);
    _1103._m8 = _966._m5;
    float _2430;
    do
    {
        if ((_142._m7 & 16) == 16)
        {
            _2430 = 0.3300000131130218505859375;
            break;
        }
        _2430 = ((_142._m7 & 32) == 32) ? 0.660000026226043701171875 : 1.0;
        break;
    } while(false);
    _1103._m8.w *= _2430;
    bool _1302 = (_142._m14 & 16384) == 16384;
    bool _1309;
    if (_1302)
    {
        _1309 = (_142._m14 & 6291456) == 0;
    }
    else
    {
        _1309 = _1302;
    }
    float2 _2443;
    if (_1309)
    {
        float3 _1319 = fast::normalize(spvInverse4x4(_966._m7)[3].xyz - _1021.xyz);
        float3 _1321 = fast::normalize(_1034.xyz);
        float3 _1329 = ((_1321 * 2.0) * dot(_1321, _1319)) - _1319;
        _2443 = float2(0.5 + (_1329.y * 0.5), 0.5 - (_1329.z * 0.5));
    }
    else
    {
        _2443 = _1103._m6;
    }
    float2 _2447;
    if ((_142._m14 & 256) == 256)
    {
        float _1359 = 1.0 + ((sin(((float(_234._m11) * 0.001000000047497451305389404296875) * _142._m2.y) * 3.1415927410125732421875) * _142._m2.x) * 0.5);
        _2447 = float2((_2443.x * _1359) + (_142._m1.x - (_142._m1.x * _1359)), (_2443.y * _1359) + (_142._m1.y - (_142._m1.y * _1359)));
    }
    else
    {
        _2447 = _2443;
    }
    float2 _2448;
    if ((_142._m14 & 128) == 128)
    {
        float _1425 = ((float(_234._m11) * 0.001000000047497451305389404296875) * _142._m17) * 6.283185482025146484375;
        float2 _2445;
        if (_1309)
        {
            _2445 = float2(0.5);
        }
        else
        {
            _2445 = _142._m1;
        }
        float _1439 = cos(_1425);
        float _1441 = sin(_1425);
        _2448 = (float2x2(float2(_1439, -_1441), float2(_1441, _1439)) * (_2447 - _2445)) + _2445;
    }
    else
    {
        _2448 = _2447;
    }
    float2 _2449;
    if ((_142._m14 & 8) == 8)
    {
        float2 _2391 = _2448;
        _2391.x = _2448.x + ((_142._m3.x * float(_234._m11)) * 0.001000000047497451305389404296875);
        _2449 = _2391;
    }
    else
    {
        _2449 = _2448;
    }
    float2 _2450;
    if ((_142._m14 & 16) == 16)
    {
        float2 _2394 = _2449;
        _2394.y = _2449.y + ((_142._m3.y * float(_234._m11)) * 0.001000000047497451305389404296875);
        _2450 = _2394;
    }
    else
    {
        _2450 = _2449;
    }
    float2 _2451;
    if ((_142._m14 & 32) == 32)
    {
        float2 _2397 = _2450;
        _2397.x = _2450.x * _142._m4.x;
        _2451 = _2397;
    }
    else
    {
        _2451 = _2450;
    }
    float2 _2469;
    if ((_142._m14 & 64) == 64)
    {
        float2 _2400 = _2451;
        _2400.y = _2451.y * _142._m4.y;
        _2469 = _2400;
    }
    else
    {
        _2469 = _2451;
    }
    float4 _2452;
    if ((_142._m14 & 4) == 4)
    {
        _2452 = _142._m0;
    }
    else
    {
        _2452 = _1103._m8;
    }
    float4 _2462;
    if ((_142._m14 & 512) == 512)
    {
        float4 _2403 = _2452;
        _2403.w = _2452.w * ((sin((((float(_234._m11) * 0.001000000047497451305389404296875) + _142._m16) * _142._m15) * 3.1415927410125732421875) + 1.0) * 0.5);
        _2462 = _2403;
    }
    else
    {
        _2462 = _2452;
    }
    float4 _2463;
    if ((_142._m14 & 4096) == 4096)
    {
        float4 _2407 = _2462;
        _2407.w = _2462.w * ((fast::clamp(in.m_1010.z, _142._m5.x, _142._m5.y) - _142._m5.x) / (_142._m5.y - _142._m5.x));
        _2463 = _2407;
    }
    else
    {
        _2463 = _2462;
    }
    float4 _2464;
    if ((_142._m14 & 8192) == 8192)
    {
        float4 _2413 = _2463;
        _2413.w = _2463.w * (_521[spvSMod((int(in.m_1010.x) + int(in.m_1010.y)) + int(in.m_1010.z), 8)] * _142._m18);
        _2464 = _2413;
    }
    else
    {
        _2464 = _2463;
    }
    _1103 = _26{ _1103._m0, _1103._m1, _1103._m2, _1103._m3, _1103._m4, _1103._m5, _2469, _1103._m7, _2464, _1103._m9, _1103._m10, _1103._m11 };
    float3 _1719 = fast::normalize(_1103._m1);
    float _1740 = 0.5 * _1719.z;
    float _1750 = fast::max(0.25, _638.sample(_638Smplr, _1103._m7, level(0.0)).y) * (1.0 - (_638.sample(_638Smplr, _1103._m7, level(0.0)).x * _234._m16));
    float3 _2471;
    _2471 = float3(0.0);
    for (int _2470 = 0; _2470 < _234._m27; )
    {
        float3 _1838 = (_234._m29[_2470]._m1.xyz * _234._m29[_2470]._m1.w) * _234._m13;
        _2471 += (powr(fast::max(mix(float3(dot(_1838, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _1838, float3(_234._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_234._m29[_2470]._m0.z, 0.0));
        _2470++;
        continue;
    }
    float3 _2480;
    if (_234._m23 == 0)
    {
        int3 _1879 = clamp(int3(floor(((_1103._m0 - _234._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_234._m5._m3.xyz) - int3(1));
        int _1900 = ((((_1879.z * int(_234._m5._m3.y)) + _1879.y) * int(_234._m5._m3.x)) + _1879.x) * 2;
        int _1906 = _1900 + 1;
        float3 _2481;
        _2481 = float3(0.0);
        float3 _1661;
        for (int _2473 = 0; _2473 < _597._m0[_1906]; _2481 = _1661, _2473++)
        {
            int _1646 = _597._m0[_1900] + _2473;
            float3 _2545;
            do
            {
                float3 _1933 = _928._m1[_614._m0[_1646]]._m0.xyz - _1103._m0;
                float _1942 = fast::clamp(1.0 - (length(_1933) / _928._m1[_614._m0[_1646]]._m0.w), 0.0, 1.0);
                if (_1942 <= 0.0)
                {
                    _2545 = float3(0.0);
                    break;
                }
                float _1952 = dot(_1103._m1, fast::normalize(_1933));
                float _2544;
                if ((_142._m7 & 120) != int(0u))
                {
                    _2544 = abs(_1952);
                }
                else
                {
                    _2544 = fast::max(0.0, _1952);
                }
                float3 _1992 = (_928._m1[_614._m0[_1646]]._m1.xyz * _928._m1[_614._m0[_1646]]._m1.w) * _234._m13;
                _2545 = powr(fast::max(mix(float3(dot(_1992, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _1992, float3(_234._m14)) * _1942, float3(0.0)), float3(2.2000000476837158203125)) * _2544;
                break;
            } while(false);
            _1661 = _2481 + _2545;
        }
        _2480 = _2481;
    }
    else
    {
        _2480 = float3(0.0);
    }
    float3 _2479;
    _2479 = _2480;
    spvUnsafeArray<uint4, 4> _1617;
    float3 _2555;
    for (int _2474 = 0; _2474 < _959._m0; _2479 = _2555, _2474++)
    {
        _1617[0] = _966._m6[0u];
        _1617[1] = _966._m6[1u];
        _1617[2] = _966._m6[2u];
        _1617[3] = _966._m6[3u];
        if ((_1617[_2474 >> 7][(_2474 >> 5) & 3] & (1u << uint(_2474 & 31))) != 0u)
        {
            float3 _2538;
            do
            {
                float3 _2038 = _959._m1[_2474]._m0.xyz - _1103._m0;
                float _2047 = fast::clamp(1.0 - (length(_2038) / _959._m1[_2474]._m0.w), 0.0, 1.0);
                if (_2047 <= 0.0)
                {
                    _2538 = float3(0.0);
                    break;
                }
                float _2057 = dot(_1103._m1, fast::normalize(_2038));
                float _2537;
                if ((_142._m7 & 120) != int(0u))
                {
                    _2537 = abs(_2057);
                }
                else
                {
                    _2537 = fast::max(0.0, _2057);
                }
                float3 _2097 = (_959._m1[_2474]._m1.xyz * _959._m1[_2474]._m1.w) * _234._m13;
                _2538 = powr(fast::max(mix(float3(dot(_2097, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _2097, float3(_234._m14)) * _2047, float3(0.0)), float3(2.2000000476837158203125)) * _2537;
                break;
            } while(false);
            _2555 = _2479 + _2538;
        }
        else
        {
            _2555 = _2479;
        }
    }
    _1103 = _26{ _1103._m0, _1103._m1, _1103._m2, _1103._m3, _1103._m4, _1103._m5, _1103._m6, _1103._m7, _1103._m8, (powr(fast::max((powr(float3(2.0) + _808.sample(_808Smplr, _1719, level(6.0)).xyz, float3(2.0)) * float3(_234._m12)) * _1750, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _1740)) + (((_2471 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_1750), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _1740)), _2479, length(((_624.sample(_624Smplr, _1103._m7, level(0.0)).xyz * 2.0) - float3(1.0)) * _234._m15) };
    float4x4 _1224 = _234._m1 * _966._m7;
    float4 _1226 = _1224 * _1021;
    out.gl_Position = _1226;
    out.m_1103_m0 = _1103._m0;
    out.m_1103_m1 = _1103._m1;
    out.m_1103_m2 = _1103._m2;
    out.m_1103_m3 = _1103._m3;
    out.m_1103_m4 = _1103._m4;
    out.m_1103_m5 = _1103._m5;
    out.m_1103_m6 = _1103._m6;
    out.m_1103_m7 = _1103._m7;
    out.m_1103_m8 = _1103._m8;
    out.m_1103_m9 = _1103._m9;
    out.m_1103_m10 = _1103._m10;
    out.m_1103_m11 = _1103._m11;
    return out;
}

