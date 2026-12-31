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

struct _1329
{
    int _m0[1];
};

struct _1346
{
    int _m0[1];
};

struct _2932
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _2934
{
    int _m0;
    _2932 _m1[1];
};

struct _2964
{
    int _m0;
    _2932 _m1[1];
};

struct _2971
{
    uint4 _m0[4];
    float _m1;
};

constant float _15614 = {};
constant float4 _17685 = {};

constant spvUnsafeArray<float2, 16> _2552 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3444 [[color(0)]];
    float m_3402 [[color(1)]];
};

struct main0_in
{
    float3 m_3450_m0 [[user(locn0)]];
    float3 m_3450_m1 [[user(locn1)]];
    float3 m_3450_m2 [[user(locn2)]];
    float3 m_3450_m3 [[user(locn3)]];
    float3 m_3450_m4 [[user(locn4)]];
    float3 m_3450_m5 [[user(locn5)]];
    float2 m_3450_m6 [[user(locn6)]];
    float3 m_3450_m7 [[user(locn7)]];
    float4 m_3450_m8 [[user(locn8)]];
    float3 m_3450_m9 [[user(locn9)]];
    float3 m_3450_m10 [[user(locn10)]];
    float m_3450_m11 [[user(locn11)]];
    float m_3383 [[user(locn13)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _326& _328 [[buffer(0)]], constant _2971& _2973 [[buffer(1)]], constant _1001& _1003 [[buffer(2)]], const device _2934& _2936 [[buffer(3)]], const device _2964& _2966 [[buffer(4)]], const device _1329& _1331 [[buffer(5)]], const device _1346& _1348 [[buffer(6)]], texture2d_array<float> _978 [[texture(0)]], depth2d<float> _2285 [[texture(1)]], depth2d<float> _2296 [[texture(2)]], depth2d<float> _2307 [[texture(3)]], depth2d<float> _2318 [[texture(4)]], depth2d<float> _2329 [[texture(5)]], depth2d<float> _2336 [[texture(6)]], texture3d<float> _1405 [[texture(7)]], texture3d<float> _1420 [[texture(8)]], texturecube<float> _901 [[texture(9)]], texture2d<float> _1118 [[texture(10)]], texture2d<float> _1122 [[texture(11)]], depth2d_array<float> _1855 [[texture(12)]], texture2d<float> _1740 [[texture(13)]], texture2d<float> _1488 [[texture(14)]], sampler _978Smplr [[sampler(0)]], sampler _2285Smplr [[sampler(1)]], sampler _2296Smplr [[sampler(2)]], sampler _2307Smplr [[sampler(3)]], sampler _2318Smplr [[sampler(4)]], sampler _2329Smplr [[sampler(5)]], sampler _2336Smplr [[sampler(6)]], sampler _1405Smplr [[sampler(7)]], sampler _1420Smplr [[sampler(8)]], sampler _901Smplr [[sampler(9)]], sampler _1118Smplr [[sampler(10)]], sampler _1122Smplr [[sampler(11)]], sampler _1855Smplr [[sampler(12)]], sampler _1740Smplr [[sampler(13)]], sampler _1488Smplr [[sampler(14)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _257 _3450 = {};
    _3450._m0 = in.m_3450_m0;
    _3450._m1 = in.m_3450_m1;
    _3450._m2 = in.m_3450_m2;
    _3450._m3 = in.m_3450_m3;
    _3450._m4 = in.m_3450_m4;
    _3450._m5 = in.m_3450_m5;
    _3450._m6 = in.m_3450_m6;
    _3450._m7 = in.m_3450_m7;
    _3450._m8 = in.m_3450_m8;
    _3450._m9 = in.m_3450_m9;
    _3450._m10 = in.m_3450_m10;
    _3450._m11 = in.m_3450_m11;
    do
    {
        out.m_3402 = gl_FragCoord.z;
        bool _3407 = _2973._m1 > 0.0;
        bool _3417;
        if (_3407)
        {
            _3417 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) < _2973._m1;
        }
        else
        {
            _3417 = _3407;
        }
        if (_3417)
        {
            discard_fragment();
        }
        bool _3423 = _2973._m1 < 0.0;
        bool _3434;
        if (_3423)
        {
            _3434 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) >= (1.0 + _2973._m1);
        }
        else
        {
            _3434 = _3423;
        }
        if (_3434)
        {
            discard_fragment();
        }
        if (_328._m25 != 0)
        {
            out.m_3444 = float4(1.0);
            break;
        }
        float3 _3455 = fast::normalize(-_3450._m2);
        float _3460 = length(_3450._m2);
        bool _3470 = _1003._m14 == 0;
        if (_3470)
        {
            float3 _3907 = float3(_3450._m6, 0.0);
            float4 _3908 = _978.sample(_978Smplr, _3907.xy, uint(rint(_3907.z)));
            float4 _16473;
            do
            {
                if (int3(_978.get_width(), _978.get_height(), _978.get_array_size()).z < 4)
                {
                    _16473 = float4(0.0);
                    break;
                }
                float3 _3925 = float3(_3450._m6, 3.0);
                _16473 = _978.sample(_978Smplr, _3925.xy, uint(rint(_3925.z)));
                break;
            } while(false);
            float3 _3490 = _3908.xyz * (1.0 - _16473.w);
            _3908.x = _3490.x;
            _3908.y = _3490.y;
            _3908.z = _3490.z;
            float3 _3509 = _3908.xyz + ((_1003._m33[0] * _16473.x).xyz * _16473.w);
            float4 _14973 = _3908;
            _14973.x = _3509.x;
            _14973.y = _3509.y;
            _14973.z = _3509.z;
            float3 _3528 = _14973.xyz + ((_1003._m33[1] * _16473.y).xyz * _16473.w);
            float4 _14981 = _14973;
            _14981.x = _3528.x;
            _14981.y = _3528.y;
            _14981.z = _3528.z;
            float3 _3547 = _14981.xyz + ((_1003._m33[2] * _16473.z).xyz * _16473.w);
            float4 _14989 = _14981;
            _14989.x = _3547.x;
            _14989.y = _3547.y;
            _14989.z = _3547.z;
            float4 _16477;
            if (_328._m26 == 2)
            {
                float3 _16475;
                do
                {
                    int3 _3988 = clamp(int3(floor(((_3450._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                    int _4015 = (((((_3988.z * int(_328._m5._m3.y)) + _3988.y) * int(_328._m5._m3.x)) + _3988.x) * 2) + 1;
                    if (_1331._m0[_4015] < 3)
                    {
                        _16475 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1331._m0[_4015] < 6)
                        {
                            _16475 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1331._m0[_4015] < 9)
                            {
                                _16475 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _16475 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _3937 = _16475 * (0.5 + dot(_14989.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _14998 = _14989;
                _14998.x = _3937.x;
                _14998.y = _3937.y;
                _14998.z = _3937.z;
                _16477 = _14998;
            }
            else
            {
                _16477 = _14989;
            }
            out.m_3444 = _16477 * _3450._m8;
            float _4060 = fast::clamp((_3460 - _328._m17) * 0.0078125, 0.0, 1.0);
            float3 _16600;
            float3 _16601;
            float3 _16606;
            if (_4060 < 1.0)
            {
                float4 _16528;
                float3 _16529;
                if ((_1003._m14 & 131072) == 131072)
                {
                    _16529 = fast::normalize(_3450._m3);
                    _16528 = float4(_16477.xyz, powr(1.0 + _1003._m11, 4.0));
                }
                else
                {
                    float3 _4192 = float3(_3450._m6, 1.0);
                    float3 _4203 = float3(_1003._m9, _1003._m9, 1.0);
                    float3 _4227 = float3(_3450._m6, 2.0);
                    float4 _4228 = _978.sample(_978Smplr, _4227.xy, uint(rint(_4227.z)));
                    float2 _4260;
                    _4260.x = _978.calculate_clamped_lod(_978Smplr, _3450._m6);
                    _4260.y = _978.calculate_unclamped_lod(_978Smplr, _3450._m6);
                    float _4282 = powr(1.0 + (_1003._m11 * _4228.w), 4.0);
                    _16529 = fast::normalize(float3x3(_3450._m4, _3450._m5, _3450._m3) * (((_978.sample(_978Smplr, _4192.xy, uint(rint(_4192.z))).xyz * 2.0) - float3(1.0)) * _4203));
                    _16528 = float4(_4228.xyz * _1003._m10, _4282 * fast::min(1.0 / (1.0 + (_4282 * ((1.0 / fast::clamp(length(((_978.sample(_978Smplr, _4192.xy, uint(rint(_4192.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _4203), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_4282 * ((1.0 / fast::clamp(length(((_978.sample(_978Smplr, _4192.xy, uint(rint(_4192.z)), level(fast::max(1.0, _4260.x))).xyz * 2.0) - float3(1.0)) * _4203), 0.0, 1.0)) - 1.0)))));
                }
                float3 _4334 = powr(fast::max(_16528.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _15013;
                _15013.x = _4334.x;
                _15013.y = _4334.y;
                _15013.z = _4334.z;
                float _4342 = fract(sin(dot(_3450._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _4072 = sin(_4342);
                float _4074 = cos(_4342);
                float3 _4457 = fast::normalize(_3450._m1);
                float _4478 = 0.5 * _4457.z;
                float4 _4516 = _1420.sample(_1420Smplr, _3450._m7);
                float4 _4523 = _1420.sample(_1420Smplr, _3450._m7);
                float _4488 = fast::max(0.25, _4516.y) * (1.0 - (_4523.x * _328._m16));
                float3 _16531;
                _16531 = float3(0.0);
                for (int _16530 = 0; _16530 < _328._m27; )
                {
                    float3 _4576 = (_328._m29[_16530]._m1.xyz * _328._m29[_16530]._m1.w) * _328._m13;
                    _16531 += (powr(fast::max(mix(float3(dot(_4576, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4576, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_328._m29[_16530]._m0.z, 0.0));
                    _16530++;
                    continue;
                }
                float3 _4511 = (powr(fast::max((powr(float3(2.0) + _901.sample(_901Smplr, _4457, level(6.0)).xyz, float3(2.0)) * float3(_328._m12)) * _4488, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _4478)) + (((_16531 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4488), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _4478));
                float3 _16543;
                float3 _16546;
                if (_328._m23 == 0)
                {
                    int3 _4617 = clamp(int3(floor(((_3450._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                    int _4638 = ((((_4617.z * int(_328._m5._m3.y)) + _4617.y) * int(_328._m5._m3.x)) + _4617.x) * 2;
                    int _4644 = _4638 + 1;
                    float3 _16544;
                    float3 _16547;
                    _16547 = float3(0.0);
                    _16544 = float3(0.0);
                    float3 _17227;
                    float3 _17228;
                    for (int _16532 = 0; _16532 < _1331._m0[_4644]; _16547 = _17228, _16544 = _17227, _16532++)
                    {
                        int _4387 = _1331._m0[_4638] + _16532;
                        do
                        {
                            float3 _4681 = _2936._m1[_1348._m0[_4387]]._m0.xyz - _3450._m0;
                            float _4690 = fast::clamp(1.0 - (length(_4681) / _2936._m1[_1348._m0[_4387]]._m0.w), 0.0, 1.0);
                            if (_4690 <= 0.0)
                            {
                                _17228 = _16547;
                                _17227 = _16544;
                                break;
                            }
                            float3 _4704 = fast::normalize(_328._m2 * float4(_4681, 0.0)).xyz;
                            float _4719 = dot(_4704, _16529);
                            float _17075;
                            if ((((_1003._m7 & 112) != int(0u)) || ((_1003._m7 & 8) != int(0u))) || (_1003._m14 != 0))
                            {
                                _17075 = abs(_4719);
                            }
                            else
                            {
                                _17075 = fast::max(0.0, _4719);
                            }
                            if ((_4690 * _17075) <= 0.0)
                            {
                                _17228 = _16547;
                                _17227 = _16544;
                                break;
                            }
                            float3 _4791 = (_2936._m1[_1348._m0[_4387]]._m1.xyz * _2936._m1[_1348._m0[_4387]]._m1.w) * _328._m13;
                            float3 _4804 = powr(fast::max(mix(float3(dot(_4791, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4791, float3(_328._m14)) * _4690, float3(0.0)), float3(2.2000000476837158203125));
                            float _17133;
                            do
                            {
                                if (_2936._m1[_1348._m0[_4387]]._m2.x < 0.0)
                                {
                                    _17133 = 1.0;
                                    break;
                                }
                                float2 _4867 = float2(int2(_2285.get_width(), _2285.get_height()));
                                float2 _4874 = _2936._m1[_1348._m0[_4387]]._m2 / _4867;
                                float3 _4884 = _3450._m0 - _2936._m1[_1348._m0[_4387]]._m0.xyz;
                                float _4896 = ((_2936._m1[_1348._m0[_4387]]._m0.w * 3.0) * (length(_4884) / _2936._m1[_1348._m0[_4387]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _4918 = (_3450._m0 + ((_3450._m1 * _4896) * (1.0 - fast::max(dot(_3450._m1, fast::normalize(-_4884)), 0.0)))) - _2936._m1[_1348._m0[_4387]]._m0.xyz;
                                float _4924 = length(_4918) / _2936._m1[_1348._m0[_4387]]._m0.w;
                                float3 _5055 = abs(_4918);
                                float _5057 = _5055.x;
                                float _5059 = _5055.y;
                                bool _5060 = _5057 >= _5059;
                                bool _5068;
                                if (_5060)
                                {
                                    _5068 = _5057 >= _5055.z;
                                }
                                else
                                {
                                    _5068 = _5060;
                                }
                                int _17078;
                                if (_5068)
                                {
                                    _17078 = (_4918.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5094 = _5059 >= _5057;
                                    bool _5102;
                                    if (_5094)
                                    {
                                        _5102 = _5059 >= _5055.z;
                                    }
                                    else
                                    {
                                        _5102 = _5094;
                                    }
                                    int _17080;
                                    if (_5102)
                                    {
                                        _17080 = (_4918.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17080 = (_4918.z > 0.0) ? 4 : 5;
                                    }
                                    _17078 = _17080;
                                }
                                float3 _17083;
                                float3 _17088;
                                if (_17078 == 0)
                                {
                                    _17088 = float3(0.0, -1.0, 0.0);
                                    _17083 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17084;
                                    float3 _17089;
                                    if (_17078 == 1)
                                    {
                                        _17089 = float3(0.0, -1.0, 0.0);
                                        _17084 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17085;
                                        float3 _17090;
                                        if (_17078 == 2)
                                        {
                                            _17090 = float3(0.0, 0.0, 1.0);
                                            _17085 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5166 = _17078 == 3;
                                            float3 _17086;
                                            if (_5166)
                                            {
                                                _17086 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17086 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17078 == 4));
                                            }
                                            _17090 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5166));
                                            _17085 = _17086;
                                        }
                                        _17089 = _17090;
                                        _17084 = _17085;
                                    }
                                    _17088 = _17089;
                                    _17083 = _17084;
                                }
                                float2 _4936 = float2(0.5) / _4867;
                                float2 _4939 = _4874 + _4936;
                                float2 _4945 = (_4874 + float2(0.03125)) - _4936;
                                float _4952 = _4690 * fast::clamp(1.0 - (_3460 * 0.00048828125), 0.0, 1.0);
                                int _17093;
                                if (_4952 > 0.300000011920928955078125)
                                {
                                    _17093 = 1;
                                }
                                else
                                {
                                    _17093 = (_4952 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _4965 = max(1, (_328._m18 / _17093));
                                float _17095;
                                _17095 = 0.0;
                                float _5039;
                                for (int _17094 = 0; _17094 < _4965; _17095 = _5039, _17094++)
                                {
                                    float3 _5011 = _4918 + (((_17083 * ((_4074 * _2552[_17094].x) - (_4072 * _2552[_17094].y))) - (_17088 * ((_4072 * _2552[_17094].x) + (_4074 * _2552[_17094].y)))) * _4896);
                                    float3 _5183 = abs(_5011);
                                    float _5185 = _5183.x;
                                    float _5187 = _5183.y;
                                    bool _5188 = _5185 >= _5187;
                                    bool _5196;
                                    if (_5188)
                                    {
                                        _5196 = _5185 >= _5183.z;
                                    }
                                    else
                                    {
                                        _5196 = _5188;
                                    }
                                    float _17096;
                                    float _17101;
                                    float _17106;
                                    int _17111;
                                    if (_5196)
                                    {
                                        bool _5202 = _5011.x > 0.0;
                                        float _17097;
                                        if (_5202)
                                        {
                                            _17097 = -_5011.z;
                                        }
                                        else
                                        {
                                            _17097 = _5011.z;
                                        }
                                        _17111 = _5202 ? 0 : 1;
                                        _17106 = _5185;
                                        _17101 = -_5011.y;
                                        _17096 = _17097;
                                    }
                                    else
                                    {
                                        bool _5222 = _5187 >= _5185;
                                        bool _5230;
                                        if (_5222)
                                        {
                                            _5230 = _5187 >= _5183.z;
                                        }
                                        else
                                        {
                                            _5230 = _5222;
                                        }
                                        float _17098;
                                        float _17103;
                                        float _17108;
                                        int _17113;
                                        if (_5230)
                                        {
                                            bool _5236 = _5011.y > 0.0;
                                            float _17104;
                                            if (_5236)
                                            {
                                                _17104 = _5011.z;
                                            }
                                            else
                                            {
                                                _17104 = -_5011.z;
                                            }
                                            _17113 = _5236 ? 2 : 3;
                                            _17108 = _5187;
                                            _17103 = _17104;
                                            _17098 = _5011.x;
                                        }
                                        else
                                        {
                                            bool _5254 = _5011.z > 0.0;
                                            float _17100;
                                            if (_5254)
                                            {
                                                _17100 = _5011.x;
                                            }
                                            else
                                            {
                                                _17100 = -_5011.x;
                                            }
                                            _17113 = _5254 ? 4 : 5;
                                            _17108 = _5183.z;
                                            _17103 = -_5011.y;
                                            _17098 = _17100;
                                        }
                                        _17111 = _17113;
                                        _17106 = _17108;
                                        _17101 = _17103;
                                        _17096 = _17098;
                                    }
                                    float2 _5279 = (float2(_17096, _17101) / float2(2.0 * _17106)) + float2(0.5);
                                    _5279.y = 1.0 - _5279.y;
                                    float3 _5035 = float3(fast::clamp(_4874 + (_5279 * float2(0.03125)), _4939, _4945), _4924);
                                    float _17116;
                                    do
                                    {
                                        if (_17111 == 0)
                                        {
                                            _17116 = _2285.sample_compare(_2285Smplr, _5035.xy, _4924);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17111 == 1)
                                            {
                                                _17116 = _2296.sample_compare(_2296Smplr, _5035.xy, _4924);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17111 == 2)
                                                {
                                                    _17116 = _2307.sample_compare(_2307Smplr, _5035.xy, _4924);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17111 == 3)
                                                    {
                                                        _17116 = _2318.sample_compare(_2318Smplr, _5035.xy, _4924);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17111 == 4)
                                                        {
                                                            _17116 = _2329.sample_compare(_2329Smplr, _5035.xy, _4924);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17116 = _2336.sample_compare(_2336Smplr, _5035.xy, _4924);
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
                                    _5039 = _17095 + _17116;
                                }
                                _17133 = _17095 / float(_4965);
                                break;
                            } while(false);
                            if (_17133 <= 0.0)
                            {
                                _17228 = _16547;
                                _17227 = _16544;
                                break;
                            }
                            _17228 = _16547 + ((_4804 * _17075) * _17133);
                            _17227 = _16544 + (((_4804 * _17133) * _15013.xyz) * powr(fast::max(0.0, dot(fast::normalize(_4704 + _3455), _16529)), _16528.w));
                            break;
                        } while(false);
                    }
                    _16546 = _16547;
                    _16543 = _16544;
                }
                else
                {
                    _16546 = float3(0.0);
                    _16543 = float3(0.0);
                }
                float3 _16542;
                float3 _16545;
                _16545 = _16546;
                _16542 = _16543;
                spvUnsafeArray<uint4, 4> _4355;
                float3 _17420;
                float3 _17421;
                for (int _16533 = 0; _16533 < _2966._m0; _16545 = _17421, _16542 = _17420, _16533++)
                {
                    _4355[0] = _2973._m0[0u];
                    _4355[1] = _2973._m0[1u];
                    _4355[2] = _2973._m0[2u];
                    _4355[3] = _2973._m0[3u];
                    if ((_4355[_16533 >> 7][(_16533 >> 5) & 3] & (1u << uint(_16533 & 31))) != 0u)
                    {
                        float3 _17047;
                        float3 _17048;
                        do
                        {
                            float3 _5405 = _2966._m1[_16533]._m0.xyz - _3450._m0;
                            float _5414 = fast::clamp(1.0 - (length(_5405) / _2966._m1[_16533]._m0.w), 0.0, 1.0);
                            if (_5414 <= 0.0)
                            {
                                _17048 = _16545;
                                _17047 = _16542;
                                break;
                            }
                            float3 _5428 = fast::normalize(_328._m2 * float4(_5405, 0.0)).xyz;
                            float _5443 = dot(_5428, _16529);
                            float _16895;
                            if ((((_1003._m7 & 112) != int(0u)) || ((_1003._m7 & 8) != int(0u))) || (_1003._m14 != 0))
                            {
                                _16895 = abs(_5443);
                            }
                            else
                            {
                                _16895 = fast::max(0.0, _5443);
                            }
                            if ((_5414 * _16895) <= 0.0)
                            {
                                _17048 = _16545;
                                _17047 = _16542;
                                break;
                            }
                            float3 _5515 = (_2966._m1[_16533]._m1.xyz * _2966._m1[_16533]._m1.w) * _328._m13;
                            float3 _5528 = powr(fast::max(mix(float3(dot(_5515, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5515, float3(_328._m14)) * _5414, float3(0.0)), float3(2.2000000476837158203125));
                            float _16953;
                            do
                            {
                                if (_2966._m1[_16533]._m2.x < 0.0)
                                {
                                    _16953 = 1.0;
                                    break;
                                }
                                float2 _5591 = float2(int2(_2285.get_width(), _2285.get_height()));
                                float2 _5598 = _2966._m1[_16533]._m2 / _5591;
                                float3 _5608 = _3450._m0 - _2966._m1[_16533]._m0.xyz;
                                float _5620 = ((_2966._m1[_16533]._m0.w * 3.0) * (length(_5608) / _2966._m1[_16533]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5642 = (_3450._m0 + ((_3450._m1 * _5620) * (1.0 - fast::max(dot(_3450._m1, fast::normalize(-_5608)), 0.0)))) - _2966._m1[_16533]._m0.xyz;
                                float _5648 = length(_5642) / _2966._m1[_16533]._m0.w;
                                float3 _5779 = abs(_5642);
                                float _5781 = _5779.x;
                                float _5783 = _5779.y;
                                bool _5784 = _5781 >= _5783;
                                bool _5792;
                                if (_5784)
                                {
                                    _5792 = _5781 >= _5779.z;
                                }
                                else
                                {
                                    _5792 = _5784;
                                }
                                int _16898;
                                if (_5792)
                                {
                                    _16898 = (_5642.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5818 = _5783 >= _5781;
                                    bool _5826;
                                    if (_5818)
                                    {
                                        _5826 = _5783 >= _5779.z;
                                    }
                                    else
                                    {
                                        _5826 = _5818;
                                    }
                                    int _16900;
                                    if (_5826)
                                    {
                                        _16900 = (_5642.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _16900 = (_5642.z > 0.0) ? 4 : 5;
                                    }
                                    _16898 = _16900;
                                }
                                float3 _16903;
                                float3 _16908;
                                if (_16898 == 0)
                                {
                                    _16908 = float3(0.0, -1.0, 0.0);
                                    _16903 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _16904;
                                    float3 _16909;
                                    if (_16898 == 1)
                                    {
                                        _16909 = float3(0.0, -1.0, 0.0);
                                        _16904 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _16905;
                                        float3 _16910;
                                        if (_16898 == 2)
                                        {
                                            _16910 = float3(0.0, 0.0, 1.0);
                                            _16905 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5890 = _16898 == 3;
                                            float3 _16906;
                                            if (_5890)
                                            {
                                                _16906 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _16906 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16898 == 4));
                                            }
                                            _16910 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5890));
                                            _16905 = _16906;
                                        }
                                        _16909 = _16910;
                                        _16904 = _16905;
                                    }
                                    _16908 = _16909;
                                    _16903 = _16904;
                                }
                                float2 _5660 = float2(0.5) / _5591;
                                float2 _5663 = _5598 + _5660;
                                float2 _5669 = (_5598 + float2(0.03125)) - _5660;
                                float _5676 = _5414 * fast::clamp(1.0 - (_3460 * 0.00048828125), 0.0, 1.0);
                                int _16913;
                                if (_5676 > 0.300000011920928955078125)
                                {
                                    _16913 = 1;
                                }
                                else
                                {
                                    _16913 = (_5676 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5689 = max(1, (_328._m18 / _16913));
                                float _16915;
                                _16915 = 0.0;
                                float _5763;
                                for (int _16914 = 0; _16914 < _5689; _16915 = _5763, _16914++)
                                {
                                    float3 _5735 = _5642 + (((_16903 * ((_4074 * _2552[_16914].x) - (_4072 * _2552[_16914].y))) - (_16908 * ((_4072 * _2552[_16914].x) + (_4074 * _2552[_16914].y)))) * _5620);
                                    float3 _5907 = abs(_5735);
                                    float _5909 = _5907.x;
                                    float _5911 = _5907.y;
                                    bool _5912 = _5909 >= _5911;
                                    bool _5920;
                                    if (_5912)
                                    {
                                        _5920 = _5909 >= _5907.z;
                                    }
                                    else
                                    {
                                        _5920 = _5912;
                                    }
                                    float _16916;
                                    float _16921;
                                    float _16926;
                                    int _16931;
                                    if (_5920)
                                    {
                                        bool _5926 = _5735.x > 0.0;
                                        float _16917;
                                        if (_5926)
                                        {
                                            _16917 = -_5735.z;
                                        }
                                        else
                                        {
                                            _16917 = _5735.z;
                                        }
                                        _16931 = _5926 ? 0 : 1;
                                        _16926 = _5909;
                                        _16921 = -_5735.y;
                                        _16916 = _16917;
                                    }
                                    else
                                    {
                                        bool _5946 = _5911 >= _5909;
                                        bool _5954;
                                        if (_5946)
                                        {
                                            _5954 = _5911 >= _5907.z;
                                        }
                                        else
                                        {
                                            _5954 = _5946;
                                        }
                                        float _16918;
                                        float _16923;
                                        float _16928;
                                        int _16933;
                                        if (_5954)
                                        {
                                            bool _5960 = _5735.y > 0.0;
                                            float _16924;
                                            if (_5960)
                                            {
                                                _16924 = _5735.z;
                                            }
                                            else
                                            {
                                                _16924 = -_5735.z;
                                            }
                                            _16933 = _5960 ? 2 : 3;
                                            _16928 = _5911;
                                            _16923 = _16924;
                                            _16918 = _5735.x;
                                        }
                                        else
                                        {
                                            bool _5978 = _5735.z > 0.0;
                                            float _16920;
                                            if (_5978)
                                            {
                                                _16920 = _5735.x;
                                            }
                                            else
                                            {
                                                _16920 = -_5735.x;
                                            }
                                            _16933 = _5978 ? 4 : 5;
                                            _16928 = _5907.z;
                                            _16923 = -_5735.y;
                                            _16918 = _16920;
                                        }
                                        _16931 = _16933;
                                        _16926 = _16928;
                                        _16921 = _16923;
                                        _16916 = _16918;
                                    }
                                    float2 _6003 = (float2(_16916, _16921) / float2(2.0 * _16926)) + float2(0.5);
                                    _6003.y = 1.0 - _6003.y;
                                    float3 _5759 = float3(fast::clamp(_5598 + (_6003 * float2(0.03125)), _5663, _5669), _5648);
                                    float _16936;
                                    do
                                    {
                                        if (_16931 == 0)
                                        {
                                            _16936 = _2285.sample_compare(_2285Smplr, _5759.xy, _5648);
                                            break;
                                        }
                                        else
                                        {
                                            if (_16931 == 1)
                                            {
                                                _16936 = _2296.sample_compare(_2296Smplr, _5759.xy, _5648);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16931 == 2)
                                                {
                                                    _16936 = _2307.sample_compare(_2307Smplr, _5759.xy, _5648);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16931 == 3)
                                                    {
                                                        _16936 = _2318.sample_compare(_2318Smplr, _5759.xy, _5648);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16931 == 4)
                                                        {
                                                            _16936 = _2329.sample_compare(_2329Smplr, _5759.xy, _5648);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _16936 = _2336.sample_compare(_2336Smplr, _5759.xy, _5648);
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
                                    _5763 = _16915 + _16936;
                                }
                                _16953 = _16915 / float(_5689);
                                break;
                            } while(false);
                            if (_16953 <= 0.0)
                            {
                                _17048 = _16545;
                                _17047 = _16542;
                                break;
                            }
                            _17048 = _16545 + ((_5528 * _16895) * _16953);
                            _17047 = _16542 + (((_5528 * _16953) * _15013.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5428 + _3455), _16529)), _16528.w));
                            break;
                        } while(false);
                        _17421 = _17048;
                        _17420 = _17047;
                    }
                    else
                    {
                        _17421 = _16545;
                        _17420 = _16542;
                    }
                }
                float3 _16596;
                do
                {
                    float4 _6179 = _1405.sample(_1405Smplr, _3450._m7);
                    float3 _6187 = ((_6179.xyz * 2.0) - float3(1.0)) * _328._m15;
                    float _6105 = length(_6187);
                    if (_6105 == 0.0)
                    {
                        _16596 = _16545;
                        break;
                    }
                    float _6131 = _6105 * ((dot(_3450._m3, fast::normalize(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz) * _6187)) < (-0.25)) ? 0.25 : 1.0);
                    if (_6131 == 0.0)
                    {
                        _16596 = _16545;
                        break;
                    }
                    float3 _6147 = (_3450._m0 * 0.0500000007450580596923828125) + float3(float(_328._m11) * 0.0005000000237487256526947021484375);
                    float3 _6202 = floor(_6147);
                    float3 _6205 = _6147 - _6202;
                    float3 _6213 = (_6205 * _6205) * (float3(3.0) - (_6205 * 2.0));
                    float3 _6287 = fract(_6202 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6296 = _6287 + float3(dot(_6287, _6287.yxz + float3(19.1900005340576171875)));
                    float _6298 = _6296.x;
                    float _6300 = _6296.y;
                    float _6303 = _6296.z;
                    float3 _6330 = fract((_6202 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6339 = _6330 + float3(dot(_6330, _6330.yxz + float3(19.1900005340576171875)));
                    float _6341 = _6339.x;
                    float _6343 = _6339.y;
                    float _6346 = _6339.z;
                    float _6227 = _6213.x;
                    float3 _6373 = fract((_6202 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6382 = _6373 + float3(dot(_6373, _6373.yxz + float3(19.1900005340576171875)));
                    float _6384 = _6382.x;
                    float _6386 = _6382.y;
                    float _6389 = _6382.z;
                    float3 _6416 = fract((_6202 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6425 = _6416 + float3(dot(_6416, _6416.yxz + float3(19.1900005340576171875)));
                    float _6427 = _6425.x;
                    float _6429 = _6425.y;
                    float _6432 = _6425.z;
                    float _6245 = _6213.z;
                    float3 _6459 = fract((_6202 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6468 = _6459 + float3(dot(_6459, _6459.yxz + float3(19.1900005340576171875)));
                    float _6470 = _6468.x;
                    float _6472 = _6468.y;
                    float _6475 = _6468.z;
                    float3 _6502 = fract((_6202 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6511 = _6502 + float3(dot(_6502, _6502.yxz + float3(19.1900005340576171875)));
                    float _6513 = _6511.x;
                    float _6515 = _6511.y;
                    float _6518 = _6511.z;
                    float3 _6545 = fract((_6202 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6554 = _6545 + float3(dot(_6545, _6545.yxz + float3(19.1900005340576171875)));
                    float _6556 = _6554.x;
                    float _6558 = _6554.y;
                    float _6561 = _6554.z;
                    float3 _6588 = fract((_6202 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6597 = _6588 + float3(dot(_6588, _6588.yxz + float3(19.1900005340576171875)));
                    float _6599 = _6597.x;
                    float _6601 = _6597.y;
                    float _6604 = _6597.z;
                    float _6282 = mix(mix(mix(dot(_6205, float3(-1.0) + (fract(float3((_6298 + _6300) * _6303, (_6298 + _6303) * _6300, (_6300 + _6303) * _6298)) * 2.0)), dot(_6205 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_6341 + _6343) * _6346, (_6341 + _6346) * _6343, (_6343 + _6346) * _6341)) * 2.0)), _6227), mix(dot(_6205 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6384 + _6386) * _6389, (_6384 + _6389) * _6386, (_6386 + _6389) * _6384)) * 2.0)), dot(_6205 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6427 + _6429) * _6432, (_6427 + _6432) * _6429, (_6429 + _6432) * _6427)) * 2.0)), _6227), _6245), mix(mix(dot(_6205 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6470 + _6472) * _6475, (_6470 + _6475) * _6472, (_6472 + _6475) * _6470)) * 2.0)), dot(_6205 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6513 + _6515) * _6518, (_6513 + _6518) * _6515, (_6515 + _6518) * _6513)) * 2.0)), _6227), mix(dot(_6205 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6556 + _6558) * _6561, (_6556 + _6561) * _6558, (_6558 + _6561) * _6556)) * 2.0)), dot(_6205 - float3(1.0), float3(-1.0) + (fract(float3((_6599 + _6601) * _6604, (_6599 + _6604) * _6601, (_6601 + _6604) * _6599)) * 2.0)), _6227), _6245), _6213.y);
                    _16596 = _16545 + fast::max(float3(0.0), ((_4511 + _16545) * _6131) * fast::clamp(powr(1.019999980926513671875 - abs(_6282), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _6649 = (_1003._m7 & 112) != int(0u);
                bool _6653 = (_1003._m7 & 8) != int(0u);
                bool _6656 = _1003._m14 != 0;
                float3 _16598;
                float3 _16599;
                _16599 = _16596;
                _16598 = _16542;
                float3 _17434;
                float3 _17435;
                float _17580;
                float _16811;
                for (int _16597 = 0; _16597 < _328._m27; _16811 = _17580, _16599 = _17435, _16598 = _17434, _16597++)
                {
                    float3 _6676 = fast::normalize(_328._m2 * float4(_328._m29[_16597]._m0.xyz, 0.0)).xyz;
                    float _6680 = dot(_6676, _16529);
                    float _16779;
                    if ((_6649 || _6653) || _6656)
                    {
                        _16779 = abs(_6680);
                    }
                    else
                    {
                        _16779 = fast::max(0.0, _6680);
                    }
                    if (_16779 <= 0.0)
                    {
                        _17580 = _16811;
                        _17435 = _16599;
                        _17434 = _16598;
                        continue;
                    }
                    float _16824;
                    if (_328._m29[_16597]._m5 > 0.0)
                    {
                        float _6795 = mix(1.0, _1740.sample(_1740Smplr, (((_3450._m0.xy + (_328._m41.xy * (_328._m41.z - _3450._m0.z))) - _328._m40.xy) * _328._m40.zw), level(0.0)).x, _328._m29[_16597]._m5 * fast::clamp(1.0 - ((_3450._m0.z - _328._m41.z) * _328._m41.w), 0.0, 1.0));
                        if (_6795 <= 0.0)
                        {
                            _17580 = _16811;
                            _17435 = _16599;
                            _17434 = _16598;
                            continue;
                        }
                        _16824 = _6795;
                    }
                    else
                    {
                        _16824 = 1.0;
                    }
                    float _16806;
                    do
                    {
                        if (_328._m29[_16597]._m3 == 0)
                        {
                            _16806 = 1.0;
                            break;
                        }
                        float2 _6847 = float2(1.0) / float2(int3(_1855.get_width(), _1855.get_height(), _1855.get_array_size()).xy);
                        bool _16798;
                        float _16807;
                        int _16782 = 0;
                        for (;;)
                        {
                            if (_16782 < _328._m29[_16597]._m3)
                            {
                                int _6930 = _16782 / 4;
                                int _6932 = spvSMod(_16782, 4);
                                float4 _6948 = _328._m29[_16597]._m7[_16782] * float4(_3450._m0 + (_4457 * _328._m29[_16597]._m2[_6930][_6932]), 1.0);
                                float _6951 = _6948.x * 0.5;
                                float _6952 = _6951 + 0.5;
                                float _6955 = _6948.y * 0.5;
                                float _6956 = 0.5 - _6955;
                                float _6958 = _6948.z;
                                float3 _6959 = float3(_6952, _6956, _6958);
                                float _6975 = _6847.x * 2.0;
                                float _6976 = fast::min(fast::min(_6952, _6956), fast::min(0.5 - _6951, _6955 + 0.5)) - _6975;
                                if ((isunordered(_6976, 0.0) || _6976 < 0.0))
                                {
                                    _16782++;
                                    continue;
                                }
                                float _7024 = float(_328._m29[_16597]._m4 + _16782);
                                int _16783;
                                float _16784;
                                _16784 = 0.0;
                                _16783 = -1;
                                float _16805;
                                for (; _16783 <= 1; _16784 = _16805, _16783++)
                                {
                                    _16805 = _16784;
                                    for (int _16803 = -1; _16803 <= 1; )
                                    {
                                        float4 _7051 = float4(_6959.xy + (float2(float(_16783), float(_16803)) * _6847), _7024, _6958);
                                        _16805 += _1855.sample_compare(_1855Smplr, _7051.xy, uint(rint(_7051.z)), _6958);
                                        _16803++;
                                        continue;
                                    }
                                }
                                float _7065 = _16784 * 0.111111111938953399658203125;
                                int _6996 = _16782 + 1;
                                bool _7002 = _328._m29[_16597]._m6 > 0.0;
                                float _16785;
                                if ((_6996 == _328._m29[_16597]._m3) && _7002)
                                {
                                    _16785 = mix(1.0, _7065, fast::clamp(_6976 / _328._m29[_16597]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16785 = _7065;
                                }
                                float _6872 = _6976 * 10.0;
                                bool _6874 = _6872 < 1.0;
                                bool _6881;
                                if (_6874)
                                {
                                    _6881 = _6996 < _328._m29[_16597]._m3;
                                }
                                else
                                {
                                    _6881 = _6874;
                                }
                                float _16795;
                                if (_6881)
                                {
                                    float4 _7090 = _328._m29[_16597]._m7[_6996] * float4(_3450._m0 + (_4457 * _328._m29[_16597]._m2[_6996 / 4][spvSMod(_6996, 4)]), 1.0);
                                    float _7093 = _7090.x * 0.5;
                                    float _7094 = _7093 + 0.5;
                                    float _7097 = _7090.y * 0.5;
                                    float _7098 = 0.5 - _7097;
                                    float _7100 = _7090.z;
                                    float3 _7101 = float3(_7094, _7098, _7100);
                                    float _7118 = fast::min(fast::min(_7094, _7098), fast::min(0.5 - _7093, _7097 + 0.5)) - _6975;
                                    float _16796;
                                    if (_7118 >= 0.0)
                                    {
                                        float _7166 = float(_328._m29[_16597]._m4 + _6996);
                                        int _16790;
                                        float _16791;
                                        _16791 = 0.0;
                                        _16790 = -1;
                                        float _16802;
                                        for (; _16790 <= 1; _16791 = _16802, _16790++)
                                        {
                                            _16802 = _16791;
                                            for (int _16800 = -1; _16800 <= 1; )
                                            {
                                                float4 _7193 = float4(_7101.xy + (float2(float(_16790), float(_16800)) * _6847), _7166, _7100);
                                                _16802 += _1855.sample_compare(_1855Smplr, _7193.xy, uint(rint(_7193.z)), _7100);
                                                _16800++;
                                                continue;
                                            }
                                        }
                                        float _7207 = _16791 * 0.111111111938953399658203125;
                                        float _16792;
                                        if (((_16782 + 2) == _328._m29[_16597]._m3) && _7002)
                                        {
                                            _16792 = mix(1.0, _7207, fast::clamp(_7118 / _328._m29[_16597]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _16792 = _7207;
                                        }
                                        _16796 = mix(_16792, _16785, _6872);
                                    }
                                    else
                                    {
                                        float _16797;
                                        if (_7002)
                                        {
                                            _16797 = mix(1.0, _16785, _6872);
                                        }
                                        else
                                        {
                                            _16797 = _16785;
                                        }
                                        _16796 = _16797;
                                    }
                                    _16795 = _16796;
                                }
                                else
                                {
                                    _16795 = _16785;
                                }
                                _16807 = _16795;
                                _16798 = true;
                                break;
                            }
                            else
                            {
                                _16807 = _16811;
                                _16798 = false;
                                break;
                            }
                        }
                        if (_16798)
                        {
                            _16806 = _16807;
                            break;
                        }
                        _16806 = 1.0;
                        break;
                    } while(false);
                    float _6722 = _16824 * _16806;
                    if (_6722 <= 0.0)
                    {
                        _17580 = _16806;
                        _17435 = _16599;
                        _17434 = _16598;
                        continue;
                    }
                    float3 _7227 = (_328._m29[_16597]._m1.xyz * _328._m29[_16597]._m1.w) * _328._m13;
                    float3 _7240 = powr(fast::max(mix(float3(dot(_7227, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7227, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _17580 = _16806;
                    _17435 = _16599 + ((_7240 * _16779) * _6722);
                    _17434 = _16598 + (((_7240 * _6722) * _15013.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6676 + _3455), _16529)), _16528.w));
                }
                _16606 = _16598;
                _16601 = _16599;
                _16600 = _4511;
            }
            else
            {
                _16606 = float3(0.0);
                _16601 = float3(0.0);
                _16600 = float3(0.0);
            }
            float3 _16615;
            float3 _16616;
            float3 _16617;
            if (_4060 > 0.0)
            {
                float3 _4098 = float3(_4060);
                bool _7292;
                if (_3470)
                {
                    _7292 = (_1003._m7 & 120) == 0;
                }
                else
                {
                    _7292 = _3470;
                }
                float3 _7295 = fast::normalize(_3450._m1);
                float3 _16603;
                _16603 = float3(0.0);
                float3 _17436;
                for (int _16602 = 0; _16602 < _328._m27; _16603 = _17436, _16602++)
                {
                    float _7308 = dot(_328._m29[_16602]._m0.xyz, _7295);
                    float _16757;
                    if (_7292)
                    {
                        _16757 = fast::max(0.0, _7308);
                    }
                    else
                    {
                        _16757 = abs(_7308);
                    }
                    if (_16757 <= 0.0)
                    {
                        _17436 = _16603;
                        continue;
                    }
                    float _16759;
                    if (_328._m29[_16602]._m5 > 0.0)
                    {
                        _16759 = mix(1.0, _1740.sample(_1740Smplr, (((_3450._m0.xy + (_328._m41.xy * (_328._m41.z - _3450._m0.z))) - _328._m40.xy) * _328._m40.zw), level(0.0)).x, _328._m29[_16602]._m5 * fast::clamp(1.0 - ((_3450._m0.z - _328._m41.z) * _328._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _16759 = 1.0;
                    }
                    float _16772;
                    if (_16759 > 0.0)
                    {
                        float _16762;
                        do
                        {
                            int _7424 = _328._m29[_16602]._m3 - 1;
                            if (_7424 < 0)
                            {
                                _16762 = 1.0;
                                break;
                            }
                            float4 _7505 = _328._m29[_16602]._m7[_7424] * float4(_3450._m0 + (_7295 * _328._m29[_16602]._m2[_7424 / 4][spvSMod(_7424, 4)]), 1.0);
                            float _7508 = _7505.x * 0.5;
                            float _7509 = _7508 + 0.5;
                            float _7512 = _7505.y * 0.5;
                            float _7513 = 0.5 - _7512;
                            float _7515 = _7505.z;
                            float _7533 = fast::min(fast::min(_7509, _7513), fast::min(0.5 - _7508, _7512 + 0.5)) - ((float2(1.0) / float2(int3(_1855.get_width(), _1855.get_height(), _1855.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_7533, 0.0) || _7533 < 0.0))
                            {
                                _16762 = 1.0;
                                break;
                            }
                            float4 _7460 = float4(_7509, _7513, float(_328._m29[_16602]._m4 + _7424), _7515);
                            float _7462 = _1855.sample_compare(_1855Smplr, _7460.xy, uint(rint(_7460.z)), _7515);
                            float _16761;
                            if (_328._m29[_16602]._m6 > 0.0)
                            {
                                _16761 = mix(1.0, _7462, fast::clamp(_7533 / _328._m29[_16602]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _16761 = _7462;
                            }
                            _16762 = _16761;
                            break;
                        } while(false);
                        _16772 = _16759 * _16762;
                    }
                    else
                    {
                        _16772 = _16759;
                    }
                    float3 _7555 = (_328._m29[_16602]._m1.xyz * _328._m29[_16602]._m1.w) * _328._m13;
                    _17436 = _16603 + ((powr(fast::max(mix(float3(dot(_7555, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7555, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _16757) * _16772);
                }
                _16617 = mix(_16600, _3450._m9, _4098);
                _16616 = mix(_16601, _3450._m10 + _16603, _4098);
                _16615 = _16606 * (1.0 - _4060);
            }
            else
            {
                _16617 = _16600;
                _16616 = _16601;
                _16615 = _16606;
            }
            bool _7585;
            float _16665;
            do
            {
                _7585 = _328._m43.x <= 0.0;
                if (_7585)
                {
                    _16665 = 1.0;
                    break;
                }
                float4 _7595 = _328._m42 * float4(_3450._m0, 1.0);
                float _7597 = _7595.w;
                if (_7597 > 0.0)
                {
                    float2 _7614 = float2(((_7595.x / _7597) * 0.5) + 0.5, 0.5 - ((_7595.y / _7597) * 0.5));
                    bool _7617 = all(_7614 >= float2(0.0));
                    bool _7623;
                    if (_7617)
                    {
                        _7623 = all(_7614 <= float2(1.0));
                    }
                    else
                    {
                        _7623 = _7617;
                    }
                    if (_7623)
                    {
                        float4 _7627 = _1488.sample(_1488Smplr, _7614, level(0.0));
                        if (abs(_7627.y - _7597) < ((0.02999999932944774627685546875 * _7597) + 0.0500000007450580596923828125))
                        {
                            _16665 = _7627.x;
                            break;
                        }
                    }
                }
                float _16664;
                if (gl_FragCoord.z >= 0.89999997615814208984375)
                {
                    _16664 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                }
                else
                {
                    _16664 = gl_FragCoord.z;
                }
                float _7673 = (_328._m9.x * _328._m9.y) / ((_16664 * (_328._m9.y - _328._m9.x)) + _328._m9.x);
                float4 _7682 = _1488.sample(_1488Smplr, (gl_FragCoord.xy / float2(_328._m0.zw)), level(0.0));
                if (abs(_7682.y - _7673) < ((0.02999999932944774627685546875 * _7673) + 0.0500000007450580596923828125))
                {
                    _16665 = _7682.x;
                    break;
                }
                _16665 = 1.0;
                break;
            } while(false);
            float4 _3590 = out.m_3444;
            float3 _7719 = powr(fast::max((powr(fast::max(_3590.xyz, float3(0.0)), float3(2.2000000476837158203125)) * (((_16617 * (1.0 - (in.m_3383 * _328._m16))) * _16665) + _16616)) + _16615, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3444.x = _7719.x;
            out.m_3444.y = _7719.y;
            out.m_3444.z = _7719.z;
            float4 _3603 = out.m_3444;
            float _7727 = _328._m6.w * _328._m34;
            float3 _7801 = transpose(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz)) * _328._m2[3].xyz;
            float3 _7802 = -_7801;
            float _7754 = _7802.z;
            float _7758 = fast::min(_7754, _3450._m0.z);
            float _7762 = fast::max(_7754, _3450._m0.z);
            float _7765 = _7762 - _7758;
            float _16746;
            if (_7765 > 1.0)
            {
                _16746 = ((fast::min(_7762, _328._m35) - fast::min(_7758, _328._m35)) + (_328._m37 * (exp((-fast::max(fast::max(_7758, _328._m35) - _328._m35, 0.0)) / _328._m37) - exp((-fast::max(fast::max(_7762, _328._m35) - _328._m35, 0.0)) / _328._m37)))) / _7765;
            }
            else
            {
                _16746 = exp((-fast::max((0.5 * (_7758 + _7762)) - _328._m35, 0.0)) / _328._m37);
            }
            float3 _3616 = mix(_3603.xyz, _328._m6.xyz, float3(_7727 * smoothstep(_328._m7.x, fast::max(_328._m7.y, _328._m7.x + 1.0), _3460 * mix(_16746, 1.0, _328._m36))));
            out.m_3444.x = _3616.x;
            out.m_3444.y = _3616.y;
            out.m_3444.z = _3616.z;
            if (_328._m43.z > 0.0)
            {
                float _16748;
                do
                {
                    if (_7585)
                    {
                        _16748 = 1.0;
                        break;
                    }
                    float4 _7897 = _328._m42 * float4(_3450._m0, 1.0);
                    float _7899 = _7897.w;
                    if (_7899 > 0.0)
                    {
                        float2 _7916 = float2(((_7897.x / _7899) * 0.5) + 0.5, 0.5 - ((_7897.y / _7899) * 0.5));
                        bool _7919 = all(_7916 >= float2(0.0));
                        bool _7925;
                        if (_7919)
                        {
                            _7925 = all(_7916 <= float2(1.0));
                        }
                        else
                        {
                            _7925 = _7919;
                        }
                        if (_7925)
                        {
                            float4 _7929 = _1488.sample(_1488Smplr, _7916, level(0.0));
                            if (abs(_7929.y - _7899) < ((0.02999999932944774627685546875 * _7899) + 0.0500000007450580596923828125))
                            {
                                _16748 = _7929.x;
                                break;
                            }
                        }
                    }
                    float _16747;
                    if (gl_FragCoord.z >= 0.89999997615814208984375)
                    {
                        _16747 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                    }
                    else
                    {
                        _16747 = gl_FragCoord.z;
                    }
                    float _7975 = (_328._m9.x * _328._m9.y) / ((_16747 * (_328._m9.y - _328._m9.x)) + _328._m9.x);
                    float4 _7984 = _1488.sample(_1488Smplr, (gl_FragCoord.xy / float2(_328._m0.zw)), level(0.0));
                    if (abs(_7984.y - _7975) < ((0.02999999932944774627685546875 * _7975) + 0.0500000007450580596923828125))
                    {
                        _16748 = _7984.x;
                        break;
                    }
                    _16748 = 1.0;
                    break;
                } while(false);
                out.m_3444.x = _16748;
                out.m_3444.y = _16748;
                out.m_3444.z = _16748;
            }
            float _16753;
            do
            {
                if (_328._m6.w <= 0.0)
                {
                    _16753 = 0.0;
                    break;
                }
                float _16749;
                do
                {
                    if (_328._m28.y <= 0.0)
                    {
                        _16749 = 0.0;
                        break;
                    }
                    _16749 = smoothstep(_328._m28.x, fast::max(_328._m28.y, _328._m28.x + 1.0), distance(_7802, _3450._m0));
                    break;
                } while(false);
                float _16752;
                do
                {
                    if (_328._m7.w <= 0.0)
                    {
                        _16752 = 0.0;
                        break;
                    }
                    float _16751;
                    _16751 = 0.0;
                    for (int _16750 = 0; _16750 < 16; )
                    {
                        float2 _8099 = mix(_7802.xy, _3450._m0.xy, float2((float(_16750) + 0.5) * 0.0625));
                        float2 _8110 = fast::min(_8099 - _328._m8.xy, _328._m8.zw - _8099);
                        _16751 += (1.0 - smoothstep(0.0, _328._m7.w, fast::min(_8110.x, _8110.y)));
                        _16750++;
                        continue;
                    }
                    _16752 = 1.0 - exp(-(((_16751 * 0.375) * distance(_7802.xy, _3450._m0.xy)) / _328._m7.w));
                    break;
                } while(false);
                _16753 = _328._m6.w * fast::max(_16749, _16752);
                break;
            } while(false);
            if (_16753 > 0.0)
            {
                float4 _3648 = out.m_3444;
                float3 _8150 = fast::normalize(_3450._m0 + _7801);
                float4 _8184 = _901.sample(_901Smplr, float3(-_8150.x, _8150.yz));
                float _8207 = fast::max(dot(_8150, _328._m31.xyz), 0.0);
                float _8211 = 1.0 - abs(_8150.z);
                float _16755;
                do
                {
                    if (_328._m7.z <= 0.0)
                    {
                        _16755 = 0.0;
                        break;
                    }
                    float3 _8266 = fast::normalize(_8150);
                    float _8268 = _8266.z;
                    float _16754;
                    if (_8268 > 0.0)
                    {
                        _16754 = fast::clamp((fast::max(_328._m35 - _7754, 0.0) + (_328._m37 * exp((-fast::max(fast::max(_7754, _328._m35) - _328._m35, 0.0)) / _328._m37))) / (_8268 * _328._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _16754 = 1.0;
                    }
                    _16755 = (_7727 * (1.0 - smoothstep(0.0, _328._m7.z, _8268))) * mix(_16754, 1.0, _328._m36);
                    break;
                } while(false);
                float3 _3656 = mix(_3648.xyz, mix((_8184.xyz * _328._m30.xyz) + (_328._m33.xyz * ((((((_8207 * _8207) * _8207) * _8207) * _8211) * _8211) + (0.5 * powr(_8207, 64.0)))), _328._m6.xyz, float3(fast::max(_16755, _328._m6.w * _328._m30.w))), float3(_16753));
                out.m_3444.x = _3656.x;
                out.m_3444.y = _3656.y;
                out.m_3444.z = _3656.z;
            }
        }
        else
        {
            float4 _15596;
            if ((_1003._m14 & 33554432) == 33554432)
            {
                float3 _8398 = transpose(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz)) * _328._m2[3].xyz;
                float3 _8399 = -_8398;
                float3 _8354 = fast::normalize(_3450._m0 + _8398);
                float3 _8359 = faceforward(fast::normalize(_3450._m1), _8354, _3450._m1);
                float _8364 = fast::clamp(1.0 + dot(_8359, _8354), 0.0, 1.0);
                float3 _8367 = reflect(_8354, _8359);
                float4 _8415 = _901.sample(_901Smplr, float3(-_8367.x, _8367.yz));
                float _8438 = fast::max(dot(_8367, _328._m31.xyz), 0.0);
                float _8442 = 1.0 - abs(_8367.z);
                float _15595;
                do
                {
                    if (_328._m7.z <= 0.0)
                    {
                        _15595 = 0.0;
                        break;
                    }
                    float3 _8497 = fast::normalize(_8367);
                    float _8499 = _8497.z;
                    float _15594;
                    if (_8499 > 0.0)
                    {
                        float _8503 = _8399.z;
                        _15594 = fast::clamp((fast::max(_328._m35 - _8503, 0.0) + (_328._m37 * exp((-fast::max(fast::max(_8503, _328._m35) - _328._m35, 0.0)) / _328._m37))) / (_8499 * _328._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _15594 = 1.0;
                    }
                    _15595 = ((_328._m6.w * _328._m34) * (1.0 - smoothstep(0.0, _328._m7.z, _8499))) * mix(_15594, 1.0, _328._m36);
                    break;
                } while(false);
                float3 _8426 = mix((_8415.xyz * _328._m30.xyz) + (_328._m33.xyz * ((((((_8438 * _8438) * _8438) * _8438) * _8442) * _8442) + (0.5 * powr(_8438, 64.0)))), _328._m6.xyz, float3(fast::max(_15595, _328._m6.w * _328._m30.w)));
                _15596 = float4(_8426, mix(0.07999999821186065673828125, 1.0, (((_8364 * _8364) * _8364) * _8364) * _8364)) * _3450._m8;
            }
            else
            {
                float4 _15593;
                do
                {
                    if ((_1003._m14 & 2048) == 2048)
                    {
                        _15593 = mix(_1118.sample(_1118Smplr, _3450._m6), _1122.sample(_1122Smplr, _3450._m6), float4(_1003._m21));
                        break;
                    }
                    _15593 = _1118.sample(_1118Smplr, _3450._m6);
                    break;
                } while(false);
                _15596 = _15593 * _3450._m8;
            }
            float4 _15599;
            if (_328._m26 == 2)
            {
                float3 _15597;
                do
                {
                    int3 _8661 = clamp(int3(floor(((_3450._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                    int _8688 = (((((_8661.z * int(_328._m5._m3.y)) + _8661.y) * int(_328._m5._m3.x)) + _8661.x) * 2) + 1;
                    if (_1331._m0[_8688] < 3)
                    {
                        _15597 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1331._m0[_8688] < 6)
                        {
                            _15597 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1331._m0[_8688] < 9)
                            {
                                _15597 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _15597 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _8610 = _15597 * (0.5 + dot(_15596.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15288 = _15596;
                _15288.x = _8610.x;
                _15288.y = _8610.y;
                _15288.z = _8610.z;
                _15599 = _15288;
            }
            else
            {
                _15599 = _15596;
            }
            out.m_3444 = _15599;
            if ((_1003._m14 & 65536) == 65536)
            {
                float _8733 = fast::clamp((_3460 - _328._m17) * 0.0078125, 0.0, 1.0);
                float3 _15799;
                float3 _15800;
                float3 _15805;
                if (_8733 < 1.0)
                {
                    float4 _15727;
                    float3 _15728;
                    if ((_1003._m14 & 131072) == 131072)
                    {
                        _15728 = fast::normalize(_3450._m3);
                        _15727 = float4(_15599.xyz, powr(1.0 + _1003._m11, 4.0));
                    }
                    else
                    {
                        float3 _8865 = float3(_3450._m6, 1.0);
                        float3 _8876 = float3(_1003._m9, _1003._m9, 1.0);
                        float3 _8900 = float3(_3450._m6, 2.0);
                        float4 _8901 = _978.sample(_978Smplr, _8900.xy, uint(rint(_8900.z)));
                        float2 _8933;
                        _8933.x = _978.calculate_clamped_lod(_978Smplr, _3450._m6);
                        _8933.y = _978.calculate_unclamped_lod(_978Smplr, _3450._m6);
                        float _8955 = powr(1.0 + (_1003._m11 * _8901.w), 4.0);
                        _15728 = fast::normalize(float3x3(_3450._m4, _3450._m5, _3450._m3) * (((_978.sample(_978Smplr, _8865.xy, uint(rint(_8865.z))).xyz * 2.0) - float3(1.0)) * _8876));
                        _15727 = float4(_8901.xyz * _1003._m10, _8955 * fast::min(1.0 / (1.0 + (_8955 * ((1.0 / fast::clamp(length(((_978.sample(_978Smplr, _8865.xy, uint(rint(_8865.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _8876), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_8955 * ((1.0 / fast::clamp(length(((_978.sample(_978Smplr, _8865.xy, uint(rint(_8865.z)), level(fast::max(1.0, _8933.x))).xyz * 2.0) - float3(1.0)) * _8876), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _9007 = powr(fast::max(_15727.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _15303;
                    _15303.x = _9007.x;
                    _15303.y = _9007.y;
                    _15303.z = _9007.z;
                    float _9015 = fract(sin(dot(_3450._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _8745 = sin(_9015);
                    float _8747 = cos(_9015);
                    float3 _9130 = fast::normalize(_3450._m1);
                    float _9151 = 0.5 * _9130.z;
                    float4 _9189 = _1420.sample(_1420Smplr, _3450._m7);
                    float4 _9196 = _1420.sample(_1420Smplr, _3450._m7);
                    float _9161 = fast::max(0.25, _9189.y) * (1.0 - (_9196.x * _328._m16));
                    float3 _15730;
                    _15730 = float3(0.0);
                    for (int _15729 = 0; _15729 < _328._m27; )
                    {
                        float3 _9249 = (_328._m29[_15729]._m1.xyz * _328._m29[_15729]._m1.w) * _328._m13;
                        _15730 += (powr(fast::max(mix(float3(dot(_9249, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9249, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_328._m29[_15729]._m0.z, 0.0));
                        _15729++;
                        continue;
                    }
                    float3 _9184 = (powr(fast::max((powr(float3(2.0) + _901.sample(_901Smplr, _9130, level(6.0)).xyz, float3(2.0)) * float3(_328._m12)) * _9161, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _9151)) + (((_15730 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_9161), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _9151));
                    float3 _15742;
                    float3 _15745;
                    if (_328._m23 == 0)
                    {
                        int3 _9290 = clamp(int3(floor(((_3450._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                        int _9311 = ((((_9290.z * int(_328._m5._m3.y)) + _9290.y) * int(_328._m5._m3.x)) + _9290.x) * 2;
                        int _9317 = _9311 + 1;
                        float3 _15743;
                        float3 _15746;
                        _15746 = float3(0.0);
                        _15743 = float3(0.0);
                        float3 _16446;
                        float3 _16447;
                        for (int _15731 = 0; _15731 < _1331._m0[_9317]; _15746 = _16447, _15743 = _16446, _15731++)
                        {
                            int _9060 = _1331._m0[_9311] + _15731;
                            do
                            {
                                float3 _9354 = _2936._m1[_1348._m0[_9060]]._m0.xyz - _3450._m0;
                                float _9363 = fast::clamp(1.0 - (length(_9354) / _2936._m1[_1348._m0[_9060]]._m0.w), 0.0, 1.0);
                                if (_9363 <= 0.0)
                                {
                                    _16447 = _15746;
                                    _16446 = _15743;
                                    break;
                                }
                                float3 _9377 = fast::normalize(_328._m2 * float4(_9354, 0.0)).xyz;
                                float _9392 = dot(_9377, _15728);
                                float _16294;
                                if ((((_1003._m7 & 112) != int(0u)) || ((_1003._m7 & 8) != int(0u))) || (_1003._m14 != 0))
                                {
                                    _16294 = abs(_9392);
                                }
                                else
                                {
                                    _16294 = fast::max(0.0, _9392);
                                }
                                if ((_9363 * _16294) <= 0.0)
                                {
                                    _16447 = _15746;
                                    _16446 = _15743;
                                    break;
                                }
                                float3 _9464 = (_2936._m1[_1348._m0[_9060]]._m1.xyz * _2936._m1[_1348._m0[_9060]]._m1.w) * _328._m13;
                                float3 _9477 = powr(fast::max(mix(float3(dot(_9464, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9464, float3(_328._m14)) * _9363, float3(0.0)), float3(2.2000000476837158203125));
                                float _16352;
                                do
                                {
                                    if (_2936._m1[_1348._m0[_9060]]._m2.x < 0.0)
                                    {
                                        _16352 = 1.0;
                                        break;
                                    }
                                    float2 _9540 = float2(int2(_2285.get_width(), _2285.get_height()));
                                    float2 _9547 = _2936._m1[_1348._m0[_9060]]._m2 / _9540;
                                    float3 _9557 = _3450._m0 - _2936._m1[_1348._m0[_9060]]._m0.xyz;
                                    float _9569 = ((_2936._m1[_1348._m0[_9060]]._m0.w * 3.0) * (length(_9557) / _2936._m1[_1348._m0[_9060]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _9591 = (_3450._m0 + ((_3450._m1 * _9569) * (1.0 - fast::max(dot(_3450._m1, fast::normalize(-_9557)), 0.0)))) - _2936._m1[_1348._m0[_9060]]._m0.xyz;
                                    float _9597 = length(_9591) / _2936._m1[_1348._m0[_9060]]._m0.w;
                                    float3 _9728 = abs(_9591);
                                    float _9730 = _9728.x;
                                    float _9732 = _9728.y;
                                    bool _9733 = _9730 >= _9732;
                                    bool _9741;
                                    if (_9733)
                                    {
                                        _9741 = _9730 >= _9728.z;
                                    }
                                    else
                                    {
                                        _9741 = _9733;
                                    }
                                    int _16297;
                                    if (_9741)
                                    {
                                        _16297 = (_9591.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _9767 = _9732 >= _9730;
                                        bool _9775;
                                        if (_9767)
                                        {
                                            _9775 = _9732 >= _9728.z;
                                        }
                                        else
                                        {
                                            _9775 = _9767;
                                        }
                                        int _16299;
                                        if (_9775)
                                        {
                                            _16299 = (_9591.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16299 = (_9591.z > 0.0) ? 4 : 5;
                                        }
                                        _16297 = _16299;
                                    }
                                    float3 _16302;
                                    float3 _16307;
                                    if (_16297 == 0)
                                    {
                                        _16307 = float3(0.0, -1.0, 0.0);
                                        _16302 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16303;
                                        float3 _16308;
                                        if (_16297 == 1)
                                        {
                                            _16308 = float3(0.0, -1.0, 0.0);
                                            _16303 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16304;
                                            float3 _16309;
                                            if (_16297 == 2)
                                            {
                                                _16309 = float3(0.0, 0.0, 1.0);
                                                _16304 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _9839 = _16297 == 3;
                                                float3 _16305;
                                                if (_9839)
                                                {
                                                    _16305 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16305 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16297 == 4));
                                                }
                                                _16309 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_9839));
                                                _16304 = _16305;
                                            }
                                            _16308 = _16309;
                                            _16303 = _16304;
                                        }
                                        _16307 = _16308;
                                        _16302 = _16303;
                                    }
                                    float2 _9609 = float2(0.5) / _9540;
                                    float2 _9612 = _9547 + _9609;
                                    float2 _9618 = (_9547 + float2(0.03125)) - _9609;
                                    float _9625 = _9363 * fast::clamp(1.0 - (_3460 * 0.00048828125), 0.0, 1.0);
                                    int _16312;
                                    if (_9625 > 0.300000011920928955078125)
                                    {
                                        _16312 = 1;
                                    }
                                    else
                                    {
                                        _16312 = (_9625 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _9638 = max(1, (_328._m18 / _16312));
                                    float _16314;
                                    _16314 = 0.0;
                                    float _9712;
                                    for (int _16313 = 0; _16313 < _9638; _16314 = _9712, _16313++)
                                    {
                                        float3 _9684 = _9591 + (((_16302 * ((_8747 * _2552[_16313].x) - (_8745 * _2552[_16313].y))) - (_16307 * ((_8745 * _2552[_16313].x) + (_8747 * _2552[_16313].y)))) * _9569);
                                        float3 _9856 = abs(_9684);
                                        float _9858 = _9856.x;
                                        float _9860 = _9856.y;
                                        bool _9861 = _9858 >= _9860;
                                        bool _9869;
                                        if (_9861)
                                        {
                                            _9869 = _9858 >= _9856.z;
                                        }
                                        else
                                        {
                                            _9869 = _9861;
                                        }
                                        float _16315;
                                        float _16320;
                                        float _16325;
                                        int _16330;
                                        if (_9869)
                                        {
                                            bool _9875 = _9684.x > 0.0;
                                            float _16316;
                                            if (_9875)
                                            {
                                                _16316 = -_9684.z;
                                            }
                                            else
                                            {
                                                _16316 = _9684.z;
                                            }
                                            _16330 = _9875 ? 0 : 1;
                                            _16325 = _9858;
                                            _16320 = -_9684.y;
                                            _16315 = _16316;
                                        }
                                        else
                                        {
                                            bool _9895 = _9860 >= _9858;
                                            bool _9903;
                                            if (_9895)
                                            {
                                                _9903 = _9860 >= _9856.z;
                                            }
                                            else
                                            {
                                                _9903 = _9895;
                                            }
                                            float _16317;
                                            float _16322;
                                            float _16327;
                                            int _16332;
                                            if (_9903)
                                            {
                                                bool _9909 = _9684.y > 0.0;
                                                float _16323;
                                                if (_9909)
                                                {
                                                    _16323 = _9684.z;
                                                }
                                                else
                                                {
                                                    _16323 = -_9684.z;
                                                }
                                                _16332 = _9909 ? 2 : 3;
                                                _16327 = _9860;
                                                _16322 = _16323;
                                                _16317 = _9684.x;
                                            }
                                            else
                                            {
                                                bool _9927 = _9684.z > 0.0;
                                                float _16319;
                                                if (_9927)
                                                {
                                                    _16319 = _9684.x;
                                                }
                                                else
                                                {
                                                    _16319 = -_9684.x;
                                                }
                                                _16332 = _9927 ? 4 : 5;
                                                _16327 = _9856.z;
                                                _16322 = -_9684.y;
                                                _16317 = _16319;
                                            }
                                            _16330 = _16332;
                                            _16325 = _16327;
                                            _16320 = _16322;
                                            _16315 = _16317;
                                        }
                                        float2 _9952 = (float2(_16315, _16320) / float2(2.0 * _16325)) + float2(0.5);
                                        _9952.y = 1.0 - _9952.y;
                                        float3 _9708 = float3(fast::clamp(_9547 + (_9952 * float2(0.03125)), _9612, _9618), _9597);
                                        float _16335;
                                        do
                                        {
                                            if (_16330 == 0)
                                            {
                                                _16335 = _2285.sample_compare(_2285Smplr, _9708.xy, _9597);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16330 == 1)
                                                {
                                                    _16335 = _2296.sample_compare(_2296Smplr, _9708.xy, _9597);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16330 == 2)
                                                    {
                                                        _16335 = _2307.sample_compare(_2307Smplr, _9708.xy, _9597);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16330 == 3)
                                                        {
                                                            _16335 = _2318.sample_compare(_2318Smplr, _9708.xy, _9597);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16330 == 4)
                                                            {
                                                                _16335 = _2329.sample_compare(_2329Smplr, _9708.xy, _9597);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16335 = _2336.sample_compare(_2336Smplr, _9708.xy, _9597);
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
                                        _9712 = _16314 + _16335;
                                    }
                                    _16352 = _16314 / float(_9638);
                                    break;
                                } while(false);
                                if (_16352 <= 0.0)
                                {
                                    _16447 = _15746;
                                    _16446 = _15743;
                                    break;
                                }
                                _16447 = _15746 + ((_9477 * _16294) * _16352);
                                _16446 = _15743 + (((_9477 * _16352) * _15303.xyz) * powr(fast::max(0.0, dot(fast::normalize(_9377 + _3455), _15728)), _15727.w));
                                break;
                            } while(false);
                        }
                        _15745 = _15746;
                        _15742 = _15743;
                    }
                    else
                    {
                        _15745 = float3(0.0);
                        _15742 = float3(0.0);
                    }
                    float3 _15741;
                    float3 _15744;
                    _15744 = _15745;
                    _15741 = _15742;
                    spvUnsafeArray<uint4, 4> _9028;
                    float3 _17256;
                    float3 _17257;
                    for (int _15732 = 0; _15732 < _2966._m0; _15744 = _17257, _15741 = _17256, _15732++)
                    {
                        _9028[0] = _2973._m0[0u];
                        _9028[1] = _2973._m0[1u];
                        _9028[2] = _2973._m0[2u];
                        _9028[3] = _2973._m0[3u];
                        if ((_9028[_15732 >> 7][(_15732 >> 5) & 3] & (1u << uint(_15732 & 31))) != 0u)
                        {
                            float3 _16266;
                            float3 _16267;
                            do
                            {
                                float3 _10078 = _2966._m1[_15732]._m0.xyz - _3450._m0;
                                float _10087 = fast::clamp(1.0 - (length(_10078) / _2966._m1[_15732]._m0.w), 0.0, 1.0);
                                if (_10087 <= 0.0)
                                {
                                    _16267 = _15744;
                                    _16266 = _15741;
                                    break;
                                }
                                float3 _10101 = fast::normalize(_328._m2 * float4(_10078, 0.0)).xyz;
                                float _10116 = dot(_10101, _15728);
                                float _16114;
                                if ((((_1003._m7 & 112) != int(0u)) || ((_1003._m7 & 8) != int(0u))) || (_1003._m14 != 0))
                                {
                                    _16114 = abs(_10116);
                                }
                                else
                                {
                                    _16114 = fast::max(0.0, _10116);
                                }
                                if ((_10087 * _16114) <= 0.0)
                                {
                                    _16267 = _15744;
                                    _16266 = _15741;
                                    break;
                                }
                                float3 _10188 = (_2966._m1[_15732]._m1.xyz * _2966._m1[_15732]._m1.w) * _328._m13;
                                float3 _10201 = powr(fast::max(mix(float3(dot(_10188, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10188, float3(_328._m14)) * _10087, float3(0.0)), float3(2.2000000476837158203125));
                                float _16172;
                                do
                                {
                                    if (_2966._m1[_15732]._m2.x < 0.0)
                                    {
                                        _16172 = 1.0;
                                        break;
                                    }
                                    float2 _10264 = float2(int2(_2285.get_width(), _2285.get_height()));
                                    float2 _10271 = _2966._m1[_15732]._m2 / _10264;
                                    float3 _10281 = _3450._m0 - _2966._m1[_15732]._m0.xyz;
                                    float _10293 = ((_2966._m1[_15732]._m0.w * 3.0) * (length(_10281) / _2966._m1[_15732]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10315 = (_3450._m0 + ((_3450._m1 * _10293) * (1.0 - fast::max(dot(_3450._m1, fast::normalize(-_10281)), 0.0)))) - _2966._m1[_15732]._m0.xyz;
                                    float _10321 = length(_10315) / _2966._m1[_15732]._m0.w;
                                    float3 _10452 = abs(_10315);
                                    float _10454 = _10452.x;
                                    float _10456 = _10452.y;
                                    bool _10457 = _10454 >= _10456;
                                    bool _10465;
                                    if (_10457)
                                    {
                                        _10465 = _10454 >= _10452.z;
                                    }
                                    else
                                    {
                                        _10465 = _10457;
                                    }
                                    int _16117;
                                    if (_10465)
                                    {
                                        _16117 = (_10315.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10491 = _10456 >= _10454;
                                        bool _10499;
                                        if (_10491)
                                        {
                                            _10499 = _10456 >= _10452.z;
                                        }
                                        else
                                        {
                                            _10499 = _10491;
                                        }
                                        int _16119;
                                        if (_10499)
                                        {
                                            _16119 = (_10315.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16119 = (_10315.z > 0.0) ? 4 : 5;
                                        }
                                        _16117 = _16119;
                                    }
                                    float3 _16122;
                                    float3 _16127;
                                    if (_16117 == 0)
                                    {
                                        _16127 = float3(0.0, -1.0, 0.0);
                                        _16122 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16123;
                                        float3 _16128;
                                        if (_16117 == 1)
                                        {
                                            _16128 = float3(0.0, -1.0, 0.0);
                                            _16123 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16124;
                                            float3 _16129;
                                            if (_16117 == 2)
                                            {
                                                _16129 = float3(0.0, 0.0, 1.0);
                                                _16124 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10563 = _16117 == 3;
                                                float3 _16125;
                                                if (_10563)
                                                {
                                                    _16125 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16125 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16117 == 4));
                                                }
                                                _16129 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10563));
                                                _16124 = _16125;
                                            }
                                            _16128 = _16129;
                                            _16123 = _16124;
                                        }
                                        _16127 = _16128;
                                        _16122 = _16123;
                                    }
                                    float2 _10333 = float2(0.5) / _10264;
                                    float2 _10336 = _10271 + _10333;
                                    float2 _10342 = (_10271 + float2(0.03125)) - _10333;
                                    float _10349 = _10087 * fast::clamp(1.0 - (_3460 * 0.00048828125), 0.0, 1.0);
                                    int _16132;
                                    if (_10349 > 0.300000011920928955078125)
                                    {
                                        _16132 = 1;
                                    }
                                    else
                                    {
                                        _16132 = (_10349 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10362 = max(1, (_328._m18 / _16132));
                                    float _16134;
                                    _16134 = 0.0;
                                    float _10436;
                                    for (int _16133 = 0; _16133 < _10362; _16134 = _10436, _16133++)
                                    {
                                        float3 _10408 = _10315 + (((_16122 * ((_8747 * _2552[_16133].x) - (_8745 * _2552[_16133].y))) - (_16127 * ((_8745 * _2552[_16133].x) + (_8747 * _2552[_16133].y)))) * _10293);
                                        float3 _10580 = abs(_10408);
                                        float _10582 = _10580.x;
                                        float _10584 = _10580.y;
                                        bool _10585 = _10582 >= _10584;
                                        bool _10593;
                                        if (_10585)
                                        {
                                            _10593 = _10582 >= _10580.z;
                                        }
                                        else
                                        {
                                            _10593 = _10585;
                                        }
                                        float _16135;
                                        float _16140;
                                        float _16145;
                                        int _16150;
                                        if (_10593)
                                        {
                                            bool _10599 = _10408.x > 0.0;
                                            float _16136;
                                            if (_10599)
                                            {
                                                _16136 = -_10408.z;
                                            }
                                            else
                                            {
                                                _16136 = _10408.z;
                                            }
                                            _16150 = _10599 ? 0 : 1;
                                            _16145 = _10582;
                                            _16140 = -_10408.y;
                                            _16135 = _16136;
                                        }
                                        else
                                        {
                                            bool _10619 = _10584 >= _10582;
                                            bool _10627;
                                            if (_10619)
                                            {
                                                _10627 = _10584 >= _10580.z;
                                            }
                                            else
                                            {
                                                _10627 = _10619;
                                            }
                                            float _16137;
                                            float _16142;
                                            float _16147;
                                            int _16152;
                                            if (_10627)
                                            {
                                                bool _10633 = _10408.y > 0.0;
                                                float _16143;
                                                if (_10633)
                                                {
                                                    _16143 = _10408.z;
                                                }
                                                else
                                                {
                                                    _16143 = -_10408.z;
                                                }
                                                _16152 = _10633 ? 2 : 3;
                                                _16147 = _10584;
                                                _16142 = _16143;
                                                _16137 = _10408.x;
                                            }
                                            else
                                            {
                                                bool _10651 = _10408.z > 0.0;
                                                float _16139;
                                                if (_10651)
                                                {
                                                    _16139 = _10408.x;
                                                }
                                                else
                                                {
                                                    _16139 = -_10408.x;
                                                }
                                                _16152 = _10651 ? 4 : 5;
                                                _16147 = _10580.z;
                                                _16142 = -_10408.y;
                                                _16137 = _16139;
                                            }
                                            _16150 = _16152;
                                            _16145 = _16147;
                                            _16140 = _16142;
                                            _16135 = _16137;
                                        }
                                        float2 _10676 = (float2(_16135, _16140) / float2(2.0 * _16145)) + float2(0.5);
                                        _10676.y = 1.0 - _10676.y;
                                        float3 _10432 = float3(fast::clamp(_10271 + (_10676 * float2(0.03125)), _10336, _10342), _10321);
                                        float _16155;
                                        do
                                        {
                                            if (_16150 == 0)
                                            {
                                                _16155 = _2285.sample_compare(_2285Smplr, _10432.xy, _10321);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16150 == 1)
                                                {
                                                    _16155 = _2296.sample_compare(_2296Smplr, _10432.xy, _10321);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16150 == 2)
                                                    {
                                                        _16155 = _2307.sample_compare(_2307Smplr, _10432.xy, _10321);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16150 == 3)
                                                        {
                                                            _16155 = _2318.sample_compare(_2318Smplr, _10432.xy, _10321);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16150 == 4)
                                                            {
                                                                _16155 = _2329.sample_compare(_2329Smplr, _10432.xy, _10321);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16155 = _2336.sample_compare(_2336Smplr, _10432.xy, _10321);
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
                                        _10436 = _16134 + _16155;
                                    }
                                    _16172 = _16134 / float(_10362);
                                    break;
                                } while(false);
                                if (_16172 <= 0.0)
                                {
                                    _16267 = _15744;
                                    _16266 = _15741;
                                    break;
                                }
                                _16267 = _15744 + ((_10201 * _16114) * _16172);
                                _16266 = _15741 + (((_10201 * _16172) * _15303.xyz) * powr(fast::max(0.0, dot(fast::normalize(_10101 + _3455), _15728)), _15727.w));
                                break;
                            } while(false);
                            _17257 = _16267;
                            _17256 = _16266;
                        }
                        else
                        {
                            _17257 = _15744;
                            _17256 = _15741;
                        }
                    }
                    float3 _15795;
                    do
                    {
                        float4 _10852 = _1405.sample(_1405Smplr, _3450._m7);
                        float3 _10860 = ((_10852.xyz * 2.0) - float3(1.0)) * _328._m15;
                        float _10778 = length(_10860);
                        if (_10778 == 0.0)
                        {
                            _15795 = _15744;
                            break;
                        }
                        float _10804 = _10778 * ((dot(_3450._m3, fast::normalize(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz) * _10860)) < (-0.25)) ? 0.25 : 1.0);
                        if (_10804 == 0.0)
                        {
                            _15795 = _15744;
                            break;
                        }
                        float3 _10820 = (_3450._m0 * 0.0500000007450580596923828125) + float3(float(_328._m11) * 0.0005000000237487256526947021484375);
                        float3 _10875 = floor(_10820);
                        float3 _10878 = _10820 - _10875;
                        float3 _10886 = (_10878 * _10878) * (float3(3.0) - (_10878 * 2.0));
                        float3 _10960 = fract(_10875 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10969 = _10960 + float3(dot(_10960, _10960.yxz + float3(19.1900005340576171875)));
                        float _10971 = _10969.x;
                        float _10973 = _10969.y;
                        float _10976 = _10969.z;
                        float3 _11003 = fract((_10875 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11012 = _11003 + float3(dot(_11003, _11003.yxz + float3(19.1900005340576171875)));
                        float _11014 = _11012.x;
                        float _11016 = _11012.y;
                        float _11019 = _11012.z;
                        float _10900 = _10886.x;
                        float3 _11046 = fract((_10875 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11055 = _11046 + float3(dot(_11046, _11046.yxz + float3(19.1900005340576171875)));
                        float _11057 = _11055.x;
                        float _11059 = _11055.y;
                        float _11062 = _11055.z;
                        float3 _11089 = fract((_10875 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11098 = _11089 + float3(dot(_11089, _11089.yxz + float3(19.1900005340576171875)));
                        float _11100 = _11098.x;
                        float _11102 = _11098.y;
                        float _11105 = _11098.z;
                        float _10918 = _10886.z;
                        float3 _11132 = fract((_10875 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11141 = _11132 + float3(dot(_11132, _11132.yxz + float3(19.1900005340576171875)));
                        float _11143 = _11141.x;
                        float _11145 = _11141.y;
                        float _11148 = _11141.z;
                        float3 _11175 = fract((_10875 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11184 = _11175 + float3(dot(_11175, _11175.yxz + float3(19.1900005340576171875)));
                        float _11186 = _11184.x;
                        float _11188 = _11184.y;
                        float _11191 = _11184.z;
                        float3 _11218 = fract((_10875 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11227 = _11218 + float3(dot(_11218, _11218.yxz + float3(19.1900005340576171875)));
                        float _11229 = _11227.x;
                        float _11231 = _11227.y;
                        float _11234 = _11227.z;
                        float3 _11261 = fract((_10875 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11270 = _11261 + float3(dot(_11261, _11261.yxz + float3(19.1900005340576171875)));
                        float _11272 = _11270.x;
                        float _11274 = _11270.y;
                        float _11277 = _11270.z;
                        float _10955 = mix(mix(mix(dot(_10878, float3(-1.0) + (fract(float3((_10971 + _10973) * _10976, (_10971 + _10976) * _10973, (_10973 + _10976) * _10971)) * 2.0)), dot(_10878 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_11014 + _11016) * _11019, (_11014 + _11019) * _11016, (_11016 + _11019) * _11014)) * 2.0)), _10900), mix(dot(_10878 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11057 + _11059) * _11062, (_11057 + _11062) * _11059, (_11059 + _11062) * _11057)) * 2.0)), dot(_10878 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11100 + _11102) * _11105, (_11100 + _11105) * _11102, (_11102 + _11105) * _11100)) * 2.0)), _10900), _10918), mix(mix(dot(_10878 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11143 + _11145) * _11148, (_11143 + _11148) * _11145, (_11145 + _11148) * _11143)) * 2.0)), dot(_10878 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11186 + _11188) * _11191, (_11186 + _11191) * _11188, (_11188 + _11191) * _11186)) * 2.0)), _10900), mix(dot(_10878 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_11229 + _11231) * _11234, (_11229 + _11234) * _11231, (_11231 + _11234) * _11229)) * 2.0)), dot(_10878 - float3(1.0), float3(-1.0) + (fract(float3((_11272 + _11274) * _11277, (_11272 + _11277) * _11274, (_11274 + _11277) * _11272)) * 2.0)), _10900), _10918), _10886.y);
                        _15795 = _15744 + fast::max(float3(0.0), ((_9184 + _15744) * _10804) * fast::clamp(powr(1.019999980926513671875 - abs(_10955), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _11322 = (_1003._m7 & 112) != int(0u);
                    bool _11326 = (_1003._m7 & 8) != int(0u);
                    bool _11329 = _1003._m14 != 0;
                    float3 _15797;
                    float3 _15798;
                    _15798 = _15795;
                    _15797 = _15741;
                    float3 _17270;
                    float3 _17271;
                    float _17416;
                    float _16027;
                    for (int _15796 = 0; _15796 < _328._m27; _16027 = _17416, _15798 = _17271, _15797 = _17270, _15796++)
                    {
                        float3 _11349 = fast::normalize(_328._m2 * float4(_328._m29[_15796]._m0.xyz, 0.0)).xyz;
                        float _11353 = dot(_11349, _15728);
                        float _15995;
                        if ((_11322 || _11326) || _11329)
                        {
                            _15995 = abs(_11353);
                        }
                        else
                        {
                            _15995 = fast::max(0.0, _11353);
                        }
                        if (_15995 <= 0.0)
                        {
                            _17416 = _16027;
                            _17271 = _15798;
                            _17270 = _15797;
                            continue;
                        }
                        float _16043;
                        if (_328._m29[_15796]._m5 > 0.0)
                        {
                            float _11468 = mix(1.0, _1740.sample(_1740Smplr, (((_3450._m0.xy + (_328._m41.xy * (_328._m41.z - _3450._m0.z))) - _328._m40.xy) * _328._m40.zw), level(0.0)).x, _328._m29[_15796]._m5 * fast::clamp(1.0 - ((_3450._m0.z - _328._m41.z) * _328._m41.w), 0.0, 1.0));
                            if (_11468 <= 0.0)
                            {
                                _17416 = _16027;
                                _17271 = _15798;
                                _17270 = _15797;
                                continue;
                            }
                            _16043 = _11468;
                        }
                        else
                        {
                            _16043 = 1.0;
                        }
                        float _16022;
                        do
                        {
                            if (_328._m29[_15796]._m3 == 0)
                            {
                                _16022 = 1.0;
                                break;
                            }
                            float2 _11520 = float2(1.0) / float2(int3(_1855.get_width(), _1855.get_height(), _1855.get_array_size()).xy);
                            bool _16014;
                            float _16023;
                            int _15998 = 0;
                            for (;;)
                            {
                                if (_15998 < _328._m29[_15796]._m3)
                                {
                                    int _11603 = _15998 / 4;
                                    int _11605 = spvSMod(_15998, 4);
                                    float4 _11621 = _328._m29[_15796]._m7[_15998] * float4(_3450._m0 + (_9130 * _328._m29[_15796]._m2[_11603][_11605]), 1.0);
                                    float _11624 = _11621.x * 0.5;
                                    float _11625 = _11624 + 0.5;
                                    float _11628 = _11621.y * 0.5;
                                    float _11629 = 0.5 - _11628;
                                    float _11631 = _11621.z;
                                    float3 _11632 = float3(_11625, _11629, _11631);
                                    float _11648 = _11520.x * 2.0;
                                    float _11649 = fast::min(fast::min(_11625, _11629), fast::min(0.5 - _11624, _11628 + 0.5)) - _11648;
                                    if ((isunordered(_11649, 0.0) || _11649 < 0.0))
                                    {
                                        _15998++;
                                        continue;
                                    }
                                    float _11697 = float(_328._m29[_15796]._m4 + _15998);
                                    int _15999;
                                    float _16000;
                                    _16000 = 0.0;
                                    _15999 = -1;
                                    float _16021;
                                    for (; _15999 <= 1; _16000 = _16021, _15999++)
                                    {
                                        _16021 = _16000;
                                        for (int _16019 = -1; _16019 <= 1; )
                                        {
                                            float4 _11724 = float4(_11632.xy + (float2(float(_15999), float(_16019)) * _11520), _11697, _11631);
                                            _16021 += _1855.sample_compare(_1855Smplr, _11724.xy, uint(rint(_11724.z)), _11631);
                                            _16019++;
                                            continue;
                                        }
                                    }
                                    float _11738 = _16000 * 0.111111111938953399658203125;
                                    int _11669 = _15998 + 1;
                                    bool _11675 = _328._m29[_15796]._m6 > 0.0;
                                    float _16001;
                                    if ((_11669 == _328._m29[_15796]._m3) && _11675)
                                    {
                                        _16001 = mix(1.0, _11738, fast::clamp(_11649 / _328._m29[_15796]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _16001 = _11738;
                                    }
                                    float _11545 = _11649 * 10.0;
                                    bool _11547 = _11545 < 1.0;
                                    bool _11554;
                                    if (_11547)
                                    {
                                        _11554 = _11669 < _328._m29[_15796]._m3;
                                    }
                                    else
                                    {
                                        _11554 = _11547;
                                    }
                                    float _16011;
                                    if (_11554)
                                    {
                                        float4 _11763 = _328._m29[_15796]._m7[_11669] * float4(_3450._m0 + (_9130 * _328._m29[_15796]._m2[_11669 / 4][spvSMod(_11669, 4)]), 1.0);
                                        float _11766 = _11763.x * 0.5;
                                        float _11767 = _11766 + 0.5;
                                        float _11770 = _11763.y * 0.5;
                                        float _11771 = 0.5 - _11770;
                                        float _11773 = _11763.z;
                                        float3 _11774 = float3(_11767, _11771, _11773);
                                        float _11791 = fast::min(fast::min(_11767, _11771), fast::min(0.5 - _11766, _11770 + 0.5)) - _11648;
                                        float _16012;
                                        if (_11791 >= 0.0)
                                        {
                                            float _11839 = float(_328._m29[_15796]._m4 + _11669);
                                            int _16006;
                                            float _16007;
                                            _16007 = 0.0;
                                            _16006 = -1;
                                            float _16018;
                                            for (; _16006 <= 1; _16007 = _16018, _16006++)
                                            {
                                                _16018 = _16007;
                                                for (int _16016 = -1; _16016 <= 1; )
                                                {
                                                    float4 _11866 = float4(_11774.xy + (float2(float(_16006), float(_16016)) * _11520), _11839, _11773);
                                                    _16018 += _1855.sample_compare(_1855Smplr, _11866.xy, uint(rint(_11866.z)), _11773);
                                                    _16016++;
                                                    continue;
                                                }
                                            }
                                            float _11880 = _16007 * 0.111111111938953399658203125;
                                            float _16008;
                                            if (((_15998 + 2) == _328._m29[_15796]._m3) && _11675)
                                            {
                                                _16008 = mix(1.0, _11880, fast::clamp(_11791 / _328._m29[_15796]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _16008 = _11880;
                                            }
                                            _16012 = mix(_16008, _16001, _11545);
                                        }
                                        else
                                        {
                                            float _16013;
                                            if (_11675)
                                            {
                                                _16013 = mix(1.0, _16001, _11545);
                                            }
                                            else
                                            {
                                                _16013 = _16001;
                                            }
                                            _16012 = _16013;
                                        }
                                        _16011 = _16012;
                                    }
                                    else
                                    {
                                        _16011 = _16001;
                                    }
                                    _16023 = _16011;
                                    _16014 = true;
                                    break;
                                }
                                else
                                {
                                    _16023 = _16027;
                                    _16014 = false;
                                    break;
                                }
                            }
                            if (_16014)
                            {
                                _16022 = _16023;
                                break;
                            }
                            _16022 = 1.0;
                            break;
                        } while(false);
                        float _11395 = _16043 * _16022;
                        if (_11395 <= 0.0)
                        {
                            _17416 = _16022;
                            _17271 = _15798;
                            _17270 = _15797;
                            continue;
                        }
                        float3 _11900 = (_328._m29[_15796]._m1.xyz * _328._m29[_15796]._m1.w) * _328._m13;
                        float3 _11913 = powr(fast::max(mix(float3(dot(_11900, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11900, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        _17416 = _16022;
                        _17271 = _15798 + ((_11913 * _15995) * _11395);
                        _17270 = _15797 + (((_11913 * _11395) * _15303.xyz) * powr(fast::max(0.0, dot(fast::normalize(_11349 + _3455), _15728)), _15727.w));
                    }
                    _15805 = _15797;
                    _15800 = _15798;
                    _15799 = _9184;
                }
                else
                {
                    _15805 = float3(0.0);
                    _15800 = float3(0.0);
                    _15799 = float3(0.0);
                }
                float3 _15814;
                float3 _15815;
                float3 _15816;
                if (_8733 > 0.0)
                {
                    float3 _8771 = float3(_8733);
                    bool _11965;
                    if (_3470)
                    {
                        _11965 = (_1003._m7 & 120) == 0;
                    }
                    else
                    {
                        _11965 = _3470;
                    }
                    float3 _11968 = fast::normalize(_3450._m1);
                    float3 _15802;
                    _15802 = float3(0.0);
                    float3 _17272;
                    for (int _15801 = 0; _15801 < _328._m27; _15802 = _17272, _15801++)
                    {
                        float _11981 = dot(_328._m29[_15801]._m0.xyz, _11968);
                        float _15973;
                        if (_11965)
                        {
                            _15973 = fast::max(0.0, _11981);
                        }
                        else
                        {
                            _15973 = abs(_11981);
                        }
                        if (_15973 <= 0.0)
                        {
                            _17272 = _15802;
                            continue;
                        }
                        float _15975;
                        if (_328._m29[_15801]._m5 > 0.0)
                        {
                            _15975 = mix(1.0, _1740.sample(_1740Smplr, (((_3450._m0.xy + (_328._m41.xy * (_328._m41.z - _3450._m0.z))) - _328._m40.xy) * _328._m40.zw), level(0.0)).x, _328._m29[_15801]._m5 * fast::clamp(1.0 - ((_3450._m0.z - _328._m41.z) * _328._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _15975 = 1.0;
                        }
                        float _15988;
                        if (_15975 > 0.0)
                        {
                            float _15978;
                            do
                            {
                                int _12097 = _328._m29[_15801]._m3 - 1;
                                if (_12097 < 0)
                                {
                                    _15978 = 1.0;
                                    break;
                                }
                                float4 _12178 = _328._m29[_15801]._m7[_12097] * float4(_3450._m0 + (_11968 * _328._m29[_15801]._m2[_12097 / 4][spvSMod(_12097, 4)]), 1.0);
                                float _12181 = _12178.x * 0.5;
                                float _12182 = _12181 + 0.5;
                                float _12185 = _12178.y * 0.5;
                                float _12186 = 0.5 - _12185;
                                float _12188 = _12178.z;
                                float _12206 = fast::min(fast::min(_12182, _12186), fast::min(0.5 - _12181, _12185 + 0.5)) - ((float2(1.0) / float2(int3(_1855.get_width(), _1855.get_height(), _1855.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_12206, 0.0) || _12206 < 0.0))
                                {
                                    _15978 = 1.0;
                                    break;
                                }
                                float4 _12133 = float4(_12182, _12186, float(_328._m29[_15801]._m4 + _12097), _12188);
                                float _12135 = _1855.sample_compare(_1855Smplr, _12133.xy, uint(rint(_12133.z)), _12188);
                                float _15977;
                                if (_328._m29[_15801]._m6 > 0.0)
                                {
                                    _15977 = mix(1.0, _12135, fast::clamp(_12206 / _328._m29[_15801]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _15977 = _12135;
                                }
                                _15978 = _15977;
                                break;
                            } while(false);
                            _15988 = _15975 * _15978;
                        }
                        else
                        {
                            _15988 = _15975;
                        }
                        float3 _12228 = (_328._m29[_15801]._m1.xyz * _328._m29[_15801]._m1.w) * _328._m13;
                        _17272 = _15802 + ((powr(fast::max(mix(float3(dot(_12228, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12228, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _15973) * _15988);
                    }
                    _15816 = mix(_15799, _3450._m9, _8771);
                    _15815 = mix(_15800, _3450._m10 + _15802, _8771);
                    _15814 = _15805 * (1.0 - _8733);
                }
                else
                {
                    _15816 = _15799;
                    _15815 = _15800;
                    _15814 = _15805;
                }
                float _15864;
                do
                {
                    if (_328._m43.x <= 0.0)
                    {
                        _15864 = 1.0;
                        break;
                    }
                    float4 _12268 = _328._m42 * float4(_3450._m0, 1.0);
                    float _12270 = _12268.w;
                    if (_12270 > 0.0)
                    {
                        float2 _12287 = float2(((_12268.x / _12270) * 0.5) + 0.5, 0.5 - ((_12268.y / _12270) * 0.5));
                        bool _12290 = all(_12287 >= float2(0.0));
                        bool _12296;
                        if (_12290)
                        {
                            _12296 = all(_12287 <= float2(1.0));
                        }
                        else
                        {
                            _12296 = _12290;
                        }
                        if (_12296)
                        {
                            float4 _12300 = _1488.sample(_1488Smplr, _12287, level(0.0));
                            if (abs(_12300.y - _12270) < ((0.02999999932944774627685546875 * _12270) + 0.0500000007450580596923828125))
                            {
                                _15864 = _12300.x;
                                break;
                            }
                        }
                    }
                    float _15863;
                    if (gl_FragCoord.z >= 0.89999997615814208984375)
                    {
                        _15863 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                    }
                    else
                    {
                        _15863 = gl_FragCoord.z;
                    }
                    float _12346 = (_328._m9.x * _328._m9.y) / ((_15863 * (_328._m9.y - _328._m9.x)) + _328._m9.x);
                    float4 _12355 = _1488.sample(_1488Smplr, (gl_FragCoord.xy / float2(_328._m0.zw)), level(0.0));
                    if (abs(_12355.y - _12346) < ((0.02999999932944774627685546875 * _12346) + 0.0500000007450580596923828125))
                    {
                        _15864 = _12355.x;
                        break;
                    }
                    _15864 = 1.0;
                    break;
                } while(false);
                float4 _3742 = out.m_3444;
                float3 _12392 = powr(fast::max((powr(fast::max(_3742.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), ((_15816 * (1.0 - (in.m_3383 * _328._m16))) * _15864) + _15815, float3(_1003._m19))) + (_15814 * _1003._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3444.x = _12392.x;
                out.m_3444.y = _12392.y;
                out.m_3444.z = _12392.z;
            }
            if ((_1003._m14 & 262144) == 262144)
            {
                float4 _3768 = out.m_3444;
                float3 _3770 = _3768.xyz + (_15599.xyz * _1003._m20);
                out.m_3444.x = _3770.x;
                out.m_3444.y = _3770.y;
                out.m_3444.z = _3770.z;
            }
            float4 _3778 = out.m_3444;
            float4 _15971;
            do
            {
                float _12525 = _328._m6.w * _328._m34;
                float3 _12599 = transpose(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz)) * _328._m2[3].xyz;
                float3 _12600 = -_12599;
                float _12552 = _12600.z;
                float _12556 = fast::min(_12552, _3450._m0.z);
                float _12560 = fast::max(_12552, _3450._m0.z);
                float _12563 = _12560 - _12556;
                float _15948;
                if (_12563 > 1.0)
                {
                    _15948 = ((fast::min(_12560, _328._m35) - fast::min(_12556, _328._m35)) + (_328._m37 * (exp((-fast::max(fast::max(_12556, _328._m35) - _328._m35, 0.0)) / _328._m37) - exp((-fast::max(fast::max(_12560, _328._m35) - _328._m35, 0.0)) / _328._m37)))) / _12563;
                }
                else
                {
                    _15948 = exp((-fast::max((0.5 * (_12556 + _12560)) - _328._m35, 0.0)) / _328._m37);
                }
                float _12539 = _12525 * smoothstep(_328._m7.x, fast::max(_328._m7.y, _328._m7.x + 1.0), _3460 * mix(_15948, 1.0, _328._m36));
                float _15953;
                do
                {
                    if (_328._m6.w <= 0.0)
                    {
                        _15953 = 0.0;
                        break;
                    }
                    float _15949;
                    do
                    {
                        if (_328._m28.y <= 0.0)
                        {
                            _15949 = 0.0;
                            break;
                        }
                        _15949 = smoothstep(_328._m28.x, fast::max(_328._m28.y, _328._m28.x + 1.0), distance(_12600, _3450._m0));
                        break;
                    } while(false);
                    float _15952;
                    do
                    {
                        if (_328._m7.w <= 0.0)
                        {
                            _15952 = 0.0;
                            break;
                        }
                        float _15951;
                        _15951 = 0.0;
                        for (int _15950 = 0; _15950 < 16; )
                        {
                            float2 _12767 = mix(_12600.xy, _3450._m0.xy, float2((float(_15950) + 0.5) * 0.0625));
                            float2 _12778 = fast::min(_12767 - _328._m8.xy, _328._m8.zw - _12767);
                            _15951 += (1.0 - smoothstep(0.0, _328._m7.w, fast::min(_12778.x, _12778.y)));
                            _15950++;
                            continue;
                        }
                        _15952 = 1.0 - exp(-(((_15951 * 0.375) * distance(_12600.xy, _3450._m0.xy)) / _328._m7.w));
                        break;
                    } while(false);
                    _15953 = _328._m6.w * fast::max(_15949, _15952);
                    break;
                } while(false);
                float _15960;
                if ((_1003._m14 & 16777216) == 16777216)
                {
                    _15960 = 1.0 - smoothstep(_1003._m24, _1003._m25, _3460);
                }
                else
                {
                    _15960 = 1.0;
                }
                if ((_1003._m14 & 67108864) == 67108864)
                {
                    float3 _12434 = mix(_3778.xyz, _328._m6.xyz, float3(_12539));
                    float4 _15550;
                    _15550.x = _12434.x;
                    _15550.y = _12434.y;
                    _15550.z = _12434.z;
                    float3 _12818 = fast::normalize(_3450._m0 + _12599);
                    float4 _12852 = _901.sample(_901Smplr, float3(-_12818.x, _12818.yz));
                    float _12875 = fast::max(dot(_12818, _328._m31.xyz), 0.0);
                    float _12879 = 1.0 - abs(_12818.z);
                    float _15966;
                    do
                    {
                        if (_328._m7.z <= 0.0)
                        {
                            _15966 = 0.0;
                            break;
                        }
                        float3 _12934 = fast::normalize(_12818);
                        float _12936 = _12934.z;
                        float _15965;
                        if (_12936 > 0.0)
                        {
                            _15965 = fast::clamp((fast::max(_328._m35 - _12552, 0.0) + (_328._m37 * exp((-fast::max(fast::max(_12552, _328._m35) - _328._m35, 0.0)) / _328._m37))) / (_12936 * _328._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15965 = 1.0;
                        }
                        _15966 = (_12525 * (1.0 - smoothstep(0.0, _328._m7.z, _12936))) * mix(_15965, 1.0, _328._m36);
                        break;
                    } while(false);
                    _15971 = float4(mix(_15550.xyz, mix((_12852.xyz * _328._m30.xyz) + (_328._m33.xyz * ((((((_12875 * _12875) * _12875) * _12875) * _12879) * _12879) + (0.5 * powr(_12875, 64.0)))), _328._m6.xyz, float3(fast::max(_15966, _328._m6.w * _328._m30.w))), float3(_15953)), _3778.w * _15960);
                    break;
                }
                float4 _15972;
                if (_1003._m26 < 0.0)
                {
                    if (_15960 < 0.5)
                    {
                        discard_fragment();
                    }
                    float3 _12475 = mix(_3778.xyz, _328._m6.xyz, float3(_12539));
                    float4 _15572 = _3778;
                    _15572.x = _12475.x;
                    _15572.y = _12475.y;
                    _15572.z = _12475.z;
                    float3 _13019 = fast::normalize(_3450._m0 + _12599);
                    float4 _13053 = _901.sample(_901Smplr, float3(-_13019.x, _13019.yz));
                    float _13076 = fast::max(dot(_13019, _328._m31.xyz), 0.0);
                    float _13080 = 1.0 - abs(_13019.z);
                    float _15962;
                    do
                    {
                        if (_328._m7.z <= 0.0)
                        {
                            _15962 = 0.0;
                            break;
                        }
                        float3 _13135 = fast::normalize(_13019);
                        float _13137 = _13135.z;
                        float _15961;
                        if (_13137 > 0.0)
                        {
                            _15961 = fast::clamp((fast::max(_328._m35 - _12552, 0.0) + (_328._m37 * exp((-fast::max(fast::max(_12552, _328._m35) - _328._m35, 0.0)) / _328._m37))) / (_13137 * _328._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15961 = 1.0;
                        }
                        _15962 = (_12525 * (1.0 - smoothstep(0.0, _328._m7.z, _13137))) * mix(_15961, 1.0, _328._m36);
                        break;
                    } while(false);
                    float3 _12488 = mix(_15572.xyz, mix((_13053.xyz * _328._m30.xyz) + (_328._m33.xyz * ((((((_13076 * _13076) * _13076) * _13076) * _13080) * _13080) + (0.5 * powr(_13076, 64.0)))), _328._m6.xyz, float3(fast::max(_15962, _328._m6.w * _328._m30.w))), float3(_15953));
                    float4 _15585 = _15572;
                    _15585.x = _12488.x;
                    _15585.y = _12488.y;
                    _15585.z = _12488.z;
                    _15972 = _15585;
                }
                else
                {
                    _15972 = mix(float4(_1003._m26, _1003._m26, _1003._m26, _1003._m27), _3778, float4(((1.0 - _12539) * (1.0 - _15953)) * _15960));
                }
                _15971 = _15972;
                break;
            } while(false);
            out.m_3444 = _15971;
        }
        if (_328._m26 == 1)
        {
            float3 _16756;
            do
            {
                int3 _13264 = clamp(int3(floor(((_3450._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                int _13291 = (((((_13264.z * int(_328._m5._m3.y)) + _13264.y) * int(_328._m5._m3.x)) + _13264.x) * 2) + 1;
                if (_1331._m0[_13291] < 3)
                {
                    _16756 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1331._m0[_13291] < 6)
                    {
                        _16756 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1331._m0[_13291] < 9)
                        {
                            _16756 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _16756 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3444.x = _16756.x;
            out.m_3444.y = _16756.y;
            out.m_3444.z = _16756.z;
        }
        break;
    } while(false);
    return out;
}

