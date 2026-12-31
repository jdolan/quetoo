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

constant float _15611 = {};
constant float4 _17682 = {};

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
            float3 _3904 = float3(_3447._m6, 0.0);
            float4 _3905 = _978.sample(_978Smplr, _3904.xy, uint(rint(_3904.z)));
            float4 _16470;
            do
            {
                if (int3(_978.get_width(), _978.get_height(), _978.get_array_size()).z < 4)
                {
                    _16470 = float4(0.0);
                    break;
                }
                float3 _3922 = float3(_3447._m6, 3.0);
                _16470 = _978.sample(_978Smplr, _3922.xy, uint(rint(_3922.z)));
                break;
            } while(false);
            float3 _3487 = _3905.xyz * (1.0 - _16470.w);
            _3905.x = _3487.x;
            _3905.y = _3487.y;
            _3905.z = _3487.z;
            float3 _3506 = _3905.xyz + ((_1003._m33[0] * _16470.x).xyz * _16470.w);
            float4 _14970 = _3905;
            _14970.x = _3506.x;
            _14970.y = _3506.y;
            _14970.z = _3506.z;
            float3 _3525 = _14970.xyz + ((_1003._m33[1] * _16470.y).xyz * _16470.w);
            float4 _14978 = _14970;
            _14978.x = _3525.x;
            _14978.y = _3525.y;
            _14978.z = _3525.z;
            float3 _3544 = _14978.xyz + ((_1003._m33[2] * _16470.z).xyz * _16470.w);
            float4 _14986 = _14978;
            _14986.x = _3544.x;
            _14986.y = _3544.y;
            _14986.z = _3544.z;
            float4 _16474;
            if (_328._m26 == 2)
            {
                float3 _16472;
                do
                {
                    int3 _3985 = clamp(int3(floor(((_3447._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                    int _4012 = (((((_3985.z * int(_328._m5._m3.y)) + _3985.y) * int(_328._m5._m3.x)) + _3985.x) * 2) + 1;
                    if (_1331._m0[_4012] < 3)
                    {
                        _16472 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1331._m0[_4012] < 6)
                        {
                            _16472 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1331._m0[_4012] < 9)
                            {
                                _16472 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _16472 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _3934 = _16472 * (0.5 + dot(_14986.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _14995 = _14986;
                _14995.x = _3934.x;
                _14995.y = _3934.y;
                _14995.z = _3934.z;
                _16474 = _14995;
            }
            else
            {
                _16474 = _14986;
            }
            out.m_3441 = _16474 * _3447._m8;
            float _4057 = fast::clamp((_3457 - _328._m17) * 0.0078125, 0.0, 1.0);
            float3 _16597;
            float3 _16598;
            float3 _16603;
            if (_4057 < 1.0)
            {
                float4 _16525;
                float3 _16526;
                if ((_1003._m14 & 131072) == 131072)
                {
                    _16526 = fast::normalize(_3447._m3);
                    _16525 = float4(_16474.xyz, powr(1.0 + _1003._m11, 4.0));
                }
                else
                {
                    float3 _4189 = float3(_3447._m6, 1.0);
                    float3 _4200 = float3(_1003._m9, _1003._m9, 1.0);
                    float3 _4224 = float3(_3447._m6, 2.0);
                    float4 _4225 = _978.sample(_978Smplr, _4224.xy, uint(rint(_4224.z)));
                    float2 _4257;
                    _4257.x = _978.calculate_clamped_lod(_978Smplr, _3447._m6);
                    _4257.y = _978.calculate_unclamped_lod(_978Smplr, _3447._m6);
                    float _4279 = powr(1.0 + (_1003._m11 * _4225.w), 4.0);
                    _16526 = fast::normalize(float3x3(_3447._m4, _3447._m5, _3447._m3) * (((_978.sample(_978Smplr, _4189.xy, uint(rint(_4189.z))).xyz * 2.0) - float3(1.0)) * _4200));
                    _16525 = float4(_4225.xyz * _1003._m10, _4279 * fast::min(1.0 / (1.0 + (_4279 * ((1.0 / fast::clamp(length(((_978.sample(_978Smplr, _4189.xy, uint(rint(_4189.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _4200), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_4279 * ((1.0 / fast::clamp(length(((_978.sample(_978Smplr, _4189.xy, uint(rint(_4189.z)), level(fast::max(1.0, _4257.x))).xyz * 2.0) - float3(1.0)) * _4200), 0.0, 1.0)) - 1.0)))));
                }
                float3 _4331 = powr(fast::max(_16525.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _15010;
                _15010.x = _4331.x;
                _15010.y = _4331.y;
                _15010.z = _4331.z;
                float _4339 = fract(sin(dot(_3447._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _4069 = sin(_4339);
                float _4071 = cos(_4339);
                float3 _4454 = fast::normalize(_3447._m1);
                float _4475 = 0.5 * _4454.z;
                float4 _4513 = _1420.sample(_1420Smplr, _3447._m7);
                float4 _4520 = _1420.sample(_1420Smplr, _3447._m7);
                float _4485 = fast::max(0.25, _4513.y) * (1.0 - (_4520.x * _328._m16));
                float3 _16528;
                _16528 = float3(0.0);
                for (int _16527 = 0; _16527 < _328._m27; )
                {
                    float3 _4573 = (_328._m29[_16527]._m1.xyz * _328._m29[_16527]._m1.w) * _328._m13;
                    _16528 += (powr(fast::max(mix(float3(dot(_4573, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4573, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_328._m29[_16527]._m0.z, 0.0));
                    _16527++;
                    continue;
                }
                float3 _4508 = (powr(fast::max((powr(float3(2.0) + _901.sample(_901Smplr, _4454, level(6.0)).xyz, float3(2.0)) * float3(_328._m12)) * _4485, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _4475)) + (((_16528 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4485), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _4475));
                float3 _16540;
                float3 _16543;
                if (_328._m23 == 0)
                {
                    int3 _4614 = clamp(int3(floor(((_3447._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                    int _4635 = ((((_4614.z * int(_328._m5._m3.y)) + _4614.y) * int(_328._m5._m3.x)) + _4614.x) * 2;
                    int _4641 = _4635 + 1;
                    float3 _16541;
                    float3 _16544;
                    _16544 = float3(0.0);
                    _16541 = float3(0.0);
                    float3 _17224;
                    float3 _17225;
                    for (int _16529 = 0; _16529 < _1331._m0[_4641]; _16544 = _17225, _16541 = _17224, _16529++)
                    {
                        int _4384 = _1331._m0[_4635] + _16529;
                        do
                        {
                            float3 _4678 = _2936._m1[_1348._m0[_4384]]._m0.xyz - _3447._m0;
                            float _4687 = fast::clamp(1.0 - (length(_4678) / _2936._m1[_1348._m0[_4384]]._m0.w), 0.0, 1.0);
                            if (_4687 <= 0.0)
                            {
                                _17225 = _16544;
                                _17224 = _16541;
                                break;
                            }
                            float3 _4701 = fast::normalize(_328._m2 * float4(_4678, 0.0)).xyz;
                            float _4716 = dot(_4701, _16526);
                            float _17072;
                            if ((((_1003._m7 & 112) != int(0u)) || ((_1003._m7 & 8) != int(0u))) || (_1003._m14 != 0))
                            {
                                _17072 = abs(_4716);
                            }
                            else
                            {
                                _17072 = fast::max(0.0, _4716);
                            }
                            if ((_4687 * _17072) <= 0.0)
                            {
                                _17225 = _16544;
                                _17224 = _16541;
                                break;
                            }
                            float3 _4788 = (_2936._m1[_1348._m0[_4384]]._m1.xyz * _2936._m1[_1348._m0[_4384]]._m1.w) * _328._m13;
                            float3 _4801 = powr(fast::max(mix(float3(dot(_4788, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4788, float3(_328._m14)) * _4687, float3(0.0)), float3(2.2000000476837158203125));
                            float _17130;
                            do
                            {
                                if (_2936._m1[_1348._m0[_4384]]._m2.x < 0.0)
                                {
                                    _17130 = 1.0;
                                    break;
                                }
                                float2 _4864 = float2(int2(_2285.get_width(), _2285.get_height()));
                                float2 _4871 = _2936._m1[_1348._m0[_4384]]._m2 / _4864;
                                float3 _4881 = _3447._m0 - _2936._m1[_1348._m0[_4384]]._m0.xyz;
                                float _4893 = ((_2936._m1[_1348._m0[_4384]]._m0.w * 3.0) * (length(_4881) / _2936._m1[_1348._m0[_4384]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _4915 = (_3447._m0 + ((_3447._m1 * _4893) * (1.0 - fast::max(dot(_3447._m1, fast::normalize(-_4881)), 0.0)))) - _2936._m1[_1348._m0[_4384]]._m0.xyz;
                                float _4921 = length(_4915) / _2936._m1[_1348._m0[_4384]]._m0.w;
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
                                int _17075;
                                if (_5065)
                                {
                                    _17075 = (_4915.x > 0.0) ? 0 : 1;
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
                                    int _17077;
                                    if (_5099)
                                    {
                                        _17077 = (_4915.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17077 = (_4915.z > 0.0) ? 4 : 5;
                                    }
                                    _17075 = _17077;
                                }
                                float3 _17080;
                                float3 _17085;
                                if (_17075 == 0)
                                {
                                    _17085 = float3(0.0, -1.0, 0.0);
                                    _17080 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17081;
                                    float3 _17086;
                                    if (_17075 == 1)
                                    {
                                        _17086 = float3(0.0, -1.0, 0.0);
                                        _17081 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17082;
                                        float3 _17087;
                                        if (_17075 == 2)
                                        {
                                            _17087 = float3(0.0, 0.0, 1.0);
                                            _17082 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5163 = _17075 == 3;
                                            float3 _17083;
                                            if (_5163)
                                            {
                                                _17083 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17083 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17075 == 4));
                                            }
                                            _17087 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5163));
                                            _17082 = _17083;
                                        }
                                        _17086 = _17087;
                                        _17081 = _17082;
                                    }
                                    _17085 = _17086;
                                    _17080 = _17081;
                                }
                                float2 _4933 = float2(0.5) / _4864;
                                float2 _4936 = _4871 + _4933;
                                float2 _4942 = (_4871 + float2(0.03125)) - _4933;
                                float _4949 = _4687 * fast::clamp(1.0 - (_3457 * 0.00048828125), 0.0, 1.0);
                                int _17090;
                                if (_4949 > 0.300000011920928955078125)
                                {
                                    _17090 = 1;
                                }
                                else
                                {
                                    _17090 = (_4949 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _4962 = max(1, (_328._m18 / _17090));
                                float _17092;
                                _17092 = 0.0;
                                float _5036;
                                for (int _17091 = 0; _17091 < _4962; _17092 = _5036, _17091++)
                                {
                                    float3 _5008 = _4915 + (((_17080 * ((_4071 * _2552[_17091].x) - (_4069 * _2552[_17091].y))) - (_17085 * ((_4069 * _2552[_17091].x) + (_4071 * _2552[_17091].y)))) * _4893);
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
                                    float _17093;
                                    float _17098;
                                    float _17103;
                                    int _17108;
                                    if (_5193)
                                    {
                                        bool _5199 = _5008.x > 0.0;
                                        float _17094;
                                        if (_5199)
                                        {
                                            _17094 = -_5008.z;
                                        }
                                        else
                                        {
                                            _17094 = _5008.z;
                                        }
                                        _17108 = _5199 ? 0 : 1;
                                        _17103 = _5182;
                                        _17098 = -_5008.y;
                                        _17093 = _17094;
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
                                        float _17095;
                                        float _17100;
                                        float _17105;
                                        int _17110;
                                        if (_5227)
                                        {
                                            bool _5233 = _5008.y > 0.0;
                                            float _17101;
                                            if (_5233)
                                            {
                                                _17101 = _5008.z;
                                            }
                                            else
                                            {
                                                _17101 = -_5008.z;
                                            }
                                            _17110 = _5233 ? 2 : 3;
                                            _17105 = _5184;
                                            _17100 = _17101;
                                            _17095 = _5008.x;
                                        }
                                        else
                                        {
                                            bool _5251 = _5008.z > 0.0;
                                            float _17097;
                                            if (_5251)
                                            {
                                                _17097 = _5008.x;
                                            }
                                            else
                                            {
                                                _17097 = -_5008.x;
                                            }
                                            _17110 = _5251 ? 4 : 5;
                                            _17105 = _5180.z;
                                            _17100 = -_5008.y;
                                            _17095 = _17097;
                                        }
                                        _17108 = _17110;
                                        _17103 = _17105;
                                        _17098 = _17100;
                                        _17093 = _17095;
                                    }
                                    float2 _5276 = (float2(_17093, _17098) / float2(2.0 * _17103)) + float2(0.5);
                                    _5276.y = 1.0 - _5276.y;
                                    float3 _5032 = float3(fast::clamp(_4871 + (_5276 * float2(0.03125)), _4936, _4942), _4921);
                                    float _17113;
                                    do
                                    {
                                        if (_17108 == 0)
                                        {
                                            _17113 = _2285.sample_compare(_2285Smplr, _5032.xy, _4921);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17108 == 1)
                                            {
                                                _17113 = _2296.sample_compare(_2296Smplr, _5032.xy, _4921);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17108 == 2)
                                                {
                                                    _17113 = _2307.sample_compare(_2307Smplr, _5032.xy, _4921);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17108 == 3)
                                                    {
                                                        _17113 = _2318.sample_compare(_2318Smplr, _5032.xy, _4921);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17108 == 4)
                                                        {
                                                            _17113 = _2329.sample_compare(_2329Smplr, _5032.xy, _4921);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17113 = _2336.sample_compare(_2336Smplr, _5032.xy, _4921);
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
                                    _5036 = _17092 + _17113;
                                }
                                _17130 = _17092 / float(_4962);
                                break;
                            } while(false);
                            if (_17130 <= 0.0)
                            {
                                _17225 = _16544;
                                _17224 = _16541;
                                break;
                            }
                            _17225 = _16544 + ((_4801 * _17072) * _17130);
                            _17224 = _16541 + (((_4801 * _17130) * _15010.xyz) * powr(fast::max(0.0, dot(fast::normalize(_4701 + _3452), _16526)), _16525.w));
                            break;
                        } while(false);
                    }
                    _16543 = _16544;
                    _16540 = _16541;
                }
                else
                {
                    _16543 = float3(0.0);
                    _16540 = float3(0.0);
                }
                float3 _16539;
                float3 _16542;
                _16542 = _16543;
                _16539 = _16540;
                spvUnsafeArray<uint4, 4> _4352;
                float3 _17417;
                float3 _17418;
                for (int _16530 = 0; _16530 < _2966._m0; _16542 = _17418, _16539 = _17417, _16530++)
                {
                    _4352[0] = _2973._m0[0u];
                    _4352[1] = _2973._m0[1u];
                    _4352[2] = _2973._m0[2u];
                    _4352[3] = _2973._m0[3u];
                    if ((_4352[_16530 >> 7][(_16530 >> 5) & 3] & (1u << uint(_16530 & 31))) != 0u)
                    {
                        float3 _17044;
                        float3 _17045;
                        do
                        {
                            float3 _5402 = _2966._m1[_16530]._m0.xyz - _3447._m0;
                            float _5411 = fast::clamp(1.0 - (length(_5402) / _2966._m1[_16530]._m0.w), 0.0, 1.0);
                            if (_5411 <= 0.0)
                            {
                                _17045 = _16542;
                                _17044 = _16539;
                                break;
                            }
                            float3 _5425 = fast::normalize(_328._m2 * float4(_5402, 0.0)).xyz;
                            float _5440 = dot(_5425, _16526);
                            float _16892;
                            if ((((_1003._m7 & 112) != int(0u)) || ((_1003._m7 & 8) != int(0u))) || (_1003._m14 != 0))
                            {
                                _16892 = abs(_5440);
                            }
                            else
                            {
                                _16892 = fast::max(0.0, _5440);
                            }
                            if ((_5411 * _16892) <= 0.0)
                            {
                                _17045 = _16542;
                                _17044 = _16539;
                                break;
                            }
                            float3 _5512 = (_2966._m1[_16530]._m1.xyz * _2966._m1[_16530]._m1.w) * _328._m13;
                            float3 _5525 = powr(fast::max(mix(float3(dot(_5512, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5512, float3(_328._m14)) * _5411, float3(0.0)), float3(2.2000000476837158203125));
                            float _16950;
                            do
                            {
                                if (_2966._m1[_16530]._m2.x < 0.0)
                                {
                                    _16950 = 1.0;
                                    break;
                                }
                                float2 _5588 = float2(int2(_2285.get_width(), _2285.get_height()));
                                float2 _5595 = _2966._m1[_16530]._m2 / _5588;
                                float3 _5605 = _3447._m0 - _2966._m1[_16530]._m0.xyz;
                                float _5617 = ((_2966._m1[_16530]._m0.w * 3.0) * (length(_5605) / _2966._m1[_16530]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5639 = (_3447._m0 + ((_3447._m1 * _5617) * (1.0 - fast::max(dot(_3447._m1, fast::normalize(-_5605)), 0.0)))) - _2966._m1[_16530]._m0.xyz;
                                float _5645 = length(_5639) / _2966._m1[_16530]._m0.w;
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
                                int _16895;
                                if (_5789)
                                {
                                    _16895 = (_5639.x > 0.0) ? 0 : 1;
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
                                    int _16897;
                                    if (_5823)
                                    {
                                        _16897 = (_5639.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _16897 = (_5639.z > 0.0) ? 4 : 5;
                                    }
                                    _16895 = _16897;
                                }
                                float3 _16900;
                                float3 _16905;
                                if (_16895 == 0)
                                {
                                    _16905 = float3(0.0, -1.0, 0.0);
                                    _16900 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _16901;
                                    float3 _16906;
                                    if (_16895 == 1)
                                    {
                                        _16906 = float3(0.0, -1.0, 0.0);
                                        _16901 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _16902;
                                        float3 _16907;
                                        if (_16895 == 2)
                                        {
                                            _16907 = float3(0.0, 0.0, 1.0);
                                            _16902 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5887 = _16895 == 3;
                                            float3 _16903;
                                            if (_5887)
                                            {
                                                _16903 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _16903 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16895 == 4));
                                            }
                                            _16907 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5887));
                                            _16902 = _16903;
                                        }
                                        _16906 = _16907;
                                        _16901 = _16902;
                                    }
                                    _16905 = _16906;
                                    _16900 = _16901;
                                }
                                float2 _5657 = float2(0.5) / _5588;
                                float2 _5660 = _5595 + _5657;
                                float2 _5666 = (_5595 + float2(0.03125)) - _5657;
                                float _5673 = _5411 * fast::clamp(1.0 - (_3457 * 0.00048828125), 0.0, 1.0);
                                int _16910;
                                if (_5673 > 0.300000011920928955078125)
                                {
                                    _16910 = 1;
                                }
                                else
                                {
                                    _16910 = (_5673 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5686 = max(1, (_328._m18 / _16910));
                                float _16912;
                                _16912 = 0.0;
                                float _5760;
                                for (int _16911 = 0; _16911 < _5686; _16912 = _5760, _16911++)
                                {
                                    float3 _5732 = _5639 + (((_16900 * ((_4071 * _2552[_16911].x) - (_4069 * _2552[_16911].y))) - (_16905 * ((_4069 * _2552[_16911].x) + (_4071 * _2552[_16911].y)))) * _5617);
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
                                    float _16913;
                                    float _16918;
                                    float _16923;
                                    int _16928;
                                    if (_5917)
                                    {
                                        bool _5923 = _5732.x > 0.0;
                                        float _16914;
                                        if (_5923)
                                        {
                                            _16914 = -_5732.z;
                                        }
                                        else
                                        {
                                            _16914 = _5732.z;
                                        }
                                        _16928 = _5923 ? 0 : 1;
                                        _16923 = _5906;
                                        _16918 = -_5732.y;
                                        _16913 = _16914;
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
                                        float _16915;
                                        float _16920;
                                        float _16925;
                                        int _16930;
                                        if (_5951)
                                        {
                                            bool _5957 = _5732.y > 0.0;
                                            float _16921;
                                            if (_5957)
                                            {
                                                _16921 = _5732.z;
                                            }
                                            else
                                            {
                                                _16921 = -_5732.z;
                                            }
                                            _16930 = _5957 ? 2 : 3;
                                            _16925 = _5908;
                                            _16920 = _16921;
                                            _16915 = _5732.x;
                                        }
                                        else
                                        {
                                            bool _5975 = _5732.z > 0.0;
                                            float _16917;
                                            if (_5975)
                                            {
                                                _16917 = _5732.x;
                                            }
                                            else
                                            {
                                                _16917 = -_5732.x;
                                            }
                                            _16930 = _5975 ? 4 : 5;
                                            _16925 = _5904.z;
                                            _16920 = -_5732.y;
                                            _16915 = _16917;
                                        }
                                        _16928 = _16930;
                                        _16923 = _16925;
                                        _16918 = _16920;
                                        _16913 = _16915;
                                    }
                                    float2 _6000 = (float2(_16913, _16918) / float2(2.0 * _16923)) + float2(0.5);
                                    _6000.y = 1.0 - _6000.y;
                                    float3 _5756 = float3(fast::clamp(_5595 + (_6000 * float2(0.03125)), _5660, _5666), _5645);
                                    float _16933;
                                    do
                                    {
                                        if (_16928 == 0)
                                        {
                                            _16933 = _2285.sample_compare(_2285Smplr, _5756.xy, _5645);
                                            break;
                                        }
                                        else
                                        {
                                            if (_16928 == 1)
                                            {
                                                _16933 = _2296.sample_compare(_2296Smplr, _5756.xy, _5645);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16928 == 2)
                                                {
                                                    _16933 = _2307.sample_compare(_2307Smplr, _5756.xy, _5645);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16928 == 3)
                                                    {
                                                        _16933 = _2318.sample_compare(_2318Smplr, _5756.xy, _5645);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16928 == 4)
                                                        {
                                                            _16933 = _2329.sample_compare(_2329Smplr, _5756.xy, _5645);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _16933 = _2336.sample_compare(_2336Smplr, _5756.xy, _5645);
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
                                    _5760 = _16912 + _16933;
                                }
                                _16950 = _16912 / float(_5686);
                                break;
                            } while(false);
                            if (_16950 <= 0.0)
                            {
                                _17045 = _16542;
                                _17044 = _16539;
                                break;
                            }
                            _17045 = _16542 + ((_5525 * _16892) * _16950);
                            _17044 = _16539 + (((_5525 * _16950) * _15010.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5425 + _3452), _16526)), _16525.w));
                            break;
                        } while(false);
                        _17418 = _17045;
                        _17417 = _17044;
                    }
                    else
                    {
                        _17418 = _16542;
                        _17417 = _16539;
                    }
                }
                float3 _16593;
                do
                {
                    float4 _6176 = _1405.sample(_1405Smplr, _3447._m7);
                    float3 _6184 = ((_6176.xyz * 2.0) - float3(1.0)) * _328._m15;
                    float _6102 = length(_6184);
                    if (_6102 == 0.0)
                    {
                        _16593 = _16542;
                        break;
                    }
                    float _6128 = _6102 * ((dot(_3447._m3, fast::normalize(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz) * _6184)) < (-0.25)) ? 0.25 : 1.0);
                    if (_6128 == 0.0)
                    {
                        _16593 = _16542;
                        break;
                    }
                    float3 _6144 = (_3447._m0 * 0.0500000007450580596923828125) + float3(float(_328._m11) * 0.0005000000237487256526947021484375);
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
                    _16593 = _16542 + fast::max(float3(0.0), ((_4508 + _16542) * _6128) * fast::clamp(powr(1.019999980926513671875 - abs(_6279), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _6646 = (_1003._m7 & 112) != int(0u);
                bool _6650 = (_1003._m7 & 8) != int(0u);
                bool _6653 = _1003._m14 != 0;
                float3 _16595;
                float3 _16596;
                _16596 = _16593;
                _16595 = _16539;
                float3 _17431;
                float3 _17432;
                float _17577;
                float _16808;
                for (int _16594 = 0; _16594 < _328._m27; _16808 = _17577, _16596 = _17432, _16595 = _17431, _16594++)
                {
                    float3 _6673 = fast::normalize(_328._m2 * float4(_328._m29[_16594]._m0.xyz, 0.0)).xyz;
                    float _6677 = dot(_6673, _16526);
                    float _16776;
                    if ((_6646 || _6650) || _6653)
                    {
                        _16776 = abs(_6677);
                    }
                    else
                    {
                        _16776 = fast::max(0.0, _6677);
                    }
                    if (_16776 <= 0.0)
                    {
                        _17577 = _16808;
                        _17432 = _16596;
                        _17431 = _16595;
                        continue;
                    }
                    float _16821;
                    if (_328._m29[_16594]._m5 > 0.0)
                    {
                        float _6792 = mix(1.0, _1740.sample(_1740Smplr, (((_3447._m0.xy + (_328._m41.xy * (_328._m41.z - _3447._m0.z))) - _328._m40.xy) * _328._m40.zw), level(0.0)).x, _328._m29[_16594]._m5 * fast::clamp(1.0 - ((_3447._m0.z - _328._m41.z) * _328._m41.w), 0.0, 1.0));
                        if (_6792 <= 0.0)
                        {
                            _17577 = _16808;
                            _17432 = _16596;
                            _17431 = _16595;
                            continue;
                        }
                        _16821 = _6792;
                    }
                    else
                    {
                        _16821 = 1.0;
                    }
                    float _16803;
                    do
                    {
                        if (_328._m29[_16594]._m3 == 0)
                        {
                            _16803 = 1.0;
                            break;
                        }
                        float2 _6844 = float2(1.0) / float2(int3(_1855.get_width(), _1855.get_height(), _1855.get_array_size()).xy);
                        bool _16795;
                        float _16804;
                        int _16779 = 0;
                        for (;;)
                        {
                            if (_16779 < _328._m29[_16594]._m3)
                            {
                                int _6927 = _16779 / 4;
                                int _6929 = spvSMod(_16779, 4);
                                float4 _6945 = _328._m29[_16594]._m7[_16779] * float4(_3447._m0 + (_4454 * _328._m29[_16594]._m2[_6927][_6929]), 1.0);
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
                                    _16779++;
                                    continue;
                                }
                                float _7021 = float(_328._m29[_16594]._m4 + _16779);
                                int _16780;
                                float _16781;
                                _16781 = 0.0;
                                _16780 = -1;
                                float _16802;
                                for (; _16780 <= 1; _16781 = _16802, _16780++)
                                {
                                    _16802 = _16781;
                                    for (int _16800 = -1; _16800 <= 1; )
                                    {
                                        float4 _7048 = float4(_6956.xy + (float2(float(_16780), float(_16800)) * _6844), _7021, _6955);
                                        _16802 += _1855.sample_compare(_1855Smplr, _7048.xy, uint(rint(_7048.z)), _6955);
                                        _16800++;
                                        continue;
                                    }
                                }
                                float _7062 = _16781 * 0.111111111938953399658203125;
                                int _6993 = _16779 + 1;
                                bool _6999 = _328._m29[_16594]._m6 > 0.0;
                                float _16782;
                                if ((_6993 == _328._m29[_16594]._m3) && _6999)
                                {
                                    _16782 = mix(1.0, _7062, fast::clamp(_6973 / _328._m29[_16594]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16782 = _7062;
                                }
                                float _6869 = _6973 * 10.0;
                                bool _6871 = _6869 < 1.0;
                                bool _6878;
                                if (_6871)
                                {
                                    _6878 = _6993 < _328._m29[_16594]._m3;
                                }
                                else
                                {
                                    _6878 = _6871;
                                }
                                float _16792;
                                if (_6878)
                                {
                                    float4 _7087 = _328._m29[_16594]._m7[_6993] * float4(_3447._m0 + (_4454 * _328._m29[_16594]._m2[_6993 / 4][spvSMod(_6993, 4)]), 1.0);
                                    float _7090 = _7087.x * 0.5;
                                    float _7091 = _7090 + 0.5;
                                    float _7094 = _7087.y * 0.5;
                                    float _7095 = 0.5 - _7094;
                                    float _7097 = _7087.z;
                                    float3 _7098 = float3(_7091, _7095, _7097);
                                    float _7115 = fast::min(fast::min(_7091, _7095), fast::min(0.5 - _7090, _7094 + 0.5)) - _6972;
                                    float _16793;
                                    if (_7115 >= 0.0)
                                    {
                                        float _7163 = float(_328._m29[_16594]._m4 + _6993);
                                        int _16787;
                                        float _16788;
                                        _16788 = 0.0;
                                        _16787 = -1;
                                        float _16799;
                                        for (; _16787 <= 1; _16788 = _16799, _16787++)
                                        {
                                            _16799 = _16788;
                                            for (int _16797 = -1; _16797 <= 1; )
                                            {
                                                float4 _7190 = float4(_7098.xy + (float2(float(_16787), float(_16797)) * _6844), _7163, _7097);
                                                _16799 += _1855.sample_compare(_1855Smplr, _7190.xy, uint(rint(_7190.z)), _7097);
                                                _16797++;
                                                continue;
                                            }
                                        }
                                        float _7204 = _16788 * 0.111111111938953399658203125;
                                        float _16789;
                                        if (((_16779 + 2) == _328._m29[_16594]._m3) && _6999)
                                        {
                                            _16789 = mix(1.0, _7204, fast::clamp(_7115 / _328._m29[_16594]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _16789 = _7204;
                                        }
                                        _16793 = mix(_16789, _16782, _6869);
                                    }
                                    else
                                    {
                                        float _16794;
                                        if (_6999)
                                        {
                                            _16794 = mix(1.0, _16782, _6869);
                                        }
                                        else
                                        {
                                            _16794 = _16782;
                                        }
                                        _16793 = _16794;
                                    }
                                    _16792 = _16793;
                                }
                                else
                                {
                                    _16792 = _16782;
                                }
                                _16804 = _16792;
                                _16795 = true;
                                break;
                            }
                            else
                            {
                                _16804 = _16808;
                                _16795 = false;
                                break;
                            }
                        }
                        if (_16795)
                        {
                            _16803 = _16804;
                            break;
                        }
                        _16803 = 1.0;
                        break;
                    } while(false);
                    float _6719 = _16821 * _16803;
                    if (_6719 <= 0.0)
                    {
                        _17577 = _16803;
                        _17432 = _16596;
                        _17431 = _16595;
                        continue;
                    }
                    float3 _7224 = (_328._m29[_16594]._m1.xyz * _328._m29[_16594]._m1.w) * _328._m13;
                    float3 _7237 = powr(fast::max(mix(float3(dot(_7224, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7224, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _17577 = _16803;
                    _17432 = _16596 + ((_7237 * _16776) * _6719);
                    _17431 = _16595 + (((_7237 * _6719) * _15010.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6673 + _3452), _16526)), _16525.w));
                }
                _16603 = _16595;
                _16598 = _16596;
                _16597 = _4508;
            }
            else
            {
                _16603 = float3(0.0);
                _16598 = float3(0.0);
                _16597 = float3(0.0);
            }
            float3 _16612;
            float3 _16613;
            float3 _16614;
            if (_4057 > 0.0)
            {
                float3 _4095 = float3(_4057);
                bool _7289;
                if (_3467)
                {
                    _7289 = (_1003._m7 & 120) == 0;
                }
                else
                {
                    _7289 = _3467;
                }
                float3 _7292 = fast::normalize(_3447._m1);
                float3 _16600;
                _16600 = float3(0.0);
                float3 _17433;
                for (int _16599 = 0; _16599 < _328._m27; _16600 = _17433, _16599++)
                {
                    float _7305 = dot(_328._m29[_16599]._m0.xyz, _7292);
                    float _16754;
                    if (_7289)
                    {
                        _16754 = fast::max(0.0, _7305);
                    }
                    else
                    {
                        _16754 = abs(_7305);
                    }
                    if (_16754 <= 0.0)
                    {
                        _17433 = _16600;
                        continue;
                    }
                    float _16756;
                    if (_328._m29[_16599]._m5 > 0.0)
                    {
                        _16756 = mix(1.0, _1740.sample(_1740Smplr, (((_3447._m0.xy + (_328._m41.xy * (_328._m41.z - _3447._m0.z))) - _328._m40.xy) * _328._m40.zw), level(0.0)).x, _328._m29[_16599]._m5 * fast::clamp(1.0 - ((_3447._m0.z - _328._m41.z) * _328._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _16756 = 1.0;
                    }
                    float _16769;
                    if (_16756 > 0.0)
                    {
                        float _16759;
                        do
                        {
                            int _7421 = _328._m29[_16599]._m3 - 1;
                            if (_7421 < 0)
                            {
                                _16759 = 1.0;
                                break;
                            }
                            float4 _7502 = _328._m29[_16599]._m7[_7421] * float4(_3447._m0 + (_7292 * _328._m29[_16599]._m2[_7421 / 4][spvSMod(_7421, 4)]), 1.0);
                            float _7505 = _7502.x * 0.5;
                            float _7506 = _7505 + 0.5;
                            float _7509 = _7502.y * 0.5;
                            float _7510 = 0.5 - _7509;
                            float _7512 = _7502.z;
                            float _7530 = fast::min(fast::min(_7506, _7510), fast::min(0.5 - _7505, _7509 + 0.5)) - ((float2(1.0) / float2(int3(_1855.get_width(), _1855.get_height(), _1855.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_7530, 0.0) || _7530 < 0.0))
                            {
                                _16759 = 1.0;
                                break;
                            }
                            float4 _7457 = float4(_7506, _7510, float(_328._m29[_16599]._m4 + _7421), _7512);
                            float _7459 = _1855.sample_compare(_1855Smplr, _7457.xy, uint(rint(_7457.z)), _7512);
                            float _16758;
                            if (_328._m29[_16599]._m6 > 0.0)
                            {
                                _16758 = mix(1.0, _7459, fast::clamp(_7530 / _328._m29[_16599]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _16758 = _7459;
                            }
                            _16759 = _16758;
                            break;
                        } while(false);
                        _16769 = _16756 * _16759;
                    }
                    else
                    {
                        _16769 = _16756;
                    }
                    float3 _7552 = (_328._m29[_16599]._m1.xyz * _328._m29[_16599]._m1.w) * _328._m13;
                    _17433 = _16600 + ((powr(fast::max(mix(float3(dot(_7552, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7552, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _16754) * _16769);
                }
                _16614 = mix(_16597, _3447._m9, _4095);
                _16613 = mix(_16598, _3447._m10 + _16600, _4095);
                _16612 = _16603 * (1.0 - _4057);
            }
            else
            {
                _16614 = _16597;
                _16613 = _16598;
                _16612 = _16603;
            }
            bool _7582;
            float _16662;
            do
            {
                _7582 = _328._m43.x <= 0.0;
                if (_7582)
                {
                    _16662 = 1.0;
                    break;
                }
                float4 _7592 = _328._m42 * float4(_3447._m0, 1.0);
                float _7594 = _7592.w;
                if (_7594 > 0.0)
                {
                    float2 _7611 = float2(((_7592.x / _7594) * 0.5) + 0.5, 0.5 - ((_7592.y / _7594) * 0.5));
                    bool _7614 = all(_7611 >= float2(0.0));
                    bool _7620;
                    if (_7614)
                    {
                        _7620 = all(_7611 <= float2(1.0));
                    }
                    else
                    {
                        _7620 = _7614;
                    }
                    if (_7620)
                    {
                        float4 _7624 = _1488.sample(_1488Smplr, _7611, level(0.0));
                        if (abs(_7624.y - _7594) < ((0.02999999932944774627685546875 * _7594) + 0.0500000007450580596923828125))
                        {
                            _16662 = _7624.x;
                            break;
                        }
                    }
                }
                float _16661;
                if (gl_FragCoord.z >= 0.89999997615814208984375)
                {
                    _16661 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                }
                else
                {
                    _16661 = gl_FragCoord.z;
                }
                float _7670 = (_328._m9.x * _328._m9.y) / ((_16661 * (_328._m9.y - _328._m9.x)) + _328._m9.x);
                float4 _7679 = _1488.sample(_1488Smplr, (gl_FragCoord.xy / float2(_328._m0.zw)), level(0.0));
                if (abs(_7679.y - _7670) < ((0.02999999932944774627685546875 * _7670) + 0.0500000007450580596923828125))
                {
                    _16662 = _7679.x;
                    break;
                }
                _16662 = 1.0;
                break;
            } while(false);
            float4 _3587 = out.m_3441;
            float3 _7716 = powr(fast::max((powr(fast::max(_3587.xyz, float3(0.0)), float3(2.2000000476837158203125)) * (((_16614 * (1.0 - (in.m_3383 * _328._m16))) * _16662) + _16613)) + _16612, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3441.x = _7716.x;
            out.m_3441.y = _7716.y;
            out.m_3441.z = _7716.z;
            float4 _3600 = out.m_3441;
            float _7724 = _328._m6.w * _328._m34;
            float3 _7798 = transpose(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz)) * _328._m2[3].xyz;
            float3 _7799 = -_7798;
            float _7751 = _7799.z;
            float _7755 = fast::min(_7751, _3447._m0.z);
            float _7759 = fast::max(_7751, _3447._m0.z);
            float _7762 = _7759 - _7755;
            float _16743;
            if (_7762 > 1.0)
            {
                _16743 = ((fast::min(_7759, _328._m35) - fast::min(_7755, _328._m35)) + (_328._m37 * (exp((-fast::max(fast::max(_7755, _328._m35) - _328._m35, 0.0)) / _328._m37) - exp((-fast::max(fast::max(_7759, _328._m35) - _328._m35, 0.0)) / _328._m37)))) / _7762;
            }
            else
            {
                _16743 = exp((-fast::max((0.5 * (_7755 + _7759)) - _328._m35, 0.0)) / _328._m37);
            }
            float3 _3613 = mix(_3600.xyz, _328._m6.xyz, float3(_7724 * smoothstep(_328._m7.x, fast::max(_328._m7.y, _328._m7.x + 1.0), _3457 * mix(_16743, 1.0, _328._m36))));
            out.m_3441.x = _3613.x;
            out.m_3441.y = _3613.y;
            out.m_3441.z = _3613.z;
            if (_328._m43.z > 0.0)
            {
                float _16745;
                do
                {
                    if (_7582)
                    {
                        _16745 = 1.0;
                        break;
                    }
                    float4 _7894 = _328._m42 * float4(_3447._m0, 1.0);
                    float _7896 = _7894.w;
                    if (_7896 > 0.0)
                    {
                        float2 _7913 = float2(((_7894.x / _7896) * 0.5) + 0.5, 0.5 - ((_7894.y / _7896) * 0.5));
                        bool _7916 = all(_7913 >= float2(0.0));
                        bool _7922;
                        if (_7916)
                        {
                            _7922 = all(_7913 <= float2(1.0));
                        }
                        else
                        {
                            _7922 = _7916;
                        }
                        if (_7922)
                        {
                            float4 _7926 = _1488.sample(_1488Smplr, _7913, level(0.0));
                            if (abs(_7926.y - _7896) < ((0.02999999932944774627685546875 * _7896) + 0.0500000007450580596923828125))
                            {
                                _16745 = _7926.x;
                                break;
                            }
                        }
                    }
                    float _16744;
                    if (gl_FragCoord.z >= 0.89999997615814208984375)
                    {
                        _16744 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                    }
                    else
                    {
                        _16744 = gl_FragCoord.z;
                    }
                    float _7972 = (_328._m9.x * _328._m9.y) / ((_16744 * (_328._m9.y - _328._m9.x)) + _328._m9.x);
                    float4 _7981 = _1488.sample(_1488Smplr, (gl_FragCoord.xy / float2(_328._m0.zw)), level(0.0));
                    if (abs(_7981.y - _7972) < ((0.02999999932944774627685546875 * _7972) + 0.0500000007450580596923828125))
                    {
                        _16745 = _7981.x;
                        break;
                    }
                    _16745 = 1.0;
                    break;
                } while(false);
                out.m_3441.x = _16745;
                out.m_3441.y = _16745;
                out.m_3441.z = _16745;
            }
            float _16750;
            do
            {
                if (_328._m6.w <= 0.0)
                {
                    _16750 = 0.0;
                    break;
                }
                float _16746;
                do
                {
                    if (_328._m28.y <= 0.0)
                    {
                        _16746 = 0.0;
                        break;
                    }
                    _16746 = smoothstep(_328._m28.x, fast::max(_328._m28.y, _328._m28.x + 1.0), distance(_7799, _3447._m0));
                    break;
                } while(false);
                float _16749;
                do
                {
                    if (_328._m7.w <= 0.0)
                    {
                        _16749 = 0.0;
                        break;
                    }
                    float _16748;
                    _16748 = 0.0;
                    for (int _16747 = 0; _16747 < 16; )
                    {
                        float2 _8096 = mix(_7799.xy, _3447._m0.xy, float2((float(_16747) + 0.5) * 0.0625));
                        float2 _8107 = fast::min(_8096 - _328._m8.xy, _328._m8.zw - _8096);
                        _16748 += (1.0 - smoothstep(0.0, _328._m7.w, fast::min(_8107.x, _8107.y)));
                        _16747++;
                        continue;
                    }
                    _16749 = 1.0 - exp(-(((_16748 * 0.375) * distance(_7799.xy, _3447._m0.xy)) / _328._m7.w));
                    break;
                } while(false);
                _16750 = _328._m6.w * fast::max(_16746, _16749);
                break;
            } while(false);
            if (_16750 > 0.0)
            {
                float4 _3645 = out.m_3441;
                float3 _8147 = fast::normalize(_3447._m0 + _7798);
                float4 _8181 = _901.sample(_901Smplr, float3(-_8147.x, _8147.yz));
                float _8204 = fast::max(dot(_8147, _328._m31.xyz), 0.0);
                float _8208 = 1.0 - abs(_8147.z);
                float _16752;
                do
                {
                    if (_328._m7.z <= 0.0)
                    {
                        _16752 = 0.0;
                        break;
                    }
                    float3 _8263 = fast::normalize(_8147);
                    float _8265 = _8263.z;
                    float _16751;
                    if (_8265 > 0.0)
                    {
                        _16751 = fast::clamp((fast::max(_328._m35 - _7751, 0.0) + (_328._m37 * exp((-fast::max(fast::max(_7751, _328._m35) - _328._m35, 0.0)) / _328._m37))) / (_8265 * _328._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _16751 = 1.0;
                    }
                    _16752 = (_7724 * (1.0 - smoothstep(0.0, _328._m7.z, _8265))) * mix(_16751, 1.0, _328._m36);
                    break;
                } while(false);
                float3 _3653 = mix(_3645.xyz, mix((_8181.xyz * _328._m30.xyz) + (_328._m33.xyz * ((((((_8204 * _8204) * _8204) * _8204) * _8208) * _8208) + (0.5 * powr(_8204, 64.0)))), _328._m6.xyz, float3(fast::max(_16752, _328._m6.w * _328._m30.w))), float3(_16750));
                out.m_3441.x = _3653.x;
                out.m_3441.y = _3653.y;
                out.m_3441.z = _3653.z;
            }
        }
        else
        {
            float4 _15593;
            if ((_1003._m14 & 33554432) == 33554432)
            {
                float3 _8395 = transpose(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz)) * _328._m2[3].xyz;
                float3 _8396 = -_8395;
                float3 _8351 = fast::normalize(_3447._m0 + _8395);
                float3 _8356 = faceforward(fast::normalize(_3447._m1), _8351, _3447._m1);
                float _8361 = fast::clamp(1.0 + dot(_8356, _8351), 0.0, 1.0);
                float3 _8364 = reflect(_8351, _8356);
                float4 _8412 = _901.sample(_901Smplr, float3(-_8364.x, _8364.yz));
                float _8435 = fast::max(dot(_8364, _328._m31.xyz), 0.0);
                float _8439 = 1.0 - abs(_8364.z);
                float _15592;
                do
                {
                    if (_328._m7.z <= 0.0)
                    {
                        _15592 = 0.0;
                        break;
                    }
                    float3 _8494 = fast::normalize(_8364);
                    float _8496 = _8494.z;
                    float _15591;
                    if (_8496 > 0.0)
                    {
                        float _8500 = _8396.z;
                        _15591 = fast::clamp((fast::max(_328._m35 - _8500, 0.0) + (_328._m37 * exp((-fast::max(fast::max(_8500, _328._m35) - _328._m35, 0.0)) / _328._m37))) / (_8496 * _328._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _15591 = 1.0;
                    }
                    _15592 = ((_328._m6.w * _328._m34) * (1.0 - smoothstep(0.0, _328._m7.z, _8496))) * mix(_15591, 1.0, _328._m36);
                    break;
                } while(false);
                float3 _8423 = mix((_8412.xyz * _328._m30.xyz) + (_328._m33.xyz * ((((((_8435 * _8435) * _8435) * _8435) * _8439) * _8439) + (0.5 * powr(_8435, 64.0)))), _328._m6.xyz, float3(fast::max(_15592, _328._m6.w * _328._m30.w)));
                _15593 = float4(_8423, mix(0.07999999821186065673828125, 1.0, (((_8361 * _8361) * _8361) * _8361) * _8361)) * _3447._m8;
            }
            else
            {
                float4 _15590;
                do
                {
                    if ((_1003._m14 & 2048) == 2048)
                    {
                        _15590 = mix(_1118.sample(_1118Smplr, _3447._m6), _1122.sample(_1122Smplr, _3447._m6), float4(_1003._m21));
                        break;
                    }
                    _15590 = _1118.sample(_1118Smplr, _3447._m6);
                    break;
                } while(false);
                _15593 = _15590 * _3447._m8;
            }
            float4 _15596;
            if (_328._m26 == 2)
            {
                float3 _15594;
                do
                {
                    int3 _8658 = clamp(int3(floor(((_3447._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                    int _8685 = (((((_8658.z * int(_328._m5._m3.y)) + _8658.y) * int(_328._m5._m3.x)) + _8658.x) * 2) + 1;
                    if (_1331._m0[_8685] < 3)
                    {
                        _15594 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1331._m0[_8685] < 6)
                        {
                            _15594 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1331._m0[_8685] < 9)
                            {
                                _15594 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _15594 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _8607 = _15594 * (0.5 + dot(_15593.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15285 = _15593;
                _15285.x = _8607.x;
                _15285.y = _8607.y;
                _15285.z = _8607.z;
                _15596 = _15285;
            }
            else
            {
                _15596 = _15593;
            }
            out.m_3441 = _15596;
            if ((_1003._m14 & 65536) == 65536)
            {
                float _8730 = fast::clamp((_3457 - _328._m17) * 0.0078125, 0.0, 1.0);
                float3 _15796;
                float3 _15797;
                float3 _15802;
                if (_8730 < 1.0)
                {
                    float4 _15724;
                    float3 _15725;
                    if ((_1003._m14 & 131072) == 131072)
                    {
                        _15725 = fast::normalize(_3447._m3);
                        _15724 = float4(_15596.xyz, powr(1.0 + _1003._m11, 4.0));
                    }
                    else
                    {
                        float3 _8862 = float3(_3447._m6, 1.0);
                        float3 _8873 = float3(_1003._m9, _1003._m9, 1.0);
                        float3 _8897 = float3(_3447._m6, 2.0);
                        float4 _8898 = _978.sample(_978Smplr, _8897.xy, uint(rint(_8897.z)));
                        float2 _8930;
                        _8930.x = _978.calculate_clamped_lod(_978Smplr, _3447._m6);
                        _8930.y = _978.calculate_unclamped_lod(_978Smplr, _3447._m6);
                        float _8952 = powr(1.0 + (_1003._m11 * _8898.w), 4.0);
                        _15725 = fast::normalize(float3x3(_3447._m4, _3447._m5, _3447._m3) * (((_978.sample(_978Smplr, _8862.xy, uint(rint(_8862.z))).xyz * 2.0) - float3(1.0)) * _8873));
                        _15724 = float4(_8898.xyz * _1003._m10, _8952 * fast::min(1.0 / (1.0 + (_8952 * ((1.0 / fast::clamp(length(((_978.sample(_978Smplr, _8862.xy, uint(rint(_8862.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _8873), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_8952 * ((1.0 / fast::clamp(length(((_978.sample(_978Smplr, _8862.xy, uint(rint(_8862.z)), level(fast::max(1.0, _8930.x))).xyz * 2.0) - float3(1.0)) * _8873), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _9004 = powr(fast::max(_15724.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _15300;
                    _15300.x = _9004.x;
                    _15300.y = _9004.y;
                    _15300.z = _9004.z;
                    float _9012 = fract(sin(dot(_3447._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _8742 = sin(_9012);
                    float _8744 = cos(_9012);
                    float3 _9127 = fast::normalize(_3447._m1);
                    float _9148 = 0.5 * _9127.z;
                    float4 _9186 = _1420.sample(_1420Smplr, _3447._m7);
                    float4 _9193 = _1420.sample(_1420Smplr, _3447._m7);
                    float _9158 = fast::max(0.25, _9186.y) * (1.0 - (_9193.x * _328._m16));
                    float3 _15727;
                    _15727 = float3(0.0);
                    for (int _15726 = 0; _15726 < _328._m27; )
                    {
                        float3 _9246 = (_328._m29[_15726]._m1.xyz * _328._m29[_15726]._m1.w) * _328._m13;
                        _15727 += (powr(fast::max(mix(float3(dot(_9246, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9246, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_328._m29[_15726]._m0.z, 0.0));
                        _15726++;
                        continue;
                    }
                    float3 _9181 = (powr(fast::max((powr(float3(2.0) + _901.sample(_901Smplr, _9127, level(6.0)).xyz, float3(2.0)) * float3(_328._m12)) * _9158, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _9148)) + (((_15727 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_9158), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _9148));
                    float3 _15739;
                    float3 _15742;
                    if (_328._m23 == 0)
                    {
                        int3 _9287 = clamp(int3(floor(((_3447._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                        int _9308 = ((((_9287.z * int(_328._m5._m3.y)) + _9287.y) * int(_328._m5._m3.x)) + _9287.x) * 2;
                        int _9314 = _9308 + 1;
                        float3 _15740;
                        float3 _15743;
                        _15743 = float3(0.0);
                        _15740 = float3(0.0);
                        float3 _16443;
                        float3 _16444;
                        for (int _15728 = 0; _15728 < _1331._m0[_9314]; _15743 = _16444, _15740 = _16443, _15728++)
                        {
                            int _9057 = _1331._m0[_9308] + _15728;
                            do
                            {
                                float3 _9351 = _2936._m1[_1348._m0[_9057]]._m0.xyz - _3447._m0;
                                float _9360 = fast::clamp(1.0 - (length(_9351) / _2936._m1[_1348._m0[_9057]]._m0.w), 0.0, 1.0);
                                if (_9360 <= 0.0)
                                {
                                    _16444 = _15743;
                                    _16443 = _15740;
                                    break;
                                }
                                float3 _9374 = fast::normalize(_328._m2 * float4(_9351, 0.0)).xyz;
                                float _9389 = dot(_9374, _15725);
                                float _16291;
                                if ((((_1003._m7 & 112) != int(0u)) || ((_1003._m7 & 8) != int(0u))) || (_1003._m14 != 0))
                                {
                                    _16291 = abs(_9389);
                                }
                                else
                                {
                                    _16291 = fast::max(0.0, _9389);
                                }
                                if ((_9360 * _16291) <= 0.0)
                                {
                                    _16444 = _15743;
                                    _16443 = _15740;
                                    break;
                                }
                                float3 _9461 = (_2936._m1[_1348._m0[_9057]]._m1.xyz * _2936._m1[_1348._m0[_9057]]._m1.w) * _328._m13;
                                float3 _9474 = powr(fast::max(mix(float3(dot(_9461, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9461, float3(_328._m14)) * _9360, float3(0.0)), float3(2.2000000476837158203125));
                                float _16349;
                                do
                                {
                                    if (_2936._m1[_1348._m0[_9057]]._m2.x < 0.0)
                                    {
                                        _16349 = 1.0;
                                        break;
                                    }
                                    float2 _9537 = float2(int2(_2285.get_width(), _2285.get_height()));
                                    float2 _9544 = _2936._m1[_1348._m0[_9057]]._m2 / _9537;
                                    float3 _9554 = _3447._m0 - _2936._m1[_1348._m0[_9057]]._m0.xyz;
                                    float _9566 = ((_2936._m1[_1348._m0[_9057]]._m0.w * 3.0) * (length(_9554) / _2936._m1[_1348._m0[_9057]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _9588 = (_3447._m0 + ((_3447._m1 * _9566) * (1.0 - fast::max(dot(_3447._m1, fast::normalize(-_9554)), 0.0)))) - _2936._m1[_1348._m0[_9057]]._m0.xyz;
                                    float _9594 = length(_9588) / _2936._m1[_1348._m0[_9057]]._m0.w;
                                    float3 _9725 = abs(_9588);
                                    float _9727 = _9725.x;
                                    float _9729 = _9725.y;
                                    bool _9730 = _9727 >= _9729;
                                    bool _9738;
                                    if (_9730)
                                    {
                                        _9738 = _9727 >= _9725.z;
                                    }
                                    else
                                    {
                                        _9738 = _9730;
                                    }
                                    int _16294;
                                    if (_9738)
                                    {
                                        _16294 = (_9588.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _9764 = _9729 >= _9727;
                                        bool _9772;
                                        if (_9764)
                                        {
                                            _9772 = _9729 >= _9725.z;
                                        }
                                        else
                                        {
                                            _9772 = _9764;
                                        }
                                        int _16296;
                                        if (_9772)
                                        {
                                            _16296 = (_9588.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16296 = (_9588.z > 0.0) ? 4 : 5;
                                        }
                                        _16294 = _16296;
                                    }
                                    float3 _16299;
                                    float3 _16304;
                                    if (_16294 == 0)
                                    {
                                        _16304 = float3(0.0, -1.0, 0.0);
                                        _16299 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16300;
                                        float3 _16305;
                                        if (_16294 == 1)
                                        {
                                            _16305 = float3(0.0, -1.0, 0.0);
                                            _16300 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16301;
                                            float3 _16306;
                                            if (_16294 == 2)
                                            {
                                                _16306 = float3(0.0, 0.0, 1.0);
                                                _16301 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _9836 = _16294 == 3;
                                                float3 _16302;
                                                if (_9836)
                                                {
                                                    _16302 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16302 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16294 == 4));
                                                }
                                                _16306 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_9836));
                                                _16301 = _16302;
                                            }
                                            _16305 = _16306;
                                            _16300 = _16301;
                                        }
                                        _16304 = _16305;
                                        _16299 = _16300;
                                    }
                                    float2 _9606 = float2(0.5) / _9537;
                                    float2 _9609 = _9544 + _9606;
                                    float2 _9615 = (_9544 + float2(0.03125)) - _9606;
                                    float _9622 = _9360 * fast::clamp(1.0 - (_3457 * 0.00048828125), 0.0, 1.0);
                                    int _16309;
                                    if (_9622 > 0.300000011920928955078125)
                                    {
                                        _16309 = 1;
                                    }
                                    else
                                    {
                                        _16309 = (_9622 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _9635 = max(1, (_328._m18 / _16309));
                                    float _16311;
                                    _16311 = 0.0;
                                    float _9709;
                                    for (int _16310 = 0; _16310 < _9635; _16311 = _9709, _16310++)
                                    {
                                        float3 _9681 = _9588 + (((_16299 * ((_8744 * _2552[_16310].x) - (_8742 * _2552[_16310].y))) - (_16304 * ((_8742 * _2552[_16310].x) + (_8744 * _2552[_16310].y)))) * _9566);
                                        float3 _9853 = abs(_9681);
                                        float _9855 = _9853.x;
                                        float _9857 = _9853.y;
                                        bool _9858 = _9855 >= _9857;
                                        bool _9866;
                                        if (_9858)
                                        {
                                            _9866 = _9855 >= _9853.z;
                                        }
                                        else
                                        {
                                            _9866 = _9858;
                                        }
                                        float _16312;
                                        float _16317;
                                        float _16322;
                                        int _16327;
                                        if (_9866)
                                        {
                                            bool _9872 = _9681.x > 0.0;
                                            float _16313;
                                            if (_9872)
                                            {
                                                _16313 = -_9681.z;
                                            }
                                            else
                                            {
                                                _16313 = _9681.z;
                                            }
                                            _16327 = _9872 ? 0 : 1;
                                            _16322 = _9855;
                                            _16317 = -_9681.y;
                                            _16312 = _16313;
                                        }
                                        else
                                        {
                                            bool _9892 = _9857 >= _9855;
                                            bool _9900;
                                            if (_9892)
                                            {
                                                _9900 = _9857 >= _9853.z;
                                            }
                                            else
                                            {
                                                _9900 = _9892;
                                            }
                                            float _16314;
                                            float _16319;
                                            float _16324;
                                            int _16329;
                                            if (_9900)
                                            {
                                                bool _9906 = _9681.y > 0.0;
                                                float _16320;
                                                if (_9906)
                                                {
                                                    _16320 = _9681.z;
                                                }
                                                else
                                                {
                                                    _16320 = -_9681.z;
                                                }
                                                _16329 = _9906 ? 2 : 3;
                                                _16324 = _9857;
                                                _16319 = _16320;
                                                _16314 = _9681.x;
                                            }
                                            else
                                            {
                                                bool _9924 = _9681.z > 0.0;
                                                float _16316;
                                                if (_9924)
                                                {
                                                    _16316 = _9681.x;
                                                }
                                                else
                                                {
                                                    _16316 = -_9681.x;
                                                }
                                                _16329 = _9924 ? 4 : 5;
                                                _16324 = _9853.z;
                                                _16319 = -_9681.y;
                                                _16314 = _16316;
                                            }
                                            _16327 = _16329;
                                            _16322 = _16324;
                                            _16317 = _16319;
                                            _16312 = _16314;
                                        }
                                        float2 _9949 = (float2(_16312, _16317) / float2(2.0 * _16322)) + float2(0.5);
                                        _9949.y = 1.0 - _9949.y;
                                        float3 _9705 = float3(fast::clamp(_9544 + (_9949 * float2(0.03125)), _9609, _9615), _9594);
                                        float _16332;
                                        do
                                        {
                                            if (_16327 == 0)
                                            {
                                                _16332 = _2285.sample_compare(_2285Smplr, _9705.xy, _9594);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16327 == 1)
                                                {
                                                    _16332 = _2296.sample_compare(_2296Smplr, _9705.xy, _9594);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16327 == 2)
                                                    {
                                                        _16332 = _2307.sample_compare(_2307Smplr, _9705.xy, _9594);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16327 == 3)
                                                        {
                                                            _16332 = _2318.sample_compare(_2318Smplr, _9705.xy, _9594);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16327 == 4)
                                                            {
                                                                _16332 = _2329.sample_compare(_2329Smplr, _9705.xy, _9594);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16332 = _2336.sample_compare(_2336Smplr, _9705.xy, _9594);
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
                                        _9709 = _16311 + _16332;
                                    }
                                    _16349 = _16311 / float(_9635);
                                    break;
                                } while(false);
                                if (_16349 <= 0.0)
                                {
                                    _16444 = _15743;
                                    _16443 = _15740;
                                    break;
                                }
                                _16444 = _15743 + ((_9474 * _16291) * _16349);
                                _16443 = _15740 + (((_9474 * _16349) * _15300.xyz) * powr(fast::max(0.0, dot(fast::normalize(_9374 + _3452), _15725)), _15724.w));
                                break;
                            } while(false);
                        }
                        _15742 = _15743;
                        _15739 = _15740;
                    }
                    else
                    {
                        _15742 = float3(0.0);
                        _15739 = float3(0.0);
                    }
                    float3 _15738;
                    float3 _15741;
                    _15741 = _15742;
                    _15738 = _15739;
                    spvUnsafeArray<uint4, 4> _9025;
                    float3 _17253;
                    float3 _17254;
                    for (int _15729 = 0; _15729 < _2966._m0; _15741 = _17254, _15738 = _17253, _15729++)
                    {
                        _9025[0] = _2973._m0[0u];
                        _9025[1] = _2973._m0[1u];
                        _9025[2] = _2973._m0[2u];
                        _9025[3] = _2973._m0[3u];
                        if ((_9025[_15729 >> 7][(_15729 >> 5) & 3] & (1u << uint(_15729 & 31))) != 0u)
                        {
                            float3 _16263;
                            float3 _16264;
                            do
                            {
                                float3 _10075 = _2966._m1[_15729]._m0.xyz - _3447._m0;
                                float _10084 = fast::clamp(1.0 - (length(_10075) / _2966._m1[_15729]._m0.w), 0.0, 1.0);
                                if (_10084 <= 0.0)
                                {
                                    _16264 = _15741;
                                    _16263 = _15738;
                                    break;
                                }
                                float3 _10098 = fast::normalize(_328._m2 * float4(_10075, 0.0)).xyz;
                                float _10113 = dot(_10098, _15725);
                                float _16111;
                                if ((((_1003._m7 & 112) != int(0u)) || ((_1003._m7 & 8) != int(0u))) || (_1003._m14 != 0))
                                {
                                    _16111 = abs(_10113);
                                }
                                else
                                {
                                    _16111 = fast::max(0.0, _10113);
                                }
                                if ((_10084 * _16111) <= 0.0)
                                {
                                    _16264 = _15741;
                                    _16263 = _15738;
                                    break;
                                }
                                float3 _10185 = (_2966._m1[_15729]._m1.xyz * _2966._m1[_15729]._m1.w) * _328._m13;
                                float3 _10198 = powr(fast::max(mix(float3(dot(_10185, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10185, float3(_328._m14)) * _10084, float3(0.0)), float3(2.2000000476837158203125));
                                float _16169;
                                do
                                {
                                    if (_2966._m1[_15729]._m2.x < 0.0)
                                    {
                                        _16169 = 1.0;
                                        break;
                                    }
                                    float2 _10261 = float2(int2(_2285.get_width(), _2285.get_height()));
                                    float2 _10268 = _2966._m1[_15729]._m2 / _10261;
                                    float3 _10278 = _3447._m0 - _2966._m1[_15729]._m0.xyz;
                                    float _10290 = ((_2966._m1[_15729]._m0.w * 3.0) * (length(_10278) / _2966._m1[_15729]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10312 = (_3447._m0 + ((_3447._m1 * _10290) * (1.0 - fast::max(dot(_3447._m1, fast::normalize(-_10278)), 0.0)))) - _2966._m1[_15729]._m0.xyz;
                                    float _10318 = length(_10312) / _2966._m1[_15729]._m0.w;
                                    float3 _10449 = abs(_10312);
                                    float _10451 = _10449.x;
                                    float _10453 = _10449.y;
                                    bool _10454 = _10451 >= _10453;
                                    bool _10462;
                                    if (_10454)
                                    {
                                        _10462 = _10451 >= _10449.z;
                                    }
                                    else
                                    {
                                        _10462 = _10454;
                                    }
                                    int _16114;
                                    if (_10462)
                                    {
                                        _16114 = (_10312.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10488 = _10453 >= _10451;
                                        bool _10496;
                                        if (_10488)
                                        {
                                            _10496 = _10453 >= _10449.z;
                                        }
                                        else
                                        {
                                            _10496 = _10488;
                                        }
                                        int _16116;
                                        if (_10496)
                                        {
                                            _16116 = (_10312.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16116 = (_10312.z > 0.0) ? 4 : 5;
                                        }
                                        _16114 = _16116;
                                    }
                                    float3 _16119;
                                    float3 _16124;
                                    if (_16114 == 0)
                                    {
                                        _16124 = float3(0.0, -1.0, 0.0);
                                        _16119 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16120;
                                        float3 _16125;
                                        if (_16114 == 1)
                                        {
                                            _16125 = float3(0.0, -1.0, 0.0);
                                            _16120 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16121;
                                            float3 _16126;
                                            if (_16114 == 2)
                                            {
                                                _16126 = float3(0.0, 0.0, 1.0);
                                                _16121 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10560 = _16114 == 3;
                                                float3 _16122;
                                                if (_10560)
                                                {
                                                    _16122 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16122 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16114 == 4));
                                                }
                                                _16126 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10560));
                                                _16121 = _16122;
                                            }
                                            _16125 = _16126;
                                            _16120 = _16121;
                                        }
                                        _16124 = _16125;
                                        _16119 = _16120;
                                    }
                                    float2 _10330 = float2(0.5) / _10261;
                                    float2 _10333 = _10268 + _10330;
                                    float2 _10339 = (_10268 + float2(0.03125)) - _10330;
                                    float _10346 = _10084 * fast::clamp(1.0 - (_3457 * 0.00048828125), 0.0, 1.0);
                                    int _16129;
                                    if (_10346 > 0.300000011920928955078125)
                                    {
                                        _16129 = 1;
                                    }
                                    else
                                    {
                                        _16129 = (_10346 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10359 = max(1, (_328._m18 / _16129));
                                    float _16131;
                                    _16131 = 0.0;
                                    float _10433;
                                    for (int _16130 = 0; _16130 < _10359; _16131 = _10433, _16130++)
                                    {
                                        float3 _10405 = _10312 + (((_16119 * ((_8744 * _2552[_16130].x) - (_8742 * _2552[_16130].y))) - (_16124 * ((_8742 * _2552[_16130].x) + (_8744 * _2552[_16130].y)))) * _10290);
                                        float3 _10577 = abs(_10405);
                                        float _10579 = _10577.x;
                                        float _10581 = _10577.y;
                                        bool _10582 = _10579 >= _10581;
                                        bool _10590;
                                        if (_10582)
                                        {
                                            _10590 = _10579 >= _10577.z;
                                        }
                                        else
                                        {
                                            _10590 = _10582;
                                        }
                                        float _16132;
                                        float _16137;
                                        float _16142;
                                        int _16147;
                                        if (_10590)
                                        {
                                            bool _10596 = _10405.x > 0.0;
                                            float _16133;
                                            if (_10596)
                                            {
                                                _16133 = -_10405.z;
                                            }
                                            else
                                            {
                                                _16133 = _10405.z;
                                            }
                                            _16147 = _10596 ? 0 : 1;
                                            _16142 = _10579;
                                            _16137 = -_10405.y;
                                            _16132 = _16133;
                                        }
                                        else
                                        {
                                            bool _10616 = _10581 >= _10579;
                                            bool _10624;
                                            if (_10616)
                                            {
                                                _10624 = _10581 >= _10577.z;
                                            }
                                            else
                                            {
                                                _10624 = _10616;
                                            }
                                            float _16134;
                                            float _16139;
                                            float _16144;
                                            int _16149;
                                            if (_10624)
                                            {
                                                bool _10630 = _10405.y > 0.0;
                                                float _16140;
                                                if (_10630)
                                                {
                                                    _16140 = _10405.z;
                                                }
                                                else
                                                {
                                                    _16140 = -_10405.z;
                                                }
                                                _16149 = _10630 ? 2 : 3;
                                                _16144 = _10581;
                                                _16139 = _16140;
                                                _16134 = _10405.x;
                                            }
                                            else
                                            {
                                                bool _10648 = _10405.z > 0.0;
                                                float _16136;
                                                if (_10648)
                                                {
                                                    _16136 = _10405.x;
                                                }
                                                else
                                                {
                                                    _16136 = -_10405.x;
                                                }
                                                _16149 = _10648 ? 4 : 5;
                                                _16144 = _10577.z;
                                                _16139 = -_10405.y;
                                                _16134 = _16136;
                                            }
                                            _16147 = _16149;
                                            _16142 = _16144;
                                            _16137 = _16139;
                                            _16132 = _16134;
                                        }
                                        float2 _10673 = (float2(_16132, _16137) / float2(2.0 * _16142)) + float2(0.5);
                                        _10673.y = 1.0 - _10673.y;
                                        float3 _10429 = float3(fast::clamp(_10268 + (_10673 * float2(0.03125)), _10333, _10339), _10318);
                                        float _16152;
                                        do
                                        {
                                            if (_16147 == 0)
                                            {
                                                _16152 = _2285.sample_compare(_2285Smplr, _10429.xy, _10318);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16147 == 1)
                                                {
                                                    _16152 = _2296.sample_compare(_2296Smplr, _10429.xy, _10318);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16147 == 2)
                                                    {
                                                        _16152 = _2307.sample_compare(_2307Smplr, _10429.xy, _10318);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16147 == 3)
                                                        {
                                                            _16152 = _2318.sample_compare(_2318Smplr, _10429.xy, _10318);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16147 == 4)
                                                            {
                                                                _16152 = _2329.sample_compare(_2329Smplr, _10429.xy, _10318);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16152 = _2336.sample_compare(_2336Smplr, _10429.xy, _10318);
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
                                        _10433 = _16131 + _16152;
                                    }
                                    _16169 = _16131 / float(_10359);
                                    break;
                                } while(false);
                                if (_16169 <= 0.0)
                                {
                                    _16264 = _15741;
                                    _16263 = _15738;
                                    break;
                                }
                                _16264 = _15741 + ((_10198 * _16111) * _16169);
                                _16263 = _15738 + (((_10198 * _16169) * _15300.xyz) * powr(fast::max(0.0, dot(fast::normalize(_10098 + _3452), _15725)), _15724.w));
                                break;
                            } while(false);
                            _17254 = _16264;
                            _17253 = _16263;
                        }
                        else
                        {
                            _17254 = _15741;
                            _17253 = _15738;
                        }
                    }
                    float3 _15792;
                    do
                    {
                        float4 _10849 = _1405.sample(_1405Smplr, _3447._m7);
                        float3 _10857 = ((_10849.xyz * 2.0) - float3(1.0)) * _328._m15;
                        float _10775 = length(_10857);
                        if (_10775 == 0.0)
                        {
                            _15792 = _15741;
                            break;
                        }
                        float _10801 = _10775 * ((dot(_3447._m3, fast::normalize(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz) * _10857)) < (-0.25)) ? 0.25 : 1.0);
                        if (_10801 == 0.0)
                        {
                            _15792 = _15741;
                            break;
                        }
                        float3 _10817 = (_3447._m0 * 0.0500000007450580596923828125) + float3(float(_328._m11) * 0.0005000000237487256526947021484375);
                        float3 _10872 = floor(_10817);
                        float3 _10875 = _10817 - _10872;
                        float3 _10883 = (_10875 * _10875) * (float3(3.0) - (_10875 * 2.0));
                        float3 _10957 = fract(_10872 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10966 = _10957 + float3(dot(_10957, _10957.yxz + float3(19.1900005340576171875)));
                        float _10968 = _10966.x;
                        float _10970 = _10966.y;
                        float _10973 = _10966.z;
                        float3 _11000 = fract((_10872 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11009 = _11000 + float3(dot(_11000, _11000.yxz + float3(19.1900005340576171875)));
                        float _11011 = _11009.x;
                        float _11013 = _11009.y;
                        float _11016 = _11009.z;
                        float _10897 = _10883.x;
                        float3 _11043 = fract((_10872 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11052 = _11043 + float3(dot(_11043, _11043.yxz + float3(19.1900005340576171875)));
                        float _11054 = _11052.x;
                        float _11056 = _11052.y;
                        float _11059 = _11052.z;
                        float3 _11086 = fract((_10872 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11095 = _11086 + float3(dot(_11086, _11086.yxz + float3(19.1900005340576171875)));
                        float _11097 = _11095.x;
                        float _11099 = _11095.y;
                        float _11102 = _11095.z;
                        float _10915 = _10883.z;
                        float3 _11129 = fract((_10872 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11138 = _11129 + float3(dot(_11129, _11129.yxz + float3(19.1900005340576171875)));
                        float _11140 = _11138.x;
                        float _11142 = _11138.y;
                        float _11145 = _11138.z;
                        float3 _11172 = fract((_10872 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11181 = _11172 + float3(dot(_11172, _11172.yxz + float3(19.1900005340576171875)));
                        float _11183 = _11181.x;
                        float _11185 = _11181.y;
                        float _11188 = _11181.z;
                        float3 _11215 = fract((_10872 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11224 = _11215 + float3(dot(_11215, _11215.yxz + float3(19.1900005340576171875)));
                        float _11226 = _11224.x;
                        float _11228 = _11224.y;
                        float _11231 = _11224.z;
                        float3 _11258 = fract((_10872 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11267 = _11258 + float3(dot(_11258, _11258.yxz + float3(19.1900005340576171875)));
                        float _11269 = _11267.x;
                        float _11271 = _11267.y;
                        float _11274 = _11267.z;
                        float _10952 = mix(mix(mix(dot(_10875, float3(-1.0) + (fract(float3((_10968 + _10970) * _10973, (_10968 + _10973) * _10970, (_10970 + _10973) * _10968)) * 2.0)), dot(_10875 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_11011 + _11013) * _11016, (_11011 + _11016) * _11013, (_11013 + _11016) * _11011)) * 2.0)), _10897), mix(dot(_10875 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11054 + _11056) * _11059, (_11054 + _11059) * _11056, (_11056 + _11059) * _11054)) * 2.0)), dot(_10875 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11097 + _11099) * _11102, (_11097 + _11102) * _11099, (_11099 + _11102) * _11097)) * 2.0)), _10897), _10915), mix(mix(dot(_10875 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11140 + _11142) * _11145, (_11140 + _11145) * _11142, (_11142 + _11145) * _11140)) * 2.0)), dot(_10875 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11183 + _11185) * _11188, (_11183 + _11188) * _11185, (_11185 + _11188) * _11183)) * 2.0)), _10897), mix(dot(_10875 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_11226 + _11228) * _11231, (_11226 + _11231) * _11228, (_11228 + _11231) * _11226)) * 2.0)), dot(_10875 - float3(1.0), float3(-1.0) + (fract(float3((_11269 + _11271) * _11274, (_11269 + _11274) * _11271, (_11271 + _11274) * _11269)) * 2.0)), _10897), _10915), _10883.y);
                        _15792 = _15741 + fast::max(float3(0.0), ((_9181 + _15741) * _10801) * fast::clamp(powr(1.019999980926513671875 - abs(_10952), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _11319 = (_1003._m7 & 112) != int(0u);
                    bool _11323 = (_1003._m7 & 8) != int(0u);
                    bool _11326 = _1003._m14 != 0;
                    float3 _15794;
                    float3 _15795;
                    _15795 = _15792;
                    _15794 = _15738;
                    float3 _17267;
                    float3 _17268;
                    float _17413;
                    float _16024;
                    for (int _15793 = 0; _15793 < _328._m27; _16024 = _17413, _15795 = _17268, _15794 = _17267, _15793++)
                    {
                        float3 _11346 = fast::normalize(_328._m2 * float4(_328._m29[_15793]._m0.xyz, 0.0)).xyz;
                        float _11350 = dot(_11346, _15725);
                        float _15992;
                        if ((_11319 || _11323) || _11326)
                        {
                            _15992 = abs(_11350);
                        }
                        else
                        {
                            _15992 = fast::max(0.0, _11350);
                        }
                        if (_15992 <= 0.0)
                        {
                            _17413 = _16024;
                            _17268 = _15795;
                            _17267 = _15794;
                            continue;
                        }
                        float _16040;
                        if (_328._m29[_15793]._m5 > 0.0)
                        {
                            float _11465 = mix(1.0, _1740.sample(_1740Smplr, (((_3447._m0.xy + (_328._m41.xy * (_328._m41.z - _3447._m0.z))) - _328._m40.xy) * _328._m40.zw), level(0.0)).x, _328._m29[_15793]._m5 * fast::clamp(1.0 - ((_3447._m0.z - _328._m41.z) * _328._m41.w), 0.0, 1.0));
                            if (_11465 <= 0.0)
                            {
                                _17413 = _16024;
                                _17268 = _15795;
                                _17267 = _15794;
                                continue;
                            }
                            _16040 = _11465;
                        }
                        else
                        {
                            _16040 = 1.0;
                        }
                        float _16019;
                        do
                        {
                            if (_328._m29[_15793]._m3 == 0)
                            {
                                _16019 = 1.0;
                                break;
                            }
                            float2 _11517 = float2(1.0) / float2(int3(_1855.get_width(), _1855.get_height(), _1855.get_array_size()).xy);
                            bool _16011;
                            float _16020;
                            int _15995 = 0;
                            for (;;)
                            {
                                if (_15995 < _328._m29[_15793]._m3)
                                {
                                    int _11600 = _15995 / 4;
                                    int _11602 = spvSMod(_15995, 4);
                                    float4 _11618 = _328._m29[_15793]._m7[_15995] * float4(_3447._m0 + (_9127 * _328._m29[_15793]._m2[_11600][_11602]), 1.0);
                                    float _11621 = _11618.x * 0.5;
                                    float _11622 = _11621 + 0.5;
                                    float _11625 = _11618.y * 0.5;
                                    float _11626 = 0.5 - _11625;
                                    float _11628 = _11618.z;
                                    float3 _11629 = float3(_11622, _11626, _11628);
                                    float _11645 = _11517.x * 2.0;
                                    float _11646 = fast::min(fast::min(_11622, _11626), fast::min(0.5 - _11621, _11625 + 0.5)) - _11645;
                                    if ((isunordered(_11646, 0.0) || _11646 < 0.0))
                                    {
                                        _15995++;
                                        continue;
                                    }
                                    float _11694 = float(_328._m29[_15793]._m4 + _15995);
                                    int _15996;
                                    float _15997;
                                    _15997 = 0.0;
                                    _15996 = -1;
                                    float _16018;
                                    for (; _15996 <= 1; _15997 = _16018, _15996++)
                                    {
                                        _16018 = _15997;
                                        for (int _16016 = -1; _16016 <= 1; )
                                        {
                                            float4 _11721 = float4(_11629.xy + (float2(float(_15996), float(_16016)) * _11517), _11694, _11628);
                                            _16018 += _1855.sample_compare(_1855Smplr, _11721.xy, uint(rint(_11721.z)), _11628);
                                            _16016++;
                                            continue;
                                        }
                                    }
                                    float _11735 = _15997 * 0.111111111938953399658203125;
                                    int _11666 = _15995 + 1;
                                    bool _11672 = _328._m29[_15793]._m6 > 0.0;
                                    float _15998;
                                    if ((_11666 == _328._m29[_15793]._m3) && _11672)
                                    {
                                        _15998 = mix(1.0, _11735, fast::clamp(_11646 / _328._m29[_15793]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _15998 = _11735;
                                    }
                                    float _11542 = _11646 * 10.0;
                                    bool _11544 = _11542 < 1.0;
                                    bool _11551;
                                    if (_11544)
                                    {
                                        _11551 = _11666 < _328._m29[_15793]._m3;
                                    }
                                    else
                                    {
                                        _11551 = _11544;
                                    }
                                    float _16008;
                                    if (_11551)
                                    {
                                        float4 _11760 = _328._m29[_15793]._m7[_11666] * float4(_3447._m0 + (_9127 * _328._m29[_15793]._m2[_11666 / 4][spvSMod(_11666, 4)]), 1.0);
                                        float _11763 = _11760.x * 0.5;
                                        float _11764 = _11763 + 0.5;
                                        float _11767 = _11760.y * 0.5;
                                        float _11768 = 0.5 - _11767;
                                        float _11770 = _11760.z;
                                        float3 _11771 = float3(_11764, _11768, _11770);
                                        float _11788 = fast::min(fast::min(_11764, _11768), fast::min(0.5 - _11763, _11767 + 0.5)) - _11645;
                                        float _16009;
                                        if (_11788 >= 0.0)
                                        {
                                            float _11836 = float(_328._m29[_15793]._m4 + _11666);
                                            int _16003;
                                            float _16004;
                                            _16004 = 0.0;
                                            _16003 = -1;
                                            float _16015;
                                            for (; _16003 <= 1; _16004 = _16015, _16003++)
                                            {
                                                _16015 = _16004;
                                                for (int _16013 = -1; _16013 <= 1; )
                                                {
                                                    float4 _11863 = float4(_11771.xy + (float2(float(_16003), float(_16013)) * _11517), _11836, _11770);
                                                    _16015 += _1855.sample_compare(_1855Smplr, _11863.xy, uint(rint(_11863.z)), _11770);
                                                    _16013++;
                                                    continue;
                                                }
                                            }
                                            float _11877 = _16004 * 0.111111111938953399658203125;
                                            float _16005;
                                            if (((_15995 + 2) == _328._m29[_15793]._m3) && _11672)
                                            {
                                                _16005 = mix(1.0, _11877, fast::clamp(_11788 / _328._m29[_15793]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _16005 = _11877;
                                            }
                                            _16009 = mix(_16005, _15998, _11542);
                                        }
                                        else
                                        {
                                            float _16010;
                                            if (_11672)
                                            {
                                                _16010 = mix(1.0, _15998, _11542);
                                            }
                                            else
                                            {
                                                _16010 = _15998;
                                            }
                                            _16009 = _16010;
                                        }
                                        _16008 = _16009;
                                    }
                                    else
                                    {
                                        _16008 = _15998;
                                    }
                                    _16020 = _16008;
                                    _16011 = true;
                                    break;
                                }
                                else
                                {
                                    _16020 = _16024;
                                    _16011 = false;
                                    break;
                                }
                            }
                            if (_16011)
                            {
                                _16019 = _16020;
                                break;
                            }
                            _16019 = 1.0;
                            break;
                        } while(false);
                        float _11392 = _16040 * _16019;
                        if (_11392 <= 0.0)
                        {
                            _17413 = _16019;
                            _17268 = _15795;
                            _17267 = _15794;
                            continue;
                        }
                        float3 _11897 = (_328._m29[_15793]._m1.xyz * _328._m29[_15793]._m1.w) * _328._m13;
                        float3 _11910 = powr(fast::max(mix(float3(dot(_11897, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11897, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        _17413 = _16019;
                        _17268 = _15795 + ((_11910 * _15992) * _11392);
                        _17267 = _15794 + (((_11910 * _11392) * _15300.xyz) * powr(fast::max(0.0, dot(fast::normalize(_11346 + _3452), _15725)), _15724.w));
                    }
                    _15802 = _15794;
                    _15797 = _15795;
                    _15796 = _9181;
                }
                else
                {
                    _15802 = float3(0.0);
                    _15797 = float3(0.0);
                    _15796 = float3(0.0);
                }
                float3 _15811;
                float3 _15812;
                float3 _15813;
                if (_8730 > 0.0)
                {
                    float3 _8768 = float3(_8730);
                    bool _11962;
                    if (_3467)
                    {
                        _11962 = (_1003._m7 & 120) == 0;
                    }
                    else
                    {
                        _11962 = _3467;
                    }
                    float3 _11965 = fast::normalize(_3447._m1);
                    float3 _15799;
                    _15799 = float3(0.0);
                    float3 _17269;
                    for (int _15798 = 0; _15798 < _328._m27; _15799 = _17269, _15798++)
                    {
                        float _11978 = dot(_328._m29[_15798]._m0.xyz, _11965);
                        float _15970;
                        if (_11962)
                        {
                            _15970 = fast::max(0.0, _11978);
                        }
                        else
                        {
                            _15970 = abs(_11978);
                        }
                        if (_15970 <= 0.0)
                        {
                            _17269 = _15799;
                            continue;
                        }
                        float _15972;
                        if (_328._m29[_15798]._m5 > 0.0)
                        {
                            _15972 = mix(1.0, _1740.sample(_1740Smplr, (((_3447._m0.xy + (_328._m41.xy * (_328._m41.z - _3447._m0.z))) - _328._m40.xy) * _328._m40.zw), level(0.0)).x, _328._m29[_15798]._m5 * fast::clamp(1.0 - ((_3447._m0.z - _328._m41.z) * _328._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _15972 = 1.0;
                        }
                        float _15985;
                        if (_15972 > 0.0)
                        {
                            float _15975;
                            do
                            {
                                int _12094 = _328._m29[_15798]._m3 - 1;
                                if (_12094 < 0)
                                {
                                    _15975 = 1.0;
                                    break;
                                }
                                float4 _12175 = _328._m29[_15798]._m7[_12094] * float4(_3447._m0 + (_11965 * _328._m29[_15798]._m2[_12094 / 4][spvSMod(_12094, 4)]), 1.0);
                                float _12178 = _12175.x * 0.5;
                                float _12179 = _12178 + 0.5;
                                float _12182 = _12175.y * 0.5;
                                float _12183 = 0.5 - _12182;
                                float _12185 = _12175.z;
                                float _12203 = fast::min(fast::min(_12179, _12183), fast::min(0.5 - _12178, _12182 + 0.5)) - ((float2(1.0) / float2(int3(_1855.get_width(), _1855.get_height(), _1855.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_12203, 0.0) || _12203 < 0.0))
                                {
                                    _15975 = 1.0;
                                    break;
                                }
                                float4 _12130 = float4(_12179, _12183, float(_328._m29[_15798]._m4 + _12094), _12185);
                                float _12132 = _1855.sample_compare(_1855Smplr, _12130.xy, uint(rint(_12130.z)), _12185);
                                float _15974;
                                if (_328._m29[_15798]._m6 > 0.0)
                                {
                                    _15974 = mix(1.0, _12132, fast::clamp(_12203 / _328._m29[_15798]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _15974 = _12132;
                                }
                                _15975 = _15974;
                                break;
                            } while(false);
                            _15985 = _15972 * _15975;
                        }
                        else
                        {
                            _15985 = _15972;
                        }
                        float3 _12225 = (_328._m29[_15798]._m1.xyz * _328._m29[_15798]._m1.w) * _328._m13;
                        _17269 = _15799 + ((powr(fast::max(mix(float3(dot(_12225, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12225, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _15970) * _15985);
                    }
                    _15813 = mix(_15796, _3447._m9, _8768);
                    _15812 = mix(_15797, _3447._m10 + _15799, _8768);
                    _15811 = _15802 * (1.0 - _8730);
                }
                else
                {
                    _15813 = _15796;
                    _15812 = _15797;
                    _15811 = _15802;
                }
                float _15861;
                do
                {
                    if (_328._m43.x <= 0.0)
                    {
                        _15861 = 1.0;
                        break;
                    }
                    float4 _12265 = _328._m42 * float4(_3447._m0, 1.0);
                    float _12267 = _12265.w;
                    if (_12267 > 0.0)
                    {
                        float2 _12284 = float2(((_12265.x / _12267) * 0.5) + 0.5, 0.5 - ((_12265.y / _12267) * 0.5));
                        bool _12287 = all(_12284 >= float2(0.0));
                        bool _12293;
                        if (_12287)
                        {
                            _12293 = all(_12284 <= float2(1.0));
                        }
                        else
                        {
                            _12293 = _12287;
                        }
                        if (_12293)
                        {
                            float4 _12297 = _1488.sample(_1488Smplr, _12284, level(0.0));
                            if (abs(_12297.y - _12267) < ((0.02999999932944774627685546875 * _12267) + 0.0500000007450580596923828125))
                            {
                                _15861 = _12297.x;
                                break;
                            }
                        }
                    }
                    float _15860;
                    if (gl_FragCoord.z >= 0.89999997615814208984375)
                    {
                        _15860 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                    }
                    else
                    {
                        _15860 = gl_FragCoord.z;
                    }
                    float _12343 = (_328._m9.x * _328._m9.y) / ((_15860 * (_328._m9.y - _328._m9.x)) + _328._m9.x);
                    float4 _12352 = _1488.sample(_1488Smplr, (gl_FragCoord.xy / float2(_328._m0.zw)), level(0.0));
                    if (abs(_12352.y - _12343) < ((0.02999999932944774627685546875 * _12343) + 0.0500000007450580596923828125))
                    {
                        _15861 = _12352.x;
                        break;
                    }
                    _15861 = 1.0;
                    break;
                } while(false);
                float4 _3739 = out.m_3441;
                float3 _12389 = powr(fast::max((powr(fast::max(_3739.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), ((_15813 * (1.0 - (in.m_3383 * _328._m16))) * _15861) + _15812, float3(_1003._m19))) + (_15811 * _1003._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3441.x = _12389.x;
                out.m_3441.y = _12389.y;
                out.m_3441.z = _12389.z;
            }
            if ((_1003._m14 & 262144) == 262144)
            {
                float4 _3765 = out.m_3441;
                float3 _3767 = _3765.xyz + (_15596.xyz * _1003._m20);
                out.m_3441.x = _3767.x;
                out.m_3441.y = _3767.y;
                out.m_3441.z = _3767.z;
            }
            float4 _3775 = out.m_3441;
            float4 _15968;
            do
            {
                float _12522 = _328._m6.w * _328._m34;
                float3 _12596 = transpose(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz)) * _328._m2[3].xyz;
                float3 _12597 = -_12596;
                float _12549 = _12597.z;
                float _12553 = fast::min(_12549, _3447._m0.z);
                float _12557 = fast::max(_12549, _3447._m0.z);
                float _12560 = _12557 - _12553;
                float _15945;
                if (_12560 > 1.0)
                {
                    _15945 = ((fast::min(_12557, _328._m35) - fast::min(_12553, _328._m35)) + (_328._m37 * (exp((-fast::max(fast::max(_12553, _328._m35) - _328._m35, 0.0)) / _328._m37) - exp((-fast::max(fast::max(_12557, _328._m35) - _328._m35, 0.0)) / _328._m37)))) / _12560;
                }
                else
                {
                    _15945 = exp((-fast::max((0.5 * (_12553 + _12557)) - _328._m35, 0.0)) / _328._m37);
                }
                float _12536 = _12522 * smoothstep(_328._m7.x, fast::max(_328._m7.y, _328._m7.x + 1.0), _3457 * mix(_15945, 1.0, _328._m36));
                float _15950;
                do
                {
                    if (_328._m6.w <= 0.0)
                    {
                        _15950 = 0.0;
                        break;
                    }
                    float _15946;
                    do
                    {
                        if (_328._m28.y <= 0.0)
                        {
                            _15946 = 0.0;
                            break;
                        }
                        _15946 = smoothstep(_328._m28.x, fast::max(_328._m28.y, _328._m28.x + 1.0), distance(_12597, _3447._m0));
                        break;
                    } while(false);
                    float _15949;
                    do
                    {
                        if (_328._m7.w <= 0.0)
                        {
                            _15949 = 0.0;
                            break;
                        }
                        float _15948;
                        _15948 = 0.0;
                        for (int _15947 = 0; _15947 < 16; )
                        {
                            float2 _12764 = mix(_12597.xy, _3447._m0.xy, float2((float(_15947) + 0.5) * 0.0625));
                            float2 _12775 = fast::min(_12764 - _328._m8.xy, _328._m8.zw - _12764);
                            _15948 += (1.0 - smoothstep(0.0, _328._m7.w, fast::min(_12775.x, _12775.y)));
                            _15947++;
                            continue;
                        }
                        _15949 = 1.0 - exp(-(((_15948 * 0.375) * distance(_12597.xy, _3447._m0.xy)) / _328._m7.w));
                        break;
                    } while(false);
                    _15950 = _328._m6.w * fast::max(_15946, _15949);
                    break;
                } while(false);
                float _15957;
                if ((_1003._m14 & 16777216) == 16777216)
                {
                    _15957 = 1.0 - smoothstep(_1003._m24, _1003._m25, _3457);
                }
                else
                {
                    _15957 = 1.0;
                }
                if ((_1003._m14 & 67108864) == 67108864)
                {
                    float3 _12431 = mix(_3775.xyz, _328._m6.xyz, float3(_12536));
                    float4 _15547;
                    _15547.x = _12431.x;
                    _15547.y = _12431.y;
                    _15547.z = _12431.z;
                    float3 _12815 = fast::normalize(_3447._m0 + _12596);
                    float4 _12849 = _901.sample(_901Smplr, float3(-_12815.x, _12815.yz));
                    float _12872 = fast::max(dot(_12815, _328._m31.xyz), 0.0);
                    float _12876 = 1.0 - abs(_12815.z);
                    float _15963;
                    do
                    {
                        if (_328._m7.z <= 0.0)
                        {
                            _15963 = 0.0;
                            break;
                        }
                        float3 _12931 = fast::normalize(_12815);
                        float _12933 = _12931.z;
                        float _15962;
                        if (_12933 > 0.0)
                        {
                            _15962 = fast::clamp((fast::max(_328._m35 - _12549, 0.0) + (_328._m37 * exp((-fast::max(fast::max(_12549, _328._m35) - _328._m35, 0.0)) / _328._m37))) / (_12933 * _328._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15962 = 1.0;
                        }
                        _15963 = (_12522 * (1.0 - smoothstep(0.0, _328._m7.z, _12933))) * mix(_15962, 1.0, _328._m36);
                        break;
                    } while(false);
                    _15968 = float4(mix(_15547.xyz, mix((_12849.xyz * _328._m30.xyz) + (_328._m33.xyz * ((((((_12872 * _12872) * _12872) * _12872) * _12876) * _12876) + (0.5 * powr(_12872, 64.0)))), _328._m6.xyz, float3(fast::max(_15963, _328._m6.w * _328._m30.w))), float3(_15950)), _3775.w * _15957);
                    break;
                }
                float4 _15969;
                if (_1003._m26 < 0.0)
                {
                    if (_15957 < 0.5)
                    {
                        discard_fragment();
                    }
                    float3 _12472 = mix(_3775.xyz, _328._m6.xyz, float3(_12536));
                    float4 _15569 = _3775;
                    _15569.x = _12472.x;
                    _15569.y = _12472.y;
                    _15569.z = _12472.z;
                    float3 _13016 = fast::normalize(_3447._m0 + _12596);
                    float4 _13050 = _901.sample(_901Smplr, float3(-_13016.x, _13016.yz));
                    float _13073 = fast::max(dot(_13016, _328._m31.xyz), 0.0);
                    float _13077 = 1.0 - abs(_13016.z);
                    float _15959;
                    do
                    {
                        if (_328._m7.z <= 0.0)
                        {
                            _15959 = 0.0;
                            break;
                        }
                        float3 _13132 = fast::normalize(_13016);
                        float _13134 = _13132.z;
                        float _15958;
                        if (_13134 > 0.0)
                        {
                            _15958 = fast::clamp((fast::max(_328._m35 - _12549, 0.0) + (_328._m37 * exp((-fast::max(fast::max(_12549, _328._m35) - _328._m35, 0.0)) / _328._m37))) / (_13134 * _328._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15958 = 1.0;
                        }
                        _15959 = (_12522 * (1.0 - smoothstep(0.0, _328._m7.z, _13134))) * mix(_15958, 1.0, _328._m36);
                        break;
                    } while(false);
                    float3 _12485 = mix(_15569.xyz, mix((_13050.xyz * _328._m30.xyz) + (_328._m33.xyz * ((((((_13073 * _13073) * _13073) * _13073) * _13077) * _13077) + (0.5 * powr(_13073, 64.0)))), _328._m6.xyz, float3(fast::max(_15959, _328._m6.w * _328._m30.w))), float3(_15950));
                    float4 _15582 = _15569;
                    _15582.x = _12485.x;
                    _15582.y = _12485.y;
                    _15582.z = _12485.z;
                    _15969 = _15582;
                }
                else
                {
                    _15969 = mix(float4(_1003._m26, _1003._m26, _1003._m26, _1003._m27), _3775, float4(((1.0 - _12536) * (1.0 - _15950)) * _15957));
                }
                _15968 = _15969;
                break;
            } while(false);
            out.m_3441 = _15968;
        }
        if (_328._m26 == 1)
        {
            float3 _16753;
            do
            {
                int3 _13261 = clamp(int3(floor(((_3447._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                int _13288 = (((((_13261.z * int(_328._m5._m3.y)) + _13261.y) * int(_328._m5._m3.x)) + _13261.x) * 2) + 1;
                if (_1331._m0[_13288] < 3)
                {
                    _16753 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1331._m0[_13288] < 6)
                    {
                        _16753 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1331._m0[_13288] < 9)
                        {
                            _16753 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _16753 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3441.x = _16753.x;
            out.m_3441.y = _16753.y;
            out.m_3441.z = _16753.z;
        }
        break;
    } while(false);
    return out;
}

