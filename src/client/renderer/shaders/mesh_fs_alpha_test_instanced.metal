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

constant float _15628 = {};
constant float4 _17717 = {};

constant spvUnsafeArray<float2, 16> _2552 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3441 [[color(0)]];
    float m_3402 [[color(1)]];
};

struct main0_in
{
    float3 m_3447_m0 [[user(locn0)]];
    float3 m_3447_m1 [[user(locn1)]];
    float3 m_3447_m2 [[user(locn2)]];
    float3 m_3447_m3 [[user(locn3)]];
    float3 m_3447_m4 [[user(locn4)]];
    float3 m_3447_m5 [[user(locn5)]];
    float2 m_3447_m6 [[user(locn6)]];
    float3 m_3447_m7 [[user(locn7)]];
    float4 m_3447_m8 [[user(locn8)]];
    float3 m_3447_m9 [[user(locn9)]];
    float3 m_3447_m10 [[user(locn10)]];
    float m_3447_m11 [[user(locn11)]];
    float m_3405 [[user(locn12), flat]];
    float m_3383 [[user(locn13)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _326& _328 [[buffer(0)]], constant _2971& _2973 [[buffer(1)]], constant _1001& _1003 [[buffer(2)]], const device _2934& _2936 [[buffer(3)]], const device _2964& _2966 [[buffer(4)]], const device _1329& _1331 [[buffer(5)]], const device _1346& _1348 [[buffer(6)]], texture2d_array<float> _978 [[texture(0)]], depth2d<float> _2285 [[texture(1)]], depth2d<float> _2296 [[texture(2)]], depth2d<float> _2307 [[texture(3)]], depth2d<float> _2318 [[texture(4)]], depth2d<float> _2329 [[texture(5)]], depth2d<float> _2336 [[texture(6)]], texture3d<float> _1405 [[texture(7)]], texture3d<float> _1420 [[texture(8)]], texturecube<float> _901 [[texture(9)]], texture2d<float> _1118 [[texture(10)]], texture2d<float> _1122 [[texture(11)]], depth2d_array<float> _1855 [[texture(12)]], texture2d<float> _1740 [[texture(13)]], texture2d<float> _1488 [[texture(14)]], sampler _978Smplr [[sampler(0)]], sampler _2285Smplr [[sampler(1)]], sampler _2296Smplr [[sampler(2)]], sampler _2307Smplr [[sampler(3)]], sampler _2318Smplr [[sampler(4)]], sampler _2329Smplr [[sampler(5)]], sampler _2336Smplr [[sampler(6)]], sampler _1405Smplr [[sampler(7)]], sampler _1420Smplr [[sampler(8)]], sampler _901Smplr [[sampler(9)]], sampler _1118Smplr [[sampler(10)]], sampler _1122Smplr [[sampler(11)]], sampler _1855Smplr [[sampler(12)]], sampler _1740Smplr [[sampler(13)]], sampler _1488Smplr [[sampler(14)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _257 _3447 = {};
    _3447._m0 = in.m_3447_m0;
    _3447._m1 = in.m_3447_m1;
    _3447._m2 = in.m_3447_m2;
    _3447._m3 = in.m_3447_m3;
    _3447._m4 = in.m_3447_m4;
    _3447._m5 = in.m_3447_m5;
    _3447._m6 = in.m_3447_m6;
    _3447._m7 = in.m_3447_m7;
    _3447._m8 = in.m_3447_m8;
    _3447._m9 = in.m_3447_m9;
    _3447._m10 = in.m_3447_m10;
    _3447._m11 = in.m_3447_m11;
    do
    {
        out.m_3402 = gl_FragCoord.z;
        bool _3407 = in.m_3405 > 0.0;
        bool _3416;
        if (_3407)
        {
            _3416 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) < in.m_3405;
        }
        else
        {
            _3416 = _3407;
        }
        if (_3416)
        {
            discard_fragment();
        }
        bool _3421 = in.m_3405 < 0.0;
        bool _3431;
        if (_3421)
        {
            _3431 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) >= (1.0 + in.m_3405);
        }
        else
        {
            _3431 = _3421;
        }
        if (_3431)
        {
            discard_fragment();
        }
        if (_328._m25 != 0)
        {
            out.m_3441 = float4(1.0);
            break;
        }
        float3 _3452 = fast::normalize(-_3447._m2);
        float _3457 = length(_3447._m2);
        bool _3467 = _1003._m14 == 0;
        if (_3467)
        {
            float3 _3919 = float3(_3447._m6, 0.0);
            float4 _3920 = _978.sample(_978Smplr, _3919.xy, uint(rint(_3919.z)));
            if ((_1003._m7 & 1024) == 1024)
            {
                if (_3920.w < _1003._m8)
                {
                    discard_fragment();
                }
            }
            float4 _16488;
            do
            {
                if (int3(_978.get_width(), _978.get_height(), _978.get_array_size()).z < 4)
                {
                    _16488 = float4(0.0);
                    break;
                }
                float3 _3937 = float3(_3447._m6, 3.0);
                _16488 = _978.sample(_978Smplr, _3937.xy, uint(rint(_3937.z)));
                break;
            } while(false);
            float3 _3502 = _3920.xyz * (1.0 - _16488.w);
            _3920.x = _3502.x;
            _3920.y = _3502.y;
            _3920.z = _3502.z;
            float3 _3521 = _3920.xyz + ((_1003._m33[0] * _16488.x).xyz * _16488.w);
            float4 _14987 = _3920;
            _14987.x = _3521.x;
            _14987.y = _3521.y;
            _14987.z = _3521.z;
            float3 _3540 = _14987.xyz + ((_1003._m33[1] * _16488.y).xyz * _16488.w);
            float4 _14995 = _14987;
            _14995.x = _3540.x;
            _14995.y = _3540.y;
            _14995.z = _3540.z;
            float3 _3559 = _14995.xyz + ((_1003._m33[2] * _16488.z).xyz * _16488.w);
            float4 _15003 = _14995;
            _15003.x = _3559.x;
            _15003.y = _3559.y;
            _15003.z = _3559.z;
            float4 _16493;
            if (_328._m26 == 2)
            {
                float3 _16491;
                do
                {
                    int3 _4000 = clamp(int3(floor(((_3447._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                    int _4027 = (((((_4000.z * int(_328._m5._m3.y)) + _4000.y) * int(_328._m5._m3.x)) + _4000.x) * 2) + 1;
                    if (_1331._m0[_4027] < 3)
                    {
                        _16491 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1331._m0[_4027] < 6)
                        {
                            _16491 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1331._m0[_4027] < 9)
                            {
                                _16491 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _16491 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _3949 = _16491 * (0.5 + dot(_15003.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15012 = _15003;
                _15012.x = _3949.x;
                _15012.y = _3949.y;
                _15012.z = _3949.z;
                _16493 = _15012;
            }
            else
            {
                _16493 = _15003;
            }
            out.m_3441 = _16493 * _3447._m8;
            float _4072 = fast::clamp((_3457 - _328._m17) * 0.0078125, 0.0, 1.0);
            float3 _16631;
            float3 _16632;
            float3 _16637;
            if (_4072 < 1.0)
            {
                float4 _16559;
                float3 _16560;
                if ((_1003._m14 & 131072) == 131072)
                {
                    _16560 = fast::normalize(_3447._m3);
                    _16559 = float4(_16493.xyz, powr(1.0 + _1003._m11, 4.0));
                }
                else
                {
                    float3 _4204 = float3(_3447._m6, 1.0);
                    float3 _4215 = float3(_1003._m9, _1003._m9, 1.0);
                    float3 _4239 = float3(_3447._m6, 2.0);
                    float4 _4240 = _978.sample(_978Smplr, _4239.xy, uint(rint(_4239.z)));
                    float2 _4272;
                    _4272.x = _978.calculate_clamped_lod(_978Smplr, _3447._m6);
                    _4272.y = _978.calculate_unclamped_lod(_978Smplr, _3447._m6);
                    float _4294 = powr(1.0 + (_1003._m11 * _4240.w), 4.0);
                    _16560 = fast::normalize(float3x3(_3447._m4, _3447._m5, _3447._m3) * (((_978.sample(_978Smplr, _4204.xy, uint(rint(_4204.z))).xyz * 2.0) - float3(1.0)) * _4215));
                    _16559 = float4(_4240.xyz * _1003._m10, _4294 * fast::min(1.0 / (1.0 + (_4294 * ((1.0 / fast::clamp(length(((_978.sample(_978Smplr, _4204.xy, uint(rint(_4204.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _4215), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_4294 * ((1.0 / fast::clamp(length(((_978.sample(_978Smplr, _4204.xy, uint(rint(_4204.z)), level(fast::max(1.0, _4272.x))).xyz * 2.0) - float3(1.0)) * _4215), 0.0, 1.0)) - 1.0)))));
                }
                float3 _4346 = powr(fast::max(_16559.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _15027;
                _15027.x = _4346.x;
                _15027.y = _4346.y;
                _15027.z = _4346.z;
                float _4354 = fract(sin(dot(_3447._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _4084 = sin(_4354);
                float _4086 = cos(_4354);
                float3 _4469 = fast::normalize(_3447._m1);
                float _4490 = 0.5 * _4469.z;
                float4 _4528 = _1420.sample(_1420Smplr, _3447._m7);
                float4 _4535 = _1420.sample(_1420Smplr, _3447._m7);
                float _4500 = fast::max(0.25, _4528.y) * (1.0 - (_4535.x * _328._m16));
                float3 _16562;
                _16562 = float3(0.0);
                for (int _16561 = 0; _16561 < _328._m27; )
                {
                    float3 _4588 = (_328._m29[_16561]._m1.xyz * _328._m29[_16561]._m1.w) * _328._m13;
                    _16562 += (powr(fast::max(mix(float3(dot(_4588, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4588, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_328._m29[_16561]._m0.z, 0.0));
                    _16561++;
                    continue;
                }
                float3 _4523 = (powr(fast::max((powr(float3(2.0) + _901.sample(_901Smplr, _4469, level(6.0)).xyz, float3(2.0)) * float3(_328._m12)) * _4500, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _4490)) + (((_16562 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4500), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _4490));
                float3 _16574;
                float3 _16577;
                if (_328._m23 == 0)
                {
                    int3 _4629 = clamp(int3(floor(((_3447._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                    int _4650 = ((((_4629.z * int(_328._m5._m3.y)) + _4629.y) * int(_328._m5._m3.x)) + _4629.x) * 2;
                    int _4656 = _4650 + 1;
                    float3 _16575;
                    float3 _16578;
                    _16578 = float3(0.0);
                    _16575 = float3(0.0);
                    float3 _17259;
                    float3 _17260;
                    for (int _16563 = 0; _16563 < _1331._m0[_4656]; _16578 = _17260, _16575 = _17259, _16563++)
                    {
                        int _4399 = _1331._m0[_4650] + _16563;
                        do
                        {
                            float3 _4693 = _2936._m1[_1348._m0[_4399]]._m0.xyz - _3447._m0;
                            float _4702 = fast::clamp(1.0 - (length(_4693) / _2936._m1[_1348._m0[_4399]]._m0.w), 0.0, 1.0);
                            if (_4702 <= 0.0)
                            {
                                _17260 = _16578;
                                _17259 = _16575;
                                break;
                            }
                            float3 _4716 = fast::normalize(_328._m2 * float4(_4693, 0.0)).xyz;
                            float _4731 = dot(_4716, _16560);
                            float _17107;
                            if ((((_1003._m7 & 112) != int(0u)) || ((_1003._m7 & 8) != int(0u))) || (_1003._m14 != 0))
                            {
                                _17107 = abs(_4731);
                            }
                            else
                            {
                                _17107 = fast::max(0.0, _4731);
                            }
                            if ((_4702 * _17107) <= 0.0)
                            {
                                _17260 = _16578;
                                _17259 = _16575;
                                break;
                            }
                            float3 _4803 = (_2936._m1[_1348._m0[_4399]]._m1.xyz * _2936._m1[_1348._m0[_4399]]._m1.w) * _328._m13;
                            float3 _4816 = powr(fast::max(mix(float3(dot(_4803, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4803, float3(_328._m14)) * _4702, float3(0.0)), float3(2.2000000476837158203125));
                            float _17165;
                            do
                            {
                                if (_2936._m1[_1348._m0[_4399]]._m2.x < 0.0)
                                {
                                    _17165 = 1.0;
                                    break;
                                }
                                float2 _4879 = float2(int2(_2285.get_width(), _2285.get_height()));
                                float2 _4886 = _2936._m1[_1348._m0[_4399]]._m2 / _4879;
                                float3 _4896 = _3447._m0 - _2936._m1[_1348._m0[_4399]]._m0.xyz;
                                float _4908 = ((_2936._m1[_1348._m0[_4399]]._m0.w * 3.0) * (length(_4896) / _2936._m1[_1348._m0[_4399]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _4930 = (_3447._m0 + ((_3447._m1 * _4908) * (1.0 - fast::max(dot(_3447._m1, fast::normalize(-_4896)), 0.0)))) - _2936._m1[_1348._m0[_4399]]._m0.xyz;
                                float _4936 = length(_4930) / _2936._m1[_1348._m0[_4399]]._m0.w;
                                float3 _5067 = abs(_4930);
                                float _5069 = _5067.x;
                                float _5071 = _5067.y;
                                bool _5072 = _5069 >= _5071;
                                bool _5080;
                                if (_5072)
                                {
                                    _5080 = _5069 >= _5067.z;
                                }
                                else
                                {
                                    _5080 = _5072;
                                }
                                int _17110;
                                if (_5080)
                                {
                                    _17110 = (_4930.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5106 = _5071 >= _5069;
                                    bool _5114;
                                    if (_5106)
                                    {
                                        _5114 = _5071 >= _5067.z;
                                    }
                                    else
                                    {
                                        _5114 = _5106;
                                    }
                                    int _17112;
                                    if (_5114)
                                    {
                                        _17112 = (_4930.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17112 = (_4930.z > 0.0) ? 4 : 5;
                                    }
                                    _17110 = _17112;
                                }
                                float3 _17115;
                                float3 _17120;
                                if (_17110 == 0)
                                {
                                    _17120 = float3(0.0, -1.0, 0.0);
                                    _17115 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17116;
                                    float3 _17121;
                                    if (_17110 == 1)
                                    {
                                        _17121 = float3(0.0, -1.0, 0.0);
                                        _17116 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17117;
                                        float3 _17122;
                                        if (_17110 == 2)
                                        {
                                            _17122 = float3(0.0, 0.0, 1.0);
                                            _17117 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5178 = _17110 == 3;
                                            float3 _17118;
                                            if (_5178)
                                            {
                                                _17118 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17118 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17110 == 4));
                                            }
                                            _17122 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5178));
                                            _17117 = _17118;
                                        }
                                        _17121 = _17122;
                                        _17116 = _17117;
                                    }
                                    _17120 = _17121;
                                    _17115 = _17116;
                                }
                                float2 _4948 = float2(0.5) / _4879;
                                float2 _4951 = _4886 + _4948;
                                float2 _4957 = (_4886 + float2(0.03125)) - _4948;
                                float _4964 = _4702 * fast::clamp(1.0 - (_3457 * 0.00048828125), 0.0, 1.0);
                                int _17125;
                                if (_4964 > 0.300000011920928955078125)
                                {
                                    _17125 = 1;
                                }
                                else
                                {
                                    _17125 = (_4964 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _4977 = max(1, (_328._m18 / _17125));
                                float _17127;
                                _17127 = 0.0;
                                float _5051;
                                for (int _17126 = 0; _17126 < _4977; _17127 = _5051, _17126++)
                                {
                                    float3 _5023 = _4930 + (((_17115 * ((_4086 * _2552[_17126].x) - (_4084 * _2552[_17126].y))) - (_17120 * ((_4084 * _2552[_17126].x) + (_4086 * _2552[_17126].y)))) * _4908);
                                    float3 _5195 = abs(_5023);
                                    float _5197 = _5195.x;
                                    float _5199 = _5195.y;
                                    bool _5200 = _5197 >= _5199;
                                    bool _5208;
                                    if (_5200)
                                    {
                                        _5208 = _5197 >= _5195.z;
                                    }
                                    else
                                    {
                                        _5208 = _5200;
                                    }
                                    float _17128;
                                    float _17133;
                                    float _17138;
                                    int _17143;
                                    if (_5208)
                                    {
                                        bool _5214 = _5023.x > 0.0;
                                        float _17129;
                                        if (_5214)
                                        {
                                            _17129 = -_5023.z;
                                        }
                                        else
                                        {
                                            _17129 = _5023.z;
                                        }
                                        _17143 = _5214 ? 0 : 1;
                                        _17138 = _5197;
                                        _17133 = -_5023.y;
                                        _17128 = _17129;
                                    }
                                    else
                                    {
                                        bool _5234 = _5199 >= _5197;
                                        bool _5242;
                                        if (_5234)
                                        {
                                            _5242 = _5199 >= _5195.z;
                                        }
                                        else
                                        {
                                            _5242 = _5234;
                                        }
                                        float _17130;
                                        float _17135;
                                        float _17140;
                                        int _17145;
                                        if (_5242)
                                        {
                                            bool _5248 = _5023.y > 0.0;
                                            float _17136;
                                            if (_5248)
                                            {
                                                _17136 = _5023.z;
                                            }
                                            else
                                            {
                                                _17136 = -_5023.z;
                                            }
                                            _17145 = _5248 ? 2 : 3;
                                            _17140 = _5199;
                                            _17135 = _17136;
                                            _17130 = _5023.x;
                                        }
                                        else
                                        {
                                            bool _5266 = _5023.z > 0.0;
                                            float _17132;
                                            if (_5266)
                                            {
                                                _17132 = _5023.x;
                                            }
                                            else
                                            {
                                                _17132 = -_5023.x;
                                            }
                                            _17145 = _5266 ? 4 : 5;
                                            _17140 = _5195.z;
                                            _17135 = -_5023.y;
                                            _17130 = _17132;
                                        }
                                        _17143 = _17145;
                                        _17138 = _17140;
                                        _17133 = _17135;
                                        _17128 = _17130;
                                    }
                                    float2 _5291 = (float2(_17128, _17133) / float2(2.0 * _17138)) + float2(0.5);
                                    _5291.y = 1.0 - _5291.y;
                                    float3 _5047 = float3(fast::clamp(_4886 + (_5291 * float2(0.03125)), _4951, _4957), _4936);
                                    float _17148;
                                    do
                                    {
                                        if (_17143 == 0)
                                        {
                                            _17148 = _2285.sample_compare(_2285Smplr, _5047.xy, _4936);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17143 == 1)
                                            {
                                                _17148 = _2296.sample_compare(_2296Smplr, _5047.xy, _4936);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17143 == 2)
                                                {
                                                    _17148 = _2307.sample_compare(_2307Smplr, _5047.xy, _4936);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17143 == 3)
                                                    {
                                                        _17148 = _2318.sample_compare(_2318Smplr, _5047.xy, _4936);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17143 == 4)
                                                        {
                                                            _17148 = _2329.sample_compare(_2329Smplr, _5047.xy, _4936);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17148 = _2336.sample_compare(_2336Smplr, _5047.xy, _4936);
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
                                    _5051 = _17127 + _17148;
                                }
                                _17165 = _17127 / float(_4977);
                                break;
                            } while(false);
                            if (_17165 <= 0.0)
                            {
                                _17260 = _16578;
                                _17259 = _16575;
                                break;
                            }
                            _17260 = _16578 + ((_4816 * _17107) * _17165);
                            _17259 = _16575 + (((_4816 * _17165) * _15027.xyz) * powr(fast::max(0.0, dot(fast::normalize(_4716 + _3452), _16560)), _16559.w));
                            break;
                        } while(false);
                    }
                    _16577 = _16578;
                    _16574 = _16575;
                }
                else
                {
                    _16577 = float3(0.0);
                    _16574 = float3(0.0);
                }
                float3 _16573;
                float3 _16576;
                _16576 = _16577;
                _16573 = _16574;
                spvUnsafeArray<uint4, 4> _4367;
                float3 _17452;
                float3 _17453;
                for (int _16564 = 0; _16564 < _2966._m0; _16576 = _17453, _16573 = _17452, _16564++)
                {
                    _4367[0] = _2973._m0[0u];
                    _4367[1] = _2973._m0[1u];
                    _4367[2] = _2973._m0[2u];
                    _4367[3] = _2973._m0[3u];
                    if ((_4367[_16564 >> 7][(_16564 >> 5) & 3] & (1u << uint(_16564 & 31))) != 0u)
                    {
                        float3 _17079;
                        float3 _17080;
                        do
                        {
                            float3 _5417 = _2966._m1[_16564]._m0.xyz - _3447._m0;
                            float _5426 = fast::clamp(1.0 - (length(_5417) / _2966._m1[_16564]._m0.w), 0.0, 1.0);
                            if (_5426 <= 0.0)
                            {
                                _17080 = _16576;
                                _17079 = _16573;
                                break;
                            }
                            float3 _5440 = fast::normalize(_328._m2 * float4(_5417, 0.0)).xyz;
                            float _5455 = dot(_5440, _16560);
                            float _16927;
                            if ((((_1003._m7 & 112) != int(0u)) || ((_1003._m7 & 8) != int(0u))) || (_1003._m14 != 0))
                            {
                                _16927 = abs(_5455);
                            }
                            else
                            {
                                _16927 = fast::max(0.0, _5455);
                            }
                            if ((_5426 * _16927) <= 0.0)
                            {
                                _17080 = _16576;
                                _17079 = _16573;
                                break;
                            }
                            float3 _5527 = (_2966._m1[_16564]._m1.xyz * _2966._m1[_16564]._m1.w) * _328._m13;
                            float3 _5540 = powr(fast::max(mix(float3(dot(_5527, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5527, float3(_328._m14)) * _5426, float3(0.0)), float3(2.2000000476837158203125));
                            float _16985;
                            do
                            {
                                if (_2966._m1[_16564]._m2.x < 0.0)
                                {
                                    _16985 = 1.0;
                                    break;
                                }
                                float2 _5603 = float2(int2(_2285.get_width(), _2285.get_height()));
                                float2 _5610 = _2966._m1[_16564]._m2 / _5603;
                                float3 _5620 = _3447._m0 - _2966._m1[_16564]._m0.xyz;
                                float _5632 = ((_2966._m1[_16564]._m0.w * 3.0) * (length(_5620) / _2966._m1[_16564]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5654 = (_3447._m0 + ((_3447._m1 * _5632) * (1.0 - fast::max(dot(_3447._m1, fast::normalize(-_5620)), 0.0)))) - _2966._m1[_16564]._m0.xyz;
                                float _5660 = length(_5654) / _2966._m1[_16564]._m0.w;
                                float3 _5791 = abs(_5654);
                                float _5793 = _5791.x;
                                float _5795 = _5791.y;
                                bool _5796 = _5793 >= _5795;
                                bool _5804;
                                if (_5796)
                                {
                                    _5804 = _5793 >= _5791.z;
                                }
                                else
                                {
                                    _5804 = _5796;
                                }
                                int _16930;
                                if (_5804)
                                {
                                    _16930 = (_5654.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5830 = _5795 >= _5793;
                                    bool _5838;
                                    if (_5830)
                                    {
                                        _5838 = _5795 >= _5791.z;
                                    }
                                    else
                                    {
                                        _5838 = _5830;
                                    }
                                    int _16932;
                                    if (_5838)
                                    {
                                        _16932 = (_5654.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _16932 = (_5654.z > 0.0) ? 4 : 5;
                                    }
                                    _16930 = _16932;
                                }
                                float3 _16935;
                                float3 _16940;
                                if (_16930 == 0)
                                {
                                    _16940 = float3(0.0, -1.0, 0.0);
                                    _16935 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _16936;
                                    float3 _16941;
                                    if (_16930 == 1)
                                    {
                                        _16941 = float3(0.0, -1.0, 0.0);
                                        _16936 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _16937;
                                        float3 _16942;
                                        if (_16930 == 2)
                                        {
                                            _16942 = float3(0.0, 0.0, 1.0);
                                            _16937 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5902 = _16930 == 3;
                                            float3 _16938;
                                            if (_5902)
                                            {
                                                _16938 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _16938 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16930 == 4));
                                            }
                                            _16942 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5902));
                                            _16937 = _16938;
                                        }
                                        _16941 = _16942;
                                        _16936 = _16937;
                                    }
                                    _16940 = _16941;
                                    _16935 = _16936;
                                }
                                float2 _5672 = float2(0.5) / _5603;
                                float2 _5675 = _5610 + _5672;
                                float2 _5681 = (_5610 + float2(0.03125)) - _5672;
                                float _5688 = _5426 * fast::clamp(1.0 - (_3457 * 0.00048828125), 0.0, 1.0);
                                int _16945;
                                if (_5688 > 0.300000011920928955078125)
                                {
                                    _16945 = 1;
                                }
                                else
                                {
                                    _16945 = (_5688 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5701 = max(1, (_328._m18 / _16945));
                                float _16947;
                                _16947 = 0.0;
                                float _5775;
                                for (int _16946 = 0; _16946 < _5701; _16947 = _5775, _16946++)
                                {
                                    float3 _5747 = _5654 + (((_16935 * ((_4086 * _2552[_16946].x) - (_4084 * _2552[_16946].y))) - (_16940 * ((_4084 * _2552[_16946].x) + (_4086 * _2552[_16946].y)))) * _5632);
                                    float3 _5919 = abs(_5747);
                                    float _5921 = _5919.x;
                                    float _5923 = _5919.y;
                                    bool _5924 = _5921 >= _5923;
                                    bool _5932;
                                    if (_5924)
                                    {
                                        _5932 = _5921 >= _5919.z;
                                    }
                                    else
                                    {
                                        _5932 = _5924;
                                    }
                                    float _16948;
                                    float _16953;
                                    float _16958;
                                    int _16963;
                                    if (_5932)
                                    {
                                        bool _5938 = _5747.x > 0.0;
                                        float _16949;
                                        if (_5938)
                                        {
                                            _16949 = -_5747.z;
                                        }
                                        else
                                        {
                                            _16949 = _5747.z;
                                        }
                                        _16963 = _5938 ? 0 : 1;
                                        _16958 = _5921;
                                        _16953 = -_5747.y;
                                        _16948 = _16949;
                                    }
                                    else
                                    {
                                        bool _5958 = _5923 >= _5921;
                                        bool _5966;
                                        if (_5958)
                                        {
                                            _5966 = _5923 >= _5919.z;
                                        }
                                        else
                                        {
                                            _5966 = _5958;
                                        }
                                        float _16950;
                                        float _16955;
                                        float _16960;
                                        int _16965;
                                        if (_5966)
                                        {
                                            bool _5972 = _5747.y > 0.0;
                                            float _16956;
                                            if (_5972)
                                            {
                                                _16956 = _5747.z;
                                            }
                                            else
                                            {
                                                _16956 = -_5747.z;
                                            }
                                            _16965 = _5972 ? 2 : 3;
                                            _16960 = _5923;
                                            _16955 = _16956;
                                            _16950 = _5747.x;
                                        }
                                        else
                                        {
                                            bool _5990 = _5747.z > 0.0;
                                            float _16952;
                                            if (_5990)
                                            {
                                                _16952 = _5747.x;
                                            }
                                            else
                                            {
                                                _16952 = -_5747.x;
                                            }
                                            _16965 = _5990 ? 4 : 5;
                                            _16960 = _5919.z;
                                            _16955 = -_5747.y;
                                            _16950 = _16952;
                                        }
                                        _16963 = _16965;
                                        _16958 = _16960;
                                        _16953 = _16955;
                                        _16948 = _16950;
                                    }
                                    float2 _6015 = (float2(_16948, _16953) / float2(2.0 * _16958)) + float2(0.5);
                                    _6015.y = 1.0 - _6015.y;
                                    float3 _5771 = float3(fast::clamp(_5610 + (_6015 * float2(0.03125)), _5675, _5681), _5660);
                                    float _16968;
                                    do
                                    {
                                        if (_16963 == 0)
                                        {
                                            _16968 = _2285.sample_compare(_2285Smplr, _5771.xy, _5660);
                                            break;
                                        }
                                        else
                                        {
                                            if (_16963 == 1)
                                            {
                                                _16968 = _2296.sample_compare(_2296Smplr, _5771.xy, _5660);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16963 == 2)
                                                {
                                                    _16968 = _2307.sample_compare(_2307Smplr, _5771.xy, _5660);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16963 == 3)
                                                    {
                                                        _16968 = _2318.sample_compare(_2318Smplr, _5771.xy, _5660);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16963 == 4)
                                                        {
                                                            _16968 = _2329.sample_compare(_2329Smplr, _5771.xy, _5660);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _16968 = _2336.sample_compare(_2336Smplr, _5771.xy, _5660);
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
                                    _5775 = _16947 + _16968;
                                }
                                _16985 = _16947 / float(_5701);
                                break;
                            } while(false);
                            if (_16985 <= 0.0)
                            {
                                _17080 = _16576;
                                _17079 = _16573;
                                break;
                            }
                            _17080 = _16576 + ((_5540 * _16927) * _16985);
                            _17079 = _16573 + (((_5540 * _16985) * _15027.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5440 + _3452), _16560)), _16559.w));
                            break;
                        } while(false);
                        _17453 = _17080;
                        _17452 = _17079;
                    }
                    else
                    {
                        _17453 = _16576;
                        _17452 = _16573;
                    }
                }
                float3 _16627;
                do
                {
                    float4 _6191 = _1405.sample(_1405Smplr, _3447._m7);
                    float3 _6199 = ((_6191.xyz * 2.0) - float3(1.0)) * _328._m15;
                    float _6117 = length(_6199);
                    if (_6117 == 0.0)
                    {
                        _16627 = _16576;
                        break;
                    }
                    float _6143 = _6117 * ((dot(_3447._m3, fast::normalize(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz) * _6199)) < (-0.25)) ? 0.25 : 1.0);
                    if (_6143 == 0.0)
                    {
                        _16627 = _16576;
                        break;
                    }
                    float3 _6159 = (_3447._m0 * 0.0500000007450580596923828125) + float3(float(_328._m11) * 0.0005000000237487256526947021484375);
                    float3 _6214 = floor(_6159);
                    float3 _6217 = _6159 - _6214;
                    float3 _6225 = (_6217 * _6217) * (float3(3.0) - (_6217 * 2.0));
                    float3 _6299 = fract(_6214 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6308 = _6299 + float3(dot(_6299, _6299.yxz + float3(19.1900005340576171875)));
                    float _6310 = _6308.x;
                    float _6312 = _6308.y;
                    float _6315 = _6308.z;
                    float3 _6342 = fract((_6214 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6351 = _6342 + float3(dot(_6342, _6342.yxz + float3(19.1900005340576171875)));
                    float _6353 = _6351.x;
                    float _6355 = _6351.y;
                    float _6358 = _6351.z;
                    float _6239 = _6225.x;
                    float3 _6385 = fract((_6214 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6394 = _6385 + float3(dot(_6385, _6385.yxz + float3(19.1900005340576171875)));
                    float _6396 = _6394.x;
                    float _6398 = _6394.y;
                    float _6401 = _6394.z;
                    float3 _6428 = fract((_6214 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6437 = _6428 + float3(dot(_6428, _6428.yxz + float3(19.1900005340576171875)));
                    float _6439 = _6437.x;
                    float _6441 = _6437.y;
                    float _6444 = _6437.z;
                    float _6257 = _6225.z;
                    float3 _6471 = fract((_6214 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6480 = _6471 + float3(dot(_6471, _6471.yxz + float3(19.1900005340576171875)));
                    float _6482 = _6480.x;
                    float _6484 = _6480.y;
                    float _6487 = _6480.z;
                    float3 _6514 = fract((_6214 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6523 = _6514 + float3(dot(_6514, _6514.yxz + float3(19.1900005340576171875)));
                    float _6525 = _6523.x;
                    float _6527 = _6523.y;
                    float _6530 = _6523.z;
                    float3 _6557 = fract((_6214 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6566 = _6557 + float3(dot(_6557, _6557.yxz + float3(19.1900005340576171875)));
                    float _6568 = _6566.x;
                    float _6570 = _6566.y;
                    float _6573 = _6566.z;
                    float3 _6600 = fract((_6214 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6609 = _6600 + float3(dot(_6600, _6600.yxz + float3(19.1900005340576171875)));
                    float _6611 = _6609.x;
                    float _6613 = _6609.y;
                    float _6616 = _6609.z;
                    float _6294 = mix(mix(mix(dot(_6217, float3(-1.0) + (fract(float3((_6310 + _6312) * _6315, (_6310 + _6315) * _6312, (_6312 + _6315) * _6310)) * 2.0)), dot(_6217 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_6353 + _6355) * _6358, (_6353 + _6358) * _6355, (_6355 + _6358) * _6353)) * 2.0)), _6239), mix(dot(_6217 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6396 + _6398) * _6401, (_6396 + _6401) * _6398, (_6398 + _6401) * _6396)) * 2.0)), dot(_6217 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6439 + _6441) * _6444, (_6439 + _6444) * _6441, (_6441 + _6444) * _6439)) * 2.0)), _6239), _6257), mix(mix(dot(_6217 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6482 + _6484) * _6487, (_6482 + _6487) * _6484, (_6484 + _6487) * _6482)) * 2.0)), dot(_6217 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6525 + _6527) * _6530, (_6525 + _6530) * _6527, (_6527 + _6530) * _6525)) * 2.0)), _6239), mix(dot(_6217 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6568 + _6570) * _6573, (_6568 + _6573) * _6570, (_6570 + _6573) * _6568)) * 2.0)), dot(_6217 - float3(1.0), float3(-1.0) + (fract(float3((_6611 + _6613) * _6616, (_6611 + _6616) * _6613, (_6613 + _6616) * _6611)) * 2.0)), _6239), _6257), _6225.y);
                    _16627 = _16576 + fast::max(float3(0.0), ((_4523 + _16576) * _6143) * fast::clamp(powr(1.019999980926513671875 - abs(_6294), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _6661 = (_1003._m7 & 112) != int(0u);
                bool _6665 = (_1003._m7 & 8) != int(0u);
                bool _6668 = _1003._m14 != 0;
                float3 _16629;
                float3 _16630;
                _16630 = _16627;
                _16629 = _16573;
                float3 _17466;
                float3 _17467;
                float _17612;
                float _16842;
                for (int _16628 = 0; _16628 < _328._m27; _16842 = _17612, _16630 = _17467, _16629 = _17466, _16628++)
                {
                    float3 _6688 = fast::normalize(_328._m2 * float4(_328._m29[_16628]._m0.xyz, 0.0)).xyz;
                    float _6692 = dot(_6688, _16560);
                    float _16810;
                    if ((_6661 || _6665) || _6668)
                    {
                        _16810 = abs(_6692);
                    }
                    else
                    {
                        _16810 = fast::max(0.0, _6692);
                    }
                    if (_16810 <= 0.0)
                    {
                        _17612 = _16842;
                        _17467 = _16630;
                        _17466 = _16629;
                        continue;
                    }
                    float _16856;
                    if (_328._m29[_16628]._m5 > 0.0)
                    {
                        float _6807 = mix(1.0, _1740.sample(_1740Smplr, (((_3447._m0.xy + (_328._m41.xy * (_328._m41.z - _3447._m0.z))) - _328._m40.xy) * _328._m40.zw), level(0.0)).x, _328._m29[_16628]._m5 * fast::clamp(1.0 - ((_3447._m0.z - _328._m41.z) * _328._m41.w), 0.0, 1.0));
                        if (_6807 <= 0.0)
                        {
                            _17612 = _16842;
                            _17467 = _16630;
                            _17466 = _16629;
                            continue;
                        }
                        _16856 = _6807;
                    }
                    else
                    {
                        _16856 = 1.0;
                    }
                    float _16837;
                    do
                    {
                        if (_328._m29[_16628]._m3 == 0)
                        {
                            _16837 = 1.0;
                            break;
                        }
                        float2 _6859 = float2(1.0) / float2(int3(_1855.get_width(), _1855.get_height(), _1855.get_array_size()).xy);
                        bool _16829;
                        float _16838;
                        int _16813 = 0;
                        for (;;)
                        {
                            if (_16813 < _328._m29[_16628]._m3)
                            {
                                int _6942 = _16813 / 4;
                                int _6944 = spvSMod(_16813, 4);
                                float4 _6960 = _328._m29[_16628]._m7[_16813] * float4(_3447._m0 + (_4469 * _328._m29[_16628]._m2[_6942][_6944]), 1.0);
                                float _6963 = _6960.x * 0.5;
                                float _6964 = _6963 + 0.5;
                                float _6967 = _6960.y * 0.5;
                                float _6968 = 0.5 - _6967;
                                float _6970 = _6960.z;
                                float3 _6971 = float3(_6964, _6968, _6970);
                                float _6987 = _6859.x * 2.0;
                                float _6988 = fast::min(fast::min(_6964, _6968), fast::min(0.5 - _6963, _6967 + 0.5)) - _6987;
                                if ((isunordered(_6988, 0.0) || _6988 < 0.0))
                                {
                                    _16813++;
                                    continue;
                                }
                                float _7036 = float(_328._m29[_16628]._m4 + _16813);
                                int _16814;
                                float _16815;
                                _16815 = 0.0;
                                _16814 = -1;
                                float _16836;
                                for (; _16814 <= 1; _16815 = _16836, _16814++)
                                {
                                    _16836 = _16815;
                                    for (int _16834 = -1; _16834 <= 1; )
                                    {
                                        float4 _7063 = float4(_6971.xy + (float2(float(_16814), float(_16834)) * _6859), _7036, _6970);
                                        _16836 += _1855.sample_compare(_1855Smplr, _7063.xy, uint(rint(_7063.z)), _6970);
                                        _16834++;
                                        continue;
                                    }
                                }
                                float _7077 = _16815 * 0.111111111938953399658203125;
                                int _7008 = _16813 + 1;
                                bool _7014 = _328._m29[_16628]._m6 > 0.0;
                                float _16816;
                                if ((_7008 == _328._m29[_16628]._m3) && _7014)
                                {
                                    _16816 = mix(1.0, _7077, fast::clamp(_6988 / _328._m29[_16628]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16816 = _7077;
                                }
                                float _6884 = _6988 * 10.0;
                                bool _6886 = _6884 < 1.0;
                                bool _6893;
                                if (_6886)
                                {
                                    _6893 = _7008 < _328._m29[_16628]._m3;
                                }
                                else
                                {
                                    _6893 = _6886;
                                }
                                float _16826;
                                if (_6893)
                                {
                                    float4 _7102 = _328._m29[_16628]._m7[_7008] * float4(_3447._m0 + (_4469 * _328._m29[_16628]._m2[_7008 / 4][spvSMod(_7008, 4)]), 1.0);
                                    float _7105 = _7102.x * 0.5;
                                    float _7106 = _7105 + 0.5;
                                    float _7109 = _7102.y * 0.5;
                                    float _7110 = 0.5 - _7109;
                                    float _7112 = _7102.z;
                                    float3 _7113 = float3(_7106, _7110, _7112);
                                    float _7130 = fast::min(fast::min(_7106, _7110), fast::min(0.5 - _7105, _7109 + 0.5)) - _6987;
                                    float _16827;
                                    if (_7130 >= 0.0)
                                    {
                                        float _7178 = float(_328._m29[_16628]._m4 + _7008);
                                        int _16821;
                                        float _16822;
                                        _16822 = 0.0;
                                        _16821 = -1;
                                        float _16833;
                                        for (; _16821 <= 1; _16822 = _16833, _16821++)
                                        {
                                            _16833 = _16822;
                                            for (int _16831 = -1; _16831 <= 1; )
                                            {
                                                float4 _7205 = float4(_7113.xy + (float2(float(_16821), float(_16831)) * _6859), _7178, _7112);
                                                _16833 += _1855.sample_compare(_1855Smplr, _7205.xy, uint(rint(_7205.z)), _7112);
                                                _16831++;
                                                continue;
                                            }
                                        }
                                        float _7219 = _16822 * 0.111111111938953399658203125;
                                        float _16823;
                                        if (((_16813 + 2) == _328._m29[_16628]._m3) && _7014)
                                        {
                                            _16823 = mix(1.0, _7219, fast::clamp(_7130 / _328._m29[_16628]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _16823 = _7219;
                                        }
                                        _16827 = mix(_16823, _16816, _6884);
                                    }
                                    else
                                    {
                                        float _16828;
                                        if (_7014)
                                        {
                                            _16828 = mix(1.0, _16816, _6884);
                                        }
                                        else
                                        {
                                            _16828 = _16816;
                                        }
                                        _16827 = _16828;
                                    }
                                    _16826 = _16827;
                                }
                                else
                                {
                                    _16826 = _16816;
                                }
                                _16838 = _16826;
                                _16829 = true;
                                break;
                            }
                            else
                            {
                                _16838 = _16842;
                                _16829 = false;
                                break;
                            }
                        }
                        if (_16829)
                        {
                            _16837 = _16838;
                            break;
                        }
                        _16837 = 1.0;
                        break;
                    } while(false);
                    float _6734 = _16856 * _16837;
                    if (_6734 <= 0.0)
                    {
                        _17612 = _16837;
                        _17467 = _16630;
                        _17466 = _16629;
                        continue;
                    }
                    float3 _7239 = (_328._m29[_16628]._m1.xyz * _328._m29[_16628]._m1.w) * _328._m13;
                    float3 _7252 = powr(fast::max(mix(float3(dot(_7239, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7239, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _17612 = _16837;
                    _17467 = _16630 + ((_7252 * _16810) * _6734);
                    _17466 = _16629 + (((_7252 * _6734) * _15027.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6688 + _3452), _16560)), _16559.w));
                }
                _16637 = _16629;
                _16632 = _16630;
                _16631 = _4523;
            }
            else
            {
                _16637 = float3(0.0);
                _16632 = float3(0.0);
                _16631 = float3(0.0);
            }
            float3 _16646;
            float3 _16647;
            float3 _16648;
            if (_4072 > 0.0)
            {
                float3 _4110 = float3(_4072);
                bool _7304;
                if (_3467)
                {
                    _7304 = (_1003._m7 & 120) == 0;
                }
                else
                {
                    _7304 = _3467;
                }
                float3 _7307 = fast::normalize(_3447._m1);
                float3 _16634;
                _16634 = float3(0.0);
                float3 _17468;
                for (int _16633 = 0; _16633 < _328._m27; _16634 = _17468, _16633++)
                {
                    float _7320 = dot(_328._m29[_16633]._m0.xyz, _7307);
                    float _16788;
                    if (_7304)
                    {
                        _16788 = fast::max(0.0, _7320);
                    }
                    else
                    {
                        _16788 = abs(_7320);
                    }
                    if (_16788 <= 0.0)
                    {
                        _17468 = _16634;
                        continue;
                    }
                    float _16790;
                    if (_328._m29[_16633]._m5 > 0.0)
                    {
                        _16790 = mix(1.0, _1740.sample(_1740Smplr, (((_3447._m0.xy + (_328._m41.xy * (_328._m41.z - _3447._m0.z))) - _328._m40.xy) * _328._m40.zw), level(0.0)).x, _328._m29[_16633]._m5 * fast::clamp(1.0 - ((_3447._m0.z - _328._m41.z) * _328._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _16790 = 1.0;
                    }
                    float _16803;
                    if (_16790 > 0.0)
                    {
                        float _16793;
                        do
                        {
                            int _7436 = _328._m29[_16633]._m3 - 1;
                            if (_7436 < 0)
                            {
                                _16793 = 1.0;
                                break;
                            }
                            float4 _7517 = _328._m29[_16633]._m7[_7436] * float4(_3447._m0 + (_7307 * _328._m29[_16633]._m2[_7436 / 4][spvSMod(_7436, 4)]), 1.0);
                            float _7520 = _7517.x * 0.5;
                            float _7521 = _7520 + 0.5;
                            float _7524 = _7517.y * 0.5;
                            float _7525 = 0.5 - _7524;
                            float _7527 = _7517.z;
                            float _7545 = fast::min(fast::min(_7521, _7525), fast::min(0.5 - _7520, _7524 + 0.5)) - ((float2(1.0) / float2(int3(_1855.get_width(), _1855.get_height(), _1855.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_7545, 0.0) || _7545 < 0.0))
                            {
                                _16793 = 1.0;
                                break;
                            }
                            float4 _7472 = float4(_7521, _7525, float(_328._m29[_16633]._m4 + _7436), _7527);
                            float _7474 = _1855.sample_compare(_1855Smplr, _7472.xy, uint(rint(_7472.z)), _7527);
                            float _16792;
                            if (_328._m29[_16633]._m6 > 0.0)
                            {
                                _16792 = mix(1.0, _7474, fast::clamp(_7545 / _328._m29[_16633]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _16792 = _7474;
                            }
                            _16793 = _16792;
                            break;
                        } while(false);
                        _16803 = _16790 * _16793;
                    }
                    else
                    {
                        _16803 = _16790;
                    }
                    float3 _7567 = (_328._m29[_16633]._m1.xyz * _328._m29[_16633]._m1.w) * _328._m13;
                    _17468 = _16634 + ((powr(fast::max(mix(float3(dot(_7567, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7567, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _16788) * _16803);
                }
                _16648 = mix(_16631, _3447._m9, _4110);
                _16647 = mix(_16632, _3447._m10 + _16634, _4110);
                _16646 = _16637 * (1.0 - _4072);
            }
            else
            {
                _16648 = _16631;
                _16647 = _16632;
                _16646 = _16637;
            }
            bool _7597;
            float _16696;
            do
            {
                _7597 = _328._m43.x <= 0.0;
                if (_7597)
                {
                    _16696 = 1.0;
                    break;
                }
                float4 _7607 = _328._m42 * float4(_3447._m0, 1.0);
                float _7609 = _7607.w;
                if (_7609 > 0.0)
                {
                    float2 _7626 = float2(((_7607.x / _7609) * 0.5) + 0.5, 0.5 - ((_7607.y / _7609) * 0.5));
                    bool _7629 = all(_7626 >= float2(0.0));
                    bool _7635;
                    if (_7629)
                    {
                        _7635 = all(_7626 <= float2(1.0));
                    }
                    else
                    {
                        _7635 = _7629;
                    }
                    if (_7635)
                    {
                        float4 _7639 = _1488.sample(_1488Smplr, _7626, level(0.0));
                        if (abs(_7639.y - _7609) < ((0.02999999932944774627685546875 * _7609) + 0.0500000007450580596923828125))
                        {
                            _16696 = _7639.x;
                            break;
                        }
                    }
                }
                float _16695;
                if (gl_FragCoord.z >= 0.89999997615814208984375)
                {
                    _16695 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                }
                else
                {
                    _16695 = gl_FragCoord.z;
                }
                float _7685 = (_328._m9.x * _328._m9.y) / ((_16695 * (_328._m9.y - _328._m9.x)) + _328._m9.x);
                float4 _7694 = _1488.sample(_1488Smplr, (gl_FragCoord.xy / float2(_328._m0.zw)), level(0.0));
                if (abs(_7694.y - _7685) < ((0.02999999932944774627685546875 * _7685) + 0.0500000007450580596923828125))
                {
                    _16696 = _7694.x;
                    break;
                }
                _16696 = 1.0;
                break;
            } while(false);
            float4 _3602 = out.m_3441;
            float3 _7731 = powr(fast::max((powr(fast::max(_3602.xyz, float3(0.0)), float3(2.2000000476837158203125)) * (((_16648 * (1.0 - (in.m_3383 * _328._m16))) * _16696) + _16647)) + _16646, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3441.x = _7731.x;
            out.m_3441.y = _7731.y;
            out.m_3441.z = _7731.z;
            float4 _3615 = out.m_3441;
            float _7739 = _328._m6.w * _328._m34;
            float3 _7813 = transpose(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz)) * _328._m2[3].xyz;
            float3 _7814 = -_7813;
            float _7766 = _7814.z;
            float _7770 = fast::min(_7766, _3447._m0.z);
            float _7774 = fast::max(_7766, _3447._m0.z);
            float _7777 = _7774 - _7770;
            float _16777;
            if (_7777 > 1.0)
            {
                _16777 = ((fast::min(_7774, _328._m35) - fast::min(_7770, _328._m35)) + (_328._m37 * (exp((-fast::max(fast::max(_7770, _328._m35) - _328._m35, 0.0)) / _328._m37) - exp((-fast::max(fast::max(_7774, _328._m35) - _328._m35, 0.0)) / _328._m37)))) / _7777;
            }
            else
            {
                _16777 = exp((-fast::max((0.5 * (_7770 + _7774)) - _328._m35, 0.0)) / _328._m37);
            }
            float3 _3628 = mix(_3615.xyz, _328._m6.xyz, float3(_7739 * smoothstep(_328._m7.x, fast::max(_328._m7.y, _328._m7.x + 1.0), _3457 * mix(_16777, 1.0, _328._m36))));
            out.m_3441.x = _3628.x;
            out.m_3441.y = _3628.y;
            out.m_3441.z = _3628.z;
            if (_328._m43.z > 0.0)
            {
                float _16779;
                do
                {
                    if (_7597)
                    {
                        _16779 = 1.0;
                        break;
                    }
                    float4 _7909 = _328._m42 * float4(_3447._m0, 1.0);
                    float _7911 = _7909.w;
                    if (_7911 > 0.0)
                    {
                        float2 _7928 = float2(((_7909.x / _7911) * 0.5) + 0.5, 0.5 - ((_7909.y / _7911) * 0.5));
                        bool _7931 = all(_7928 >= float2(0.0));
                        bool _7937;
                        if (_7931)
                        {
                            _7937 = all(_7928 <= float2(1.0));
                        }
                        else
                        {
                            _7937 = _7931;
                        }
                        if (_7937)
                        {
                            float4 _7941 = _1488.sample(_1488Smplr, _7928, level(0.0));
                            if (abs(_7941.y - _7911) < ((0.02999999932944774627685546875 * _7911) + 0.0500000007450580596923828125))
                            {
                                _16779 = _7941.x;
                                break;
                            }
                        }
                    }
                    float _16778;
                    if (gl_FragCoord.z >= 0.89999997615814208984375)
                    {
                        _16778 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                    }
                    else
                    {
                        _16778 = gl_FragCoord.z;
                    }
                    float _7987 = (_328._m9.x * _328._m9.y) / ((_16778 * (_328._m9.y - _328._m9.x)) + _328._m9.x);
                    float4 _7996 = _1488.sample(_1488Smplr, (gl_FragCoord.xy / float2(_328._m0.zw)), level(0.0));
                    if (abs(_7996.y - _7987) < ((0.02999999932944774627685546875 * _7987) + 0.0500000007450580596923828125))
                    {
                        _16779 = _7996.x;
                        break;
                    }
                    _16779 = 1.0;
                    break;
                } while(false);
                out.m_3441.x = _16779;
                out.m_3441.y = _16779;
                out.m_3441.z = _16779;
            }
            float _16784;
            do
            {
                if (_328._m6.w <= 0.0)
                {
                    _16784 = 0.0;
                    break;
                }
                float _16780;
                do
                {
                    if (_328._m28.y <= 0.0)
                    {
                        _16780 = 0.0;
                        break;
                    }
                    _16780 = smoothstep(_328._m28.x, fast::max(_328._m28.y, _328._m28.x + 1.0), distance(_7814, _3447._m0));
                    break;
                } while(false);
                float _16783;
                do
                {
                    if (_328._m7.w <= 0.0)
                    {
                        _16783 = 0.0;
                        break;
                    }
                    float _16782;
                    _16782 = 0.0;
                    for (int _16781 = 0; _16781 < 16; )
                    {
                        float2 _8111 = mix(_7814.xy, _3447._m0.xy, float2((float(_16781) + 0.5) * 0.0625));
                        float2 _8122 = fast::min(_8111 - _328._m8.xy, _328._m8.zw - _8111);
                        _16782 += (1.0 - smoothstep(0.0, _328._m7.w, fast::min(_8122.x, _8122.y)));
                        _16781++;
                        continue;
                    }
                    _16783 = 1.0 - exp(-(((_16782 * 0.375) * distance(_7814.xy, _3447._m0.xy)) / _328._m7.w));
                    break;
                } while(false);
                _16784 = _328._m6.w * fast::max(_16780, _16783);
                break;
            } while(false);
            if (_16784 > 0.0)
            {
                float4 _3660 = out.m_3441;
                float3 _8162 = fast::normalize(_3447._m0 + _7813);
                float4 _8196 = _901.sample(_901Smplr, float3(-_8162.x, _8162.yz));
                float _8219 = fast::max(dot(_8162, _328._m31.xyz), 0.0);
                float _8223 = 1.0 - abs(_8162.z);
                float _16786;
                do
                {
                    if (_328._m7.z <= 0.0)
                    {
                        _16786 = 0.0;
                        break;
                    }
                    float3 _8278 = fast::normalize(_8162);
                    float _8280 = _8278.z;
                    float _16785;
                    if (_8280 > 0.0)
                    {
                        _16785 = fast::clamp((fast::max(_328._m35 - _7766, 0.0) + (_328._m37 * exp((-fast::max(fast::max(_7766, _328._m35) - _328._m35, 0.0)) / _328._m37))) / (_8280 * _328._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _16785 = 1.0;
                    }
                    _16786 = (_7739 * (1.0 - smoothstep(0.0, _328._m7.z, _8280))) * mix(_16785, 1.0, _328._m36);
                    break;
                } while(false);
                float3 _3668 = mix(_3660.xyz, mix((_8196.xyz * _328._m30.xyz) + (_328._m33.xyz * ((((((_8219 * _8219) * _8219) * _8219) * _8223) * _8223) + (0.5 * powr(_8219, 64.0)))), _328._m6.xyz, float3(fast::max(_16786, _328._m6.w * _328._m30.w))), float3(_16784));
                out.m_3441.x = _3668.x;
                out.m_3441.y = _3668.y;
                out.m_3441.z = _3668.z;
            }
        }
        else
        {
            float4 _15610;
            if ((_1003._m14 & 33554432) == 33554432)
            {
                float3 _8410 = transpose(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz)) * _328._m2[3].xyz;
                float3 _8411 = -_8410;
                float3 _8366 = fast::normalize(_3447._m0 + _8410);
                float3 _8371 = faceforward(fast::normalize(_3447._m1), _8366, _3447._m1);
                float _8376 = fast::clamp(1.0 + dot(_8371, _8366), 0.0, 1.0);
                float3 _8379 = reflect(_8366, _8371);
                float4 _8427 = _901.sample(_901Smplr, float3(-_8379.x, _8379.yz));
                float _8450 = fast::max(dot(_8379, _328._m31.xyz), 0.0);
                float _8454 = 1.0 - abs(_8379.z);
                float _15609;
                do
                {
                    if (_328._m7.z <= 0.0)
                    {
                        _15609 = 0.0;
                        break;
                    }
                    float3 _8509 = fast::normalize(_8379);
                    float _8511 = _8509.z;
                    float _15608;
                    if (_8511 > 0.0)
                    {
                        float _8515 = _8411.z;
                        _15608 = fast::clamp((fast::max(_328._m35 - _8515, 0.0) + (_328._m37 * exp((-fast::max(fast::max(_8515, _328._m35) - _328._m35, 0.0)) / _328._m37))) / (_8511 * _328._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _15608 = 1.0;
                    }
                    _15609 = ((_328._m6.w * _328._m34) * (1.0 - smoothstep(0.0, _328._m7.z, _8511))) * mix(_15608, 1.0, _328._m36);
                    break;
                } while(false);
                float3 _8438 = mix((_8427.xyz * _328._m30.xyz) + (_328._m33.xyz * ((((((_8450 * _8450) * _8450) * _8450) * _8454) * _8454) + (0.5 * powr(_8450, 64.0)))), _328._m6.xyz, float3(fast::max(_15609, _328._m6.w * _328._m30.w)));
                _15610 = float4(_8438, mix(0.07999999821186065673828125, 1.0, (((_8376 * _8376) * _8376) * _8376) * _8376)) * _3447._m8;
            }
            else
            {
                float4 _15607;
                do
                {
                    if ((_1003._m14 & 2048) == 2048)
                    {
                        _15607 = mix(_1118.sample(_1118Smplr, _3447._m6), _1122.sample(_1122Smplr, _3447._m6), float4(_1003._m21));
                        break;
                    }
                    _15607 = _1118.sample(_1118Smplr, _3447._m6);
                    break;
                } while(false);
                _15610 = _15607 * _3447._m8;
            }
            float4 _15613;
            if (_328._m26 == 2)
            {
                float3 _15611;
                do
                {
                    int3 _8673 = clamp(int3(floor(((_3447._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                    int _8700 = (((((_8673.z * int(_328._m5._m3.y)) + _8673.y) * int(_328._m5._m3.x)) + _8673.x) * 2) + 1;
                    if (_1331._m0[_8700] < 3)
                    {
                        _15611 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1331._m0[_8700] < 6)
                        {
                            _15611 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1331._m0[_8700] < 9)
                            {
                                _15611 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _15611 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _8622 = _15611 * (0.5 + dot(_15610.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15302 = _15610;
                _15302.x = _8622.x;
                _15302.y = _8622.y;
                _15302.z = _8622.z;
                _15613 = _15302;
            }
            else
            {
                _15613 = _15610;
            }
            out.m_3441 = _15613;
            if ((_1003._m14 & 65536) == 65536)
            {
                float _8745 = fast::clamp((_3457 - _328._m17) * 0.0078125, 0.0, 1.0);
                float3 _15813;
                float3 _15814;
                float3 _15819;
                if (_8745 < 1.0)
                {
                    float4 _15741;
                    float3 _15742;
                    if ((_1003._m14 & 131072) == 131072)
                    {
                        _15742 = fast::normalize(_3447._m3);
                        _15741 = float4(_15613.xyz, powr(1.0 + _1003._m11, 4.0));
                    }
                    else
                    {
                        float3 _8877 = float3(_3447._m6, 1.0);
                        float3 _8888 = float3(_1003._m9, _1003._m9, 1.0);
                        float3 _8912 = float3(_3447._m6, 2.0);
                        float4 _8913 = _978.sample(_978Smplr, _8912.xy, uint(rint(_8912.z)));
                        float2 _8945;
                        _8945.x = _978.calculate_clamped_lod(_978Smplr, _3447._m6);
                        _8945.y = _978.calculate_unclamped_lod(_978Smplr, _3447._m6);
                        float _8967 = powr(1.0 + (_1003._m11 * _8913.w), 4.0);
                        _15742 = fast::normalize(float3x3(_3447._m4, _3447._m5, _3447._m3) * (((_978.sample(_978Smplr, _8877.xy, uint(rint(_8877.z))).xyz * 2.0) - float3(1.0)) * _8888));
                        _15741 = float4(_8913.xyz * _1003._m10, _8967 * fast::min(1.0 / (1.0 + (_8967 * ((1.0 / fast::clamp(length(((_978.sample(_978Smplr, _8877.xy, uint(rint(_8877.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _8888), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_8967 * ((1.0 / fast::clamp(length(((_978.sample(_978Smplr, _8877.xy, uint(rint(_8877.z)), level(fast::max(1.0, _8945.x))).xyz * 2.0) - float3(1.0)) * _8888), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _9019 = powr(fast::max(_15741.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _15317;
                    _15317.x = _9019.x;
                    _15317.y = _9019.y;
                    _15317.z = _9019.z;
                    float _9027 = fract(sin(dot(_3447._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _8757 = sin(_9027);
                    float _8759 = cos(_9027);
                    float3 _9142 = fast::normalize(_3447._m1);
                    float _9163 = 0.5 * _9142.z;
                    float4 _9201 = _1420.sample(_1420Smplr, _3447._m7);
                    float4 _9208 = _1420.sample(_1420Smplr, _3447._m7);
                    float _9173 = fast::max(0.25, _9201.y) * (1.0 - (_9208.x * _328._m16));
                    float3 _15744;
                    _15744 = float3(0.0);
                    for (int _15743 = 0; _15743 < _328._m27; )
                    {
                        float3 _9261 = (_328._m29[_15743]._m1.xyz * _328._m29[_15743]._m1.w) * _328._m13;
                        _15744 += (powr(fast::max(mix(float3(dot(_9261, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9261, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_328._m29[_15743]._m0.z, 0.0));
                        _15743++;
                        continue;
                    }
                    float3 _9196 = (powr(fast::max((powr(float3(2.0) + _901.sample(_901Smplr, _9142, level(6.0)).xyz, float3(2.0)) * float3(_328._m12)) * _9173, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _9163)) + (((_15744 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_9173), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _9163));
                    float3 _15756;
                    float3 _15759;
                    if (_328._m23 == 0)
                    {
                        int3 _9302 = clamp(int3(floor(((_3447._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                        int _9323 = ((((_9302.z * int(_328._m5._m3.y)) + _9302.y) * int(_328._m5._m3.x)) + _9302.x) * 2;
                        int _9329 = _9323 + 1;
                        float3 _15757;
                        float3 _15760;
                        _15760 = float3(0.0);
                        _15757 = float3(0.0);
                        float3 _16460;
                        float3 _16461;
                        for (int _15745 = 0; _15745 < _1331._m0[_9329]; _15760 = _16461, _15757 = _16460, _15745++)
                        {
                            int _9072 = _1331._m0[_9323] + _15745;
                            do
                            {
                                float3 _9366 = _2936._m1[_1348._m0[_9072]]._m0.xyz - _3447._m0;
                                float _9375 = fast::clamp(1.0 - (length(_9366) / _2936._m1[_1348._m0[_9072]]._m0.w), 0.0, 1.0);
                                if (_9375 <= 0.0)
                                {
                                    _16461 = _15760;
                                    _16460 = _15757;
                                    break;
                                }
                                float3 _9389 = fast::normalize(_328._m2 * float4(_9366, 0.0)).xyz;
                                float _9404 = dot(_9389, _15742);
                                float _16308;
                                if ((((_1003._m7 & 112) != int(0u)) || ((_1003._m7 & 8) != int(0u))) || (_1003._m14 != 0))
                                {
                                    _16308 = abs(_9404);
                                }
                                else
                                {
                                    _16308 = fast::max(0.0, _9404);
                                }
                                if ((_9375 * _16308) <= 0.0)
                                {
                                    _16461 = _15760;
                                    _16460 = _15757;
                                    break;
                                }
                                float3 _9476 = (_2936._m1[_1348._m0[_9072]]._m1.xyz * _2936._m1[_1348._m0[_9072]]._m1.w) * _328._m13;
                                float3 _9489 = powr(fast::max(mix(float3(dot(_9476, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9476, float3(_328._m14)) * _9375, float3(0.0)), float3(2.2000000476837158203125));
                                float _16366;
                                do
                                {
                                    if (_2936._m1[_1348._m0[_9072]]._m2.x < 0.0)
                                    {
                                        _16366 = 1.0;
                                        break;
                                    }
                                    float2 _9552 = float2(int2(_2285.get_width(), _2285.get_height()));
                                    float2 _9559 = _2936._m1[_1348._m0[_9072]]._m2 / _9552;
                                    float3 _9569 = _3447._m0 - _2936._m1[_1348._m0[_9072]]._m0.xyz;
                                    float _9581 = ((_2936._m1[_1348._m0[_9072]]._m0.w * 3.0) * (length(_9569) / _2936._m1[_1348._m0[_9072]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _9603 = (_3447._m0 + ((_3447._m1 * _9581) * (1.0 - fast::max(dot(_3447._m1, fast::normalize(-_9569)), 0.0)))) - _2936._m1[_1348._m0[_9072]]._m0.xyz;
                                    float _9609 = length(_9603) / _2936._m1[_1348._m0[_9072]]._m0.w;
                                    float3 _9740 = abs(_9603);
                                    float _9742 = _9740.x;
                                    float _9744 = _9740.y;
                                    bool _9745 = _9742 >= _9744;
                                    bool _9753;
                                    if (_9745)
                                    {
                                        _9753 = _9742 >= _9740.z;
                                    }
                                    else
                                    {
                                        _9753 = _9745;
                                    }
                                    int _16311;
                                    if (_9753)
                                    {
                                        _16311 = (_9603.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _9779 = _9744 >= _9742;
                                        bool _9787;
                                        if (_9779)
                                        {
                                            _9787 = _9744 >= _9740.z;
                                        }
                                        else
                                        {
                                            _9787 = _9779;
                                        }
                                        int _16313;
                                        if (_9787)
                                        {
                                            _16313 = (_9603.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16313 = (_9603.z > 0.0) ? 4 : 5;
                                        }
                                        _16311 = _16313;
                                    }
                                    float3 _16316;
                                    float3 _16321;
                                    if (_16311 == 0)
                                    {
                                        _16321 = float3(0.0, -1.0, 0.0);
                                        _16316 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16317;
                                        float3 _16322;
                                        if (_16311 == 1)
                                        {
                                            _16322 = float3(0.0, -1.0, 0.0);
                                            _16317 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16318;
                                            float3 _16323;
                                            if (_16311 == 2)
                                            {
                                                _16323 = float3(0.0, 0.0, 1.0);
                                                _16318 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _9851 = _16311 == 3;
                                                float3 _16319;
                                                if (_9851)
                                                {
                                                    _16319 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16319 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16311 == 4));
                                                }
                                                _16323 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_9851));
                                                _16318 = _16319;
                                            }
                                            _16322 = _16323;
                                            _16317 = _16318;
                                        }
                                        _16321 = _16322;
                                        _16316 = _16317;
                                    }
                                    float2 _9621 = float2(0.5) / _9552;
                                    float2 _9624 = _9559 + _9621;
                                    float2 _9630 = (_9559 + float2(0.03125)) - _9621;
                                    float _9637 = _9375 * fast::clamp(1.0 - (_3457 * 0.00048828125), 0.0, 1.0);
                                    int _16326;
                                    if (_9637 > 0.300000011920928955078125)
                                    {
                                        _16326 = 1;
                                    }
                                    else
                                    {
                                        _16326 = (_9637 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _9650 = max(1, (_328._m18 / _16326));
                                    float _16328;
                                    _16328 = 0.0;
                                    float _9724;
                                    for (int _16327 = 0; _16327 < _9650; _16328 = _9724, _16327++)
                                    {
                                        float3 _9696 = _9603 + (((_16316 * ((_8759 * _2552[_16327].x) - (_8757 * _2552[_16327].y))) - (_16321 * ((_8757 * _2552[_16327].x) + (_8759 * _2552[_16327].y)))) * _9581);
                                        float3 _9868 = abs(_9696);
                                        float _9870 = _9868.x;
                                        float _9872 = _9868.y;
                                        bool _9873 = _9870 >= _9872;
                                        bool _9881;
                                        if (_9873)
                                        {
                                            _9881 = _9870 >= _9868.z;
                                        }
                                        else
                                        {
                                            _9881 = _9873;
                                        }
                                        float _16329;
                                        float _16334;
                                        float _16339;
                                        int _16344;
                                        if (_9881)
                                        {
                                            bool _9887 = _9696.x > 0.0;
                                            float _16330;
                                            if (_9887)
                                            {
                                                _16330 = -_9696.z;
                                            }
                                            else
                                            {
                                                _16330 = _9696.z;
                                            }
                                            _16344 = _9887 ? 0 : 1;
                                            _16339 = _9870;
                                            _16334 = -_9696.y;
                                            _16329 = _16330;
                                        }
                                        else
                                        {
                                            bool _9907 = _9872 >= _9870;
                                            bool _9915;
                                            if (_9907)
                                            {
                                                _9915 = _9872 >= _9868.z;
                                            }
                                            else
                                            {
                                                _9915 = _9907;
                                            }
                                            float _16331;
                                            float _16336;
                                            float _16341;
                                            int _16346;
                                            if (_9915)
                                            {
                                                bool _9921 = _9696.y > 0.0;
                                                float _16337;
                                                if (_9921)
                                                {
                                                    _16337 = _9696.z;
                                                }
                                                else
                                                {
                                                    _16337 = -_9696.z;
                                                }
                                                _16346 = _9921 ? 2 : 3;
                                                _16341 = _9872;
                                                _16336 = _16337;
                                                _16331 = _9696.x;
                                            }
                                            else
                                            {
                                                bool _9939 = _9696.z > 0.0;
                                                float _16333;
                                                if (_9939)
                                                {
                                                    _16333 = _9696.x;
                                                }
                                                else
                                                {
                                                    _16333 = -_9696.x;
                                                }
                                                _16346 = _9939 ? 4 : 5;
                                                _16341 = _9868.z;
                                                _16336 = -_9696.y;
                                                _16331 = _16333;
                                            }
                                            _16344 = _16346;
                                            _16339 = _16341;
                                            _16334 = _16336;
                                            _16329 = _16331;
                                        }
                                        float2 _9964 = (float2(_16329, _16334) / float2(2.0 * _16339)) + float2(0.5);
                                        _9964.y = 1.0 - _9964.y;
                                        float3 _9720 = float3(fast::clamp(_9559 + (_9964 * float2(0.03125)), _9624, _9630), _9609);
                                        float _16349;
                                        do
                                        {
                                            if (_16344 == 0)
                                            {
                                                _16349 = _2285.sample_compare(_2285Smplr, _9720.xy, _9609);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16344 == 1)
                                                {
                                                    _16349 = _2296.sample_compare(_2296Smplr, _9720.xy, _9609);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16344 == 2)
                                                    {
                                                        _16349 = _2307.sample_compare(_2307Smplr, _9720.xy, _9609);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16344 == 3)
                                                        {
                                                            _16349 = _2318.sample_compare(_2318Smplr, _9720.xy, _9609);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16344 == 4)
                                                            {
                                                                _16349 = _2329.sample_compare(_2329Smplr, _9720.xy, _9609);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16349 = _2336.sample_compare(_2336Smplr, _9720.xy, _9609);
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
                                        _9724 = _16328 + _16349;
                                    }
                                    _16366 = _16328 / float(_9650);
                                    break;
                                } while(false);
                                if (_16366 <= 0.0)
                                {
                                    _16461 = _15760;
                                    _16460 = _15757;
                                    break;
                                }
                                _16461 = _15760 + ((_9489 * _16308) * _16366);
                                _16460 = _15757 + (((_9489 * _16366) * _15317.xyz) * powr(fast::max(0.0, dot(fast::normalize(_9389 + _3452), _15742)), _15741.w));
                                break;
                            } while(false);
                        }
                        _15759 = _15760;
                        _15756 = _15757;
                    }
                    else
                    {
                        _15759 = float3(0.0);
                        _15756 = float3(0.0);
                    }
                    float3 _15755;
                    float3 _15758;
                    _15758 = _15759;
                    _15755 = _15756;
                    spvUnsafeArray<uint4, 4> _9040;
                    float3 _17288;
                    float3 _17289;
                    for (int _15746 = 0; _15746 < _2966._m0; _15758 = _17289, _15755 = _17288, _15746++)
                    {
                        _9040[0] = _2973._m0[0u];
                        _9040[1] = _2973._m0[1u];
                        _9040[2] = _2973._m0[2u];
                        _9040[3] = _2973._m0[3u];
                        if ((_9040[_15746 >> 7][(_15746 >> 5) & 3] & (1u << uint(_15746 & 31))) != 0u)
                        {
                            float3 _16280;
                            float3 _16281;
                            do
                            {
                                float3 _10090 = _2966._m1[_15746]._m0.xyz - _3447._m0;
                                float _10099 = fast::clamp(1.0 - (length(_10090) / _2966._m1[_15746]._m0.w), 0.0, 1.0);
                                if (_10099 <= 0.0)
                                {
                                    _16281 = _15758;
                                    _16280 = _15755;
                                    break;
                                }
                                float3 _10113 = fast::normalize(_328._m2 * float4(_10090, 0.0)).xyz;
                                float _10128 = dot(_10113, _15742);
                                float _16128;
                                if ((((_1003._m7 & 112) != int(0u)) || ((_1003._m7 & 8) != int(0u))) || (_1003._m14 != 0))
                                {
                                    _16128 = abs(_10128);
                                }
                                else
                                {
                                    _16128 = fast::max(0.0, _10128);
                                }
                                if ((_10099 * _16128) <= 0.0)
                                {
                                    _16281 = _15758;
                                    _16280 = _15755;
                                    break;
                                }
                                float3 _10200 = (_2966._m1[_15746]._m1.xyz * _2966._m1[_15746]._m1.w) * _328._m13;
                                float3 _10213 = powr(fast::max(mix(float3(dot(_10200, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10200, float3(_328._m14)) * _10099, float3(0.0)), float3(2.2000000476837158203125));
                                float _16186;
                                do
                                {
                                    if (_2966._m1[_15746]._m2.x < 0.0)
                                    {
                                        _16186 = 1.0;
                                        break;
                                    }
                                    float2 _10276 = float2(int2(_2285.get_width(), _2285.get_height()));
                                    float2 _10283 = _2966._m1[_15746]._m2 / _10276;
                                    float3 _10293 = _3447._m0 - _2966._m1[_15746]._m0.xyz;
                                    float _10305 = ((_2966._m1[_15746]._m0.w * 3.0) * (length(_10293) / _2966._m1[_15746]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10327 = (_3447._m0 + ((_3447._m1 * _10305) * (1.0 - fast::max(dot(_3447._m1, fast::normalize(-_10293)), 0.0)))) - _2966._m1[_15746]._m0.xyz;
                                    float _10333 = length(_10327) / _2966._m1[_15746]._m0.w;
                                    float3 _10464 = abs(_10327);
                                    float _10466 = _10464.x;
                                    float _10468 = _10464.y;
                                    bool _10469 = _10466 >= _10468;
                                    bool _10477;
                                    if (_10469)
                                    {
                                        _10477 = _10466 >= _10464.z;
                                    }
                                    else
                                    {
                                        _10477 = _10469;
                                    }
                                    int _16131;
                                    if (_10477)
                                    {
                                        _16131 = (_10327.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10503 = _10468 >= _10466;
                                        bool _10511;
                                        if (_10503)
                                        {
                                            _10511 = _10468 >= _10464.z;
                                        }
                                        else
                                        {
                                            _10511 = _10503;
                                        }
                                        int _16133;
                                        if (_10511)
                                        {
                                            _16133 = (_10327.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16133 = (_10327.z > 0.0) ? 4 : 5;
                                        }
                                        _16131 = _16133;
                                    }
                                    float3 _16136;
                                    float3 _16141;
                                    if (_16131 == 0)
                                    {
                                        _16141 = float3(0.0, -1.0, 0.0);
                                        _16136 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16137;
                                        float3 _16142;
                                        if (_16131 == 1)
                                        {
                                            _16142 = float3(0.0, -1.0, 0.0);
                                            _16137 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16138;
                                            float3 _16143;
                                            if (_16131 == 2)
                                            {
                                                _16143 = float3(0.0, 0.0, 1.0);
                                                _16138 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10575 = _16131 == 3;
                                                float3 _16139;
                                                if (_10575)
                                                {
                                                    _16139 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16139 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16131 == 4));
                                                }
                                                _16143 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10575));
                                                _16138 = _16139;
                                            }
                                            _16142 = _16143;
                                            _16137 = _16138;
                                        }
                                        _16141 = _16142;
                                        _16136 = _16137;
                                    }
                                    float2 _10345 = float2(0.5) / _10276;
                                    float2 _10348 = _10283 + _10345;
                                    float2 _10354 = (_10283 + float2(0.03125)) - _10345;
                                    float _10361 = _10099 * fast::clamp(1.0 - (_3457 * 0.00048828125), 0.0, 1.0);
                                    int _16146;
                                    if (_10361 > 0.300000011920928955078125)
                                    {
                                        _16146 = 1;
                                    }
                                    else
                                    {
                                        _16146 = (_10361 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10374 = max(1, (_328._m18 / _16146));
                                    float _16148;
                                    _16148 = 0.0;
                                    float _10448;
                                    for (int _16147 = 0; _16147 < _10374; _16148 = _10448, _16147++)
                                    {
                                        float3 _10420 = _10327 + (((_16136 * ((_8759 * _2552[_16147].x) - (_8757 * _2552[_16147].y))) - (_16141 * ((_8757 * _2552[_16147].x) + (_8759 * _2552[_16147].y)))) * _10305);
                                        float3 _10592 = abs(_10420);
                                        float _10594 = _10592.x;
                                        float _10596 = _10592.y;
                                        bool _10597 = _10594 >= _10596;
                                        bool _10605;
                                        if (_10597)
                                        {
                                            _10605 = _10594 >= _10592.z;
                                        }
                                        else
                                        {
                                            _10605 = _10597;
                                        }
                                        float _16149;
                                        float _16154;
                                        float _16159;
                                        int _16164;
                                        if (_10605)
                                        {
                                            bool _10611 = _10420.x > 0.0;
                                            float _16150;
                                            if (_10611)
                                            {
                                                _16150 = -_10420.z;
                                            }
                                            else
                                            {
                                                _16150 = _10420.z;
                                            }
                                            _16164 = _10611 ? 0 : 1;
                                            _16159 = _10594;
                                            _16154 = -_10420.y;
                                            _16149 = _16150;
                                        }
                                        else
                                        {
                                            bool _10631 = _10596 >= _10594;
                                            bool _10639;
                                            if (_10631)
                                            {
                                                _10639 = _10596 >= _10592.z;
                                            }
                                            else
                                            {
                                                _10639 = _10631;
                                            }
                                            float _16151;
                                            float _16156;
                                            float _16161;
                                            int _16166;
                                            if (_10639)
                                            {
                                                bool _10645 = _10420.y > 0.0;
                                                float _16157;
                                                if (_10645)
                                                {
                                                    _16157 = _10420.z;
                                                }
                                                else
                                                {
                                                    _16157 = -_10420.z;
                                                }
                                                _16166 = _10645 ? 2 : 3;
                                                _16161 = _10596;
                                                _16156 = _16157;
                                                _16151 = _10420.x;
                                            }
                                            else
                                            {
                                                bool _10663 = _10420.z > 0.0;
                                                float _16153;
                                                if (_10663)
                                                {
                                                    _16153 = _10420.x;
                                                }
                                                else
                                                {
                                                    _16153 = -_10420.x;
                                                }
                                                _16166 = _10663 ? 4 : 5;
                                                _16161 = _10592.z;
                                                _16156 = -_10420.y;
                                                _16151 = _16153;
                                            }
                                            _16164 = _16166;
                                            _16159 = _16161;
                                            _16154 = _16156;
                                            _16149 = _16151;
                                        }
                                        float2 _10688 = (float2(_16149, _16154) / float2(2.0 * _16159)) + float2(0.5);
                                        _10688.y = 1.0 - _10688.y;
                                        float3 _10444 = float3(fast::clamp(_10283 + (_10688 * float2(0.03125)), _10348, _10354), _10333);
                                        float _16169;
                                        do
                                        {
                                            if (_16164 == 0)
                                            {
                                                _16169 = _2285.sample_compare(_2285Smplr, _10444.xy, _10333);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16164 == 1)
                                                {
                                                    _16169 = _2296.sample_compare(_2296Smplr, _10444.xy, _10333);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16164 == 2)
                                                    {
                                                        _16169 = _2307.sample_compare(_2307Smplr, _10444.xy, _10333);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16164 == 3)
                                                        {
                                                            _16169 = _2318.sample_compare(_2318Smplr, _10444.xy, _10333);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16164 == 4)
                                                            {
                                                                _16169 = _2329.sample_compare(_2329Smplr, _10444.xy, _10333);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16169 = _2336.sample_compare(_2336Smplr, _10444.xy, _10333);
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
                                        _10448 = _16148 + _16169;
                                    }
                                    _16186 = _16148 / float(_10374);
                                    break;
                                } while(false);
                                if (_16186 <= 0.0)
                                {
                                    _16281 = _15758;
                                    _16280 = _15755;
                                    break;
                                }
                                _16281 = _15758 + ((_10213 * _16128) * _16186);
                                _16280 = _15755 + (((_10213 * _16186) * _15317.xyz) * powr(fast::max(0.0, dot(fast::normalize(_10113 + _3452), _15742)), _15741.w));
                                break;
                            } while(false);
                            _17289 = _16281;
                            _17288 = _16280;
                        }
                        else
                        {
                            _17289 = _15758;
                            _17288 = _15755;
                        }
                    }
                    float3 _15809;
                    do
                    {
                        float4 _10864 = _1405.sample(_1405Smplr, _3447._m7);
                        float3 _10872 = ((_10864.xyz * 2.0) - float3(1.0)) * _328._m15;
                        float _10790 = length(_10872);
                        if (_10790 == 0.0)
                        {
                            _15809 = _15758;
                            break;
                        }
                        float _10816 = _10790 * ((dot(_3447._m3, fast::normalize(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz) * _10872)) < (-0.25)) ? 0.25 : 1.0);
                        if (_10816 == 0.0)
                        {
                            _15809 = _15758;
                            break;
                        }
                        float3 _10832 = (_3447._m0 * 0.0500000007450580596923828125) + float3(float(_328._m11) * 0.0005000000237487256526947021484375);
                        float3 _10887 = floor(_10832);
                        float3 _10890 = _10832 - _10887;
                        float3 _10898 = (_10890 * _10890) * (float3(3.0) - (_10890 * 2.0));
                        float3 _10972 = fract(_10887 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10981 = _10972 + float3(dot(_10972, _10972.yxz + float3(19.1900005340576171875)));
                        float _10983 = _10981.x;
                        float _10985 = _10981.y;
                        float _10988 = _10981.z;
                        float3 _11015 = fract((_10887 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11024 = _11015 + float3(dot(_11015, _11015.yxz + float3(19.1900005340576171875)));
                        float _11026 = _11024.x;
                        float _11028 = _11024.y;
                        float _11031 = _11024.z;
                        float _10912 = _10898.x;
                        float3 _11058 = fract((_10887 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11067 = _11058 + float3(dot(_11058, _11058.yxz + float3(19.1900005340576171875)));
                        float _11069 = _11067.x;
                        float _11071 = _11067.y;
                        float _11074 = _11067.z;
                        float3 _11101 = fract((_10887 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11110 = _11101 + float3(dot(_11101, _11101.yxz + float3(19.1900005340576171875)));
                        float _11112 = _11110.x;
                        float _11114 = _11110.y;
                        float _11117 = _11110.z;
                        float _10930 = _10898.z;
                        float3 _11144 = fract((_10887 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11153 = _11144 + float3(dot(_11144, _11144.yxz + float3(19.1900005340576171875)));
                        float _11155 = _11153.x;
                        float _11157 = _11153.y;
                        float _11160 = _11153.z;
                        float3 _11187 = fract((_10887 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11196 = _11187 + float3(dot(_11187, _11187.yxz + float3(19.1900005340576171875)));
                        float _11198 = _11196.x;
                        float _11200 = _11196.y;
                        float _11203 = _11196.z;
                        float3 _11230 = fract((_10887 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11239 = _11230 + float3(dot(_11230, _11230.yxz + float3(19.1900005340576171875)));
                        float _11241 = _11239.x;
                        float _11243 = _11239.y;
                        float _11246 = _11239.z;
                        float3 _11273 = fract((_10887 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11282 = _11273 + float3(dot(_11273, _11273.yxz + float3(19.1900005340576171875)));
                        float _11284 = _11282.x;
                        float _11286 = _11282.y;
                        float _11289 = _11282.z;
                        float _10967 = mix(mix(mix(dot(_10890, float3(-1.0) + (fract(float3((_10983 + _10985) * _10988, (_10983 + _10988) * _10985, (_10985 + _10988) * _10983)) * 2.0)), dot(_10890 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_11026 + _11028) * _11031, (_11026 + _11031) * _11028, (_11028 + _11031) * _11026)) * 2.0)), _10912), mix(dot(_10890 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11069 + _11071) * _11074, (_11069 + _11074) * _11071, (_11071 + _11074) * _11069)) * 2.0)), dot(_10890 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11112 + _11114) * _11117, (_11112 + _11117) * _11114, (_11114 + _11117) * _11112)) * 2.0)), _10912), _10930), mix(mix(dot(_10890 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11155 + _11157) * _11160, (_11155 + _11160) * _11157, (_11157 + _11160) * _11155)) * 2.0)), dot(_10890 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11198 + _11200) * _11203, (_11198 + _11203) * _11200, (_11200 + _11203) * _11198)) * 2.0)), _10912), mix(dot(_10890 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_11241 + _11243) * _11246, (_11241 + _11246) * _11243, (_11243 + _11246) * _11241)) * 2.0)), dot(_10890 - float3(1.0), float3(-1.0) + (fract(float3((_11284 + _11286) * _11289, (_11284 + _11289) * _11286, (_11286 + _11289) * _11284)) * 2.0)), _10912), _10930), _10898.y);
                        _15809 = _15758 + fast::max(float3(0.0), ((_9196 + _15758) * _10816) * fast::clamp(powr(1.019999980926513671875 - abs(_10967), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _11334 = (_1003._m7 & 112) != int(0u);
                    bool _11338 = (_1003._m7 & 8) != int(0u);
                    bool _11341 = _1003._m14 != 0;
                    float3 _15811;
                    float3 _15812;
                    _15812 = _15809;
                    _15811 = _15755;
                    float3 _17302;
                    float3 _17303;
                    float _17448;
                    float _16041;
                    for (int _15810 = 0; _15810 < _328._m27; _16041 = _17448, _15812 = _17303, _15811 = _17302, _15810++)
                    {
                        float3 _11361 = fast::normalize(_328._m2 * float4(_328._m29[_15810]._m0.xyz, 0.0)).xyz;
                        float _11365 = dot(_11361, _15742);
                        float _16009;
                        if ((_11334 || _11338) || _11341)
                        {
                            _16009 = abs(_11365);
                        }
                        else
                        {
                            _16009 = fast::max(0.0, _11365);
                        }
                        if (_16009 <= 0.0)
                        {
                            _17448 = _16041;
                            _17303 = _15812;
                            _17302 = _15811;
                            continue;
                        }
                        float _16057;
                        if (_328._m29[_15810]._m5 > 0.0)
                        {
                            float _11480 = mix(1.0, _1740.sample(_1740Smplr, (((_3447._m0.xy + (_328._m41.xy * (_328._m41.z - _3447._m0.z))) - _328._m40.xy) * _328._m40.zw), level(0.0)).x, _328._m29[_15810]._m5 * fast::clamp(1.0 - ((_3447._m0.z - _328._m41.z) * _328._m41.w), 0.0, 1.0));
                            if (_11480 <= 0.0)
                            {
                                _17448 = _16041;
                                _17303 = _15812;
                                _17302 = _15811;
                                continue;
                            }
                            _16057 = _11480;
                        }
                        else
                        {
                            _16057 = 1.0;
                        }
                        float _16036;
                        do
                        {
                            if (_328._m29[_15810]._m3 == 0)
                            {
                                _16036 = 1.0;
                                break;
                            }
                            float2 _11532 = float2(1.0) / float2(int3(_1855.get_width(), _1855.get_height(), _1855.get_array_size()).xy);
                            bool _16028;
                            float _16037;
                            int _16012 = 0;
                            for (;;)
                            {
                                if (_16012 < _328._m29[_15810]._m3)
                                {
                                    int _11615 = _16012 / 4;
                                    int _11617 = spvSMod(_16012, 4);
                                    float4 _11633 = _328._m29[_15810]._m7[_16012] * float4(_3447._m0 + (_9142 * _328._m29[_15810]._m2[_11615][_11617]), 1.0);
                                    float _11636 = _11633.x * 0.5;
                                    float _11637 = _11636 + 0.5;
                                    float _11640 = _11633.y * 0.5;
                                    float _11641 = 0.5 - _11640;
                                    float _11643 = _11633.z;
                                    float3 _11644 = float3(_11637, _11641, _11643);
                                    float _11660 = _11532.x * 2.0;
                                    float _11661 = fast::min(fast::min(_11637, _11641), fast::min(0.5 - _11636, _11640 + 0.5)) - _11660;
                                    if ((isunordered(_11661, 0.0) || _11661 < 0.0))
                                    {
                                        _16012++;
                                        continue;
                                    }
                                    float _11709 = float(_328._m29[_15810]._m4 + _16012);
                                    int _16013;
                                    float _16014;
                                    _16014 = 0.0;
                                    _16013 = -1;
                                    float _16035;
                                    for (; _16013 <= 1; _16014 = _16035, _16013++)
                                    {
                                        _16035 = _16014;
                                        for (int _16033 = -1; _16033 <= 1; )
                                        {
                                            float4 _11736 = float4(_11644.xy + (float2(float(_16013), float(_16033)) * _11532), _11709, _11643);
                                            _16035 += _1855.sample_compare(_1855Smplr, _11736.xy, uint(rint(_11736.z)), _11643);
                                            _16033++;
                                            continue;
                                        }
                                    }
                                    float _11750 = _16014 * 0.111111111938953399658203125;
                                    int _11681 = _16012 + 1;
                                    bool _11687 = _328._m29[_15810]._m6 > 0.0;
                                    float _16015;
                                    if ((_11681 == _328._m29[_15810]._m3) && _11687)
                                    {
                                        _16015 = mix(1.0, _11750, fast::clamp(_11661 / _328._m29[_15810]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _16015 = _11750;
                                    }
                                    float _11557 = _11661 * 10.0;
                                    bool _11559 = _11557 < 1.0;
                                    bool _11566;
                                    if (_11559)
                                    {
                                        _11566 = _11681 < _328._m29[_15810]._m3;
                                    }
                                    else
                                    {
                                        _11566 = _11559;
                                    }
                                    float _16025;
                                    if (_11566)
                                    {
                                        float4 _11775 = _328._m29[_15810]._m7[_11681] * float4(_3447._m0 + (_9142 * _328._m29[_15810]._m2[_11681 / 4][spvSMod(_11681, 4)]), 1.0);
                                        float _11778 = _11775.x * 0.5;
                                        float _11779 = _11778 + 0.5;
                                        float _11782 = _11775.y * 0.5;
                                        float _11783 = 0.5 - _11782;
                                        float _11785 = _11775.z;
                                        float3 _11786 = float3(_11779, _11783, _11785);
                                        float _11803 = fast::min(fast::min(_11779, _11783), fast::min(0.5 - _11778, _11782 + 0.5)) - _11660;
                                        float _16026;
                                        if (_11803 >= 0.0)
                                        {
                                            float _11851 = float(_328._m29[_15810]._m4 + _11681);
                                            int _16020;
                                            float _16021;
                                            _16021 = 0.0;
                                            _16020 = -1;
                                            float _16032;
                                            for (; _16020 <= 1; _16021 = _16032, _16020++)
                                            {
                                                _16032 = _16021;
                                                for (int _16030 = -1; _16030 <= 1; )
                                                {
                                                    float4 _11878 = float4(_11786.xy + (float2(float(_16020), float(_16030)) * _11532), _11851, _11785);
                                                    _16032 += _1855.sample_compare(_1855Smplr, _11878.xy, uint(rint(_11878.z)), _11785);
                                                    _16030++;
                                                    continue;
                                                }
                                            }
                                            float _11892 = _16021 * 0.111111111938953399658203125;
                                            float _16022;
                                            if (((_16012 + 2) == _328._m29[_15810]._m3) && _11687)
                                            {
                                                _16022 = mix(1.0, _11892, fast::clamp(_11803 / _328._m29[_15810]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _16022 = _11892;
                                            }
                                            _16026 = mix(_16022, _16015, _11557);
                                        }
                                        else
                                        {
                                            float _16027;
                                            if (_11687)
                                            {
                                                _16027 = mix(1.0, _16015, _11557);
                                            }
                                            else
                                            {
                                                _16027 = _16015;
                                            }
                                            _16026 = _16027;
                                        }
                                        _16025 = _16026;
                                    }
                                    else
                                    {
                                        _16025 = _16015;
                                    }
                                    _16037 = _16025;
                                    _16028 = true;
                                    break;
                                }
                                else
                                {
                                    _16037 = _16041;
                                    _16028 = false;
                                    break;
                                }
                            }
                            if (_16028)
                            {
                                _16036 = _16037;
                                break;
                            }
                            _16036 = 1.0;
                            break;
                        } while(false);
                        float _11407 = _16057 * _16036;
                        if (_11407 <= 0.0)
                        {
                            _17448 = _16036;
                            _17303 = _15812;
                            _17302 = _15811;
                            continue;
                        }
                        float3 _11912 = (_328._m29[_15810]._m1.xyz * _328._m29[_15810]._m1.w) * _328._m13;
                        float3 _11925 = powr(fast::max(mix(float3(dot(_11912, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11912, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        _17448 = _16036;
                        _17303 = _15812 + ((_11925 * _16009) * _11407);
                        _17302 = _15811 + (((_11925 * _11407) * _15317.xyz) * powr(fast::max(0.0, dot(fast::normalize(_11361 + _3452), _15742)), _15741.w));
                    }
                    _15819 = _15811;
                    _15814 = _15812;
                    _15813 = _9196;
                }
                else
                {
                    _15819 = float3(0.0);
                    _15814 = float3(0.0);
                    _15813 = float3(0.0);
                }
                float3 _15828;
                float3 _15829;
                float3 _15830;
                if (_8745 > 0.0)
                {
                    float3 _8783 = float3(_8745);
                    bool _11977;
                    if (_3467)
                    {
                        _11977 = (_1003._m7 & 120) == 0;
                    }
                    else
                    {
                        _11977 = _3467;
                    }
                    float3 _11980 = fast::normalize(_3447._m1);
                    float3 _15816;
                    _15816 = float3(0.0);
                    float3 _17304;
                    for (int _15815 = 0; _15815 < _328._m27; _15816 = _17304, _15815++)
                    {
                        float _11993 = dot(_328._m29[_15815]._m0.xyz, _11980);
                        float _15987;
                        if (_11977)
                        {
                            _15987 = fast::max(0.0, _11993);
                        }
                        else
                        {
                            _15987 = abs(_11993);
                        }
                        if (_15987 <= 0.0)
                        {
                            _17304 = _15816;
                            continue;
                        }
                        float _15989;
                        if (_328._m29[_15815]._m5 > 0.0)
                        {
                            _15989 = mix(1.0, _1740.sample(_1740Smplr, (((_3447._m0.xy + (_328._m41.xy * (_328._m41.z - _3447._m0.z))) - _328._m40.xy) * _328._m40.zw), level(0.0)).x, _328._m29[_15815]._m5 * fast::clamp(1.0 - ((_3447._m0.z - _328._m41.z) * _328._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _15989 = 1.0;
                        }
                        float _16002;
                        if (_15989 > 0.0)
                        {
                            float _15992;
                            do
                            {
                                int _12109 = _328._m29[_15815]._m3 - 1;
                                if (_12109 < 0)
                                {
                                    _15992 = 1.0;
                                    break;
                                }
                                float4 _12190 = _328._m29[_15815]._m7[_12109] * float4(_3447._m0 + (_11980 * _328._m29[_15815]._m2[_12109 / 4][spvSMod(_12109, 4)]), 1.0);
                                float _12193 = _12190.x * 0.5;
                                float _12194 = _12193 + 0.5;
                                float _12197 = _12190.y * 0.5;
                                float _12198 = 0.5 - _12197;
                                float _12200 = _12190.z;
                                float _12218 = fast::min(fast::min(_12194, _12198), fast::min(0.5 - _12193, _12197 + 0.5)) - ((float2(1.0) / float2(int3(_1855.get_width(), _1855.get_height(), _1855.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_12218, 0.0) || _12218 < 0.0))
                                {
                                    _15992 = 1.0;
                                    break;
                                }
                                float4 _12145 = float4(_12194, _12198, float(_328._m29[_15815]._m4 + _12109), _12200);
                                float _12147 = _1855.sample_compare(_1855Smplr, _12145.xy, uint(rint(_12145.z)), _12200);
                                float _15991;
                                if (_328._m29[_15815]._m6 > 0.0)
                                {
                                    _15991 = mix(1.0, _12147, fast::clamp(_12218 / _328._m29[_15815]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _15991 = _12147;
                                }
                                _15992 = _15991;
                                break;
                            } while(false);
                            _16002 = _15989 * _15992;
                        }
                        else
                        {
                            _16002 = _15989;
                        }
                        float3 _12240 = (_328._m29[_15815]._m1.xyz * _328._m29[_15815]._m1.w) * _328._m13;
                        _17304 = _15816 + ((powr(fast::max(mix(float3(dot(_12240, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12240, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _15987) * _16002);
                    }
                    _15830 = mix(_15813, _3447._m9, _8783);
                    _15829 = mix(_15814, _3447._m10 + _15816, _8783);
                    _15828 = _15819 * (1.0 - _8745);
                }
                else
                {
                    _15830 = _15813;
                    _15829 = _15814;
                    _15828 = _15819;
                }
                float _15878;
                do
                {
                    if (_328._m43.x <= 0.0)
                    {
                        _15878 = 1.0;
                        break;
                    }
                    float4 _12280 = _328._m42 * float4(_3447._m0, 1.0);
                    float _12282 = _12280.w;
                    if (_12282 > 0.0)
                    {
                        float2 _12299 = float2(((_12280.x / _12282) * 0.5) + 0.5, 0.5 - ((_12280.y / _12282) * 0.5));
                        bool _12302 = all(_12299 >= float2(0.0));
                        bool _12308;
                        if (_12302)
                        {
                            _12308 = all(_12299 <= float2(1.0));
                        }
                        else
                        {
                            _12308 = _12302;
                        }
                        if (_12308)
                        {
                            float4 _12312 = _1488.sample(_1488Smplr, _12299, level(0.0));
                            if (abs(_12312.y - _12282) < ((0.02999999932944774627685546875 * _12282) + 0.0500000007450580596923828125))
                            {
                                _15878 = _12312.x;
                                break;
                            }
                        }
                    }
                    float _15877;
                    if (gl_FragCoord.z >= 0.89999997615814208984375)
                    {
                        _15877 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                    }
                    else
                    {
                        _15877 = gl_FragCoord.z;
                    }
                    float _12358 = (_328._m9.x * _328._m9.y) / ((_15877 * (_328._m9.y - _328._m9.x)) + _328._m9.x);
                    float4 _12367 = _1488.sample(_1488Smplr, (gl_FragCoord.xy / float2(_328._m0.zw)), level(0.0));
                    if (abs(_12367.y - _12358) < ((0.02999999932944774627685546875 * _12358) + 0.0500000007450580596923828125))
                    {
                        _15878 = _12367.x;
                        break;
                    }
                    _15878 = 1.0;
                    break;
                } while(false);
                float4 _3754 = out.m_3441;
                float3 _12404 = powr(fast::max((powr(fast::max(_3754.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), ((_15830 * (1.0 - (in.m_3383 * _328._m16))) * _15878) + _15829, float3(_1003._m19))) + (_15828 * _1003._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3441.x = _12404.x;
                out.m_3441.y = _12404.y;
                out.m_3441.z = _12404.z;
            }
            if ((_1003._m14 & 262144) == 262144)
            {
                float4 _3780 = out.m_3441;
                float3 _3782 = _3780.xyz + (_15613.xyz * _1003._m20);
                out.m_3441.x = _3782.x;
                out.m_3441.y = _3782.y;
                out.m_3441.z = _3782.z;
            }
            float4 _3790 = out.m_3441;
            float4 _15985;
            do
            {
                float _12537 = _328._m6.w * _328._m34;
                float3 _12611 = transpose(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz)) * _328._m2[3].xyz;
                float3 _12612 = -_12611;
                float _12564 = _12612.z;
                float _12568 = fast::min(_12564, _3447._m0.z);
                float _12572 = fast::max(_12564, _3447._m0.z);
                float _12575 = _12572 - _12568;
                float _15962;
                if (_12575 > 1.0)
                {
                    _15962 = ((fast::min(_12572, _328._m35) - fast::min(_12568, _328._m35)) + (_328._m37 * (exp((-fast::max(fast::max(_12568, _328._m35) - _328._m35, 0.0)) / _328._m37) - exp((-fast::max(fast::max(_12572, _328._m35) - _328._m35, 0.0)) / _328._m37)))) / _12575;
                }
                else
                {
                    _15962 = exp((-fast::max((0.5 * (_12568 + _12572)) - _328._m35, 0.0)) / _328._m37);
                }
                float _12551 = _12537 * smoothstep(_328._m7.x, fast::max(_328._m7.y, _328._m7.x + 1.0), _3457 * mix(_15962, 1.0, _328._m36));
                float _15967;
                do
                {
                    if (_328._m6.w <= 0.0)
                    {
                        _15967 = 0.0;
                        break;
                    }
                    float _15963;
                    do
                    {
                        if (_328._m28.y <= 0.0)
                        {
                            _15963 = 0.0;
                            break;
                        }
                        _15963 = smoothstep(_328._m28.x, fast::max(_328._m28.y, _328._m28.x + 1.0), distance(_12612, _3447._m0));
                        break;
                    } while(false);
                    float _15966;
                    do
                    {
                        if (_328._m7.w <= 0.0)
                        {
                            _15966 = 0.0;
                            break;
                        }
                        float _15965;
                        _15965 = 0.0;
                        for (int _15964 = 0; _15964 < 16; )
                        {
                            float2 _12779 = mix(_12612.xy, _3447._m0.xy, float2((float(_15964) + 0.5) * 0.0625));
                            float2 _12790 = fast::min(_12779 - _328._m8.xy, _328._m8.zw - _12779);
                            _15965 += (1.0 - smoothstep(0.0, _328._m7.w, fast::min(_12790.x, _12790.y)));
                            _15964++;
                            continue;
                        }
                        _15966 = 1.0 - exp(-(((_15965 * 0.375) * distance(_12612.xy, _3447._m0.xy)) / _328._m7.w));
                        break;
                    } while(false);
                    _15967 = _328._m6.w * fast::max(_15963, _15966);
                    break;
                } while(false);
                float _15974;
                if ((_1003._m14 & 16777216) == 16777216)
                {
                    _15974 = 1.0 - smoothstep(_1003._m24, _1003._m25, _3457);
                }
                else
                {
                    _15974 = 1.0;
                }
                if ((_1003._m14 & 67108864) == 67108864)
                {
                    float3 _12446 = mix(_3790.xyz, _328._m6.xyz, float3(_12551));
                    float4 _15564;
                    _15564.x = _12446.x;
                    _15564.y = _12446.y;
                    _15564.z = _12446.z;
                    float3 _12830 = fast::normalize(_3447._m0 + _12611);
                    float4 _12864 = _901.sample(_901Smplr, float3(-_12830.x, _12830.yz));
                    float _12887 = fast::max(dot(_12830, _328._m31.xyz), 0.0);
                    float _12891 = 1.0 - abs(_12830.z);
                    float _15980;
                    do
                    {
                        if (_328._m7.z <= 0.0)
                        {
                            _15980 = 0.0;
                            break;
                        }
                        float3 _12946 = fast::normalize(_12830);
                        float _12948 = _12946.z;
                        float _15979;
                        if (_12948 > 0.0)
                        {
                            _15979 = fast::clamp((fast::max(_328._m35 - _12564, 0.0) + (_328._m37 * exp((-fast::max(fast::max(_12564, _328._m35) - _328._m35, 0.0)) / _328._m37))) / (_12948 * _328._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15979 = 1.0;
                        }
                        _15980 = (_12537 * (1.0 - smoothstep(0.0, _328._m7.z, _12948))) * mix(_15979, 1.0, _328._m36);
                        break;
                    } while(false);
                    _15985 = float4(mix(_15564.xyz, mix((_12864.xyz * _328._m30.xyz) + (_328._m33.xyz * ((((((_12887 * _12887) * _12887) * _12887) * _12891) * _12891) + (0.5 * powr(_12887, 64.0)))), _328._m6.xyz, float3(fast::max(_15980, _328._m6.w * _328._m30.w))), float3(_15967)), _3790.w * _15974);
                    break;
                }
                float4 _15986;
                if (_1003._m26 < 0.0)
                {
                    if (_15974 < 0.5)
                    {
                        discard_fragment();
                    }
                    float3 _12487 = mix(_3790.xyz, _328._m6.xyz, float3(_12551));
                    float4 _15586 = _3790;
                    _15586.x = _12487.x;
                    _15586.y = _12487.y;
                    _15586.z = _12487.z;
                    float3 _13031 = fast::normalize(_3447._m0 + _12611);
                    float4 _13065 = _901.sample(_901Smplr, float3(-_13031.x, _13031.yz));
                    float _13088 = fast::max(dot(_13031, _328._m31.xyz), 0.0);
                    float _13092 = 1.0 - abs(_13031.z);
                    float _15976;
                    do
                    {
                        if (_328._m7.z <= 0.0)
                        {
                            _15976 = 0.0;
                            break;
                        }
                        float3 _13147 = fast::normalize(_13031);
                        float _13149 = _13147.z;
                        float _15975;
                        if (_13149 > 0.0)
                        {
                            _15975 = fast::clamp((fast::max(_328._m35 - _12564, 0.0) + (_328._m37 * exp((-fast::max(fast::max(_12564, _328._m35) - _328._m35, 0.0)) / _328._m37))) / (_13149 * _328._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15975 = 1.0;
                        }
                        _15976 = (_12537 * (1.0 - smoothstep(0.0, _328._m7.z, _13149))) * mix(_15975, 1.0, _328._m36);
                        break;
                    } while(false);
                    float3 _12500 = mix(_15586.xyz, mix((_13065.xyz * _328._m30.xyz) + (_328._m33.xyz * ((((((_13088 * _13088) * _13088) * _13088) * _13092) * _13092) + (0.5 * powr(_13088, 64.0)))), _328._m6.xyz, float3(fast::max(_15976, _328._m6.w * _328._m30.w))), float3(_15967));
                    float4 _15599 = _15586;
                    _15599.x = _12500.x;
                    _15599.y = _12500.y;
                    _15599.z = _12500.z;
                    _15986 = _15599;
                }
                else
                {
                    _15986 = mix(float4(_1003._m26, _1003._m26, _1003._m26, _1003._m27), _3790, float4(((1.0 - _12551) * (1.0 - _15967)) * _15974));
                }
                _15985 = _15986;
                break;
            } while(false);
            out.m_3441 = _15985;
        }
        if (_328._m26 == 1)
        {
            float3 _16787;
            do
            {
                int3 _13276 = clamp(int3(floor(((_3447._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                int _13303 = (((((_13276.z * int(_328._m5._m3.y)) + _13276.y) * int(_328._m5._m3.x)) + _13276.x) * 2) + 1;
                if (_1331._m0[_13303] < 3)
                {
                    _16787 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1331._m0[_13303] < 6)
                    {
                        _16787 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1331._m0[_13303] < 9)
                        {
                            _16787 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _16787 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3441.x = _16787.x;
            out.m_3441.y = _16787.y;
            out.m_3441.z = _16787.z;
        }
        break;
    } while(false);
    return out;
}

