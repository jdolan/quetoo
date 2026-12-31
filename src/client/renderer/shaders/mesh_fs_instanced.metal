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

struct _1000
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
    float4 _m31[3];
};

struct _1328
{
    int _m0[1];
};

struct _1345
{
    int _m0[1];
};

struct _2931
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _2933
{
    int _m0;
    _2931 _m1[1];
};

struct _2963
{
    int _m0;
    _2931 _m1[1];
};

struct _2970
{
    uint4 _m0[4];
    float _m1;
};

constant float _15610 = {};
constant float4 _17681 = {};

constant spvUnsafeArray<float2, 16> _2551 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3440 [[color(0)]];
    float m_3401 [[color(1)]];
};

struct main0_in
{
    float3 m_3446_m0 [[user(locn0)]];
    float3 m_3446_m1 [[user(locn1)]];
    float3 m_3446_m2 [[user(locn2)]];
    float3 m_3446_m3 [[user(locn3)]];
    float3 m_3446_m4 [[user(locn4)]];
    float3 m_3446_m5 [[user(locn5)]];
    float2 m_3446_m6 [[user(locn6)]];
    float3 m_3446_m7 [[user(locn7)]];
    float4 m_3446_m8 [[user(locn8)]];
    float3 m_3446_m9 [[user(locn9)]];
    float3 m_3446_m10 [[user(locn10)]];
    float m_3446_m11 [[user(locn11)]];
    float m_3404 [[user(locn12), flat]];
    float m_3382 [[user(locn13)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _326& _328 [[buffer(0)]], constant _2970& _2972 [[buffer(1)]], constant _1000& _1002 [[buffer(2)]], const device _2933& _2935 [[buffer(3)]], const device _2963& _2965 [[buffer(4)]], const device _1328& _1330 [[buffer(5)]], const device _1345& _1347 [[buffer(6)]], texture2d_array<float> _978 [[texture(0)]], depth2d<float> _2284 [[texture(1)]], depth2d<float> _2295 [[texture(2)]], depth2d<float> _2306 [[texture(3)]], depth2d<float> _2317 [[texture(4)]], depth2d<float> _2328 [[texture(5)]], depth2d<float> _2335 [[texture(6)]], texture3d<float> _1404 [[texture(7)]], texture3d<float> _1419 [[texture(8)]], texturecube<float> _901 [[texture(9)]], texture2d<float> _1117 [[texture(10)]], texture2d<float> _1121 [[texture(11)]], depth2d_array<float> _1854 [[texture(12)]], texture2d<float> _1739 [[texture(13)]], texture2d<float> _1487 [[texture(14)]], sampler _978Smplr [[sampler(0)]], sampler _2284Smplr [[sampler(1)]], sampler _2295Smplr [[sampler(2)]], sampler _2306Smplr [[sampler(3)]], sampler _2317Smplr [[sampler(4)]], sampler _2328Smplr [[sampler(5)]], sampler _2335Smplr [[sampler(6)]], sampler _1404Smplr [[sampler(7)]], sampler _1419Smplr [[sampler(8)]], sampler _901Smplr [[sampler(9)]], sampler _1117Smplr [[sampler(10)]], sampler _1121Smplr [[sampler(11)]], sampler _1854Smplr [[sampler(12)]], sampler _1739Smplr [[sampler(13)]], sampler _1487Smplr [[sampler(14)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _257 _3446 = {};
    _3446._m0 = in.m_3446_m0;
    _3446._m1 = in.m_3446_m1;
    _3446._m2 = in.m_3446_m2;
    _3446._m3 = in.m_3446_m3;
    _3446._m4 = in.m_3446_m4;
    _3446._m5 = in.m_3446_m5;
    _3446._m6 = in.m_3446_m6;
    _3446._m7 = in.m_3446_m7;
    _3446._m8 = in.m_3446_m8;
    _3446._m9 = in.m_3446_m9;
    _3446._m10 = in.m_3446_m10;
    _3446._m11 = in.m_3446_m11;
    do
    {
        out.m_3401 = gl_FragCoord.z;
        bool _3406 = in.m_3404 > 0.0;
        bool _3415;
        if (_3406)
        {
            _3415 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) < in.m_3404;
        }
        else
        {
            _3415 = _3406;
        }
        if (_3415)
        {
            discard_fragment();
        }
        bool _3420 = in.m_3404 < 0.0;
        bool _3430;
        if (_3420)
        {
            _3430 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) >= (1.0 + in.m_3404);
        }
        else
        {
            _3430 = _3420;
        }
        if (_3430)
        {
            discard_fragment();
        }
        if (_328._m25 != 0)
        {
            out.m_3440 = float4(1.0);
            break;
        }
        float3 _3451 = fast::normalize(-_3446._m2);
        float _3456 = length(_3446._m2);
        bool _3466 = _1002._m14 == 0;
        if (_3466)
        {
            float3 _3903 = float3(_3446._m6, 0.0);
            float4 _3904 = _978.sample(_978Smplr, _3903.xy, uint(rint(_3903.z)));
            float4 _16469;
            do
            {
                if (int3(_978.get_width(), _978.get_height(), _978.get_array_size()).z < 4)
                {
                    _16469 = float4(0.0);
                    break;
                }
                float3 _3921 = float3(_3446._m6, 3.0);
                _16469 = _978.sample(_978Smplr, _3921.xy, uint(rint(_3921.z)));
                break;
            } while(false);
            float3 _3486 = _3904.xyz * (1.0 - _16469.w);
            _3904.x = _3486.x;
            _3904.y = _3486.y;
            _3904.z = _3486.z;
            float3 _3505 = _3904.xyz + ((_1002._m31[0] * _16469.x).xyz * _16469.w);
            float4 _14969 = _3904;
            _14969.x = _3505.x;
            _14969.y = _3505.y;
            _14969.z = _3505.z;
            float3 _3524 = _14969.xyz + ((_1002._m31[1] * _16469.y).xyz * _16469.w);
            float4 _14977 = _14969;
            _14977.x = _3524.x;
            _14977.y = _3524.y;
            _14977.z = _3524.z;
            float3 _3543 = _14977.xyz + ((_1002._m31[2] * _16469.z).xyz * _16469.w);
            float4 _14985 = _14977;
            _14985.x = _3543.x;
            _14985.y = _3543.y;
            _14985.z = _3543.z;
            float4 _16473;
            if (_328._m26 == 2)
            {
                float3 _16471;
                do
                {
                    int3 _3984 = clamp(int3(floor(((_3446._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                    int _4011 = (((((_3984.z * int(_328._m5._m3.y)) + _3984.y) * int(_328._m5._m3.x)) + _3984.x) * 2) + 1;
                    if (_1330._m0[_4011] < 3)
                    {
                        _16471 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1330._m0[_4011] < 6)
                        {
                            _16471 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1330._m0[_4011] < 9)
                            {
                                _16471 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _16471 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _3933 = _16471 * (0.5 + dot(_14985.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _14994 = _14985;
                _14994.x = _3933.x;
                _14994.y = _3933.y;
                _14994.z = _3933.z;
                _16473 = _14994;
            }
            else
            {
                _16473 = _14985;
            }
            out.m_3440 = _16473 * _3446._m8;
            float _4056 = fast::clamp((_3456 - _328._m17) * 0.0078125, 0.0, 1.0);
            float3 _16596;
            float3 _16597;
            float3 _16602;
            if (_4056 < 1.0)
            {
                float4 _16524;
                float3 _16525;
                if ((_1002._m14 & 131072) == 131072)
                {
                    _16525 = fast::normalize(_3446._m3);
                    _16524 = float4(_16473.xyz, powr(1.0 + _1002._m11, 4.0));
                }
                else
                {
                    float3 _4188 = float3(_3446._m6, 1.0);
                    float3 _4199 = float3(_1002._m9, _1002._m9, 1.0);
                    float3 _4223 = float3(_3446._m6, 2.0);
                    float4 _4224 = _978.sample(_978Smplr, _4223.xy, uint(rint(_4223.z)));
                    float2 _4256;
                    _4256.x = _978.calculate_clamped_lod(_978Smplr, _3446._m6);
                    _4256.y = _978.calculate_unclamped_lod(_978Smplr, _3446._m6);
                    float _4278 = powr(1.0 + (_1002._m11 * _4224.w), 4.0);
                    _16525 = fast::normalize(float3x3(_3446._m4, _3446._m5, _3446._m3) * (((_978.sample(_978Smplr, _4188.xy, uint(rint(_4188.z))).xyz * 2.0) - float3(1.0)) * _4199));
                    _16524 = float4(_4224.xyz * _1002._m10, _4278 * fast::min(1.0 / (1.0 + (_4278 * ((1.0 / fast::clamp(length(((_978.sample(_978Smplr, _4188.xy, uint(rint(_4188.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _4199), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_4278 * ((1.0 / fast::clamp(length(((_978.sample(_978Smplr, _4188.xy, uint(rint(_4188.z)), level(fast::max(1.0, _4256.x))).xyz * 2.0) - float3(1.0)) * _4199), 0.0, 1.0)) - 1.0)))));
                }
                float3 _4330 = powr(fast::max(_16524.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _15009;
                _15009.x = _4330.x;
                _15009.y = _4330.y;
                _15009.z = _4330.z;
                float _4338 = fract(sin(dot(_3446._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _4068 = sin(_4338);
                float _4070 = cos(_4338);
                float3 _4453 = fast::normalize(_3446._m1);
                float _4474 = 0.5 * _4453.z;
                float4 _4512 = _1419.sample(_1419Smplr, _3446._m7);
                float4 _4519 = _1419.sample(_1419Smplr, _3446._m7);
                float _4484 = fast::max(0.25, _4512.y) * (1.0 - (_4519.x * _328._m16));
                float3 _16527;
                _16527 = float3(0.0);
                for (int _16526 = 0; _16526 < _328._m27; )
                {
                    float3 _4572 = (_328._m29[_16526]._m1.xyz * _328._m29[_16526]._m1.w) * _328._m13;
                    _16527 += (powr(fast::max(mix(float3(dot(_4572, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4572, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_328._m29[_16526]._m0.z, 0.0));
                    _16526++;
                    continue;
                }
                float3 _4507 = (powr(fast::max((powr(float3(2.0) + _901.sample(_901Smplr, _4453, level(6.0)).xyz, float3(2.0)) * float3(_328._m12)) * _4484, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _4474)) + (((_16527 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4484), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _4474));
                float3 _16539;
                float3 _16542;
                if (_328._m23 == 0)
                {
                    int3 _4613 = clamp(int3(floor(((_3446._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                    int _4634 = ((((_4613.z * int(_328._m5._m3.y)) + _4613.y) * int(_328._m5._m3.x)) + _4613.x) * 2;
                    int _4640 = _4634 + 1;
                    float3 _16540;
                    float3 _16543;
                    _16543 = float3(0.0);
                    _16540 = float3(0.0);
                    float3 _17223;
                    float3 _17224;
                    for (int _16528 = 0; _16528 < _1330._m0[_4640]; _16543 = _17224, _16540 = _17223, _16528++)
                    {
                        int _4383 = _1330._m0[_4634] + _16528;
                        do
                        {
                            float3 _4677 = _2935._m1[_1347._m0[_4383]]._m0.xyz - _3446._m0;
                            float _4686 = fast::clamp(1.0 - (length(_4677) / _2935._m1[_1347._m0[_4383]]._m0.w), 0.0, 1.0);
                            if (_4686 <= 0.0)
                            {
                                _17224 = _16543;
                                _17223 = _16540;
                                break;
                            }
                            float3 _4700 = fast::normalize(_328._m2 * float4(_4677, 0.0)).xyz;
                            float _4715 = dot(_4700, _16525);
                            float _17071;
                            if ((((_1002._m7 & 112) != int(0u)) || ((_1002._m7 & 8) != int(0u))) || (_1002._m14 != 0))
                            {
                                _17071 = abs(_4715);
                            }
                            else
                            {
                                _17071 = fast::max(0.0, _4715);
                            }
                            if ((_4686 * _17071) <= 0.0)
                            {
                                _17224 = _16543;
                                _17223 = _16540;
                                break;
                            }
                            float3 _4787 = (_2935._m1[_1347._m0[_4383]]._m1.xyz * _2935._m1[_1347._m0[_4383]]._m1.w) * _328._m13;
                            float3 _4800 = powr(fast::max(mix(float3(dot(_4787, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4787, float3(_328._m14)) * _4686, float3(0.0)), float3(2.2000000476837158203125));
                            float _17129;
                            do
                            {
                                if (_2935._m1[_1347._m0[_4383]]._m2.x < 0.0)
                                {
                                    _17129 = 1.0;
                                    break;
                                }
                                float2 _4863 = float2(int2(_2284.get_width(), _2284.get_height()));
                                float2 _4870 = _2935._m1[_1347._m0[_4383]]._m2 / _4863;
                                float3 _4880 = _3446._m0 - _2935._m1[_1347._m0[_4383]]._m0.xyz;
                                float _4892 = ((_2935._m1[_1347._m0[_4383]]._m0.w * 3.0) * (length(_4880) / _2935._m1[_1347._m0[_4383]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _4914 = (_3446._m0 + ((_3446._m1 * _4892) * (1.0 - fast::max(dot(_3446._m1, fast::normalize(-_4880)), 0.0)))) - _2935._m1[_1347._m0[_4383]]._m0.xyz;
                                float _4920 = length(_4914) / _2935._m1[_1347._m0[_4383]]._m0.w;
                                float3 _5051 = abs(_4914);
                                float _5053 = _5051.x;
                                float _5055 = _5051.y;
                                bool _5056 = _5053 >= _5055;
                                bool _5064;
                                if (_5056)
                                {
                                    _5064 = _5053 >= _5051.z;
                                }
                                else
                                {
                                    _5064 = _5056;
                                }
                                int _17074;
                                if (_5064)
                                {
                                    _17074 = (_4914.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5090 = _5055 >= _5053;
                                    bool _5098;
                                    if (_5090)
                                    {
                                        _5098 = _5055 >= _5051.z;
                                    }
                                    else
                                    {
                                        _5098 = _5090;
                                    }
                                    int _17076;
                                    if (_5098)
                                    {
                                        _17076 = (_4914.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17076 = (_4914.z > 0.0) ? 4 : 5;
                                    }
                                    _17074 = _17076;
                                }
                                float3 _17079;
                                float3 _17084;
                                if (_17074 == 0)
                                {
                                    _17084 = float3(0.0, -1.0, 0.0);
                                    _17079 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17080;
                                    float3 _17085;
                                    if (_17074 == 1)
                                    {
                                        _17085 = float3(0.0, -1.0, 0.0);
                                        _17080 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17081;
                                        float3 _17086;
                                        if (_17074 == 2)
                                        {
                                            _17086 = float3(0.0, 0.0, 1.0);
                                            _17081 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5162 = _17074 == 3;
                                            float3 _17082;
                                            if (_5162)
                                            {
                                                _17082 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17082 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17074 == 4));
                                            }
                                            _17086 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5162));
                                            _17081 = _17082;
                                        }
                                        _17085 = _17086;
                                        _17080 = _17081;
                                    }
                                    _17084 = _17085;
                                    _17079 = _17080;
                                }
                                float2 _4932 = float2(0.5) / _4863;
                                float2 _4935 = _4870 + _4932;
                                float2 _4941 = (_4870 + float2(0.03125)) - _4932;
                                float _4948 = _4686 * fast::clamp(1.0 - (_3456 * 0.00048828125), 0.0, 1.0);
                                int _17089;
                                if (_4948 > 0.300000011920928955078125)
                                {
                                    _17089 = 1;
                                }
                                else
                                {
                                    _17089 = (_4948 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _4961 = max(1, (_328._m18 / _17089));
                                float _17091;
                                _17091 = 0.0;
                                float _5035;
                                for (int _17090 = 0; _17090 < _4961; _17091 = _5035, _17090++)
                                {
                                    float3 _5007 = _4914 + (((_17079 * ((_4070 * _2551[_17090].x) - (_4068 * _2551[_17090].y))) - (_17084 * ((_4068 * _2551[_17090].x) + (_4070 * _2551[_17090].y)))) * _4892);
                                    float3 _5179 = abs(_5007);
                                    float _5181 = _5179.x;
                                    float _5183 = _5179.y;
                                    bool _5184 = _5181 >= _5183;
                                    bool _5192;
                                    if (_5184)
                                    {
                                        _5192 = _5181 >= _5179.z;
                                    }
                                    else
                                    {
                                        _5192 = _5184;
                                    }
                                    float _17092;
                                    float _17097;
                                    float _17102;
                                    int _17107;
                                    if (_5192)
                                    {
                                        bool _5198 = _5007.x > 0.0;
                                        float _17093;
                                        if (_5198)
                                        {
                                            _17093 = -_5007.z;
                                        }
                                        else
                                        {
                                            _17093 = _5007.z;
                                        }
                                        _17107 = _5198 ? 0 : 1;
                                        _17102 = _5181;
                                        _17097 = -_5007.y;
                                        _17092 = _17093;
                                    }
                                    else
                                    {
                                        bool _5218 = _5183 >= _5181;
                                        bool _5226;
                                        if (_5218)
                                        {
                                            _5226 = _5183 >= _5179.z;
                                        }
                                        else
                                        {
                                            _5226 = _5218;
                                        }
                                        float _17094;
                                        float _17099;
                                        float _17104;
                                        int _17109;
                                        if (_5226)
                                        {
                                            bool _5232 = _5007.y > 0.0;
                                            float _17100;
                                            if (_5232)
                                            {
                                                _17100 = _5007.z;
                                            }
                                            else
                                            {
                                                _17100 = -_5007.z;
                                            }
                                            _17109 = _5232 ? 2 : 3;
                                            _17104 = _5183;
                                            _17099 = _17100;
                                            _17094 = _5007.x;
                                        }
                                        else
                                        {
                                            bool _5250 = _5007.z > 0.0;
                                            float _17096;
                                            if (_5250)
                                            {
                                                _17096 = _5007.x;
                                            }
                                            else
                                            {
                                                _17096 = -_5007.x;
                                            }
                                            _17109 = _5250 ? 4 : 5;
                                            _17104 = _5179.z;
                                            _17099 = -_5007.y;
                                            _17094 = _17096;
                                        }
                                        _17107 = _17109;
                                        _17102 = _17104;
                                        _17097 = _17099;
                                        _17092 = _17094;
                                    }
                                    float2 _5275 = (float2(_17092, _17097) / float2(2.0 * _17102)) + float2(0.5);
                                    _5275.y = 1.0 - _5275.y;
                                    float3 _5031 = float3(fast::clamp(_4870 + (_5275 * float2(0.03125)), _4935, _4941), _4920);
                                    float _17112;
                                    do
                                    {
                                        if (_17107 == 0)
                                        {
                                            _17112 = _2284.sample_compare(_2284Smplr, _5031.xy, _4920);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17107 == 1)
                                            {
                                                _17112 = _2295.sample_compare(_2295Smplr, _5031.xy, _4920);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17107 == 2)
                                                {
                                                    _17112 = _2306.sample_compare(_2306Smplr, _5031.xy, _4920);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17107 == 3)
                                                    {
                                                        _17112 = _2317.sample_compare(_2317Smplr, _5031.xy, _4920);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17107 == 4)
                                                        {
                                                            _17112 = _2328.sample_compare(_2328Smplr, _5031.xy, _4920);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17112 = _2335.sample_compare(_2335Smplr, _5031.xy, _4920);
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
                                    _5035 = _17091 + _17112;
                                }
                                _17129 = _17091 / float(_4961);
                                break;
                            } while(false);
                            if (_17129 <= 0.0)
                            {
                                _17224 = _16543;
                                _17223 = _16540;
                                break;
                            }
                            _17224 = _16543 + ((_4800 * _17071) * _17129);
                            _17223 = _16540 + (((_4800 * _17129) * _15009.xyz) * powr(fast::max(0.0, dot(fast::normalize(_4700 + _3451), _16525)), _16524.w));
                            break;
                        } while(false);
                    }
                    _16542 = _16543;
                    _16539 = _16540;
                }
                else
                {
                    _16542 = float3(0.0);
                    _16539 = float3(0.0);
                }
                float3 _16538;
                float3 _16541;
                _16541 = _16542;
                _16538 = _16539;
                spvUnsafeArray<uint4, 4> _4351;
                float3 _17416;
                float3 _17417;
                for (int _16529 = 0; _16529 < _2965._m0; _16541 = _17417, _16538 = _17416, _16529++)
                {
                    _4351[0] = _2972._m0[0u];
                    _4351[1] = _2972._m0[1u];
                    _4351[2] = _2972._m0[2u];
                    _4351[3] = _2972._m0[3u];
                    if ((_4351[_16529 >> 7][(_16529 >> 5) & 3] & (1u << uint(_16529 & 31))) != 0u)
                    {
                        float3 _17043;
                        float3 _17044;
                        do
                        {
                            float3 _5401 = _2965._m1[_16529]._m0.xyz - _3446._m0;
                            float _5410 = fast::clamp(1.0 - (length(_5401) / _2965._m1[_16529]._m0.w), 0.0, 1.0);
                            if (_5410 <= 0.0)
                            {
                                _17044 = _16541;
                                _17043 = _16538;
                                break;
                            }
                            float3 _5424 = fast::normalize(_328._m2 * float4(_5401, 0.0)).xyz;
                            float _5439 = dot(_5424, _16525);
                            float _16891;
                            if ((((_1002._m7 & 112) != int(0u)) || ((_1002._m7 & 8) != int(0u))) || (_1002._m14 != 0))
                            {
                                _16891 = abs(_5439);
                            }
                            else
                            {
                                _16891 = fast::max(0.0, _5439);
                            }
                            if ((_5410 * _16891) <= 0.0)
                            {
                                _17044 = _16541;
                                _17043 = _16538;
                                break;
                            }
                            float3 _5511 = (_2965._m1[_16529]._m1.xyz * _2965._m1[_16529]._m1.w) * _328._m13;
                            float3 _5524 = powr(fast::max(mix(float3(dot(_5511, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5511, float3(_328._m14)) * _5410, float3(0.0)), float3(2.2000000476837158203125));
                            float _16949;
                            do
                            {
                                if (_2965._m1[_16529]._m2.x < 0.0)
                                {
                                    _16949 = 1.0;
                                    break;
                                }
                                float2 _5587 = float2(int2(_2284.get_width(), _2284.get_height()));
                                float2 _5594 = _2965._m1[_16529]._m2 / _5587;
                                float3 _5604 = _3446._m0 - _2965._m1[_16529]._m0.xyz;
                                float _5616 = ((_2965._m1[_16529]._m0.w * 3.0) * (length(_5604) / _2965._m1[_16529]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5638 = (_3446._m0 + ((_3446._m1 * _5616) * (1.0 - fast::max(dot(_3446._m1, fast::normalize(-_5604)), 0.0)))) - _2965._m1[_16529]._m0.xyz;
                                float _5644 = length(_5638) / _2965._m1[_16529]._m0.w;
                                float3 _5775 = abs(_5638);
                                float _5777 = _5775.x;
                                float _5779 = _5775.y;
                                bool _5780 = _5777 >= _5779;
                                bool _5788;
                                if (_5780)
                                {
                                    _5788 = _5777 >= _5775.z;
                                }
                                else
                                {
                                    _5788 = _5780;
                                }
                                int _16894;
                                if (_5788)
                                {
                                    _16894 = (_5638.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5814 = _5779 >= _5777;
                                    bool _5822;
                                    if (_5814)
                                    {
                                        _5822 = _5779 >= _5775.z;
                                    }
                                    else
                                    {
                                        _5822 = _5814;
                                    }
                                    int _16896;
                                    if (_5822)
                                    {
                                        _16896 = (_5638.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _16896 = (_5638.z > 0.0) ? 4 : 5;
                                    }
                                    _16894 = _16896;
                                }
                                float3 _16899;
                                float3 _16904;
                                if (_16894 == 0)
                                {
                                    _16904 = float3(0.0, -1.0, 0.0);
                                    _16899 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _16900;
                                    float3 _16905;
                                    if (_16894 == 1)
                                    {
                                        _16905 = float3(0.0, -1.0, 0.0);
                                        _16900 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _16901;
                                        float3 _16906;
                                        if (_16894 == 2)
                                        {
                                            _16906 = float3(0.0, 0.0, 1.0);
                                            _16901 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5886 = _16894 == 3;
                                            float3 _16902;
                                            if (_5886)
                                            {
                                                _16902 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _16902 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16894 == 4));
                                            }
                                            _16906 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5886));
                                            _16901 = _16902;
                                        }
                                        _16905 = _16906;
                                        _16900 = _16901;
                                    }
                                    _16904 = _16905;
                                    _16899 = _16900;
                                }
                                float2 _5656 = float2(0.5) / _5587;
                                float2 _5659 = _5594 + _5656;
                                float2 _5665 = (_5594 + float2(0.03125)) - _5656;
                                float _5672 = _5410 * fast::clamp(1.0 - (_3456 * 0.00048828125), 0.0, 1.0);
                                int _16909;
                                if (_5672 > 0.300000011920928955078125)
                                {
                                    _16909 = 1;
                                }
                                else
                                {
                                    _16909 = (_5672 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5685 = max(1, (_328._m18 / _16909));
                                float _16911;
                                _16911 = 0.0;
                                float _5759;
                                for (int _16910 = 0; _16910 < _5685; _16911 = _5759, _16910++)
                                {
                                    float3 _5731 = _5638 + (((_16899 * ((_4070 * _2551[_16910].x) - (_4068 * _2551[_16910].y))) - (_16904 * ((_4068 * _2551[_16910].x) + (_4070 * _2551[_16910].y)))) * _5616);
                                    float3 _5903 = abs(_5731);
                                    float _5905 = _5903.x;
                                    float _5907 = _5903.y;
                                    bool _5908 = _5905 >= _5907;
                                    bool _5916;
                                    if (_5908)
                                    {
                                        _5916 = _5905 >= _5903.z;
                                    }
                                    else
                                    {
                                        _5916 = _5908;
                                    }
                                    float _16912;
                                    float _16917;
                                    float _16922;
                                    int _16927;
                                    if (_5916)
                                    {
                                        bool _5922 = _5731.x > 0.0;
                                        float _16913;
                                        if (_5922)
                                        {
                                            _16913 = -_5731.z;
                                        }
                                        else
                                        {
                                            _16913 = _5731.z;
                                        }
                                        _16927 = _5922 ? 0 : 1;
                                        _16922 = _5905;
                                        _16917 = -_5731.y;
                                        _16912 = _16913;
                                    }
                                    else
                                    {
                                        bool _5942 = _5907 >= _5905;
                                        bool _5950;
                                        if (_5942)
                                        {
                                            _5950 = _5907 >= _5903.z;
                                        }
                                        else
                                        {
                                            _5950 = _5942;
                                        }
                                        float _16914;
                                        float _16919;
                                        float _16924;
                                        int _16929;
                                        if (_5950)
                                        {
                                            bool _5956 = _5731.y > 0.0;
                                            float _16920;
                                            if (_5956)
                                            {
                                                _16920 = _5731.z;
                                            }
                                            else
                                            {
                                                _16920 = -_5731.z;
                                            }
                                            _16929 = _5956 ? 2 : 3;
                                            _16924 = _5907;
                                            _16919 = _16920;
                                            _16914 = _5731.x;
                                        }
                                        else
                                        {
                                            bool _5974 = _5731.z > 0.0;
                                            float _16916;
                                            if (_5974)
                                            {
                                                _16916 = _5731.x;
                                            }
                                            else
                                            {
                                                _16916 = -_5731.x;
                                            }
                                            _16929 = _5974 ? 4 : 5;
                                            _16924 = _5903.z;
                                            _16919 = -_5731.y;
                                            _16914 = _16916;
                                        }
                                        _16927 = _16929;
                                        _16922 = _16924;
                                        _16917 = _16919;
                                        _16912 = _16914;
                                    }
                                    float2 _5999 = (float2(_16912, _16917) / float2(2.0 * _16922)) + float2(0.5);
                                    _5999.y = 1.0 - _5999.y;
                                    float3 _5755 = float3(fast::clamp(_5594 + (_5999 * float2(0.03125)), _5659, _5665), _5644);
                                    float _16932;
                                    do
                                    {
                                        if (_16927 == 0)
                                        {
                                            _16932 = _2284.sample_compare(_2284Smplr, _5755.xy, _5644);
                                            break;
                                        }
                                        else
                                        {
                                            if (_16927 == 1)
                                            {
                                                _16932 = _2295.sample_compare(_2295Smplr, _5755.xy, _5644);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16927 == 2)
                                                {
                                                    _16932 = _2306.sample_compare(_2306Smplr, _5755.xy, _5644);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16927 == 3)
                                                    {
                                                        _16932 = _2317.sample_compare(_2317Smplr, _5755.xy, _5644);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16927 == 4)
                                                        {
                                                            _16932 = _2328.sample_compare(_2328Smplr, _5755.xy, _5644);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _16932 = _2335.sample_compare(_2335Smplr, _5755.xy, _5644);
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
                                    _5759 = _16911 + _16932;
                                }
                                _16949 = _16911 / float(_5685);
                                break;
                            } while(false);
                            if (_16949 <= 0.0)
                            {
                                _17044 = _16541;
                                _17043 = _16538;
                                break;
                            }
                            _17044 = _16541 + ((_5524 * _16891) * _16949);
                            _17043 = _16538 + (((_5524 * _16949) * _15009.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5424 + _3451), _16525)), _16524.w));
                            break;
                        } while(false);
                        _17417 = _17044;
                        _17416 = _17043;
                    }
                    else
                    {
                        _17417 = _16541;
                        _17416 = _16538;
                    }
                }
                float3 _16592;
                do
                {
                    float4 _6175 = _1404.sample(_1404Smplr, _3446._m7);
                    float3 _6183 = ((_6175.xyz * 2.0) - float3(1.0)) * _328._m15;
                    float _6101 = length(_6183);
                    if (_6101 == 0.0)
                    {
                        _16592 = _16541;
                        break;
                    }
                    float _6127 = _6101 * ((dot(_3446._m3, fast::normalize(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz) * _6183)) < (-0.25)) ? 0.25 : 1.0);
                    if (_6127 == 0.0)
                    {
                        _16592 = _16541;
                        break;
                    }
                    float3 _6143 = (_3446._m0 * 0.0500000007450580596923828125) + float3(float(_328._m11) * 0.0005000000237487256526947021484375);
                    float3 _6198 = floor(_6143);
                    float3 _6201 = _6143 - _6198;
                    float3 _6209 = (_6201 * _6201) * (float3(3.0) - (_6201 * 2.0));
                    float3 _6283 = fract(_6198 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6292 = _6283 + float3(dot(_6283, _6283.yxz + float3(19.1900005340576171875)));
                    float _6294 = _6292.x;
                    float _6296 = _6292.y;
                    float _6299 = _6292.z;
                    float3 _6326 = fract((_6198 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6335 = _6326 + float3(dot(_6326, _6326.yxz + float3(19.1900005340576171875)));
                    float _6337 = _6335.x;
                    float _6339 = _6335.y;
                    float _6342 = _6335.z;
                    float _6223 = _6209.x;
                    float3 _6369 = fract((_6198 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6378 = _6369 + float3(dot(_6369, _6369.yxz + float3(19.1900005340576171875)));
                    float _6380 = _6378.x;
                    float _6382 = _6378.y;
                    float _6385 = _6378.z;
                    float3 _6412 = fract((_6198 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6421 = _6412 + float3(dot(_6412, _6412.yxz + float3(19.1900005340576171875)));
                    float _6423 = _6421.x;
                    float _6425 = _6421.y;
                    float _6428 = _6421.z;
                    float _6241 = _6209.z;
                    float3 _6455 = fract((_6198 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6464 = _6455 + float3(dot(_6455, _6455.yxz + float3(19.1900005340576171875)));
                    float _6466 = _6464.x;
                    float _6468 = _6464.y;
                    float _6471 = _6464.z;
                    float3 _6498 = fract((_6198 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6507 = _6498 + float3(dot(_6498, _6498.yxz + float3(19.1900005340576171875)));
                    float _6509 = _6507.x;
                    float _6511 = _6507.y;
                    float _6514 = _6507.z;
                    float3 _6541 = fract((_6198 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6550 = _6541 + float3(dot(_6541, _6541.yxz + float3(19.1900005340576171875)));
                    float _6552 = _6550.x;
                    float _6554 = _6550.y;
                    float _6557 = _6550.z;
                    float3 _6584 = fract((_6198 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6593 = _6584 + float3(dot(_6584, _6584.yxz + float3(19.1900005340576171875)));
                    float _6595 = _6593.x;
                    float _6597 = _6593.y;
                    float _6600 = _6593.z;
                    float _6278 = mix(mix(mix(dot(_6201, float3(-1.0) + (fract(float3((_6294 + _6296) * _6299, (_6294 + _6299) * _6296, (_6296 + _6299) * _6294)) * 2.0)), dot(_6201 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_6337 + _6339) * _6342, (_6337 + _6342) * _6339, (_6339 + _6342) * _6337)) * 2.0)), _6223), mix(dot(_6201 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6380 + _6382) * _6385, (_6380 + _6385) * _6382, (_6382 + _6385) * _6380)) * 2.0)), dot(_6201 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6423 + _6425) * _6428, (_6423 + _6428) * _6425, (_6425 + _6428) * _6423)) * 2.0)), _6223), _6241), mix(mix(dot(_6201 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6466 + _6468) * _6471, (_6466 + _6471) * _6468, (_6468 + _6471) * _6466)) * 2.0)), dot(_6201 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6509 + _6511) * _6514, (_6509 + _6514) * _6511, (_6511 + _6514) * _6509)) * 2.0)), _6223), mix(dot(_6201 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6552 + _6554) * _6557, (_6552 + _6557) * _6554, (_6554 + _6557) * _6552)) * 2.0)), dot(_6201 - float3(1.0), float3(-1.0) + (fract(float3((_6595 + _6597) * _6600, (_6595 + _6600) * _6597, (_6597 + _6600) * _6595)) * 2.0)), _6223), _6241), _6209.y);
                    _16592 = _16541 + fast::max(float3(0.0), ((_4507 + _16541) * _6127) * fast::clamp(powr(1.019999980926513671875 - abs(_6278), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _6645 = (_1002._m7 & 112) != int(0u);
                bool _6649 = (_1002._m7 & 8) != int(0u);
                bool _6652 = _1002._m14 != 0;
                float3 _16594;
                float3 _16595;
                _16595 = _16592;
                _16594 = _16538;
                float3 _17430;
                float3 _17431;
                float _17576;
                float _16807;
                for (int _16593 = 0; _16593 < _328._m27; _16807 = _17576, _16595 = _17431, _16594 = _17430, _16593++)
                {
                    float3 _6672 = fast::normalize(_328._m2 * float4(_328._m29[_16593]._m0.xyz, 0.0)).xyz;
                    float _6676 = dot(_6672, _16525);
                    float _16775;
                    if ((_6645 || _6649) || _6652)
                    {
                        _16775 = abs(_6676);
                    }
                    else
                    {
                        _16775 = fast::max(0.0, _6676);
                    }
                    if (_16775 <= 0.0)
                    {
                        _17576 = _16807;
                        _17431 = _16595;
                        _17430 = _16594;
                        continue;
                    }
                    float _16820;
                    if (_328._m29[_16593]._m5 > 0.0)
                    {
                        float _6791 = mix(1.0, _1739.sample(_1739Smplr, (((_3446._m0.xy + (_328._m41.xy * (_328._m41.z - _3446._m0.z))) - _328._m40.xy) * _328._m40.zw), level(0.0)).x, _328._m29[_16593]._m5 * fast::clamp(1.0 - ((_3446._m0.z - _328._m41.z) * _328._m41.w), 0.0, 1.0));
                        if (_6791 <= 0.0)
                        {
                            _17576 = _16807;
                            _17431 = _16595;
                            _17430 = _16594;
                            continue;
                        }
                        _16820 = _6791;
                    }
                    else
                    {
                        _16820 = 1.0;
                    }
                    float _16802;
                    do
                    {
                        if (_328._m29[_16593]._m3 == 0)
                        {
                            _16802 = 1.0;
                            break;
                        }
                        float2 _6843 = float2(1.0) / float2(int3(_1854.get_width(), _1854.get_height(), _1854.get_array_size()).xy);
                        bool _16794;
                        float _16803;
                        int _16778 = 0;
                        for (;;)
                        {
                            if (_16778 < _328._m29[_16593]._m3)
                            {
                                int _6926 = _16778 / 4;
                                int _6928 = spvSMod(_16778, 4);
                                float4 _6944 = _328._m29[_16593]._m7[_16778] * float4(_3446._m0 + (_4453 * _328._m29[_16593]._m2[_6926][_6928]), 1.0);
                                float _6947 = _6944.x * 0.5;
                                float _6948 = _6947 + 0.5;
                                float _6951 = _6944.y * 0.5;
                                float _6952 = 0.5 - _6951;
                                float _6954 = _6944.z;
                                float3 _6955 = float3(_6948, _6952, _6954);
                                float _6971 = _6843.x * 2.0;
                                float _6972 = fast::min(fast::min(_6948, _6952), fast::min(0.5 - _6947, _6951 + 0.5)) - _6971;
                                if ((isunordered(_6972, 0.0) || _6972 < 0.0))
                                {
                                    _16778++;
                                    continue;
                                }
                                float _7020 = float(_328._m29[_16593]._m4 + _16778);
                                int _16779;
                                float _16780;
                                _16780 = 0.0;
                                _16779 = -1;
                                float _16801;
                                for (; _16779 <= 1; _16780 = _16801, _16779++)
                                {
                                    _16801 = _16780;
                                    for (int _16799 = -1; _16799 <= 1; )
                                    {
                                        float4 _7047 = float4(_6955.xy + (float2(float(_16779), float(_16799)) * _6843), _7020, _6954);
                                        _16801 += _1854.sample_compare(_1854Smplr, _7047.xy, uint(rint(_7047.z)), _6954);
                                        _16799++;
                                        continue;
                                    }
                                }
                                float _7061 = _16780 * 0.111111111938953399658203125;
                                int _6992 = _16778 + 1;
                                bool _6998 = _328._m29[_16593]._m6 > 0.0;
                                float _16781;
                                if ((_6992 == _328._m29[_16593]._m3) && _6998)
                                {
                                    _16781 = mix(1.0, _7061, fast::clamp(_6972 / _328._m29[_16593]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16781 = _7061;
                                }
                                float _6868 = _6972 * 10.0;
                                bool _6870 = _6868 < 1.0;
                                bool _6877;
                                if (_6870)
                                {
                                    _6877 = _6992 < _328._m29[_16593]._m3;
                                }
                                else
                                {
                                    _6877 = _6870;
                                }
                                float _16791;
                                if (_6877)
                                {
                                    float4 _7086 = _328._m29[_16593]._m7[_6992] * float4(_3446._m0 + (_4453 * _328._m29[_16593]._m2[_6992 / 4][spvSMod(_6992, 4)]), 1.0);
                                    float _7089 = _7086.x * 0.5;
                                    float _7090 = _7089 + 0.5;
                                    float _7093 = _7086.y * 0.5;
                                    float _7094 = 0.5 - _7093;
                                    float _7096 = _7086.z;
                                    float3 _7097 = float3(_7090, _7094, _7096);
                                    float _7114 = fast::min(fast::min(_7090, _7094), fast::min(0.5 - _7089, _7093 + 0.5)) - _6971;
                                    float _16792;
                                    if (_7114 >= 0.0)
                                    {
                                        float _7162 = float(_328._m29[_16593]._m4 + _6992);
                                        int _16786;
                                        float _16787;
                                        _16787 = 0.0;
                                        _16786 = -1;
                                        float _16798;
                                        for (; _16786 <= 1; _16787 = _16798, _16786++)
                                        {
                                            _16798 = _16787;
                                            for (int _16796 = -1; _16796 <= 1; )
                                            {
                                                float4 _7189 = float4(_7097.xy + (float2(float(_16786), float(_16796)) * _6843), _7162, _7096);
                                                _16798 += _1854.sample_compare(_1854Smplr, _7189.xy, uint(rint(_7189.z)), _7096);
                                                _16796++;
                                                continue;
                                            }
                                        }
                                        float _7203 = _16787 * 0.111111111938953399658203125;
                                        float _16788;
                                        if (((_16778 + 2) == _328._m29[_16593]._m3) && _6998)
                                        {
                                            _16788 = mix(1.0, _7203, fast::clamp(_7114 / _328._m29[_16593]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _16788 = _7203;
                                        }
                                        _16792 = mix(_16788, _16781, _6868);
                                    }
                                    else
                                    {
                                        float _16793;
                                        if (_6998)
                                        {
                                            _16793 = mix(1.0, _16781, _6868);
                                        }
                                        else
                                        {
                                            _16793 = _16781;
                                        }
                                        _16792 = _16793;
                                    }
                                    _16791 = _16792;
                                }
                                else
                                {
                                    _16791 = _16781;
                                }
                                _16803 = _16791;
                                _16794 = true;
                                break;
                            }
                            else
                            {
                                _16803 = _16807;
                                _16794 = false;
                                break;
                            }
                        }
                        if (_16794)
                        {
                            _16802 = _16803;
                            break;
                        }
                        _16802 = 1.0;
                        break;
                    } while(false);
                    float _6718 = _16820 * _16802;
                    if (_6718 <= 0.0)
                    {
                        _17576 = _16802;
                        _17431 = _16595;
                        _17430 = _16594;
                        continue;
                    }
                    float3 _7223 = (_328._m29[_16593]._m1.xyz * _328._m29[_16593]._m1.w) * _328._m13;
                    float3 _7236 = powr(fast::max(mix(float3(dot(_7223, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7223, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _17576 = _16802;
                    _17431 = _16595 + ((_7236 * _16775) * _6718);
                    _17430 = _16594 + (((_7236 * _6718) * _15009.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6672 + _3451), _16525)), _16524.w));
                }
                _16602 = _16594;
                _16597 = _16595;
                _16596 = _4507;
            }
            else
            {
                _16602 = float3(0.0);
                _16597 = float3(0.0);
                _16596 = float3(0.0);
            }
            float3 _16611;
            float3 _16612;
            float3 _16613;
            if (_4056 > 0.0)
            {
                float3 _4094 = float3(_4056);
                bool _7288;
                if (_3466)
                {
                    _7288 = (_1002._m7 & 120) == 0;
                }
                else
                {
                    _7288 = _3466;
                }
                float3 _7291 = fast::normalize(_3446._m1);
                float3 _16599;
                _16599 = float3(0.0);
                float3 _17432;
                for (int _16598 = 0; _16598 < _328._m27; _16599 = _17432, _16598++)
                {
                    float _7304 = dot(_328._m29[_16598]._m0.xyz, _7291);
                    float _16753;
                    if (_7288)
                    {
                        _16753 = fast::max(0.0, _7304);
                    }
                    else
                    {
                        _16753 = abs(_7304);
                    }
                    if (_16753 <= 0.0)
                    {
                        _17432 = _16599;
                        continue;
                    }
                    float _16755;
                    if (_328._m29[_16598]._m5 > 0.0)
                    {
                        _16755 = mix(1.0, _1739.sample(_1739Smplr, (((_3446._m0.xy + (_328._m41.xy * (_328._m41.z - _3446._m0.z))) - _328._m40.xy) * _328._m40.zw), level(0.0)).x, _328._m29[_16598]._m5 * fast::clamp(1.0 - ((_3446._m0.z - _328._m41.z) * _328._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _16755 = 1.0;
                    }
                    float _16768;
                    if (_16755 > 0.0)
                    {
                        float _16758;
                        do
                        {
                            int _7420 = _328._m29[_16598]._m3 - 1;
                            if (_7420 < 0)
                            {
                                _16758 = 1.0;
                                break;
                            }
                            float4 _7501 = _328._m29[_16598]._m7[_7420] * float4(_3446._m0 + (_7291 * _328._m29[_16598]._m2[_7420 / 4][spvSMod(_7420, 4)]), 1.0);
                            float _7504 = _7501.x * 0.5;
                            float _7505 = _7504 + 0.5;
                            float _7508 = _7501.y * 0.5;
                            float _7509 = 0.5 - _7508;
                            float _7511 = _7501.z;
                            float _7529 = fast::min(fast::min(_7505, _7509), fast::min(0.5 - _7504, _7508 + 0.5)) - ((float2(1.0) / float2(int3(_1854.get_width(), _1854.get_height(), _1854.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_7529, 0.0) || _7529 < 0.0))
                            {
                                _16758 = 1.0;
                                break;
                            }
                            float4 _7456 = float4(_7505, _7509, float(_328._m29[_16598]._m4 + _7420), _7511);
                            float _7458 = _1854.sample_compare(_1854Smplr, _7456.xy, uint(rint(_7456.z)), _7511);
                            float _16757;
                            if (_328._m29[_16598]._m6 > 0.0)
                            {
                                _16757 = mix(1.0, _7458, fast::clamp(_7529 / _328._m29[_16598]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _16757 = _7458;
                            }
                            _16758 = _16757;
                            break;
                        } while(false);
                        _16768 = _16755 * _16758;
                    }
                    else
                    {
                        _16768 = _16755;
                    }
                    float3 _7551 = (_328._m29[_16598]._m1.xyz * _328._m29[_16598]._m1.w) * _328._m13;
                    _17432 = _16599 + ((powr(fast::max(mix(float3(dot(_7551, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7551, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _16753) * _16768);
                }
                _16613 = mix(_16596, _3446._m9, _4094);
                _16612 = mix(_16597, _3446._m10 + _16599, _4094);
                _16611 = _16602 * (1.0 - _4056);
            }
            else
            {
                _16613 = _16596;
                _16612 = _16597;
                _16611 = _16602;
            }
            bool _7581;
            float _16661;
            do
            {
                _7581 = _328._m43.x <= 0.0;
                if (_7581)
                {
                    _16661 = 1.0;
                    break;
                }
                float4 _7591 = _328._m42 * float4(_3446._m0, 1.0);
                float _7593 = _7591.w;
                if (_7593 > 0.0)
                {
                    float2 _7610 = float2(((_7591.x / _7593) * 0.5) + 0.5, 0.5 - ((_7591.y / _7593) * 0.5));
                    bool _7613 = all(_7610 >= float2(0.0));
                    bool _7619;
                    if (_7613)
                    {
                        _7619 = all(_7610 <= float2(1.0));
                    }
                    else
                    {
                        _7619 = _7613;
                    }
                    if (_7619)
                    {
                        float4 _7623 = _1487.sample(_1487Smplr, _7610, level(0.0));
                        if (abs(_7623.y - _7593) < ((0.02999999932944774627685546875 * _7593) + 0.0500000007450580596923828125))
                        {
                            _16661 = _7623.x;
                            break;
                        }
                    }
                }
                float _16660;
                if (gl_FragCoord.z >= 0.89999997615814208984375)
                {
                    _16660 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                }
                else
                {
                    _16660 = gl_FragCoord.z;
                }
                float _7669 = (_328._m9.x * _328._m9.y) / ((_16660 * (_328._m9.y - _328._m9.x)) + _328._m9.x);
                float4 _7678 = _1487.sample(_1487Smplr, (gl_FragCoord.xy / float2(_328._m0.zw)), level(0.0));
                if (abs(_7678.y - _7669) < ((0.02999999932944774627685546875 * _7669) + 0.0500000007450580596923828125))
                {
                    _16661 = _7678.x;
                    break;
                }
                _16661 = 1.0;
                break;
            } while(false);
            float4 _3586 = out.m_3440;
            float3 _7715 = powr(fast::max((powr(fast::max(_3586.xyz, float3(0.0)), float3(2.2000000476837158203125)) * (((_16613 * (1.0 - (in.m_3382 * _328._m16))) * _16661) + _16612)) + _16611, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3440.x = _7715.x;
            out.m_3440.y = _7715.y;
            out.m_3440.z = _7715.z;
            float4 _3599 = out.m_3440;
            float _7723 = _328._m6.w * _328._m34;
            float3 _7797 = transpose(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz)) * _328._m2[3].xyz;
            float3 _7798 = -_7797;
            float _7750 = _7798.z;
            float _7754 = fast::min(_7750, _3446._m0.z);
            float _7758 = fast::max(_7750, _3446._m0.z);
            float _7761 = _7758 - _7754;
            float _16742;
            if (_7761 > 1.0)
            {
                _16742 = ((fast::min(_7758, _328._m35) - fast::min(_7754, _328._m35)) + (_328._m37 * (exp((-fast::max(fast::max(_7754, _328._m35) - _328._m35, 0.0)) / _328._m37) - exp((-fast::max(fast::max(_7758, _328._m35) - _328._m35, 0.0)) / _328._m37)))) / _7761;
            }
            else
            {
                _16742 = exp((-fast::max((0.5 * (_7754 + _7758)) - _328._m35, 0.0)) / _328._m37);
            }
            float3 _3612 = mix(_3599.xyz, _328._m6.xyz, float3(_7723 * smoothstep(_328._m7.x, fast::max(_328._m7.y, _328._m7.x + 1.0), _3456 * mix(_16742, 1.0, _328._m36))));
            out.m_3440.x = _3612.x;
            out.m_3440.y = _3612.y;
            out.m_3440.z = _3612.z;
            if (_328._m43.z > 0.0)
            {
                float _16744;
                do
                {
                    if (_7581)
                    {
                        _16744 = 1.0;
                        break;
                    }
                    float4 _7893 = _328._m42 * float4(_3446._m0, 1.0);
                    float _7895 = _7893.w;
                    if (_7895 > 0.0)
                    {
                        float2 _7912 = float2(((_7893.x / _7895) * 0.5) + 0.5, 0.5 - ((_7893.y / _7895) * 0.5));
                        bool _7915 = all(_7912 >= float2(0.0));
                        bool _7921;
                        if (_7915)
                        {
                            _7921 = all(_7912 <= float2(1.0));
                        }
                        else
                        {
                            _7921 = _7915;
                        }
                        if (_7921)
                        {
                            float4 _7925 = _1487.sample(_1487Smplr, _7912, level(0.0));
                            if (abs(_7925.y - _7895) < ((0.02999999932944774627685546875 * _7895) + 0.0500000007450580596923828125))
                            {
                                _16744 = _7925.x;
                                break;
                            }
                        }
                    }
                    float _16743;
                    if (gl_FragCoord.z >= 0.89999997615814208984375)
                    {
                        _16743 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                    }
                    else
                    {
                        _16743 = gl_FragCoord.z;
                    }
                    float _7971 = (_328._m9.x * _328._m9.y) / ((_16743 * (_328._m9.y - _328._m9.x)) + _328._m9.x);
                    float4 _7980 = _1487.sample(_1487Smplr, (gl_FragCoord.xy / float2(_328._m0.zw)), level(0.0));
                    if (abs(_7980.y - _7971) < ((0.02999999932944774627685546875 * _7971) + 0.0500000007450580596923828125))
                    {
                        _16744 = _7980.x;
                        break;
                    }
                    _16744 = 1.0;
                    break;
                } while(false);
                out.m_3440.x = _16744;
                out.m_3440.y = _16744;
                out.m_3440.z = _16744;
            }
            float _16749;
            do
            {
                if (_328._m6.w <= 0.0)
                {
                    _16749 = 0.0;
                    break;
                }
                float _16745;
                do
                {
                    if (_328._m28.y <= 0.0)
                    {
                        _16745 = 0.0;
                        break;
                    }
                    _16745 = smoothstep(_328._m28.x, fast::max(_328._m28.y, _328._m28.x + 1.0), distance(_7798, _3446._m0));
                    break;
                } while(false);
                float _16748;
                do
                {
                    if (_328._m7.w <= 0.0)
                    {
                        _16748 = 0.0;
                        break;
                    }
                    float _16747;
                    _16747 = 0.0;
                    for (int _16746 = 0; _16746 < 16; )
                    {
                        float2 _8095 = mix(_7798.xy, _3446._m0.xy, float2((float(_16746) + 0.5) * 0.0625));
                        float2 _8106 = fast::min(_8095 - _328._m8.xy, _328._m8.zw - _8095);
                        _16747 += (1.0 - smoothstep(0.0, _328._m7.w, fast::min(_8106.x, _8106.y)));
                        _16746++;
                        continue;
                    }
                    _16748 = 1.0 - exp(-(((_16747 * 0.375) * distance(_7798.xy, _3446._m0.xy)) / _328._m7.w));
                    break;
                } while(false);
                _16749 = _328._m6.w * fast::max(_16745, _16748);
                break;
            } while(false);
            if (_16749 > 0.0)
            {
                float4 _3644 = out.m_3440;
                float3 _8146 = fast::normalize(_3446._m0 + _7797);
                float4 _8180 = _901.sample(_901Smplr, float3(-_8146.x, _8146.yz));
                float _8203 = fast::max(dot(_8146, _328._m31.xyz), 0.0);
                float _8207 = 1.0 - abs(_8146.z);
                float _16751;
                do
                {
                    if (_328._m7.z <= 0.0)
                    {
                        _16751 = 0.0;
                        break;
                    }
                    float3 _8262 = fast::normalize(_8146);
                    float _8264 = _8262.z;
                    float _16750;
                    if (_8264 > 0.0)
                    {
                        _16750 = fast::clamp((fast::max(_328._m35 - _7750, 0.0) + (_328._m37 * exp((-fast::max(fast::max(_7750, _328._m35) - _328._m35, 0.0)) / _328._m37))) / (_8264 * _328._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _16750 = 1.0;
                    }
                    _16751 = (_7723 * (1.0 - smoothstep(0.0, _328._m7.z, _8264))) * mix(_16750, 1.0, _328._m36);
                    break;
                } while(false);
                float3 _3652 = mix(_3644.xyz, mix((_8180.xyz * _328._m30.xyz) + (_328._m33.xyz * ((((((_8203 * _8203) * _8203) * _8203) * _8207) * _8207) + (0.5 * powr(_8203, 64.0)))), _328._m6.xyz, float3(fast::max(_16751, _328._m6.w * _328._m30.w))), float3(_16749));
                out.m_3440.x = _3652.x;
                out.m_3440.y = _3652.y;
                out.m_3440.z = _3652.z;
            }
        }
        else
        {
            float4 _15592;
            if ((_1002._m14 & 33554432) == 33554432)
            {
                float3 _8394 = transpose(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz)) * _328._m2[3].xyz;
                float3 _8395 = -_8394;
                float3 _8350 = fast::normalize(_3446._m0 + _8394);
                float3 _8355 = faceforward(fast::normalize(_3446._m1), _8350, _3446._m1);
                float _8360 = fast::clamp(1.0 + dot(_8355, _8350), 0.0, 1.0);
                float3 _8363 = reflect(_8350, _8355);
                float4 _8411 = _901.sample(_901Smplr, float3(-_8363.x, _8363.yz));
                float _8434 = fast::max(dot(_8363, _328._m31.xyz), 0.0);
                float _8438 = 1.0 - abs(_8363.z);
                float _15591;
                do
                {
                    if (_328._m7.z <= 0.0)
                    {
                        _15591 = 0.0;
                        break;
                    }
                    float3 _8493 = fast::normalize(_8363);
                    float _8495 = _8493.z;
                    float _15590;
                    if (_8495 > 0.0)
                    {
                        float _8499 = _8395.z;
                        _15590 = fast::clamp((fast::max(_328._m35 - _8499, 0.0) + (_328._m37 * exp((-fast::max(fast::max(_8499, _328._m35) - _328._m35, 0.0)) / _328._m37))) / (_8495 * _328._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _15590 = 1.0;
                    }
                    _15591 = ((_328._m6.w * _328._m34) * (1.0 - smoothstep(0.0, _328._m7.z, _8495))) * mix(_15590, 1.0, _328._m36);
                    break;
                } while(false);
                float3 _8422 = mix((_8411.xyz * _328._m30.xyz) + (_328._m33.xyz * ((((((_8434 * _8434) * _8434) * _8434) * _8438) * _8438) + (0.5 * powr(_8434, 64.0)))), _328._m6.xyz, float3(fast::max(_15591, _328._m6.w * _328._m30.w)));
                _15592 = float4(_8422, mix(0.07999999821186065673828125, 1.0, (((_8360 * _8360) * _8360) * _8360) * _8360)) * _3446._m8;
            }
            else
            {
                float4 _15589;
                do
                {
                    if ((_1002._m14 & 2048) == 2048)
                    {
                        _15589 = mix(_1117.sample(_1117Smplr, _3446._m6), _1121.sample(_1121Smplr, _3446._m6), float4(_1002._m21));
                        break;
                    }
                    _15589 = _1117.sample(_1117Smplr, _3446._m6);
                    break;
                } while(false);
                _15592 = _15589 * _3446._m8;
            }
            float4 _15595;
            if (_328._m26 == 2)
            {
                float3 _15593;
                do
                {
                    int3 _8657 = clamp(int3(floor(((_3446._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                    int _8684 = (((((_8657.z * int(_328._m5._m3.y)) + _8657.y) * int(_328._m5._m3.x)) + _8657.x) * 2) + 1;
                    if (_1330._m0[_8684] < 3)
                    {
                        _15593 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1330._m0[_8684] < 6)
                        {
                            _15593 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1330._m0[_8684] < 9)
                            {
                                _15593 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _15593 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _8606 = _15593 * (0.5 + dot(_15592.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15284 = _15592;
                _15284.x = _8606.x;
                _15284.y = _8606.y;
                _15284.z = _8606.z;
                _15595 = _15284;
            }
            else
            {
                _15595 = _15592;
            }
            out.m_3440 = _15595;
            if ((_1002._m14 & 65536) == 65536)
            {
                float _8729 = fast::clamp((_3456 - _328._m17) * 0.0078125, 0.0, 1.0);
                float3 _15795;
                float3 _15796;
                float3 _15801;
                if (_8729 < 1.0)
                {
                    float4 _15723;
                    float3 _15724;
                    if ((_1002._m14 & 131072) == 131072)
                    {
                        _15724 = fast::normalize(_3446._m3);
                        _15723 = float4(_15595.xyz, powr(1.0 + _1002._m11, 4.0));
                    }
                    else
                    {
                        float3 _8861 = float3(_3446._m6, 1.0);
                        float3 _8872 = float3(_1002._m9, _1002._m9, 1.0);
                        float3 _8896 = float3(_3446._m6, 2.0);
                        float4 _8897 = _978.sample(_978Smplr, _8896.xy, uint(rint(_8896.z)));
                        float2 _8929;
                        _8929.x = _978.calculate_clamped_lod(_978Smplr, _3446._m6);
                        _8929.y = _978.calculate_unclamped_lod(_978Smplr, _3446._m6);
                        float _8951 = powr(1.0 + (_1002._m11 * _8897.w), 4.0);
                        _15724 = fast::normalize(float3x3(_3446._m4, _3446._m5, _3446._m3) * (((_978.sample(_978Smplr, _8861.xy, uint(rint(_8861.z))).xyz * 2.0) - float3(1.0)) * _8872));
                        _15723 = float4(_8897.xyz * _1002._m10, _8951 * fast::min(1.0 / (1.0 + (_8951 * ((1.0 / fast::clamp(length(((_978.sample(_978Smplr, _8861.xy, uint(rint(_8861.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _8872), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_8951 * ((1.0 / fast::clamp(length(((_978.sample(_978Smplr, _8861.xy, uint(rint(_8861.z)), level(fast::max(1.0, _8929.x))).xyz * 2.0) - float3(1.0)) * _8872), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _9003 = powr(fast::max(_15723.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _15299;
                    _15299.x = _9003.x;
                    _15299.y = _9003.y;
                    _15299.z = _9003.z;
                    float _9011 = fract(sin(dot(_3446._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _8741 = sin(_9011);
                    float _8743 = cos(_9011);
                    float3 _9126 = fast::normalize(_3446._m1);
                    float _9147 = 0.5 * _9126.z;
                    float4 _9185 = _1419.sample(_1419Smplr, _3446._m7);
                    float4 _9192 = _1419.sample(_1419Smplr, _3446._m7);
                    float _9157 = fast::max(0.25, _9185.y) * (1.0 - (_9192.x * _328._m16));
                    float3 _15726;
                    _15726 = float3(0.0);
                    for (int _15725 = 0; _15725 < _328._m27; )
                    {
                        float3 _9245 = (_328._m29[_15725]._m1.xyz * _328._m29[_15725]._m1.w) * _328._m13;
                        _15726 += (powr(fast::max(mix(float3(dot(_9245, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9245, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_328._m29[_15725]._m0.z, 0.0));
                        _15725++;
                        continue;
                    }
                    float3 _9180 = (powr(fast::max((powr(float3(2.0) + _901.sample(_901Smplr, _9126, level(6.0)).xyz, float3(2.0)) * float3(_328._m12)) * _9157, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _9147)) + (((_15726 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_9157), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _9147));
                    float3 _15738;
                    float3 _15741;
                    if (_328._m23 == 0)
                    {
                        int3 _9286 = clamp(int3(floor(((_3446._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                        int _9307 = ((((_9286.z * int(_328._m5._m3.y)) + _9286.y) * int(_328._m5._m3.x)) + _9286.x) * 2;
                        int _9313 = _9307 + 1;
                        float3 _15739;
                        float3 _15742;
                        _15742 = float3(0.0);
                        _15739 = float3(0.0);
                        float3 _16442;
                        float3 _16443;
                        for (int _15727 = 0; _15727 < _1330._m0[_9313]; _15742 = _16443, _15739 = _16442, _15727++)
                        {
                            int _9056 = _1330._m0[_9307] + _15727;
                            do
                            {
                                float3 _9350 = _2935._m1[_1347._m0[_9056]]._m0.xyz - _3446._m0;
                                float _9359 = fast::clamp(1.0 - (length(_9350) / _2935._m1[_1347._m0[_9056]]._m0.w), 0.0, 1.0);
                                if (_9359 <= 0.0)
                                {
                                    _16443 = _15742;
                                    _16442 = _15739;
                                    break;
                                }
                                float3 _9373 = fast::normalize(_328._m2 * float4(_9350, 0.0)).xyz;
                                float _9388 = dot(_9373, _15724);
                                float _16290;
                                if ((((_1002._m7 & 112) != int(0u)) || ((_1002._m7 & 8) != int(0u))) || (_1002._m14 != 0))
                                {
                                    _16290 = abs(_9388);
                                }
                                else
                                {
                                    _16290 = fast::max(0.0, _9388);
                                }
                                if ((_9359 * _16290) <= 0.0)
                                {
                                    _16443 = _15742;
                                    _16442 = _15739;
                                    break;
                                }
                                float3 _9460 = (_2935._m1[_1347._m0[_9056]]._m1.xyz * _2935._m1[_1347._m0[_9056]]._m1.w) * _328._m13;
                                float3 _9473 = powr(fast::max(mix(float3(dot(_9460, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9460, float3(_328._m14)) * _9359, float3(0.0)), float3(2.2000000476837158203125));
                                float _16348;
                                do
                                {
                                    if (_2935._m1[_1347._m0[_9056]]._m2.x < 0.0)
                                    {
                                        _16348 = 1.0;
                                        break;
                                    }
                                    float2 _9536 = float2(int2(_2284.get_width(), _2284.get_height()));
                                    float2 _9543 = _2935._m1[_1347._m0[_9056]]._m2 / _9536;
                                    float3 _9553 = _3446._m0 - _2935._m1[_1347._m0[_9056]]._m0.xyz;
                                    float _9565 = ((_2935._m1[_1347._m0[_9056]]._m0.w * 3.0) * (length(_9553) / _2935._m1[_1347._m0[_9056]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _9587 = (_3446._m0 + ((_3446._m1 * _9565) * (1.0 - fast::max(dot(_3446._m1, fast::normalize(-_9553)), 0.0)))) - _2935._m1[_1347._m0[_9056]]._m0.xyz;
                                    float _9593 = length(_9587) / _2935._m1[_1347._m0[_9056]]._m0.w;
                                    float3 _9724 = abs(_9587);
                                    float _9726 = _9724.x;
                                    float _9728 = _9724.y;
                                    bool _9729 = _9726 >= _9728;
                                    bool _9737;
                                    if (_9729)
                                    {
                                        _9737 = _9726 >= _9724.z;
                                    }
                                    else
                                    {
                                        _9737 = _9729;
                                    }
                                    int _16293;
                                    if (_9737)
                                    {
                                        _16293 = (_9587.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _9763 = _9728 >= _9726;
                                        bool _9771;
                                        if (_9763)
                                        {
                                            _9771 = _9728 >= _9724.z;
                                        }
                                        else
                                        {
                                            _9771 = _9763;
                                        }
                                        int _16295;
                                        if (_9771)
                                        {
                                            _16295 = (_9587.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16295 = (_9587.z > 0.0) ? 4 : 5;
                                        }
                                        _16293 = _16295;
                                    }
                                    float3 _16298;
                                    float3 _16303;
                                    if (_16293 == 0)
                                    {
                                        _16303 = float3(0.0, -1.0, 0.0);
                                        _16298 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16299;
                                        float3 _16304;
                                        if (_16293 == 1)
                                        {
                                            _16304 = float3(0.0, -1.0, 0.0);
                                            _16299 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16300;
                                            float3 _16305;
                                            if (_16293 == 2)
                                            {
                                                _16305 = float3(0.0, 0.0, 1.0);
                                                _16300 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _9835 = _16293 == 3;
                                                float3 _16301;
                                                if (_9835)
                                                {
                                                    _16301 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16301 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16293 == 4));
                                                }
                                                _16305 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_9835));
                                                _16300 = _16301;
                                            }
                                            _16304 = _16305;
                                            _16299 = _16300;
                                        }
                                        _16303 = _16304;
                                        _16298 = _16299;
                                    }
                                    float2 _9605 = float2(0.5) / _9536;
                                    float2 _9608 = _9543 + _9605;
                                    float2 _9614 = (_9543 + float2(0.03125)) - _9605;
                                    float _9621 = _9359 * fast::clamp(1.0 - (_3456 * 0.00048828125), 0.0, 1.0);
                                    int _16308;
                                    if (_9621 > 0.300000011920928955078125)
                                    {
                                        _16308 = 1;
                                    }
                                    else
                                    {
                                        _16308 = (_9621 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _9634 = max(1, (_328._m18 / _16308));
                                    float _16310;
                                    _16310 = 0.0;
                                    float _9708;
                                    for (int _16309 = 0; _16309 < _9634; _16310 = _9708, _16309++)
                                    {
                                        float3 _9680 = _9587 + (((_16298 * ((_8743 * _2551[_16309].x) - (_8741 * _2551[_16309].y))) - (_16303 * ((_8741 * _2551[_16309].x) + (_8743 * _2551[_16309].y)))) * _9565);
                                        float3 _9852 = abs(_9680);
                                        float _9854 = _9852.x;
                                        float _9856 = _9852.y;
                                        bool _9857 = _9854 >= _9856;
                                        bool _9865;
                                        if (_9857)
                                        {
                                            _9865 = _9854 >= _9852.z;
                                        }
                                        else
                                        {
                                            _9865 = _9857;
                                        }
                                        float _16311;
                                        float _16316;
                                        float _16321;
                                        int _16326;
                                        if (_9865)
                                        {
                                            bool _9871 = _9680.x > 0.0;
                                            float _16312;
                                            if (_9871)
                                            {
                                                _16312 = -_9680.z;
                                            }
                                            else
                                            {
                                                _16312 = _9680.z;
                                            }
                                            _16326 = _9871 ? 0 : 1;
                                            _16321 = _9854;
                                            _16316 = -_9680.y;
                                            _16311 = _16312;
                                        }
                                        else
                                        {
                                            bool _9891 = _9856 >= _9854;
                                            bool _9899;
                                            if (_9891)
                                            {
                                                _9899 = _9856 >= _9852.z;
                                            }
                                            else
                                            {
                                                _9899 = _9891;
                                            }
                                            float _16313;
                                            float _16318;
                                            float _16323;
                                            int _16328;
                                            if (_9899)
                                            {
                                                bool _9905 = _9680.y > 0.0;
                                                float _16319;
                                                if (_9905)
                                                {
                                                    _16319 = _9680.z;
                                                }
                                                else
                                                {
                                                    _16319 = -_9680.z;
                                                }
                                                _16328 = _9905 ? 2 : 3;
                                                _16323 = _9856;
                                                _16318 = _16319;
                                                _16313 = _9680.x;
                                            }
                                            else
                                            {
                                                bool _9923 = _9680.z > 0.0;
                                                float _16315;
                                                if (_9923)
                                                {
                                                    _16315 = _9680.x;
                                                }
                                                else
                                                {
                                                    _16315 = -_9680.x;
                                                }
                                                _16328 = _9923 ? 4 : 5;
                                                _16323 = _9852.z;
                                                _16318 = -_9680.y;
                                                _16313 = _16315;
                                            }
                                            _16326 = _16328;
                                            _16321 = _16323;
                                            _16316 = _16318;
                                            _16311 = _16313;
                                        }
                                        float2 _9948 = (float2(_16311, _16316) / float2(2.0 * _16321)) + float2(0.5);
                                        _9948.y = 1.0 - _9948.y;
                                        float3 _9704 = float3(fast::clamp(_9543 + (_9948 * float2(0.03125)), _9608, _9614), _9593);
                                        float _16331;
                                        do
                                        {
                                            if (_16326 == 0)
                                            {
                                                _16331 = _2284.sample_compare(_2284Smplr, _9704.xy, _9593);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16326 == 1)
                                                {
                                                    _16331 = _2295.sample_compare(_2295Smplr, _9704.xy, _9593);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16326 == 2)
                                                    {
                                                        _16331 = _2306.sample_compare(_2306Smplr, _9704.xy, _9593);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16326 == 3)
                                                        {
                                                            _16331 = _2317.sample_compare(_2317Smplr, _9704.xy, _9593);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16326 == 4)
                                                            {
                                                                _16331 = _2328.sample_compare(_2328Smplr, _9704.xy, _9593);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16331 = _2335.sample_compare(_2335Smplr, _9704.xy, _9593);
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
                                        _9708 = _16310 + _16331;
                                    }
                                    _16348 = _16310 / float(_9634);
                                    break;
                                } while(false);
                                if (_16348 <= 0.0)
                                {
                                    _16443 = _15742;
                                    _16442 = _15739;
                                    break;
                                }
                                _16443 = _15742 + ((_9473 * _16290) * _16348);
                                _16442 = _15739 + (((_9473 * _16348) * _15299.xyz) * powr(fast::max(0.0, dot(fast::normalize(_9373 + _3451), _15724)), _15723.w));
                                break;
                            } while(false);
                        }
                        _15741 = _15742;
                        _15738 = _15739;
                    }
                    else
                    {
                        _15741 = float3(0.0);
                        _15738 = float3(0.0);
                    }
                    float3 _15737;
                    float3 _15740;
                    _15740 = _15741;
                    _15737 = _15738;
                    spvUnsafeArray<uint4, 4> _9024;
                    float3 _17252;
                    float3 _17253;
                    for (int _15728 = 0; _15728 < _2965._m0; _15740 = _17253, _15737 = _17252, _15728++)
                    {
                        _9024[0] = _2972._m0[0u];
                        _9024[1] = _2972._m0[1u];
                        _9024[2] = _2972._m0[2u];
                        _9024[3] = _2972._m0[3u];
                        if ((_9024[_15728 >> 7][(_15728 >> 5) & 3] & (1u << uint(_15728 & 31))) != 0u)
                        {
                            float3 _16262;
                            float3 _16263;
                            do
                            {
                                float3 _10074 = _2965._m1[_15728]._m0.xyz - _3446._m0;
                                float _10083 = fast::clamp(1.0 - (length(_10074) / _2965._m1[_15728]._m0.w), 0.0, 1.0);
                                if (_10083 <= 0.0)
                                {
                                    _16263 = _15740;
                                    _16262 = _15737;
                                    break;
                                }
                                float3 _10097 = fast::normalize(_328._m2 * float4(_10074, 0.0)).xyz;
                                float _10112 = dot(_10097, _15724);
                                float _16110;
                                if ((((_1002._m7 & 112) != int(0u)) || ((_1002._m7 & 8) != int(0u))) || (_1002._m14 != 0))
                                {
                                    _16110 = abs(_10112);
                                }
                                else
                                {
                                    _16110 = fast::max(0.0, _10112);
                                }
                                if ((_10083 * _16110) <= 0.0)
                                {
                                    _16263 = _15740;
                                    _16262 = _15737;
                                    break;
                                }
                                float3 _10184 = (_2965._m1[_15728]._m1.xyz * _2965._m1[_15728]._m1.w) * _328._m13;
                                float3 _10197 = powr(fast::max(mix(float3(dot(_10184, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10184, float3(_328._m14)) * _10083, float3(0.0)), float3(2.2000000476837158203125));
                                float _16168;
                                do
                                {
                                    if (_2965._m1[_15728]._m2.x < 0.0)
                                    {
                                        _16168 = 1.0;
                                        break;
                                    }
                                    float2 _10260 = float2(int2(_2284.get_width(), _2284.get_height()));
                                    float2 _10267 = _2965._m1[_15728]._m2 / _10260;
                                    float3 _10277 = _3446._m0 - _2965._m1[_15728]._m0.xyz;
                                    float _10289 = ((_2965._m1[_15728]._m0.w * 3.0) * (length(_10277) / _2965._m1[_15728]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10311 = (_3446._m0 + ((_3446._m1 * _10289) * (1.0 - fast::max(dot(_3446._m1, fast::normalize(-_10277)), 0.0)))) - _2965._m1[_15728]._m0.xyz;
                                    float _10317 = length(_10311) / _2965._m1[_15728]._m0.w;
                                    float3 _10448 = abs(_10311);
                                    float _10450 = _10448.x;
                                    float _10452 = _10448.y;
                                    bool _10453 = _10450 >= _10452;
                                    bool _10461;
                                    if (_10453)
                                    {
                                        _10461 = _10450 >= _10448.z;
                                    }
                                    else
                                    {
                                        _10461 = _10453;
                                    }
                                    int _16113;
                                    if (_10461)
                                    {
                                        _16113 = (_10311.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10487 = _10452 >= _10450;
                                        bool _10495;
                                        if (_10487)
                                        {
                                            _10495 = _10452 >= _10448.z;
                                        }
                                        else
                                        {
                                            _10495 = _10487;
                                        }
                                        int _16115;
                                        if (_10495)
                                        {
                                            _16115 = (_10311.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16115 = (_10311.z > 0.0) ? 4 : 5;
                                        }
                                        _16113 = _16115;
                                    }
                                    float3 _16118;
                                    float3 _16123;
                                    if (_16113 == 0)
                                    {
                                        _16123 = float3(0.0, -1.0, 0.0);
                                        _16118 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16119;
                                        float3 _16124;
                                        if (_16113 == 1)
                                        {
                                            _16124 = float3(0.0, -1.0, 0.0);
                                            _16119 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16120;
                                            float3 _16125;
                                            if (_16113 == 2)
                                            {
                                                _16125 = float3(0.0, 0.0, 1.0);
                                                _16120 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10559 = _16113 == 3;
                                                float3 _16121;
                                                if (_10559)
                                                {
                                                    _16121 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16121 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16113 == 4));
                                                }
                                                _16125 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10559));
                                                _16120 = _16121;
                                            }
                                            _16124 = _16125;
                                            _16119 = _16120;
                                        }
                                        _16123 = _16124;
                                        _16118 = _16119;
                                    }
                                    float2 _10329 = float2(0.5) / _10260;
                                    float2 _10332 = _10267 + _10329;
                                    float2 _10338 = (_10267 + float2(0.03125)) - _10329;
                                    float _10345 = _10083 * fast::clamp(1.0 - (_3456 * 0.00048828125), 0.0, 1.0);
                                    int _16128;
                                    if (_10345 > 0.300000011920928955078125)
                                    {
                                        _16128 = 1;
                                    }
                                    else
                                    {
                                        _16128 = (_10345 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10358 = max(1, (_328._m18 / _16128));
                                    float _16130;
                                    _16130 = 0.0;
                                    float _10432;
                                    for (int _16129 = 0; _16129 < _10358; _16130 = _10432, _16129++)
                                    {
                                        float3 _10404 = _10311 + (((_16118 * ((_8743 * _2551[_16129].x) - (_8741 * _2551[_16129].y))) - (_16123 * ((_8741 * _2551[_16129].x) + (_8743 * _2551[_16129].y)))) * _10289);
                                        float3 _10576 = abs(_10404);
                                        float _10578 = _10576.x;
                                        float _10580 = _10576.y;
                                        bool _10581 = _10578 >= _10580;
                                        bool _10589;
                                        if (_10581)
                                        {
                                            _10589 = _10578 >= _10576.z;
                                        }
                                        else
                                        {
                                            _10589 = _10581;
                                        }
                                        float _16131;
                                        float _16136;
                                        float _16141;
                                        int _16146;
                                        if (_10589)
                                        {
                                            bool _10595 = _10404.x > 0.0;
                                            float _16132;
                                            if (_10595)
                                            {
                                                _16132 = -_10404.z;
                                            }
                                            else
                                            {
                                                _16132 = _10404.z;
                                            }
                                            _16146 = _10595 ? 0 : 1;
                                            _16141 = _10578;
                                            _16136 = -_10404.y;
                                            _16131 = _16132;
                                        }
                                        else
                                        {
                                            bool _10615 = _10580 >= _10578;
                                            bool _10623;
                                            if (_10615)
                                            {
                                                _10623 = _10580 >= _10576.z;
                                            }
                                            else
                                            {
                                                _10623 = _10615;
                                            }
                                            float _16133;
                                            float _16138;
                                            float _16143;
                                            int _16148;
                                            if (_10623)
                                            {
                                                bool _10629 = _10404.y > 0.0;
                                                float _16139;
                                                if (_10629)
                                                {
                                                    _16139 = _10404.z;
                                                }
                                                else
                                                {
                                                    _16139 = -_10404.z;
                                                }
                                                _16148 = _10629 ? 2 : 3;
                                                _16143 = _10580;
                                                _16138 = _16139;
                                                _16133 = _10404.x;
                                            }
                                            else
                                            {
                                                bool _10647 = _10404.z > 0.0;
                                                float _16135;
                                                if (_10647)
                                                {
                                                    _16135 = _10404.x;
                                                }
                                                else
                                                {
                                                    _16135 = -_10404.x;
                                                }
                                                _16148 = _10647 ? 4 : 5;
                                                _16143 = _10576.z;
                                                _16138 = -_10404.y;
                                                _16133 = _16135;
                                            }
                                            _16146 = _16148;
                                            _16141 = _16143;
                                            _16136 = _16138;
                                            _16131 = _16133;
                                        }
                                        float2 _10672 = (float2(_16131, _16136) / float2(2.0 * _16141)) + float2(0.5);
                                        _10672.y = 1.0 - _10672.y;
                                        float3 _10428 = float3(fast::clamp(_10267 + (_10672 * float2(0.03125)), _10332, _10338), _10317);
                                        float _16151;
                                        do
                                        {
                                            if (_16146 == 0)
                                            {
                                                _16151 = _2284.sample_compare(_2284Smplr, _10428.xy, _10317);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16146 == 1)
                                                {
                                                    _16151 = _2295.sample_compare(_2295Smplr, _10428.xy, _10317);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16146 == 2)
                                                    {
                                                        _16151 = _2306.sample_compare(_2306Smplr, _10428.xy, _10317);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16146 == 3)
                                                        {
                                                            _16151 = _2317.sample_compare(_2317Smplr, _10428.xy, _10317);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16146 == 4)
                                                            {
                                                                _16151 = _2328.sample_compare(_2328Smplr, _10428.xy, _10317);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16151 = _2335.sample_compare(_2335Smplr, _10428.xy, _10317);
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
                                        _10432 = _16130 + _16151;
                                    }
                                    _16168 = _16130 / float(_10358);
                                    break;
                                } while(false);
                                if (_16168 <= 0.0)
                                {
                                    _16263 = _15740;
                                    _16262 = _15737;
                                    break;
                                }
                                _16263 = _15740 + ((_10197 * _16110) * _16168);
                                _16262 = _15737 + (((_10197 * _16168) * _15299.xyz) * powr(fast::max(0.0, dot(fast::normalize(_10097 + _3451), _15724)), _15723.w));
                                break;
                            } while(false);
                            _17253 = _16263;
                            _17252 = _16262;
                        }
                        else
                        {
                            _17253 = _15740;
                            _17252 = _15737;
                        }
                    }
                    float3 _15791;
                    do
                    {
                        float4 _10848 = _1404.sample(_1404Smplr, _3446._m7);
                        float3 _10856 = ((_10848.xyz * 2.0) - float3(1.0)) * _328._m15;
                        float _10774 = length(_10856);
                        if (_10774 == 0.0)
                        {
                            _15791 = _15740;
                            break;
                        }
                        float _10800 = _10774 * ((dot(_3446._m3, fast::normalize(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz) * _10856)) < (-0.25)) ? 0.25 : 1.0);
                        if (_10800 == 0.0)
                        {
                            _15791 = _15740;
                            break;
                        }
                        float3 _10816 = (_3446._m0 * 0.0500000007450580596923828125) + float3(float(_328._m11) * 0.0005000000237487256526947021484375);
                        float3 _10871 = floor(_10816);
                        float3 _10874 = _10816 - _10871;
                        float3 _10882 = (_10874 * _10874) * (float3(3.0) - (_10874 * 2.0));
                        float3 _10956 = fract(_10871 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10965 = _10956 + float3(dot(_10956, _10956.yxz + float3(19.1900005340576171875)));
                        float _10967 = _10965.x;
                        float _10969 = _10965.y;
                        float _10972 = _10965.z;
                        float3 _10999 = fract((_10871 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11008 = _10999 + float3(dot(_10999, _10999.yxz + float3(19.1900005340576171875)));
                        float _11010 = _11008.x;
                        float _11012 = _11008.y;
                        float _11015 = _11008.z;
                        float _10896 = _10882.x;
                        float3 _11042 = fract((_10871 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11051 = _11042 + float3(dot(_11042, _11042.yxz + float3(19.1900005340576171875)));
                        float _11053 = _11051.x;
                        float _11055 = _11051.y;
                        float _11058 = _11051.z;
                        float3 _11085 = fract((_10871 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11094 = _11085 + float3(dot(_11085, _11085.yxz + float3(19.1900005340576171875)));
                        float _11096 = _11094.x;
                        float _11098 = _11094.y;
                        float _11101 = _11094.z;
                        float _10914 = _10882.z;
                        float3 _11128 = fract((_10871 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11137 = _11128 + float3(dot(_11128, _11128.yxz + float3(19.1900005340576171875)));
                        float _11139 = _11137.x;
                        float _11141 = _11137.y;
                        float _11144 = _11137.z;
                        float3 _11171 = fract((_10871 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11180 = _11171 + float3(dot(_11171, _11171.yxz + float3(19.1900005340576171875)));
                        float _11182 = _11180.x;
                        float _11184 = _11180.y;
                        float _11187 = _11180.z;
                        float3 _11214 = fract((_10871 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11223 = _11214 + float3(dot(_11214, _11214.yxz + float3(19.1900005340576171875)));
                        float _11225 = _11223.x;
                        float _11227 = _11223.y;
                        float _11230 = _11223.z;
                        float3 _11257 = fract((_10871 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11266 = _11257 + float3(dot(_11257, _11257.yxz + float3(19.1900005340576171875)));
                        float _11268 = _11266.x;
                        float _11270 = _11266.y;
                        float _11273 = _11266.z;
                        float _10951 = mix(mix(mix(dot(_10874, float3(-1.0) + (fract(float3((_10967 + _10969) * _10972, (_10967 + _10972) * _10969, (_10969 + _10972) * _10967)) * 2.0)), dot(_10874 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_11010 + _11012) * _11015, (_11010 + _11015) * _11012, (_11012 + _11015) * _11010)) * 2.0)), _10896), mix(dot(_10874 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11053 + _11055) * _11058, (_11053 + _11058) * _11055, (_11055 + _11058) * _11053)) * 2.0)), dot(_10874 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11096 + _11098) * _11101, (_11096 + _11101) * _11098, (_11098 + _11101) * _11096)) * 2.0)), _10896), _10914), mix(mix(dot(_10874 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11139 + _11141) * _11144, (_11139 + _11144) * _11141, (_11141 + _11144) * _11139)) * 2.0)), dot(_10874 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11182 + _11184) * _11187, (_11182 + _11187) * _11184, (_11184 + _11187) * _11182)) * 2.0)), _10896), mix(dot(_10874 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_11225 + _11227) * _11230, (_11225 + _11230) * _11227, (_11227 + _11230) * _11225)) * 2.0)), dot(_10874 - float3(1.0), float3(-1.0) + (fract(float3((_11268 + _11270) * _11273, (_11268 + _11273) * _11270, (_11270 + _11273) * _11268)) * 2.0)), _10896), _10914), _10882.y);
                        _15791 = _15740 + fast::max(float3(0.0), ((_9180 + _15740) * _10800) * fast::clamp(powr(1.019999980926513671875 - abs(_10951), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _11318 = (_1002._m7 & 112) != int(0u);
                    bool _11322 = (_1002._m7 & 8) != int(0u);
                    bool _11325 = _1002._m14 != 0;
                    float3 _15793;
                    float3 _15794;
                    _15794 = _15791;
                    _15793 = _15737;
                    float3 _17266;
                    float3 _17267;
                    float _17412;
                    float _16023;
                    for (int _15792 = 0; _15792 < _328._m27; _16023 = _17412, _15794 = _17267, _15793 = _17266, _15792++)
                    {
                        float3 _11345 = fast::normalize(_328._m2 * float4(_328._m29[_15792]._m0.xyz, 0.0)).xyz;
                        float _11349 = dot(_11345, _15724);
                        float _15991;
                        if ((_11318 || _11322) || _11325)
                        {
                            _15991 = abs(_11349);
                        }
                        else
                        {
                            _15991 = fast::max(0.0, _11349);
                        }
                        if (_15991 <= 0.0)
                        {
                            _17412 = _16023;
                            _17267 = _15794;
                            _17266 = _15793;
                            continue;
                        }
                        float _16039;
                        if (_328._m29[_15792]._m5 > 0.0)
                        {
                            float _11464 = mix(1.0, _1739.sample(_1739Smplr, (((_3446._m0.xy + (_328._m41.xy * (_328._m41.z - _3446._m0.z))) - _328._m40.xy) * _328._m40.zw), level(0.0)).x, _328._m29[_15792]._m5 * fast::clamp(1.0 - ((_3446._m0.z - _328._m41.z) * _328._m41.w), 0.0, 1.0));
                            if (_11464 <= 0.0)
                            {
                                _17412 = _16023;
                                _17267 = _15794;
                                _17266 = _15793;
                                continue;
                            }
                            _16039 = _11464;
                        }
                        else
                        {
                            _16039 = 1.0;
                        }
                        float _16018;
                        do
                        {
                            if (_328._m29[_15792]._m3 == 0)
                            {
                                _16018 = 1.0;
                                break;
                            }
                            float2 _11516 = float2(1.0) / float2(int3(_1854.get_width(), _1854.get_height(), _1854.get_array_size()).xy);
                            bool _16010;
                            float _16019;
                            int _15994 = 0;
                            for (;;)
                            {
                                if (_15994 < _328._m29[_15792]._m3)
                                {
                                    int _11599 = _15994 / 4;
                                    int _11601 = spvSMod(_15994, 4);
                                    float4 _11617 = _328._m29[_15792]._m7[_15994] * float4(_3446._m0 + (_9126 * _328._m29[_15792]._m2[_11599][_11601]), 1.0);
                                    float _11620 = _11617.x * 0.5;
                                    float _11621 = _11620 + 0.5;
                                    float _11624 = _11617.y * 0.5;
                                    float _11625 = 0.5 - _11624;
                                    float _11627 = _11617.z;
                                    float3 _11628 = float3(_11621, _11625, _11627);
                                    float _11644 = _11516.x * 2.0;
                                    float _11645 = fast::min(fast::min(_11621, _11625), fast::min(0.5 - _11620, _11624 + 0.5)) - _11644;
                                    if ((isunordered(_11645, 0.0) || _11645 < 0.0))
                                    {
                                        _15994++;
                                        continue;
                                    }
                                    float _11693 = float(_328._m29[_15792]._m4 + _15994);
                                    int _15995;
                                    float _15996;
                                    _15996 = 0.0;
                                    _15995 = -1;
                                    float _16017;
                                    for (; _15995 <= 1; _15996 = _16017, _15995++)
                                    {
                                        _16017 = _15996;
                                        for (int _16015 = -1; _16015 <= 1; )
                                        {
                                            float4 _11720 = float4(_11628.xy + (float2(float(_15995), float(_16015)) * _11516), _11693, _11627);
                                            _16017 += _1854.sample_compare(_1854Smplr, _11720.xy, uint(rint(_11720.z)), _11627);
                                            _16015++;
                                            continue;
                                        }
                                    }
                                    float _11734 = _15996 * 0.111111111938953399658203125;
                                    int _11665 = _15994 + 1;
                                    bool _11671 = _328._m29[_15792]._m6 > 0.0;
                                    float _15997;
                                    if ((_11665 == _328._m29[_15792]._m3) && _11671)
                                    {
                                        _15997 = mix(1.0, _11734, fast::clamp(_11645 / _328._m29[_15792]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _15997 = _11734;
                                    }
                                    float _11541 = _11645 * 10.0;
                                    bool _11543 = _11541 < 1.0;
                                    bool _11550;
                                    if (_11543)
                                    {
                                        _11550 = _11665 < _328._m29[_15792]._m3;
                                    }
                                    else
                                    {
                                        _11550 = _11543;
                                    }
                                    float _16007;
                                    if (_11550)
                                    {
                                        float4 _11759 = _328._m29[_15792]._m7[_11665] * float4(_3446._m0 + (_9126 * _328._m29[_15792]._m2[_11665 / 4][spvSMod(_11665, 4)]), 1.0);
                                        float _11762 = _11759.x * 0.5;
                                        float _11763 = _11762 + 0.5;
                                        float _11766 = _11759.y * 0.5;
                                        float _11767 = 0.5 - _11766;
                                        float _11769 = _11759.z;
                                        float3 _11770 = float3(_11763, _11767, _11769);
                                        float _11787 = fast::min(fast::min(_11763, _11767), fast::min(0.5 - _11762, _11766 + 0.5)) - _11644;
                                        float _16008;
                                        if (_11787 >= 0.0)
                                        {
                                            float _11835 = float(_328._m29[_15792]._m4 + _11665);
                                            int _16002;
                                            float _16003;
                                            _16003 = 0.0;
                                            _16002 = -1;
                                            float _16014;
                                            for (; _16002 <= 1; _16003 = _16014, _16002++)
                                            {
                                                _16014 = _16003;
                                                for (int _16012 = -1; _16012 <= 1; )
                                                {
                                                    float4 _11862 = float4(_11770.xy + (float2(float(_16002), float(_16012)) * _11516), _11835, _11769);
                                                    _16014 += _1854.sample_compare(_1854Smplr, _11862.xy, uint(rint(_11862.z)), _11769);
                                                    _16012++;
                                                    continue;
                                                }
                                            }
                                            float _11876 = _16003 * 0.111111111938953399658203125;
                                            float _16004;
                                            if (((_15994 + 2) == _328._m29[_15792]._m3) && _11671)
                                            {
                                                _16004 = mix(1.0, _11876, fast::clamp(_11787 / _328._m29[_15792]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _16004 = _11876;
                                            }
                                            _16008 = mix(_16004, _15997, _11541);
                                        }
                                        else
                                        {
                                            float _16009;
                                            if (_11671)
                                            {
                                                _16009 = mix(1.0, _15997, _11541);
                                            }
                                            else
                                            {
                                                _16009 = _15997;
                                            }
                                            _16008 = _16009;
                                        }
                                        _16007 = _16008;
                                    }
                                    else
                                    {
                                        _16007 = _15997;
                                    }
                                    _16019 = _16007;
                                    _16010 = true;
                                    break;
                                }
                                else
                                {
                                    _16019 = _16023;
                                    _16010 = false;
                                    break;
                                }
                            }
                            if (_16010)
                            {
                                _16018 = _16019;
                                break;
                            }
                            _16018 = 1.0;
                            break;
                        } while(false);
                        float _11391 = _16039 * _16018;
                        if (_11391 <= 0.0)
                        {
                            _17412 = _16018;
                            _17267 = _15794;
                            _17266 = _15793;
                            continue;
                        }
                        float3 _11896 = (_328._m29[_15792]._m1.xyz * _328._m29[_15792]._m1.w) * _328._m13;
                        float3 _11909 = powr(fast::max(mix(float3(dot(_11896, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11896, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        _17412 = _16018;
                        _17267 = _15794 + ((_11909 * _15991) * _11391);
                        _17266 = _15793 + (((_11909 * _11391) * _15299.xyz) * powr(fast::max(0.0, dot(fast::normalize(_11345 + _3451), _15724)), _15723.w));
                    }
                    _15801 = _15793;
                    _15796 = _15794;
                    _15795 = _9180;
                }
                else
                {
                    _15801 = float3(0.0);
                    _15796 = float3(0.0);
                    _15795 = float3(0.0);
                }
                float3 _15810;
                float3 _15811;
                float3 _15812;
                if (_8729 > 0.0)
                {
                    float3 _8767 = float3(_8729);
                    bool _11961;
                    if (_3466)
                    {
                        _11961 = (_1002._m7 & 120) == 0;
                    }
                    else
                    {
                        _11961 = _3466;
                    }
                    float3 _11964 = fast::normalize(_3446._m1);
                    float3 _15798;
                    _15798 = float3(0.0);
                    float3 _17268;
                    for (int _15797 = 0; _15797 < _328._m27; _15798 = _17268, _15797++)
                    {
                        float _11977 = dot(_328._m29[_15797]._m0.xyz, _11964);
                        float _15969;
                        if (_11961)
                        {
                            _15969 = fast::max(0.0, _11977);
                        }
                        else
                        {
                            _15969 = abs(_11977);
                        }
                        if (_15969 <= 0.0)
                        {
                            _17268 = _15798;
                            continue;
                        }
                        float _15971;
                        if (_328._m29[_15797]._m5 > 0.0)
                        {
                            _15971 = mix(1.0, _1739.sample(_1739Smplr, (((_3446._m0.xy + (_328._m41.xy * (_328._m41.z - _3446._m0.z))) - _328._m40.xy) * _328._m40.zw), level(0.0)).x, _328._m29[_15797]._m5 * fast::clamp(1.0 - ((_3446._m0.z - _328._m41.z) * _328._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _15971 = 1.0;
                        }
                        float _15984;
                        if (_15971 > 0.0)
                        {
                            float _15974;
                            do
                            {
                                int _12093 = _328._m29[_15797]._m3 - 1;
                                if (_12093 < 0)
                                {
                                    _15974 = 1.0;
                                    break;
                                }
                                float4 _12174 = _328._m29[_15797]._m7[_12093] * float4(_3446._m0 + (_11964 * _328._m29[_15797]._m2[_12093 / 4][spvSMod(_12093, 4)]), 1.0);
                                float _12177 = _12174.x * 0.5;
                                float _12178 = _12177 + 0.5;
                                float _12181 = _12174.y * 0.5;
                                float _12182 = 0.5 - _12181;
                                float _12184 = _12174.z;
                                float _12202 = fast::min(fast::min(_12178, _12182), fast::min(0.5 - _12177, _12181 + 0.5)) - ((float2(1.0) / float2(int3(_1854.get_width(), _1854.get_height(), _1854.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_12202, 0.0) || _12202 < 0.0))
                                {
                                    _15974 = 1.0;
                                    break;
                                }
                                float4 _12129 = float4(_12178, _12182, float(_328._m29[_15797]._m4 + _12093), _12184);
                                float _12131 = _1854.sample_compare(_1854Smplr, _12129.xy, uint(rint(_12129.z)), _12184);
                                float _15973;
                                if (_328._m29[_15797]._m6 > 0.0)
                                {
                                    _15973 = mix(1.0, _12131, fast::clamp(_12202 / _328._m29[_15797]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _15973 = _12131;
                                }
                                _15974 = _15973;
                                break;
                            } while(false);
                            _15984 = _15971 * _15974;
                        }
                        else
                        {
                            _15984 = _15971;
                        }
                        float3 _12224 = (_328._m29[_15797]._m1.xyz * _328._m29[_15797]._m1.w) * _328._m13;
                        _17268 = _15798 + ((powr(fast::max(mix(float3(dot(_12224, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12224, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _15969) * _15984);
                    }
                    _15812 = mix(_15795, _3446._m9, _8767);
                    _15811 = mix(_15796, _3446._m10 + _15798, _8767);
                    _15810 = _15801 * (1.0 - _8729);
                }
                else
                {
                    _15812 = _15795;
                    _15811 = _15796;
                    _15810 = _15801;
                }
                float _15860;
                do
                {
                    if (_328._m43.x <= 0.0)
                    {
                        _15860 = 1.0;
                        break;
                    }
                    float4 _12264 = _328._m42 * float4(_3446._m0, 1.0);
                    float _12266 = _12264.w;
                    if (_12266 > 0.0)
                    {
                        float2 _12283 = float2(((_12264.x / _12266) * 0.5) + 0.5, 0.5 - ((_12264.y / _12266) * 0.5));
                        bool _12286 = all(_12283 >= float2(0.0));
                        bool _12292;
                        if (_12286)
                        {
                            _12292 = all(_12283 <= float2(1.0));
                        }
                        else
                        {
                            _12292 = _12286;
                        }
                        if (_12292)
                        {
                            float4 _12296 = _1487.sample(_1487Smplr, _12283, level(0.0));
                            if (abs(_12296.y - _12266) < ((0.02999999932944774627685546875 * _12266) + 0.0500000007450580596923828125))
                            {
                                _15860 = _12296.x;
                                break;
                            }
                        }
                    }
                    float _15859;
                    if (gl_FragCoord.z >= 0.89999997615814208984375)
                    {
                        _15859 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                    }
                    else
                    {
                        _15859 = gl_FragCoord.z;
                    }
                    float _12342 = (_328._m9.x * _328._m9.y) / ((_15859 * (_328._m9.y - _328._m9.x)) + _328._m9.x);
                    float4 _12351 = _1487.sample(_1487Smplr, (gl_FragCoord.xy / float2(_328._m0.zw)), level(0.0));
                    if (abs(_12351.y - _12342) < ((0.02999999932944774627685546875 * _12342) + 0.0500000007450580596923828125))
                    {
                        _15860 = _12351.x;
                        break;
                    }
                    _15860 = 1.0;
                    break;
                } while(false);
                float4 _3738 = out.m_3440;
                float3 _12388 = powr(fast::max((powr(fast::max(_3738.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), ((_15812 * (1.0 - (in.m_3382 * _328._m16))) * _15860) + _15811, float3(_1002._m19))) + (_15810 * _1002._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3440.x = _12388.x;
                out.m_3440.y = _12388.y;
                out.m_3440.z = _12388.z;
            }
            if ((_1002._m14 & 262144) == 262144)
            {
                float4 _3764 = out.m_3440;
                float3 _3766 = _3764.xyz + (_15595.xyz * _1002._m20);
                out.m_3440.x = _3766.x;
                out.m_3440.y = _3766.y;
                out.m_3440.z = _3766.z;
            }
            float4 _3774 = out.m_3440;
            float4 _15967;
            do
            {
                float _12521 = _328._m6.w * _328._m34;
                float3 _12595 = transpose(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz)) * _328._m2[3].xyz;
                float3 _12596 = -_12595;
                float _12548 = _12596.z;
                float _12552 = fast::min(_12548, _3446._m0.z);
                float _12556 = fast::max(_12548, _3446._m0.z);
                float _12559 = _12556 - _12552;
                float _15944;
                if (_12559 > 1.0)
                {
                    _15944 = ((fast::min(_12556, _328._m35) - fast::min(_12552, _328._m35)) + (_328._m37 * (exp((-fast::max(fast::max(_12552, _328._m35) - _328._m35, 0.0)) / _328._m37) - exp((-fast::max(fast::max(_12556, _328._m35) - _328._m35, 0.0)) / _328._m37)))) / _12559;
                }
                else
                {
                    _15944 = exp((-fast::max((0.5 * (_12552 + _12556)) - _328._m35, 0.0)) / _328._m37);
                }
                float _12535 = _12521 * smoothstep(_328._m7.x, fast::max(_328._m7.y, _328._m7.x + 1.0), _3456 * mix(_15944, 1.0, _328._m36));
                float _15949;
                do
                {
                    if (_328._m6.w <= 0.0)
                    {
                        _15949 = 0.0;
                        break;
                    }
                    float _15945;
                    do
                    {
                        if (_328._m28.y <= 0.0)
                        {
                            _15945 = 0.0;
                            break;
                        }
                        _15945 = smoothstep(_328._m28.x, fast::max(_328._m28.y, _328._m28.x + 1.0), distance(_12596, _3446._m0));
                        break;
                    } while(false);
                    float _15948;
                    do
                    {
                        if (_328._m7.w <= 0.0)
                        {
                            _15948 = 0.0;
                            break;
                        }
                        float _15947;
                        _15947 = 0.0;
                        for (int _15946 = 0; _15946 < 16; )
                        {
                            float2 _12763 = mix(_12596.xy, _3446._m0.xy, float2((float(_15946) + 0.5) * 0.0625));
                            float2 _12774 = fast::min(_12763 - _328._m8.xy, _328._m8.zw - _12763);
                            _15947 += (1.0 - smoothstep(0.0, _328._m7.w, fast::min(_12774.x, _12774.y)));
                            _15946++;
                            continue;
                        }
                        _15948 = 1.0 - exp(-(((_15947 * 0.375) * distance(_12596.xy, _3446._m0.xy)) / _328._m7.w));
                        break;
                    } while(false);
                    _15949 = _328._m6.w * fast::max(_15945, _15948);
                    break;
                } while(false);
                float _15956;
                if ((_1002._m14 & 16777216) == 16777216)
                {
                    _15956 = 1.0 - smoothstep(_1002._m24, _1002._m25, _3456);
                }
                else
                {
                    _15956 = 1.0;
                }
                if ((_1002._m14 & 67108864) == 67108864)
                {
                    float3 _12430 = mix(_3774.xyz, _328._m6.xyz, float3(_12535));
                    float4 _15546;
                    _15546.x = _12430.x;
                    _15546.y = _12430.y;
                    _15546.z = _12430.z;
                    float3 _12814 = fast::normalize(_3446._m0 + _12595);
                    float4 _12848 = _901.sample(_901Smplr, float3(-_12814.x, _12814.yz));
                    float _12871 = fast::max(dot(_12814, _328._m31.xyz), 0.0);
                    float _12875 = 1.0 - abs(_12814.z);
                    float _15962;
                    do
                    {
                        if (_328._m7.z <= 0.0)
                        {
                            _15962 = 0.0;
                            break;
                        }
                        float3 _12930 = fast::normalize(_12814);
                        float _12932 = _12930.z;
                        float _15961;
                        if (_12932 > 0.0)
                        {
                            _15961 = fast::clamp((fast::max(_328._m35 - _12548, 0.0) + (_328._m37 * exp((-fast::max(fast::max(_12548, _328._m35) - _328._m35, 0.0)) / _328._m37))) / (_12932 * _328._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15961 = 1.0;
                        }
                        _15962 = (_12521 * (1.0 - smoothstep(0.0, _328._m7.z, _12932))) * mix(_15961, 1.0, _328._m36);
                        break;
                    } while(false);
                    _15967 = float4(mix(_15546.xyz, mix((_12848.xyz * _328._m30.xyz) + (_328._m33.xyz * ((((((_12871 * _12871) * _12871) * _12871) * _12875) * _12875) + (0.5 * powr(_12871, 64.0)))), _328._m6.xyz, float3(fast::max(_15962, _328._m6.w * _328._m30.w))), float3(_15949)), _3774.w * _15956);
                    break;
                }
                float4 _15968;
                if (_1002._m26 < 0.0)
                {
                    if (_15956 < 0.5)
                    {
                        discard_fragment();
                    }
                    float3 _12471 = mix(_3774.xyz, _328._m6.xyz, float3(_12535));
                    float4 _15568 = _3774;
                    _15568.x = _12471.x;
                    _15568.y = _12471.y;
                    _15568.z = _12471.z;
                    float3 _13015 = fast::normalize(_3446._m0 + _12595);
                    float4 _13049 = _901.sample(_901Smplr, float3(-_13015.x, _13015.yz));
                    float _13072 = fast::max(dot(_13015, _328._m31.xyz), 0.0);
                    float _13076 = 1.0 - abs(_13015.z);
                    float _15958;
                    do
                    {
                        if (_328._m7.z <= 0.0)
                        {
                            _15958 = 0.0;
                            break;
                        }
                        float3 _13131 = fast::normalize(_13015);
                        float _13133 = _13131.z;
                        float _15957;
                        if (_13133 > 0.0)
                        {
                            _15957 = fast::clamp((fast::max(_328._m35 - _12548, 0.0) + (_328._m37 * exp((-fast::max(fast::max(_12548, _328._m35) - _328._m35, 0.0)) / _328._m37))) / (_13133 * _328._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15957 = 1.0;
                        }
                        _15958 = (_12521 * (1.0 - smoothstep(0.0, _328._m7.z, _13133))) * mix(_15957, 1.0, _328._m36);
                        break;
                    } while(false);
                    float3 _12484 = mix(_15568.xyz, mix((_13049.xyz * _328._m30.xyz) + (_328._m33.xyz * ((((((_13072 * _13072) * _13072) * _13072) * _13076) * _13076) + (0.5 * powr(_13072, 64.0)))), _328._m6.xyz, float3(fast::max(_15958, _328._m6.w * _328._m30.w))), float3(_15949));
                    float4 _15581 = _15568;
                    _15581.x = _12484.x;
                    _15581.y = _12484.y;
                    _15581.z = _12484.z;
                    _15968 = _15581;
                }
                else
                {
                    _15968 = mix(float4(_1002._m26, _1002._m26, _1002._m26, _1002._m27), _3774, float4(((1.0 - _12535) * (1.0 - _15949)) * _15956));
                }
                _15967 = _15968;
                break;
            } while(false);
            out.m_3440 = _15967;
        }
        if (_328._m26 == 1)
        {
            float3 _16752;
            do
            {
                int3 _13260 = clamp(int3(floor(((_3446._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                int _13287 = (((((_13260.z * int(_328._m5._m3.y)) + _13260.y) * int(_328._m5._m3.x)) + _13260.x) * 2) + 1;
                if (_1330._m0[_13287] < 3)
                {
                    _16752 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1330._m0[_13287] < 6)
                    {
                        _16752 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1330._m0[_13287] < 9)
                        {
                            _16752 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _16752 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3440.x = _16752.x;
            out.m_3440.y = _16752.y;
            out.m_3440.z = _16752.z;
        }
        break;
    } while(false);
    return out;
}

