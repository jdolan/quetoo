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

struct _257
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

struct _319
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _324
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

struct _326
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _319 _m5;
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
    _324 _m29[2];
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

struct _1001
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
    float4 _m33[3];
};

struct _1324
{
    int _m0[1];
};

struct _1341
{
    int _m0[1];
};

struct _2927
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _2929
{
    int _m0;
    _2927 _m1[1];
};

struct _2959
{
    int _m0;
    _2927 _m1[1];
};

struct _2966
{
    uint4 _m0[4];
    float _m1;
};

constant float _15601 = {};
constant float4 _17672 = {};

constant spvUnsafeArray<float2, 16> _2547 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3436 [[color(0)]];
    float m_3397 [[color(1)]];
};

struct main0_in
{
    float3 m_3442_m0 [[user(locn0)]];
    float3 m_3442_m1 [[user(locn1)]];
    float3 m_3442_m2 [[user(locn2)]];
    float3 m_3442_m3 [[user(locn3)]];
    float3 m_3442_m4 [[user(locn4)]];
    float3 m_3442_m5 [[user(locn5)]];
    float2 m_3442_m6 [[user(locn6)]];
    float3 m_3442_m7 [[user(locn7)]];
    float4 m_3442_m8 [[user(locn8)]];
    float3 m_3442_m9 [[user(locn9)]];
    float3 m_3442_m10 [[user(locn10)]];
    float m_3442_m11 [[user(locn11)]];
    float m_3400 [[user(locn12), flat]];
    float m_3378 [[user(locn13)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _326& _328 [[buffer(0)]], constant _2966& _2968 [[buffer(1)]], constant _1001& _1003 [[buffer(2)]], const device _2929& _2931 [[buffer(3)]], const device _2959& _2961 [[buffer(4)]], const device _1324& _1326 [[buffer(5)]], const device _1341& _1343 [[buffer(6)]], texture2d_array<float> _978 [[texture(0)]], depth2d<float> _2280 [[texture(1)]], depth2d<float> _2291 [[texture(2)]], depth2d<float> _2302 [[texture(3)]], depth2d<float> _2313 [[texture(4)]], depth2d<float> _2324 [[texture(5)]], depth2d<float> _2331 [[texture(6)]], texture3d<float> _1400 [[texture(7)]], texture3d<float> _1415 [[texture(8)]], texturecube<float> _901 [[texture(9)]], texture2d<float> _1118 [[texture(10)]], texture2d<float> _1122 [[texture(11)]], depth2d_array<float> _1850 [[texture(12)]], texture2d<float> _1735 [[texture(13)]], texture2d<float> _1483 [[texture(14)]], sampler _978Smplr [[sampler(0)]], sampler _2280Smplr [[sampler(1)]], sampler _2291Smplr [[sampler(2)]], sampler _2302Smplr [[sampler(3)]], sampler _2313Smplr [[sampler(4)]], sampler _2324Smplr [[sampler(5)]], sampler _2331Smplr [[sampler(6)]], sampler _1400Smplr [[sampler(7)]], sampler _1415Smplr [[sampler(8)]], sampler _901Smplr [[sampler(9)]], sampler _1118Smplr [[sampler(10)]], sampler _1122Smplr [[sampler(11)]], sampler _1850Smplr [[sampler(12)]], sampler _1735Smplr [[sampler(13)]], sampler _1483Smplr [[sampler(14)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _257 _3442 = {};
    _3442._m0 = in.m_3442_m0;
    _3442._m1 = in.m_3442_m1;
    _3442._m2 = in.m_3442_m2;
    _3442._m3 = in.m_3442_m3;
    _3442._m4 = in.m_3442_m4;
    _3442._m5 = in.m_3442_m5;
    _3442._m6 = in.m_3442_m6;
    _3442._m7 = in.m_3442_m7;
    _3442._m8 = in.m_3442_m8;
    _3442._m9 = in.m_3442_m9;
    _3442._m10 = in.m_3442_m10;
    _3442._m11 = in.m_3442_m11;
    do
    {
        out.m_3397 = gl_FragCoord.z;
        bool _3402 = in.m_3400 > 0.0;
        bool _3411;
        if (_3402)
        {
            _3411 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) < in.m_3400;
        }
        else
        {
            _3411 = _3402;
        }
        if (_3411)
        {
            discard_fragment();
        }
        bool _3416 = in.m_3400 < 0.0;
        bool _3426;
        if (_3416)
        {
            _3426 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) >= (1.0 + in.m_3400);
        }
        else
        {
            _3426 = _3416;
        }
        if (_3426)
        {
            discard_fragment();
        }
        if (_328._m25 != 0)
        {
            out.m_3436 = float4(1.0);
            break;
        }
        float3 _3447 = fast::normalize(-_3442._m2);
        float _3452 = length(_3442._m2);
        bool _3462 = _1003._m14 == 0;
        if (_3462)
        {
            float3 _3899 = float3(_3442._m6, 0.0);
            float4 _3900 = _978.sample(_978Smplr, _3899.xy, uint(rint(_3899.z)));
            float4 _16460;
            do
            {
                if (int3(_978.get_width(), _978.get_height(), _978.get_array_size()).z < 4)
                {
                    _16460 = float4(0.0);
                    break;
                }
                float3 _3917 = float3(_3442._m6, 3.0);
                _16460 = _978.sample(_978Smplr, _3917.xy, uint(rint(_3917.z)));
                break;
            } while(false);
            float3 _3482 = _3900.xyz * (1.0 - _16460.w);
            _3900.x = _3482.x;
            _3900.y = _3482.y;
            _3900.z = _3482.z;
            float3 _3501 = _3900.xyz + ((_1003._m33[0] * _16460.x).xyz * _16460.w);
            float4 _14960 = _3900;
            _14960.x = _3501.x;
            _14960.y = _3501.y;
            _14960.z = _3501.z;
            float3 _3520 = _14960.xyz + ((_1003._m33[1] * _16460.y).xyz * _16460.w);
            float4 _14968 = _14960;
            _14968.x = _3520.x;
            _14968.y = _3520.y;
            _14968.z = _3520.z;
            float3 _3539 = _14968.xyz + ((_1003._m33[2] * _16460.z).xyz * _16460.w);
            float4 _14976 = _14968;
            _14976.x = _3539.x;
            _14976.y = _3539.y;
            _14976.z = _3539.z;
            float4 _16464;
            if (_328._m26 == 2)
            {
                float3 _16462;
                do
                {
                    int3 _3980 = clamp(int3(floor(((_3442._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                    int _4007 = (((((_3980.z * int(_328._m5._m3.y)) + _3980.y) * int(_328._m5._m3.x)) + _3980.x) * 2) + 1;
                    if (_1326._m0[_4007] < 3)
                    {
                        _16462 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1326._m0[_4007] < 6)
                        {
                            _16462 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1326._m0[_4007] < 9)
                            {
                                _16462 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _16462 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _3929 = _16462 * (0.5 + dot(_14976.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _14985 = _14976;
                _14985.x = _3929.x;
                _14985.y = _3929.y;
                _14985.z = _3929.z;
                _16464 = _14985;
            }
            else
            {
                _16464 = _14976;
            }
            out.m_3436 = _16464 * _3442._m8;
            float _4052 = fast::clamp((_3452 - _328._m17) * 0.0078125, 0.0, 1.0);
            float3 _16587;
            float3 _16588;
            float3 _16593;
            if (_4052 < 1.0)
            {
                float4 _16515;
                float3 _16516;
                if ((_1003._m14 & 131072) == 131072)
                {
                    _16516 = fast::normalize(_3442._m3);
                    _16515 = float4(_16464.xyz, powr(1.0 + _1003._m11, 4.0));
                }
                else
                {
                    float3 _4184 = float3(_3442._m6, 1.0);
                    float3 _4195 = float3(_1003._m9, _1003._m9, 1.0);
                    float3 _4219 = float3(_3442._m6, 2.0);
                    float4 _4220 = _978.sample(_978Smplr, _4219.xy, uint(rint(_4219.z)));
                    float2 _4252;
                    _4252.x = _978.calculate_clamped_lod(_978Smplr, _3442._m6);
                    _4252.y = _978.calculate_unclamped_lod(_978Smplr, _3442._m6);
                    float _4274 = powr(1.0 + (_1003._m11 * _4220.w), 4.0);
                    _16516 = fast::normalize(float3x3(_3442._m4, _3442._m5, _3442._m3) * (((_978.sample(_978Smplr, _4184.xy, uint(rint(_4184.z))).xyz * 2.0) - float3(1.0)) * _4195));
                    _16515 = float4(_4220.xyz * _1003._m10, _4274 * fast::min(1.0 / (1.0 + (_4274 * ((1.0 / fast::clamp(length(((_978.sample(_978Smplr, _4184.xy, uint(rint(_4184.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _4195), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_4274 * ((1.0 / fast::clamp(length(((_978.sample(_978Smplr, _4184.xy, uint(rint(_4184.z)), level(fast::max(1.0, _4252.x))).xyz * 2.0) - float3(1.0)) * _4195), 0.0, 1.0)) - 1.0)))));
                }
                float3 _4326 = powr(fast::max(_16515.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _15000;
                _15000.x = _4326.x;
                _15000.y = _4326.y;
                _15000.z = _4326.z;
                float _4334 = fract(sin(dot(_3442._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _4064 = sin(_4334);
                float _4066 = cos(_4334);
                float3 _4449 = fast::normalize(_3442._m1);
                float _4470 = 0.5 * _4449.z;
                float4 _4508 = _1415.sample(_1415Smplr, _3442._m7);
                float4 _4515 = _1415.sample(_1415Smplr, _3442._m7);
                float _4480 = fast::max(0.25, _4508.y) * (1.0 - (_4515.x * _328._m16));
                float3 _16518;
                _16518 = float3(0.0);
                for (int _16517 = 0; _16517 < _328._m27; )
                {
                    float3 _4568 = (_328._m29[_16517]._m1.xyz * _328._m29[_16517]._m1.w) * _328._m13;
                    _16518 += (powr(fast::max(mix(float3(dot(_4568, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4568, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_328._m29[_16517]._m0.z, 0.0));
                    _16517++;
                    continue;
                }
                float3 _4503 = (powr(fast::max((powr(float3(2.0) + _901.sample(_901Smplr, _4449, level(6.0)).xyz, float3(2.0)) * float3(_328._m12)) * _4480, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _4470)) + (((_16518 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4480), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _4470));
                float3 _16530;
                float3 _16533;
                if (_328._m23 == 0)
                {
                    int3 _4609 = clamp(int3(floor(((_3442._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                    int _4630 = ((((_4609.z * int(_328._m5._m3.y)) + _4609.y) * int(_328._m5._m3.x)) + _4609.x) * 2;
                    int _4636 = _4630 + 1;
                    float3 _16531;
                    float3 _16534;
                    _16534 = float3(0.0);
                    _16531 = float3(0.0);
                    float3 _17214;
                    float3 _17215;
                    for (int _16519 = 0; _16519 < _1326._m0[_4636]; _16534 = _17215, _16531 = _17214, _16519++)
                    {
                        int _4379 = _1326._m0[_4630] + _16519;
                        do
                        {
                            float3 _4673 = _2931._m1[_1343._m0[_4379]]._m0.xyz - _3442._m0;
                            float _4682 = fast::clamp(1.0 - (length(_4673) / _2931._m1[_1343._m0[_4379]]._m0.w), 0.0, 1.0);
                            if (_4682 <= 0.0)
                            {
                                _17215 = _16534;
                                _17214 = _16531;
                                break;
                            }
                            float3 _4696 = fast::normalize(_328._m2 * float4(_4673, 0.0)).xyz;
                            float _4711 = dot(_4696, _16516);
                            float _17062;
                            if ((((_1003._m7 & 112) != int(0u)) || ((_1003._m7 & 8) != int(0u))) || (_1003._m14 != 0))
                            {
                                _17062 = abs(_4711);
                            }
                            else
                            {
                                _17062 = fast::max(0.0, _4711);
                            }
                            if ((_4682 * _17062) <= 0.0)
                            {
                                _17215 = _16534;
                                _17214 = _16531;
                                break;
                            }
                            float3 _4783 = (_2931._m1[_1343._m0[_4379]]._m1.xyz * _2931._m1[_1343._m0[_4379]]._m1.w) * _328._m13;
                            float3 _4796 = powr(fast::max(mix(float3(dot(_4783, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4783, float3(_328._m14)) * _4682, float3(0.0)), float3(2.2000000476837158203125));
                            float _17120;
                            do
                            {
                                if (_2931._m1[_1343._m0[_4379]]._m2.x < 0.0)
                                {
                                    _17120 = 1.0;
                                    break;
                                }
                                float2 _4859 = float2(int2(_2280.get_width(), _2280.get_height()));
                                float2 _4866 = _2931._m1[_1343._m0[_4379]]._m2 / _4859;
                                float3 _4876 = _3442._m0 - _2931._m1[_1343._m0[_4379]]._m0.xyz;
                                float _4888 = ((_2931._m1[_1343._m0[_4379]]._m0.w * 3.0) * (length(_4876) / _2931._m1[_1343._m0[_4379]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _4910 = (_3442._m0 + ((_3442._m1 * _4888) * (1.0 - fast::max(dot(_3442._m1, fast::normalize(-_4876)), 0.0)))) - _2931._m1[_1343._m0[_4379]]._m0.xyz;
                                float _4916 = length(_4910) / _2931._m1[_1343._m0[_4379]]._m0.w;
                                float3 _5047 = abs(_4910);
                                float _5049 = _5047.x;
                                float _5051 = _5047.y;
                                bool _5052 = _5049 >= _5051;
                                bool _5060;
                                if (_5052)
                                {
                                    _5060 = _5049 >= _5047.z;
                                }
                                else
                                {
                                    _5060 = _5052;
                                }
                                int _17065;
                                if (_5060)
                                {
                                    _17065 = (_4910.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5086 = _5051 >= _5049;
                                    bool _5094;
                                    if (_5086)
                                    {
                                        _5094 = _5051 >= _5047.z;
                                    }
                                    else
                                    {
                                        _5094 = _5086;
                                    }
                                    int _17067;
                                    if (_5094)
                                    {
                                        _17067 = (_4910.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17067 = (_4910.z > 0.0) ? 4 : 5;
                                    }
                                    _17065 = _17067;
                                }
                                float3 _17070;
                                float3 _17075;
                                if (_17065 == 0)
                                {
                                    _17075 = float3(0.0, -1.0, 0.0);
                                    _17070 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17071;
                                    float3 _17076;
                                    if (_17065 == 1)
                                    {
                                        _17076 = float3(0.0, -1.0, 0.0);
                                        _17071 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17072;
                                        float3 _17077;
                                        if (_17065 == 2)
                                        {
                                            _17077 = float3(0.0, 0.0, 1.0);
                                            _17072 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5158 = _17065 == 3;
                                            float3 _17073;
                                            if (_5158)
                                            {
                                                _17073 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17073 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17065 == 4));
                                            }
                                            _17077 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5158));
                                            _17072 = _17073;
                                        }
                                        _17076 = _17077;
                                        _17071 = _17072;
                                    }
                                    _17075 = _17076;
                                    _17070 = _17071;
                                }
                                float2 _4928 = float2(0.5) / _4859;
                                float2 _4931 = _4866 + _4928;
                                float2 _4937 = (_4866 + float2(0.03125)) - _4928;
                                float _4944 = _4682 * fast::clamp(1.0 - (_3452 * 0.00048828125), 0.0, 1.0);
                                int _17080;
                                if (_4944 > 0.300000011920928955078125)
                                {
                                    _17080 = 1;
                                }
                                else
                                {
                                    _17080 = (_4944 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _4957 = max(1, (_328._m18 / _17080));
                                float _17082;
                                _17082 = 0.0;
                                float _5031;
                                for (int _17081 = 0; _17081 < _4957; _17082 = _5031, _17081++)
                                {
                                    float3 _5003 = _4910 + (((_17070 * ((_4066 * _2547[_17081].x) - (_4064 * _2547[_17081].y))) - (_17075 * ((_4064 * _2547[_17081].x) + (_4066 * _2547[_17081].y)))) * _4888);
                                    float3 _5175 = abs(_5003);
                                    float _5177 = _5175.x;
                                    float _5179 = _5175.y;
                                    bool _5180 = _5177 >= _5179;
                                    bool _5188;
                                    if (_5180)
                                    {
                                        _5188 = _5177 >= _5175.z;
                                    }
                                    else
                                    {
                                        _5188 = _5180;
                                    }
                                    float _17083;
                                    float _17088;
                                    float _17093;
                                    int _17098;
                                    if (_5188)
                                    {
                                        bool _5194 = _5003.x > 0.0;
                                        float _17084;
                                        if (_5194)
                                        {
                                            _17084 = -_5003.z;
                                        }
                                        else
                                        {
                                            _17084 = _5003.z;
                                        }
                                        _17098 = _5194 ? 0 : 1;
                                        _17093 = _5177;
                                        _17088 = -_5003.y;
                                        _17083 = _17084;
                                    }
                                    else
                                    {
                                        bool _5214 = _5179 >= _5177;
                                        bool _5222;
                                        if (_5214)
                                        {
                                            _5222 = _5179 >= _5175.z;
                                        }
                                        else
                                        {
                                            _5222 = _5214;
                                        }
                                        float _17085;
                                        float _17090;
                                        float _17095;
                                        int _17100;
                                        if (_5222)
                                        {
                                            bool _5228 = _5003.y > 0.0;
                                            float _17091;
                                            if (_5228)
                                            {
                                                _17091 = _5003.z;
                                            }
                                            else
                                            {
                                                _17091 = -_5003.z;
                                            }
                                            _17100 = _5228 ? 2 : 3;
                                            _17095 = _5179;
                                            _17090 = _17091;
                                            _17085 = _5003.x;
                                        }
                                        else
                                        {
                                            bool _5246 = _5003.z > 0.0;
                                            float _17087;
                                            if (_5246)
                                            {
                                                _17087 = _5003.x;
                                            }
                                            else
                                            {
                                                _17087 = -_5003.x;
                                            }
                                            _17100 = _5246 ? 4 : 5;
                                            _17095 = _5175.z;
                                            _17090 = -_5003.y;
                                            _17085 = _17087;
                                        }
                                        _17098 = _17100;
                                        _17093 = _17095;
                                        _17088 = _17090;
                                        _17083 = _17085;
                                    }
                                    float2 _5271 = (float2(_17083, _17088) / float2(2.0 * _17093)) + float2(0.5);
                                    _5271.y = 1.0 - _5271.y;
                                    float3 _5027 = float3(fast::clamp(_4866 + (_5271 * float2(0.03125)), _4931, _4937), _4916);
                                    float _17103;
                                    do
                                    {
                                        if (_17098 == 0)
                                        {
                                            _17103 = _2280.sample_compare(_2280Smplr, _5027.xy, _4916);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17098 == 1)
                                            {
                                                _17103 = _2291.sample_compare(_2291Smplr, _5027.xy, _4916);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17098 == 2)
                                                {
                                                    _17103 = _2302.sample_compare(_2302Smplr, _5027.xy, _4916);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17098 == 3)
                                                    {
                                                        _17103 = _2313.sample_compare(_2313Smplr, _5027.xy, _4916);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17098 == 4)
                                                        {
                                                            _17103 = _2324.sample_compare(_2324Smplr, _5027.xy, _4916);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17103 = _2331.sample_compare(_2331Smplr, _5027.xy, _4916);
                                                            break;
                                                        }
                                                        break; // unreachable workaround
                                                    }
                                                    break; // unreachable workaround
                                                }
                                                break; // unreachable workaround
                                            }
                                            break; // unreachable workaround
                                        }
                                        break; // unreachable workaround
                                    } while(false);
                                    _5031 = _17082 + _17103;
                                }
                                _17120 = _17082 / float(_4957);
                                break;
                            } while(false);
                            if (_17120 <= 0.0)
                            {
                                _17215 = _16534;
                                _17214 = _16531;
                                break;
                            }
                            _17215 = _16534 + ((_4796 * _17062) * _17120);
                            _17214 = _16531 + (((_4796 * _17120) * _15000.xyz) * powr(fast::max(0.0, dot(fast::normalize(_4696 + _3447), _16516)), _16515.w));
                            break;
                        } while(false);
                    }
                    _16533 = _16534;
                    _16530 = _16531;
                }
                else
                {
                    _16533 = float3(0.0);
                    _16530 = float3(0.0);
                }
                float3 _16529;
                float3 _16532;
                _16532 = _16533;
                _16529 = _16530;
                spvUnsafeArray<uint4, 4> _4347;
                float3 _17407;
                float3 _17408;
                for (int _16520 = 0; _16520 < _2961._m0; _16532 = _17408, _16529 = _17407, _16520++)
                {
                    _4347[0] = _2968._m0[0u];
                    _4347[1] = _2968._m0[1u];
                    _4347[2] = _2968._m0[2u];
                    _4347[3] = _2968._m0[3u];
                    if ((_4347[_16520 >> 7][(_16520 >> 5) & 3] & (1u << uint(_16520 & 31))) != 0u)
                    {
                        float3 _17034;
                        float3 _17035;
                        do
                        {
                            float3 _5397 = _2961._m1[_16520]._m0.xyz - _3442._m0;
                            float _5406 = fast::clamp(1.0 - (length(_5397) / _2961._m1[_16520]._m0.w), 0.0, 1.0);
                            if (_5406 <= 0.0)
                            {
                                _17035 = _16532;
                                _17034 = _16529;
                                break;
                            }
                            float3 _5420 = fast::normalize(_328._m2 * float4(_5397, 0.0)).xyz;
                            float _5435 = dot(_5420, _16516);
                            float _16882;
                            if ((((_1003._m7 & 112) != int(0u)) || ((_1003._m7 & 8) != int(0u))) || (_1003._m14 != 0))
                            {
                                _16882 = abs(_5435);
                            }
                            else
                            {
                                _16882 = fast::max(0.0, _5435);
                            }
                            if ((_5406 * _16882) <= 0.0)
                            {
                                _17035 = _16532;
                                _17034 = _16529;
                                break;
                            }
                            float3 _5507 = (_2961._m1[_16520]._m1.xyz * _2961._m1[_16520]._m1.w) * _328._m13;
                            float3 _5520 = powr(fast::max(mix(float3(dot(_5507, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5507, float3(_328._m14)) * _5406, float3(0.0)), float3(2.2000000476837158203125));
                            float _16940;
                            do
                            {
                                if (_2961._m1[_16520]._m2.x < 0.0)
                                {
                                    _16940 = 1.0;
                                    break;
                                }
                                float2 _5583 = float2(int2(_2280.get_width(), _2280.get_height()));
                                float2 _5590 = _2961._m1[_16520]._m2 / _5583;
                                float3 _5600 = _3442._m0 - _2961._m1[_16520]._m0.xyz;
                                float _5612 = ((_2961._m1[_16520]._m0.w * 3.0) * (length(_5600) / _2961._m1[_16520]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5634 = (_3442._m0 + ((_3442._m1 * _5612) * (1.0 - fast::max(dot(_3442._m1, fast::normalize(-_5600)), 0.0)))) - _2961._m1[_16520]._m0.xyz;
                                float _5640 = length(_5634) / _2961._m1[_16520]._m0.w;
                                float3 _5771 = abs(_5634);
                                float _5773 = _5771.x;
                                float _5775 = _5771.y;
                                bool _5776 = _5773 >= _5775;
                                bool _5784;
                                if (_5776)
                                {
                                    _5784 = _5773 >= _5771.z;
                                }
                                else
                                {
                                    _5784 = _5776;
                                }
                                int _16885;
                                if (_5784)
                                {
                                    _16885 = (_5634.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5810 = _5775 >= _5773;
                                    bool _5818;
                                    if (_5810)
                                    {
                                        _5818 = _5775 >= _5771.z;
                                    }
                                    else
                                    {
                                        _5818 = _5810;
                                    }
                                    int _16887;
                                    if (_5818)
                                    {
                                        _16887 = (_5634.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _16887 = (_5634.z > 0.0) ? 4 : 5;
                                    }
                                    _16885 = _16887;
                                }
                                float3 _16890;
                                float3 _16895;
                                if (_16885 == 0)
                                {
                                    _16895 = float3(0.0, -1.0, 0.0);
                                    _16890 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _16891;
                                    float3 _16896;
                                    if (_16885 == 1)
                                    {
                                        _16896 = float3(0.0, -1.0, 0.0);
                                        _16891 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _16892;
                                        float3 _16897;
                                        if (_16885 == 2)
                                        {
                                            _16897 = float3(0.0, 0.0, 1.0);
                                            _16892 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5882 = _16885 == 3;
                                            float3 _16893;
                                            if (_5882)
                                            {
                                                _16893 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _16893 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16885 == 4));
                                            }
                                            _16897 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5882));
                                            _16892 = _16893;
                                        }
                                        _16896 = _16897;
                                        _16891 = _16892;
                                    }
                                    _16895 = _16896;
                                    _16890 = _16891;
                                }
                                float2 _5652 = float2(0.5) / _5583;
                                float2 _5655 = _5590 + _5652;
                                float2 _5661 = (_5590 + float2(0.03125)) - _5652;
                                float _5668 = _5406 * fast::clamp(1.0 - (_3452 * 0.00048828125), 0.0, 1.0);
                                int _16900;
                                if (_5668 > 0.300000011920928955078125)
                                {
                                    _16900 = 1;
                                }
                                else
                                {
                                    _16900 = (_5668 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5681 = max(1, (_328._m18 / _16900));
                                float _16902;
                                _16902 = 0.0;
                                float _5755;
                                for (int _16901 = 0; _16901 < _5681; _16902 = _5755, _16901++)
                                {
                                    float3 _5727 = _5634 + (((_16890 * ((_4066 * _2547[_16901].x) - (_4064 * _2547[_16901].y))) - (_16895 * ((_4064 * _2547[_16901].x) + (_4066 * _2547[_16901].y)))) * _5612);
                                    float3 _5899 = abs(_5727);
                                    float _5901 = _5899.x;
                                    float _5903 = _5899.y;
                                    bool _5904 = _5901 >= _5903;
                                    bool _5912;
                                    if (_5904)
                                    {
                                        _5912 = _5901 >= _5899.z;
                                    }
                                    else
                                    {
                                        _5912 = _5904;
                                    }
                                    float _16903;
                                    float _16908;
                                    float _16913;
                                    int _16918;
                                    if (_5912)
                                    {
                                        bool _5918 = _5727.x > 0.0;
                                        float _16904;
                                        if (_5918)
                                        {
                                            _16904 = -_5727.z;
                                        }
                                        else
                                        {
                                            _16904 = _5727.z;
                                        }
                                        _16918 = _5918 ? 0 : 1;
                                        _16913 = _5901;
                                        _16908 = -_5727.y;
                                        _16903 = _16904;
                                    }
                                    else
                                    {
                                        bool _5938 = _5903 >= _5901;
                                        bool _5946;
                                        if (_5938)
                                        {
                                            _5946 = _5903 >= _5899.z;
                                        }
                                        else
                                        {
                                            _5946 = _5938;
                                        }
                                        float _16905;
                                        float _16910;
                                        float _16915;
                                        int _16920;
                                        if (_5946)
                                        {
                                            bool _5952 = _5727.y > 0.0;
                                            float _16911;
                                            if (_5952)
                                            {
                                                _16911 = _5727.z;
                                            }
                                            else
                                            {
                                                _16911 = -_5727.z;
                                            }
                                            _16920 = _5952 ? 2 : 3;
                                            _16915 = _5903;
                                            _16910 = _16911;
                                            _16905 = _5727.x;
                                        }
                                        else
                                        {
                                            bool _5970 = _5727.z > 0.0;
                                            float _16907;
                                            if (_5970)
                                            {
                                                _16907 = _5727.x;
                                            }
                                            else
                                            {
                                                _16907 = -_5727.x;
                                            }
                                            _16920 = _5970 ? 4 : 5;
                                            _16915 = _5899.z;
                                            _16910 = -_5727.y;
                                            _16905 = _16907;
                                        }
                                        _16918 = _16920;
                                        _16913 = _16915;
                                        _16908 = _16910;
                                        _16903 = _16905;
                                    }
                                    float2 _5995 = (float2(_16903, _16908) / float2(2.0 * _16913)) + float2(0.5);
                                    _5995.y = 1.0 - _5995.y;
                                    float3 _5751 = float3(fast::clamp(_5590 + (_5995 * float2(0.03125)), _5655, _5661), _5640);
                                    float _16923;
                                    do
                                    {
                                        if (_16918 == 0)
                                        {
                                            _16923 = _2280.sample_compare(_2280Smplr, _5751.xy, _5640);
                                            break;
                                        }
                                        else
                                        {
                                            if (_16918 == 1)
                                            {
                                                _16923 = _2291.sample_compare(_2291Smplr, _5751.xy, _5640);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16918 == 2)
                                                {
                                                    _16923 = _2302.sample_compare(_2302Smplr, _5751.xy, _5640);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16918 == 3)
                                                    {
                                                        _16923 = _2313.sample_compare(_2313Smplr, _5751.xy, _5640);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16918 == 4)
                                                        {
                                                            _16923 = _2324.sample_compare(_2324Smplr, _5751.xy, _5640);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _16923 = _2331.sample_compare(_2331Smplr, _5751.xy, _5640);
                                                            break;
                                                        }
                                                        break; // unreachable workaround
                                                    }
                                                    break; // unreachable workaround
                                                }
                                                break; // unreachable workaround
                                            }
                                            break; // unreachable workaround
                                        }
                                        break; // unreachable workaround
                                    } while(false);
                                    _5755 = _16902 + _16923;
                                }
                                _16940 = _16902 / float(_5681);
                                break;
                            } while(false);
                            if (_16940 <= 0.0)
                            {
                                _17035 = _16532;
                                _17034 = _16529;
                                break;
                            }
                            _17035 = _16532 + ((_5520 * _16882) * _16940);
                            _17034 = _16529 + (((_5520 * _16940) * _15000.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5420 + _3447), _16516)), _16515.w));
                            break;
                        } while(false);
                        _17408 = _17035;
                        _17407 = _17034;
                    }
                    else
                    {
                        _17408 = _16532;
                        _17407 = _16529;
                    }
                }
                float3 _16583;
                do
                {
                    float4 _6171 = _1400.sample(_1400Smplr, _3442._m7);
                    float3 _6179 = ((_6171.xyz * 2.0) - float3(1.0)) * _328._m15;
                    float _6097 = length(_6179);
                    if (_6097 == 0.0)
                    {
                        _16583 = _16532;
                        break;
                    }
                    float _6123 = _6097 * ((dot(_3442._m3, fast::normalize(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz) * _6179)) < (-0.25)) ? 0.25 : 1.0);
                    if (_6123 == 0.0)
                    {
                        _16583 = _16532;
                        break;
                    }
                    float3 _6139 = (_3442._m0 * 0.0500000007450580596923828125) + float3(float(_328._m11) * 0.0005000000237487256526947021484375);
                    float3 _6194 = floor(_6139);
                    float3 _6197 = _6139 - _6194;
                    float3 _6205 = (_6197 * _6197) * (float3(3.0) - (_6197 * 2.0));
                    float3 _6279 = fract(_6194 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6288 = _6279 + float3(dot(_6279, _6279.yxz + float3(19.1900005340576171875)));
                    float _6290 = _6288.x;
                    float _6292 = _6288.y;
                    float _6295 = _6288.z;
                    float3 _6322 = fract((_6194 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6331 = _6322 + float3(dot(_6322, _6322.yxz + float3(19.1900005340576171875)));
                    float _6333 = _6331.x;
                    float _6335 = _6331.y;
                    float _6338 = _6331.z;
                    float _6219 = _6205.x;
                    float3 _6365 = fract((_6194 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6374 = _6365 + float3(dot(_6365, _6365.yxz + float3(19.1900005340576171875)));
                    float _6376 = _6374.x;
                    float _6378 = _6374.y;
                    float _6381 = _6374.z;
                    float3 _6408 = fract((_6194 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6417 = _6408 + float3(dot(_6408, _6408.yxz + float3(19.1900005340576171875)));
                    float _6419 = _6417.x;
                    float _6421 = _6417.y;
                    float _6424 = _6417.z;
                    float _6237 = _6205.z;
                    float3 _6451 = fract((_6194 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6460 = _6451 + float3(dot(_6451, _6451.yxz + float3(19.1900005340576171875)));
                    float _6462 = _6460.x;
                    float _6464 = _6460.y;
                    float _6467 = _6460.z;
                    float3 _6494 = fract((_6194 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6503 = _6494 + float3(dot(_6494, _6494.yxz + float3(19.1900005340576171875)));
                    float _6505 = _6503.x;
                    float _6507 = _6503.y;
                    float _6510 = _6503.z;
                    float3 _6537 = fract((_6194 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6546 = _6537 + float3(dot(_6537, _6537.yxz + float3(19.1900005340576171875)));
                    float _6548 = _6546.x;
                    float _6550 = _6546.y;
                    float _6553 = _6546.z;
                    float3 _6580 = fract((_6194 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6589 = _6580 + float3(dot(_6580, _6580.yxz + float3(19.1900005340576171875)));
                    float _6591 = _6589.x;
                    float _6593 = _6589.y;
                    float _6596 = _6589.z;
                    float _6274 = mix(mix(mix(dot(_6197, float3(-1.0) + (fract(float3((_6290 + _6292) * _6295, (_6290 + _6295) * _6292, (_6292 + _6295) * _6290)) * 2.0)), dot(_6197 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_6333 + _6335) * _6338, (_6333 + _6338) * _6335, (_6335 + _6338) * _6333)) * 2.0)), _6219), mix(dot(_6197 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6376 + _6378) * _6381, (_6376 + _6381) * _6378, (_6378 + _6381) * _6376)) * 2.0)), dot(_6197 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6419 + _6421) * _6424, (_6419 + _6424) * _6421, (_6421 + _6424) * _6419)) * 2.0)), _6219), _6237), mix(mix(dot(_6197 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6462 + _6464) * _6467, (_6462 + _6467) * _6464, (_6464 + _6467) * _6462)) * 2.0)), dot(_6197 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6505 + _6507) * _6510, (_6505 + _6510) * _6507, (_6507 + _6510) * _6505)) * 2.0)), _6219), mix(dot(_6197 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6548 + _6550) * _6553, (_6548 + _6553) * _6550, (_6550 + _6553) * _6548)) * 2.0)), dot(_6197 - float3(1.0), float3(-1.0) + (fract(float3((_6591 + _6593) * _6596, (_6591 + _6596) * _6593, (_6593 + _6596) * _6591)) * 2.0)), _6219), _6237), _6205.y);
                    _16583 = _16532 + fast::max(float3(0.0), ((_4503 + _16532) * _6123) * fast::clamp(powr(1.019999980926513671875 - abs(_6274), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _6641 = (_1003._m7 & 112) != int(0u);
                bool _6645 = (_1003._m7 & 8) != int(0u);
                bool _6648 = _1003._m14 != 0;
                float3 _16585;
                float3 _16586;
                _16586 = _16583;
                _16585 = _16529;
                float3 _17421;
                float3 _17422;
                float _17567;
                float _16798;
                for (int _16584 = 0; _16584 < _328._m27; _16798 = _17567, _16586 = _17422, _16585 = _17421, _16584++)
                {
                    float3 _6668 = fast::normalize(_328._m2 * float4(_328._m29[_16584]._m0.xyz, 0.0)).xyz;
                    float _6672 = dot(_6668, _16516);
                    float _16766;
                    if ((_6641 || _6645) || _6648)
                    {
                        _16766 = abs(_6672);
                    }
                    else
                    {
                        _16766 = fast::max(0.0, _6672);
                    }
                    if (_16766 <= 0.0)
                    {
                        _17567 = _16798;
                        _17422 = _16586;
                        _17421 = _16585;
                        continue;
                    }
                    float _16811;
                    if (_328._m29[_16584]._m5 > 0.0)
                    {
                        float _6787 = mix(1.0, _1735.sample(_1735Smplr, (((_3442._m0.xy + (_328._m41.xy * (_328._m41.z - _3442._m0.z))) - _328._m40.xy) * _328._m40.zw), level(0.0)).x, _328._m29[_16584]._m5 * fast::clamp(1.0 - ((_3442._m0.z - _328._m41.z) * _328._m41.w), 0.0, 1.0));
                        if (_6787 <= 0.0)
                        {
                            _17567 = _16798;
                            _17422 = _16586;
                            _17421 = _16585;
                            continue;
                        }
                        _16811 = _6787;
                    }
                    else
                    {
                        _16811 = 1.0;
                    }
                    float _16793;
                    do
                    {
                        if (_328._m29[_16584]._m3 == 0)
                        {
                            _16793 = 1.0;
                            break;
                        }
                        float2 _6839 = float2(1.0) / float2(int3(_1850.get_width(), _1850.get_height(), _1850.get_array_size()).xy);
                        bool _16785;
                        float _16794;
                        int _16769 = 0;
                        for (;;)
                        {
                            if (_16769 < _328._m29[_16584]._m3)
                            {
                                int _6922 = _16769 / 4;
                                int _6924 = spvSMod(_16769, 4);
                                float4 _6940 = _328._m29[_16584]._m7[_16769] * float4(_3442._m0 + (_4449 * _328._m29[_16584]._m2[_6922][_6924]), 1.0);
                                float _6943 = _6940.x * 0.5;
                                float _6944 = _6943 + 0.5;
                                float _6947 = _6940.y * 0.5;
                                float _6948 = 0.5 - _6947;
                                float _6950 = _6940.z;
                                float3 _6951 = float3(_6944, _6948, _6950);
                                float _6967 = _6839.x * 2.0;
                                float _6968 = fast::min(fast::min(_6944, _6948), fast::min(0.5 - _6943, _6947 + 0.5)) - _6967;
                                if ((isunordered(_6968, 0.0) || _6968 < 0.0))
                                {
                                    _16769++;
                                    continue;
                                }
                                float _7016 = float(_328._m29[_16584]._m4 + _16769);
                                int _16770;
                                float _16771;
                                _16771 = 0.0;
                                _16770 = -1;
                                float _16792;
                                for (; _16770 <= 1; _16771 = _16792, _16770++)
                                {
                                    _16792 = _16771;
                                    for (int _16790 = -1; _16790 <= 1; )
                                    {
                                        float4 _7043 = float4(_6951.xy + (float2(float(_16770), float(_16790)) * _6839), _7016, _6950);
                                        _16792 += _1850.sample_compare(_1850Smplr, _7043.xy, uint(rint(_7043.z)), _6950);
                                        _16790++;
                                        continue;
                                    }
                                }
                                float _7057 = _16771 * 0.111111111938953399658203125;
                                int _6988 = _16769 + 1;
                                bool _6994 = _328._m29[_16584]._m6 > 0.0;
                                float _16772;
                                if ((_6988 == _328._m29[_16584]._m3) && _6994)
                                {
                                    _16772 = mix(1.0, _7057, fast::clamp(_6968 / _328._m29[_16584]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16772 = _7057;
                                }
                                float _6864 = _6968 * 10.0;
                                bool _6866 = _6864 < 1.0;
                                bool _6873;
                                if (_6866)
                                {
                                    _6873 = _6988 < _328._m29[_16584]._m3;
                                }
                                else
                                {
                                    _6873 = _6866;
                                }
                                float _16782;
                                if (_6873)
                                {
                                    float4 _7082 = _328._m29[_16584]._m7[_6988] * float4(_3442._m0 + (_4449 * _328._m29[_16584]._m2[_6988 / 4][spvSMod(_6988, 4)]), 1.0);
                                    float _7085 = _7082.x * 0.5;
                                    float _7086 = _7085 + 0.5;
                                    float _7089 = _7082.y * 0.5;
                                    float _7090 = 0.5 - _7089;
                                    float _7092 = _7082.z;
                                    float3 _7093 = float3(_7086, _7090, _7092);
                                    float _7110 = fast::min(fast::min(_7086, _7090), fast::min(0.5 - _7085, _7089 + 0.5)) - _6967;
                                    float _16783;
                                    if (_7110 >= 0.0)
                                    {
                                        float _7158 = float(_328._m29[_16584]._m4 + _6988);
                                        int _16777;
                                        float _16778;
                                        _16778 = 0.0;
                                        _16777 = -1;
                                        float _16789;
                                        for (; _16777 <= 1; _16778 = _16789, _16777++)
                                        {
                                            _16789 = _16778;
                                            for (int _16787 = -1; _16787 <= 1; )
                                            {
                                                float4 _7185 = float4(_7093.xy + (float2(float(_16777), float(_16787)) * _6839), _7158, _7092);
                                                _16789 += _1850.sample_compare(_1850Smplr, _7185.xy, uint(rint(_7185.z)), _7092);
                                                _16787++;
                                                continue;
                                            }
                                        }
                                        float _7199 = _16778 * 0.111111111938953399658203125;
                                        float _16779;
                                        if (((_16769 + 2) == _328._m29[_16584]._m3) && _6994)
                                        {
                                            _16779 = mix(1.0, _7199, fast::clamp(_7110 / _328._m29[_16584]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _16779 = _7199;
                                        }
                                        _16783 = mix(_16779, _16772, _6864);
                                    }
                                    else
                                    {
                                        float _16784;
                                        if (_6994)
                                        {
                                            _16784 = mix(1.0, _16772, _6864);
                                        }
                                        else
                                        {
                                            _16784 = _16772;
                                        }
                                        _16783 = _16784;
                                    }
                                    _16782 = _16783;
                                }
                                else
                                {
                                    _16782 = _16772;
                                }
                                _16794 = _16782;
                                _16785 = true;
                                break;
                            }
                            else
                            {
                                _16794 = _16798;
                                _16785 = false;
                                break;
                            }
                        }
                        if (_16785)
                        {
                            _16793 = _16794;
                            break;
                        }
                        _16793 = 1.0;
                        break;
                    } while(false);
                    float _6714 = _16811 * _16793;
                    if (_6714 <= 0.0)
                    {
                        _17567 = _16793;
                        _17422 = _16586;
                        _17421 = _16585;
                        continue;
                    }
                    float3 _7219 = (_328._m29[_16584]._m1.xyz * _328._m29[_16584]._m1.w) * _328._m13;
                    float3 _7232 = powr(fast::max(mix(float3(dot(_7219, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7219, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _17567 = _16793;
                    _17422 = _16586 + ((_7232 * _16766) * _6714);
                    _17421 = _16585 + (((_7232 * _6714) * _15000.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6668 + _3447), _16516)), _16515.w));
                }
                _16593 = _16585;
                _16588 = _16586;
                _16587 = _4503;
            }
            else
            {
                _16593 = float3(0.0);
                _16588 = float3(0.0);
                _16587 = float3(0.0);
            }
            float3 _16602;
            float3 _16603;
            float3 _16604;
            if (_4052 > 0.0)
            {
                float3 _4090 = float3(_4052);
                bool _7284;
                if (_3462)
                {
                    _7284 = (_1003._m7 & 120) == 0;
                }
                else
                {
                    _7284 = _3462;
                }
                float3 _7287 = fast::normalize(_3442._m1);
                float3 _16590;
                _16590 = float3(0.0);
                float3 _17423;
                for (int _16589 = 0; _16589 < _328._m27; _16590 = _17423, _16589++)
                {
                    float _7300 = dot(_328._m29[_16589]._m0.xyz, _7287);
                    float _16744;
                    if (_7284)
                    {
                        _16744 = fast::max(0.0, _7300);
                    }
                    else
                    {
                        _16744 = abs(_7300);
                    }
                    if (_16744 <= 0.0)
                    {
                        _17423 = _16590;
                        continue;
                    }
                    float _16746;
                    if (_328._m29[_16589]._m5 > 0.0)
                    {
                        _16746 = mix(1.0, _1735.sample(_1735Smplr, (((_3442._m0.xy + (_328._m41.xy * (_328._m41.z - _3442._m0.z))) - _328._m40.xy) * _328._m40.zw), level(0.0)).x, _328._m29[_16589]._m5 * fast::clamp(1.0 - ((_3442._m0.z - _328._m41.z) * _328._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _16746 = 1.0;
                    }
                    float _16759;
                    if (_16746 > 0.0)
                    {
                        float _16749;
                        do
                        {
                            int _7416 = _328._m29[_16589]._m3 - 1;
                            if (_7416 < 0)
                            {
                                _16749 = 1.0;
                                break;
                            }
                            float4 _7497 = _328._m29[_16589]._m7[_7416] * float4(_3442._m0 + (_7287 * _328._m29[_16589]._m2[_7416 / 4][spvSMod(_7416, 4)]), 1.0);
                            float _7500 = _7497.x * 0.5;
                            float _7501 = _7500 + 0.5;
                            float _7504 = _7497.y * 0.5;
                            float _7505 = 0.5 - _7504;
                            float _7507 = _7497.z;
                            float _7525 = fast::min(fast::min(_7501, _7505), fast::min(0.5 - _7500, _7504 + 0.5)) - ((float2(1.0) / float2(int3(_1850.get_width(), _1850.get_height(), _1850.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_7525, 0.0) || _7525 < 0.0))
                            {
                                _16749 = 1.0;
                                break;
                            }
                            float4 _7452 = float4(_7501, _7505, float(_328._m29[_16589]._m4 + _7416), _7507);
                            float _7454 = _1850.sample_compare(_1850Smplr, _7452.xy, uint(rint(_7452.z)), _7507);
                            float _16748;
                            if (_328._m29[_16589]._m6 > 0.0)
                            {
                                _16748 = mix(1.0, _7454, fast::clamp(_7525 / _328._m29[_16589]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _16748 = _7454;
                            }
                            _16749 = _16748;
                            break;
                        } while(false);
                        _16759 = _16746 * _16749;
                    }
                    else
                    {
                        _16759 = _16746;
                    }
                    float3 _7547 = (_328._m29[_16589]._m1.xyz * _328._m29[_16589]._m1.w) * _328._m13;
                    _17423 = _16590 + ((powr(fast::max(mix(float3(dot(_7547, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7547, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _16744) * _16759);
                }
                _16604 = mix(_16587, _3442._m9, _4090);
                _16603 = mix(_16588, _3442._m10 + _16590, _4090);
                _16602 = _16593 * (1.0 - _4052);
            }
            else
            {
                _16604 = _16587;
                _16603 = _16588;
                _16602 = _16593;
            }
            bool _7577;
            float _16652;
            do
            {
                _7577 = _328._m43.x <= 0.0;
                if (_7577)
                {
                    _16652 = 1.0;
                    break;
                }
                float4 _7587 = _328._m42 * float4(_3442._m0, 1.0);
                float _7589 = _7587.w;
                if (_7589 > 0.0)
                {
                    float2 _7606 = float2(((_7587.x / _7589) * 0.5) + 0.5, 0.5 - ((_7587.y / _7589) * 0.5));
                    bool _7609 = all(_7606 >= float2(0.0));
                    bool _7615;
                    if (_7609)
                    {
                        _7615 = all(_7606 <= float2(1.0));
                    }
                    else
                    {
                        _7615 = _7609;
                    }
                    if (_7615)
                    {
                        float4 _7619 = _1483.sample(_1483Smplr, _7606, level(0.0));
                        if (abs(_7619.y - _7589) < ((0.02999999932944774627685546875 * _7589) + 0.0500000007450580596923828125))
                        {
                            _16652 = _7619.x;
                            break;
                        }
                    }
                }
                float _16651;
                if (gl_FragCoord.z >= 0.89999997615814208984375)
                {
                    _16651 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                }
                else
                {
                    _16651 = gl_FragCoord.z;
                }
                float _7665 = (_328._m9.x * _328._m9.y) / ((_16651 * (_328._m9.y - _328._m9.x)) + _328._m9.x);
                float4 _7674 = _1483.sample(_1483Smplr, (gl_FragCoord.xy / float2(_328._m0.zw)), level(0.0));
                if (abs(_7674.y - _7665) < ((0.02999999932944774627685546875 * _7665) + 0.0500000007450580596923828125))
                {
                    _16652 = _7674.x;
                    break;
                }
                _16652 = 1.0;
                break;
            } while(false);
            float4 _3582 = out.m_3436;
            float3 _7711 = powr(fast::max((powr(fast::max(_3582.xyz, float3(0.0)), float3(2.2000000476837158203125)) * (((_16604 * (1.0 - (in.m_3378 * _328._m16))) * _16652) + _16603)) + _16602, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3436.x = _7711.x;
            out.m_3436.y = _7711.y;
            out.m_3436.z = _7711.z;
            float4 _3595 = out.m_3436;
            float _7719 = _328._m6.w * _328._m34;
            float3 _7793 = transpose(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz)) * _328._m2[3].xyz;
            float3 _7794 = -_7793;
            float _7746 = _7794.z;
            float _7750 = fast::min(_7746, _3442._m0.z);
            float _7754 = fast::max(_7746, _3442._m0.z);
            float _7757 = _7754 - _7750;
            float _16733;
            if (_7757 > 1.0)
            {
                _16733 = ((fast::min(_7754, _328._m35) - fast::min(_7750, _328._m35)) + (_328._m37 * (exp((-fast::max(fast::max(_7750, _328._m35) - _328._m35, 0.0)) / _328._m37) - exp((-fast::max(fast::max(_7754, _328._m35) - _328._m35, 0.0)) / _328._m37)))) / _7757;
            }
            else
            {
                _16733 = exp((-fast::max((0.5 * (_7750 + _7754)) - _328._m35, 0.0)) / _328._m37);
            }
            float3 _3608 = mix(_3595.xyz, _328._m6.xyz, float3(_7719 * smoothstep(_328._m7.x, fast::max(_328._m7.y, _328._m7.x + 1.0), _3452 * mix(_16733, 1.0, _328._m36))));
            out.m_3436.x = _3608.x;
            out.m_3436.y = _3608.y;
            out.m_3436.z = _3608.z;
            if (_328._m43.z > 0.0)
            {
                float _16735;
                do
                {
                    if (_7577)
                    {
                        _16735 = 1.0;
                        break;
                    }
                    float4 _7889 = _328._m42 * float4(_3442._m0, 1.0);
                    float _7891 = _7889.w;
                    if (_7891 > 0.0)
                    {
                        float2 _7908 = float2(((_7889.x / _7891) * 0.5) + 0.5, 0.5 - ((_7889.y / _7891) * 0.5));
                        bool _7911 = all(_7908 >= float2(0.0));
                        bool _7917;
                        if (_7911)
                        {
                            _7917 = all(_7908 <= float2(1.0));
                        }
                        else
                        {
                            _7917 = _7911;
                        }
                        if (_7917)
                        {
                            float4 _7921 = _1483.sample(_1483Smplr, _7908, level(0.0));
                            if (abs(_7921.y - _7891) < ((0.02999999932944774627685546875 * _7891) + 0.0500000007450580596923828125))
                            {
                                _16735 = _7921.x;
                                break;
                            }
                        }
                    }
                    float _16734;
                    if (gl_FragCoord.z >= 0.89999997615814208984375)
                    {
                        _16734 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                    }
                    else
                    {
                        _16734 = gl_FragCoord.z;
                    }
                    float _7967 = (_328._m9.x * _328._m9.y) / ((_16734 * (_328._m9.y - _328._m9.x)) + _328._m9.x);
                    float4 _7976 = _1483.sample(_1483Smplr, (gl_FragCoord.xy / float2(_328._m0.zw)), level(0.0));
                    if (abs(_7976.y - _7967) < ((0.02999999932944774627685546875 * _7967) + 0.0500000007450580596923828125))
                    {
                        _16735 = _7976.x;
                        break;
                    }
                    _16735 = 1.0;
                    break;
                } while(false);
                out.m_3436.x = _16735;
                out.m_3436.y = _16735;
                out.m_3436.z = _16735;
            }
            float _16740;
            do
            {
                if (_328._m6.w <= 0.0)
                {
                    _16740 = 0.0;
                    break;
                }
                float _16736;
                do
                {
                    if (_328._m28.y <= 0.0)
                    {
                        _16736 = 0.0;
                        break;
                    }
                    _16736 = smoothstep(_328._m28.x, fast::max(_328._m28.y, _328._m28.x + 1.0), distance(_7794, _3442._m0));
                    break;
                } while(false);
                float _16739;
                do
                {
                    if (_328._m7.w <= 0.0)
                    {
                        _16739 = 0.0;
                        break;
                    }
                    float _16738;
                    _16738 = 0.0;
                    for (int _16737 = 0; _16737 < 16; )
                    {
                        float2 _8091 = mix(_7794.xy, _3442._m0.xy, float2((float(_16737) + 0.5) * 0.0625));
                        float2 _8102 = fast::min(_8091 - _328._m8.xy, _328._m8.zw - _8091);
                        _16738 += (1.0 - smoothstep(0.0, _328._m7.w, fast::min(_8102.x, _8102.y)));
                        _16737++;
                        continue;
                    }
                    _16739 = 1.0 - exp(-(((_16738 * 0.375) * distance(_7794.xy, _3442._m0.xy)) / _328._m7.w));
                    break;
                } while(false);
                _16740 = _328._m6.w * fast::max(_16736, _16739);
                break;
            } while(false);
            if (_16740 > 0.0)
            {
                float4 _3640 = out.m_3436;
                float3 _8142 = fast::normalize(_3442._m0 + _7793);
                float4 _8176 = _901.sample(_901Smplr, float3(-_8142.x, _8142.yz));
                float _8199 = fast::max(dot(_8142, _328._m31.xyz), 0.0);
                float _8203 = 1.0 - abs(_8142.z);
                float _16742;
                do
                {
                    if (_328._m7.z <= 0.0)
                    {
                        _16742 = 0.0;
                        break;
                    }
                    float3 _8258 = fast::normalize(_8142);
                    float _8260 = _8258.z;
                    float _16741;
                    if (_8260 > 0.0)
                    {
                        _16741 = fast::clamp((fast::max(_328._m35 - _7746, 0.0) + (_328._m37 * exp((-fast::max(fast::max(_7746, _328._m35) - _328._m35, 0.0)) / _328._m37))) / (_8260 * _328._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _16741 = 1.0;
                    }
                    _16742 = (_7719 * (1.0 - smoothstep(0.0, _328._m7.z, _8260))) * mix(_16741, 1.0, _328._m36);
                    break;
                } while(false);
                float3 _3648 = mix(_3640.xyz, mix((_8176.xyz * _328._m30.xyz) + (_328._m33.xyz * ((((((_8199 * _8199) * _8199) * _8199) * _8203) * _8203) + (0.5 * powr(_8199, 64.0)))), _328._m6.xyz, float3(fast::max(_16742, _328._m6.w * _328._m30.w))), float3(_16740));
                out.m_3436.x = _3648.x;
                out.m_3436.y = _3648.y;
                out.m_3436.z = _3648.z;
            }
        }
        else
        {
            float4 _15583;
            if ((_1003._m14 & 33554432) == 33554432)
            {
                float3 _8390 = transpose(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz)) * _328._m2[3].xyz;
                float3 _8391 = -_8390;
                float3 _8346 = fast::normalize(_3442._m0 + _8390);
                float3 _8351 = faceforward(fast::normalize(_3442._m1), _8346, _3442._m1);
                float _8356 = fast::clamp(1.0 + dot(_8351, _8346), 0.0, 1.0);
                float3 _8359 = reflect(_8346, _8351);
                float4 _8407 = _901.sample(_901Smplr, float3(-_8359.x, _8359.yz));
                float _8430 = fast::max(dot(_8359, _328._m31.xyz), 0.0);
                float _8434 = 1.0 - abs(_8359.z);
                float _15582;
                do
                {
                    if (_328._m7.z <= 0.0)
                    {
                        _15582 = 0.0;
                        break;
                    }
                    float3 _8489 = fast::normalize(_8359);
                    float _8491 = _8489.z;
                    float _15581;
                    if (_8491 > 0.0)
                    {
                        float _8495 = _8391.z;
                        _15581 = fast::clamp((fast::max(_328._m35 - _8495, 0.0) + (_328._m37 * exp((-fast::max(fast::max(_8495, _328._m35) - _328._m35, 0.0)) / _328._m37))) / (_8491 * _328._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _15581 = 1.0;
                    }
                    _15582 = ((_328._m6.w * _328._m34) * (1.0 - smoothstep(0.0, _328._m7.z, _8491))) * mix(_15581, 1.0, _328._m36);
                    break;
                } while(false);
                float3 _8418 = mix((_8407.xyz * _328._m30.xyz) + (_328._m33.xyz * ((((((_8430 * _8430) * _8430) * _8430) * _8434) * _8434) + (0.5 * powr(_8430, 64.0)))), _328._m6.xyz, float3(fast::max(_15582, _328._m6.w * _328._m30.w)));
                _15583 = float4(_8418, mix(0.07999999821186065673828125, 1.0, (((_8356 * _8356) * _8356) * _8356) * _8356)) * _3442._m8;
            }
            else
            {
                float4 _15580;
                do
                {
                    if ((_1003._m14 & 2048) == 2048)
                    {
                        _15580 = mix(_1118.sample(_1118Smplr, _3442._m6), _1122.sample(_1122Smplr, _3442._m6), float4(_1003._m21));
                        break;
                    }
                    _15580 = _1118.sample(_1118Smplr, _3442._m6);
                    break;
                } while(false);
                _15583 = _15580 * _3442._m8;
            }
            float4 _15586;
            if (_328._m26 == 2)
            {
                float3 _15584;
                do
                {
                    int3 _8653 = clamp(int3(floor(((_3442._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                    int _8680 = (((((_8653.z * int(_328._m5._m3.y)) + _8653.y) * int(_328._m5._m3.x)) + _8653.x) * 2) + 1;
                    if (_1326._m0[_8680] < 3)
                    {
                        _15584 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1326._m0[_8680] < 6)
                        {
                            _15584 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1326._m0[_8680] < 9)
                            {
                                _15584 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _15584 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _8602 = _15584 * (0.5 + dot(_15583.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15275 = _15583;
                _15275.x = _8602.x;
                _15275.y = _8602.y;
                _15275.z = _8602.z;
                _15586 = _15275;
            }
            else
            {
                _15586 = _15583;
            }
            out.m_3436 = _15586;
            if ((_1003._m14 & 65536) == 65536)
            {
                float _8725 = fast::clamp((_3452 - _328._m17) * 0.0078125, 0.0, 1.0);
                float3 _15786;
                float3 _15787;
                float3 _15792;
                if (_8725 < 1.0)
                {
                    float4 _15714;
                    float3 _15715;
                    if ((_1003._m14 & 131072) == 131072)
                    {
                        _15715 = fast::normalize(_3442._m3);
                        _15714 = float4(_15586.xyz, powr(1.0 + _1003._m11, 4.0));
                    }
                    else
                    {
                        float3 _8857 = float3(_3442._m6, 1.0);
                        float3 _8868 = float3(_1003._m9, _1003._m9, 1.0);
                        float3 _8892 = float3(_3442._m6, 2.0);
                        float4 _8893 = _978.sample(_978Smplr, _8892.xy, uint(rint(_8892.z)));
                        float2 _8925;
                        _8925.x = _978.calculate_clamped_lod(_978Smplr, _3442._m6);
                        _8925.y = _978.calculate_unclamped_lod(_978Smplr, _3442._m6);
                        float _8947 = powr(1.0 + (_1003._m11 * _8893.w), 4.0);
                        _15715 = fast::normalize(float3x3(_3442._m4, _3442._m5, _3442._m3) * (((_978.sample(_978Smplr, _8857.xy, uint(rint(_8857.z))).xyz * 2.0) - float3(1.0)) * _8868));
                        _15714 = float4(_8893.xyz * _1003._m10, _8947 * fast::min(1.0 / (1.0 + (_8947 * ((1.0 / fast::clamp(length(((_978.sample(_978Smplr, _8857.xy, uint(rint(_8857.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _8868), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_8947 * ((1.0 / fast::clamp(length(((_978.sample(_978Smplr, _8857.xy, uint(rint(_8857.z)), level(fast::max(1.0, _8925.x))).xyz * 2.0) - float3(1.0)) * _8868), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _8999 = powr(fast::max(_15714.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _15290;
                    _15290.x = _8999.x;
                    _15290.y = _8999.y;
                    _15290.z = _8999.z;
                    float _9007 = fract(sin(dot(_3442._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _8737 = sin(_9007);
                    float _8739 = cos(_9007);
                    float3 _9122 = fast::normalize(_3442._m1);
                    float _9143 = 0.5 * _9122.z;
                    float4 _9181 = _1415.sample(_1415Smplr, _3442._m7);
                    float4 _9188 = _1415.sample(_1415Smplr, _3442._m7);
                    float _9153 = fast::max(0.25, _9181.y) * (1.0 - (_9188.x * _328._m16));
                    float3 _15717;
                    _15717 = float3(0.0);
                    for (int _15716 = 0; _15716 < _328._m27; )
                    {
                        float3 _9241 = (_328._m29[_15716]._m1.xyz * _328._m29[_15716]._m1.w) * _328._m13;
                        _15717 += (powr(fast::max(mix(float3(dot(_9241, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9241, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_328._m29[_15716]._m0.z, 0.0));
                        _15716++;
                        continue;
                    }
                    float3 _9176 = (powr(fast::max((powr(float3(2.0) + _901.sample(_901Smplr, _9122, level(6.0)).xyz, float3(2.0)) * float3(_328._m12)) * _9153, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _9143)) + (((_15717 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_9153), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _9143));
                    float3 _15729;
                    float3 _15732;
                    if (_328._m23 == 0)
                    {
                        int3 _9282 = clamp(int3(floor(((_3442._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                        int _9303 = ((((_9282.z * int(_328._m5._m3.y)) + _9282.y) * int(_328._m5._m3.x)) + _9282.x) * 2;
                        int _9309 = _9303 + 1;
                        float3 _15730;
                        float3 _15733;
                        _15733 = float3(0.0);
                        _15730 = float3(0.0);
                        float3 _16433;
                        float3 _16434;
                        for (int _15718 = 0; _15718 < _1326._m0[_9309]; _15733 = _16434, _15730 = _16433, _15718++)
                        {
                            int _9052 = _1326._m0[_9303] + _15718;
                            do
                            {
                                float3 _9346 = _2931._m1[_1343._m0[_9052]]._m0.xyz - _3442._m0;
                                float _9355 = fast::clamp(1.0 - (length(_9346) / _2931._m1[_1343._m0[_9052]]._m0.w), 0.0, 1.0);
                                if (_9355 <= 0.0)
                                {
                                    _16434 = _15733;
                                    _16433 = _15730;
                                    break;
                                }
                                float3 _9369 = fast::normalize(_328._m2 * float4(_9346, 0.0)).xyz;
                                float _9384 = dot(_9369, _15715);
                                float _16281;
                                if ((((_1003._m7 & 112) != int(0u)) || ((_1003._m7 & 8) != int(0u))) || (_1003._m14 != 0))
                                {
                                    _16281 = abs(_9384);
                                }
                                else
                                {
                                    _16281 = fast::max(0.0, _9384);
                                }
                                if ((_9355 * _16281) <= 0.0)
                                {
                                    _16434 = _15733;
                                    _16433 = _15730;
                                    break;
                                }
                                float3 _9456 = (_2931._m1[_1343._m0[_9052]]._m1.xyz * _2931._m1[_1343._m0[_9052]]._m1.w) * _328._m13;
                                float3 _9469 = powr(fast::max(mix(float3(dot(_9456, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9456, float3(_328._m14)) * _9355, float3(0.0)), float3(2.2000000476837158203125));
                                float _16339;
                                do
                                {
                                    if (_2931._m1[_1343._m0[_9052]]._m2.x < 0.0)
                                    {
                                        _16339 = 1.0;
                                        break;
                                    }
                                    float2 _9532 = float2(int2(_2280.get_width(), _2280.get_height()));
                                    float2 _9539 = _2931._m1[_1343._m0[_9052]]._m2 / _9532;
                                    float3 _9549 = _3442._m0 - _2931._m1[_1343._m0[_9052]]._m0.xyz;
                                    float _9561 = ((_2931._m1[_1343._m0[_9052]]._m0.w * 3.0) * (length(_9549) / _2931._m1[_1343._m0[_9052]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _9583 = (_3442._m0 + ((_3442._m1 * _9561) * (1.0 - fast::max(dot(_3442._m1, fast::normalize(-_9549)), 0.0)))) - _2931._m1[_1343._m0[_9052]]._m0.xyz;
                                    float _9589 = length(_9583) / _2931._m1[_1343._m0[_9052]]._m0.w;
                                    float3 _9720 = abs(_9583);
                                    float _9722 = _9720.x;
                                    float _9724 = _9720.y;
                                    bool _9725 = _9722 >= _9724;
                                    bool _9733;
                                    if (_9725)
                                    {
                                        _9733 = _9722 >= _9720.z;
                                    }
                                    else
                                    {
                                        _9733 = _9725;
                                    }
                                    int _16284;
                                    if (_9733)
                                    {
                                        _16284 = (_9583.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _9759 = _9724 >= _9722;
                                        bool _9767;
                                        if (_9759)
                                        {
                                            _9767 = _9724 >= _9720.z;
                                        }
                                        else
                                        {
                                            _9767 = _9759;
                                        }
                                        int _16286;
                                        if (_9767)
                                        {
                                            _16286 = (_9583.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16286 = (_9583.z > 0.0) ? 4 : 5;
                                        }
                                        _16284 = _16286;
                                    }
                                    float3 _16289;
                                    float3 _16294;
                                    if (_16284 == 0)
                                    {
                                        _16294 = float3(0.0, -1.0, 0.0);
                                        _16289 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16290;
                                        float3 _16295;
                                        if (_16284 == 1)
                                        {
                                            _16295 = float3(0.0, -1.0, 0.0);
                                            _16290 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16291;
                                            float3 _16296;
                                            if (_16284 == 2)
                                            {
                                                _16296 = float3(0.0, 0.0, 1.0);
                                                _16291 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _9831 = _16284 == 3;
                                                float3 _16292;
                                                if (_9831)
                                                {
                                                    _16292 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16292 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16284 == 4));
                                                }
                                                _16296 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_9831));
                                                _16291 = _16292;
                                            }
                                            _16295 = _16296;
                                            _16290 = _16291;
                                        }
                                        _16294 = _16295;
                                        _16289 = _16290;
                                    }
                                    float2 _9601 = float2(0.5) / _9532;
                                    float2 _9604 = _9539 + _9601;
                                    float2 _9610 = (_9539 + float2(0.03125)) - _9601;
                                    float _9617 = _9355 * fast::clamp(1.0 - (_3452 * 0.00048828125), 0.0, 1.0);
                                    int _16299;
                                    if (_9617 > 0.300000011920928955078125)
                                    {
                                        _16299 = 1;
                                    }
                                    else
                                    {
                                        _16299 = (_9617 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _9630 = max(1, (_328._m18 / _16299));
                                    float _16301;
                                    _16301 = 0.0;
                                    float _9704;
                                    for (int _16300 = 0; _16300 < _9630; _16301 = _9704, _16300++)
                                    {
                                        float3 _9676 = _9583 + (((_16289 * ((_8739 * _2547[_16300].x) - (_8737 * _2547[_16300].y))) - (_16294 * ((_8737 * _2547[_16300].x) + (_8739 * _2547[_16300].y)))) * _9561);
                                        float3 _9848 = abs(_9676);
                                        float _9850 = _9848.x;
                                        float _9852 = _9848.y;
                                        bool _9853 = _9850 >= _9852;
                                        bool _9861;
                                        if (_9853)
                                        {
                                            _9861 = _9850 >= _9848.z;
                                        }
                                        else
                                        {
                                            _9861 = _9853;
                                        }
                                        float _16302;
                                        float _16307;
                                        float _16312;
                                        int _16317;
                                        if (_9861)
                                        {
                                            bool _9867 = _9676.x > 0.0;
                                            float _16303;
                                            if (_9867)
                                            {
                                                _16303 = -_9676.z;
                                            }
                                            else
                                            {
                                                _16303 = _9676.z;
                                            }
                                            _16317 = _9867 ? 0 : 1;
                                            _16312 = _9850;
                                            _16307 = -_9676.y;
                                            _16302 = _16303;
                                        }
                                        else
                                        {
                                            bool _9887 = _9852 >= _9850;
                                            bool _9895;
                                            if (_9887)
                                            {
                                                _9895 = _9852 >= _9848.z;
                                            }
                                            else
                                            {
                                                _9895 = _9887;
                                            }
                                            float _16304;
                                            float _16309;
                                            float _16314;
                                            int _16319;
                                            if (_9895)
                                            {
                                                bool _9901 = _9676.y > 0.0;
                                                float _16310;
                                                if (_9901)
                                                {
                                                    _16310 = _9676.z;
                                                }
                                                else
                                                {
                                                    _16310 = -_9676.z;
                                                }
                                                _16319 = _9901 ? 2 : 3;
                                                _16314 = _9852;
                                                _16309 = _16310;
                                                _16304 = _9676.x;
                                            }
                                            else
                                            {
                                                bool _9919 = _9676.z > 0.0;
                                                float _16306;
                                                if (_9919)
                                                {
                                                    _16306 = _9676.x;
                                                }
                                                else
                                                {
                                                    _16306 = -_9676.x;
                                                }
                                                _16319 = _9919 ? 4 : 5;
                                                _16314 = _9848.z;
                                                _16309 = -_9676.y;
                                                _16304 = _16306;
                                            }
                                            _16317 = _16319;
                                            _16312 = _16314;
                                            _16307 = _16309;
                                            _16302 = _16304;
                                        }
                                        float2 _9944 = (float2(_16302, _16307) / float2(2.0 * _16312)) + float2(0.5);
                                        _9944.y = 1.0 - _9944.y;
                                        float3 _9700 = float3(fast::clamp(_9539 + (_9944 * float2(0.03125)), _9604, _9610), _9589);
                                        float _16322;
                                        do
                                        {
                                            if (_16317 == 0)
                                            {
                                                _16322 = _2280.sample_compare(_2280Smplr, _9700.xy, _9589);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16317 == 1)
                                                {
                                                    _16322 = _2291.sample_compare(_2291Smplr, _9700.xy, _9589);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16317 == 2)
                                                    {
                                                        _16322 = _2302.sample_compare(_2302Smplr, _9700.xy, _9589);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16317 == 3)
                                                        {
                                                            _16322 = _2313.sample_compare(_2313Smplr, _9700.xy, _9589);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16317 == 4)
                                                            {
                                                                _16322 = _2324.sample_compare(_2324Smplr, _9700.xy, _9589);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16322 = _2331.sample_compare(_2331Smplr, _9700.xy, _9589);
                                                                break;
                                                            }
                                                            break; // unreachable workaround
                                                        }
                                                        break; // unreachable workaround
                                                    }
                                                    break; // unreachable workaround
                                                }
                                                break; // unreachable workaround
                                            }
                                            break; // unreachable workaround
                                        } while(false);
                                        _9704 = _16301 + _16322;
                                    }
                                    _16339 = _16301 / float(_9630);
                                    break;
                                } while(false);
                                if (_16339 <= 0.0)
                                {
                                    _16434 = _15733;
                                    _16433 = _15730;
                                    break;
                                }
                                _16434 = _15733 + ((_9469 * _16281) * _16339);
                                _16433 = _15730 + (((_9469 * _16339) * _15290.xyz) * powr(fast::max(0.0, dot(fast::normalize(_9369 + _3447), _15715)), _15714.w));
                                break;
                            } while(false);
                        }
                        _15732 = _15733;
                        _15729 = _15730;
                    }
                    else
                    {
                        _15732 = float3(0.0);
                        _15729 = float3(0.0);
                    }
                    float3 _15728;
                    float3 _15731;
                    _15731 = _15732;
                    _15728 = _15729;
                    spvUnsafeArray<uint4, 4> _9020;
                    float3 _17243;
                    float3 _17244;
                    for (int _15719 = 0; _15719 < _2961._m0; _15731 = _17244, _15728 = _17243, _15719++)
                    {
                        _9020[0] = _2968._m0[0u];
                        _9020[1] = _2968._m0[1u];
                        _9020[2] = _2968._m0[2u];
                        _9020[3] = _2968._m0[3u];
                        if ((_9020[_15719 >> 7][(_15719 >> 5) & 3] & (1u << uint(_15719 & 31))) != 0u)
                        {
                            float3 _16253;
                            float3 _16254;
                            do
                            {
                                float3 _10070 = _2961._m1[_15719]._m0.xyz - _3442._m0;
                                float _10079 = fast::clamp(1.0 - (length(_10070) / _2961._m1[_15719]._m0.w), 0.0, 1.0);
                                if (_10079 <= 0.0)
                                {
                                    _16254 = _15731;
                                    _16253 = _15728;
                                    break;
                                }
                                float3 _10093 = fast::normalize(_328._m2 * float4(_10070, 0.0)).xyz;
                                float _10108 = dot(_10093, _15715);
                                float _16101;
                                if ((((_1003._m7 & 112) != int(0u)) || ((_1003._m7 & 8) != int(0u))) || (_1003._m14 != 0))
                                {
                                    _16101 = abs(_10108);
                                }
                                else
                                {
                                    _16101 = fast::max(0.0, _10108);
                                }
                                if ((_10079 * _16101) <= 0.0)
                                {
                                    _16254 = _15731;
                                    _16253 = _15728;
                                    break;
                                }
                                float3 _10180 = (_2961._m1[_15719]._m1.xyz * _2961._m1[_15719]._m1.w) * _328._m13;
                                float3 _10193 = powr(fast::max(mix(float3(dot(_10180, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10180, float3(_328._m14)) * _10079, float3(0.0)), float3(2.2000000476837158203125));
                                float _16159;
                                do
                                {
                                    if (_2961._m1[_15719]._m2.x < 0.0)
                                    {
                                        _16159 = 1.0;
                                        break;
                                    }
                                    float2 _10256 = float2(int2(_2280.get_width(), _2280.get_height()));
                                    float2 _10263 = _2961._m1[_15719]._m2 / _10256;
                                    float3 _10273 = _3442._m0 - _2961._m1[_15719]._m0.xyz;
                                    float _10285 = ((_2961._m1[_15719]._m0.w * 3.0) * (length(_10273) / _2961._m1[_15719]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10307 = (_3442._m0 + ((_3442._m1 * _10285) * (1.0 - fast::max(dot(_3442._m1, fast::normalize(-_10273)), 0.0)))) - _2961._m1[_15719]._m0.xyz;
                                    float _10313 = length(_10307) / _2961._m1[_15719]._m0.w;
                                    float3 _10444 = abs(_10307);
                                    float _10446 = _10444.x;
                                    float _10448 = _10444.y;
                                    bool _10449 = _10446 >= _10448;
                                    bool _10457;
                                    if (_10449)
                                    {
                                        _10457 = _10446 >= _10444.z;
                                    }
                                    else
                                    {
                                        _10457 = _10449;
                                    }
                                    int _16104;
                                    if (_10457)
                                    {
                                        _16104 = (_10307.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10483 = _10448 >= _10446;
                                        bool _10491;
                                        if (_10483)
                                        {
                                            _10491 = _10448 >= _10444.z;
                                        }
                                        else
                                        {
                                            _10491 = _10483;
                                        }
                                        int _16106;
                                        if (_10491)
                                        {
                                            _16106 = (_10307.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16106 = (_10307.z > 0.0) ? 4 : 5;
                                        }
                                        _16104 = _16106;
                                    }
                                    float3 _16109;
                                    float3 _16114;
                                    if (_16104 == 0)
                                    {
                                        _16114 = float3(0.0, -1.0, 0.0);
                                        _16109 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16110;
                                        float3 _16115;
                                        if (_16104 == 1)
                                        {
                                            _16115 = float3(0.0, -1.0, 0.0);
                                            _16110 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16111;
                                            float3 _16116;
                                            if (_16104 == 2)
                                            {
                                                _16116 = float3(0.0, 0.0, 1.0);
                                                _16111 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10555 = _16104 == 3;
                                                float3 _16112;
                                                if (_10555)
                                                {
                                                    _16112 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16112 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16104 == 4));
                                                }
                                                _16116 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10555));
                                                _16111 = _16112;
                                            }
                                            _16115 = _16116;
                                            _16110 = _16111;
                                        }
                                        _16114 = _16115;
                                        _16109 = _16110;
                                    }
                                    float2 _10325 = float2(0.5) / _10256;
                                    float2 _10328 = _10263 + _10325;
                                    float2 _10334 = (_10263 + float2(0.03125)) - _10325;
                                    float _10341 = _10079 * fast::clamp(1.0 - (_3452 * 0.00048828125), 0.0, 1.0);
                                    int _16119;
                                    if (_10341 > 0.300000011920928955078125)
                                    {
                                        _16119 = 1;
                                    }
                                    else
                                    {
                                        _16119 = (_10341 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10354 = max(1, (_328._m18 / _16119));
                                    float _16121;
                                    _16121 = 0.0;
                                    float _10428;
                                    for (int _16120 = 0; _16120 < _10354; _16121 = _10428, _16120++)
                                    {
                                        float3 _10400 = _10307 + (((_16109 * ((_8739 * _2547[_16120].x) - (_8737 * _2547[_16120].y))) - (_16114 * ((_8737 * _2547[_16120].x) + (_8739 * _2547[_16120].y)))) * _10285);
                                        float3 _10572 = abs(_10400);
                                        float _10574 = _10572.x;
                                        float _10576 = _10572.y;
                                        bool _10577 = _10574 >= _10576;
                                        bool _10585;
                                        if (_10577)
                                        {
                                            _10585 = _10574 >= _10572.z;
                                        }
                                        else
                                        {
                                            _10585 = _10577;
                                        }
                                        float _16122;
                                        float _16127;
                                        float _16132;
                                        int _16137;
                                        if (_10585)
                                        {
                                            bool _10591 = _10400.x > 0.0;
                                            float _16123;
                                            if (_10591)
                                            {
                                                _16123 = -_10400.z;
                                            }
                                            else
                                            {
                                                _16123 = _10400.z;
                                            }
                                            _16137 = _10591 ? 0 : 1;
                                            _16132 = _10574;
                                            _16127 = -_10400.y;
                                            _16122 = _16123;
                                        }
                                        else
                                        {
                                            bool _10611 = _10576 >= _10574;
                                            bool _10619;
                                            if (_10611)
                                            {
                                                _10619 = _10576 >= _10572.z;
                                            }
                                            else
                                            {
                                                _10619 = _10611;
                                            }
                                            float _16124;
                                            float _16129;
                                            float _16134;
                                            int _16139;
                                            if (_10619)
                                            {
                                                bool _10625 = _10400.y > 0.0;
                                                float _16130;
                                                if (_10625)
                                                {
                                                    _16130 = _10400.z;
                                                }
                                                else
                                                {
                                                    _16130 = -_10400.z;
                                                }
                                                _16139 = _10625 ? 2 : 3;
                                                _16134 = _10576;
                                                _16129 = _16130;
                                                _16124 = _10400.x;
                                            }
                                            else
                                            {
                                                bool _10643 = _10400.z > 0.0;
                                                float _16126;
                                                if (_10643)
                                                {
                                                    _16126 = _10400.x;
                                                }
                                                else
                                                {
                                                    _16126 = -_10400.x;
                                                }
                                                _16139 = _10643 ? 4 : 5;
                                                _16134 = _10572.z;
                                                _16129 = -_10400.y;
                                                _16124 = _16126;
                                            }
                                            _16137 = _16139;
                                            _16132 = _16134;
                                            _16127 = _16129;
                                            _16122 = _16124;
                                        }
                                        float2 _10668 = (float2(_16122, _16127) / float2(2.0 * _16132)) + float2(0.5);
                                        _10668.y = 1.0 - _10668.y;
                                        float3 _10424 = float3(fast::clamp(_10263 + (_10668 * float2(0.03125)), _10328, _10334), _10313);
                                        float _16142;
                                        do
                                        {
                                            if (_16137 == 0)
                                            {
                                                _16142 = _2280.sample_compare(_2280Smplr, _10424.xy, _10313);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16137 == 1)
                                                {
                                                    _16142 = _2291.sample_compare(_2291Smplr, _10424.xy, _10313);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16137 == 2)
                                                    {
                                                        _16142 = _2302.sample_compare(_2302Smplr, _10424.xy, _10313);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16137 == 3)
                                                        {
                                                            _16142 = _2313.sample_compare(_2313Smplr, _10424.xy, _10313);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16137 == 4)
                                                            {
                                                                _16142 = _2324.sample_compare(_2324Smplr, _10424.xy, _10313);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16142 = _2331.sample_compare(_2331Smplr, _10424.xy, _10313);
                                                                break;
                                                            }
                                                            break; // unreachable workaround
                                                        }
                                                        break; // unreachable workaround
                                                    }
                                                    break; // unreachable workaround
                                                }
                                                break; // unreachable workaround
                                            }
                                            break; // unreachable workaround
                                        } while(false);
                                        _10428 = _16121 + _16142;
                                    }
                                    _16159 = _16121 / float(_10354);
                                    break;
                                } while(false);
                                if (_16159 <= 0.0)
                                {
                                    _16254 = _15731;
                                    _16253 = _15728;
                                    break;
                                }
                                _16254 = _15731 + ((_10193 * _16101) * _16159);
                                _16253 = _15728 + (((_10193 * _16159) * _15290.xyz) * powr(fast::max(0.0, dot(fast::normalize(_10093 + _3447), _15715)), _15714.w));
                                break;
                            } while(false);
                            _17244 = _16254;
                            _17243 = _16253;
                        }
                        else
                        {
                            _17244 = _15731;
                            _17243 = _15728;
                        }
                    }
                    float3 _15782;
                    do
                    {
                        float4 _10844 = _1400.sample(_1400Smplr, _3442._m7);
                        float3 _10852 = ((_10844.xyz * 2.0) - float3(1.0)) * _328._m15;
                        float _10770 = length(_10852);
                        if (_10770 == 0.0)
                        {
                            _15782 = _15731;
                            break;
                        }
                        float _10796 = _10770 * ((dot(_3442._m3, fast::normalize(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz) * _10852)) < (-0.25)) ? 0.25 : 1.0);
                        if (_10796 == 0.0)
                        {
                            _15782 = _15731;
                            break;
                        }
                        float3 _10812 = (_3442._m0 * 0.0500000007450580596923828125) + float3(float(_328._m11) * 0.0005000000237487256526947021484375);
                        float3 _10867 = floor(_10812);
                        float3 _10870 = _10812 - _10867;
                        float3 _10878 = (_10870 * _10870) * (float3(3.0) - (_10870 * 2.0));
                        float3 _10952 = fract(_10867 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10961 = _10952 + float3(dot(_10952, _10952.yxz + float3(19.1900005340576171875)));
                        float _10963 = _10961.x;
                        float _10965 = _10961.y;
                        float _10968 = _10961.z;
                        float3 _10995 = fract((_10867 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11004 = _10995 + float3(dot(_10995, _10995.yxz + float3(19.1900005340576171875)));
                        float _11006 = _11004.x;
                        float _11008 = _11004.y;
                        float _11011 = _11004.z;
                        float _10892 = _10878.x;
                        float3 _11038 = fract((_10867 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11047 = _11038 + float3(dot(_11038, _11038.yxz + float3(19.1900005340576171875)));
                        float _11049 = _11047.x;
                        float _11051 = _11047.y;
                        float _11054 = _11047.z;
                        float3 _11081 = fract((_10867 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11090 = _11081 + float3(dot(_11081, _11081.yxz + float3(19.1900005340576171875)));
                        float _11092 = _11090.x;
                        float _11094 = _11090.y;
                        float _11097 = _11090.z;
                        float _10910 = _10878.z;
                        float3 _11124 = fract((_10867 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11133 = _11124 + float3(dot(_11124, _11124.yxz + float3(19.1900005340576171875)));
                        float _11135 = _11133.x;
                        float _11137 = _11133.y;
                        float _11140 = _11133.z;
                        float3 _11167 = fract((_10867 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11176 = _11167 + float3(dot(_11167, _11167.yxz + float3(19.1900005340576171875)));
                        float _11178 = _11176.x;
                        float _11180 = _11176.y;
                        float _11183 = _11176.z;
                        float3 _11210 = fract((_10867 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11219 = _11210 + float3(dot(_11210, _11210.yxz + float3(19.1900005340576171875)));
                        float _11221 = _11219.x;
                        float _11223 = _11219.y;
                        float _11226 = _11219.z;
                        float3 _11253 = fract((_10867 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11262 = _11253 + float3(dot(_11253, _11253.yxz + float3(19.1900005340576171875)));
                        float _11264 = _11262.x;
                        float _11266 = _11262.y;
                        float _11269 = _11262.z;
                        float _10947 = mix(mix(mix(dot(_10870, float3(-1.0) + (fract(float3((_10963 + _10965) * _10968, (_10963 + _10968) * _10965, (_10965 + _10968) * _10963)) * 2.0)), dot(_10870 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_11006 + _11008) * _11011, (_11006 + _11011) * _11008, (_11008 + _11011) * _11006)) * 2.0)), _10892), mix(dot(_10870 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11049 + _11051) * _11054, (_11049 + _11054) * _11051, (_11051 + _11054) * _11049)) * 2.0)), dot(_10870 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11092 + _11094) * _11097, (_11092 + _11097) * _11094, (_11094 + _11097) * _11092)) * 2.0)), _10892), _10910), mix(mix(dot(_10870 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11135 + _11137) * _11140, (_11135 + _11140) * _11137, (_11137 + _11140) * _11135)) * 2.0)), dot(_10870 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11178 + _11180) * _11183, (_11178 + _11183) * _11180, (_11180 + _11183) * _11178)) * 2.0)), _10892), mix(dot(_10870 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_11221 + _11223) * _11226, (_11221 + _11226) * _11223, (_11223 + _11226) * _11221)) * 2.0)), dot(_10870 - float3(1.0), float3(-1.0) + (fract(float3((_11264 + _11266) * _11269, (_11264 + _11269) * _11266, (_11266 + _11269) * _11264)) * 2.0)), _10892), _10910), _10878.y);
                        _15782 = _15731 + fast::max(float3(0.0), ((_9176 + _15731) * _10796) * fast::clamp(powr(1.019999980926513671875 - abs(_10947), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _11314 = (_1003._m7 & 112) != int(0u);
                    bool _11318 = (_1003._m7 & 8) != int(0u);
                    bool _11321 = _1003._m14 != 0;
                    float3 _15784;
                    float3 _15785;
                    _15785 = _15782;
                    _15784 = _15728;
                    float3 _17257;
                    float3 _17258;
                    float _17403;
                    float _16014;
                    for (int _15783 = 0; _15783 < _328._m27; _16014 = _17403, _15785 = _17258, _15784 = _17257, _15783++)
                    {
                        float3 _11341 = fast::normalize(_328._m2 * float4(_328._m29[_15783]._m0.xyz, 0.0)).xyz;
                        float _11345 = dot(_11341, _15715);
                        float _15982;
                        if ((_11314 || _11318) || _11321)
                        {
                            _15982 = abs(_11345);
                        }
                        else
                        {
                            _15982 = fast::max(0.0, _11345);
                        }
                        if (_15982 <= 0.0)
                        {
                            _17403 = _16014;
                            _17258 = _15785;
                            _17257 = _15784;
                            continue;
                        }
                        float _16030;
                        if (_328._m29[_15783]._m5 > 0.0)
                        {
                            float _11460 = mix(1.0, _1735.sample(_1735Smplr, (((_3442._m0.xy + (_328._m41.xy * (_328._m41.z - _3442._m0.z))) - _328._m40.xy) * _328._m40.zw), level(0.0)).x, _328._m29[_15783]._m5 * fast::clamp(1.0 - ((_3442._m0.z - _328._m41.z) * _328._m41.w), 0.0, 1.0));
                            if (_11460 <= 0.0)
                            {
                                _17403 = _16014;
                                _17258 = _15785;
                                _17257 = _15784;
                                continue;
                            }
                            _16030 = _11460;
                        }
                        else
                        {
                            _16030 = 1.0;
                        }
                        float _16009;
                        do
                        {
                            if (_328._m29[_15783]._m3 == 0)
                            {
                                _16009 = 1.0;
                                break;
                            }
                            float2 _11512 = float2(1.0) / float2(int3(_1850.get_width(), _1850.get_height(), _1850.get_array_size()).xy);
                            bool _16001;
                            float _16010;
                            int _15985 = 0;
                            for (;;)
                            {
                                if (_15985 < _328._m29[_15783]._m3)
                                {
                                    int _11595 = _15985 / 4;
                                    int _11597 = spvSMod(_15985, 4);
                                    float4 _11613 = _328._m29[_15783]._m7[_15985] * float4(_3442._m0 + (_9122 * _328._m29[_15783]._m2[_11595][_11597]), 1.0);
                                    float _11616 = _11613.x * 0.5;
                                    float _11617 = _11616 + 0.5;
                                    float _11620 = _11613.y * 0.5;
                                    float _11621 = 0.5 - _11620;
                                    float _11623 = _11613.z;
                                    float3 _11624 = float3(_11617, _11621, _11623);
                                    float _11640 = _11512.x * 2.0;
                                    float _11641 = fast::min(fast::min(_11617, _11621), fast::min(0.5 - _11616, _11620 + 0.5)) - _11640;
                                    if ((isunordered(_11641, 0.0) || _11641 < 0.0))
                                    {
                                        _15985++;
                                        continue;
                                    }
                                    float _11689 = float(_328._m29[_15783]._m4 + _15985);
                                    int _15986;
                                    float _15987;
                                    _15987 = 0.0;
                                    _15986 = -1;
                                    float _16008;
                                    for (; _15986 <= 1; _15987 = _16008, _15986++)
                                    {
                                        _16008 = _15987;
                                        for (int _16006 = -1; _16006 <= 1; )
                                        {
                                            float4 _11716 = float4(_11624.xy + (float2(float(_15986), float(_16006)) * _11512), _11689, _11623);
                                            _16008 += _1850.sample_compare(_1850Smplr, _11716.xy, uint(rint(_11716.z)), _11623);
                                            _16006++;
                                            continue;
                                        }
                                    }
                                    float _11730 = _15987 * 0.111111111938953399658203125;
                                    int _11661 = _15985 + 1;
                                    bool _11667 = _328._m29[_15783]._m6 > 0.0;
                                    float _15988;
                                    if ((_11661 == _328._m29[_15783]._m3) && _11667)
                                    {
                                        _15988 = mix(1.0, _11730, fast::clamp(_11641 / _328._m29[_15783]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _15988 = _11730;
                                    }
                                    float _11537 = _11641 * 10.0;
                                    bool _11539 = _11537 < 1.0;
                                    bool _11546;
                                    if (_11539)
                                    {
                                        _11546 = _11661 < _328._m29[_15783]._m3;
                                    }
                                    else
                                    {
                                        _11546 = _11539;
                                    }
                                    float _15998;
                                    if (_11546)
                                    {
                                        float4 _11755 = _328._m29[_15783]._m7[_11661] * float4(_3442._m0 + (_9122 * _328._m29[_15783]._m2[_11661 / 4][spvSMod(_11661, 4)]), 1.0);
                                        float _11758 = _11755.x * 0.5;
                                        float _11759 = _11758 + 0.5;
                                        float _11762 = _11755.y * 0.5;
                                        float _11763 = 0.5 - _11762;
                                        float _11765 = _11755.z;
                                        float3 _11766 = float3(_11759, _11763, _11765);
                                        float _11783 = fast::min(fast::min(_11759, _11763), fast::min(0.5 - _11758, _11762 + 0.5)) - _11640;
                                        float _15999;
                                        if (_11783 >= 0.0)
                                        {
                                            float _11831 = float(_328._m29[_15783]._m4 + _11661);
                                            int _15993;
                                            float _15994;
                                            _15994 = 0.0;
                                            _15993 = -1;
                                            float _16005;
                                            for (; _15993 <= 1; _15994 = _16005, _15993++)
                                            {
                                                _16005 = _15994;
                                                for (int _16003 = -1; _16003 <= 1; )
                                                {
                                                    float4 _11858 = float4(_11766.xy + (float2(float(_15993), float(_16003)) * _11512), _11831, _11765);
                                                    _16005 += _1850.sample_compare(_1850Smplr, _11858.xy, uint(rint(_11858.z)), _11765);
                                                    _16003++;
                                                    continue;
                                                }
                                            }
                                            float _11872 = _15994 * 0.111111111938953399658203125;
                                            float _15995;
                                            if (((_15985 + 2) == _328._m29[_15783]._m3) && _11667)
                                            {
                                                _15995 = mix(1.0, _11872, fast::clamp(_11783 / _328._m29[_15783]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _15995 = _11872;
                                            }
                                            _15999 = mix(_15995, _15988, _11537);
                                        }
                                        else
                                        {
                                            float _16000;
                                            if (_11667)
                                            {
                                                _16000 = mix(1.0, _15988, _11537);
                                            }
                                            else
                                            {
                                                _16000 = _15988;
                                            }
                                            _15999 = _16000;
                                        }
                                        _15998 = _15999;
                                    }
                                    else
                                    {
                                        _15998 = _15988;
                                    }
                                    _16010 = _15998;
                                    _16001 = true;
                                    break;
                                }
                                else
                                {
                                    _16010 = _16014;
                                    _16001 = false;
                                    break;
                                }
                            }
                            if (_16001)
                            {
                                _16009 = _16010;
                                break;
                            }
                            _16009 = 1.0;
                            break;
                        } while(false);
                        float _11387 = _16030 * _16009;
                        if (_11387 <= 0.0)
                        {
                            _17403 = _16009;
                            _17258 = _15785;
                            _17257 = _15784;
                            continue;
                        }
                        float3 _11892 = (_328._m29[_15783]._m1.xyz * _328._m29[_15783]._m1.w) * _328._m13;
                        float3 _11905 = powr(fast::max(mix(float3(dot(_11892, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11892, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        _17403 = _16009;
                        _17258 = _15785 + ((_11905 * _15982) * _11387);
                        _17257 = _15784 + (((_11905 * _11387) * _15290.xyz) * powr(fast::max(0.0, dot(fast::normalize(_11341 + _3447), _15715)), _15714.w));
                    }
                    _15792 = _15784;
                    _15787 = _15785;
                    _15786 = _9176;
                }
                else
                {
                    _15792 = float3(0.0);
                    _15787 = float3(0.0);
                    _15786 = float3(0.0);
                }
                float3 _15801;
                float3 _15802;
                float3 _15803;
                if (_8725 > 0.0)
                {
                    float3 _8763 = float3(_8725);
                    bool _11957;
                    if (_3462)
                    {
                        _11957 = (_1003._m7 & 120) == 0;
                    }
                    else
                    {
                        _11957 = _3462;
                    }
                    float3 _11960 = fast::normalize(_3442._m1);
                    float3 _15789;
                    _15789 = float3(0.0);
                    float3 _17259;
                    for (int _15788 = 0; _15788 < _328._m27; _15789 = _17259, _15788++)
                    {
                        float _11973 = dot(_328._m29[_15788]._m0.xyz, _11960);
                        float _15960;
                        if (_11957)
                        {
                            _15960 = fast::max(0.0, _11973);
                        }
                        else
                        {
                            _15960 = abs(_11973);
                        }
                        if (_15960 <= 0.0)
                        {
                            _17259 = _15789;
                            continue;
                        }
                        float _15962;
                        if (_328._m29[_15788]._m5 > 0.0)
                        {
                            _15962 = mix(1.0, _1735.sample(_1735Smplr, (((_3442._m0.xy + (_328._m41.xy * (_328._m41.z - _3442._m0.z))) - _328._m40.xy) * _328._m40.zw), level(0.0)).x, _328._m29[_15788]._m5 * fast::clamp(1.0 - ((_3442._m0.z - _328._m41.z) * _328._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _15962 = 1.0;
                        }
                        float _15975;
                        if (_15962 > 0.0)
                        {
                            float _15965;
                            do
                            {
                                int _12089 = _328._m29[_15788]._m3 - 1;
                                if (_12089 < 0)
                                {
                                    _15965 = 1.0;
                                    break;
                                }
                                float4 _12170 = _328._m29[_15788]._m7[_12089] * float4(_3442._m0 + (_11960 * _328._m29[_15788]._m2[_12089 / 4][spvSMod(_12089, 4)]), 1.0);
                                float _12173 = _12170.x * 0.5;
                                float _12174 = _12173 + 0.5;
                                float _12177 = _12170.y * 0.5;
                                float _12178 = 0.5 - _12177;
                                float _12180 = _12170.z;
                                float _12198 = fast::min(fast::min(_12174, _12178), fast::min(0.5 - _12173, _12177 + 0.5)) - ((float2(1.0) / float2(int3(_1850.get_width(), _1850.get_height(), _1850.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_12198, 0.0) || _12198 < 0.0))
                                {
                                    _15965 = 1.0;
                                    break;
                                }
                                float4 _12125 = float4(_12174, _12178, float(_328._m29[_15788]._m4 + _12089), _12180);
                                float _12127 = _1850.sample_compare(_1850Smplr, _12125.xy, uint(rint(_12125.z)), _12180);
                                float _15964;
                                if (_328._m29[_15788]._m6 > 0.0)
                                {
                                    _15964 = mix(1.0, _12127, fast::clamp(_12198 / _328._m29[_15788]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _15964 = _12127;
                                }
                                _15965 = _15964;
                                break;
                            } while(false);
                            _15975 = _15962 * _15965;
                        }
                        else
                        {
                            _15975 = _15962;
                        }
                        float3 _12220 = (_328._m29[_15788]._m1.xyz * _328._m29[_15788]._m1.w) * _328._m13;
                        _17259 = _15789 + ((powr(fast::max(mix(float3(dot(_12220, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12220, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _15960) * _15975);
                    }
                    _15803 = mix(_15786, _3442._m9, _8763);
                    _15802 = mix(_15787, _3442._m10 + _15789, _8763);
                    _15801 = _15792 * (1.0 - _8725);
                }
                else
                {
                    _15803 = _15786;
                    _15802 = _15787;
                    _15801 = _15792;
                }
                float _15851;
                do
                {
                    if (_328._m43.x <= 0.0)
                    {
                        _15851 = 1.0;
                        break;
                    }
                    float4 _12260 = _328._m42 * float4(_3442._m0, 1.0);
                    float _12262 = _12260.w;
                    if (_12262 > 0.0)
                    {
                        float2 _12279 = float2(((_12260.x / _12262) * 0.5) + 0.5, 0.5 - ((_12260.y / _12262) * 0.5));
                        bool _12282 = all(_12279 >= float2(0.0));
                        bool _12288;
                        if (_12282)
                        {
                            _12288 = all(_12279 <= float2(1.0));
                        }
                        else
                        {
                            _12288 = _12282;
                        }
                        if (_12288)
                        {
                            float4 _12292 = _1483.sample(_1483Smplr, _12279, level(0.0));
                            if (abs(_12292.y - _12262) < ((0.02999999932944774627685546875 * _12262) + 0.0500000007450580596923828125))
                            {
                                _15851 = _12292.x;
                                break;
                            }
                        }
                    }
                    float _15850;
                    if (gl_FragCoord.z >= 0.89999997615814208984375)
                    {
                        _15850 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                    }
                    else
                    {
                        _15850 = gl_FragCoord.z;
                    }
                    float _12338 = (_328._m9.x * _328._m9.y) / ((_15850 * (_328._m9.y - _328._m9.x)) + _328._m9.x);
                    float4 _12347 = _1483.sample(_1483Smplr, (gl_FragCoord.xy / float2(_328._m0.zw)), level(0.0));
                    if (abs(_12347.y - _12338) < ((0.02999999932944774627685546875 * _12338) + 0.0500000007450580596923828125))
                    {
                        _15851 = _12347.x;
                        break;
                    }
                    _15851 = 1.0;
                    break;
                } while(false);
                float4 _3734 = out.m_3436;
                float3 _12384 = powr(fast::max((powr(fast::max(_3734.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), ((_15803 * (1.0 - (in.m_3378 * _328._m16))) * _15851) + _15802, float3(_1003._m19))) + (_15801 * _1003._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3436.x = _12384.x;
                out.m_3436.y = _12384.y;
                out.m_3436.z = _12384.z;
            }
            if ((_1003._m14 & 262144) == 262144)
            {
                float4 _3760 = out.m_3436;
                float3 _3762 = _3760.xyz + (_15586.xyz * _1003._m20);
                out.m_3436.x = _3762.x;
                out.m_3436.y = _3762.y;
                out.m_3436.z = _3762.z;
            }
            float4 _3770 = out.m_3436;
            float4 _15958;
            do
            {
                float _12512 = _328._m6.w * _328._m34;
                float3 _12586 = transpose(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz)) * _328._m2[3].xyz;
                float3 _12587 = -_12586;
                float _12539 = _12587.z;
                float _12543 = fast::min(_12539, _3442._m0.z);
                float _12547 = fast::max(_12539, _3442._m0.z);
                float _12550 = _12547 - _12543;
                float _15935;
                if (_12550 > 1.0)
                {
                    _15935 = ((fast::min(_12547, _328._m35) - fast::min(_12543, _328._m35)) + (_328._m37 * (exp((-fast::max(fast::max(_12543, _328._m35) - _328._m35, 0.0)) / _328._m37) - exp((-fast::max(fast::max(_12547, _328._m35) - _328._m35, 0.0)) / _328._m37)))) / _12550;
                }
                else
                {
                    _15935 = exp((-fast::max((0.5 * (_12543 + _12547)) - _328._m35, 0.0)) / _328._m37);
                }
                float _12526 = _12512 * smoothstep(_328._m7.x, fast::max(_328._m7.y, _328._m7.x + 1.0), _3452 * mix(_15935, 1.0, _328._m36));
                float _15940;
                do
                {
                    if (_328._m6.w <= 0.0)
                    {
                        _15940 = 0.0;
                        break;
                    }
                    float _15936;
                    do
                    {
                        if (_328._m28.y <= 0.0)
                        {
                            _15936 = 0.0;
                            break;
                        }
                        _15936 = smoothstep(_328._m28.x, fast::max(_328._m28.y, _328._m28.x + 1.0), distance(_12587, _3442._m0));
                        break;
                    } while(false);
                    float _15939;
                    do
                    {
                        if (_328._m7.w <= 0.0)
                        {
                            _15939 = 0.0;
                            break;
                        }
                        float _15938;
                        _15938 = 0.0;
                        for (int _15937 = 0; _15937 < 16; )
                        {
                            float2 _12754 = mix(_12587.xy, _3442._m0.xy, float2((float(_15937) + 0.5) * 0.0625));
                            float2 _12765 = fast::min(_12754 - _328._m8.xy, _328._m8.zw - _12754);
                            _15938 += (1.0 - smoothstep(0.0, _328._m7.w, fast::min(_12765.x, _12765.y)));
                            _15937++;
                            continue;
                        }
                        _15939 = 1.0 - exp(-(((_15938 * 0.375) * distance(_12587.xy, _3442._m0.xy)) / _328._m7.w));
                        break;
                    } while(false);
                    _15940 = _328._m6.w * fast::max(_15936, _15939);
                    break;
                } while(false);
                float _15947;
                if ((_1003._m14 & 16777216) == 16777216)
                {
                    _15947 = 1.0 - smoothstep(_1003._m24, _1003._m25, _3452);
                }
                else
                {
                    _15947 = 1.0;
                }
                if ((_1003._m14 & 67108864) == 67108864)
                {
                    float3 _12426 = mix(_3770.xyz, _328._m6.xyz, float3(_12526));
                    float4 _15537;
                    _15537.x = _12426.x;
                    _15537.y = _12426.y;
                    _15537.z = _12426.z;
                    float3 _12805 = fast::normalize(_3442._m0 + _12586);
                    float4 _12839 = _901.sample(_901Smplr, float3(-_12805.x, _12805.yz));
                    float _12862 = fast::max(dot(_12805, _328._m31.xyz), 0.0);
                    float _12866 = 1.0 - abs(_12805.z);
                    float _15953;
                    do
                    {
                        if (_328._m7.z <= 0.0)
                        {
                            _15953 = 0.0;
                            break;
                        }
                        float3 _12921 = fast::normalize(_12805);
                        float _12923 = _12921.z;
                        float _15952;
                        if (_12923 > 0.0)
                        {
                            _15952 = fast::clamp((fast::max(_328._m35 - _12539, 0.0) + (_328._m37 * exp((-fast::max(fast::max(_12539, _328._m35) - _328._m35, 0.0)) / _328._m37))) / (_12923 * _328._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15952 = 1.0;
                        }
                        _15953 = (_12512 * (1.0 - smoothstep(0.0, _328._m7.z, _12923))) * mix(_15952, 1.0, _328._m36);
                        break;
                    } while(false);
                    _15958 = float4(mix(_15537.xyz, mix((_12839.xyz * _328._m30.xyz) + (_328._m33.xyz * ((((((_12862 * _12862) * _12862) * _12862) * _12866) * _12866) + (0.5 * powr(_12862, 64.0)))), _328._m6.xyz, float3(fast::max(_15953, _328._m6.w * _328._m30.w))), float3(_15940)), _3770.w * _15947);
                    break;
                }
                float4 _15959;
                if (_1003._m26 < 0.0)
                {
                    float3 _12463 = mix(_3770.xyz, _328._m6.xyz, float3(_12526));
                    float4 _15559 = _3770;
                    _15559.x = _12463.x;
                    _15559.y = _12463.y;
                    _15559.z = _12463.z;
                    float3 _13006 = fast::normalize(_3442._m0 + _12586);
                    float4 _13040 = _901.sample(_901Smplr, float3(-_13006.x, _13006.yz));
                    float _13063 = fast::max(dot(_13006, _328._m31.xyz), 0.0);
                    float _13067 = 1.0 - abs(_13006.z);
                    float _15949;
                    do
                    {
                        if (_328._m7.z <= 0.0)
                        {
                            _15949 = 0.0;
                            break;
                        }
                        float3 _13122 = fast::normalize(_13006);
                        float _13124 = _13122.z;
                        float _15948;
                        if (_13124 > 0.0)
                        {
                            _15948 = fast::clamp((fast::max(_328._m35 - _12539, 0.0) + (_328._m37 * exp((-fast::max(fast::max(_12539, _328._m35) - _328._m35, 0.0)) / _328._m37))) / (_13124 * _328._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15948 = 1.0;
                        }
                        _15949 = (_12512 * (1.0 - smoothstep(0.0, _328._m7.z, _13124))) * mix(_15948, 1.0, _328._m36);
                        break;
                    } while(false);
                    float3 _12476 = mix(_15559.xyz, mix((_13040.xyz * _328._m30.xyz) + (_328._m33.xyz * ((((((_13063 * _13063) * _13063) * _13063) * _13067) * _13067) + (0.5 * powr(_13063, 64.0)))), _328._m6.xyz, float3(fast::max(_15949, _328._m6.w * _328._m30.w))), float3(_15940));
                    float4 _15572 = _15559;
                    _15572.x = _12476.x;
                    _15572.y = _12476.y;
                    _15572.z = _12476.z;
                    _15959 = _15572;
                }
                else
                {
                    _15959 = mix(float4(_1003._m26, _1003._m26, _1003._m26, _1003._m27), _3770, float4(((1.0 - _12526) * (1.0 - _15940)) * _15947));
                }
                _15958 = _15959;
                break;
            } while(false);
            out.m_3436 = _15958;
        }
        if (_328._m26 == 1)
        {
            float3 _16743;
            do
            {
                int3 _13251 = clamp(int3(floor(((_3442._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                int _13278 = (((((_13251.z * int(_328._m5._m3.y)) + _13251.y) * int(_328._m5._m3.x)) + _13251.x) * 2) + 1;
                if (_1326._m0[_13278] < 3)
                {
                    _16743 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1326._m0[_13278] < 6)
                    {
                        _16743 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1326._m0[_13278] < 9)
                        {
                            _16743 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _16743 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3436.x = _16743.x;
            out.m_3436.y = _16743.y;
            out.m_3436.z = _16743.z;
        }
        break;
    } while(false);
    return out;
}

