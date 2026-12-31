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

constant float _15631 = {};
constant float4 _17720 = {};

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
            float3 _3922 = float3(_3450._m6, 0.0);
            float4 _3923 = _978.sample(_978Smplr, _3922.xy, uint(rint(_3922.z)));
            if ((_1003._m7 & 1024) == 1024)
            {
                if (_3923.w < _1003._m8)
                {
                    discard_fragment();
                }
            }
            float4 _16491;
            do
            {
                if (int3(_978.get_width(), _978.get_height(), _978.get_array_size()).z < 4)
                {
                    _16491 = float4(0.0);
                    break;
                }
                float3 _3940 = float3(_3450._m6, 3.0);
                _16491 = _978.sample(_978Smplr, _3940.xy, uint(rint(_3940.z)));
                break;
            } while(false);
            float3 _3505 = _3923.xyz * (1.0 - _16491.w);
            _3923.x = _3505.x;
            _3923.y = _3505.y;
            _3923.z = _3505.z;
            float3 _3524 = _3923.xyz + ((_1003._m33[0] * _16491.x).xyz * _16491.w);
            float4 _14990 = _3923;
            _14990.x = _3524.x;
            _14990.y = _3524.y;
            _14990.z = _3524.z;
            float3 _3543 = _14990.xyz + ((_1003._m33[1] * _16491.y).xyz * _16491.w);
            float4 _14998 = _14990;
            _14998.x = _3543.x;
            _14998.y = _3543.y;
            _14998.z = _3543.z;
            float3 _3562 = _14998.xyz + ((_1003._m33[2] * _16491.z).xyz * _16491.w);
            float4 _15006 = _14998;
            _15006.x = _3562.x;
            _15006.y = _3562.y;
            _15006.z = _3562.z;
            float4 _16496;
            if (_328._m26 == 2)
            {
                float3 _16494;
                do
                {
                    int3 _4003 = clamp(int3(floor(((_3450._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                    int _4030 = (((((_4003.z * int(_328._m5._m3.y)) + _4003.y) * int(_328._m5._m3.x)) + _4003.x) * 2) + 1;
                    if (_1331._m0[_4030] < 3)
                    {
                        _16494 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1331._m0[_4030] < 6)
                        {
                            _16494 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1331._m0[_4030] < 9)
                            {
                                _16494 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _16494 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _3952 = _16494 * (0.5 + dot(_15006.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15015 = _15006;
                _15015.x = _3952.x;
                _15015.y = _3952.y;
                _15015.z = _3952.z;
                _16496 = _15015;
            }
            else
            {
                _16496 = _15006;
            }
            out.m_3444 = _16496 * _3450._m8;
            float _4075 = fast::clamp((_3460 - _328._m17) * 0.0078125, 0.0, 1.0);
            float3 _16634;
            float3 _16635;
            float3 _16640;
            if (_4075 < 1.0)
            {
                float4 _16562;
                float3 _16563;
                if ((_1003._m14 & 131072) == 131072)
                {
                    _16563 = fast::normalize(_3450._m3);
                    _16562 = float4(_16496.xyz, powr(1.0 + _1003._m11, 4.0));
                }
                else
                {
                    float3 _4207 = float3(_3450._m6, 1.0);
                    float3 _4218 = float3(_1003._m9, _1003._m9, 1.0);
                    float3 _4242 = float3(_3450._m6, 2.0);
                    float4 _4243 = _978.sample(_978Smplr, _4242.xy, uint(rint(_4242.z)));
                    float2 _4275;
                    _4275.x = _978.calculate_clamped_lod(_978Smplr, _3450._m6);
                    _4275.y = _978.calculate_unclamped_lod(_978Smplr, _3450._m6);
                    float _4297 = powr(1.0 + (_1003._m11 * _4243.w), 4.0);
                    _16563 = fast::normalize(float3x3(_3450._m4, _3450._m5, _3450._m3) * (((_978.sample(_978Smplr, _4207.xy, uint(rint(_4207.z))).xyz * 2.0) - float3(1.0)) * _4218));
                    _16562 = float4(_4243.xyz * _1003._m10, _4297 * fast::min(1.0 / (1.0 + (_4297 * ((1.0 / fast::clamp(length(((_978.sample(_978Smplr, _4207.xy, uint(rint(_4207.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _4218), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_4297 * ((1.0 / fast::clamp(length(((_978.sample(_978Smplr, _4207.xy, uint(rint(_4207.z)), level(fast::max(1.0, _4275.x))).xyz * 2.0) - float3(1.0)) * _4218), 0.0, 1.0)) - 1.0)))));
                }
                float3 _4349 = powr(fast::max(_16562.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _15030;
                _15030.x = _4349.x;
                _15030.y = _4349.y;
                _15030.z = _4349.z;
                float _4357 = fract(sin(dot(_3450._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _4087 = sin(_4357);
                float _4089 = cos(_4357);
                float3 _4472 = fast::normalize(_3450._m1);
                float _4493 = 0.5 * _4472.z;
                float4 _4531 = _1420.sample(_1420Smplr, _3450._m7);
                float4 _4538 = _1420.sample(_1420Smplr, _3450._m7);
                float _4503 = fast::max(0.25, _4531.y) * (1.0 - (_4538.x * _328._m16));
                float3 _16565;
                _16565 = float3(0.0);
                for (int _16564 = 0; _16564 < _328._m27; )
                {
                    float3 _4591 = (_328._m29[_16564]._m1.xyz * _328._m29[_16564]._m1.w) * _328._m13;
                    _16565 += (powr(fast::max(mix(float3(dot(_4591, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4591, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_328._m29[_16564]._m0.z, 0.0));
                    _16564++;
                    continue;
                }
                float3 _4526 = (powr(fast::max((powr(float3(2.0) + _901.sample(_901Smplr, _4472, level(6.0)).xyz, float3(2.0)) * float3(_328._m12)) * _4503, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _4493)) + (((_16565 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4503), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _4493));
                float3 _16577;
                float3 _16580;
                if (_328._m23 == 0)
                {
                    int3 _4632 = clamp(int3(floor(((_3450._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                    int _4653 = ((((_4632.z * int(_328._m5._m3.y)) + _4632.y) * int(_328._m5._m3.x)) + _4632.x) * 2;
                    int _4659 = _4653 + 1;
                    float3 _16578;
                    float3 _16581;
                    _16581 = float3(0.0);
                    _16578 = float3(0.0);
                    float3 _17262;
                    float3 _17263;
                    for (int _16566 = 0; _16566 < _1331._m0[_4659]; _16581 = _17263, _16578 = _17262, _16566++)
                    {
                        int _4402 = _1331._m0[_4653] + _16566;
                        do
                        {
                            float3 _4696 = _2936._m1[_1348._m0[_4402]]._m0.xyz - _3450._m0;
                            float _4705 = fast::clamp(1.0 - (length(_4696) / _2936._m1[_1348._m0[_4402]]._m0.w), 0.0, 1.0);
                            if (_4705 <= 0.0)
                            {
                                _17263 = _16581;
                                _17262 = _16578;
                                break;
                            }
                            float3 _4719 = fast::normalize(_328._m2 * float4(_4696, 0.0)).xyz;
                            float _4734 = dot(_4719, _16563);
                            float _17110;
                            if ((((_1003._m7 & 112) != int(0u)) || ((_1003._m7 & 8) != int(0u))) || (_1003._m14 != 0))
                            {
                                _17110 = abs(_4734);
                            }
                            else
                            {
                                _17110 = fast::max(0.0, _4734);
                            }
                            if ((_4705 * _17110) <= 0.0)
                            {
                                _17263 = _16581;
                                _17262 = _16578;
                                break;
                            }
                            float3 _4806 = (_2936._m1[_1348._m0[_4402]]._m1.xyz * _2936._m1[_1348._m0[_4402]]._m1.w) * _328._m13;
                            float3 _4819 = powr(fast::max(mix(float3(dot(_4806, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4806, float3(_328._m14)) * _4705, float3(0.0)), float3(2.2000000476837158203125));
                            float _17168;
                            do
                            {
                                if (_2936._m1[_1348._m0[_4402]]._m2.x < 0.0)
                                {
                                    _17168 = 1.0;
                                    break;
                                }
                                float2 _4882 = float2(int2(_2285.get_width(), _2285.get_height()));
                                float2 _4889 = _2936._m1[_1348._m0[_4402]]._m2 / _4882;
                                float3 _4899 = _3450._m0 - _2936._m1[_1348._m0[_4402]]._m0.xyz;
                                float _4911 = ((_2936._m1[_1348._m0[_4402]]._m0.w * 3.0) * (length(_4899) / _2936._m1[_1348._m0[_4402]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _4933 = (_3450._m0 + ((_3450._m1 * _4911) * (1.0 - fast::max(dot(_3450._m1, fast::normalize(-_4899)), 0.0)))) - _2936._m1[_1348._m0[_4402]]._m0.xyz;
                                float _4939 = length(_4933) / _2936._m1[_1348._m0[_4402]]._m0.w;
                                float3 _5070 = abs(_4933);
                                float _5072 = _5070.x;
                                float _5074 = _5070.y;
                                bool _5075 = _5072 >= _5074;
                                bool _5083;
                                if (_5075)
                                {
                                    _5083 = _5072 >= _5070.z;
                                }
                                else
                                {
                                    _5083 = _5075;
                                }
                                int _17113;
                                if (_5083)
                                {
                                    _17113 = (_4933.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5109 = _5074 >= _5072;
                                    bool _5117;
                                    if (_5109)
                                    {
                                        _5117 = _5074 >= _5070.z;
                                    }
                                    else
                                    {
                                        _5117 = _5109;
                                    }
                                    int _17115;
                                    if (_5117)
                                    {
                                        _17115 = (_4933.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17115 = (_4933.z > 0.0) ? 4 : 5;
                                    }
                                    _17113 = _17115;
                                }
                                float3 _17118;
                                float3 _17123;
                                if (_17113 == 0)
                                {
                                    _17123 = float3(0.0, -1.0, 0.0);
                                    _17118 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17119;
                                    float3 _17124;
                                    if (_17113 == 1)
                                    {
                                        _17124 = float3(0.0, -1.0, 0.0);
                                        _17119 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17120;
                                        float3 _17125;
                                        if (_17113 == 2)
                                        {
                                            _17125 = float3(0.0, 0.0, 1.0);
                                            _17120 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5181 = _17113 == 3;
                                            float3 _17121;
                                            if (_5181)
                                            {
                                                _17121 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17121 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17113 == 4));
                                            }
                                            _17125 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5181));
                                            _17120 = _17121;
                                        }
                                        _17124 = _17125;
                                        _17119 = _17120;
                                    }
                                    _17123 = _17124;
                                    _17118 = _17119;
                                }
                                float2 _4951 = float2(0.5) / _4882;
                                float2 _4954 = _4889 + _4951;
                                float2 _4960 = (_4889 + float2(0.03125)) - _4951;
                                float _4967 = _4705 * fast::clamp(1.0 - (_3460 * 0.00048828125), 0.0, 1.0);
                                int _17128;
                                if (_4967 > 0.300000011920928955078125)
                                {
                                    _17128 = 1;
                                }
                                else
                                {
                                    _17128 = (_4967 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _4980 = max(1, (_328._m18 / _17128));
                                float _17130;
                                _17130 = 0.0;
                                float _5054;
                                for (int _17129 = 0; _17129 < _4980; _17130 = _5054, _17129++)
                                {
                                    float3 _5026 = _4933 + (((_17118 * ((_4089 * _2552[_17129].x) - (_4087 * _2552[_17129].y))) - (_17123 * ((_4087 * _2552[_17129].x) + (_4089 * _2552[_17129].y)))) * _4911);
                                    float3 _5198 = abs(_5026);
                                    float _5200 = _5198.x;
                                    float _5202 = _5198.y;
                                    bool _5203 = _5200 >= _5202;
                                    bool _5211;
                                    if (_5203)
                                    {
                                        _5211 = _5200 >= _5198.z;
                                    }
                                    else
                                    {
                                        _5211 = _5203;
                                    }
                                    float _17131;
                                    float _17136;
                                    float _17141;
                                    int _17146;
                                    if (_5211)
                                    {
                                        bool _5217 = _5026.x > 0.0;
                                        float _17132;
                                        if (_5217)
                                        {
                                            _17132 = -_5026.z;
                                        }
                                        else
                                        {
                                            _17132 = _5026.z;
                                        }
                                        _17146 = _5217 ? 0 : 1;
                                        _17141 = _5200;
                                        _17136 = -_5026.y;
                                        _17131 = _17132;
                                    }
                                    else
                                    {
                                        bool _5237 = _5202 >= _5200;
                                        bool _5245;
                                        if (_5237)
                                        {
                                            _5245 = _5202 >= _5198.z;
                                        }
                                        else
                                        {
                                            _5245 = _5237;
                                        }
                                        float _17133;
                                        float _17138;
                                        float _17143;
                                        int _17148;
                                        if (_5245)
                                        {
                                            bool _5251 = _5026.y > 0.0;
                                            float _17139;
                                            if (_5251)
                                            {
                                                _17139 = _5026.z;
                                            }
                                            else
                                            {
                                                _17139 = -_5026.z;
                                            }
                                            _17148 = _5251 ? 2 : 3;
                                            _17143 = _5202;
                                            _17138 = _17139;
                                            _17133 = _5026.x;
                                        }
                                        else
                                        {
                                            bool _5269 = _5026.z > 0.0;
                                            float _17135;
                                            if (_5269)
                                            {
                                                _17135 = _5026.x;
                                            }
                                            else
                                            {
                                                _17135 = -_5026.x;
                                            }
                                            _17148 = _5269 ? 4 : 5;
                                            _17143 = _5198.z;
                                            _17138 = -_5026.y;
                                            _17133 = _17135;
                                        }
                                        _17146 = _17148;
                                        _17141 = _17143;
                                        _17136 = _17138;
                                        _17131 = _17133;
                                    }
                                    float2 _5294 = (float2(_17131, _17136) / float2(2.0 * _17141)) + float2(0.5);
                                    _5294.y = 1.0 - _5294.y;
                                    float3 _5050 = float3(fast::clamp(_4889 + (_5294 * float2(0.03125)), _4954, _4960), _4939);
                                    float _17151;
                                    do
                                    {
                                        if (_17146 == 0)
                                        {
                                            _17151 = _2285.sample_compare(_2285Smplr, _5050.xy, _4939);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17146 == 1)
                                            {
                                                _17151 = _2296.sample_compare(_2296Smplr, _5050.xy, _4939);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17146 == 2)
                                                {
                                                    _17151 = _2307.sample_compare(_2307Smplr, _5050.xy, _4939);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17146 == 3)
                                                    {
                                                        _17151 = _2318.sample_compare(_2318Smplr, _5050.xy, _4939);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17146 == 4)
                                                        {
                                                            _17151 = _2329.sample_compare(_2329Smplr, _5050.xy, _4939);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17151 = _2336.sample_compare(_2336Smplr, _5050.xy, _4939);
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
                                    _5054 = _17130 + _17151;
                                }
                                _17168 = _17130 / float(_4980);
                                break;
                            } while(false);
                            if (_17168 <= 0.0)
                            {
                                _17263 = _16581;
                                _17262 = _16578;
                                break;
                            }
                            _17263 = _16581 + ((_4819 * _17110) * _17168);
                            _17262 = _16578 + (((_4819 * _17168) * _15030.xyz) * powr(fast::max(0.0, dot(fast::normalize(_4719 + _3455), _16563)), _16562.w));
                            break;
                        } while(false);
                    }
                    _16580 = _16581;
                    _16577 = _16578;
                }
                else
                {
                    _16580 = float3(0.0);
                    _16577 = float3(0.0);
                }
                float3 _16576;
                float3 _16579;
                _16579 = _16580;
                _16576 = _16577;
                spvUnsafeArray<uint4, 4> _4370;
                float3 _17455;
                float3 _17456;
                for (int _16567 = 0; _16567 < _2966._m0; _16579 = _17456, _16576 = _17455, _16567++)
                {
                    _4370[0] = _2973._m0[0u];
                    _4370[1] = _2973._m0[1u];
                    _4370[2] = _2973._m0[2u];
                    _4370[3] = _2973._m0[3u];
                    if ((_4370[_16567 >> 7][(_16567 >> 5) & 3] & (1u << uint(_16567 & 31))) != 0u)
                    {
                        float3 _17082;
                        float3 _17083;
                        do
                        {
                            float3 _5420 = _2966._m1[_16567]._m0.xyz - _3450._m0;
                            float _5429 = fast::clamp(1.0 - (length(_5420) / _2966._m1[_16567]._m0.w), 0.0, 1.0);
                            if (_5429 <= 0.0)
                            {
                                _17083 = _16579;
                                _17082 = _16576;
                                break;
                            }
                            float3 _5443 = fast::normalize(_328._m2 * float4(_5420, 0.0)).xyz;
                            float _5458 = dot(_5443, _16563);
                            float _16930;
                            if ((((_1003._m7 & 112) != int(0u)) || ((_1003._m7 & 8) != int(0u))) || (_1003._m14 != 0))
                            {
                                _16930 = abs(_5458);
                            }
                            else
                            {
                                _16930 = fast::max(0.0, _5458);
                            }
                            if ((_5429 * _16930) <= 0.0)
                            {
                                _17083 = _16579;
                                _17082 = _16576;
                                break;
                            }
                            float3 _5530 = (_2966._m1[_16567]._m1.xyz * _2966._m1[_16567]._m1.w) * _328._m13;
                            float3 _5543 = powr(fast::max(mix(float3(dot(_5530, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5530, float3(_328._m14)) * _5429, float3(0.0)), float3(2.2000000476837158203125));
                            float _16988;
                            do
                            {
                                if (_2966._m1[_16567]._m2.x < 0.0)
                                {
                                    _16988 = 1.0;
                                    break;
                                }
                                float2 _5606 = float2(int2(_2285.get_width(), _2285.get_height()));
                                float2 _5613 = _2966._m1[_16567]._m2 / _5606;
                                float3 _5623 = _3450._m0 - _2966._m1[_16567]._m0.xyz;
                                float _5635 = ((_2966._m1[_16567]._m0.w * 3.0) * (length(_5623) / _2966._m1[_16567]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5657 = (_3450._m0 + ((_3450._m1 * _5635) * (1.0 - fast::max(dot(_3450._m1, fast::normalize(-_5623)), 0.0)))) - _2966._m1[_16567]._m0.xyz;
                                float _5663 = length(_5657) / _2966._m1[_16567]._m0.w;
                                float3 _5794 = abs(_5657);
                                float _5796 = _5794.x;
                                float _5798 = _5794.y;
                                bool _5799 = _5796 >= _5798;
                                bool _5807;
                                if (_5799)
                                {
                                    _5807 = _5796 >= _5794.z;
                                }
                                else
                                {
                                    _5807 = _5799;
                                }
                                int _16933;
                                if (_5807)
                                {
                                    _16933 = (_5657.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5833 = _5798 >= _5796;
                                    bool _5841;
                                    if (_5833)
                                    {
                                        _5841 = _5798 >= _5794.z;
                                    }
                                    else
                                    {
                                        _5841 = _5833;
                                    }
                                    int _16935;
                                    if (_5841)
                                    {
                                        _16935 = (_5657.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _16935 = (_5657.z > 0.0) ? 4 : 5;
                                    }
                                    _16933 = _16935;
                                }
                                float3 _16938;
                                float3 _16943;
                                if (_16933 == 0)
                                {
                                    _16943 = float3(0.0, -1.0, 0.0);
                                    _16938 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _16939;
                                    float3 _16944;
                                    if (_16933 == 1)
                                    {
                                        _16944 = float3(0.0, -1.0, 0.0);
                                        _16939 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _16940;
                                        float3 _16945;
                                        if (_16933 == 2)
                                        {
                                            _16945 = float3(0.0, 0.0, 1.0);
                                            _16940 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5905 = _16933 == 3;
                                            float3 _16941;
                                            if (_5905)
                                            {
                                                _16941 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _16941 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16933 == 4));
                                            }
                                            _16945 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5905));
                                            _16940 = _16941;
                                        }
                                        _16944 = _16945;
                                        _16939 = _16940;
                                    }
                                    _16943 = _16944;
                                    _16938 = _16939;
                                }
                                float2 _5675 = float2(0.5) / _5606;
                                float2 _5678 = _5613 + _5675;
                                float2 _5684 = (_5613 + float2(0.03125)) - _5675;
                                float _5691 = _5429 * fast::clamp(1.0 - (_3460 * 0.00048828125), 0.0, 1.0);
                                int _16948;
                                if (_5691 > 0.300000011920928955078125)
                                {
                                    _16948 = 1;
                                }
                                else
                                {
                                    _16948 = (_5691 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5704 = max(1, (_328._m18 / _16948));
                                float _16950;
                                _16950 = 0.0;
                                float _5778;
                                for (int _16949 = 0; _16949 < _5704; _16950 = _5778, _16949++)
                                {
                                    float3 _5750 = _5657 + (((_16938 * ((_4089 * _2552[_16949].x) - (_4087 * _2552[_16949].y))) - (_16943 * ((_4087 * _2552[_16949].x) + (_4089 * _2552[_16949].y)))) * _5635);
                                    float3 _5922 = abs(_5750);
                                    float _5924 = _5922.x;
                                    float _5926 = _5922.y;
                                    bool _5927 = _5924 >= _5926;
                                    bool _5935;
                                    if (_5927)
                                    {
                                        _5935 = _5924 >= _5922.z;
                                    }
                                    else
                                    {
                                        _5935 = _5927;
                                    }
                                    float _16951;
                                    float _16956;
                                    float _16961;
                                    int _16966;
                                    if (_5935)
                                    {
                                        bool _5941 = _5750.x > 0.0;
                                        float _16952;
                                        if (_5941)
                                        {
                                            _16952 = -_5750.z;
                                        }
                                        else
                                        {
                                            _16952 = _5750.z;
                                        }
                                        _16966 = _5941 ? 0 : 1;
                                        _16961 = _5924;
                                        _16956 = -_5750.y;
                                        _16951 = _16952;
                                    }
                                    else
                                    {
                                        bool _5961 = _5926 >= _5924;
                                        bool _5969;
                                        if (_5961)
                                        {
                                            _5969 = _5926 >= _5922.z;
                                        }
                                        else
                                        {
                                            _5969 = _5961;
                                        }
                                        float _16953;
                                        float _16958;
                                        float _16963;
                                        int _16968;
                                        if (_5969)
                                        {
                                            bool _5975 = _5750.y > 0.0;
                                            float _16959;
                                            if (_5975)
                                            {
                                                _16959 = _5750.z;
                                            }
                                            else
                                            {
                                                _16959 = -_5750.z;
                                            }
                                            _16968 = _5975 ? 2 : 3;
                                            _16963 = _5926;
                                            _16958 = _16959;
                                            _16953 = _5750.x;
                                        }
                                        else
                                        {
                                            bool _5993 = _5750.z > 0.0;
                                            float _16955;
                                            if (_5993)
                                            {
                                                _16955 = _5750.x;
                                            }
                                            else
                                            {
                                                _16955 = -_5750.x;
                                            }
                                            _16968 = _5993 ? 4 : 5;
                                            _16963 = _5922.z;
                                            _16958 = -_5750.y;
                                            _16953 = _16955;
                                        }
                                        _16966 = _16968;
                                        _16961 = _16963;
                                        _16956 = _16958;
                                        _16951 = _16953;
                                    }
                                    float2 _6018 = (float2(_16951, _16956) / float2(2.0 * _16961)) + float2(0.5);
                                    _6018.y = 1.0 - _6018.y;
                                    float3 _5774 = float3(fast::clamp(_5613 + (_6018 * float2(0.03125)), _5678, _5684), _5663);
                                    float _16971;
                                    do
                                    {
                                        if (_16966 == 0)
                                        {
                                            _16971 = _2285.sample_compare(_2285Smplr, _5774.xy, _5663);
                                            break;
                                        }
                                        else
                                        {
                                            if (_16966 == 1)
                                            {
                                                _16971 = _2296.sample_compare(_2296Smplr, _5774.xy, _5663);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16966 == 2)
                                                {
                                                    _16971 = _2307.sample_compare(_2307Smplr, _5774.xy, _5663);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16966 == 3)
                                                    {
                                                        _16971 = _2318.sample_compare(_2318Smplr, _5774.xy, _5663);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16966 == 4)
                                                        {
                                                            _16971 = _2329.sample_compare(_2329Smplr, _5774.xy, _5663);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _16971 = _2336.sample_compare(_2336Smplr, _5774.xy, _5663);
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
                                    _5778 = _16950 + _16971;
                                }
                                _16988 = _16950 / float(_5704);
                                break;
                            } while(false);
                            if (_16988 <= 0.0)
                            {
                                _17083 = _16579;
                                _17082 = _16576;
                                break;
                            }
                            _17083 = _16579 + ((_5543 * _16930) * _16988);
                            _17082 = _16576 + (((_5543 * _16988) * _15030.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5443 + _3455), _16563)), _16562.w));
                            break;
                        } while(false);
                        _17456 = _17083;
                        _17455 = _17082;
                    }
                    else
                    {
                        _17456 = _16579;
                        _17455 = _16576;
                    }
                }
                float3 _16630;
                do
                {
                    float4 _6194 = _1405.sample(_1405Smplr, _3450._m7);
                    float3 _6202 = ((_6194.xyz * 2.0) - float3(1.0)) * _328._m15;
                    float _6120 = length(_6202);
                    if (_6120 == 0.0)
                    {
                        _16630 = _16579;
                        break;
                    }
                    float _6146 = _6120 * ((dot(_3450._m3, fast::normalize(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz) * _6202)) < (-0.25)) ? 0.25 : 1.0);
                    if (_6146 == 0.0)
                    {
                        _16630 = _16579;
                        break;
                    }
                    float3 _6162 = (_3450._m0 * 0.0500000007450580596923828125) + float3(float(_328._m11) * 0.0005000000237487256526947021484375);
                    float3 _6217 = floor(_6162);
                    float3 _6220 = _6162 - _6217;
                    float3 _6228 = (_6220 * _6220) * (float3(3.0) - (_6220 * 2.0));
                    float3 _6302 = fract(_6217 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6311 = _6302 + float3(dot(_6302, _6302.yxz + float3(19.1900005340576171875)));
                    float _6313 = _6311.x;
                    float _6315 = _6311.y;
                    float _6318 = _6311.z;
                    float3 _6345 = fract((_6217 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6354 = _6345 + float3(dot(_6345, _6345.yxz + float3(19.1900005340576171875)));
                    float _6356 = _6354.x;
                    float _6358 = _6354.y;
                    float _6361 = _6354.z;
                    float _6242 = _6228.x;
                    float3 _6388 = fract((_6217 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6397 = _6388 + float3(dot(_6388, _6388.yxz + float3(19.1900005340576171875)));
                    float _6399 = _6397.x;
                    float _6401 = _6397.y;
                    float _6404 = _6397.z;
                    float3 _6431 = fract((_6217 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6440 = _6431 + float3(dot(_6431, _6431.yxz + float3(19.1900005340576171875)));
                    float _6442 = _6440.x;
                    float _6444 = _6440.y;
                    float _6447 = _6440.z;
                    float _6260 = _6228.z;
                    float3 _6474 = fract((_6217 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6483 = _6474 + float3(dot(_6474, _6474.yxz + float3(19.1900005340576171875)));
                    float _6485 = _6483.x;
                    float _6487 = _6483.y;
                    float _6490 = _6483.z;
                    float3 _6517 = fract((_6217 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6526 = _6517 + float3(dot(_6517, _6517.yxz + float3(19.1900005340576171875)));
                    float _6528 = _6526.x;
                    float _6530 = _6526.y;
                    float _6533 = _6526.z;
                    float3 _6560 = fract((_6217 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6569 = _6560 + float3(dot(_6560, _6560.yxz + float3(19.1900005340576171875)));
                    float _6571 = _6569.x;
                    float _6573 = _6569.y;
                    float _6576 = _6569.z;
                    float3 _6603 = fract((_6217 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6612 = _6603 + float3(dot(_6603, _6603.yxz + float3(19.1900005340576171875)));
                    float _6614 = _6612.x;
                    float _6616 = _6612.y;
                    float _6619 = _6612.z;
                    float _6297 = mix(mix(mix(dot(_6220, float3(-1.0) + (fract(float3((_6313 + _6315) * _6318, (_6313 + _6318) * _6315, (_6315 + _6318) * _6313)) * 2.0)), dot(_6220 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_6356 + _6358) * _6361, (_6356 + _6361) * _6358, (_6358 + _6361) * _6356)) * 2.0)), _6242), mix(dot(_6220 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6399 + _6401) * _6404, (_6399 + _6404) * _6401, (_6401 + _6404) * _6399)) * 2.0)), dot(_6220 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6442 + _6444) * _6447, (_6442 + _6447) * _6444, (_6444 + _6447) * _6442)) * 2.0)), _6242), _6260), mix(mix(dot(_6220 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6485 + _6487) * _6490, (_6485 + _6490) * _6487, (_6487 + _6490) * _6485)) * 2.0)), dot(_6220 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6528 + _6530) * _6533, (_6528 + _6533) * _6530, (_6530 + _6533) * _6528)) * 2.0)), _6242), mix(dot(_6220 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6571 + _6573) * _6576, (_6571 + _6576) * _6573, (_6573 + _6576) * _6571)) * 2.0)), dot(_6220 - float3(1.0), float3(-1.0) + (fract(float3((_6614 + _6616) * _6619, (_6614 + _6619) * _6616, (_6616 + _6619) * _6614)) * 2.0)), _6242), _6260), _6228.y);
                    _16630 = _16579 + fast::max(float3(0.0), ((_4526 + _16579) * _6146) * fast::clamp(powr(1.019999980926513671875 - abs(_6297), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _6664 = (_1003._m7 & 112) != int(0u);
                bool _6668 = (_1003._m7 & 8) != int(0u);
                bool _6671 = _1003._m14 != 0;
                float3 _16632;
                float3 _16633;
                _16633 = _16630;
                _16632 = _16576;
                float3 _17469;
                float3 _17470;
                float _17615;
                float _16845;
                for (int _16631 = 0; _16631 < _328._m27; _16845 = _17615, _16633 = _17470, _16632 = _17469, _16631++)
                {
                    float3 _6691 = fast::normalize(_328._m2 * float4(_328._m29[_16631]._m0.xyz, 0.0)).xyz;
                    float _6695 = dot(_6691, _16563);
                    float _16813;
                    if ((_6664 || _6668) || _6671)
                    {
                        _16813 = abs(_6695);
                    }
                    else
                    {
                        _16813 = fast::max(0.0, _6695);
                    }
                    if (_16813 <= 0.0)
                    {
                        _17615 = _16845;
                        _17470 = _16633;
                        _17469 = _16632;
                        continue;
                    }
                    float _16859;
                    if (_328._m29[_16631]._m5 > 0.0)
                    {
                        float _6810 = mix(1.0, _1740.sample(_1740Smplr, (((_3450._m0.xy + (_328._m41.xy * (_328._m41.z - _3450._m0.z))) - _328._m40.xy) * _328._m40.zw), level(0.0)).x, _328._m29[_16631]._m5 * fast::clamp(1.0 - ((_3450._m0.z - _328._m41.z) * _328._m41.w), 0.0, 1.0));
                        if (_6810 <= 0.0)
                        {
                            _17615 = _16845;
                            _17470 = _16633;
                            _17469 = _16632;
                            continue;
                        }
                        _16859 = _6810;
                    }
                    else
                    {
                        _16859 = 1.0;
                    }
                    float _16840;
                    do
                    {
                        if (_328._m29[_16631]._m3 == 0)
                        {
                            _16840 = 1.0;
                            break;
                        }
                        float2 _6862 = float2(1.0) / float2(int3(_1855.get_width(), _1855.get_height(), _1855.get_array_size()).xy);
                        bool _16832;
                        float _16841;
                        int _16816 = 0;
                        for (;;)
                        {
                            if (_16816 < _328._m29[_16631]._m3)
                            {
                                int _6945 = _16816 / 4;
                                int _6947 = spvSMod(_16816, 4);
                                float4 _6963 = _328._m29[_16631]._m7[_16816] * float4(_3450._m0 + (_4472 * _328._m29[_16631]._m2[_6945][_6947]), 1.0);
                                float _6966 = _6963.x * 0.5;
                                float _6967 = _6966 + 0.5;
                                float _6970 = _6963.y * 0.5;
                                float _6971 = 0.5 - _6970;
                                float _6973 = _6963.z;
                                float3 _6974 = float3(_6967, _6971, _6973);
                                float _6990 = _6862.x * 2.0;
                                float _6991 = fast::min(fast::min(_6967, _6971), fast::min(0.5 - _6966, _6970 + 0.5)) - _6990;
                                if ((isunordered(_6991, 0.0) || _6991 < 0.0))
                                {
                                    _16816++;
                                    continue;
                                }
                                float _7039 = float(_328._m29[_16631]._m4 + _16816);
                                int _16817;
                                float _16818;
                                _16818 = 0.0;
                                _16817 = -1;
                                float _16839;
                                for (; _16817 <= 1; _16818 = _16839, _16817++)
                                {
                                    _16839 = _16818;
                                    for (int _16837 = -1; _16837 <= 1; )
                                    {
                                        float4 _7066 = float4(_6974.xy + (float2(float(_16817), float(_16837)) * _6862), _7039, _6973);
                                        _16839 += _1855.sample_compare(_1855Smplr, _7066.xy, uint(rint(_7066.z)), _6973);
                                        _16837++;
                                        continue;
                                    }
                                }
                                float _7080 = _16818 * 0.111111111938953399658203125;
                                int _7011 = _16816 + 1;
                                bool _7017 = _328._m29[_16631]._m6 > 0.0;
                                float _16819;
                                if ((_7011 == _328._m29[_16631]._m3) && _7017)
                                {
                                    _16819 = mix(1.0, _7080, fast::clamp(_6991 / _328._m29[_16631]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16819 = _7080;
                                }
                                float _6887 = _6991 * 10.0;
                                bool _6889 = _6887 < 1.0;
                                bool _6896;
                                if (_6889)
                                {
                                    _6896 = _7011 < _328._m29[_16631]._m3;
                                }
                                else
                                {
                                    _6896 = _6889;
                                }
                                float _16829;
                                if (_6896)
                                {
                                    float4 _7105 = _328._m29[_16631]._m7[_7011] * float4(_3450._m0 + (_4472 * _328._m29[_16631]._m2[_7011 / 4][spvSMod(_7011, 4)]), 1.0);
                                    float _7108 = _7105.x * 0.5;
                                    float _7109 = _7108 + 0.5;
                                    float _7112 = _7105.y * 0.5;
                                    float _7113 = 0.5 - _7112;
                                    float _7115 = _7105.z;
                                    float3 _7116 = float3(_7109, _7113, _7115);
                                    float _7133 = fast::min(fast::min(_7109, _7113), fast::min(0.5 - _7108, _7112 + 0.5)) - _6990;
                                    float _16830;
                                    if (_7133 >= 0.0)
                                    {
                                        float _7181 = float(_328._m29[_16631]._m4 + _7011);
                                        int _16824;
                                        float _16825;
                                        _16825 = 0.0;
                                        _16824 = -1;
                                        float _16836;
                                        for (; _16824 <= 1; _16825 = _16836, _16824++)
                                        {
                                            _16836 = _16825;
                                            for (int _16834 = -1; _16834 <= 1; )
                                            {
                                                float4 _7208 = float4(_7116.xy + (float2(float(_16824), float(_16834)) * _6862), _7181, _7115);
                                                _16836 += _1855.sample_compare(_1855Smplr, _7208.xy, uint(rint(_7208.z)), _7115);
                                                _16834++;
                                                continue;
                                            }
                                        }
                                        float _7222 = _16825 * 0.111111111938953399658203125;
                                        float _16826;
                                        if (((_16816 + 2) == _328._m29[_16631]._m3) && _7017)
                                        {
                                            _16826 = mix(1.0, _7222, fast::clamp(_7133 / _328._m29[_16631]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _16826 = _7222;
                                        }
                                        _16830 = mix(_16826, _16819, _6887);
                                    }
                                    else
                                    {
                                        float _16831;
                                        if (_7017)
                                        {
                                            _16831 = mix(1.0, _16819, _6887);
                                        }
                                        else
                                        {
                                            _16831 = _16819;
                                        }
                                        _16830 = _16831;
                                    }
                                    _16829 = _16830;
                                }
                                else
                                {
                                    _16829 = _16819;
                                }
                                _16841 = _16829;
                                _16832 = true;
                                break;
                            }
                            else
                            {
                                _16841 = _16845;
                                _16832 = false;
                                break;
                            }
                        }
                        if (_16832)
                        {
                            _16840 = _16841;
                            break;
                        }
                        _16840 = 1.0;
                        break;
                    } while(false);
                    float _6737 = _16859 * _16840;
                    if (_6737 <= 0.0)
                    {
                        _17615 = _16840;
                        _17470 = _16633;
                        _17469 = _16632;
                        continue;
                    }
                    float3 _7242 = (_328._m29[_16631]._m1.xyz * _328._m29[_16631]._m1.w) * _328._m13;
                    float3 _7255 = powr(fast::max(mix(float3(dot(_7242, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7242, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _17615 = _16840;
                    _17470 = _16633 + ((_7255 * _16813) * _6737);
                    _17469 = _16632 + (((_7255 * _6737) * _15030.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6691 + _3455), _16563)), _16562.w));
                }
                _16640 = _16632;
                _16635 = _16633;
                _16634 = _4526;
            }
            else
            {
                _16640 = float3(0.0);
                _16635 = float3(0.0);
                _16634 = float3(0.0);
            }
            float3 _16649;
            float3 _16650;
            float3 _16651;
            if (_4075 > 0.0)
            {
                float3 _4113 = float3(_4075);
                bool _7307;
                if (_3470)
                {
                    _7307 = (_1003._m7 & 120) == 0;
                }
                else
                {
                    _7307 = _3470;
                }
                float3 _7310 = fast::normalize(_3450._m1);
                float3 _16637;
                _16637 = float3(0.0);
                float3 _17471;
                for (int _16636 = 0; _16636 < _328._m27; _16637 = _17471, _16636++)
                {
                    float _7323 = dot(_328._m29[_16636]._m0.xyz, _7310);
                    float _16791;
                    if (_7307)
                    {
                        _16791 = fast::max(0.0, _7323);
                    }
                    else
                    {
                        _16791 = abs(_7323);
                    }
                    if (_16791 <= 0.0)
                    {
                        _17471 = _16637;
                        continue;
                    }
                    float _16793;
                    if (_328._m29[_16636]._m5 > 0.0)
                    {
                        _16793 = mix(1.0, _1740.sample(_1740Smplr, (((_3450._m0.xy + (_328._m41.xy * (_328._m41.z - _3450._m0.z))) - _328._m40.xy) * _328._m40.zw), level(0.0)).x, _328._m29[_16636]._m5 * fast::clamp(1.0 - ((_3450._m0.z - _328._m41.z) * _328._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _16793 = 1.0;
                    }
                    float _16806;
                    if (_16793 > 0.0)
                    {
                        float _16796;
                        do
                        {
                            int _7439 = _328._m29[_16636]._m3 - 1;
                            if (_7439 < 0)
                            {
                                _16796 = 1.0;
                                break;
                            }
                            float4 _7520 = _328._m29[_16636]._m7[_7439] * float4(_3450._m0 + (_7310 * _328._m29[_16636]._m2[_7439 / 4][spvSMod(_7439, 4)]), 1.0);
                            float _7523 = _7520.x * 0.5;
                            float _7524 = _7523 + 0.5;
                            float _7527 = _7520.y * 0.5;
                            float _7528 = 0.5 - _7527;
                            float _7530 = _7520.z;
                            float _7548 = fast::min(fast::min(_7524, _7528), fast::min(0.5 - _7523, _7527 + 0.5)) - ((float2(1.0) / float2(int3(_1855.get_width(), _1855.get_height(), _1855.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_7548, 0.0) || _7548 < 0.0))
                            {
                                _16796 = 1.0;
                                break;
                            }
                            float4 _7475 = float4(_7524, _7528, float(_328._m29[_16636]._m4 + _7439), _7530);
                            float _7477 = _1855.sample_compare(_1855Smplr, _7475.xy, uint(rint(_7475.z)), _7530);
                            float _16795;
                            if (_328._m29[_16636]._m6 > 0.0)
                            {
                                _16795 = mix(1.0, _7477, fast::clamp(_7548 / _328._m29[_16636]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _16795 = _7477;
                            }
                            _16796 = _16795;
                            break;
                        } while(false);
                        _16806 = _16793 * _16796;
                    }
                    else
                    {
                        _16806 = _16793;
                    }
                    float3 _7570 = (_328._m29[_16636]._m1.xyz * _328._m29[_16636]._m1.w) * _328._m13;
                    _17471 = _16637 + ((powr(fast::max(mix(float3(dot(_7570, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7570, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _16791) * _16806);
                }
                _16651 = mix(_16634, _3450._m9, _4113);
                _16650 = mix(_16635, _3450._m10 + _16637, _4113);
                _16649 = _16640 * (1.0 - _4075);
            }
            else
            {
                _16651 = _16634;
                _16650 = _16635;
                _16649 = _16640;
            }
            bool _7600;
            float _16699;
            do
            {
                _7600 = _328._m43.x <= 0.0;
                if (_7600)
                {
                    _16699 = 1.0;
                    break;
                }
                float4 _7610 = _328._m42 * float4(_3450._m0, 1.0);
                float _7612 = _7610.w;
                if (_7612 > 0.0)
                {
                    float2 _7629 = float2(((_7610.x / _7612) * 0.5) + 0.5, 0.5 - ((_7610.y / _7612) * 0.5));
                    bool _7632 = all(_7629 >= float2(0.0));
                    bool _7638;
                    if (_7632)
                    {
                        _7638 = all(_7629 <= float2(1.0));
                    }
                    else
                    {
                        _7638 = _7632;
                    }
                    if (_7638)
                    {
                        float4 _7642 = _1488.sample(_1488Smplr, _7629, level(0.0));
                        if (abs(_7642.y - _7612) < ((0.02999999932944774627685546875 * _7612) + 0.0500000007450580596923828125))
                        {
                            _16699 = _7642.x;
                            break;
                        }
                    }
                }
                float _16698;
                if (gl_FragCoord.z >= 0.89999997615814208984375)
                {
                    _16698 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                }
                else
                {
                    _16698 = gl_FragCoord.z;
                }
                float _7688 = (_328._m9.x * _328._m9.y) / ((_16698 * (_328._m9.y - _328._m9.x)) + _328._m9.x);
                float4 _7697 = _1488.sample(_1488Smplr, (gl_FragCoord.xy / float2(_328._m0.zw)), level(0.0));
                if (abs(_7697.y - _7688) < ((0.02999999932944774627685546875 * _7688) + 0.0500000007450580596923828125))
                {
                    _16699 = _7697.x;
                    break;
                }
                _16699 = 1.0;
                break;
            } while(false);
            float4 _3605 = out.m_3444;
            float3 _7734 = powr(fast::max((powr(fast::max(_3605.xyz, float3(0.0)), float3(2.2000000476837158203125)) * (((_16651 * (1.0 - (in.m_3383 * _328._m16))) * _16699) + _16650)) + _16649, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3444.x = _7734.x;
            out.m_3444.y = _7734.y;
            out.m_3444.z = _7734.z;
            float4 _3618 = out.m_3444;
            float _7742 = _328._m6.w * _328._m34;
            float3 _7816 = transpose(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz)) * _328._m2[3].xyz;
            float3 _7817 = -_7816;
            float _7769 = _7817.z;
            float _7773 = fast::min(_7769, _3450._m0.z);
            float _7777 = fast::max(_7769, _3450._m0.z);
            float _7780 = _7777 - _7773;
            float _16780;
            if (_7780 > 1.0)
            {
                _16780 = ((fast::min(_7777, _328._m35) - fast::min(_7773, _328._m35)) + (_328._m37 * (exp((-fast::max(fast::max(_7773, _328._m35) - _328._m35, 0.0)) / _328._m37) - exp((-fast::max(fast::max(_7777, _328._m35) - _328._m35, 0.0)) / _328._m37)))) / _7780;
            }
            else
            {
                _16780 = exp((-fast::max((0.5 * (_7773 + _7777)) - _328._m35, 0.0)) / _328._m37);
            }
            float3 _3631 = mix(_3618.xyz, _328._m6.xyz, float3(_7742 * smoothstep(_328._m7.x, fast::max(_328._m7.y, _328._m7.x + 1.0), _3460 * mix(_16780, 1.0, _328._m36))));
            out.m_3444.x = _3631.x;
            out.m_3444.y = _3631.y;
            out.m_3444.z = _3631.z;
            if (_328._m43.z > 0.0)
            {
                float _16782;
                do
                {
                    if (_7600)
                    {
                        _16782 = 1.0;
                        break;
                    }
                    float4 _7912 = _328._m42 * float4(_3450._m0, 1.0);
                    float _7914 = _7912.w;
                    if (_7914 > 0.0)
                    {
                        float2 _7931 = float2(((_7912.x / _7914) * 0.5) + 0.5, 0.5 - ((_7912.y / _7914) * 0.5));
                        bool _7934 = all(_7931 >= float2(0.0));
                        bool _7940;
                        if (_7934)
                        {
                            _7940 = all(_7931 <= float2(1.0));
                        }
                        else
                        {
                            _7940 = _7934;
                        }
                        if (_7940)
                        {
                            float4 _7944 = _1488.sample(_1488Smplr, _7931, level(0.0));
                            if (abs(_7944.y - _7914) < ((0.02999999932944774627685546875 * _7914) + 0.0500000007450580596923828125))
                            {
                                _16782 = _7944.x;
                                break;
                            }
                        }
                    }
                    float _16781;
                    if (gl_FragCoord.z >= 0.89999997615814208984375)
                    {
                        _16781 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                    }
                    else
                    {
                        _16781 = gl_FragCoord.z;
                    }
                    float _7990 = (_328._m9.x * _328._m9.y) / ((_16781 * (_328._m9.y - _328._m9.x)) + _328._m9.x);
                    float4 _7999 = _1488.sample(_1488Smplr, (gl_FragCoord.xy / float2(_328._m0.zw)), level(0.0));
                    if (abs(_7999.y - _7990) < ((0.02999999932944774627685546875 * _7990) + 0.0500000007450580596923828125))
                    {
                        _16782 = _7999.x;
                        break;
                    }
                    _16782 = 1.0;
                    break;
                } while(false);
                out.m_3444.x = _16782;
                out.m_3444.y = _16782;
                out.m_3444.z = _16782;
            }
            float _16787;
            do
            {
                if (_328._m6.w <= 0.0)
                {
                    _16787 = 0.0;
                    break;
                }
                float _16783;
                do
                {
                    if (_328._m28.y <= 0.0)
                    {
                        _16783 = 0.0;
                        break;
                    }
                    _16783 = smoothstep(_328._m28.x, fast::max(_328._m28.y, _328._m28.x + 1.0), distance(_7817, _3450._m0));
                    break;
                } while(false);
                float _16786;
                do
                {
                    if (_328._m7.w <= 0.0)
                    {
                        _16786 = 0.0;
                        break;
                    }
                    float _16785;
                    _16785 = 0.0;
                    for (int _16784 = 0; _16784 < 16; )
                    {
                        float2 _8114 = mix(_7817.xy, _3450._m0.xy, float2((float(_16784) + 0.5) * 0.0625));
                        float2 _8125 = fast::min(_8114 - _328._m8.xy, _328._m8.zw - _8114);
                        _16785 += (1.0 - smoothstep(0.0, _328._m7.w, fast::min(_8125.x, _8125.y)));
                        _16784++;
                        continue;
                    }
                    _16786 = 1.0 - exp(-(((_16785 * 0.375) * distance(_7817.xy, _3450._m0.xy)) / _328._m7.w));
                    break;
                } while(false);
                _16787 = _328._m6.w * fast::max(_16783, _16786);
                break;
            } while(false);
            if (_16787 > 0.0)
            {
                float4 _3663 = out.m_3444;
                float3 _8165 = fast::normalize(_3450._m0 + _7816);
                float4 _8199 = _901.sample(_901Smplr, float3(-_8165.x, _8165.yz));
                float _8222 = fast::max(dot(_8165, _328._m31.xyz), 0.0);
                float _8226 = 1.0 - abs(_8165.z);
                float _16789;
                do
                {
                    if (_328._m7.z <= 0.0)
                    {
                        _16789 = 0.0;
                        break;
                    }
                    float3 _8281 = fast::normalize(_8165);
                    float _8283 = _8281.z;
                    float _16788;
                    if (_8283 > 0.0)
                    {
                        _16788 = fast::clamp((fast::max(_328._m35 - _7769, 0.0) + (_328._m37 * exp((-fast::max(fast::max(_7769, _328._m35) - _328._m35, 0.0)) / _328._m37))) / (_8283 * _328._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _16788 = 1.0;
                    }
                    _16789 = (_7742 * (1.0 - smoothstep(0.0, _328._m7.z, _8283))) * mix(_16788, 1.0, _328._m36);
                    break;
                } while(false);
                float3 _3671 = mix(_3663.xyz, mix((_8199.xyz * _328._m30.xyz) + (_328._m33.xyz * ((((((_8222 * _8222) * _8222) * _8222) * _8226) * _8226) + (0.5 * powr(_8222, 64.0)))), _328._m6.xyz, float3(fast::max(_16789, _328._m6.w * _328._m30.w))), float3(_16787));
                out.m_3444.x = _3671.x;
                out.m_3444.y = _3671.y;
                out.m_3444.z = _3671.z;
            }
        }
        else
        {
            float4 _15613;
            if ((_1003._m14 & 33554432) == 33554432)
            {
                float3 _8413 = transpose(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz)) * _328._m2[3].xyz;
                float3 _8414 = -_8413;
                float3 _8369 = fast::normalize(_3450._m0 + _8413);
                float3 _8374 = faceforward(fast::normalize(_3450._m1), _8369, _3450._m1);
                float _8379 = fast::clamp(1.0 + dot(_8374, _8369), 0.0, 1.0);
                float3 _8382 = reflect(_8369, _8374);
                float4 _8430 = _901.sample(_901Smplr, float3(-_8382.x, _8382.yz));
                float _8453 = fast::max(dot(_8382, _328._m31.xyz), 0.0);
                float _8457 = 1.0 - abs(_8382.z);
                float _15612;
                do
                {
                    if (_328._m7.z <= 0.0)
                    {
                        _15612 = 0.0;
                        break;
                    }
                    float3 _8512 = fast::normalize(_8382);
                    float _8514 = _8512.z;
                    float _15611;
                    if (_8514 > 0.0)
                    {
                        float _8518 = _8414.z;
                        _15611 = fast::clamp((fast::max(_328._m35 - _8518, 0.0) + (_328._m37 * exp((-fast::max(fast::max(_8518, _328._m35) - _328._m35, 0.0)) / _328._m37))) / (_8514 * _328._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _15611 = 1.0;
                    }
                    _15612 = ((_328._m6.w * _328._m34) * (1.0 - smoothstep(0.0, _328._m7.z, _8514))) * mix(_15611, 1.0, _328._m36);
                    break;
                } while(false);
                float3 _8441 = mix((_8430.xyz * _328._m30.xyz) + (_328._m33.xyz * ((((((_8453 * _8453) * _8453) * _8453) * _8457) * _8457) + (0.5 * powr(_8453, 64.0)))), _328._m6.xyz, float3(fast::max(_15612, _328._m6.w * _328._m30.w)));
                _15613 = float4(_8441, mix(0.07999999821186065673828125, 1.0, (((_8379 * _8379) * _8379) * _8379) * _8379)) * _3450._m8;
            }
            else
            {
                float4 _15610;
                do
                {
                    if ((_1003._m14 & 2048) == 2048)
                    {
                        _15610 = mix(_1118.sample(_1118Smplr, _3450._m6), _1122.sample(_1122Smplr, _3450._m6), float4(_1003._m21));
                        break;
                    }
                    _15610 = _1118.sample(_1118Smplr, _3450._m6);
                    break;
                } while(false);
                _15613 = _15610 * _3450._m8;
            }
            float4 _15616;
            if (_328._m26 == 2)
            {
                float3 _15614;
                do
                {
                    int3 _8676 = clamp(int3(floor(((_3450._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                    int _8703 = (((((_8676.z * int(_328._m5._m3.y)) + _8676.y) * int(_328._m5._m3.x)) + _8676.x) * 2) + 1;
                    if (_1331._m0[_8703] < 3)
                    {
                        _15614 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1331._m0[_8703] < 6)
                        {
                            _15614 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1331._m0[_8703] < 9)
                            {
                                _15614 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _15614 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _8625 = _15614 * (0.5 + dot(_15613.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15305 = _15613;
                _15305.x = _8625.x;
                _15305.y = _8625.y;
                _15305.z = _8625.z;
                _15616 = _15305;
            }
            else
            {
                _15616 = _15613;
            }
            out.m_3444 = _15616;
            if ((_1003._m14 & 65536) == 65536)
            {
                float _8748 = fast::clamp((_3460 - _328._m17) * 0.0078125, 0.0, 1.0);
                float3 _15816;
                float3 _15817;
                float3 _15822;
                if (_8748 < 1.0)
                {
                    float4 _15744;
                    float3 _15745;
                    if ((_1003._m14 & 131072) == 131072)
                    {
                        _15745 = fast::normalize(_3450._m3);
                        _15744 = float4(_15616.xyz, powr(1.0 + _1003._m11, 4.0));
                    }
                    else
                    {
                        float3 _8880 = float3(_3450._m6, 1.0);
                        float3 _8891 = float3(_1003._m9, _1003._m9, 1.0);
                        float3 _8915 = float3(_3450._m6, 2.0);
                        float4 _8916 = _978.sample(_978Smplr, _8915.xy, uint(rint(_8915.z)));
                        float2 _8948;
                        _8948.x = _978.calculate_clamped_lod(_978Smplr, _3450._m6);
                        _8948.y = _978.calculate_unclamped_lod(_978Smplr, _3450._m6);
                        float _8970 = powr(1.0 + (_1003._m11 * _8916.w), 4.0);
                        _15745 = fast::normalize(float3x3(_3450._m4, _3450._m5, _3450._m3) * (((_978.sample(_978Smplr, _8880.xy, uint(rint(_8880.z))).xyz * 2.0) - float3(1.0)) * _8891));
                        _15744 = float4(_8916.xyz * _1003._m10, _8970 * fast::min(1.0 / (1.0 + (_8970 * ((1.0 / fast::clamp(length(((_978.sample(_978Smplr, _8880.xy, uint(rint(_8880.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _8891), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_8970 * ((1.0 / fast::clamp(length(((_978.sample(_978Smplr, _8880.xy, uint(rint(_8880.z)), level(fast::max(1.0, _8948.x))).xyz * 2.0) - float3(1.0)) * _8891), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _9022 = powr(fast::max(_15744.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _15320;
                    _15320.x = _9022.x;
                    _15320.y = _9022.y;
                    _15320.z = _9022.z;
                    float _9030 = fract(sin(dot(_3450._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _8760 = sin(_9030);
                    float _8762 = cos(_9030);
                    float3 _9145 = fast::normalize(_3450._m1);
                    float _9166 = 0.5 * _9145.z;
                    float4 _9204 = _1420.sample(_1420Smplr, _3450._m7);
                    float4 _9211 = _1420.sample(_1420Smplr, _3450._m7);
                    float _9176 = fast::max(0.25, _9204.y) * (1.0 - (_9211.x * _328._m16));
                    float3 _15747;
                    _15747 = float3(0.0);
                    for (int _15746 = 0; _15746 < _328._m27; )
                    {
                        float3 _9264 = (_328._m29[_15746]._m1.xyz * _328._m29[_15746]._m1.w) * _328._m13;
                        _15747 += (powr(fast::max(mix(float3(dot(_9264, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9264, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_328._m29[_15746]._m0.z, 0.0));
                        _15746++;
                        continue;
                    }
                    float3 _9199 = (powr(fast::max((powr(float3(2.0) + _901.sample(_901Smplr, _9145, level(6.0)).xyz, float3(2.0)) * float3(_328._m12)) * _9176, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _9166)) + (((_15747 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_9176), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _9166));
                    float3 _15759;
                    float3 _15762;
                    if (_328._m23 == 0)
                    {
                        int3 _9305 = clamp(int3(floor(((_3450._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                        int _9326 = ((((_9305.z * int(_328._m5._m3.y)) + _9305.y) * int(_328._m5._m3.x)) + _9305.x) * 2;
                        int _9332 = _9326 + 1;
                        float3 _15760;
                        float3 _15763;
                        _15763 = float3(0.0);
                        _15760 = float3(0.0);
                        float3 _16463;
                        float3 _16464;
                        for (int _15748 = 0; _15748 < _1331._m0[_9332]; _15763 = _16464, _15760 = _16463, _15748++)
                        {
                            int _9075 = _1331._m0[_9326] + _15748;
                            do
                            {
                                float3 _9369 = _2936._m1[_1348._m0[_9075]]._m0.xyz - _3450._m0;
                                float _9378 = fast::clamp(1.0 - (length(_9369) / _2936._m1[_1348._m0[_9075]]._m0.w), 0.0, 1.0);
                                if (_9378 <= 0.0)
                                {
                                    _16464 = _15763;
                                    _16463 = _15760;
                                    break;
                                }
                                float3 _9392 = fast::normalize(_328._m2 * float4(_9369, 0.0)).xyz;
                                float _9407 = dot(_9392, _15745);
                                float _16311;
                                if ((((_1003._m7 & 112) != int(0u)) || ((_1003._m7 & 8) != int(0u))) || (_1003._m14 != 0))
                                {
                                    _16311 = abs(_9407);
                                }
                                else
                                {
                                    _16311 = fast::max(0.0, _9407);
                                }
                                if ((_9378 * _16311) <= 0.0)
                                {
                                    _16464 = _15763;
                                    _16463 = _15760;
                                    break;
                                }
                                float3 _9479 = (_2936._m1[_1348._m0[_9075]]._m1.xyz * _2936._m1[_1348._m0[_9075]]._m1.w) * _328._m13;
                                float3 _9492 = powr(fast::max(mix(float3(dot(_9479, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9479, float3(_328._m14)) * _9378, float3(0.0)), float3(2.2000000476837158203125));
                                float _16369;
                                do
                                {
                                    if (_2936._m1[_1348._m0[_9075]]._m2.x < 0.0)
                                    {
                                        _16369 = 1.0;
                                        break;
                                    }
                                    float2 _9555 = float2(int2(_2285.get_width(), _2285.get_height()));
                                    float2 _9562 = _2936._m1[_1348._m0[_9075]]._m2 / _9555;
                                    float3 _9572 = _3450._m0 - _2936._m1[_1348._m0[_9075]]._m0.xyz;
                                    float _9584 = ((_2936._m1[_1348._m0[_9075]]._m0.w * 3.0) * (length(_9572) / _2936._m1[_1348._m0[_9075]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _9606 = (_3450._m0 + ((_3450._m1 * _9584) * (1.0 - fast::max(dot(_3450._m1, fast::normalize(-_9572)), 0.0)))) - _2936._m1[_1348._m0[_9075]]._m0.xyz;
                                    float _9612 = length(_9606) / _2936._m1[_1348._m0[_9075]]._m0.w;
                                    float3 _9743 = abs(_9606);
                                    float _9745 = _9743.x;
                                    float _9747 = _9743.y;
                                    bool _9748 = _9745 >= _9747;
                                    bool _9756;
                                    if (_9748)
                                    {
                                        _9756 = _9745 >= _9743.z;
                                    }
                                    else
                                    {
                                        _9756 = _9748;
                                    }
                                    int _16314;
                                    if (_9756)
                                    {
                                        _16314 = (_9606.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _9782 = _9747 >= _9745;
                                        bool _9790;
                                        if (_9782)
                                        {
                                            _9790 = _9747 >= _9743.z;
                                        }
                                        else
                                        {
                                            _9790 = _9782;
                                        }
                                        int _16316;
                                        if (_9790)
                                        {
                                            _16316 = (_9606.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16316 = (_9606.z > 0.0) ? 4 : 5;
                                        }
                                        _16314 = _16316;
                                    }
                                    float3 _16319;
                                    float3 _16324;
                                    if (_16314 == 0)
                                    {
                                        _16324 = float3(0.0, -1.0, 0.0);
                                        _16319 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16320;
                                        float3 _16325;
                                        if (_16314 == 1)
                                        {
                                            _16325 = float3(0.0, -1.0, 0.0);
                                            _16320 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16321;
                                            float3 _16326;
                                            if (_16314 == 2)
                                            {
                                                _16326 = float3(0.0, 0.0, 1.0);
                                                _16321 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _9854 = _16314 == 3;
                                                float3 _16322;
                                                if (_9854)
                                                {
                                                    _16322 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16322 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16314 == 4));
                                                }
                                                _16326 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_9854));
                                                _16321 = _16322;
                                            }
                                            _16325 = _16326;
                                            _16320 = _16321;
                                        }
                                        _16324 = _16325;
                                        _16319 = _16320;
                                    }
                                    float2 _9624 = float2(0.5) / _9555;
                                    float2 _9627 = _9562 + _9624;
                                    float2 _9633 = (_9562 + float2(0.03125)) - _9624;
                                    float _9640 = _9378 * fast::clamp(1.0 - (_3460 * 0.00048828125), 0.0, 1.0);
                                    int _16329;
                                    if (_9640 > 0.300000011920928955078125)
                                    {
                                        _16329 = 1;
                                    }
                                    else
                                    {
                                        _16329 = (_9640 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _9653 = max(1, (_328._m18 / _16329));
                                    float _16331;
                                    _16331 = 0.0;
                                    float _9727;
                                    for (int _16330 = 0; _16330 < _9653; _16331 = _9727, _16330++)
                                    {
                                        float3 _9699 = _9606 + (((_16319 * ((_8762 * _2552[_16330].x) - (_8760 * _2552[_16330].y))) - (_16324 * ((_8760 * _2552[_16330].x) + (_8762 * _2552[_16330].y)))) * _9584);
                                        float3 _9871 = abs(_9699);
                                        float _9873 = _9871.x;
                                        float _9875 = _9871.y;
                                        bool _9876 = _9873 >= _9875;
                                        bool _9884;
                                        if (_9876)
                                        {
                                            _9884 = _9873 >= _9871.z;
                                        }
                                        else
                                        {
                                            _9884 = _9876;
                                        }
                                        float _16332;
                                        float _16337;
                                        float _16342;
                                        int _16347;
                                        if (_9884)
                                        {
                                            bool _9890 = _9699.x > 0.0;
                                            float _16333;
                                            if (_9890)
                                            {
                                                _16333 = -_9699.z;
                                            }
                                            else
                                            {
                                                _16333 = _9699.z;
                                            }
                                            _16347 = _9890 ? 0 : 1;
                                            _16342 = _9873;
                                            _16337 = -_9699.y;
                                            _16332 = _16333;
                                        }
                                        else
                                        {
                                            bool _9910 = _9875 >= _9873;
                                            bool _9918;
                                            if (_9910)
                                            {
                                                _9918 = _9875 >= _9871.z;
                                            }
                                            else
                                            {
                                                _9918 = _9910;
                                            }
                                            float _16334;
                                            float _16339;
                                            float _16344;
                                            int _16349;
                                            if (_9918)
                                            {
                                                bool _9924 = _9699.y > 0.0;
                                                float _16340;
                                                if (_9924)
                                                {
                                                    _16340 = _9699.z;
                                                }
                                                else
                                                {
                                                    _16340 = -_9699.z;
                                                }
                                                _16349 = _9924 ? 2 : 3;
                                                _16344 = _9875;
                                                _16339 = _16340;
                                                _16334 = _9699.x;
                                            }
                                            else
                                            {
                                                bool _9942 = _9699.z > 0.0;
                                                float _16336;
                                                if (_9942)
                                                {
                                                    _16336 = _9699.x;
                                                }
                                                else
                                                {
                                                    _16336 = -_9699.x;
                                                }
                                                _16349 = _9942 ? 4 : 5;
                                                _16344 = _9871.z;
                                                _16339 = -_9699.y;
                                                _16334 = _16336;
                                            }
                                            _16347 = _16349;
                                            _16342 = _16344;
                                            _16337 = _16339;
                                            _16332 = _16334;
                                        }
                                        float2 _9967 = (float2(_16332, _16337) / float2(2.0 * _16342)) + float2(0.5);
                                        _9967.y = 1.0 - _9967.y;
                                        float3 _9723 = float3(fast::clamp(_9562 + (_9967 * float2(0.03125)), _9627, _9633), _9612);
                                        float _16352;
                                        do
                                        {
                                            if (_16347 == 0)
                                            {
                                                _16352 = _2285.sample_compare(_2285Smplr, _9723.xy, _9612);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16347 == 1)
                                                {
                                                    _16352 = _2296.sample_compare(_2296Smplr, _9723.xy, _9612);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16347 == 2)
                                                    {
                                                        _16352 = _2307.sample_compare(_2307Smplr, _9723.xy, _9612);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16347 == 3)
                                                        {
                                                            _16352 = _2318.sample_compare(_2318Smplr, _9723.xy, _9612);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16347 == 4)
                                                            {
                                                                _16352 = _2329.sample_compare(_2329Smplr, _9723.xy, _9612);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16352 = _2336.sample_compare(_2336Smplr, _9723.xy, _9612);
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
                                        _9727 = _16331 + _16352;
                                    }
                                    _16369 = _16331 / float(_9653);
                                    break;
                                } while(false);
                                if (_16369 <= 0.0)
                                {
                                    _16464 = _15763;
                                    _16463 = _15760;
                                    break;
                                }
                                _16464 = _15763 + ((_9492 * _16311) * _16369);
                                _16463 = _15760 + (((_9492 * _16369) * _15320.xyz) * powr(fast::max(0.0, dot(fast::normalize(_9392 + _3455), _15745)), _15744.w));
                                break;
                            } while(false);
                        }
                        _15762 = _15763;
                        _15759 = _15760;
                    }
                    else
                    {
                        _15762 = float3(0.0);
                        _15759 = float3(0.0);
                    }
                    float3 _15758;
                    float3 _15761;
                    _15761 = _15762;
                    _15758 = _15759;
                    spvUnsafeArray<uint4, 4> _9043;
                    float3 _17291;
                    float3 _17292;
                    for (int _15749 = 0; _15749 < _2966._m0; _15761 = _17292, _15758 = _17291, _15749++)
                    {
                        _9043[0] = _2973._m0[0u];
                        _9043[1] = _2973._m0[1u];
                        _9043[2] = _2973._m0[2u];
                        _9043[3] = _2973._m0[3u];
                        if ((_9043[_15749 >> 7][(_15749 >> 5) & 3] & (1u << uint(_15749 & 31))) != 0u)
                        {
                            float3 _16283;
                            float3 _16284;
                            do
                            {
                                float3 _10093 = _2966._m1[_15749]._m0.xyz - _3450._m0;
                                float _10102 = fast::clamp(1.0 - (length(_10093) / _2966._m1[_15749]._m0.w), 0.0, 1.0);
                                if (_10102 <= 0.0)
                                {
                                    _16284 = _15761;
                                    _16283 = _15758;
                                    break;
                                }
                                float3 _10116 = fast::normalize(_328._m2 * float4(_10093, 0.0)).xyz;
                                float _10131 = dot(_10116, _15745);
                                float _16131;
                                if ((((_1003._m7 & 112) != int(0u)) || ((_1003._m7 & 8) != int(0u))) || (_1003._m14 != 0))
                                {
                                    _16131 = abs(_10131);
                                }
                                else
                                {
                                    _16131 = fast::max(0.0, _10131);
                                }
                                if ((_10102 * _16131) <= 0.0)
                                {
                                    _16284 = _15761;
                                    _16283 = _15758;
                                    break;
                                }
                                float3 _10203 = (_2966._m1[_15749]._m1.xyz * _2966._m1[_15749]._m1.w) * _328._m13;
                                float3 _10216 = powr(fast::max(mix(float3(dot(_10203, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10203, float3(_328._m14)) * _10102, float3(0.0)), float3(2.2000000476837158203125));
                                float _16189;
                                do
                                {
                                    if (_2966._m1[_15749]._m2.x < 0.0)
                                    {
                                        _16189 = 1.0;
                                        break;
                                    }
                                    float2 _10279 = float2(int2(_2285.get_width(), _2285.get_height()));
                                    float2 _10286 = _2966._m1[_15749]._m2 / _10279;
                                    float3 _10296 = _3450._m0 - _2966._m1[_15749]._m0.xyz;
                                    float _10308 = ((_2966._m1[_15749]._m0.w * 3.0) * (length(_10296) / _2966._m1[_15749]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10330 = (_3450._m0 + ((_3450._m1 * _10308) * (1.0 - fast::max(dot(_3450._m1, fast::normalize(-_10296)), 0.0)))) - _2966._m1[_15749]._m0.xyz;
                                    float _10336 = length(_10330) / _2966._m1[_15749]._m0.w;
                                    float3 _10467 = abs(_10330);
                                    float _10469 = _10467.x;
                                    float _10471 = _10467.y;
                                    bool _10472 = _10469 >= _10471;
                                    bool _10480;
                                    if (_10472)
                                    {
                                        _10480 = _10469 >= _10467.z;
                                    }
                                    else
                                    {
                                        _10480 = _10472;
                                    }
                                    int _16134;
                                    if (_10480)
                                    {
                                        _16134 = (_10330.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10506 = _10471 >= _10469;
                                        bool _10514;
                                        if (_10506)
                                        {
                                            _10514 = _10471 >= _10467.z;
                                        }
                                        else
                                        {
                                            _10514 = _10506;
                                        }
                                        int _16136;
                                        if (_10514)
                                        {
                                            _16136 = (_10330.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16136 = (_10330.z > 0.0) ? 4 : 5;
                                        }
                                        _16134 = _16136;
                                    }
                                    float3 _16139;
                                    float3 _16144;
                                    if (_16134 == 0)
                                    {
                                        _16144 = float3(0.0, -1.0, 0.0);
                                        _16139 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16140;
                                        float3 _16145;
                                        if (_16134 == 1)
                                        {
                                            _16145 = float3(0.0, -1.0, 0.0);
                                            _16140 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16141;
                                            float3 _16146;
                                            if (_16134 == 2)
                                            {
                                                _16146 = float3(0.0, 0.0, 1.0);
                                                _16141 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10578 = _16134 == 3;
                                                float3 _16142;
                                                if (_10578)
                                                {
                                                    _16142 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16142 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16134 == 4));
                                                }
                                                _16146 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10578));
                                                _16141 = _16142;
                                            }
                                            _16145 = _16146;
                                            _16140 = _16141;
                                        }
                                        _16144 = _16145;
                                        _16139 = _16140;
                                    }
                                    float2 _10348 = float2(0.5) / _10279;
                                    float2 _10351 = _10286 + _10348;
                                    float2 _10357 = (_10286 + float2(0.03125)) - _10348;
                                    float _10364 = _10102 * fast::clamp(1.0 - (_3460 * 0.00048828125), 0.0, 1.0);
                                    int _16149;
                                    if (_10364 > 0.300000011920928955078125)
                                    {
                                        _16149 = 1;
                                    }
                                    else
                                    {
                                        _16149 = (_10364 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10377 = max(1, (_328._m18 / _16149));
                                    float _16151;
                                    _16151 = 0.0;
                                    float _10451;
                                    for (int _16150 = 0; _16150 < _10377; _16151 = _10451, _16150++)
                                    {
                                        float3 _10423 = _10330 + (((_16139 * ((_8762 * _2552[_16150].x) - (_8760 * _2552[_16150].y))) - (_16144 * ((_8760 * _2552[_16150].x) + (_8762 * _2552[_16150].y)))) * _10308);
                                        float3 _10595 = abs(_10423);
                                        float _10597 = _10595.x;
                                        float _10599 = _10595.y;
                                        bool _10600 = _10597 >= _10599;
                                        bool _10608;
                                        if (_10600)
                                        {
                                            _10608 = _10597 >= _10595.z;
                                        }
                                        else
                                        {
                                            _10608 = _10600;
                                        }
                                        float _16152;
                                        float _16157;
                                        float _16162;
                                        int _16167;
                                        if (_10608)
                                        {
                                            bool _10614 = _10423.x > 0.0;
                                            float _16153;
                                            if (_10614)
                                            {
                                                _16153 = -_10423.z;
                                            }
                                            else
                                            {
                                                _16153 = _10423.z;
                                            }
                                            _16167 = _10614 ? 0 : 1;
                                            _16162 = _10597;
                                            _16157 = -_10423.y;
                                            _16152 = _16153;
                                        }
                                        else
                                        {
                                            bool _10634 = _10599 >= _10597;
                                            bool _10642;
                                            if (_10634)
                                            {
                                                _10642 = _10599 >= _10595.z;
                                            }
                                            else
                                            {
                                                _10642 = _10634;
                                            }
                                            float _16154;
                                            float _16159;
                                            float _16164;
                                            int _16169;
                                            if (_10642)
                                            {
                                                bool _10648 = _10423.y > 0.0;
                                                float _16160;
                                                if (_10648)
                                                {
                                                    _16160 = _10423.z;
                                                }
                                                else
                                                {
                                                    _16160 = -_10423.z;
                                                }
                                                _16169 = _10648 ? 2 : 3;
                                                _16164 = _10599;
                                                _16159 = _16160;
                                                _16154 = _10423.x;
                                            }
                                            else
                                            {
                                                bool _10666 = _10423.z > 0.0;
                                                float _16156;
                                                if (_10666)
                                                {
                                                    _16156 = _10423.x;
                                                }
                                                else
                                                {
                                                    _16156 = -_10423.x;
                                                }
                                                _16169 = _10666 ? 4 : 5;
                                                _16164 = _10595.z;
                                                _16159 = -_10423.y;
                                                _16154 = _16156;
                                            }
                                            _16167 = _16169;
                                            _16162 = _16164;
                                            _16157 = _16159;
                                            _16152 = _16154;
                                        }
                                        float2 _10691 = (float2(_16152, _16157) / float2(2.0 * _16162)) + float2(0.5);
                                        _10691.y = 1.0 - _10691.y;
                                        float3 _10447 = float3(fast::clamp(_10286 + (_10691 * float2(0.03125)), _10351, _10357), _10336);
                                        float _16172;
                                        do
                                        {
                                            if (_16167 == 0)
                                            {
                                                _16172 = _2285.sample_compare(_2285Smplr, _10447.xy, _10336);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16167 == 1)
                                                {
                                                    _16172 = _2296.sample_compare(_2296Smplr, _10447.xy, _10336);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16167 == 2)
                                                    {
                                                        _16172 = _2307.sample_compare(_2307Smplr, _10447.xy, _10336);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16167 == 3)
                                                        {
                                                            _16172 = _2318.sample_compare(_2318Smplr, _10447.xy, _10336);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16167 == 4)
                                                            {
                                                                _16172 = _2329.sample_compare(_2329Smplr, _10447.xy, _10336);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16172 = _2336.sample_compare(_2336Smplr, _10447.xy, _10336);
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
                                        _10451 = _16151 + _16172;
                                    }
                                    _16189 = _16151 / float(_10377);
                                    break;
                                } while(false);
                                if (_16189 <= 0.0)
                                {
                                    _16284 = _15761;
                                    _16283 = _15758;
                                    break;
                                }
                                _16284 = _15761 + ((_10216 * _16131) * _16189);
                                _16283 = _15758 + (((_10216 * _16189) * _15320.xyz) * powr(fast::max(0.0, dot(fast::normalize(_10116 + _3455), _15745)), _15744.w));
                                break;
                            } while(false);
                            _17292 = _16284;
                            _17291 = _16283;
                        }
                        else
                        {
                            _17292 = _15761;
                            _17291 = _15758;
                        }
                    }
                    float3 _15812;
                    do
                    {
                        float4 _10867 = _1405.sample(_1405Smplr, _3450._m7);
                        float3 _10875 = ((_10867.xyz * 2.0) - float3(1.0)) * _328._m15;
                        float _10793 = length(_10875);
                        if (_10793 == 0.0)
                        {
                            _15812 = _15761;
                            break;
                        }
                        float _10819 = _10793 * ((dot(_3450._m3, fast::normalize(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz) * _10875)) < (-0.25)) ? 0.25 : 1.0);
                        if (_10819 == 0.0)
                        {
                            _15812 = _15761;
                            break;
                        }
                        float3 _10835 = (_3450._m0 * 0.0500000007450580596923828125) + float3(float(_328._m11) * 0.0005000000237487256526947021484375);
                        float3 _10890 = floor(_10835);
                        float3 _10893 = _10835 - _10890;
                        float3 _10901 = (_10893 * _10893) * (float3(3.0) - (_10893 * 2.0));
                        float3 _10975 = fract(_10890 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10984 = _10975 + float3(dot(_10975, _10975.yxz + float3(19.1900005340576171875)));
                        float _10986 = _10984.x;
                        float _10988 = _10984.y;
                        float _10991 = _10984.z;
                        float3 _11018 = fract((_10890 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11027 = _11018 + float3(dot(_11018, _11018.yxz + float3(19.1900005340576171875)));
                        float _11029 = _11027.x;
                        float _11031 = _11027.y;
                        float _11034 = _11027.z;
                        float _10915 = _10901.x;
                        float3 _11061 = fract((_10890 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11070 = _11061 + float3(dot(_11061, _11061.yxz + float3(19.1900005340576171875)));
                        float _11072 = _11070.x;
                        float _11074 = _11070.y;
                        float _11077 = _11070.z;
                        float3 _11104 = fract((_10890 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11113 = _11104 + float3(dot(_11104, _11104.yxz + float3(19.1900005340576171875)));
                        float _11115 = _11113.x;
                        float _11117 = _11113.y;
                        float _11120 = _11113.z;
                        float _10933 = _10901.z;
                        float3 _11147 = fract((_10890 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11156 = _11147 + float3(dot(_11147, _11147.yxz + float3(19.1900005340576171875)));
                        float _11158 = _11156.x;
                        float _11160 = _11156.y;
                        float _11163 = _11156.z;
                        float3 _11190 = fract((_10890 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11199 = _11190 + float3(dot(_11190, _11190.yxz + float3(19.1900005340576171875)));
                        float _11201 = _11199.x;
                        float _11203 = _11199.y;
                        float _11206 = _11199.z;
                        float3 _11233 = fract((_10890 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11242 = _11233 + float3(dot(_11233, _11233.yxz + float3(19.1900005340576171875)));
                        float _11244 = _11242.x;
                        float _11246 = _11242.y;
                        float _11249 = _11242.z;
                        float3 _11276 = fract((_10890 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11285 = _11276 + float3(dot(_11276, _11276.yxz + float3(19.1900005340576171875)));
                        float _11287 = _11285.x;
                        float _11289 = _11285.y;
                        float _11292 = _11285.z;
                        float _10970 = mix(mix(mix(dot(_10893, float3(-1.0) + (fract(float3((_10986 + _10988) * _10991, (_10986 + _10991) * _10988, (_10988 + _10991) * _10986)) * 2.0)), dot(_10893 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_11029 + _11031) * _11034, (_11029 + _11034) * _11031, (_11031 + _11034) * _11029)) * 2.0)), _10915), mix(dot(_10893 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11072 + _11074) * _11077, (_11072 + _11077) * _11074, (_11074 + _11077) * _11072)) * 2.0)), dot(_10893 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11115 + _11117) * _11120, (_11115 + _11120) * _11117, (_11117 + _11120) * _11115)) * 2.0)), _10915), _10933), mix(mix(dot(_10893 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11158 + _11160) * _11163, (_11158 + _11163) * _11160, (_11160 + _11163) * _11158)) * 2.0)), dot(_10893 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11201 + _11203) * _11206, (_11201 + _11206) * _11203, (_11203 + _11206) * _11201)) * 2.0)), _10915), mix(dot(_10893 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_11244 + _11246) * _11249, (_11244 + _11249) * _11246, (_11246 + _11249) * _11244)) * 2.0)), dot(_10893 - float3(1.0), float3(-1.0) + (fract(float3((_11287 + _11289) * _11292, (_11287 + _11292) * _11289, (_11289 + _11292) * _11287)) * 2.0)), _10915), _10933), _10901.y);
                        _15812 = _15761 + fast::max(float3(0.0), ((_9199 + _15761) * _10819) * fast::clamp(powr(1.019999980926513671875 - abs(_10970), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _11337 = (_1003._m7 & 112) != int(0u);
                    bool _11341 = (_1003._m7 & 8) != int(0u);
                    bool _11344 = _1003._m14 != 0;
                    float3 _15814;
                    float3 _15815;
                    _15815 = _15812;
                    _15814 = _15758;
                    float3 _17305;
                    float3 _17306;
                    float _17451;
                    float _16044;
                    for (int _15813 = 0; _15813 < _328._m27; _16044 = _17451, _15815 = _17306, _15814 = _17305, _15813++)
                    {
                        float3 _11364 = fast::normalize(_328._m2 * float4(_328._m29[_15813]._m0.xyz, 0.0)).xyz;
                        float _11368 = dot(_11364, _15745);
                        float _16012;
                        if ((_11337 || _11341) || _11344)
                        {
                            _16012 = abs(_11368);
                        }
                        else
                        {
                            _16012 = fast::max(0.0, _11368);
                        }
                        if (_16012 <= 0.0)
                        {
                            _17451 = _16044;
                            _17306 = _15815;
                            _17305 = _15814;
                            continue;
                        }
                        float _16060;
                        if (_328._m29[_15813]._m5 > 0.0)
                        {
                            float _11483 = mix(1.0, _1740.sample(_1740Smplr, (((_3450._m0.xy + (_328._m41.xy * (_328._m41.z - _3450._m0.z))) - _328._m40.xy) * _328._m40.zw), level(0.0)).x, _328._m29[_15813]._m5 * fast::clamp(1.0 - ((_3450._m0.z - _328._m41.z) * _328._m41.w), 0.0, 1.0));
                            if (_11483 <= 0.0)
                            {
                                _17451 = _16044;
                                _17306 = _15815;
                                _17305 = _15814;
                                continue;
                            }
                            _16060 = _11483;
                        }
                        else
                        {
                            _16060 = 1.0;
                        }
                        float _16039;
                        do
                        {
                            if (_328._m29[_15813]._m3 == 0)
                            {
                                _16039 = 1.0;
                                break;
                            }
                            float2 _11535 = float2(1.0) / float2(int3(_1855.get_width(), _1855.get_height(), _1855.get_array_size()).xy);
                            bool _16031;
                            float _16040;
                            int _16015 = 0;
                            for (;;)
                            {
                                if (_16015 < _328._m29[_15813]._m3)
                                {
                                    int _11618 = _16015 / 4;
                                    int _11620 = spvSMod(_16015, 4);
                                    float4 _11636 = _328._m29[_15813]._m7[_16015] * float4(_3450._m0 + (_9145 * _328._m29[_15813]._m2[_11618][_11620]), 1.0);
                                    float _11639 = _11636.x * 0.5;
                                    float _11640 = _11639 + 0.5;
                                    float _11643 = _11636.y * 0.5;
                                    float _11644 = 0.5 - _11643;
                                    float _11646 = _11636.z;
                                    float3 _11647 = float3(_11640, _11644, _11646);
                                    float _11663 = _11535.x * 2.0;
                                    float _11664 = fast::min(fast::min(_11640, _11644), fast::min(0.5 - _11639, _11643 + 0.5)) - _11663;
                                    if ((isunordered(_11664, 0.0) || _11664 < 0.0))
                                    {
                                        _16015++;
                                        continue;
                                    }
                                    float _11712 = float(_328._m29[_15813]._m4 + _16015);
                                    int _16016;
                                    float _16017;
                                    _16017 = 0.0;
                                    _16016 = -1;
                                    float _16038;
                                    for (; _16016 <= 1; _16017 = _16038, _16016++)
                                    {
                                        _16038 = _16017;
                                        for (int _16036 = -1; _16036 <= 1; )
                                        {
                                            float4 _11739 = float4(_11647.xy + (float2(float(_16016), float(_16036)) * _11535), _11712, _11646);
                                            _16038 += _1855.sample_compare(_1855Smplr, _11739.xy, uint(rint(_11739.z)), _11646);
                                            _16036++;
                                            continue;
                                        }
                                    }
                                    float _11753 = _16017 * 0.111111111938953399658203125;
                                    int _11684 = _16015 + 1;
                                    bool _11690 = _328._m29[_15813]._m6 > 0.0;
                                    float _16018;
                                    if ((_11684 == _328._m29[_15813]._m3) && _11690)
                                    {
                                        _16018 = mix(1.0, _11753, fast::clamp(_11664 / _328._m29[_15813]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _16018 = _11753;
                                    }
                                    float _11560 = _11664 * 10.0;
                                    bool _11562 = _11560 < 1.0;
                                    bool _11569;
                                    if (_11562)
                                    {
                                        _11569 = _11684 < _328._m29[_15813]._m3;
                                    }
                                    else
                                    {
                                        _11569 = _11562;
                                    }
                                    float _16028;
                                    if (_11569)
                                    {
                                        float4 _11778 = _328._m29[_15813]._m7[_11684] * float4(_3450._m0 + (_9145 * _328._m29[_15813]._m2[_11684 / 4][spvSMod(_11684, 4)]), 1.0);
                                        float _11781 = _11778.x * 0.5;
                                        float _11782 = _11781 + 0.5;
                                        float _11785 = _11778.y * 0.5;
                                        float _11786 = 0.5 - _11785;
                                        float _11788 = _11778.z;
                                        float3 _11789 = float3(_11782, _11786, _11788);
                                        float _11806 = fast::min(fast::min(_11782, _11786), fast::min(0.5 - _11781, _11785 + 0.5)) - _11663;
                                        float _16029;
                                        if (_11806 >= 0.0)
                                        {
                                            float _11854 = float(_328._m29[_15813]._m4 + _11684);
                                            int _16023;
                                            float _16024;
                                            _16024 = 0.0;
                                            _16023 = -1;
                                            float _16035;
                                            for (; _16023 <= 1; _16024 = _16035, _16023++)
                                            {
                                                _16035 = _16024;
                                                for (int _16033 = -1; _16033 <= 1; )
                                                {
                                                    float4 _11881 = float4(_11789.xy + (float2(float(_16023), float(_16033)) * _11535), _11854, _11788);
                                                    _16035 += _1855.sample_compare(_1855Smplr, _11881.xy, uint(rint(_11881.z)), _11788);
                                                    _16033++;
                                                    continue;
                                                }
                                            }
                                            float _11895 = _16024 * 0.111111111938953399658203125;
                                            float _16025;
                                            if (((_16015 + 2) == _328._m29[_15813]._m3) && _11690)
                                            {
                                                _16025 = mix(1.0, _11895, fast::clamp(_11806 / _328._m29[_15813]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _16025 = _11895;
                                            }
                                            _16029 = mix(_16025, _16018, _11560);
                                        }
                                        else
                                        {
                                            float _16030;
                                            if (_11690)
                                            {
                                                _16030 = mix(1.0, _16018, _11560);
                                            }
                                            else
                                            {
                                                _16030 = _16018;
                                            }
                                            _16029 = _16030;
                                        }
                                        _16028 = _16029;
                                    }
                                    else
                                    {
                                        _16028 = _16018;
                                    }
                                    _16040 = _16028;
                                    _16031 = true;
                                    break;
                                }
                                else
                                {
                                    _16040 = _16044;
                                    _16031 = false;
                                    break;
                                }
                            }
                            if (_16031)
                            {
                                _16039 = _16040;
                                break;
                            }
                            _16039 = 1.0;
                            break;
                        } while(false);
                        float _11410 = _16060 * _16039;
                        if (_11410 <= 0.0)
                        {
                            _17451 = _16039;
                            _17306 = _15815;
                            _17305 = _15814;
                            continue;
                        }
                        float3 _11915 = (_328._m29[_15813]._m1.xyz * _328._m29[_15813]._m1.w) * _328._m13;
                        float3 _11928 = powr(fast::max(mix(float3(dot(_11915, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11915, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        _17451 = _16039;
                        _17306 = _15815 + ((_11928 * _16012) * _11410);
                        _17305 = _15814 + (((_11928 * _11410) * _15320.xyz) * powr(fast::max(0.0, dot(fast::normalize(_11364 + _3455), _15745)), _15744.w));
                    }
                    _15822 = _15814;
                    _15817 = _15815;
                    _15816 = _9199;
                }
                else
                {
                    _15822 = float3(0.0);
                    _15817 = float3(0.0);
                    _15816 = float3(0.0);
                }
                float3 _15831;
                float3 _15832;
                float3 _15833;
                if (_8748 > 0.0)
                {
                    float3 _8786 = float3(_8748);
                    bool _11980;
                    if (_3470)
                    {
                        _11980 = (_1003._m7 & 120) == 0;
                    }
                    else
                    {
                        _11980 = _3470;
                    }
                    float3 _11983 = fast::normalize(_3450._m1);
                    float3 _15819;
                    _15819 = float3(0.0);
                    float3 _17307;
                    for (int _15818 = 0; _15818 < _328._m27; _15819 = _17307, _15818++)
                    {
                        float _11996 = dot(_328._m29[_15818]._m0.xyz, _11983);
                        float _15990;
                        if (_11980)
                        {
                            _15990 = fast::max(0.0, _11996);
                        }
                        else
                        {
                            _15990 = abs(_11996);
                        }
                        if (_15990 <= 0.0)
                        {
                            _17307 = _15819;
                            continue;
                        }
                        float _15992;
                        if (_328._m29[_15818]._m5 > 0.0)
                        {
                            _15992 = mix(1.0, _1740.sample(_1740Smplr, (((_3450._m0.xy + (_328._m41.xy * (_328._m41.z - _3450._m0.z))) - _328._m40.xy) * _328._m40.zw), level(0.0)).x, _328._m29[_15818]._m5 * fast::clamp(1.0 - ((_3450._m0.z - _328._m41.z) * _328._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _15992 = 1.0;
                        }
                        float _16005;
                        if (_15992 > 0.0)
                        {
                            float _15995;
                            do
                            {
                                int _12112 = _328._m29[_15818]._m3 - 1;
                                if (_12112 < 0)
                                {
                                    _15995 = 1.0;
                                    break;
                                }
                                float4 _12193 = _328._m29[_15818]._m7[_12112] * float4(_3450._m0 + (_11983 * _328._m29[_15818]._m2[_12112 / 4][spvSMod(_12112, 4)]), 1.0);
                                float _12196 = _12193.x * 0.5;
                                float _12197 = _12196 + 0.5;
                                float _12200 = _12193.y * 0.5;
                                float _12201 = 0.5 - _12200;
                                float _12203 = _12193.z;
                                float _12221 = fast::min(fast::min(_12197, _12201), fast::min(0.5 - _12196, _12200 + 0.5)) - ((float2(1.0) / float2(int3(_1855.get_width(), _1855.get_height(), _1855.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_12221, 0.0) || _12221 < 0.0))
                                {
                                    _15995 = 1.0;
                                    break;
                                }
                                float4 _12148 = float4(_12197, _12201, float(_328._m29[_15818]._m4 + _12112), _12203);
                                float _12150 = _1855.sample_compare(_1855Smplr, _12148.xy, uint(rint(_12148.z)), _12203);
                                float _15994;
                                if (_328._m29[_15818]._m6 > 0.0)
                                {
                                    _15994 = mix(1.0, _12150, fast::clamp(_12221 / _328._m29[_15818]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _15994 = _12150;
                                }
                                _15995 = _15994;
                                break;
                            } while(false);
                            _16005 = _15992 * _15995;
                        }
                        else
                        {
                            _16005 = _15992;
                        }
                        float3 _12243 = (_328._m29[_15818]._m1.xyz * _328._m29[_15818]._m1.w) * _328._m13;
                        _17307 = _15819 + ((powr(fast::max(mix(float3(dot(_12243, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12243, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _15990) * _16005);
                    }
                    _15833 = mix(_15816, _3450._m9, _8786);
                    _15832 = mix(_15817, _3450._m10 + _15819, _8786);
                    _15831 = _15822 * (1.0 - _8748);
                }
                else
                {
                    _15833 = _15816;
                    _15832 = _15817;
                    _15831 = _15822;
                }
                float _15881;
                do
                {
                    if (_328._m43.x <= 0.0)
                    {
                        _15881 = 1.0;
                        break;
                    }
                    float4 _12283 = _328._m42 * float4(_3450._m0, 1.0);
                    float _12285 = _12283.w;
                    if (_12285 > 0.0)
                    {
                        float2 _12302 = float2(((_12283.x / _12285) * 0.5) + 0.5, 0.5 - ((_12283.y / _12285) * 0.5));
                        bool _12305 = all(_12302 >= float2(0.0));
                        bool _12311;
                        if (_12305)
                        {
                            _12311 = all(_12302 <= float2(1.0));
                        }
                        else
                        {
                            _12311 = _12305;
                        }
                        if (_12311)
                        {
                            float4 _12315 = _1488.sample(_1488Smplr, _12302, level(0.0));
                            if (abs(_12315.y - _12285) < ((0.02999999932944774627685546875 * _12285) + 0.0500000007450580596923828125))
                            {
                                _15881 = _12315.x;
                                break;
                            }
                        }
                    }
                    float _15880;
                    if (gl_FragCoord.z >= 0.89999997615814208984375)
                    {
                        _15880 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                    }
                    else
                    {
                        _15880 = gl_FragCoord.z;
                    }
                    float _12361 = (_328._m9.x * _328._m9.y) / ((_15880 * (_328._m9.y - _328._m9.x)) + _328._m9.x);
                    float4 _12370 = _1488.sample(_1488Smplr, (gl_FragCoord.xy / float2(_328._m0.zw)), level(0.0));
                    if (abs(_12370.y - _12361) < ((0.02999999932944774627685546875 * _12361) + 0.0500000007450580596923828125))
                    {
                        _15881 = _12370.x;
                        break;
                    }
                    _15881 = 1.0;
                    break;
                } while(false);
                float4 _3757 = out.m_3444;
                float3 _12407 = powr(fast::max((powr(fast::max(_3757.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), ((_15833 * (1.0 - (in.m_3383 * _328._m16))) * _15881) + _15832, float3(_1003._m19))) + (_15831 * _1003._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3444.x = _12407.x;
                out.m_3444.y = _12407.y;
                out.m_3444.z = _12407.z;
            }
            if ((_1003._m14 & 262144) == 262144)
            {
                float4 _3783 = out.m_3444;
                float3 _3785 = _3783.xyz + (_15616.xyz * _1003._m20);
                out.m_3444.x = _3785.x;
                out.m_3444.y = _3785.y;
                out.m_3444.z = _3785.z;
            }
            float4 _3793 = out.m_3444;
            float4 _15988;
            do
            {
                float _12540 = _328._m6.w * _328._m34;
                float3 _12614 = transpose(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz)) * _328._m2[3].xyz;
                float3 _12615 = -_12614;
                float _12567 = _12615.z;
                float _12571 = fast::min(_12567, _3450._m0.z);
                float _12575 = fast::max(_12567, _3450._m0.z);
                float _12578 = _12575 - _12571;
                float _15965;
                if (_12578 > 1.0)
                {
                    _15965 = ((fast::min(_12575, _328._m35) - fast::min(_12571, _328._m35)) + (_328._m37 * (exp((-fast::max(fast::max(_12571, _328._m35) - _328._m35, 0.0)) / _328._m37) - exp((-fast::max(fast::max(_12575, _328._m35) - _328._m35, 0.0)) / _328._m37)))) / _12578;
                }
                else
                {
                    _15965 = exp((-fast::max((0.5 * (_12571 + _12575)) - _328._m35, 0.0)) / _328._m37);
                }
                float _12554 = _12540 * smoothstep(_328._m7.x, fast::max(_328._m7.y, _328._m7.x + 1.0), _3460 * mix(_15965, 1.0, _328._m36));
                float _15970;
                do
                {
                    if (_328._m6.w <= 0.0)
                    {
                        _15970 = 0.0;
                        break;
                    }
                    float _15966;
                    do
                    {
                        if (_328._m28.y <= 0.0)
                        {
                            _15966 = 0.0;
                            break;
                        }
                        _15966 = smoothstep(_328._m28.x, fast::max(_328._m28.y, _328._m28.x + 1.0), distance(_12615, _3450._m0));
                        break;
                    } while(false);
                    float _15969;
                    do
                    {
                        if (_328._m7.w <= 0.0)
                        {
                            _15969 = 0.0;
                            break;
                        }
                        float _15968;
                        _15968 = 0.0;
                        for (int _15967 = 0; _15967 < 16; )
                        {
                            float2 _12782 = mix(_12615.xy, _3450._m0.xy, float2((float(_15967) + 0.5) * 0.0625));
                            float2 _12793 = fast::min(_12782 - _328._m8.xy, _328._m8.zw - _12782);
                            _15968 += (1.0 - smoothstep(0.0, _328._m7.w, fast::min(_12793.x, _12793.y)));
                            _15967++;
                            continue;
                        }
                        _15969 = 1.0 - exp(-(((_15968 * 0.375) * distance(_12615.xy, _3450._m0.xy)) / _328._m7.w));
                        break;
                    } while(false);
                    _15970 = _328._m6.w * fast::max(_15966, _15969);
                    break;
                } while(false);
                float _15977;
                if ((_1003._m14 & 16777216) == 16777216)
                {
                    _15977 = 1.0 - smoothstep(_1003._m24, _1003._m25, _3460);
                }
                else
                {
                    _15977 = 1.0;
                }
                if ((_1003._m14 & 67108864) == 67108864)
                {
                    float3 _12449 = mix(_3793.xyz, _328._m6.xyz, float3(_12554));
                    float4 _15567;
                    _15567.x = _12449.x;
                    _15567.y = _12449.y;
                    _15567.z = _12449.z;
                    float3 _12833 = fast::normalize(_3450._m0 + _12614);
                    float4 _12867 = _901.sample(_901Smplr, float3(-_12833.x, _12833.yz));
                    float _12890 = fast::max(dot(_12833, _328._m31.xyz), 0.0);
                    float _12894 = 1.0 - abs(_12833.z);
                    float _15983;
                    do
                    {
                        if (_328._m7.z <= 0.0)
                        {
                            _15983 = 0.0;
                            break;
                        }
                        float3 _12949 = fast::normalize(_12833);
                        float _12951 = _12949.z;
                        float _15982;
                        if (_12951 > 0.0)
                        {
                            _15982 = fast::clamp((fast::max(_328._m35 - _12567, 0.0) + (_328._m37 * exp((-fast::max(fast::max(_12567, _328._m35) - _328._m35, 0.0)) / _328._m37))) / (_12951 * _328._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15982 = 1.0;
                        }
                        _15983 = (_12540 * (1.0 - smoothstep(0.0, _328._m7.z, _12951))) * mix(_15982, 1.0, _328._m36);
                        break;
                    } while(false);
                    _15988 = float4(mix(_15567.xyz, mix((_12867.xyz * _328._m30.xyz) + (_328._m33.xyz * ((((((_12890 * _12890) * _12890) * _12890) * _12894) * _12894) + (0.5 * powr(_12890, 64.0)))), _328._m6.xyz, float3(fast::max(_15983, _328._m6.w * _328._m30.w))), float3(_15970)), _3793.w * _15977);
                    break;
                }
                float4 _15989;
                if (_1003._m26 < 0.0)
                {
                    if (_15977 < 0.5)
                    {
                        discard_fragment();
                    }
                    float3 _12490 = mix(_3793.xyz, _328._m6.xyz, float3(_12554));
                    float4 _15589 = _3793;
                    _15589.x = _12490.x;
                    _15589.y = _12490.y;
                    _15589.z = _12490.z;
                    float3 _13034 = fast::normalize(_3450._m0 + _12614);
                    float4 _13068 = _901.sample(_901Smplr, float3(-_13034.x, _13034.yz));
                    float _13091 = fast::max(dot(_13034, _328._m31.xyz), 0.0);
                    float _13095 = 1.0 - abs(_13034.z);
                    float _15979;
                    do
                    {
                        if (_328._m7.z <= 0.0)
                        {
                            _15979 = 0.0;
                            break;
                        }
                        float3 _13150 = fast::normalize(_13034);
                        float _13152 = _13150.z;
                        float _15978;
                        if (_13152 > 0.0)
                        {
                            _15978 = fast::clamp((fast::max(_328._m35 - _12567, 0.0) + (_328._m37 * exp((-fast::max(fast::max(_12567, _328._m35) - _328._m35, 0.0)) / _328._m37))) / (_13152 * _328._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15978 = 1.0;
                        }
                        _15979 = (_12540 * (1.0 - smoothstep(0.0, _328._m7.z, _13152))) * mix(_15978, 1.0, _328._m36);
                        break;
                    } while(false);
                    float3 _12503 = mix(_15589.xyz, mix((_13068.xyz * _328._m30.xyz) + (_328._m33.xyz * ((((((_13091 * _13091) * _13091) * _13091) * _13095) * _13095) + (0.5 * powr(_13091, 64.0)))), _328._m6.xyz, float3(fast::max(_15979, _328._m6.w * _328._m30.w))), float3(_15970));
                    float4 _15602 = _15589;
                    _15602.x = _12503.x;
                    _15602.y = _12503.y;
                    _15602.z = _12503.z;
                    _15989 = _15602;
                }
                else
                {
                    _15989 = mix(float4(_1003._m26, _1003._m26, _1003._m26, _1003._m27), _3793, float4(((1.0 - _12554) * (1.0 - _15970)) * _15977));
                }
                _15988 = _15989;
                break;
            } while(false);
            out.m_3444 = _15988;
        }
        if (_328._m26 == 1)
        {
            float3 _16790;
            do
            {
                int3 _13279 = clamp(int3(floor(((_3450._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                int _13306 = (((((_13279.z * int(_328._m5._m3.y)) + _13279.y) * int(_328._m5._m3.x)) + _13279.x) * 2) + 1;
                if (_1331._m0[_13306] < 3)
                {
                    _16790 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1331._m0[_13306] < 6)
                    {
                        _16790 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1331._m0[_13306] < 9)
                        {
                            _16790 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _16790 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3444.x = _16790.x;
            out.m_3444.y = _16790.y;
            out.m_3444.z = _16790.z;
        }
        break;
    } while(false);
    return out;
}

