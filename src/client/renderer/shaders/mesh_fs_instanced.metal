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
    float4 _m42;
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

struct _2941
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _2943
{
    int _m0;
    _2941 _m1[1];
};

struct _2973
{
    int _m0;
    _2941 _m1[1];
};

struct _2980
{
    uint4 _m0[4];
    float _m1;
};

constant float _15632 = {};
constant float4 _17650 = {};

constant spvUnsafeArray<float2, 16> _2562 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3447 [[color(0)]];
    float m_3408 [[color(1)]];
};

struct main0_in
{
    float3 m_3453_m0 [[user(locn0)]];
    float3 m_3453_m1 [[user(locn1)]];
    float3 m_3453_m2 [[user(locn2)]];
    float3 m_3453_m3 [[user(locn3)]];
    float3 m_3453_m4 [[user(locn4)]];
    float3 m_3453_m5 [[user(locn5)]];
    float2 m_3453_m6 [[user(locn6)]];
    float3 m_3453_m7 [[user(locn7)]];
    float4 m_3453_m8 [[user(locn8)]];
    float3 m_3453_m9 [[user(locn9)]];
    float3 m_3453_m10 [[user(locn10)]];
    float m_3453_m11 [[user(locn11)]];
    float m_3411 [[user(locn12), flat]];
    float m_3392 [[user(locn13)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _326& _328 [[buffer(0)]], constant _2980& _2982 [[buffer(1)]], constant _1001& _1003 [[buffer(2)]], const device _2943& _2945 [[buffer(3)]], const device _2973& _2975 [[buffer(4)]], const device _1324& _1326 [[buffer(5)]], const device _1341& _1343 [[buffer(6)]], texture2d_array<float> _978 [[texture(0)]], depth2d<float> _2295 [[texture(1)]], depth2d<float> _2306 [[texture(2)]], depth2d<float> _2317 [[texture(3)]], depth2d<float> _2328 [[texture(4)]], depth2d<float> _2339 [[texture(5)]], depth2d<float> _2346 [[texture(6)]], texture3d<float> _1400 [[texture(7)]], texture3d<float> _1415 [[texture(8)]], texturecube<float> _901 [[texture(9)]], texture2d<float> _1118 [[texture(10)]], texture2d<float> _1122 [[texture(11)]], depth2d_array<float> _1865 [[texture(12)]], texture2d<float> _1750 [[texture(13)]], texture2d<float> _1477 [[texture(14)]], sampler _978Smplr [[sampler(0)]], sampler _2295Smplr [[sampler(1)]], sampler _2306Smplr [[sampler(2)]], sampler _2317Smplr [[sampler(3)]], sampler _2328Smplr [[sampler(4)]], sampler _2339Smplr [[sampler(5)]], sampler _2346Smplr [[sampler(6)]], sampler _1400Smplr [[sampler(7)]], sampler _1415Smplr [[sampler(8)]], sampler _901Smplr [[sampler(9)]], sampler _1118Smplr [[sampler(10)]], sampler _1122Smplr [[sampler(11)]], sampler _1865Smplr [[sampler(12)]], sampler _1750Smplr [[sampler(13)]], sampler _1477Smplr [[sampler(14)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _257 _3453 = {};
    _3453._m0 = in.m_3453_m0;
    _3453._m1 = in.m_3453_m1;
    _3453._m2 = in.m_3453_m2;
    _3453._m3 = in.m_3453_m3;
    _3453._m4 = in.m_3453_m4;
    _3453._m5 = in.m_3453_m5;
    _3453._m6 = in.m_3453_m6;
    _3453._m7 = in.m_3453_m7;
    _3453._m8 = in.m_3453_m8;
    _3453._m9 = in.m_3453_m9;
    _3453._m10 = in.m_3453_m10;
    _3453._m11 = in.m_3453_m11;
    do
    {
        out.m_3408 = gl_FragCoord.z;
        bool _3413 = in.m_3411 > 0.0;
        bool _3422;
        if (_3413)
        {
            _3422 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) < in.m_3411;
        }
        else
        {
            _3422 = _3413;
        }
        if (_3422)
        {
            discard_fragment();
        }
        bool _3427 = in.m_3411 < 0.0;
        bool _3437;
        if (_3427)
        {
            _3437 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) >= (1.0 + in.m_3411);
        }
        else
        {
            _3437 = _3427;
        }
        if (_3437)
        {
            discard_fragment();
        }
        if (_328._m25 != 0)
        {
            out.m_3447 = float4(1.0);
            break;
        }
        float3 _3458 = fast::normalize(-_3453._m2);
        float _3463 = length(_3453._m2);
        bool _3473 = _1003._m14 == 0;
        if (_3473)
        {
            float3 _3907 = float3(_3453._m6, 0.0);
            float4 _3908 = _978.sample(_978Smplr, _3907.xy, uint(rint(_3907.z)));
            float4 _16462;
            do
            {
                if (int3(_978.get_width(), _978.get_height(), _978.get_array_size()).z < 4)
                {
                    _16462 = float4(0.0);
                    break;
                }
                float3 _3925 = float3(_3453._m6, 3.0);
                _16462 = _978.sample(_978Smplr, _3925.xy, uint(rint(_3925.z)));
                break;
            } while(false);
            float3 _3493 = _3908.xyz * (1.0 - _16462.w);
            _3908.x = _3493.x;
            _3908.y = _3493.y;
            _3908.z = _3493.z;
            float3 _3512 = _3908.xyz + ((_1003._m33[0] * _16462.x).xyz * _16462.w);
            float4 _15012 = _3908;
            _15012.x = _3512.x;
            _15012.y = _3512.y;
            _15012.z = _3512.z;
            float3 _3531 = _15012.xyz + ((_1003._m33[1] * _16462.y).xyz * _16462.w);
            float4 _15020 = _15012;
            _15020.x = _3531.x;
            _15020.y = _3531.y;
            _15020.z = _3531.z;
            float3 _3550 = _15020.xyz + ((_1003._m33[2] * _16462.z).xyz * _16462.w);
            float4 _15028 = _15020;
            _15028.x = _3550.x;
            _15028.y = _3550.y;
            _15028.z = _3550.z;
            float4 _16466;
            if (_328._m26 == 2)
            {
                float3 _16464;
                do
                {
                    int3 _3988 = clamp(int3(floor(((_3453._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                    int _4015 = (((((_3988.z * int(_328._m5._m3.y)) + _3988.y) * int(_328._m5._m3.x)) + _3988.x) * 2) + 1;
                    if (_1326._m0[_4015] < 3)
                    {
                        _16464 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1326._m0[_4015] < 6)
                        {
                            _16464 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1326._m0[_4015] < 9)
                            {
                                _16464 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _16464 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _3937 = _16464 * (0.5 + dot(_15028.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15037 = _15028;
                _15037.x = _3937.x;
                _15037.y = _3937.y;
                _15037.z = _3937.z;
                _16466 = _15037;
            }
            else
            {
                _16466 = _15028;
            }
            out.m_3447 = _16466 * _3453._m8;
            float _4057 = fast::clamp((_3463 - _328._m17) * 0.0078125, 0.0, 1.0);
            float3 _16589;
            float3 _16590;
            float3 _16595;
            if (_4057 < 1.0)
            {
                float4 _16517;
                float3 _16518;
                if ((_1003._m14 & 131072) == 131072)
                {
                    _16518 = fast::normalize(_3453._m3);
                    _16517 = float4(_16466.xyz, powr(1.0 + _1003._m11, 4.0));
                }
                else
                {
                    float3 _4189 = float3(_3453._m6, 1.0);
                    float3 _4200 = float3(_1003._m9, _1003._m9, 1.0);
                    float3 _4224 = float3(_3453._m6, 2.0);
                    float4 _4225 = _978.sample(_978Smplr, _4224.xy, uint(rint(_4224.z)));
                    float2 _4257;
                    _4257.x = _978.calculate_clamped_lod(_978Smplr, _3453._m6);
                    _4257.y = _978.calculate_unclamped_lod(_978Smplr, _3453._m6);
                    float _4279 = powr(1.0 + (_1003._m11 * _4225.w), 4.0);
                    _16518 = fast::normalize(float3x3(_3453._m4, _3453._m5, _3453._m3) * (((_978.sample(_978Smplr, _4189.xy, uint(rint(_4189.z))).xyz * 2.0) - float3(1.0)) * _4200));
                    _16517 = float4(_4225.xyz * _1003._m10, _4279 * fast::min(1.0 / (1.0 + (_4279 * ((1.0 / fast::clamp(length(((_978.sample(_978Smplr, _4189.xy, uint(rint(_4189.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _4200), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_4279 * ((1.0 / fast::clamp(length(((_978.sample(_978Smplr, _4189.xy, uint(rint(_4189.z)), level(fast::max(1.0, _4257.x))).xyz * 2.0) - float3(1.0)) * _4200), 0.0, 1.0)) - 1.0)))));
                }
                float3 _4331 = powr(fast::max(_16517.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _15052;
                _15052.x = _4331.x;
                _15052.y = _4331.y;
                _15052.z = _4331.z;
                float _4339 = fract(sin(dot(_3453._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _4069 = sin(_4339);
                float _4071 = cos(_4339);
                float3 _4454 = fast::normalize(_3453._m1);
                float _4475 = 0.5 * _4454.z;
                float4 _4513 = _1415.sample(_1415Smplr, _3453._m7);
                float4 _4520 = _1415.sample(_1415Smplr, _3453._m7);
                float _4485 = fast::max(0.25, _4513.y) * (1.0 - (_4520.x * _328._m16));
                float3 _16520;
                _16520 = float3(0.0);
                for (int _16519 = 0; _16519 < _328._m27; )
                {
                    float3 _4573 = (_328._m29[_16519]._m1.xyz * _328._m29[_16519]._m1.w) * _328._m13;
                    _16520 += (powr(fast::max(mix(float3(dot(_4573, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4573, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_328._m29[_16519]._m0.z, 0.0));
                    _16519++;
                    continue;
                }
                float3 _4508 = (powr(fast::max((powr(float3(2.0) + _901.sample(_901Smplr, _4454, level(6.0)).xyz, float3(2.0)) * float3(_328._m12)) * _4485, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _4475)) + (((_16520 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4485), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _4475));
                float3 _16532;
                float3 _16535;
                if (_328._m23 == 0)
                {
                    int3 _4614 = clamp(int3(floor(((_3453._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                    int _4635 = ((((_4614.z * int(_328._m5._m3.y)) + _4614.y) * int(_328._m5._m3.x)) + _4614.x) * 2;
                    int _4641 = _4635 + 1;
                    float3 _16533;
                    float3 _16536;
                    _16536 = float3(0.0);
                    _16533 = float3(0.0);
                    float3 _17190;
                    float3 _17191;
                    for (int _16521 = 0; _16521 < _1326._m0[_4641]; _16536 = _17191, _16533 = _17190, _16521++)
                    {
                        int _4384 = _1326._m0[_4635] + _16521;
                        do
                        {
                            float3 _4678 = _2945._m1[_1343._m0[_4384]]._m0.xyz - _3453._m0;
                            float _4687 = fast::clamp(1.0 - (length(_4678) / _2945._m1[_1343._m0[_4384]]._m0.w), 0.0, 1.0);
                            if (_4687 <= 0.0)
                            {
                                _17191 = _16536;
                                _17190 = _16533;
                                break;
                            }
                            float3 _4701 = fast::normalize(_328._m2 * float4(_4678, 0.0)).xyz;
                            float _4716 = dot(_4701, _16518);
                            float _17038;
                            if ((((_1003._m7 & 112) != int(0u)) || ((_1003._m7 & 8) != int(0u))) || (_1003._m14 != 0))
                            {
                                _17038 = abs(_4716);
                            }
                            else
                            {
                                _17038 = fast::max(0.0, _4716);
                            }
                            if ((_4687 * _17038) <= 0.0)
                            {
                                _17191 = _16536;
                                _17190 = _16533;
                                break;
                            }
                            float3 _4788 = (_2945._m1[_1343._m0[_4384]]._m1.xyz * _2945._m1[_1343._m0[_4384]]._m1.w) * _328._m13;
                            float3 _4801 = powr(fast::max(mix(float3(dot(_4788, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4788, float3(_328._m14)) * _4687, float3(0.0)), float3(2.2000000476837158203125));
                            float _17096;
                            do
                            {
                                if (_2945._m1[_1343._m0[_4384]]._m2.x < 0.0)
                                {
                                    _17096 = 1.0;
                                    break;
                                }
                                float2 _4864 = float2(int2(_2295.get_width(), _2295.get_height()));
                                float2 _4871 = _2945._m1[_1343._m0[_4384]]._m2 / _4864;
                                float3 _4881 = _3453._m0 - _2945._m1[_1343._m0[_4384]]._m0.xyz;
                                float _4893 = ((_2945._m1[_1343._m0[_4384]]._m0.w * 3.0) * (length(_4881) / _2945._m1[_1343._m0[_4384]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _4915 = (_3453._m0 + ((_3453._m1 * _4893) * (1.0 - fast::max(dot(_3453._m1, fast::normalize(-_4881)), 0.0)))) - _2945._m1[_1343._m0[_4384]]._m0.xyz;
                                float _4921 = length(_4915) / _2945._m1[_1343._m0[_4384]]._m0.w;
                                float3 _5052 = abs(_4915);
                                float _5054 = _5052.x;
                                float _5056 = _5052.y;
                                bool _5057 = _5054 >= _5056;
                                bool _5065;
                                if (_5057)
                                {
                                    _5065 = _5054 >= _5052.z;
                                }
                                else
                                {
                                    _5065 = _5057;
                                }
                                int _17041;
                                if (_5065)
                                {
                                    _17041 = (_4915.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5091 = _5056 >= _5054;
                                    bool _5099;
                                    if (_5091)
                                    {
                                        _5099 = _5056 >= _5052.z;
                                    }
                                    else
                                    {
                                        _5099 = _5091;
                                    }
                                    int _17043;
                                    if (_5099)
                                    {
                                        _17043 = (_4915.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17043 = (_4915.z > 0.0) ? 4 : 5;
                                    }
                                    _17041 = _17043;
                                }
                                float3 _17046;
                                float3 _17051;
                                if (_17041 == 0)
                                {
                                    _17051 = float3(0.0, -1.0, 0.0);
                                    _17046 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17047;
                                    float3 _17052;
                                    if (_17041 == 1)
                                    {
                                        _17052 = float3(0.0, -1.0, 0.0);
                                        _17047 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17048;
                                        float3 _17053;
                                        if (_17041 == 2)
                                        {
                                            _17053 = float3(0.0, 0.0, 1.0);
                                            _17048 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5163 = _17041 == 3;
                                            float3 _17049;
                                            if (_5163)
                                            {
                                                _17049 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17049 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17041 == 4));
                                            }
                                            _17053 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5163));
                                            _17048 = _17049;
                                        }
                                        _17052 = _17053;
                                        _17047 = _17048;
                                    }
                                    _17051 = _17052;
                                    _17046 = _17047;
                                }
                                float2 _4933 = float2(0.5) / _4864;
                                float2 _4936 = _4871 + _4933;
                                float2 _4942 = (_4871 + float2(0.03125)) - _4933;
                                float _4949 = _4687 * fast::clamp(1.0 - (_3463 * 0.00048828125), 0.0, 1.0);
                                int _17056;
                                if (_4949 > 0.300000011920928955078125)
                                {
                                    _17056 = 1;
                                }
                                else
                                {
                                    _17056 = (_4949 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _4962 = max(1, (_328._m18 / _17056));
                                float _17058;
                                _17058 = 0.0;
                                float _5036;
                                for (int _17057 = 0; _17057 < _4962; _17058 = _5036, _17057++)
                                {
                                    float3 _5008 = _4915 + (((_17046 * ((_4071 * _2562[_17057].x) - (_4069 * _2562[_17057].y))) - (_17051 * ((_4069 * _2562[_17057].x) + (_4071 * _2562[_17057].y)))) * _4893);
                                    float3 _5180 = abs(_5008);
                                    float _5182 = _5180.x;
                                    float _5184 = _5180.y;
                                    bool _5185 = _5182 >= _5184;
                                    bool _5193;
                                    if (_5185)
                                    {
                                        _5193 = _5182 >= _5180.z;
                                    }
                                    else
                                    {
                                        _5193 = _5185;
                                    }
                                    float _17059;
                                    float _17064;
                                    float _17069;
                                    int _17074;
                                    if (_5193)
                                    {
                                        bool _5199 = _5008.x > 0.0;
                                        float _17060;
                                        if (_5199)
                                        {
                                            _17060 = -_5008.z;
                                        }
                                        else
                                        {
                                            _17060 = _5008.z;
                                        }
                                        _17074 = _5199 ? 0 : 1;
                                        _17069 = _5182;
                                        _17064 = -_5008.y;
                                        _17059 = _17060;
                                    }
                                    else
                                    {
                                        bool _5219 = _5184 >= _5182;
                                        bool _5227;
                                        if (_5219)
                                        {
                                            _5227 = _5184 >= _5180.z;
                                        }
                                        else
                                        {
                                            _5227 = _5219;
                                        }
                                        float _17061;
                                        float _17066;
                                        float _17071;
                                        int _17076;
                                        if (_5227)
                                        {
                                            bool _5233 = _5008.y > 0.0;
                                            float _17067;
                                            if (_5233)
                                            {
                                                _17067 = _5008.z;
                                            }
                                            else
                                            {
                                                _17067 = -_5008.z;
                                            }
                                            _17076 = _5233 ? 2 : 3;
                                            _17071 = _5184;
                                            _17066 = _17067;
                                            _17061 = _5008.x;
                                        }
                                        else
                                        {
                                            bool _5251 = _5008.z > 0.0;
                                            float _17063;
                                            if (_5251)
                                            {
                                                _17063 = _5008.x;
                                            }
                                            else
                                            {
                                                _17063 = -_5008.x;
                                            }
                                            _17076 = _5251 ? 4 : 5;
                                            _17071 = _5180.z;
                                            _17066 = -_5008.y;
                                            _17061 = _17063;
                                        }
                                        _17074 = _17076;
                                        _17069 = _17071;
                                        _17064 = _17066;
                                        _17059 = _17061;
                                    }
                                    float2 _5276 = (float2(_17059, _17064) / float2(2.0 * _17069)) + float2(0.5);
                                    _5276.y = 1.0 - _5276.y;
                                    float3 _5032 = float3(fast::clamp(_4871 + (_5276 * float2(0.03125)), _4936, _4942), _4921);
                                    float _17079;
                                    do
                                    {
                                        if (_17074 == 0)
                                        {
                                            _17079 = _2295.sample_compare(_2295Smplr, _5032.xy, _4921);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17074 == 1)
                                            {
                                                _17079 = _2306.sample_compare(_2306Smplr, _5032.xy, _4921);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17074 == 2)
                                                {
                                                    _17079 = _2317.sample_compare(_2317Smplr, _5032.xy, _4921);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17074 == 3)
                                                    {
                                                        _17079 = _2328.sample_compare(_2328Smplr, _5032.xy, _4921);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17074 == 4)
                                                        {
                                                            _17079 = _2339.sample_compare(_2339Smplr, _5032.xy, _4921);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17079 = _2346.sample_compare(_2346Smplr, _5032.xy, _4921);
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
                                    _5036 = _17058 + _17079;
                                }
                                _17096 = _17058 / float(_4962);
                                break;
                            } while(false);
                            if (_17096 <= 0.0)
                            {
                                _17191 = _16536;
                                _17190 = _16533;
                                break;
                            }
                            _17191 = _16536 + ((_4801 * _17038) * _17096);
                            _17190 = _16533 + (((_4801 * _17096) * _15052.xyz) * powr(fast::max(0.0, dot(fast::normalize(_4701 + _3458), _16518)), _16517.w));
                            break;
                        } while(false);
                    }
                    _16535 = _16536;
                    _16532 = _16533;
                }
                else
                {
                    _16535 = float3(0.0);
                    _16532 = float3(0.0);
                }
                float3 _16531;
                float3 _16534;
                _16534 = _16535;
                _16531 = _16532;
                spvUnsafeArray<uint4, 4> _4352;
                float3 _17383;
                float3 _17384;
                for (int _16522 = 0; _16522 < _2975._m0; _16534 = _17384, _16531 = _17383, _16522++)
                {
                    _4352[0] = _2982._m0[0u];
                    _4352[1] = _2982._m0[1u];
                    _4352[2] = _2982._m0[2u];
                    _4352[3] = _2982._m0[3u];
                    if ((_4352[_16522 >> 7][(_16522 >> 5) & 3] & (1u << uint(_16522 & 31))) != 0u)
                    {
                        float3 _17010;
                        float3 _17011;
                        do
                        {
                            float3 _5402 = _2975._m1[_16522]._m0.xyz - _3453._m0;
                            float _5411 = fast::clamp(1.0 - (length(_5402) / _2975._m1[_16522]._m0.w), 0.0, 1.0);
                            if (_5411 <= 0.0)
                            {
                                _17011 = _16534;
                                _17010 = _16531;
                                break;
                            }
                            float3 _5425 = fast::normalize(_328._m2 * float4(_5402, 0.0)).xyz;
                            float _5440 = dot(_5425, _16518);
                            float _16858;
                            if ((((_1003._m7 & 112) != int(0u)) || ((_1003._m7 & 8) != int(0u))) || (_1003._m14 != 0))
                            {
                                _16858 = abs(_5440);
                            }
                            else
                            {
                                _16858 = fast::max(0.0, _5440);
                            }
                            if ((_5411 * _16858) <= 0.0)
                            {
                                _17011 = _16534;
                                _17010 = _16531;
                                break;
                            }
                            float3 _5512 = (_2975._m1[_16522]._m1.xyz * _2975._m1[_16522]._m1.w) * _328._m13;
                            float3 _5525 = powr(fast::max(mix(float3(dot(_5512, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5512, float3(_328._m14)) * _5411, float3(0.0)), float3(2.2000000476837158203125));
                            float _16916;
                            do
                            {
                                if (_2975._m1[_16522]._m2.x < 0.0)
                                {
                                    _16916 = 1.0;
                                    break;
                                }
                                float2 _5588 = float2(int2(_2295.get_width(), _2295.get_height()));
                                float2 _5595 = _2975._m1[_16522]._m2 / _5588;
                                float3 _5605 = _3453._m0 - _2975._m1[_16522]._m0.xyz;
                                float _5617 = ((_2975._m1[_16522]._m0.w * 3.0) * (length(_5605) / _2975._m1[_16522]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5639 = (_3453._m0 + ((_3453._m1 * _5617) * (1.0 - fast::max(dot(_3453._m1, fast::normalize(-_5605)), 0.0)))) - _2975._m1[_16522]._m0.xyz;
                                float _5645 = length(_5639) / _2975._m1[_16522]._m0.w;
                                float3 _5776 = abs(_5639);
                                float _5778 = _5776.x;
                                float _5780 = _5776.y;
                                bool _5781 = _5778 >= _5780;
                                bool _5789;
                                if (_5781)
                                {
                                    _5789 = _5778 >= _5776.z;
                                }
                                else
                                {
                                    _5789 = _5781;
                                }
                                int _16861;
                                if (_5789)
                                {
                                    _16861 = (_5639.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5815 = _5780 >= _5778;
                                    bool _5823;
                                    if (_5815)
                                    {
                                        _5823 = _5780 >= _5776.z;
                                    }
                                    else
                                    {
                                        _5823 = _5815;
                                    }
                                    int _16863;
                                    if (_5823)
                                    {
                                        _16863 = (_5639.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _16863 = (_5639.z > 0.0) ? 4 : 5;
                                    }
                                    _16861 = _16863;
                                }
                                float3 _16866;
                                float3 _16871;
                                if (_16861 == 0)
                                {
                                    _16871 = float3(0.0, -1.0, 0.0);
                                    _16866 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _16867;
                                    float3 _16872;
                                    if (_16861 == 1)
                                    {
                                        _16872 = float3(0.0, -1.0, 0.0);
                                        _16867 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _16868;
                                        float3 _16873;
                                        if (_16861 == 2)
                                        {
                                            _16873 = float3(0.0, 0.0, 1.0);
                                            _16868 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5887 = _16861 == 3;
                                            float3 _16869;
                                            if (_5887)
                                            {
                                                _16869 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _16869 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16861 == 4));
                                            }
                                            _16873 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5887));
                                            _16868 = _16869;
                                        }
                                        _16872 = _16873;
                                        _16867 = _16868;
                                    }
                                    _16871 = _16872;
                                    _16866 = _16867;
                                }
                                float2 _5657 = float2(0.5) / _5588;
                                float2 _5660 = _5595 + _5657;
                                float2 _5666 = (_5595 + float2(0.03125)) - _5657;
                                float _5673 = _5411 * fast::clamp(1.0 - (_3463 * 0.00048828125), 0.0, 1.0);
                                int _16876;
                                if (_5673 > 0.300000011920928955078125)
                                {
                                    _16876 = 1;
                                }
                                else
                                {
                                    _16876 = (_5673 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5686 = max(1, (_328._m18 / _16876));
                                float _16878;
                                _16878 = 0.0;
                                float _5760;
                                for (int _16877 = 0; _16877 < _5686; _16878 = _5760, _16877++)
                                {
                                    float3 _5732 = _5639 + (((_16866 * ((_4071 * _2562[_16877].x) - (_4069 * _2562[_16877].y))) - (_16871 * ((_4069 * _2562[_16877].x) + (_4071 * _2562[_16877].y)))) * _5617);
                                    float3 _5904 = abs(_5732);
                                    float _5906 = _5904.x;
                                    float _5908 = _5904.y;
                                    bool _5909 = _5906 >= _5908;
                                    bool _5917;
                                    if (_5909)
                                    {
                                        _5917 = _5906 >= _5904.z;
                                    }
                                    else
                                    {
                                        _5917 = _5909;
                                    }
                                    float _16879;
                                    float _16884;
                                    float _16889;
                                    int _16894;
                                    if (_5917)
                                    {
                                        bool _5923 = _5732.x > 0.0;
                                        float _16880;
                                        if (_5923)
                                        {
                                            _16880 = -_5732.z;
                                        }
                                        else
                                        {
                                            _16880 = _5732.z;
                                        }
                                        _16894 = _5923 ? 0 : 1;
                                        _16889 = _5906;
                                        _16884 = -_5732.y;
                                        _16879 = _16880;
                                    }
                                    else
                                    {
                                        bool _5943 = _5908 >= _5906;
                                        bool _5951;
                                        if (_5943)
                                        {
                                            _5951 = _5908 >= _5904.z;
                                        }
                                        else
                                        {
                                            _5951 = _5943;
                                        }
                                        float _16881;
                                        float _16886;
                                        float _16891;
                                        int _16896;
                                        if (_5951)
                                        {
                                            bool _5957 = _5732.y > 0.0;
                                            float _16887;
                                            if (_5957)
                                            {
                                                _16887 = _5732.z;
                                            }
                                            else
                                            {
                                                _16887 = -_5732.z;
                                            }
                                            _16896 = _5957 ? 2 : 3;
                                            _16891 = _5908;
                                            _16886 = _16887;
                                            _16881 = _5732.x;
                                        }
                                        else
                                        {
                                            bool _5975 = _5732.z > 0.0;
                                            float _16883;
                                            if (_5975)
                                            {
                                                _16883 = _5732.x;
                                            }
                                            else
                                            {
                                                _16883 = -_5732.x;
                                            }
                                            _16896 = _5975 ? 4 : 5;
                                            _16891 = _5904.z;
                                            _16886 = -_5732.y;
                                            _16881 = _16883;
                                        }
                                        _16894 = _16896;
                                        _16889 = _16891;
                                        _16884 = _16886;
                                        _16879 = _16881;
                                    }
                                    float2 _6000 = (float2(_16879, _16884) / float2(2.0 * _16889)) + float2(0.5);
                                    _6000.y = 1.0 - _6000.y;
                                    float3 _5756 = float3(fast::clamp(_5595 + (_6000 * float2(0.03125)), _5660, _5666), _5645);
                                    float _16899;
                                    do
                                    {
                                        if (_16894 == 0)
                                        {
                                            _16899 = _2295.sample_compare(_2295Smplr, _5756.xy, _5645);
                                            break;
                                        }
                                        else
                                        {
                                            if (_16894 == 1)
                                            {
                                                _16899 = _2306.sample_compare(_2306Smplr, _5756.xy, _5645);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16894 == 2)
                                                {
                                                    _16899 = _2317.sample_compare(_2317Smplr, _5756.xy, _5645);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16894 == 3)
                                                    {
                                                        _16899 = _2328.sample_compare(_2328Smplr, _5756.xy, _5645);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16894 == 4)
                                                        {
                                                            _16899 = _2339.sample_compare(_2339Smplr, _5756.xy, _5645);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _16899 = _2346.sample_compare(_2346Smplr, _5756.xy, _5645);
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
                                    _5760 = _16878 + _16899;
                                }
                                _16916 = _16878 / float(_5686);
                                break;
                            } while(false);
                            if (_16916 <= 0.0)
                            {
                                _17011 = _16534;
                                _17010 = _16531;
                                break;
                            }
                            _17011 = _16534 + ((_5525 * _16858) * _16916);
                            _17010 = _16531 + (((_5525 * _16916) * _15052.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5425 + _3458), _16518)), _16517.w));
                            break;
                        } while(false);
                        _17384 = _17011;
                        _17383 = _17010;
                    }
                    else
                    {
                        _17384 = _16534;
                        _17383 = _16531;
                    }
                }
                float3 _16585;
                do
                {
                    float4 _6176 = _1400.sample(_1400Smplr, _3453._m7);
                    float3 _6184 = ((_6176.xyz * 2.0) - float3(1.0)) * _328._m15;
                    float _6102 = length(_6184);
                    if (_6102 == 0.0)
                    {
                        _16585 = _16534;
                        break;
                    }
                    float _6128 = _6102 * ((dot(_3453._m3, fast::normalize(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz) * _6184)) < (-0.25)) ? 0.25 : 1.0);
                    if (_6128 == 0.0)
                    {
                        _16585 = _16534;
                        break;
                    }
                    float3 _6144 = (_3453._m0 * 0.0500000007450580596923828125) + float3(float(_328._m11) * 0.0005000000237487256526947021484375);
                    float3 _6199 = floor(_6144);
                    float3 _6202 = _6144 - _6199;
                    float3 _6210 = (_6202 * _6202) * (float3(3.0) - (_6202 * 2.0));
                    float3 _6284 = fract(_6199 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6293 = _6284 + float3(dot(_6284, _6284.yxz + float3(19.1900005340576171875)));
                    float _6295 = _6293.x;
                    float _6297 = _6293.y;
                    float _6300 = _6293.z;
                    float3 _6327 = fract((_6199 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6336 = _6327 + float3(dot(_6327, _6327.yxz + float3(19.1900005340576171875)));
                    float _6338 = _6336.x;
                    float _6340 = _6336.y;
                    float _6343 = _6336.z;
                    float _6224 = _6210.x;
                    float3 _6370 = fract((_6199 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6379 = _6370 + float3(dot(_6370, _6370.yxz + float3(19.1900005340576171875)));
                    float _6381 = _6379.x;
                    float _6383 = _6379.y;
                    float _6386 = _6379.z;
                    float3 _6413 = fract((_6199 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6422 = _6413 + float3(dot(_6413, _6413.yxz + float3(19.1900005340576171875)));
                    float _6424 = _6422.x;
                    float _6426 = _6422.y;
                    float _6429 = _6422.z;
                    float _6242 = _6210.z;
                    float3 _6456 = fract((_6199 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6465 = _6456 + float3(dot(_6456, _6456.yxz + float3(19.1900005340576171875)));
                    float _6467 = _6465.x;
                    float _6469 = _6465.y;
                    float _6472 = _6465.z;
                    float3 _6499 = fract((_6199 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6508 = _6499 + float3(dot(_6499, _6499.yxz + float3(19.1900005340576171875)));
                    float _6510 = _6508.x;
                    float _6512 = _6508.y;
                    float _6515 = _6508.z;
                    float3 _6542 = fract((_6199 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6551 = _6542 + float3(dot(_6542, _6542.yxz + float3(19.1900005340576171875)));
                    float _6553 = _6551.x;
                    float _6555 = _6551.y;
                    float _6558 = _6551.z;
                    float3 _6585 = fract((_6199 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6594 = _6585 + float3(dot(_6585, _6585.yxz + float3(19.1900005340576171875)));
                    float _6596 = _6594.x;
                    float _6598 = _6594.y;
                    float _6601 = _6594.z;
                    float _6279 = mix(mix(mix(dot(_6202, float3(-1.0) + (fract(float3((_6295 + _6297) * _6300, (_6295 + _6300) * _6297, (_6297 + _6300) * _6295)) * 2.0)), dot(_6202 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_6338 + _6340) * _6343, (_6338 + _6343) * _6340, (_6340 + _6343) * _6338)) * 2.0)), _6224), mix(dot(_6202 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6381 + _6383) * _6386, (_6381 + _6386) * _6383, (_6383 + _6386) * _6381)) * 2.0)), dot(_6202 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6424 + _6426) * _6429, (_6424 + _6429) * _6426, (_6426 + _6429) * _6424)) * 2.0)), _6224), _6242), mix(mix(dot(_6202 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6467 + _6469) * _6472, (_6467 + _6472) * _6469, (_6469 + _6472) * _6467)) * 2.0)), dot(_6202 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6510 + _6512) * _6515, (_6510 + _6515) * _6512, (_6512 + _6515) * _6510)) * 2.0)), _6224), mix(dot(_6202 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6553 + _6555) * _6558, (_6553 + _6558) * _6555, (_6555 + _6558) * _6553)) * 2.0)), dot(_6202 - float3(1.0), float3(-1.0) + (fract(float3((_6596 + _6598) * _6601, (_6596 + _6601) * _6598, (_6598 + _6601) * _6596)) * 2.0)), _6224), _6242), _6210.y);
                    _16585 = _16534 + fast::max(float3(0.0), ((_4508 + _16534) * _6128) * fast::clamp(powr(1.019999980926513671875 - abs(_6279), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _6646 = (_1003._m7 & 112) != int(0u);
                bool _6650 = (_1003._m7 & 8) != int(0u);
                bool _6653 = _1003._m14 != 0;
                float3 _16587;
                float3 _16588;
                _16588 = _16585;
                _16587 = _16531;
                float3 _17397;
                float3 _17398;
                float _17543;
                float _16774;
                for (int _16586 = 0; _16586 < _328._m27; _16774 = _17543, _16588 = _17398, _16587 = _17397, _16586++)
                {
                    float3 _6673 = fast::normalize(_328._m2 * float4(_328._m29[_16586]._m0.xyz, 0.0)).xyz;
                    float _6677 = dot(_6673, _16518);
                    float _16742;
                    if ((_6646 || _6650) || _6653)
                    {
                        _16742 = abs(_6677);
                    }
                    else
                    {
                        _16742 = fast::max(0.0, _6677);
                    }
                    if (_16742 <= 0.0)
                    {
                        _17543 = _16774;
                        _17398 = _16588;
                        _17397 = _16587;
                        continue;
                    }
                    float _16787;
                    if (_328._m29[_16586]._m5 > 0.0)
                    {
                        float _6792 = mix(1.0, _1750.sample(_1750Smplr, (((_3453._m0.xy + (_328._m41.xy * (_328._m41.z - _3453._m0.z))) - _328._m40.xy) * _328._m40.zw), level(0.0)).x, _328._m29[_16586]._m5 * fast::clamp(1.0 - ((_3453._m0.z - _328._m41.z) * _328._m41.w), 0.0, 1.0));
                        if (_6792 <= 0.0)
                        {
                            _17543 = _16774;
                            _17398 = _16588;
                            _17397 = _16587;
                            continue;
                        }
                        _16787 = _6792;
                    }
                    else
                    {
                        _16787 = 1.0;
                    }
                    float _16769;
                    do
                    {
                        if (_328._m29[_16586]._m3 == 0)
                        {
                            _16769 = 1.0;
                            break;
                        }
                        float2 _6844 = float2(1.0) / float2(int3(_1865.get_width(), _1865.get_height(), _1865.get_array_size()).xy);
                        bool _16761;
                        float _16770;
                        int _16745 = 0;
                        for (;;)
                        {
                            if (_16745 < _328._m29[_16586]._m3)
                            {
                                int _6927 = _16745 / 4;
                                int _6929 = spvSMod(_16745, 4);
                                float4 _6945 = _328._m29[_16586]._m7[_16745] * float4(_3453._m0 + (_4454 * _328._m29[_16586]._m2[_6927][_6929]), 1.0);
                                float _6948 = _6945.x * 0.5;
                                float _6949 = _6948 + 0.5;
                                float _6952 = _6945.y * 0.5;
                                float _6953 = 0.5 - _6952;
                                float _6955 = _6945.z;
                                float3 _6956 = float3(_6949, _6953, _6955);
                                float _6972 = _6844.x * 2.0;
                                float _6973 = fast::min(fast::min(_6949, _6953), fast::min(0.5 - _6948, _6952 + 0.5)) - _6972;
                                if ((isunordered(_6973, 0.0) || _6973 < 0.0))
                                {
                                    _16745++;
                                    continue;
                                }
                                float _7021 = float(_328._m29[_16586]._m4 + _16745);
                                int _16746;
                                float _16747;
                                _16747 = 0.0;
                                _16746 = -1;
                                float _16768;
                                for (; _16746 <= 1; _16747 = _16768, _16746++)
                                {
                                    _16768 = _16747;
                                    for (int _16766 = -1; _16766 <= 1; )
                                    {
                                        float4 _7048 = float4(_6956.xy + (float2(float(_16746), float(_16766)) * _6844), _7021, _6955);
                                        _16768 += _1865.sample_compare(_1865Smplr, _7048.xy, uint(rint(_7048.z)), _6955);
                                        _16766++;
                                        continue;
                                    }
                                }
                                float _7062 = _16747 * 0.111111111938953399658203125;
                                int _6993 = _16745 + 1;
                                bool _6999 = _328._m29[_16586]._m6 > 0.0;
                                float _16748;
                                if ((_6993 == _328._m29[_16586]._m3) && _6999)
                                {
                                    _16748 = mix(1.0, _7062, fast::clamp(_6973 / _328._m29[_16586]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16748 = _7062;
                                }
                                float _6869 = _6973 * 10.0;
                                bool _6871 = _6869 < 1.0;
                                bool _6878;
                                if (_6871)
                                {
                                    _6878 = _6993 < _328._m29[_16586]._m3;
                                }
                                else
                                {
                                    _6878 = _6871;
                                }
                                float _16758;
                                if (_6878)
                                {
                                    float4 _7087 = _328._m29[_16586]._m7[_6993] * float4(_3453._m0 + (_4454 * _328._m29[_16586]._m2[_6993 / 4][spvSMod(_6993, 4)]), 1.0);
                                    float _7090 = _7087.x * 0.5;
                                    float _7091 = _7090 + 0.5;
                                    float _7094 = _7087.y * 0.5;
                                    float _7095 = 0.5 - _7094;
                                    float _7097 = _7087.z;
                                    float3 _7098 = float3(_7091, _7095, _7097);
                                    float _7115 = fast::min(fast::min(_7091, _7095), fast::min(0.5 - _7090, _7094 + 0.5)) - _6972;
                                    float _16759;
                                    if (_7115 >= 0.0)
                                    {
                                        float _7163 = float(_328._m29[_16586]._m4 + _6993);
                                        int _16753;
                                        float _16754;
                                        _16754 = 0.0;
                                        _16753 = -1;
                                        float _16765;
                                        for (; _16753 <= 1; _16754 = _16765, _16753++)
                                        {
                                            _16765 = _16754;
                                            for (int _16763 = -1; _16763 <= 1; )
                                            {
                                                float4 _7190 = float4(_7098.xy + (float2(float(_16753), float(_16763)) * _6844), _7163, _7097);
                                                _16765 += _1865.sample_compare(_1865Smplr, _7190.xy, uint(rint(_7190.z)), _7097);
                                                _16763++;
                                                continue;
                                            }
                                        }
                                        float _7204 = _16754 * 0.111111111938953399658203125;
                                        float _16755;
                                        if (((_16745 + 2) == _328._m29[_16586]._m3) && _6999)
                                        {
                                            _16755 = mix(1.0, _7204, fast::clamp(_7115 / _328._m29[_16586]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _16755 = _7204;
                                        }
                                        _16759 = mix(_16755, _16748, _6869);
                                    }
                                    else
                                    {
                                        float _16760;
                                        if (_6999)
                                        {
                                            _16760 = mix(1.0, _16748, _6869);
                                        }
                                        else
                                        {
                                            _16760 = _16748;
                                        }
                                        _16759 = _16760;
                                    }
                                    _16758 = _16759;
                                }
                                else
                                {
                                    _16758 = _16748;
                                }
                                _16770 = _16758;
                                _16761 = true;
                                break;
                            }
                            else
                            {
                                _16770 = _16774;
                                _16761 = false;
                                break;
                            }
                        }
                        if (_16761)
                        {
                            _16769 = _16770;
                            break;
                        }
                        _16769 = 1.0;
                        break;
                    } while(false);
                    float _6719 = _16787 * _16769;
                    if (_6719 <= 0.0)
                    {
                        _17543 = _16769;
                        _17398 = _16588;
                        _17397 = _16587;
                        continue;
                    }
                    float3 _7224 = (_328._m29[_16586]._m1.xyz * _328._m29[_16586]._m1.w) * _328._m13;
                    float3 _7237 = powr(fast::max(mix(float3(dot(_7224, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7224, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _17543 = _16769;
                    _17398 = _16588 + ((_7237 * _16742) * _6719);
                    _17397 = _16587 + (((_7237 * _6719) * _15052.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6673 + _3458), _16518)), _16517.w));
                }
                _16595 = _16587;
                _16590 = _16588;
                _16589 = _4508;
            }
            else
            {
                _16595 = float3(0.0);
                _16590 = float3(0.0);
                _16589 = float3(0.0);
            }
            float3 _16604;
            float3 _16605;
            float3 _16606;
            if (_4057 > 0.0)
            {
                float3 _4095 = float3(_4057);
                bool _7289;
                if (_3473)
                {
                    _7289 = (_1003._m7 & 120) == 0;
                }
                else
                {
                    _7289 = _3473;
                }
                float3 _7292 = fast::normalize(_3453._m1);
                float3 _16592;
                _16592 = float3(0.0);
                float3 _17399;
                for (int _16591 = 0; _16591 < _328._m27; _16592 = _17399, _16591++)
                {
                    float _7305 = dot(_328._m29[_16591]._m0.xyz, _7292);
                    float _16720;
                    if (_7289)
                    {
                        _16720 = fast::max(0.0, _7305);
                    }
                    else
                    {
                        _16720 = abs(_7305);
                    }
                    if (_16720 <= 0.0)
                    {
                        _17399 = _16592;
                        continue;
                    }
                    float _16722;
                    if (_328._m29[_16591]._m5 > 0.0)
                    {
                        _16722 = mix(1.0, _1750.sample(_1750Smplr, (((_3453._m0.xy + (_328._m41.xy * (_328._m41.z - _3453._m0.z))) - _328._m40.xy) * _328._m40.zw), level(0.0)).x, _328._m29[_16591]._m5 * fast::clamp(1.0 - ((_3453._m0.z - _328._m41.z) * _328._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _16722 = 1.0;
                    }
                    float _16735;
                    if (_16722 > 0.0)
                    {
                        float _16725;
                        do
                        {
                            int _7421 = _328._m29[_16591]._m3 - 1;
                            if (_7421 < 0)
                            {
                                _16725 = 1.0;
                                break;
                            }
                            float4 _7502 = _328._m29[_16591]._m7[_7421] * float4(_3453._m0 + (_7292 * _328._m29[_16591]._m2[_7421 / 4][spvSMod(_7421, 4)]), 1.0);
                            float _7505 = _7502.x * 0.5;
                            float _7506 = _7505 + 0.5;
                            float _7509 = _7502.y * 0.5;
                            float _7510 = 0.5 - _7509;
                            float _7512 = _7502.z;
                            float _7530 = fast::min(fast::min(_7506, _7510), fast::min(0.5 - _7505, _7509 + 0.5)) - ((float2(1.0) / float2(int3(_1865.get_width(), _1865.get_height(), _1865.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_7530, 0.0) || _7530 < 0.0))
                            {
                                _16725 = 1.0;
                                break;
                            }
                            float4 _7457 = float4(_7506, _7510, float(_328._m29[_16591]._m4 + _7421), _7512);
                            float _7459 = _1865.sample_compare(_1865Smplr, _7457.xy, uint(rint(_7457.z)), _7512);
                            float _16724;
                            if (_328._m29[_16591]._m6 > 0.0)
                            {
                                _16724 = mix(1.0, _7459, fast::clamp(_7530 / _328._m29[_16591]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _16724 = _7459;
                            }
                            _16725 = _16724;
                            break;
                        } while(false);
                        _16735 = _16722 * _16725;
                    }
                    else
                    {
                        _16735 = _16722;
                    }
                    float3 _7552 = (_328._m29[_16591]._m1.xyz * _328._m29[_16591]._m1.w) * _328._m13;
                    _17399 = _16592 + ((powr(fast::max(mix(float3(dot(_7552, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7552, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _16720) * _16735);
                }
                _16606 = mix(_16589, _3453._m9, _4095);
                _16605 = mix(_16590, _3453._m10 + _16592, _4095);
                _16604 = _16595 * (1.0 - _4057);
            }
            else
            {
                _16606 = _16589;
                _16605 = _16590;
                _16604 = _16595;
            }
            bool _7591;
            float _16657;
            do
            {
                _7591 = _328._m42.x <= 0.0;
                if (_7591)
                {
                    _16657 = 1.0;
                    break;
                }
                float _16653;
                if (gl_FragCoord.z >= 0.89999997615814208984375)
                {
                    _16653 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                }
                else
                {
                    _16653 = gl_FragCoord.z;
                }
                float _7621 = (_328._m9.x * _328._m9.y) / ((_16653 * (_328._m9.y - _328._m9.x)) + _328._m9.x);
                int2 _7624 = int2(_1477.get_width(), _1477.get_height());
                float2 _7636 = ((gl_FragCoord.xy / float2(_328._m0.zw)) * float2(_7624)) - float2(0.5);
                int2 _7639 = int2(floor(_7636));
                float2 _7643 = _7636 - float2(_7639);
                float _7646 = (0.02999999932944774627685546875 * _7621) + 0.0500000007450580596923828125;
                float _16655;
                float _16656;
                _16656 = 0.0;
                _16655 = 0.0;
                for (int _16654 = 0; _16654 < 4; )
                {
                    int2 _7656 = int2(_16654 & 1, _16654 >> 1);
                    float4 _7666 = _1477.read(uint2(clamp(_7639 + _7656, int2(0), _7624 - int2(1))), 0);
                    float2 _7673 = mix(float2(1.0) - _7643, _7643, float2(_7656));
                    float _7679 = (_7666.y - _7621) / _7646;
                    float _7689 = 1.0 + (_7679 * _7679);
                    float _7695 = ((_7673.x * _7673.y) + 0.001000000047497451305389404296875) / (_7689 * _7689);
                    _16656 += _7695;
                    _16655 += (_7666.x * _7695);
                    _16654++;
                    continue;
                }
                _16657 = _16655 / _16656;
                break;
            } while(false);
            float4 _3593 = out.m_3447;
            float3 _7734 = powr(fast::max((powr(fast::max(_3593.xyz, float3(0.0)), float3(2.2000000476837158203125)) * (((_16606 * (1.0 - (in.m_3392 * _328._m16))) * _16657) + _16605)) + _16604, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3447.x = _7734.x;
            out.m_3447.y = _7734.y;
            out.m_3447.z = _7734.z;
            float4 _3606 = out.m_3447;
            float _7742 = _328._m6.w * _328._m34;
            float3 _7816 = transpose(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz)) * _328._m2[3].xyz;
            float3 _7817 = -_7816;
            float _7769 = _7817.z;
            float _7773 = fast::min(_7769, _3453._m0.z);
            float _7777 = fast::max(_7769, _3453._m0.z);
            float _7780 = _7777 - _7773;
            float _16706;
            if (_7780 > 1.0)
            {
                _16706 = ((fast::min(_7777, _328._m35) - fast::min(_7773, _328._m35)) + (_328._m37 * (exp((-fast::max(fast::max(_7773, _328._m35) - _328._m35, 0.0)) / _328._m37) - exp((-fast::max(fast::max(_7777, _328._m35) - _328._m35, 0.0)) / _328._m37)))) / _7780;
            }
            else
            {
                _16706 = exp((-fast::max((0.5 * (_7773 + _7777)) - _328._m35, 0.0)) / _328._m37);
            }
            float3 _3619 = mix(_3606.xyz, _328._m6.xyz, float3(_7742 * smoothstep(_328._m7.x, fast::max(_328._m7.y, _328._m7.x + 1.0), _3463 * mix(_16706, 1.0, _328._m36))));
            out.m_3447.x = _3619.x;
            out.m_3447.y = _3619.y;
            out.m_3447.z = _3619.z;
            if (_328._m42.z > 0.0)
            {
                float _16711;
                do
                {
                    if (_7591)
                    {
                        _16711 = 1.0;
                        break;
                    }
                    float _16707;
                    if (gl_FragCoord.z >= 0.89999997615814208984375)
                    {
                        _16707 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                    }
                    else
                    {
                        _16707 = gl_FragCoord.z;
                    }
                    float _7941 = (_328._m9.x * _328._m9.y) / ((_16707 * (_328._m9.y - _328._m9.x)) + _328._m9.x);
                    int2 _7944 = int2(_1477.get_width(), _1477.get_height());
                    float2 _7956 = ((gl_FragCoord.xy / float2(_328._m0.zw)) * float2(_7944)) - float2(0.5);
                    int2 _7959 = int2(floor(_7956));
                    float2 _7963 = _7956 - float2(_7959);
                    float _7966 = (0.02999999932944774627685546875 * _7941) + 0.0500000007450580596923828125;
                    float _16709;
                    float _16710;
                    _16710 = 0.0;
                    _16709 = 0.0;
                    for (int _16708 = 0; _16708 < 4; )
                    {
                        int2 _7976 = int2(_16708 & 1, _16708 >> 1);
                        float4 _7986 = _1477.read(uint2(clamp(_7959 + _7976, int2(0), _7944 - int2(1))), 0);
                        float2 _7993 = mix(float2(1.0) - _7963, _7963, float2(_7976));
                        float _7999 = (_7986.y - _7941) / _7966;
                        float _8009 = 1.0 + (_7999 * _7999);
                        float _8015 = ((_7993.x * _7993.y) + 0.001000000047497451305389404296875) / (_8009 * _8009);
                        _16710 += _8015;
                        _16709 += (_7986.x * _8015);
                        _16708++;
                        continue;
                    }
                    _16711 = _16709 / _16710;
                    break;
                } while(false);
                out.m_3447.x = _16711;
                out.m_3447.y = _16711;
                out.m_3447.z = _16711;
            }
            float _16716;
            do
            {
                if (_328._m6.w <= 0.0)
                {
                    _16716 = 0.0;
                    break;
                }
                float _16712;
                do
                {
                    if (_328._m28.y <= 0.0)
                    {
                        _16712 = 0.0;
                        break;
                    }
                    _16712 = smoothstep(_328._m28.x, fast::max(_328._m28.y, _328._m28.x + 1.0), distance(_7817, _3453._m0));
                    break;
                } while(false);
                float _16715;
                do
                {
                    if (_328._m7.w <= 0.0)
                    {
                        _16715 = 0.0;
                        break;
                    }
                    float _16714;
                    _16714 = 0.0;
                    for (int _16713 = 0; _16713 < 16; )
                    {
                        float2 _8132 = mix(_7817.xy, _3453._m0.xy, float2((float(_16713) + 0.5) * 0.0625));
                        float2 _8143 = fast::min(_8132 - _328._m8.xy, _328._m8.zw - _8132);
                        _16714 += (1.0 - smoothstep(0.0, _328._m7.w, fast::min(_8143.x, _8143.y)));
                        _16713++;
                        continue;
                    }
                    _16715 = 1.0 - exp(-(((_16714 * 0.375) * distance(_7817.xy, _3453._m0.xy)) / _328._m7.w));
                    break;
                } while(false);
                _16716 = _328._m6.w * fast::max(_16712, _16715);
                break;
            } while(false);
            if (_16716 > 0.0)
            {
                float4 _3648 = out.m_3447;
                float3 _8183 = fast::normalize(_3453._m0 + _7816);
                float4 _8217 = _901.sample(_901Smplr, float3(-_8183.x, _8183.yz));
                float _8240 = fast::max(dot(_8183, _328._m31.xyz), 0.0);
                float _8244 = 1.0 - abs(_8183.z);
                float _16718;
                do
                {
                    if (_328._m7.z <= 0.0)
                    {
                        _16718 = 0.0;
                        break;
                    }
                    float3 _8299 = fast::normalize(_8183);
                    float _8301 = _8299.z;
                    float _16717;
                    if (_8301 > 0.0)
                    {
                        _16717 = fast::clamp((fast::max(_328._m35 - _7769, 0.0) + (_328._m37 * exp((-fast::max(fast::max(_7769, _328._m35) - _328._m35, 0.0)) / _328._m37))) / (_8301 * _328._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _16717 = 1.0;
                    }
                    _16718 = (_7742 * (1.0 - smoothstep(0.0, _328._m7.z, _8301))) * mix(_16717, 1.0, _328._m36);
                    break;
                } while(false);
                float3 _3656 = mix(_3648.xyz, mix((_8217.xyz * _328._m30.xyz) + (_328._m33.xyz * ((((((_8240 * _8240) * _8240) * _8240) * _8244) * _8244) + (0.5 * powr(_8240, 64.0)))), _328._m6.xyz, float3(fast::max(_16718, _328._m6.w * _328._m30.w))), float3(_16716));
                out.m_3447.x = _3656.x;
                out.m_3447.y = _3656.y;
                out.m_3447.z = _3656.z;
            }
        }
        else
        {
            float4 _15614;
            if ((_1003._m14 & 33554432) == 33554432)
            {
                float3 _8431 = transpose(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz)) * _328._m2[3].xyz;
                float3 _8432 = -_8431;
                float3 _8387 = fast::normalize(_3453._m0 + _8431);
                float3 _8392 = faceforward(fast::normalize(_3453._m1), _8387, _3453._m1);
                float _8397 = fast::clamp(1.0 + dot(_8392, _8387), 0.0, 1.0);
                float3 _8400 = reflect(_8387, _8392);
                float4 _8448 = _901.sample(_901Smplr, float3(-_8400.x, _8400.yz));
                float _8471 = fast::max(dot(_8400, _328._m31.xyz), 0.0);
                float _8475 = 1.0 - abs(_8400.z);
                float _15613;
                do
                {
                    if (_328._m7.z <= 0.0)
                    {
                        _15613 = 0.0;
                        break;
                    }
                    float3 _8530 = fast::normalize(_8400);
                    float _8532 = _8530.z;
                    float _15612;
                    if (_8532 > 0.0)
                    {
                        float _8536 = _8432.z;
                        _15612 = fast::clamp((fast::max(_328._m35 - _8536, 0.0) + (_328._m37 * exp((-fast::max(fast::max(_8536, _328._m35) - _328._m35, 0.0)) / _328._m37))) / (_8532 * _328._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _15612 = 1.0;
                    }
                    _15613 = ((_328._m6.w * _328._m34) * (1.0 - smoothstep(0.0, _328._m7.z, _8532))) * mix(_15612, 1.0, _328._m36);
                    break;
                } while(false);
                float3 _8459 = mix((_8448.xyz * _328._m30.xyz) + (_328._m33.xyz * ((((((_8471 * _8471) * _8471) * _8471) * _8475) * _8475) + (0.5 * powr(_8471, 64.0)))), _328._m6.xyz, float3(fast::max(_15613, _328._m6.w * _328._m30.w)));
                _15614 = float4(_8459, mix(0.07999999821186065673828125, 1.0, (((_8397 * _8397) * _8397) * _8397) * _8397)) * _3453._m8;
            }
            else
            {
                float4 _15611;
                do
                {
                    if ((_1003._m14 & 2048) == 2048)
                    {
                        _15611 = mix(_1118.sample(_1118Smplr, _3453._m6), _1122.sample(_1122Smplr, _3453._m6), float4(_1003._m21));
                        break;
                    }
                    _15611 = _1118.sample(_1118Smplr, _3453._m6);
                    break;
                } while(false);
                _15614 = _15611 * _3453._m8;
            }
            float4 _15617;
            if (_328._m26 == 2)
            {
                float3 _15615;
                do
                {
                    int3 _8694 = clamp(int3(floor(((_3453._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                    int _8721 = (((((_8694.z * int(_328._m5._m3.y)) + _8694.y) * int(_328._m5._m3.x)) + _8694.x) * 2) + 1;
                    if (_1326._m0[_8721] < 3)
                    {
                        _15615 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1326._m0[_8721] < 6)
                        {
                            _15615 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1326._m0[_8721] < 9)
                            {
                                _15615 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _15615 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _8643 = _15615 * (0.5 + dot(_15614.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15313 = _15614;
                _15313.x = _8643.x;
                _15313.y = _8643.y;
                _15313.z = _8643.z;
                _15617 = _15313;
            }
            else
            {
                _15617 = _15614;
            }
            out.m_3447 = _15617;
            if ((_1003._m14 & 65536) == 65536)
            {
                float _8763 = fast::clamp((_3463 - _328._m17) * 0.0078125, 0.0, 1.0);
                float3 _15817;
                float3 _15818;
                float3 _15823;
                if (_8763 < 1.0)
                {
                    float4 _15745;
                    float3 _15746;
                    if ((_1003._m14 & 131072) == 131072)
                    {
                        _15746 = fast::normalize(_3453._m3);
                        _15745 = float4(_15617.xyz, powr(1.0 + _1003._m11, 4.0));
                    }
                    else
                    {
                        float3 _8895 = float3(_3453._m6, 1.0);
                        float3 _8906 = float3(_1003._m9, _1003._m9, 1.0);
                        float3 _8930 = float3(_3453._m6, 2.0);
                        float4 _8931 = _978.sample(_978Smplr, _8930.xy, uint(rint(_8930.z)));
                        float2 _8963;
                        _8963.x = _978.calculate_clamped_lod(_978Smplr, _3453._m6);
                        _8963.y = _978.calculate_unclamped_lod(_978Smplr, _3453._m6);
                        float _8985 = powr(1.0 + (_1003._m11 * _8931.w), 4.0);
                        _15746 = fast::normalize(float3x3(_3453._m4, _3453._m5, _3453._m3) * (((_978.sample(_978Smplr, _8895.xy, uint(rint(_8895.z))).xyz * 2.0) - float3(1.0)) * _8906));
                        _15745 = float4(_8931.xyz * _1003._m10, _8985 * fast::min(1.0 / (1.0 + (_8985 * ((1.0 / fast::clamp(length(((_978.sample(_978Smplr, _8895.xy, uint(rint(_8895.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _8906), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_8985 * ((1.0 / fast::clamp(length(((_978.sample(_978Smplr, _8895.xy, uint(rint(_8895.z)), level(fast::max(1.0, _8963.x))).xyz * 2.0) - float3(1.0)) * _8906), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _9037 = powr(fast::max(_15745.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _15328;
                    _15328.x = _9037.x;
                    _15328.y = _9037.y;
                    _15328.z = _9037.z;
                    float _9045 = fract(sin(dot(_3453._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _8775 = sin(_9045);
                    float _8777 = cos(_9045);
                    float3 _9160 = fast::normalize(_3453._m1);
                    float _9181 = 0.5 * _9160.z;
                    float4 _9219 = _1415.sample(_1415Smplr, _3453._m7);
                    float4 _9226 = _1415.sample(_1415Smplr, _3453._m7);
                    float _9191 = fast::max(0.25, _9219.y) * (1.0 - (_9226.x * _328._m16));
                    float3 _15748;
                    _15748 = float3(0.0);
                    for (int _15747 = 0; _15747 < _328._m27; )
                    {
                        float3 _9279 = (_328._m29[_15747]._m1.xyz * _328._m29[_15747]._m1.w) * _328._m13;
                        _15748 += (powr(fast::max(mix(float3(dot(_9279, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9279, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_328._m29[_15747]._m0.z, 0.0));
                        _15747++;
                        continue;
                    }
                    float3 _9214 = (powr(fast::max((powr(float3(2.0) + _901.sample(_901Smplr, _9160, level(6.0)).xyz, float3(2.0)) * float3(_328._m12)) * _9191, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _9181)) + (((_15748 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_9191), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _9181));
                    float3 _15760;
                    float3 _15763;
                    if (_328._m23 == 0)
                    {
                        int3 _9320 = clamp(int3(floor(((_3453._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                        int _9341 = ((((_9320.z * int(_328._m5._m3.y)) + _9320.y) * int(_328._m5._m3.x)) + _9320.x) * 2;
                        int _9347 = _9341 + 1;
                        float3 _15761;
                        float3 _15764;
                        _15764 = float3(0.0);
                        _15761 = float3(0.0);
                        float3 _16435;
                        float3 _16436;
                        for (int _15749 = 0; _15749 < _1326._m0[_9347]; _15764 = _16436, _15761 = _16435, _15749++)
                        {
                            int _9090 = _1326._m0[_9341] + _15749;
                            do
                            {
                                float3 _9384 = _2945._m1[_1343._m0[_9090]]._m0.xyz - _3453._m0;
                                float _9393 = fast::clamp(1.0 - (length(_9384) / _2945._m1[_1343._m0[_9090]]._m0.w), 0.0, 1.0);
                                if (_9393 <= 0.0)
                                {
                                    _16436 = _15764;
                                    _16435 = _15761;
                                    break;
                                }
                                float3 _9407 = fast::normalize(_328._m2 * float4(_9384, 0.0)).xyz;
                                float _9422 = dot(_9407, _15746);
                                float _16283;
                                if ((((_1003._m7 & 112) != int(0u)) || ((_1003._m7 & 8) != int(0u))) || (_1003._m14 != 0))
                                {
                                    _16283 = abs(_9422);
                                }
                                else
                                {
                                    _16283 = fast::max(0.0, _9422);
                                }
                                if ((_9393 * _16283) <= 0.0)
                                {
                                    _16436 = _15764;
                                    _16435 = _15761;
                                    break;
                                }
                                float3 _9494 = (_2945._m1[_1343._m0[_9090]]._m1.xyz * _2945._m1[_1343._m0[_9090]]._m1.w) * _328._m13;
                                float3 _9507 = powr(fast::max(mix(float3(dot(_9494, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9494, float3(_328._m14)) * _9393, float3(0.0)), float3(2.2000000476837158203125));
                                float _16341;
                                do
                                {
                                    if (_2945._m1[_1343._m0[_9090]]._m2.x < 0.0)
                                    {
                                        _16341 = 1.0;
                                        break;
                                    }
                                    float2 _9570 = float2(int2(_2295.get_width(), _2295.get_height()));
                                    float2 _9577 = _2945._m1[_1343._m0[_9090]]._m2 / _9570;
                                    float3 _9587 = _3453._m0 - _2945._m1[_1343._m0[_9090]]._m0.xyz;
                                    float _9599 = ((_2945._m1[_1343._m0[_9090]]._m0.w * 3.0) * (length(_9587) / _2945._m1[_1343._m0[_9090]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _9621 = (_3453._m0 + ((_3453._m1 * _9599) * (1.0 - fast::max(dot(_3453._m1, fast::normalize(-_9587)), 0.0)))) - _2945._m1[_1343._m0[_9090]]._m0.xyz;
                                    float _9627 = length(_9621) / _2945._m1[_1343._m0[_9090]]._m0.w;
                                    float3 _9758 = abs(_9621);
                                    float _9760 = _9758.x;
                                    float _9762 = _9758.y;
                                    bool _9763 = _9760 >= _9762;
                                    bool _9771;
                                    if (_9763)
                                    {
                                        _9771 = _9760 >= _9758.z;
                                    }
                                    else
                                    {
                                        _9771 = _9763;
                                    }
                                    int _16286;
                                    if (_9771)
                                    {
                                        _16286 = (_9621.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _9797 = _9762 >= _9760;
                                        bool _9805;
                                        if (_9797)
                                        {
                                            _9805 = _9762 >= _9758.z;
                                        }
                                        else
                                        {
                                            _9805 = _9797;
                                        }
                                        int _16288;
                                        if (_9805)
                                        {
                                            _16288 = (_9621.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16288 = (_9621.z > 0.0) ? 4 : 5;
                                        }
                                        _16286 = _16288;
                                    }
                                    float3 _16291;
                                    float3 _16296;
                                    if (_16286 == 0)
                                    {
                                        _16296 = float3(0.0, -1.0, 0.0);
                                        _16291 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16292;
                                        float3 _16297;
                                        if (_16286 == 1)
                                        {
                                            _16297 = float3(0.0, -1.0, 0.0);
                                            _16292 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16293;
                                            float3 _16298;
                                            if (_16286 == 2)
                                            {
                                                _16298 = float3(0.0, 0.0, 1.0);
                                                _16293 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _9869 = _16286 == 3;
                                                float3 _16294;
                                                if (_9869)
                                                {
                                                    _16294 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16294 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16286 == 4));
                                                }
                                                _16298 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_9869));
                                                _16293 = _16294;
                                            }
                                            _16297 = _16298;
                                            _16292 = _16293;
                                        }
                                        _16296 = _16297;
                                        _16291 = _16292;
                                    }
                                    float2 _9639 = float2(0.5) / _9570;
                                    float2 _9642 = _9577 + _9639;
                                    float2 _9648 = (_9577 + float2(0.03125)) - _9639;
                                    float _9655 = _9393 * fast::clamp(1.0 - (_3463 * 0.00048828125), 0.0, 1.0);
                                    int _16301;
                                    if (_9655 > 0.300000011920928955078125)
                                    {
                                        _16301 = 1;
                                    }
                                    else
                                    {
                                        _16301 = (_9655 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _9668 = max(1, (_328._m18 / _16301));
                                    float _16303;
                                    _16303 = 0.0;
                                    float _9742;
                                    for (int _16302 = 0; _16302 < _9668; _16303 = _9742, _16302++)
                                    {
                                        float3 _9714 = _9621 + (((_16291 * ((_8777 * _2562[_16302].x) - (_8775 * _2562[_16302].y))) - (_16296 * ((_8775 * _2562[_16302].x) + (_8777 * _2562[_16302].y)))) * _9599);
                                        float3 _9886 = abs(_9714);
                                        float _9888 = _9886.x;
                                        float _9890 = _9886.y;
                                        bool _9891 = _9888 >= _9890;
                                        bool _9899;
                                        if (_9891)
                                        {
                                            _9899 = _9888 >= _9886.z;
                                        }
                                        else
                                        {
                                            _9899 = _9891;
                                        }
                                        float _16304;
                                        float _16309;
                                        float _16314;
                                        int _16319;
                                        if (_9899)
                                        {
                                            bool _9905 = _9714.x > 0.0;
                                            float _16305;
                                            if (_9905)
                                            {
                                                _16305 = -_9714.z;
                                            }
                                            else
                                            {
                                                _16305 = _9714.z;
                                            }
                                            _16319 = _9905 ? 0 : 1;
                                            _16314 = _9888;
                                            _16309 = -_9714.y;
                                            _16304 = _16305;
                                        }
                                        else
                                        {
                                            bool _9925 = _9890 >= _9888;
                                            bool _9933;
                                            if (_9925)
                                            {
                                                _9933 = _9890 >= _9886.z;
                                            }
                                            else
                                            {
                                                _9933 = _9925;
                                            }
                                            float _16306;
                                            float _16311;
                                            float _16316;
                                            int _16321;
                                            if (_9933)
                                            {
                                                bool _9939 = _9714.y > 0.0;
                                                float _16312;
                                                if (_9939)
                                                {
                                                    _16312 = _9714.z;
                                                }
                                                else
                                                {
                                                    _16312 = -_9714.z;
                                                }
                                                _16321 = _9939 ? 2 : 3;
                                                _16316 = _9890;
                                                _16311 = _16312;
                                                _16306 = _9714.x;
                                            }
                                            else
                                            {
                                                bool _9957 = _9714.z > 0.0;
                                                float _16308;
                                                if (_9957)
                                                {
                                                    _16308 = _9714.x;
                                                }
                                                else
                                                {
                                                    _16308 = -_9714.x;
                                                }
                                                _16321 = _9957 ? 4 : 5;
                                                _16316 = _9886.z;
                                                _16311 = -_9714.y;
                                                _16306 = _16308;
                                            }
                                            _16319 = _16321;
                                            _16314 = _16316;
                                            _16309 = _16311;
                                            _16304 = _16306;
                                        }
                                        float2 _9982 = (float2(_16304, _16309) / float2(2.0 * _16314)) + float2(0.5);
                                        _9982.y = 1.0 - _9982.y;
                                        float3 _9738 = float3(fast::clamp(_9577 + (_9982 * float2(0.03125)), _9642, _9648), _9627);
                                        float _16324;
                                        do
                                        {
                                            if (_16319 == 0)
                                            {
                                                _16324 = _2295.sample_compare(_2295Smplr, _9738.xy, _9627);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16319 == 1)
                                                {
                                                    _16324 = _2306.sample_compare(_2306Smplr, _9738.xy, _9627);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16319 == 2)
                                                    {
                                                        _16324 = _2317.sample_compare(_2317Smplr, _9738.xy, _9627);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16319 == 3)
                                                        {
                                                            _16324 = _2328.sample_compare(_2328Smplr, _9738.xy, _9627);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16319 == 4)
                                                            {
                                                                _16324 = _2339.sample_compare(_2339Smplr, _9738.xy, _9627);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16324 = _2346.sample_compare(_2346Smplr, _9738.xy, _9627);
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
                                        _9742 = _16303 + _16324;
                                    }
                                    _16341 = _16303 / float(_9668);
                                    break;
                                } while(false);
                                if (_16341 <= 0.0)
                                {
                                    _16436 = _15764;
                                    _16435 = _15761;
                                    break;
                                }
                                _16436 = _15764 + ((_9507 * _16283) * _16341);
                                _16435 = _15761 + (((_9507 * _16341) * _15328.xyz) * powr(fast::max(0.0, dot(fast::normalize(_9407 + _3458), _15746)), _15745.w));
                                break;
                            } while(false);
                        }
                        _15763 = _15764;
                        _15760 = _15761;
                    }
                    else
                    {
                        _15763 = float3(0.0);
                        _15760 = float3(0.0);
                    }
                    float3 _15759;
                    float3 _15762;
                    _15762 = _15763;
                    _15759 = _15760;
                    spvUnsafeArray<uint4, 4> _9058;
                    float3 _17219;
                    float3 _17220;
                    for (int _15750 = 0; _15750 < _2975._m0; _15762 = _17220, _15759 = _17219, _15750++)
                    {
                        _9058[0] = _2982._m0[0u];
                        _9058[1] = _2982._m0[1u];
                        _9058[2] = _2982._m0[2u];
                        _9058[3] = _2982._m0[3u];
                        if ((_9058[_15750 >> 7][(_15750 >> 5) & 3] & (1u << uint(_15750 & 31))) != 0u)
                        {
                            float3 _16255;
                            float3 _16256;
                            do
                            {
                                float3 _10108 = _2975._m1[_15750]._m0.xyz - _3453._m0;
                                float _10117 = fast::clamp(1.0 - (length(_10108) / _2975._m1[_15750]._m0.w), 0.0, 1.0);
                                if (_10117 <= 0.0)
                                {
                                    _16256 = _15762;
                                    _16255 = _15759;
                                    break;
                                }
                                float3 _10131 = fast::normalize(_328._m2 * float4(_10108, 0.0)).xyz;
                                float _10146 = dot(_10131, _15746);
                                float _16103;
                                if ((((_1003._m7 & 112) != int(0u)) || ((_1003._m7 & 8) != int(0u))) || (_1003._m14 != 0))
                                {
                                    _16103 = abs(_10146);
                                }
                                else
                                {
                                    _16103 = fast::max(0.0, _10146);
                                }
                                if ((_10117 * _16103) <= 0.0)
                                {
                                    _16256 = _15762;
                                    _16255 = _15759;
                                    break;
                                }
                                float3 _10218 = (_2975._m1[_15750]._m1.xyz * _2975._m1[_15750]._m1.w) * _328._m13;
                                float3 _10231 = powr(fast::max(mix(float3(dot(_10218, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10218, float3(_328._m14)) * _10117, float3(0.0)), float3(2.2000000476837158203125));
                                float _16161;
                                do
                                {
                                    if (_2975._m1[_15750]._m2.x < 0.0)
                                    {
                                        _16161 = 1.0;
                                        break;
                                    }
                                    float2 _10294 = float2(int2(_2295.get_width(), _2295.get_height()));
                                    float2 _10301 = _2975._m1[_15750]._m2 / _10294;
                                    float3 _10311 = _3453._m0 - _2975._m1[_15750]._m0.xyz;
                                    float _10323 = ((_2975._m1[_15750]._m0.w * 3.0) * (length(_10311) / _2975._m1[_15750]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10345 = (_3453._m0 + ((_3453._m1 * _10323) * (1.0 - fast::max(dot(_3453._m1, fast::normalize(-_10311)), 0.0)))) - _2975._m1[_15750]._m0.xyz;
                                    float _10351 = length(_10345) / _2975._m1[_15750]._m0.w;
                                    float3 _10482 = abs(_10345);
                                    float _10484 = _10482.x;
                                    float _10486 = _10482.y;
                                    bool _10487 = _10484 >= _10486;
                                    bool _10495;
                                    if (_10487)
                                    {
                                        _10495 = _10484 >= _10482.z;
                                    }
                                    else
                                    {
                                        _10495 = _10487;
                                    }
                                    int _16106;
                                    if (_10495)
                                    {
                                        _16106 = (_10345.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10521 = _10486 >= _10484;
                                        bool _10529;
                                        if (_10521)
                                        {
                                            _10529 = _10486 >= _10482.z;
                                        }
                                        else
                                        {
                                            _10529 = _10521;
                                        }
                                        int _16108;
                                        if (_10529)
                                        {
                                            _16108 = (_10345.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16108 = (_10345.z > 0.0) ? 4 : 5;
                                        }
                                        _16106 = _16108;
                                    }
                                    float3 _16111;
                                    float3 _16116;
                                    if (_16106 == 0)
                                    {
                                        _16116 = float3(0.0, -1.0, 0.0);
                                        _16111 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16112;
                                        float3 _16117;
                                        if (_16106 == 1)
                                        {
                                            _16117 = float3(0.0, -1.0, 0.0);
                                            _16112 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16113;
                                            float3 _16118;
                                            if (_16106 == 2)
                                            {
                                                _16118 = float3(0.0, 0.0, 1.0);
                                                _16113 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10593 = _16106 == 3;
                                                float3 _16114;
                                                if (_10593)
                                                {
                                                    _16114 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16114 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16106 == 4));
                                                }
                                                _16118 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10593));
                                                _16113 = _16114;
                                            }
                                            _16117 = _16118;
                                            _16112 = _16113;
                                        }
                                        _16116 = _16117;
                                        _16111 = _16112;
                                    }
                                    float2 _10363 = float2(0.5) / _10294;
                                    float2 _10366 = _10301 + _10363;
                                    float2 _10372 = (_10301 + float2(0.03125)) - _10363;
                                    float _10379 = _10117 * fast::clamp(1.0 - (_3463 * 0.00048828125), 0.0, 1.0);
                                    int _16121;
                                    if (_10379 > 0.300000011920928955078125)
                                    {
                                        _16121 = 1;
                                    }
                                    else
                                    {
                                        _16121 = (_10379 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10392 = max(1, (_328._m18 / _16121));
                                    float _16123;
                                    _16123 = 0.0;
                                    float _10466;
                                    for (int _16122 = 0; _16122 < _10392; _16123 = _10466, _16122++)
                                    {
                                        float3 _10438 = _10345 + (((_16111 * ((_8777 * _2562[_16122].x) - (_8775 * _2562[_16122].y))) - (_16116 * ((_8775 * _2562[_16122].x) + (_8777 * _2562[_16122].y)))) * _10323);
                                        float3 _10610 = abs(_10438);
                                        float _10612 = _10610.x;
                                        float _10614 = _10610.y;
                                        bool _10615 = _10612 >= _10614;
                                        bool _10623;
                                        if (_10615)
                                        {
                                            _10623 = _10612 >= _10610.z;
                                        }
                                        else
                                        {
                                            _10623 = _10615;
                                        }
                                        float _16124;
                                        float _16129;
                                        float _16134;
                                        int _16139;
                                        if (_10623)
                                        {
                                            bool _10629 = _10438.x > 0.0;
                                            float _16125;
                                            if (_10629)
                                            {
                                                _16125 = -_10438.z;
                                            }
                                            else
                                            {
                                                _16125 = _10438.z;
                                            }
                                            _16139 = _10629 ? 0 : 1;
                                            _16134 = _10612;
                                            _16129 = -_10438.y;
                                            _16124 = _16125;
                                        }
                                        else
                                        {
                                            bool _10649 = _10614 >= _10612;
                                            bool _10657;
                                            if (_10649)
                                            {
                                                _10657 = _10614 >= _10610.z;
                                            }
                                            else
                                            {
                                                _10657 = _10649;
                                            }
                                            float _16126;
                                            float _16131;
                                            float _16136;
                                            int _16141;
                                            if (_10657)
                                            {
                                                bool _10663 = _10438.y > 0.0;
                                                float _16132;
                                                if (_10663)
                                                {
                                                    _16132 = _10438.z;
                                                }
                                                else
                                                {
                                                    _16132 = -_10438.z;
                                                }
                                                _16141 = _10663 ? 2 : 3;
                                                _16136 = _10614;
                                                _16131 = _16132;
                                                _16126 = _10438.x;
                                            }
                                            else
                                            {
                                                bool _10681 = _10438.z > 0.0;
                                                float _16128;
                                                if (_10681)
                                                {
                                                    _16128 = _10438.x;
                                                }
                                                else
                                                {
                                                    _16128 = -_10438.x;
                                                }
                                                _16141 = _10681 ? 4 : 5;
                                                _16136 = _10610.z;
                                                _16131 = -_10438.y;
                                                _16126 = _16128;
                                            }
                                            _16139 = _16141;
                                            _16134 = _16136;
                                            _16129 = _16131;
                                            _16124 = _16126;
                                        }
                                        float2 _10706 = (float2(_16124, _16129) / float2(2.0 * _16134)) + float2(0.5);
                                        _10706.y = 1.0 - _10706.y;
                                        float3 _10462 = float3(fast::clamp(_10301 + (_10706 * float2(0.03125)), _10366, _10372), _10351);
                                        float _16144;
                                        do
                                        {
                                            if (_16139 == 0)
                                            {
                                                _16144 = _2295.sample_compare(_2295Smplr, _10462.xy, _10351);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16139 == 1)
                                                {
                                                    _16144 = _2306.sample_compare(_2306Smplr, _10462.xy, _10351);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16139 == 2)
                                                    {
                                                        _16144 = _2317.sample_compare(_2317Smplr, _10462.xy, _10351);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16139 == 3)
                                                        {
                                                            _16144 = _2328.sample_compare(_2328Smplr, _10462.xy, _10351);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16139 == 4)
                                                            {
                                                                _16144 = _2339.sample_compare(_2339Smplr, _10462.xy, _10351);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16144 = _2346.sample_compare(_2346Smplr, _10462.xy, _10351);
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
                                        _10466 = _16123 + _16144;
                                    }
                                    _16161 = _16123 / float(_10392);
                                    break;
                                } while(false);
                                if (_16161 <= 0.0)
                                {
                                    _16256 = _15762;
                                    _16255 = _15759;
                                    break;
                                }
                                _16256 = _15762 + ((_10231 * _16103) * _16161);
                                _16255 = _15759 + (((_10231 * _16161) * _15328.xyz) * powr(fast::max(0.0, dot(fast::normalize(_10131 + _3458), _15746)), _15745.w));
                                break;
                            } while(false);
                            _17220 = _16256;
                            _17219 = _16255;
                        }
                        else
                        {
                            _17220 = _15762;
                            _17219 = _15759;
                        }
                    }
                    float3 _15813;
                    do
                    {
                        float4 _10882 = _1400.sample(_1400Smplr, _3453._m7);
                        float3 _10890 = ((_10882.xyz * 2.0) - float3(1.0)) * _328._m15;
                        float _10808 = length(_10890);
                        if (_10808 == 0.0)
                        {
                            _15813 = _15762;
                            break;
                        }
                        float _10834 = _10808 * ((dot(_3453._m3, fast::normalize(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz) * _10890)) < (-0.25)) ? 0.25 : 1.0);
                        if (_10834 == 0.0)
                        {
                            _15813 = _15762;
                            break;
                        }
                        float3 _10850 = (_3453._m0 * 0.0500000007450580596923828125) + float3(float(_328._m11) * 0.0005000000237487256526947021484375);
                        float3 _10905 = floor(_10850);
                        float3 _10908 = _10850 - _10905;
                        float3 _10916 = (_10908 * _10908) * (float3(3.0) - (_10908 * 2.0));
                        float3 _10990 = fract(_10905 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10999 = _10990 + float3(dot(_10990, _10990.yxz + float3(19.1900005340576171875)));
                        float _11001 = _10999.x;
                        float _11003 = _10999.y;
                        float _11006 = _10999.z;
                        float3 _11033 = fract((_10905 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11042 = _11033 + float3(dot(_11033, _11033.yxz + float3(19.1900005340576171875)));
                        float _11044 = _11042.x;
                        float _11046 = _11042.y;
                        float _11049 = _11042.z;
                        float _10930 = _10916.x;
                        float3 _11076 = fract((_10905 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11085 = _11076 + float3(dot(_11076, _11076.yxz + float3(19.1900005340576171875)));
                        float _11087 = _11085.x;
                        float _11089 = _11085.y;
                        float _11092 = _11085.z;
                        float3 _11119 = fract((_10905 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11128 = _11119 + float3(dot(_11119, _11119.yxz + float3(19.1900005340576171875)));
                        float _11130 = _11128.x;
                        float _11132 = _11128.y;
                        float _11135 = _11128.z;
                        float _10948 = _10916.z;
                        float3 _11162 = fract((_10905 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11171 = _11162 + float3(dot(_11162, _11162.yxz + float3(19.1900005340576171875)));
                        float _11173 = _11171.x;
                        float _11175 = _11171.y;
                        float _11178 = _11171.z;
                        float3 _11205 = fract((_10905 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11214 = _11205 + float3(dot(_11205, _11205.yxz + float3(19.1900005340576171875)));
                        float _11216 = _11214.x;
                        float _11218 = _11214.y;
                        float _11221 = _11214.z;
                        float3 _11248 = fract((_10905 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11257 = _11248 + float3(dot(_11248, _11248.yxz + float3(19.1900005340576171875)));
                        float _11259 = _11257.x;
                        float _11261 = _11257.y;
                        float _11264 = _11257.z;
                        float3 _11291 = fract((_10905 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11300 = _11291 + float3(dot(_11291, _11291.yxz + float3(19.1900005340576171875)));
                        float _11302 = _11300.x;
                        float _11304 = _11300.y;
                        float _11307 = _11300.z;
                        float _10985 = mix(mix(mix(dot(_10908, float3(-1.0) + (fract(float3((_11001 + _11003) * _11006, (_11001 + _11006) * _11003, (_11003 + _11006) * _11001)) * 2.0)), dot(_10908 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_11044 + _11046) * _11049, (_11044 + _11049) * _11046, (_11046 + _11049) * _11044)) * 2.0)), _10930), mix(dot(_10908 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11087 + _11089) * _11092, (_11087 + _11092) * _11089, (_11089 + _11092) * _11087)) * 2.0)), dot(_10908 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11130 + _11132) * _11135, (_11130 + _11135) * _11132, (_11132 + _11135) * _11130)) * 2.0)), _10930), _10948), mix(mix(dot(_10908 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11173 + _11175) * _11178, (_11173 + _11178) * _11175, (_11175 + _11178) * _11173)) * 2.0)), dot(_10908 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11216 + _11218) * _11221, (_11216 + _11221) * _11218, (_11218 + _11221) * _11216)) * 2.0)), _10930), mix(dot(_10908 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_11259 + _11261) * _11264, (_11259 + _11264) * _11261, (_11261 + _11264) * _11259)) * 2.0)), dot(_10908 - float3(1.0), float3(-1.0) + (fract(float3((_11302 + _11304) * _11307, (_11302 + _11307) * _11304, (_11304 + _11307) * _11302)) * 2.0)), _10930), _10948), _10916.y);
                        _15813 = _15762 + fast::max(float3(0.0), ((_9214 + _15762) * _10834) * fast::clamp(powr(1.019999980926513671875 - abs(_10985), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _11352 = (_1003._m7 & 112) != int(0u);
                    bool _11356 = (_1003._m7 & 8) != int(0u);
                    bool _11359 = _1003._m14 != 0;
                    float3 _15815;
                    float3 _15816;
                    _15816 = _15813;
                    _15815 = _15759;
                    float3 _17233;
                    float3 _17234;
                    float _17379;
                    float _16016;
                    for (int _15814 = 0; _15814 < _328._m27; _16016 = _17379, _15816 = _17234, _15815 = _17233, _15814++)
                    {
                        float3 _11379 = fast::normalize(_328._m2 * float4(_328._m29[_15814]._m0.xyz, 0.0)).xyz;
                        float _11383 = dot(_11379, _15746);
                        float _15984;
                        if ((_11352 || _11356) || _11359)
                        {
                            _15984 = abs(_11383);
                        }
                        else
                        {
                            _15984 = fast::max(0.0, _11383);
                        }
                        if (_15984 <= 0.0)
                        {
                            _17379 = _16016;
                            _17234 = _15816;
                            _17233 = _15815;
                            continue;
                        }
                        float _16032;
                        if (_328._m29[_15814]._m5 > 0.0)
                        {
                            float _11498 = mix(1.0, _1750.sample(_1750Smplr, (((_3453._m0.xy + (_328._m41.xy * (_328._m41.z - _3453._m0.z))) - _328._m40.xy) * _328._m40.zw), level(0.0)).x, _328._m29[_15814]._m5 * fast::clamp(1.0 - ((_3453._m0.z - _328._m41.z) * _328._m41.w), 0.0, 1.0));
                            if (_11498 <= 0.0)
                            {
                                _17379 = _16016;
                                _17234 = _15816;
                                _17233 = _15815;
                                continue;
                            }
                            _16032 = _11498;
                        }
                        else
                        {
                            _16032 = 1.0;
                        }
                        float _16011;
                        do
                        {
                            if (_328._m29[_15814]._m3 == 0)
                            {
                                _16011 = 1.0;
                                break;
                            }
                            float2 _11550 = float2(1.0) / float2(int3(_1865.get_width(), _1865.get_height(), _1865.get_array_size()).xy);
                            bool _16003;
                            float _16012;
                            int _15987 = 0;
                            for (;;)
                            {
                                if (_15987 < _328._m29[_15814]._m3)
                                {
                                    int _11633 = _15987 / 4;
                                    int _11635 = spvSMod(_15987, 4);
                                    float4 _11651 = _328._m29[_15814]._m7[_15987] * float4(_3453._m0 + (_9160 * _328._m29[_15814]._m2[_11633][_11635]), 1.0);
                                    float _11654 = _11651.x * 0.5;
                                    float _11655 = _11654 + 0.5;
                                    float _11658 = _11651.y * 0.5;
                                    float _11659 = 0.5 - _11658;
                                    float _11661 = _11651.z;
                                    float3 _11662 = float3(_11655, _11659, _11661);
                                    float _11678 = _11550.x * 2.0;
                                    float _11679 = fast::min(fast::min(_11655, _11659), fast::min(0.5 - _11654, _11658 + 0.5)) - _11678;
                                    if ((isunordered(_11679, 0.0) || _11679 < 0.0))
                                    {
                                        _15987++;
                                        continue;
                                    }
                                    float _11727 = float(_328._m29[_15814]._m4 + _15987);
                                    int _15988;
                                    float _15989;
                                    _15989 = 0.0;
                                    _15988 = -1;
                                    float _16010;
                                    for (; _15988 <= 1; _15989 = _16010, _15988++)
                                    {
                                        _16010 = _15989;
                                        for (int _16008 = -1; _16008 <= 1; )
                                        {
                                            float4 _11754 = float4(_11662.xy + (float2(float(_15988), float(_16008)) * _11550), _11727, _11661);
                                            _16010 += _1865.sample_compare(_1865Smplr, _11754.xy, uint(rint(_11754.z)), _11661);
                                            _16008++;
                                            continue;
                                        }
                                    }
                                    float _11768 = _15989 * 0.111111111938953399658203125;
                                    int _11699 = _15987 + 1;
                                    bool _11705 = _328._m29[_15814]._m6 > 0.0;
                                    float _15990;
                                    if ((_11699 == _328._m29[_15814]._m3) && _11705)
                                    {
                                        _15990 = mix(1.0, _11768, fast::clamp(_11679 / _328._m29[_15814]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _15990 = _11768;
                                    }
                                    float _11575 = _11679 * 10.0;
                                    bool _11577 = _11575 < 1.0;
                                    bool _11584;
                                    if (_11577)
                                    {
                                        _11584 = _11699 < _328._m29[_15814]._m3;
                                    }
                                    else
                                    {
                                        _11584 = _11577;
                                    }
                                    float _16000;
                                    if (_11584)
                                    {
                                        float4 _11793 = _328._m29[_15814]._m7[_11699] * float4(_3453._m0 + (_9160 * _328._m29[_15814]._m2[_11699 / 4][spvSMod(_11699, 4)]), 1.0);
                                        float _11796 = _11793.x * 0.5;
                                        float _11797 = _11796 + 0.5;
                                        float _11800 = _11793.y * 0.5;
                                        float _11801 = 0.5 - _11800;
                                        float _11803 = _11793.z;
                                        float3 _11804 = float3(_11797, _11801, _11803);
                                        float _11821 = fast::min(fast::min(_11797, _11801), fast::min(0.5 - _11796, _11800 + 0.5)) - _11678;
                                        float _16001;
                                        if (_11821 >= 0.0)
                                        {
                                            float _11869 = float(_328._m29[_15814]._m4 + _11699);
                                            int _15995;
                                            float _15996;
                                            _15996 = 0.0;
                                            _15995 = -1;
                                            float _16007;
                                            for (; _15995 <= 1; _15996 = _16007, _15995++)
                                            {
                                                _16007 = _15996;
                                                for (int _16005 = -1; _16005 <= 1; )
                                                {
                                                    float4 _11896 = float4(_11804.xy + (float2(float(_15995), float(_16005)) * _11550), _11869, _11803);
                                                    _16007 += _1865.sample_compare(_1865Smplr, _11896.xy, uint(rint(_11896.z)), _11803);
                                                    _16005++;
                                                    continue;
                                                }
                                            }
                                            float _11910 = _15996 * 0.111111111938953399658203125;
                                            float _15997;
                                            if (((_15987 + 2) == _328._m29[_15814]._m3) && _11705)
                                            {
                                                _15997 = mix(1.0, _11910, fast::clamp(_11821 / _328._m29[_15814]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _15997 = _11910;
                                            }
                                            _16001 = mix(_15997, _15990, _11575);
                                        }
                                        else
                                        {
                                            float _16002;
                                            if (_11705)
                                            {
                                                _16002 = mix(1.0, _15990, _11575);
                                            }
                                            else
                                            {
                                                _16002 = _15990;
                                            }
                                            _16001 = _16002;
                                        }
                                        _16000 = _16001;
                                    }
                                    else
                                    {
                                        _16000 = _15990;
                                    }
                                    _16012 = _16000;
                                    _16003 = true;
                                    break;
                                }
                                else
                                {
                                    _16012 = _16016;
                                    _16003 = false;
                                    break;
                                }
                            }
                            if (_16003)
                            {
                                _16011 = _16012;
                                break;
                            }
                            _16011 = 1.0;
                            break;
                        } while(false);
                        float _11425 = _16032 * _16011;
                        if (_11425 <= 0.0)
                        {
                            _17379 = _16011;
                            _17234 = _15816;
                            _17233 = _15815;
                            continue;
                        }
                        float3 _11930 = (_328._m29[_15814]._m1.xyz * _328._m29[_15814]._m1.w) * _328._m13;
                        float3 _11943 = powr(fast::max(mix(float3(dot(_11930, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11930, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        _17379 = _16011;
                        _17234 = _15816 + ((_11943 * _15984) * _11425);
                        _17233 = _15815 + (((_11943 * _11425) * _15328.xyz) * powr(fast::max(0.0, dot(fast::normalize(_11379 + _3458), _15746)), _15745.w));
                    }
                    _15823 = _15815;
                    _15818 = _15816;
                    _15817 = _9214;
                }
                else
                {
                    _15823 = float3(0.0);
                    _15818 = float3(0.0);
                    _15817 = float3(0.0);
                }
                float3 _15832;
                float3 _15833;
                float3 _15834;
                if (_8763 > 0.0)
                {
                    float3 _8801 = float3(_8763);
                    bool _11995;
                    if (_3473)
                    {
                        _11995 = (_1003._m7 & 120) == 0;
                    }
                    else
                    {
                        _11995 = _3473;
                    }
                    float3 _11998 = fast::normalize(_3453._m1);
                    float3 _15820;
                    _15820 = float3(0.0);
                    float3 _17235;
                    for (int _15819 = 0; _15819 < _328._m27; _15820 = _17235, _15819++)
                    {
                        float _12011 = dot(_328._m29[_15819]._m0.xyz, _11998);
                        float _15962;
                        if (_11995)
                        {
                            _15962 = fast::max(0.0, _12011);
                        }
                        else
                        {
                            _15962 = abs(_12011);
                        }
                        if (_15962 <= 0.0)
                        {
                            _17235 = _15820;
                            continue;
                        }
                        float _15964;
                        if (_328._m29[_15819]._m5 > 0.0)
                        {
                            _15964 = mix(1.0, _1750.sample(_1750Smplr, (((_3453._m0.xy + (_328._m41.xy * (_328._m41.z - _3453._m0.z))) - _328._m40.xy) * _328._m40.zw), level(0.0)).x, _328._m29[_15819]._m5 * fast::clamp(1.0 - ((_3453._m0.z - _328._m41.z) * _328._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _15964 = 1.0;
                        }
                        float _15977;
                        if (_15964 > 0.0)
                        {
                            float _15967;
                            do
                            {
                                int _12127 = _328._m29[_15819]._m3 - 1;
                                if (_12127 < 0)
                                {
                                    _15967 = 1.0;
                                    break;
                                }
                                float4 _12208 = _328._m29[_15819]._m7[_12127] * float4(_3453._m0 + (_11998 * _328._m29[_15819]._m2[_12127 / 4][spvSMod(_12127, 4)]), 1.0);
                                float _12211 = _12208.x * 0.5;
                                float _12212 = _12211 + 0.5;
                                float _12215 = _12208.y * 0.5;
                                float _12216 = 0.5 - _12215;
                                float _12218 = _12208.z;
                                float _12236 = fast::min(fast::min(_12212, _12216), fast::min(0.5 - _12211, _12215 + 0.5)) - ((float2(1.0) / float2(int3(_1865.get_width(), _1865.get_height(), _1865.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_12236, 0.0) || _12236 < 0.0))
                                {
                                    _15967 = 1.0;
                                    break;
                                }
                                float4 _12163 = float4(_12212, _12216, float(_328._m29[_15819]._m4 + _12127), _12218);
                                float _12165 = _1865.sample_compare(_1865Smplr, _12163.xy, uint(rint(_12163.z)), _12218);
                                float _15966;
                                if (_328._m29[_15819]._m6 > 0.0)
                                {
                                    _15966 = mix(1.0, _12165, fast::clamp(_12236 / _328._m29[_15819]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _15966 = _12165;
                                }
                                _15967 = _15966;
                                break;
                            } while(false);
                            _15977 = _15964 * _15967;
                        }
                        else
                        {
                            _15977 = _15964;
                        }
                        float3 _12258 = (_328._m29[_15819]._m1.xyz * _328._m29[_15819]._m1.w) * _328._m13;
                        _17235 = _15820 + ((powr(fast::max(mix(float3(dot(_12258, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12258, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _15962) * _15977);
                    }
                    _15834 = mix(_15817, _3453._m9, _8801);
                    _15833 = mix(_15818, _3453._m10 + _15820, _8801);
                    _15832 = _15823 * (1.0 - _8763);
                }
                else
                {
                    _15834 = _15817;
                    _15833 = _15818;
                    _15832 = _15823;
                }
                float _15885;
                do
                {
                    if (_328._m42.x <= 0.0)
                    {
                        _15885 = 1.0;
                        break;
                    }
                    float _15881;
                    if (gl_FragCoord.z >= 0.89999997615814208984375)
                    {
                        _15881 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                    }
                    else
                    {
                        _15881 = gl_FragCoord.z;
                    }
                    float _12327 = (_328._m9.x * _328._m9.y) / ((_15881 * (_328._m9.y - _328._m9.x)) + _328._m9.x);
                    int2 _12330 = int2(_1477.get_width(), _1477.get_height());
                    float2 _12342 = ((gl_FragCoord.xy / float2(_328._m0.zw)) * float2(_12330)) - float2(0.5);
                    int2 _12345 = int2(floor(_12342));
                    float2 _12349 = _12342 - float2(_12345);
                    float _12352 = (0.02999999932944774627685546875 * _12327) + 0.0500000007450580596923828125;
                    float _15883;
                    float _15884;
                    _15884 = 0.0;
                    _15883 = 0.0;
                    for (int _15882 = 0; _15882 < 4; )
                    {
                        int2 _12362 = int2(_15882 & 1, _15882 >> 1);
                        float4 _12372 = _1477.read(uint2(clamp(_12345 + _12362, int2(0), _12330 - int2(1))), 0);
                        float2 _12379 = mix(float2(1.0) - _12349, _12349, float2(_12362));
                        float _12385 = (_12372.y - _12327) / _12352;
                        float _12395 = 1.0 + (_12385 * _12385);
                        float _12401 = ((_12379.x * _12379.y) + 0.001000000047497451305389404296875) / (_12395 * _12395);
                        _15884 += _12401;
                        _15883 += (_12372.x * _12401);
                        _15882++;
                        continue;
                    }
                    _15885 = _15883 / _15884;
                    break;
                } while(false);
                float4 _3742 = out.m_3447;
                float3 _12440 = powr(fast::max((powr(fast::max(_3742.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), ((_15834 * (1.0 - (in.m_3392 * _328._m16))) * _15885) + _15833, float3(_1003._m19))) + (_15832 * _1003._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3447.x = _12440.x;
                out.m_3447.y = _12440.y;
                out.m_3447.z = _12440.z;
            }
            if ((_1003._m14 & 262144) == 262144)
            {
                float4 _3768 = out.m_3447;
                float3 _3770 = _3768.xyz + (_15617.xyz * _1003._m20);
                out.m_3447.x = _3770.x;
                out.m_3447.y = _3770.y;
                out.m_3447.z = _3770.z;
            }
            float4 _3778 = out.m_3447;
            float4 _15960;
            do
            {
                float _12568 = _328._m6.w * _328._m34;
                float3 _12642 = transpose(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz)) * _328._m2[3].xyz;
                float3 _12643 = -_12642;
                float _12595 = _12643.z;
                float _12599 = fast::min(_12595, _3453._m0.z);
                float _12603 = fast::max(_12595, _3453._m0.z);
                float _12606 = _12603 - _12599;
                float _15937;
                if (_12606 > 1.0)
                {
                    _15937 = ((fast::min(_12603, _328._m35) - fast::min(_12599, _328._m35)) + (_328._m37 * (exp((-fast::max(fast::max(_12599, _328._m35) - _328._m35, 0.0)) / _328._m37) - exp((-fast::max(fast::max(_12603, _328._m35) - _328._m35, 0.0)) / _328._m37)))) / _12606;
                }
                else
                {
                    _15937 = exp((-fast::max((0.5 * (_12599 + _12603)) - _328._m35, 0.0)) / _328._m37);
                }
                float _12582 = _12568 * smoothstep(_328._m7.x, fast::max(_328._m7.y, _328._m7.x + 1.0), _3463 * mix(_15937, 1.0, _328._m36));
                float _15942;
                do
                {
                    if (_328._m6.w <= 0.0)
                    {
                        _15942 = 0.0;
                        break;
                    }
                    float _15938;
                    do
                    {
                        if (_328._m28.y <= 0.0)
                        {
                            _15938 = 0.0;
                            break;
                        }
                        _15938 = smoothstep(_328._m28.x, fast::max(_328._m28.y, _328._m28.x + 1.0), distance(_12643, _3453._m0));
                        break;
                    } while(false);
                    float _15941;
                    do
                    {
                        if (_328._m7.w <= 0.0)
                        {
                            _15941 = 0.0;
                            break;
                        }
                        float _15940;
                        _15940 = 0.0;
                        for (int _15939 = 0; _15939 < 16; )
                        {
                            float2 _12810 = mix(_12643.xy, _3453._m0.xy, float2((float(_15939) + 0.5) * 0.0625));
                            float2 _12821 = fast::min(_12810 - _328._m8.xy, _328._m8.zw - _12810);
                            _15940 += (1.0 - smoothstep(0.0, _328._m7.w, fast::min(_12821.x, _12821.y)));
                            _15939++;
                            continue;
                        }
                        _15941 = 1.0 - exp(-(((_15940 * 0.375) * distance(_12643.xy, _3453._m0.xy)) / _328._m7.w));
                        break;
                    } while(false);
                    _15942 = _328._m6.w * fast::max(_15938, _15941);
                    break;
                } while(false);
                float _15949;
                if ((_1003._m14 & 16777216) == 16777216)
                {
                    _15949 = 1.0 - smoothstep(_1003._m24, _1003._m25, _3463);
                }
                else
                {
                    _15949 = 1.0;
                }
                if ((_1003._m14 & 67108864) == 67108864)
                {
                    float3 _12482 = mix(_3778.xyz, _328._m6.xyz, float3(_12582));
                    float4 _15568;
                    _15568.x = _12482.x;
                    _15568.y = _12482.y;
                    _15568.z = _12482.z;
                    float3 _12861 = fast::normalize(_3453._m0 + _12642);
                    float4 _12895 = _901.sample(_901Smplr, float3(-_12861.x, _12861.yz));
                    float _12918 = fast::max(dot(_12861, _328._m31.xyz), 0.0);
                    float _12922 = 1.0 - abs(_12861.z);
                    float _15955;
                    do
                    {
                        if (_328._m7.z <= 0.0)
                        {
                            _15955 = 0.0;
                            break;
                        }
                        float3 _12977 = fast::normalize(_12861);
                        float _12979 = _12977.z;
                        float _15954;
                        if (_12979 > 0.0)
                        {
                            _15954 = fast::clamp((fast::max(_328._m35 - _12595, 0.0) + (_328._m37 * exp((-fast::max(fast::max(_12595, _328._m35) - _328._m35, 0.0)) / _328._m37))) / (_12979 * _328._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15954 = 1.0;
                        }
                        _15955 = (_12568 * (1.0 - smoothstep(0.0, _328._m7.z, _12979))) * mix(_15954, 1.0, _328._m36);
                        break;
                    } while(false);
                    _15960 = float4(mix(_15568.xyz, mix((_12895.xyz * _328._m30.xyz) + (_328._m33.xyz * ((((((_12918 * _12918) * _12918) * _12918) * _12922) * _12922) + (0.5 * powr(_12918, 64.0)))), _328._m6.xyz, float3(fast::max(_15955, _328._m6.w * _328._m30.w))), float3(_15942)), _3778.w * _15949);
                    break;
                }
                float4 _15961;
                if (_1003._m26 < 0.0)
                {
                    float3 _12519 = mix(_3778.xyz, _328._m6.xyz, float3(_12582));
                    float4 _15590 = _3778;
                    _15590.x = _12519.x;
                    _15590.y = _12519.y;
                    _15590.z = _12519.z;
                    float3 _13062 = fast::normalize(_3453._m0 + _12642);
                    float4 _13096 = _901.sample(_901Smplr, float3(-_13062.x, _13062.yz));
                    float _13119 = fast::max(dot(_13062, _328._m31.xyz), 0.0);
                    float _13123 = 1.0 - abs(_13062.z);
                    float _15951;
                    do
                    {
                        if (_328._m7.z <= 0.0)
                        {
                            _15951 = 0.0;
                            break;
                        }
                        float3 _13178 = fast::normalize(_13062);
                        float _13180 = _13178.z;
                        float _15950;
                        if (_13180 > 0.0)
                        {
                            _15950 = fast::clamp((fast::max(_328._m35 - _12595, 0.0) + (_328._m37 * exp((-fast::max(fast::max(_12595, _328._m35) - _328._m35, 0.0)) / _328._m37))) / (_13180 * _328._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15950 = 1.0;
                        }
                        _15951 = (_12568 * (1.0 - smoothstep(0.0, _328._m7.z, _13180))) * mix(_15950, 1.0, _328._m36);
                        break;
                    } while(false);
                    float3 _12532 = mix(_15590.xyz, mix((_13096.xyz * _328._m30.xyz) + (_328._m33.xyz * ((((((_13119 * _13119) * _13119) * _13119) * _13123) * _13123) + (0.5 * powr(_13119, 64.0)))), _328._m6.xyz, float3(fast::max(_15951, _328._m6.w * _328._m30.w))), float3(_15942));
                    float4 _15603 = _15590;
                    _15603.x = _12532.x;
                    _15603.y = _12532.y;
                    _15603.z = _12532.z;
                    _15961 = _15603;
                }
                else
                {
                    _15961 = mix(float4(_1003._m26, _1003._m26, _1003._m26, _1003._m27), _3778, float4(((1.0 - _12582) * (1.0 - _15942)) * _15949));
                }
                _15960 = _15961;
                break;
            } while(false);
            out.m_3447 = _15960;
        }
        if (_328._m26 == 1)
        {
            float3 _16719;
            do
            {
                int3 _13307 = clamp(int3(floor(((_3453._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                int _13334 = (((((_13307.z * int(_328._m5._m3.y)) + _13307.y) * int(_328._m5._m3.x)) + _13307.x) * 2) + 1;
                if (_1326._m0[_13334] < 3)
                {
                    _16719 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1326._m0[_13334] < 6)
                    {
                        _16719 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1326._m0[_13334] < 9)
                        {
                            _16719 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _16719 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3447.x = _16719.x;
            out.m_3447.y = _16719.y;
            out.m_3447.z = _16719.z;
        }
        break;
    } while(false);
    return out;
}

